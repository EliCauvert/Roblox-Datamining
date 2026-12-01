! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "18bbcbe519e03d761ebcbb726ea0e34369c3a407"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "09255655-7464-41cc-afab-b513e0b1c23d", e._sentryDebugIdIdentifier = "sentry-dbid-09255655-7464-41cc-afab-b513e0b1c23d")
    } catch (e) {}
}(),
function() {
    var e = {
            844: function(e, t, n) {
                "use strict";

                function r(e) {
                    return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
                }
                n.r(t), n.d(t, {
                    _: function() {
                        return r
                    }
                })
            },
            611: function(e, t, n) {
                var r = n(844);
                !
                /*!
                	Copyright (c) 2018 Jed Watson.
                	Licensed under the MIT License (MIT), see
                	http://jedwatson.github.io/classnames
                */
                function() {
                    "use strict";
                    var t = {}.hasOwnProperty;

                    function n() {
                        for (var e = "", a = 0; a < arguments.length; a++) {
                            var i = arguments[a];
                            i && (e = o(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : r._(e)) !== "object") return "";
                                if (Array.isArray(e)) return n.apply(null, e);
                                if (e.toString !== Object.prototype.toString && !e.toString.toString().includes("[native code]")) return e.toString();
                                var a = "";
                                for (var i in e) t.call(e, i) && e[i] && (a = o(a, i));
                                return a
                            }(i)))
                        }
                        return e
                    }

                    function o(e, t) {
                        return t ? e ? e + " " + t : e + t : e
                    }
                    e.exports ? (n.default = n, e.exports = n) : "function" == typeof define && "object" === r._(define.amd) && define.amd ? define("classnames", [], function() {
                        return n
                    }) : window.classNames = n
                }()
            }
        },
        t = {};

    function n(r) {
        var o = t[r];
        if (void 0 !== o) return o.exports;
        var a = t[r] = {
            exports: {}
        };
        return e[r](a, a.exports, n), a.exports
    }
    n.m = e, n.n = function(e) {
            var t = e && e.__esModule ? function() {
                return e.default
            } : function() {
                return e
            };
            return n.d(t, {
                a: t
            }), t
        }, n.d = function(e, t) {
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
        }, n.nc = void 0, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e, t, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A, L, k, P, T, O, D, M, _, I, F, U, B, W, z, H, V, X, K = window.ReactJSX,
                q = window.TanstackQuery,
                Y = window.Roblox["core-scripts"].util.ready,
                G = n.n(Y),
                Z = window.Roblox["core-scripts"].react,
                Q = "data:image/webp;base64,UklGRrADAABXRUJQVlA4WAoAAAAQAAAAOwAAHAAAQUxQSOsAAAABgGNt2zHnHdaetLadLtmNsQDbdlLbtsqkHpSxbX/zj/U9G4iICSCX4uiiGdPdq8/vTNOFUWLyNGXwlFk4ZSf9ye6pKm4tXN+UK90IXLBwPxfgImDPArjr70Q5b4GcUTiUWjCFYiJKvAaxXMaTqMcC2yUKP8I5DM39x/nPmrAAjxqQ9LdIdy9Ir3dI9yYk4zTSZBHDYfnRpzgnkZIhnAExpd+j3KYSiepQqkVEpF3HWNWQY/gBwn4YOY/Y5m8znFz7tT7z9dTsR+5KMkdvBF6Em+EMMXkoTyvfPv/6Z+6aBc/N/1/n22WpcnIJAFZQOCCeAgAAsA4AnQEqPAAdAD6ROJhIJaMiITAb+ACwEglsAJ0yhHXno/mCVb+y7BwXfr7x7eqjbAeYD9bPVz9BvlAdYb6AHlp/uB8G3+A/4Pphu/TXQhi//S809EB69BEZldQNIV/eNVlDmUDW33lPn0iGBlkHEoP7xzvxv4W7IPVKwg+gAO9wOYzsI8BSlu/ljXZqxJsDV2tD+qayuJoxUFkUptaQf93n7fV4hUgJ+Uf/kpj4AqJAtsX5hJKtHHJlA0l7tylf+1SOJ1un0rrDm2Up4a6mCFRb/+W/vzfxAH3D9myHP/NfjX7ifoc/H7vgudmvtLqz+hb9lyHGakbAh+at5OqNY8Lo7/c/Rd1YFFWBSYBdcwPiQzjecF1Xv8R2dj9vKtM9tG+6SEBuPEV31LvRnBpXZ2XjpXFA9v38V7MMCzD2xxa06JeC+cVPiHvpVzfH8c63KCGOBFLltx9UIWiwO/c0fNzieqYIEsY2OIkx/wrhbV4GMtEp1U/7N3a7/Qq9r/h+LEI8sYOrGm1MU2P/BL4fYeBDZFMdJZ519a6U9S4K0wTMro82cnTukNfm7VyZ5hONbhEmAOc3OOYiFKgqzFC716CnyAatzIyDr0CosyN1Uh1epW+K2w7UmZ36T6i2+3vzCUz+pCLHl5zfc3yHC5sTR9yT368/W2zLQGXLxDmulSMj6HAO2VABHUwOJFjwIZT/+SB3RcruT4FqGiItnt6evy0vY4eSL9ALvRwkehZMB6Xj/2dzV507O+xEyOf7DL0zpSV3B/Oxz2jju+fUOFvOLM2J+VLuONA8wTfqy78vrhQfIVlpkdzQ+ZzJ3vL/FVZIgcqzYBBbKgUTEjq/+jSvW3vcOy7IA539GoeB3ydM4gyDy0h9FTsf9CO0fQAAAA==",
                J = [{
                    name: "about",
                    path: "/info/about-us",
                    labelTranslationKey: "Label.AboutUs"
                }, {
                    name: "jobs",
                    path: "/info/jobs",
                    labelTranslationKey: "Label.Jobs"
                }, {
                    name: "newsroom",
                    path: "/info/blog",
                    labelTranslationKey: "Label.Newsroom"
                }, {
                    name: "parents",
                    path: "/info/parents",
                    labelTranslationKey: "Label.Parents"
                }, {
                    name: "help",
                    path: "/info/help",
                    labelTranslationKey: "Label.Help"
                }, {
                    name: "terms",
                    path: "/info/terms",
                    labelTranslationKey: "Label.Terms"
                }, {
                    name: "accessibility",
                    path: "/info/accessibility",
                    labelTranslationKey: "Label.Accessibility"
                }, {
                    name: "privacy",
                    path: "/info/privacy",
                    labelTranslationKey: "Label.Privacy"
                }, {
                    name: "your-privacy-choices",
                    path: "/my/account#!/privacy",
                    labelTranslationKey: "Label.YourPrivacyChoices",
                    postfixIcon: Q
                }, {
                    name: "sitemap",
                    path: "/sitemap",
                    labelTranslationKey: "Label.Sitemap"
                }],
                $ = [{
                    name: "about",
                    path: "/info/about-us",
                    labelTranslationKey: "Label.AboutUs"
                }, {
                    name: "jobs",
                    path: "/info/jobs",
                    labelTranslationKey: "Label.Jobs"
                }, {
                    name: "newsroom",
                    path: "/info/blog",
                    labelTranslationKey: "Label.Newsroom"
                }, {
                    name: "parents",
                    path: "/info/parents",
                    labelTranslationKey: "Label.Parents"
                }, {
                    name: "giftcards",
                    path: "/giftcards",
                    labelTranslationKey: "Label.GiftCards",
                    cssClass: "giftcards"
                }, {
                    name: "help",
                    path: "/info/help",
                    labelTranslationKey: "Label.Help"
                }, {
                    name: "terms",
                    path: "/info/terms",
                    labelTranslationKey: "Label.Terms"
                }, {
                    name: "accessibility",
                    path: "/info/accessibility",
                    labelTranslationKey: "Label.Accessibility"
                }, {
                    name: "privacy",
                    path: "/info/privacy",
                    labelTranslationKey: "Label.Privacy"
                }, {
                    name: "your-privacy-choices",
                    path: "/my/account#!/privacy",
                    labelTranslationKey: "Label.YourPrivacyChoices",
                    postfixIcon: Q
                }, {
                    name: "sitemap",
                    path: "/sitemap",
                    labelTranslationKey: "Label.Sitemap"
                }],
                ee = window.PropTypes,
                et = n.n(ee),
                en = JSON.parse('{"P":["CommonUI.Features","Common.AlertsAndOptions","Feature.Tracking","Feature.Privacy"]}');

            function er(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function eo(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        er(e, t, n[t])
                    })
                }
                return e
            }
            var ea = window.HeaderScripts,
                ei = window.Roblox,
                el = window.CoreUtilities,
                ec = window.Roblox["core-scripts"].endpoints;

            function es(e) {
                var t = e.translate,
                    n = new Date().getFullYear();
                return (0, K.jsx)("p", {
                    className: "text-footer footer-note",
                    children: t("Description.CopyRightMessageDynamicYear", {
                        copyrightYear: n
                    })
                })
            }

            function eu(e) {
                if (Array.isArray(e)) return e
            }

            function ed() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function ef(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function ep(e, t) {
                if (e) {
                    if ("string" == typeof e) return ef(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return ef(e, t)
                }
            }

            function ev(e, t) {
                return eu(e) || function(e, t) {
                    var n, r, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != o) {
                        var a = [],
                            i = !0,
                            l = !1;
                        try {
                            for (o = o.call(e); !(i = (n = o.next()).done) && (a.push(n.value), !t || a.length !== t); i = !0);
                        } catch (e) {
                            l = !0, r = e
                        } finally {
                            try {
                                i || null == o.return || o.return()
                            } finally {
                                if (l) throw r
                            }
                        }
                        return a
                    }
                }(e, t) || ep(e, t) || ed()
            }
            es.propTypes = {
                translate: et().func.isRequired
            };
            var em = window.React,
                eh = n.n(em),
                eg = n(611),
                ey = n.n(eg),
                eb = window.Roblox["core-scripts"].eventStream;

            function ex(e, t, n, r, o, a, i) {
                try {
                    var l = e[a](i),
                        c = l.value
                } catch (e) {
                    n(e);
                    return
                }
                l.done ? t(c) : Promise.resolve(c).then(r, o)
            }

            function ew(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, o) {
                        var a = e.apply(t, n);

                        function i(e) {
                            ex(a, r, o, i, l, "next", e)
                        }

                        function l(e) {
                            ex(a, r, o, i, l, "throw", e)
                        }
                        i(void 0)
                    })
                }
            }

            function eS(e, t) {
                var n, r, o, a = {
                        label: 0,
                        sent: function() {
                            if (1 & o[0]) throw o[1];
                            return o[1]
                        },
                        trys: [],
                        ops: []
                    },
                    i = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    l = Object.defineProperty;
                return l(i, "next", {
                    value: c(0)
                }), l(i, "throw", {
                    value: c(1)
                }), l(i, "return", {
                    value: c(2)
                }), "function" == typeof Symbol && l(i, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), i;

                function c(l) {
                    return function(c) {
                        var s = [l, c];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; i && (i = 0, s[0] && (a = 0)), a;) try {
                            if (n = 1, r && (o = 2 & s[0] ? r.return : s[0] ? r.throw || ((o = r.return) && o.call(r), 0) : r.next) && !(o = o.call(r, s[1])).done) return o;
                            switch (r = 0, o && (s = [2 & s[0], o.value]), s[0]) {
                                case 0:
                                case 1:
                                    o = s;
                                    break;
                                case 4:
                                    return a.label++, {
                                        value: s[1],
                                        done: !1
                                    };
                                case 5:
                                    a.label++, r = s[1], s = [0];
                                    continue;
                                case 7:
                                    s = a.ops.pop(), a.trys.pop();
                                    continue;
                                default:
                                    if (!(o = (o = a.trys).length > 0 && o[o.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === s[0] && (!o || s[1] > o[0] && s[1] < o[3])) {
                                        a.label = s[1];
                                        break
                                    }
                                    if (6 === s[0] && a.label < o[1]) {
                                        a.label = o[1], o = s;
                                        break
                                    }
                                    if (o && a.label < o[2]) {
                                        a.label = o[2], a.ops.push(s);
                                        break
                                    }
                                    o[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            s = t.call(e, a)
                        } catch (e) {
                            s = [6, e], r = 0
                        } finally {
                            n = o = 0
                        }
                        if (5 & s[0]) throw s[1];
                        return {
                            value: s[0] ? s[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var eC = window.Roblox["core-scripts"].intl.intl,
                eE = n.n(eC),
                eN = window.ReactStyleGuide,
                eR = "RBXViralAcquisition",
                ej = "Description.RBXViralAcquisition",
                eA = "RBXSource",
                eL = "Description.RBXSource",
                ek = "RBXSessionTracking",
                eP = "Description.RBXSessionTracking",
                eT = "Heading.GoogleAnalytics",
                eO = [{
                    label: "Label.DataCollected",
                    content: "Description.DataCollected"
                }, {
                    label: "Label.DataSharing",
                    content: "Description.DataSharing"
                }, {
                    label: "Label.DataRetention",
                    content: "Description.DataRetention"
                }, {
                    label: "Label.DataUse",
                    content: "Description.DataUse"
                }, {
                    label: "Label.DataStorage",
                    content: "Description.Undisclosed"
                }],
                eD = (0, ec.getAbsoluteUrl)("/info/privacy"),
                eM = (0, ec.getAbsoluteUrl)("/support"),
                e_ = function(e) {
                    var t = e.cookieName,
                        n = e.description;
                    return (0, K.jsxs)("div", {
                        className: "cookie-item",
                        children: [(0, K.jsx)("p", {
                            className: "cookie-name font-body text",
                            children: t
                        }), (0, K.jsx)("p", {
                            className: "cookie-description font-footer",
                            children: n
                        })]
                    })
                },
                eI = function(e) {
                    var t = e.translate,
                        n = e.isNonEssentialCookieListVisible,
                        r = ey()({
                            hidden: !n
                        }),
                        o = eO.map(function(e) {
                            return (0, K.jsxs)("div", {
                                className: "google-analytics-company-info-sec",
                                children: [(0, K.jsx)("p", {
                                    className: "font-caption-header text-emphasis",
                                    children: t(e.label)
                                }), (0, K.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: t(e.content)
                                })]
                            }, e.label)
                        }),
                        a = (0, K.jsx)("a", {
                            className: "text-link",
                            target: "_blank",
                            href: "https://support.google.com/analytics/answer/11397207",
                            rel: "noreferrer",
                            children: t(eT)
                        }),
                        i = t("Description.GAReadMore"),
                        l = i.indexOf("{googleAnalyticsLink}"),
                        c = (0, K.jsxs)("p", {
                            className: "font-caption-body text",
                            children: [i.substring(0, l), a]
                        }),
                        s = (0, K.jsxs)("div", {
                            children: [(0, K.jsxs)("a", {
                                className: "font-header-2 text-emphasis",
                                href: "https://marketingplatform.google.com/about/analytics/",
                                children: [t(eT), (0, K.jsx)("span", {
                                    className: "icon-nav-external-link-sm cookie-external-link-icon"
                                })]
                            }), (0, K.jsxs)("div", {
                                children: [(0, K.jsx)("span", {
                                    className: "google-analytics-info-subheader",
                                    children: t("Label.OwnedBy")
                                }), (0, K.jsx)("span", {
                                    className: "font-caption-header text-emphasis",
                                    children: "Google Inc."
                                })]
                            }), (0, K.jsx)("p", {
                                className: "text-emphasis google-analytics-company-info-sec",
                                children: t("Heading.GoogleAnalyticsPurpose")
                            }), (0, K.jsx)("span", {
                                className: "font-caption-body text",
                                children: t("Description.GoogleAnalyticsPurpose")
                            }), (0, K.jsx)("p", {
                                className: "text-emphasis google-analytics-company-info-sec",
                                children: t("Heading.CompanyCollection")
                            }), o, c]
                        }),
                        u = (0, K.jsxs)("div", {
                            className: "analytics-cookie-list",
                            children: [(0, K.jsx)(e_, {
                                cookieName: eR,
                                description: t(ej)
                            }), (0, K.jsx)(e_, {
                                cookieName: eA,
                                description: t(eL)
                            }), (0, K.jsx)(e_, {
                                cookieName: ek,
                                description: t(eP)
                            })]
                        });
                    return (0, K.jsxs)("div", {
                        className: r,
                        children: [u, s]
                    })
                },
                eF = "RBXcb",
                eU = function(e) {
                    var t, n = "".concat(e, "="),
                        r = null == (t = document.cookie.split("; ").find(function(e) {
                            return e.startsWith(n)
                        })) ? void 0 : t.slice(n.length);
                    return null == r ? null : {
                        name: e,
                        value: decodeURIComponent(r)
                    }
                },
                eB = function(e, t, n) {
                    var r, o = null == n.sameSite ? "" : ";samesite=".concat(n.sameSite),
                        a = null == n.domain ? "" : ";domain=".concat(n.domain),
                        i = ";path=".concat(null != (r = n.path) ? r : "/"),
                        l = null == n.expires ? "" : ";expires=".concat(n.expires.toUTCString()),
                        c = null == n.maxAge ? "" : ";max-age=".concat(n.maxAge);
                    document.cookie = "".concat(e, "=").concat(encodeURIComponent(t), ";secure").concat(o).concat(a).concat(i).concat(l).concat(c)
                },
                eW = function(e, t, n) {
                    eB(e, t, n)
                },
                ez = function(e, t) {
                    eB(e, "", {
                        domain: t.domain,
                        path: t.path,
                        expires: new Date(0)
                    })
                },
                eH = window.Roblox["core-scripts"].environmentUrls,
                eV = n.n(eH),
                eX = function(e, t) {
                    eU(eF) && ez(eF, {
                        domain: eV().domain
                    });
                    var n = "",
                        r = [];
                    t.forEach(function(o, a) {
                        e.includes(o) ? n += "".concat(o, "=true&") : (n += "".concat(o, "=false&"), r.push(o)), a === t.length - 1 && (n = n.slice(0, -1))
                    }), r.forEach(function(e) {
                        ez(e, {
                            domain: eV().domain
                        })
                    }), eW(eF, n, {
                        maxAge: 15552e3,
                        domain: eV().domain
                    })
                },
                eK = function() {
                    var e = eU(eF);
                    return !!e && !!e.value.split("&").find(function(e) {
                        return "true" === e.split("=")[1]
                    })
                },
                eq = ev((0, eN.createModal)(), 2),
                eY = eq[0],
                eG = eq[1],
                eZ = function(e) {
                    var t = e.nonEssentialCookieList,
                        n = e.essentialCookieList,
                        r = e.translate,
                        o = e.closeConsentTool,
                        a = eK(),
                        i = ev((0, em.useState)(a), 2),
                        l = i[0],
                        c = i[1],
                        s = ev((0, em.useState)(!1), 2),
                        u = s[0],
                        d = s[1],
                        f = ev((0, em.useState)(!1), 2),
                        p = f[0],
                        v = f[1];
                    (0, em.useEffect)(function() {
                        eG.open()
                    }, []);
                    var m = ey()({
                            hidden: !u
                        }),
                        h = ey()("cookie-consent-tool-collaps", {
                            on: p
                        }),
                        g = ey()("cookie-consent-tool-collaps font-header-2 text-emphasis ", {
                            on: u
                        }),
                        y = new(eE())().getRobloxLocale(),
                        b = el.urlService.getUrlWithLocale("string" == typeof eD ? eD : "", y),
                        x = (0, K.jsx)("div", {
                            className: "cookie-consent-tool-info-link",
                            children: (0, K.jsxs)("a", {
                                className: "text-link",
                                target: "_blank",
                                href: b,
                                rel: "noreferrer",
                                children: [r("Description.PrivacyPolicy"), (0, K.jsx)("span", {
                                    className: "icon-nav-external-link-sm cookie-external-link-icon"
                                })]
                            })
                        }),
                        w = (0, K.jsx)("div", {
                            className: "cookie-consent-tool-info-link",
                            children: (0, K.jsxs)("a", {
                                className: "text-link",
                                target: "_blank",
                                href: "string" == typeof eM ? eM : "",
                                rel: "noreferrer",
                                children: [r("Action.RequestData"), (0, K.jsx)("span", {
                                    className: "icon-nav-external-link-sm cookie-external-link-icon"
                                })]
                            })
                        }),
                        S = (0, K.jsxs)("div", {
                            children: [(0, K.jsxs)("div", {
                                className: "static-section",
                                children: [(0, K.jsx)("div", {
                                    className: "font-header-2 text-emphasis google-analytics-company-info-sec",
                                    children: r("Heading.InformationCollection")
                                }), (0, K.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: r("Description.InformationCollection")
                                })]
                            }), (0, K.jsxs)("div", {
                                className: "static-section",
                                children: [(0, K.jsx)("div", {
                                    className: "font-header-2 text-emphasis google-analytics-company-info-sec",
                                    children: r("Heading.InformationCollection2")
                                }), (0, K.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: r("Description.InformationCollection2")
                                })]
                            }), (0, K.jsxs)("div", {
                                className: "static-section",
                                children: [(0, K.jsx)("div", {
                                    className: "font-header-2 text-emphasis google-analytics-company-info-sec",
                                    children: r("Heading.InformationPartnerCollection")
                                }), (0, K.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: r("Description.InformationPartnerCollection")
                                })]
                            })]
                        }),
                        C = (0, K.jsxs)("div", {
                            children: [(0, K.jsx)("button", {
                                className: h,
                                type: "button",
                                onClick: function() {
                                    v(!p)
                                },
                                children: (0, K.jsx)("span", {
                                    className: "font-header-2 text-emphasis",
                                    children: r("Heading.AnalyticsCookies")
                                })
                            }), (0, K.jsx)(eN.Toggle, {
                                className: "cookie-toggle",
                                isOn: l,
                                onToggle: function() {
                                    c(!l)
                                }
                            })]
                        }),
                        E = n.map(function(e) {
                            return (0, K.jsx)(e_, {
                                cookieName: e.cookieName,
                                description: r(e.description)
                            }, e.cookieName)
                        }),
                        N = (0, K.jsxs)("div", {
                            children: [w, x]
                        }),
                        R = (0, K.jsxs)("div", {
                            className: "essential-cookie-section",
                            children: [(0, K.jsx)("button", {
                                className: g,
                                type: "button",
                                onClick: function() {
                                    d(!u)
                                },
                                children: r("Heading.EssentialCookies")
                            }), (0, K.jsx)("div", {
                                className: m,
                                children: E
                            })]
                        }),
                        j = (0, K.jsxs)("div", {
                            className: "cookie-consent-tool-body",
                            children: [S, N, R, C, (0, K.jsx)(eI, {
                                isNonEssentialCookieListVisible: p,
                                translate: r
                            })]
                        });
                    return (0, K.jsx)(eY, {
                        title: r("Heading.CookieSettings"),
                        body: j,
                        actionButtonShow: !0,
                        actionButtonText: r("Action.SavePreferences"),
                        neutralButtonText: r("Action.Cancel"),
                        onAction: function() {
                            eX(l ? t : [], t), o(null)
                        },
                        onNeutral: function() {
                            o("banner")
                        },
                        id: "cookie-consent-tool-modal",
                        size: "lg"
                    })
                },
                eQ = function(e) {
                    var t = e.nonEssentialCookieList,
                        n = e.essentialCookieList,
                        r = e.translate,
                        o = e.onCloseConsentTool,
                        a = ev((0, em.useState)(!1), 2),
                        i = a[0],
                        l = a[1],
                        c = {
                            open: function() {
                                l(!0)
                            },
                            close: function() {
                                l(!1)
                            }
                        };
                    return [i ? (0, K.jsx)(eZ, {
                        translate: r,
                        essentialCookieList: n,
                        nonEssentialCookieList: t,
                        closeConsentTool: function(e) {
                            c.close(), null == o || o(e)
                        }
                    }) : (0, K.jsx)("div", {}), c]
                },
                eJ = window.Roblox["core-scripts"].meta.user,
                e$ = function(e) {
                    null != e && (0, eJ.isAuthenticated)() && eW("RBXcp", e ? "restricted" : "standard", {
                        domain: eV().domain,
                        maxAge: 15552e3,
                        sameSite: "lax"
                    })
                },
                e0 = window.Roblox["core-scripts"].guac;

            function e1(e) {
                var t = e.translate,
                    n = ev((0, em.useState)([]), 2),
                    r = n[0],
                    o = n[1],
                    a = ev((0, em.useState)([]), 2),
                    i = a[0],
                    l = a[1];
                (0, em.useEffect)(function() {
                    ew(function() {
                        var e;
                        return eS(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return [4, ew(function() {
                                        var e;
                                        return eS(this, function(t) {
                                            switch (t.label) {
                                                case 0:
                                                    return [4, (0, e0.callBehaviour)("cookie-policy")];
                                                case 1:
                                                    if (void 0 !== (e = t.sent())) return e$(e.RestrictNonEssentialTrackingConsent), [2, e];
                                                    return [2, {
                                                        ShouldDisplayCookieBannerV3: !1,
                                                        NonEssentialCookieList: [],
                                                        EssentialCookieList: []
                                                    }]
                                            }
                                        })
                                    })()];
                                case 1:
                                    return (e = t.sent()).ShouldDisplayCookieBannerV3 && e.NonEssentialCookieList && (o(e.NonEssentialCookieList), l(e.EssentialCookieList)), [2]
                            }
                        })
                    })()
                }, []);
                var c = ev(eQ({
                        nonEssentialCookieList: r,
                        essentialCookieList: i,
                        translate: t
                    }), 2),
                    s = c[0],
                    u = c[1];
                return i.length > 0 ? (0, K.jsxs)("div", {
                    children: [(0, K.jsx)("button", {
                        onClick: u.open,
                        className: "btn text-footer-nav footer-button-link",
                        type: "button",
                        "data-testid": "cookie-consent-link",
                        children: t("Heading.CookieSettings")
                    }), s]
                }) : null
            }
            e1.propTypes = {
                translate: et().func.isRequired
            };
            var e2 = window.Roblox["core-scripts"].util.url;

            function e5(e, t) {
                if (null == e) return {};
                var n, r, o, a = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (o = 0, n = Reflect.ownKeys(Object(e)); o < n.length; o++) r = n[o], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
                    return a
                }
                if (a = function(e, t) {
                        if (null == e) return {};
                        var n, r, o = {},
                            a = Object.getOwnPropertyNames(e);
                        for (r = 0; r < a.length; r++) n = a[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (o[n] = e[n]);
                        return o
                    }(e, t), Object.getOwnPropertySymbols)
                    for (o = 0, n = Object.getOwnPropertySymbols(e); o < n.length; o++) r = n[o], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
                return a
            }
            var e4 = n(844),
                e3 = function() {
                    for (var e, t, n = 0, r = "", o = arguments.length; n < o; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, o = "";
                        if ("string" == typeof t || "number" == typeof t) o += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, e4._)(t)))
                            if (Array.isArray(t)) {
                                var a = t.length;
                                for (n = 0; n < a; n++) t[n] && (r = e(t[n])) && (o && (o += " "), o += r)
                            } else
                                for (r in t) t[r] && (o && (o += " "), o += r);
                        return o
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                e6 = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                e9 = function(e) {
                    var t = e.className;
                    return eh().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: e3("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                };

            function e7(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function e8(e) {
                return eu(e) || e7(e) || ep(e) || ed()
            }
            var te = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                tt = eh().forwardRef(function(e, t) {
                    var n = e8([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        a = r.name,
                        i = r.size,
                        l = r.className,
                        c = (r.children, e5(r, ["name", "size", "className", "children"])),
                        s = ev(o, 1)[0];
                    return eh().createElement("span", eo({
                        ref: s,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: e3("grow-0 shrink-0 basis-auto icon", a, te[void 0 === i ? "Medium" : i], l)
                    }, c))
                });
            tt.displayName = "Icon";
            var tn = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                tr = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                to = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        o = e.className,
                        a = e5(e, ["variant", "size", "isCircular", "className"]);
                    return eh().createElement("button", eo({
                        type: "button",
                        className: e3("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", e6, tr[t], tn[n], r && "radius-circle", o)
                    }, a), eh().createElement(e9, null), eh().createElement(tt, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function ta(e, t) {
                return t = null != t ? t : {}, Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : (function(e) {
                    var t = Object.keys(e);
                    if (Object.getOwnPropertySymbols) {
                        var n = Object.getOwnPropertySymbols(e);
                        t.push.apply(t, n)
                    }
                    return t
                })(Object(t)).forEach(function(n) {
                    Object.defineProperty(e, n, Object.getOwnPropertyDescriptor(t, n))
                }), e
            }

            function ti(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function tl(e) {
                return function(e) {
                    if (Array.isArray(e)) return ef(e)
                }(e) || e7(e) || ep(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function tc(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function ts() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = tc(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : tc(t[e], null)
                        }
                    }
                }
            }

            function tu() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return em.useCallback(ts.apply(void 0, tl(t)), t)
            }

            function td(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return em.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return em.useMemo(function() {
                                return er({}, "__scope".concat(e), ta(eo({}, n), er({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var o = em.createContext(r),
                        a = n.length;
                    n = tl(n).concat([r]);
                    var i = function(t) {
                        var n, r = t.scope,
                            i = t.children,
                            l = e5(t, ["scope", "children"]),
                            c = (null == r || null == (n = r[e]) ? void 0 : n[a]) || o,
                            s = em.useMemo(function() {
                                return l
                            }, Object.values(l));
                        return (0, K.jsx)(c.Provider, {
                            value: s,
                            children: i
                        })
                    };
                    return i.displayName = t + "Provider", [i, function(n, i) {
                        var l, c = (null == i || null == (l = i[e]) ? void 0 : l[a]) || o,
                            s = em.useContext(c);
                        if (s) return s;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, tf.apply(void 0, [r].concat(tl(t)))]
            }

            function tf() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var o = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                o = n.scopeName;
                            return eo({}, e, r(t)["__scope".concat(o)])
                        }, {});
                        return em.useMemo(function() {
                            return er({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return o.scopeName = r.scopeName, o
            }
            var tp = (null == (H = globalThis) ? void 0 : H.document) ? em.useLayoutEffect : function() {},
                tv = em[" useId ".trim().toString()] || function() {},
                tm = 0;

            function th(e) {
                var t = ev(em.useState(tv()), 2),
                    n = t[0],
                    r = t[1];
                return tp(function() {
                    e || r(function(e) {
                        return null != e ? e : String(tm++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function tg(e) {
                var t = em.useRef(e);
                return em.useEffect(function() {
                    t.current = e
                }), em.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(tl(r)))
                    }
                }, [])
            }

            function ty(e) {
                var t, n, r, o, a, i, l, c = e.prop,
                    s = e.defaultProp,
                    u = e.onChange,
                    d = void 0 === u ? function() {} : u,
                    f = ev((n = (t = {
                        defaultProp: s,
                        onChange: d
                    }).defaultProp, r = t.onChange, a = ev(o = em.useState(n), 1)[0], i = em.useRef(a), l = tg(r), em.useEffect(function() {
                        i.current !== a && (l(a), i.current = a)
                    }, [a, i, l]), o), 2),
                    p = f[0],
                    v = f[1],
                    m = void 0 !== c,
                    h = m ? c : p,
                    g = tg(d);
                return [h, em.useCallback(function(e) {
                    if (m) {
                        var t = "function" == typeof e ? e(c) : e;
                        t !== c && g(t)
                    } else v(e)
                }, [m, c, v, g])]
            }
            var tb = window.RadixUI["react-dismissable-layer"],
                tx = window.RadixUI["react-focus-scope"],
                tw = window.ReactDOM,
                tS = n.n(tw);

            function tC(e) {
                var t, n, r = (t = e, (n = em.forwardRef(function(e, t) {
                        var n = e.children,
                            r = e5(e, ["children"]);
                        if (em.isValidElement(n)) {
                            var o, a, i, l, c, s = (c = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (c = (l = null == (i = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                u = function(e, t) {
                                    var n = eo({}, t);
                                    for (var r in t) ! function(r) {
                                        var o = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            a.apply(void 0, tl(t)), o.apply(void 0, tl(t))
                                        } : o && (n[r] = o) : "style" === r ? n[r] = eo({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                                    }(r);
                                    return eo({}, e, n)
                                }(r, n.props);
                            return n.type !== em.Fragment && (u.ref = t ? ts(t, s) : s), em.cloneElement(n, u)
                        }
                        return em.Children.count(n) > 1 ? em.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    o = em.forwardRef(function(e, t) {
                        var n = e.children,
                            o = e5(e, ["children"]),
                            a = em.Children.toArray(n),
                            i = a.find(tN);
                        if (i) {
                            var l = i.props.children,
                                c = a.map(function(e) {
                                    return e !== i ? e : em.Children.count(l) > 1 ? em.Children.only(null) : em.isValidElement(l) ? l.props.children : null
                                });
                            return (0, K.jsx)(r, ta(eo({}, o), {
                                ref: t,
                                children: em.isValidElement(l) ? em.cloneElement(l, void 0, c) : null
                            }))
                        }
                        return (0, K.jsx)(r, ta(eo({}, o), {
                            ref: t,
                            children: n
                        }))
                    });
                return o.displayName = "".concat(e, ".Slot"), o
            }
            var tE = Symbol("radix.slottable");

            function tN(e) {
                return em.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === tE
            }
            var tR = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = tC("Primitive.".concat(t)),
                        r = em.forwardRef(function(e, r) {
                            var o = e.asChild,
                                a = e5(e, ["asChild"]),
                                i = o ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, K.jsx)(i, ta(eo({}, a), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), ta(eo({}, e), er({}, t, r))
                }, {}),
                tj = em.forwardRef(function(e, t) {
                    var n, r, o = e.container,
                        a = e5(e, ["container"]),
                        i = ev(em.useState(!1), 2),
                        l = i[0],
                        c = i[1];
                    tp(function() {
                        return c(!0)
                    }, []);
                    var s = o || l && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return s ? tS().createPortal((0, K.jsx)(tR.div, ta(eo({}, a), {
                        ref: t
                    })), s) : null
                });
            tj.displayName = "Portal";
            var tA = function(e) {
                var t, n, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y = e.present,
                    b = e.children,
                    x = (t = y, a = (o = ev(em.useState(), 2))[0], i = o[1], l = em.useRef({}), c = em.useRef(t), s = em.useRef("none"), d = (u = ev((n = t ? "mounted" : "unmounted", r = {
                        mounted: {
                            UNMOUNT: "unmounted",
                            ANIMATION_OUT: "unmountSuspended"
                        },
                        unmountSuspended: {
                            MOUNT: "mounted",
                            ANIMATION_END: "unmounted"
                        },
                        unmounted: {
                            MOUNT: "mounted"
                        }
                    }, em.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], em.useEffect(function() {
                        var e = tL(l.current);
                        s.current = "mounted" === d ? e : "none"
                    }, [d]), tp(function() {
                        var e = l.current,
                            n = c.current;
                        if (n !== t) {
                            var r = s.current,
                                o = tL(e);
                            t ? f("MOUNT") : "none" === o || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== o ? f("ANIMATION_OUT") : f("UNMOUNT"), c.current = t
                        }
                    }, [t, f]), tp(function() {
                        if (a) {
                            var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = tL(l.current).includes(e.animationName);
                                    if (e.target === a && r && (f("ANIMATION_END"), !c.current)) {
                                        var o = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = o)
                                        })
                                    }
                                },
                                o = function(e) {
                                    e.target === a && (s.current = tL(l.current))
                                };
                            return a.addEventListener("animationstart", o), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), a.removeEventListener("animationstart", o), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [a, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: em.useCallback(function(e) {
                            e && (l.current = getComputedStyle(e)), i(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: x.isPresent
                    }) : em.Children.only(b),
                    S = tu(x.ref, (g = (h = null == (v = Object.getOwnPropertyDescriptor((p = w).props, "ref")) ? void 0 : v.get) && "isReactWarning" in h && h.isReactWarning) ? p.ref : (g = (h = null == (m = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : m.get) && "isReactWarning" in h && h.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof b || x.isPresent ? em.cloneElement(w, {
                    ref: S
                }) : null
            };

            function tL(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            tA.displayName = "Presence";
            var tk = window.RadixUI["react-focus-guards"],
                tP = function() {
                    return (tP = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var o in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, o) && (e[o] = t[o]);
                        return e
                    }).apply(this, arguments)
                };

            function tT(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var o = 0, r = Object.getOwnPropertySymbols(e); o < r.length; o++) 0 > t.indexOf(r[o]) && Object.prototype.propertyIsEnumerable.call(e, r[o]) && (n[r[o]] = e[r[o]]);
                return n
            }
            var tO = "right-scroll-bar-position",
                tD = "width-before-scroll-bar";

            function tM(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var t_ = "u" > typeof window ? em.useLayoutEffect : em.useEffect,
                tI = new WeakMap,
                tF = (void 0 === t && (t = {}), (void 0 === r && (r = function(e) {
                    return e
                }), o = [], a = !1, i = {
                    read: function() {
                        if (a) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return o.length ? o[o.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = r(e, a);
                        return o.push(t),
                            function() {
                                o = o.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (a = !0; o.length;) {
                            var t = o;
                            o = [], t.forEach(e)
                        }
                        o = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return o
                            }
                        }
                    },
                    assignMedium: function(e) {
                        a = !0;
                        var t = [];
                        if (o.length) {
                            var n = o;
                            o = [], n.forEach(e), t = o
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), o = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), o
                            }
                        }
                    }
                }).options = tP({
                    async: !0,
                    ssr: !1
                }, t), i),
                tU = function() {},
                tB = em.forwardRef(function(e, t) {
                    var n, r, o, a, i = em.useRef(null),
                        l = em.useState({
                            onScrollCapture: tU,
                            onWheelCapture: tU,
                            onTouchMoveCapture: tU
                        }),
                        c = l[0],
                        s = l[1],
                        u = e.forwardProps,
                        d = e.children,
                        f = e.className,
                        p = e.removeScrollBar,
                        v = e.enabled,
                        m = e.shards,
                        h = e.sideCar,
                        g = e.noRelative,
                        y = e.noIsolation,
                        b = e.inert,
                        x = e.allowPinchZoom,
                        w = e.as,
                        S = e.gapMode,
                        C = tT(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        E = (n = [i, t], r = function(e) {
                            return n.forEach(function(t) {
                                return tM(t, e)
                            })
                        }, (o = (0, em.useState)(function() {
                            return {
                                value: null,
                                callback: r,
                                facade: {
                                    get current() {
                                        return o.value
                                    },
                                    set current(value) {
                                        var e = o.value;
                                        e !== value && (o.value = value, o.callback(value, e))
                                    }
                                }
                            }
                        })[0]).callback = r, a = o.facade, t_(function() {
                            var e = tI.get(a);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    o = a.current;
                                t.forEach(function(e) {
                                    r.has(e) || tM(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || tM(e, o)
                                })
                            }
                            tI.set(a, n)
                        }, [n]), a),
                        N = tP(tP({}, C), c);
                    return em.createElement(em.Fragment, null, v && em.createElement(h, {
                        sideCar: tF,
                        removeScrollBar: p,
                        shards: m,
                        noRelative: g,
                        noIsolation: y,
                        inert: b,
                        setCallbacks: s,
                        allowPinchZoom: !!x,
                        lockRef: i,
                        gapMode: S
                    }), u ? em.cloneElement(em.Children.only(d), tP(tP({}, N), {
                        ref: E
                    })) : em.createElement(void 0 === w ? "div" : w, tP({}, N, {
                        className: f,
                        ref: E
                    }), d))
                });
            tB.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, tB.classNames = {
                fullWidth: tD,
                zeroRight: tO
            };
            var tW = function(e) {
                var t = e.sideCar,
                    n = tT(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return em.createElement(r, tP({}, n))
            };

            function tz(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }
            tW.isSideCarExport = !0;
            var tH = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = V || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var o, a;
                                (o = t).styleSheet ? o.styleSheet.cssText = r : o.appendChild(document.createTextNode(r)), a = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(a)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                tV = function() {
                    var e = tH();
                    return function(t, n) {
                        em.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                tX = function() {
                    var e = tV();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                tK = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                tq = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                tY = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        o = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [tq(n), tq(r), tq(o)]
                },
                tG = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return tK;
                    var t = tY(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                tZ = tX(),
                tQ = "data-scroll-locked",
                tJ = function(e, t, n, r) {
                    var o = e.left,
                        a = e.top,
                        i = e.right,
                        l = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(l, "px ").concat(r, ";\n  }\n  body[").concat(tQ, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(o, "px;\n    padding-top: ").concat(a, "px;\n    padding-right: ").concat(i, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(l, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(l, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(tO, " {\n    right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(tD, " {\n    margin-right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(tO, " .").concat(tO, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(tD, " .").concat(tD, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(tQ, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(l, "px;\n  }\n")
                },
                t$ = function() {
                    var e = parseInt(document.body.getAttribute(tQ) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                t0 = function() {
                    em.useEffect(function() {
                        return document.body.setAttribute(tQ, (t$() + 1).toString()),
                            function() {
                                var e = t$() - 1;
                                e <= 0 ? document.body.removeAttribute(tQ) : document.body.setAttribute(tQ, e.toString())
                            }
                    }, [])
                },
                t1 = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        o = void 0 === r ? "margin" : r;
                    t0();
                    var a = em.useMemo(function() {
                        return tG(o)
                    }, [o]);
                    return em.createElement(tZ, {
                        styles: tJ(a, !t, o, n ? "" : "!important")
                    })
                },
                t2 = !1;
            if ("u" > typeof window) try {
                var t5 = Object.defineProperty({}, "passive", {
                    get: function() {
                        return t2 = !0, !0
                    }
                });
                window.addEventListener("test", t5, t5), window.removeEventListener("test", t5, t5)
            } catch (e) {
                t2 = !1
            }
            var t4 = !!t2 && {
                    passive: !1
                },
                t3 = function(e, t) {
                    if (!tz(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                t6 = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && tz(r, ShadowRoot) && (r = r.host), t9(e, r)) {
                            var o = t7(e, r);
                            if (o[1] > o[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                t9 = function(e, t) {
                    return "v" === e ? t3(t, "overflowY") : t3(t, "overflowX")
                },
                t7 = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                t8 = function(e, t, n, r, o) {
                    var a, i = (a = window.getComputedStyle(t).direction, "h" === e && "rtl" === a ? -1 : 1),
                        l = i * r,
                        c = n.target,
                        s = t.contains(c),
                        u = !1,
                        d = l > 0,
                        f = 0,
                        p = 0;
                    do {
                        if (!c) break;
                        var v = t7(e, c),
                            m = v[0],
                            h = v[1] - v[2] - i * m;
                        (m || h) && t9(e, c) && (f += h, p += m);
                        var g = c.parentNode;
                        c = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!s && c !== document.body || s && (t.contains(c) || t === c));
                    return d && (o && 1 > Math.abs(f) || !o && l > f) ? u = !0 : !d && (o && 1 > Math.abs(p) || !o && -l > p) && (u = !0), u
                },
                ne = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                nt = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                nn = function(e) {
                    return e && "current" in e ? e.current : e
                },
                nr = 0,
                no = [],
                na = (l = function(e) {
                    var t = em.useRef([]),
                        n = em.useRef([0, 0]),
                        r = em.useRef(),
                        o = em.useState(nr++)[0],
                        a = em.useState(tX)[0],
                        i = em.useRef(e);
                    em.useEffect(function() {
                        i.current = e
                    }, [e]), em.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(o));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, o = 0, a = t.length; o < a; o++) !r && o in t || (r || (r = Array.prototype.slice.call(t, 0, o)), r[o] = t[o]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(nn), !0).filter(Boolean);
                            return t.forEach(function(e) {
                                    return e.classList.add("allow-interactivity-".concat(o))
                                }),
                                function() {
                                    document.body.classList.remove("block-interactivity-".concat(o)), t.forEach(function(e) {
                                        return e.classList.remove("allow-interactivity-".concat(o))
                                    })
                                }
                        }
                    }, [e.inert, e.lockRef.current, e.shards]);
                    var l = em.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !i.current.allowPinchZoom;
                            var o, a = ne(e),
                                l = n.current,
                                c = "deltaX" in e ? e.deltaX : l[0] - a[0],
                                s = "deltaY" in e ? e.deltaY : l[1] - a[1],
                                u = e.target,
                                d = Math.abs(c) > Math.abs(s) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === u.type) return !1;
                            var f = t6(d, u);
                            if (!f) return !0;
                            if (f ? o = d : (o = "v" === d ? "h" : "v", f = t6(d, u)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (c || s) && (r.current = o), !o) return !0;
                            var p = r.current || o;
                            return t8(p, t, e, "h" === p ? c : s, !0)
                        }, []),
                        c = em.useCallback(function(e) {
                            if (no.length && no[no.length - 1] === a) {
                                var n = "deltaY" in e ? nt(e) : ne(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var o = (i.current.shards || []).map(nn).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (o.length > 0 ? l(e, o[0]) : !i.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        s = em.useCallback(function(e, n, r, o) {
                            var a = {
                                name: e,
                                delta: n,
                                target: r,
                                should: o,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) tz(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(a), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== a
                                })
                            }, 1)
                        }, []),
                        u = em.useCallback(function(e) {
                            n.current = ne(e), r.current = void 0
                        }, []),
                        d = em.useCallback(function(t) {
                            s(t.type, nt(t), t.target, l(t, e.lockRef.current))
                        }, []),
                        f = em.useCallback(function(t) {
                            s(t.type, ne(t), t.target, l(t, e.lockRef.current))
                        }, []);
                    em.useEffect(function() {
                        return no.push(a), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", c, t4), document.addEventListener("touchmove", c, t4), document.addEventListener("touchstart", u, t4),
                            function() {
                                no = no.filter(function(e) {
                                    return e !== a
                                }), document.removeEventListener("wheel", c, t4), document.removeEventListener("touchmove", c, t4), document.removeEventListener("touchstart", u, t4)
                            }
                    }, []);
                    var p = e.removeScrollBar,
                        v = e.inert;
                    return em.createElement(em.Fragment, null, v ? em.createElement(a, {
                        styles: "\n  .block-interactivity-".concat(o, " {pointer-events: none;}\n  .allow-interactivity-").concat(o, " {pointer-events: all;}\n")
                    }) : null, p ? em.createElement(t1, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, tF.useMedium(l), tW),
                ni = em.forwardRef(function(e, t) {
                    return em.createElement(tB, tP({}, e, {
                        ref: t,
                        sideCar: na
                    }))
                });
            ni.classNames = tB.classNames;
            var nl = new WeakMap,
                nc = new WeakMap,
                ns = {},
                nu = 0,
                nd = function(e) {
                    return e && (e.host || nd(e.parentNode))
                },
                nf = function(e, t, n, r) {
                    var o = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = nd(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    ns[n] || (ns[n] = new WeakMap);
                    var a = ns[n],
                        i = [],
                        l = new Set,
                        c = new Set(o),
                        s = function(e) {
                            !e || l.has(e) || (l.add(e), s(e.parentNode))
                        };
                    o.forEach(s);
                    var u = function(e) {
                        !e || c.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (l.has(e)) u(e);
                            else try {
                                var t = e.getAttribute(r),
                                    o = null !== t && "false" !== t,
                                    c = (nl.get(e) || 0) + 1,
                                    s = (a.get(e) || 0) + 1;
                                nl.set(e, c), a.set(e, s), i.push(e), 1 === c && o && nc.set(e, !0), 1 === s && e.setAttribute(n, "true"), o || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return u(t), l.clear(), nu++,
                        function() {
                            i.forEach(function(e) {
                                var t = nl.get(e) - 1,
                                    o = a.get(e) - 1;
                                nl.set(e, t), a.set(e, o), t || (nc.has(e) || e.removeAttribute(r), nc.delete(e)), o || e.removeAttribute(n)
                            }), --nu || (nl = new WeakMap, nl = new WeakMap, nc = new WeakMap, ns = {})
                        }
                },
                np = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        o = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return o ? (r.push.apply(r, Array.from(o.querySelectorAll("[aria-live], script"))), nf(r, o, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                nv = "Dialog",
                nm = ev(td(nv), 2),
                nh = nm[0];
            nm[1];
            var ng = ev(nh(nv), 2),
                ny = ng[0],
                nb = ng[1],
                nx = function(e) {
                    var t = e.__scopeDialog,
                        n = e.children,
                        r = e.open,
                        o = e.defaultOpen,
                        a = e.onOpenChange,
                        i = e.modal,
                        l = em.useRef(null),
                        c = em.useRef(null),
                        s = ev(ty({
                            prop: r,
                            defaultProp: o,
                            onChange: a
                        }), 2),
                        u = s[0],
                        d = s[1];
                    return (0, K.jsx)(ny, {
                        scope: t,
                        triggerRef: l,
                        contentRef: c,
                        contentId: th(),
                        titleId: th(),
                        descriptionId: th(),
                        open: void 0 !== u && u,
                        onOpenChange: d,
                        onOpenToggle: em.useCallback(function() {
                            return d(function(e) {
                                return !e
                            })
                        }, [d]),
                        modal: void 0 === i || i,
                        children: n
                    })
                };
            nx.displayName = nv;
            var nw = "DialogTrigger";
            em.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = e5(e, ["__scopeDialog"]),
                    o = nb(nw, n),
                    a = tu(t, o.triggerRef);
                return (0, K.jsx)(tR.button, ta(eo({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": o.open,
                    "aria-controls": o.contentId,
                    "data-state": nW(o.open)
                }, r), {
                    ref: a,
                    onClick: ti(e.onClick, o.onOpenToggle)
                }))
            }).displayName = nw;
            var nS = "DialogPortal",
                nC = ev(nh(nS, {
                    forceMount: void 0
                }), 2),
                nE = nC[0],
                nN = nC[1],
                nR = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        o = e.container,
                        a = nb(nS, t);
                    return (0, K.jsx)(nE, {
                        scope: t,
                        forceMount: n,
                        children: em.Children.map(r, function(e) {
                            return (0, K.jsx)(tA, {
                                present: n || a.open,
                                children: (0, K.jsx)(tj, {
                                    asChild: !0,
                                    container: o,
                                    children: e
                                })
                            })
                        })
                    })
                };
            nR.displayName = nS;
            var nj = "DialogOverlay",
                nA = em.forwardRef(function(e, t) {
                    var n = nN(nj, e.__scopeDialog),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        a = e5(e, ["forceMount"]),
                        i = nb(nj, e.__scopeDialog);
                    return i.modal ? (0, K.jsx)(tA, {
                        present: o || i.open,
                        children: (0, K.jsx)(nk, ta(eo({}, a), {
                            ref: t
                        }))
                    }) : null
                });
            nA.displayName = nj;
            var nL = tC("DialogOverlay.RemoveScroll"),
                nk = em.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e5(e, ["__scopeDialog"]),
                        o = nb(nj, n);
                    return (0, K.jsx)(ni, {
                        as: nL,
                        allowPinchZoom: !0,
                        shards: [o.contentRef],
                        children: (0, K.jsx)(tR.div, ta(eo({
                            "data-state": nW(o.open)
                        }, r), {
                            ref: t,
                            style: eo({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                nP = "DialogContent",
                nT = em.forwardRef(function(e, t) {
                    var n = nN(nP, e.__scopeDialog),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        a = e5(e, ["forceMount"]),
                        i = nb(nP, e.__scopeDialog);
                    return (0, K.jsx)(tA, {
                        present: o || i.open,
                        children: i.modal ? (0, K.jsx)(nO, ta(eo({}, a), {
                            ref: t
                        })) : (0, K.jsx)(nD, ta(eo({}, a), {
                            ref: t
                        }))
                    })
                });
            nT.displayName = nP;
            var nO = em.forwardRef(function(e, t) {
                    var n = nb(nP, e.__scopeDialog),
                        r = em.useRef(null),
                        o = tu(t, n.contentRef, r);
                    return em.useEffect(function() {
                        var e = r.current;
                        if (e) return np(e)
                    }, []), (0, K.jsx)(nM, ta(eo({}, e), {
                        ref: o,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: ti(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: ti(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: ti(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                nD = em.forwardRef(function(e, t) {
                    var n = nb(nP, e.__scopeDialog),
                        r = em.useRef(!1),
                        o = em.useRef(!1);
                    return (0, K.jsx)(nM, ta(eo({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var a, i;
                            null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (r.current || null == (i = n.triggerRef.current) || i.focus(), t.preventDefault()), r.current = !1, o.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (o.current = !0));
                            var a, i, l = t.target;
                            (null == (i = n.triggerRef.current) ? void 0 : i.contains(l)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && o.current && t.preventDefault()
                        }
                    }))
                }),
                nM = em.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        o = e.onOpenAutoFocus,
                        a = e.onCloseAutoFocus,
                        i = e5(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        l = nb(nP, n),
                        c = em.useRef(null),
                        s = tu(t, c);
                    return (0, tk.useFocusGuards)(), (0, K.jsxs)(K.Fragment, {
                        children: [(0, K.jsx)(tx.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: o,
                            onUnmountAutoFocus: a,
                            children: (0, K.jsx)(tb.DismissableLayer, ta(eo({
                                role: "dialog",
                                id: l.contentId,
                                "aria-describedby": l.descriptionId,
                                "aria-labelledby": l.titleId,
                                "data-state": nW(l.open)
                            }, i), {
                                ref: s,
                                onDismiss: function() {
                                    return l.onOpenChange(!1)
                                }
                            }))
                        }), (0, K.jsxs)(K.Fragment, {
                            children: [(0, K.jsx)(nX, {
                                titleId: l.titleId
                            }), (0, K.jsx)(nK, {
                                contentRef: c,
                                descriptionId: l.descriptionId
                            })]
                        })]
                    })
                }),
                n_ = "DialogTitle",
                nI = em.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e5(e, ["__scopeDialog"]),
                        o = nb(n_, n);
                    return (0, K.jsx)(tR.h2, ta(eo({
                        id: o.titleId
                    }, r), {
                        ref: t
                    }))
                });
            nI.displayName = n_;
            var nF = "DialogDescription";
            em.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = e5(e, ["__scopeDialog"]),
                    o = nb(nF, n);
                return (0, K.jsx)(tR.p, ta(eo({
                    id: o.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = nF;
            var nU = "DialogClose",
                nB = em.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e5(e, ["__scopeDialog"]),
                        o = nb(nU, n);
                    return (0, K.jsx)(tR.button, ta(eo({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: ti(e.onClick, function() {
                            return o.onOpenChange(!1)
                        })
                    }))
                });

            function nW(e) {
                return e ? "open" : "closed"
            }
            nB.displayName = nU;
            var nz = "DialogTitleWarning",
                nH = ev((c = {
                    contentName: nP,
                    titleName: n_,
                    docsSlug: "dialog"
                }, s = em.createContext(c), (u = function(e) {
                    var t = e.children,
                        n = e5(e, ["children"]),
                        r = em.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, K.jsx)(s.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = nz + "Provider", [u, function(e) {
                    var t = em.useContext(s);
                    if (t) return t;
                    if (void 0 !== c) return c;
                    throw Error("`".concat(e, "` must be used within `").concat(nz, "`"))
                }]), 2),
                nV = (nH[0], nH[1]),
                nX = function(e) {
                    var t = e.titleId,
                        n = nV(nz),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return em.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                nK = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = nV("DialogDescriptionWarning"),
                        o = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return em.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(o))
                    }, [o, t, n]), null
                };

            function nq(e) {
                var t, n, r = (t = e, (n = em.forwardRef(function(e, t) {
                        var n = e.children,
                            r = e5(e, ["children"]);
                        if (em.isValidElement(n)) {
                            var o, a, i, l, c, s = (c = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (c = (l = null == (i = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                u = function(e, t) {
                                    var n = eo({}, t);
                                    for (var r in t) ! function(r) {
                                        var o = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            var r = a.apply(void 0, tl(t));
                                            return o.apply(void 0, tl(t)), r
                                        } : o && (n[r] = o) : "style" === r ? n[r] = eo({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                                    }(r);
                                    return eo({}, e, n)
                                }(r, n.props);
                            return n.type !== em.Fragment && (u.ref = t ? ts(t, s) : s), em.cloneElement(n, u)
                        }
                        return em.Children.count(n) > 1 ? em.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    o = em.forwardRef(function(e, t) {
                        var n = e.children,
                            o = e5(e, ["children"]),
                            a = em.Children.toArray(n),
                            i = a.find(nG);
                        if (i) {
                            var l = i.props.children,
                                c = a.map(function(e) {
                                    return e !== i ? e : em.Children.count(l) > 1 ? em.Children.only(null) : em.isValidElement(l) ? l.props.children : null
                                });
                            return (0, K.jsx)(r, ta(eo({}, o), {
                                ref: t,
                                children: em.isValidElement(l) ? em.cloneElement(l, void 0, c) : null
                            }))
                        }
                        return (0, K.jsx)(r, ta(eo({}, o), {
                            ref: t,
                            children: n
                        }))
                    });
                return o.displayName = "".concat(e, ".Slot"), o
            }
            var nY = Symbol("radix.slottable");

            function nG(e) {
                return em.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === nY
            }
            var nZ = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = nq("Primitive.".concat(t)),
                        r = em.forwardRef(function(e, r) {
                            var o = e.asChild,
                                a = e5(e, ["asChild"]),
                                i = o ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, K.jsx)(i, ta(eo({}, a), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), ta(eo({}, e), er({}, t, r))
                }, {}),
                nQ = Object.freeze({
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
                nJ = em.forwardRef(function(e, t) {
                    return (0, K.jsx)(nZ.span, ta(eo({}, e), {
                        ref: t,
                        style: eo({}, nQ, e.style)
                    }))
                });
            nJ.displayName = "VisuallyHidden";
            var n$ = (0, em.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                n0 = function() {
                    var e = (0, em.useContext)(n$);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                n1 = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                n2 = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                n5 = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                n4 = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        o = e.size,
                        a = e.type,
                        i = void 0 === a ? "Default" : a,
                        l = e.isModal,
                        c = e.hasCloseAffordance,
                        s = e.closeLabel,
                        u = e.hasMarginTop,
                        d = void 0 === u || u,
                        f = e.hasMarginBottom,
                        p = void 0 === f || f,
                        v = e.hasDescription,
                        m = void 0 !== v && v,
                        h = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== h && h,
                        y = (0, em.useMemo)(function() {
                            return {
                                size: o,
                                isModal: l,
                                type: i,
                                hasCloseAffordance: c,
                                closeLabel: s,
                                hasMarginTop: d,
                                hasMarginBottom: p,
                                hasDescription: m
                            }
                        }, [o, l, i, c, s, d, p, m]);
                    return (0, em.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), eh().createElement(n$.Provider, {
                        value: y
                    }, eh().createElement(nx, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            n4.displayName = "Dialog";
            var n3 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    o = e.overlayClassName,
                    a = e.overlayStyle,
                    i = e.onOpenAutoFocus,
                    l = e5(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    c = n0(),
                    s = c.size,
                    u = c.isModal,
                    d = c.hasCloseAffordance,
                    f = c.closeLabel,
                    p = c.hasDescription,
                    v = e3("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", u && "bg-common-backdrop", o),
                    m = e3("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return eh().createElement(nR, null, eh().createElement(nA, {
                    className: v,
                    style: a
                }, eh().createElement(nT, eo({
                    className: m,
                    "data-size": s,
                    style: r,
                    onOpenAutoFocus: i
                }, !p && {
                    "aria-describedby": void 0
                }, l), d && eh().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, eh().createElement(nB, {
                    asChild: !0
                }, eh().createElement(to, {
                    variant: "OverMedia",
                    size: s,
                    isCircular: !0,
                    "aria-label": f
                }))), t)))
            };
            n3.displayName = "DialogContent";
            var n6 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e5(e, ["children", "className"]),
                    o = n0(),
                    a = o.size,
                    i = o.hasMarginTop,
                    l = o.hasMarginBottom,
                    c = e3(n1[a], i && n2[a], l && n5[a], n);
                return eh().createElement("div", eo({
                    className: c
                }, r), t)
            };
            n6.displayName = "DialogBody";
            var n9 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    o = e5(e, ["children", "className", "hidden"]),
                    a = eh().createElement(nI, eo({
                        className: n
                    }, o), t);
                return r ? eh().createElement(nJ, null, a) : a
            };
            n9.displayName = "DialogTitle";
            var n7 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e5(e, ["children", "className"]),
                    o = n0().size,
                    a = e3(n1[o], n5[o], n);
                return eh().createElement("div", eo({
                    className: a
                }, r), t)
            };
            n7.displayName = "DialogFooter";
            var n8 = function(e) {
                    var t = e.width,
                        n = e.height;
                    return eh().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, eh().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                re = Symbol.for("react.lazy"),
                rt = em[" use ".trim().toString()];

            function rn(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, e4._)(e)) === "object" && "$$typeof" in e && e.$$typeof === re && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, e4._)(t)) === "object" && null !== t && "then" in t
            }
            var rr = ((e = em.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e5(e, ["children"]);
                    if (rn(n) && "function" == typeof rt && (n = rt(n._payload)), em.isValidElement(n)) {
                        var o, a, i, l, c, s = (c = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (c = (l = null == (i = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                            u = function(e, t) {
                                var n = eo({}, t);
                                for (var r in t) ! function(r) {
                                    var o = e[r],
                                        a = t[r];
                                    /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = a.apply(void 0, tl(t));
                                        return o.apply(void 0, tl(t)), r
                                    } : o && (n[r] = o) : "style" === r ? n[r] = eo({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                                }(r);
                                return eo({}, e, n)
                            }(r, n.props);
                        return n.type !== em.Fragment && (u.ref = t ? ts(t, s) : s), em.cloneElement(n, u)
                    }
                    return em.Children.count(n) > 1 ? em.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), d = e, (f = em.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e5(e, ["children"]);
                    rn(n) && "function" == typeof rt && (n = rt(n._payload));
                    var o = em.Children.toArray(n),
                        a = o.find(ra);
                    if (a) {
                        var i = a.props.children,
                            l = o.map(function(e) {
                                return e !== a ? e : em.Children.count(i) > 1 ? em.Children.only(null) : em.isValidElement(i) ? i.props.children : null
                            });
                        return (0, K.jsx)(d, ta(eo({}, r), {
                            ref: t,
                            children: em.isValidElement(i) ? em.cloneElement(i, void 0, l) : null
                        }))
                    }
                    return (0, K.jsx)(d, ta(eo({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), f),
                ro = Symbol("radix.slottable");

            function ra(e) {
                return em.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ro
            }
            var ri = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                rl = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                rc = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                rs = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                ru = (0, em.forwardRef)(function(e, t) {
                    var n = e8([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        a = r.children,
                        i = r.className,
                        l = r.style,
                        c = r.isDisabled,
                        s = void 0 !== c && c,
                        u = r.isLoading,
                        d = void 0 !== u && u,
                        f = r.icon,
                        p = r.size,
                        v = void 0 === p ? "Large" : p,
                        m = r.variant,
                        h = void 0 === m ? "Emphasis" : m,
                        g = r.asChild,
                        y = e5(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = ev(o, 1)[0],
                        x = e3("foundation-web-button", s ? "opacity-[0.5]" : [e6, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", rl[v], s ? rs[h] : rc[h], i),
                        w = eo({
                            textDecoration: "none"
                        }, l),
                        S = function(e) {
                            return eh().createElement(eh().Fragment, null, eh().createElement(e9, null), d && eh().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, eh().createElement(n8, {
                                width: ri[v],
                                height: ri[v]
                            })), eh().createElement("span", {
                                className: e3("flex items-center min-width-0", "Large" === v || "Medium" === v ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, f && eh().createElement(tt, {
                                name: f,
                                size: v
                            }), eh().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        y.as;
                        var C = e5(y, ["as"]),
                            E = eh().Children.only(a);
                        return eh().createElement(rr, ta(eo({
                            ref: b
                        }, C), {
                            className: x,
                            style: w,
                            "aria-disabled": s || void 0
                        }), eh().cloneElement(E, {}, S(E.props.children)))
                    }
                    if ("a" === y.as) {
                        y.as;
                        var N = y.href,
                            R = e5(y, ["as", "href"]);
                        return eh().createElement("a", ta(eo({
                            ref: b
                        }, R), {
                            "aria-disabled": s,
                            href: s ? void 0 : N,
                            className: x,
                            style: w
                        }), S(a))
                    }
                    y.as;
                    var j = e5(y, ["as"]);
                    return eh().createElement("button", ta(eo({
                        ref: b,
                        type: "button"
                    }, j), {
                        disabled: s,
                        className: x,
                        style: w
                    }), S(a))
                }),
                rd = window.Roblox["core-scripts"].http.http,
                rf = function(e, t) {
                    var n = "".concat(eV().apiGatewayUrl, "/access-management/v1/upsell-feature-access"),
                        r = new URLSearchParams({
                            featureName: e,
                            namespace: t
                        });
                    return {
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(n, "?").concat(r.toString())
                    }
                },
                rp = '<a href="https://en.help.roblox.com/hc/articles/28943243301780" target="_blank" rel="noreferrer" class="text-link">',
                rv = "<a href=",
                rm = function(e) {
                    return " onclick=\"if(window.location.pathname.includes('/my/account')){event.preventDefault();window.location.href='".concat(e, '\';window.location.reload();}" class="text-link">')
                },
                rh = "</a>",
                rg = "<br />",
                ry = function(e) {
                    var t = e.showModal,
                        n = e.onModalClose,
                        r = e.translate,
                        o = e.intl,
                        a = (0, q.useQuery)({
                            queryKey: ["yourPrivacyChoicesModal"],
                            queryFn: function() {
                                return ew(function() {
                                    var e, t, n, r, o, a;
                                    return eS(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (n = null != (e = null == (t = (0, eJ.authenticatedUser)()) ? void 0 : t.isAuthenticated) && e, r = !!navigator.globalPrivacyControl, !n) return [3, 2];
                                                return [4, ew(function() {
                                                    var e;
                                                    return eS(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return e = {
                                                                    withCredentials: !0,
                                                                    url: "".concat(eV().userSettingsApi, "/v1/user-settings/gpc")
                                                                }, [4, rd.post(e)];
                                                            case 1:
                                                                return t.sent(), [2]
                                                        }
                                                    })
                                                })()];
                                            case 1:
                                                i.sent(), i.label = 2;
                                            case 2:
                                                if (o = !1, !n) return [3, 4];
                                                return [4, ew(function() {
                                                    var e;
                                                    return eS(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return e = rf("ShouldShowAdsSettings", "account_management/UserSettingsPolicy"), [4, rd.get(e)];
                                                            case 1:
                                                                return [2, t.sent().data]
                                                        }
                                                    })
                                                })()];
                                            case 3:
                                                o = "Granted" === i.sent().access, i.label = 4;
                                            case 4:
                                                if (a = !1, !n) return [3, 6];
                                                return [4, ew(function() {
                                                    return eS(this, function(e) {
                                                        switch (e.label) {
                                                            case 0:
                                                                return [4, rd.get({
                                                                    retryable: !0,
                                                                    withCredentials: !0,
                                                                    url: "".concat(eV().userSettingsApi, "/v1/user-settings")
                                                                })];
                                                            case 1:
                                                                return [2, e.sent().data]
                                                        }
                                                    })
                                                })()];
                                            case 5:
                                                a = "Enabled" === i.sent().allowSellShareData, i.label = 6;
                                            case 6:
                                                return [2, {
                                                    isGpcDetected: r,
                                                    canUserManageAdsSettings: o,
                                                    isAdsSellShareDataEnabled: a
                                                }]
                                        }
                                    })
                                })()
                            },
                            enabled: t,
                            cacheTime: 0
                        }),
                        i = a.data,
                        l = a.isLoading,
                        c = a.isError;
                    return (0, K.jsx)(n4, {
                        open: t,
                        onOpenChange: n,
                        size: "Small",
                        isModal: !0,
                        hasCloseAffordance: !0,
                        closeLabel: "Action.Close",
                        children: (0, K.jsx)(n3, {
                            children: (0, K.jsxs)(eh().Fragment, {
                                children: [(0, K.jsxs)(n6, {
                                    children: [l ? (0, K.jsx)(n9, {
                                        hidden: !0,
                                        className: "text-heading-small",
                                        children: r("Description.Loading")
                                    }) : (0, K.jsx)(n9, {
                                        className: "text-heading-small",
                                        children: c ? r("Title.Error") : i.isGpcDetected ? r("Title.GpcDetected") : r("Title.NoGpcDetected")
                                    }), function() {
                                        if (l) return (0, K.jsx)(eN.Loading, {});
                                        var e, t = (e = o.getRobloxLocale(), (0, e2.getUrlWithLocale)("/my/account#!/privacy/AdPreferences", e)),
                                            n = r("Body.Error"),
                                            a = r("Body.GpcMissingSettingIneligible", {
                                                lineBreak: rg,
                                                aTagStart: rp,
                                                aTagEnd: rh
                                            }),
                                            s = r("Body.GpcMissingSettingEligible", {
                                                lineBreak: rg,
                                                aTagWithHref: rv,
                                                link: t,
                                                hrefEnd: rm(t),
                                                aTagEnd: rh
                                            }),
                                            u = r("Body.GpcDetectedSettingEnabledIneligible", {
                                                lineBreak: rg,
                                                aTagStart: rp,
                                                aTagEnd: rh
                                            }),
                                            d = r("Body.GpcDetectedSettingEnabledEligible", {
                                                lineBreak: rg,
                                                aTagWithHref: rv,
                                                link: t,
                                                hrefEnd: rm(t),
                                                aTagEnd: rh
                                            }),
                                            f = r("Body.GpcDetectedSettingDisabledIneligible", {
                                                lineBreak: rg,
                                                aTagStart: rp,
                                                aTagEnd: rh
                                            }),
                                            p = r("Body.GpcDetectedSettingDisabledEligible", {
                                                lineBreak: rg,
                                                aTagWithHref: rv,
                                                link: t,
                                                hrefEnd: rm(t),
                                                aTagEnd: rh
                                            }),
                                            v = c ? n : i.isGpcDetected ? i.isAdsSellShareDataEnabled ? i.canUserManageAdsSettings ? d : u : i.canUserManageAdsSettings ? p : f : i.canUserManageAdsSettings ? s : a;
                                        return (0, K.jsx)("div", {
                                            className: "text-body-medium",
                                            dangerouslySetInnerHTML: {
                                                __html: v
                                            }
                                        })
                                    }()]
                                }), !l && (0, K.jsx)(n7, {
                                    className: "width-full",
                                    children: (0, K.jsx)(ru, {
                                        className: "width-full",
                                        size: "Large",
                                        variant: "Emphasis",
                                        onClick: n,
                                        children: r("Action.Ok")
                                    })
                                })]
                            })
                        })
                    })
                },
                rb = function() {
                    return ew(function() {
                        return eS(this, function(e) {
                            switch (e.label) {
                                case 0:
                                    return e.trys.push([0, 2, , 3]), [4, (0, e0.callBehaviour)("footer-ui")];
                                case 1:
                                    return [2, e.sent().IsPrivacyChoiceModalEnabled];
                                case 2:
                                    return e.sent(), [2, !1];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                };

            function rx(e) {
                var t = e.translate,
                    n = e.intl,
                    r = ev((0, em.useState)(!1), 2),
                    o = r[0],
                    a = r[1],
                    i = (0, q.useQuery)({
                        queryKey: ["isYourPrivacyChoicesModalEnabled"],
                        queryFn: rb,
                        placeholderData: !1
                    }).data,
                    l = J,
                    c = !1,
                    s = document.getElementById("footer-container");
                if (null != s) {
                    var u = s.getAttribute("data-is-giftcards-footer-enabled");
                    null != u && (c = "true" === u.toLowerCase())
                }
                c && (l = $);
                var d = l.map(function(e) {
                    return (0, K.jsx)("li", {
                        className: "footer-link",
                        children: "your-privacy-choices" === e.name && i ? (0, K.jsxs)("button", {
                            onClick: function() {
                                return a(!0)
                            },
                            className: "text-footer-nav footer-button-link",
                            type: "button",
                            children: [t(e.labelTranslationKey), (0, K.jsx)("img", {
                                src: e.postfixIcon,
                                alt: "",
                                className: "footer-postfixIcon"
                            })]
                        }) : (0, K.jsxs)("a", {
                            href: el.urlService.getUrlWithLocale(e.path, n.getRobloxLocale()),
                            className: ey()("text-footer-nav", e.cssClass),
                            target: "_blank",
                            rel: "noreferrer",
                            onClick: function(t) {
                                var n;
                                return n = e.name, void(0, eb.sendEventWithTarget)("PageFooter", "click", {
                                    destination: "".concat(n),
                                    source: "".concat(t.currentTarget.ownerDocument.location.pathname)
                                }, eb.targetTypes.WWW)
                            },
                            children: [t(e.labelTranslationKey), e.postfixIcon ? (0, K.jsx)("img", {
                                src: e.postfixIcon,
                                alt: "",
                                className: "footer-postfixIcon"
                            }) : ""]
                        })
                    }, e.name)
                });
                return (0, K.jsxs)(eh().Fragment, {
                    children: [(0, K.jsxs)("ul", {
                        className: "row footer-links flex flex-wrap justify-center padding-bottom-xxsmall",
                        children: [d, (0, K.jsx)("li", {
                            children: (0, K.jsx)(e1, {
                                translate: t
                            })
                        })]
                    }), (0, K.jsx)(ry, {
                        showModal: o,
                        onModalClose: function() {
                            return a(!1)
                        },
                        translate: t,
                        intl: n
                    })]
                })
            }

            function rw(e) {
                return (rw = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function rS() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (rS = function() {
                    return !!e
                })()
            }
            rx.propTypes = {
                translate: et().func.isRequired,
                intl: et().shape({
                    getRobloxLocale: et().func.isRequired
                }).isRequired
            };

            function rC(e, t) {
                return (rC = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }
            var rE = window.CoreRobloxUtilities,
                rN = 0,
                rR = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, em.useRef)();
                    return t.current || (rN += 1, t.current = "".concat(e).concat(rN)), t.current
                };

            function rj(e) {
                var t = e.className;
                return eh().createElement("svg", {
                    xmlns: "http://www.w3.org/2000/svg",
                    width: "13",
                    height: "6",
                    viewBox: "0 0 13 6",
                    fill: "none",
                    className: e3("block", t),
                    style: {
                        marginTop: -1
                    }
                }, eh().createElement("path", {
                    d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                    fill: "currentColor"
                }))
            }

            function rA(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function rL(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function rk() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = rL(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : rL(t[e], null)
                        }
                    }
                }
            }

            function rP() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return em.useCallback(rk.apply(void 0, tl(t)), t)
            }

            function rT(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return em.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return em.useMemo(function() {
                                return er({}, "__scope".concat(e), ta(eo({}, n), er({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var o = em.createContext(r),
                        a = n.length;
                    n = tl(n).concat([r]);
                    var i = function(t) {
                        var n, r = t.scope,
                            i = t.children,
                            l = e5(t, ["scope", "children"]),
                            c = (null == r || null == (n = r[e]) ? void 0 : n[a]) || o,
                            s = em.useMemo(function() {
                                return l
                            }, Object.values(l));
                        return (0, K.jsx)(c.Provider, {
                            value: s,
                            children: i
                        })
                    };
                    return i.displayName = t + "Provider", [i, function(n, i) {
                        var l, c = (null == i || null == (l = i[e]) ? void 0 : l[a]) || o,
                            s = em.useContext(c);
                        if (s) return s;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, rO.apply(void 0, [r].concat(tl(t)))]
            }

            function rO() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var o = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                o = n.scopeName;
                            return eo({}, e, r(t)["__scope".concat(o)])
                        }, {});
                        return em.useMemo(function() {
                            return er({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return o.scopeName = r.scopeName, o
            }
            var rD = (null == (X = globalThis) ? void 0 : X.document) ? em.useLayoutEffect : function() {},
                rM = em["useId".toString()] || function() {},
                r_ = 0,
                rI = ["top", "right", "bottom", "left"],
                rF = Math.min,
                rU = Math.max,
                rB = Math.round,
                rW = Math.floor,
                rz = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                rH = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                rV = {
                    start: "end",
                    end: "start"
                };

            function rX(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function rK(e) {
                return e.split("-")[0]
            }

            function rq(e) {
                return e.split("-")[1]
            }

            function rY(e) {
                return "x" === e ? "y" : "x"
            }

            function rG(e) {
                return "y" === e ? "height" : "width"
            }
            var rZ = new Set(["top", "bottom"]);

            function rQ(e) {
                return rZ.has(rK(e)) ? "y" : "x"
            }

            function rJ(e) {
                return e.replace(/start|end/g, function(e) {
                    return rV[e]
                })
            }
            var r$ = ["left", "right"],
                r0 = ["right", "left"],
                r1 = ["top", "bottom"],
                r2 = ["bottom", "top"];

            function r5(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return rH[e]
                })
            }

            function r4(e) {
                return "number" != typeof e ? eo({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, e) : {
                    top: e,
                    right: e,
                    bottom: e,
                    left: e
                }
            }

            function r3(e) {
                var t = e.x,
                    n = e.y,
                    r = e.width,
                    o = e.height;
                return {
                    width: r,
                    height: o,
                    top: n,
                    left: t,
                    right: t + r,
                    bottom: n + o,
                    x: t,
                    y: n
                }
            }

            function r6(e, t, n) {
                var r, o = e.reference,
                    a = e.floating,
                    i = rQ(t),
                    l = rY(rQ(t)),
                    c = rG(l),
                    s = rK(t),
                    u = "y" === i,
                    d = o.x + o.width / 2 - a.width / 2,
                    f = o.y + o.height / 2 - a.height / 2,
                    p = o[c] / 2 - a[c] / 2;
                switch (s) {
                    case "top":
                        r = {
                            x: d,
                            y: o.y - a.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: d,
                            y: o.y + o.height
                        };
                        break;
                    case "right":
                        r = {
                            x: o.x + o.width,
                            y: f
                        };
                        break;
                    case "left":
                        r = {
                            x: o.x - a.width,
                            y: f
                        };
                        break;
                    default:
                        r = {
                            x: o.x,
                            y: o.y
                        }
                }
                switch (rq(t)) {
                    case "start":
                        r[l] -= p * (n && u ? -1 : 1);
                        break;
                    case "end":
                        r[l] += p * (n && u ? -1 : 1)
                }
                return r
            }

            function r9(e, t) {
                return ew(function() {
                    var n, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A, L, k, P, T;
                    return eS(this, function(O) {
                        switch (O.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, o = e.y, a = e.platform, i = e.rects, l = e.elements, c = e.strategy, d = void 0 === (u = (s = rX(t, e)).boundary) ? "clippingAncestors" : u, p = void 0 === (f = s.rootBoundary) ? "viewport" : f, m = void 0 === (v = s.elementContext) ? "floating" : v, g = void 0 !== (h = s.altBoundary) && h, b = r4(void 0 === (y = s.padding) ? 0 : y), x = "floating" === m ? "reference" : "floating", w = l[g ? x : m], C = a.getClippingRect, E = {}, [4, null == a.isElement ? void 0 : a.isElement(w)];
                            case 1:
                                if (!(null == (n = O.sent()) || n)) return [3, 2];
                                return N = w, [3, 5];
                            case 2:
                                if (R = w.contextElement) return [3, 4];
                                return [4, null == a.getDocumentElement ? void 0 : a.getDocumentElement(l.floating)];
                            case 3:
                                R = O.sent(), O.label = 4;
                            case 4:
                                N = R, O.label = 5;
                            case 5:
                                return [4, C.apply(a, [(E.element = N, E.boundary = d, E.rootBoundary = p, E.strategy = c, E)])];
                            case 6:
                                return S = r3.apply(void 0, [O.sent()]), j = "floating" === m ? {
                                    x: r,
                                    y: o,
                                    width: i.floating.width,
                                    height: i.floating.height
                                } : i.reference, [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(l.floating)];
                            case 7:
                                return A = O.sent(), [4, null == a.isElement ? void 0 : a.isElement(A)];
                            case 8:
                                if (!O.sent()) return [3, 10];
                                return [4, null == a.getScale ? void 0 : a.getScale(A)];
                            case 9:
                                return k = O.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                k = {
                                    x: 1,
                                    y: 1
                                }, O.label = 11;
                            case 11:
                                if (L = k, !a.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, a.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: l,
                                    rect: j,
                                    offsetParent: A,
                                    strategy: c
                                })];
                            case 12:
                                return T = O.sent(), [3, 14];
                            case 13:
                                T = j, O.label = 14;
                            case 14:
                                return P = r3.apply(void 0, [T]), [2, {
                                    top: (S.top - P.top + b.top) / L.y,
                                    bottom: (P.bottom - S.bottom + b.bottom) / L.y,
                                    left: (S.left - P.left + b.left) / L.x,
                                    right: (P.right - S.right + b.right) / L.x
                                }]
                        }
                    })
                })()
            }

            function r7(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function r8(e) {
                return rI.some(function(t) {
                    return e[t] >= 0
                })
            }
            var oe = new Set(["left", "top"]);

            function ot() {
                return "u" > typeof window
            }

            function on(e) {
                return oa(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function or(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function oo(e) {
                var t;
                return null == (t = (oa(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function oa(e) {
                return !!ot() && (tz(e, Node) || tz(e, or(e).Node))
            }

            function oi(e) {
                return !!ot() && (tz(e, Element) || tz(e, or(e).Element))
            }

            function ol(e) {
                return !!ot() && (tz(e, HTMLElement) || tz(e, or(e).HTMLElement))
            }

            function oc(e) {
                return !(!ot() || "u" < typeof ShadowRoot) && (tz(e, ShadowRoot) || tz(e, or(e).ShadowRoot))
            }
            var os = new Set(["inline", "contents"]);

            function ou(e) {
                var t = ow(e),
                    n = t.overflow,
                    r = t.overflowX,
                    o = t.overflowY,
                    a = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + o + r) && !os.has(a)
            }
            var od = new Set(["table", "td", "th"]),
                of = [":popover-open", ":modal"];

            function op(e) {
                return of.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var ov = ["transform", "translate", "scale", "rotate", "perspective"],
                om = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                oh = ["paint", "layout", "strict", "content"];

            function og(e) {
                var t = oy(),
                    n = oi(e) ? ow(e) : e;
                return ov.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || om.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || oh.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function oy() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var ob = new Set(["html", "body", "#document"]);

            function ox(e) {
                return ob.has(on(e))
            }

            function ow(e) {
                return or(e).getComputedStyle(e)
            }

            function oS(e) {
                return oi(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function oC(e) {
                if ("html" === on(e)) return e;
                var t = e.assignedSlot || e.parentNode || oc(e) && e.host || oo(e);
                return oc(t) ? t.host : t
            }

            function oE(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, o = function e(t) {
                        var n = oC(t);
                        return ox(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : ol(n) && ou(n) ? n : e(n)
                    }(e),
                    a = o === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    i = or(o);
                if (a) {
                    var l = oN(i);
                    return t.concat(i, i.visualViewport || [], ou(o) ? o : [], l && n ? oE(l) : [])
                }
                return t.concat(o, oE(o, [], n))
            }

            function oN(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function oR(e) {
                var t = ow(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    o = ol(e),
                    a = o ? e.offsetWidth : n,
                    i = o ? e.offsetHeight : r,
                    l = rB(n) !== a || rB(r) !== i;
                return l && (n = a, r = i), {
                    width: n,
                    height: r,
                    $: l
                }
            }

            function oj(e) {
                return oi(e) ? e : e.contextElement
            }

            function oA(e) {
                var t = oj(e);
                if (!ol(t)) return rz(1);
                var n = t.getBoundingClientRect(),
                    r = oR(t),
                    o = r.width,
                    a = r.height,
                    i = r.$,
                    l = (i ? rB(n.width) : n.width) / o,
                    c = (i ? rB(n.height) : n.height) / a;
                return l && Number.isFinite(l) || (l = 1), c && Number.isFinite(c) || (c = 1), {
                    x: l,
                    y: c
                }
            }
            var oL = rz(0);

            function ok(e) {
                var t = or(e);
                return oy() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : oL
            }

            function oP(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var o, a = e.getBoundingClientRect(),
                    i = oj(e),
                    l = rz(1);
                t && (r ? oi(r) && (l = oA(r)) : l = oA(e));
                var c = (void 0 === (o = n) && (o = !1), r && (!o || r === or(i)) && o) ? ok(i) : rz(0),
                    s = (a.left + c.x) / l.x,
                    u = (a.top + c.y) / l.y,
                    d = a.width / l.x,
                    f = a.height / l.y;
                if (i)
                    for (var p = or(i), v = r && oi(r) ? or(r) : r, m = p, h = oN(m); h && r && v !== m;) {
                        var g = oA(h),
                            y = h.getBoundingClientRect(),
                            b = ow(h),
                            x = y.left + (h.clientLeft + parseFloat(b.paddingLeft)) * g.x,
                            w = y.top + (h.clientTop + parseFloat(b.paddingTop)) * g.y;
                        s *= g.x, u *= g.y, d *= g.x, f *= g.y, s += x, u += w, h = oN(m = or(h))
                    }
                return r3({
                    width: d,
                    height: f,
                    x: s,
                    y: u
                })
            }

            function oT(e, t) {
                var n = oS(e).scrollLeft;
                return t ? t.left + n : oP(oo(e)).left + n
            }

            function oO(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - oT(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var oD = new Set(["absolute", "fixed"]);

            function oM(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = or(e),
                        r = oo(e),
                        o = n.visualViewport,
                        a = r.clientWidth,
                        i = r.clientHeight,
                        l = 0,
                        c = 0;
                    if (o) {
                        a = o.width, i = o.height;
                        var s = oy();
                        (!s || s && "fixed" === t) && (l = o.offsetLeft, c = o.offsetTop)
                    }
                    var u = oT(r);
                    if (u <= 0) {
                        var d = r.ownerDocument,
                            f = d.body,
                            p = getComputedStyle(f),
                            v = "CSS1Compat" === d.compatMode && parseFloat(p.marginLeft) + parseFloat(p.marginRight) || 0,
                            m = Math.abs(r.clientWidth - f.clientWidth - v);
                        m <= 25 && (a -= m)
                    } else u <= 25 && (a += u);
                    return {
                        width: a,
                        height: i,
                        x: l,
                        y: c
                    }
                }(e, n);
                else if ("document" === t) o = oo(e), a = oo(o), i = oS(o), l = o.ownerDocument.body, c = rU(a.scrollWidth, a.clientWidth, l.scrollWidth, l.clientWidth), s = rU(a.scrollHeight, a.clientHeight, l.scrollHeight, l.clientHeight), u = -i.scrollLeft + oT(o), d = -i.scrollTop, "rtl" === ow(l).direction && (u += rU(a.clientWidth, l.clientWidth) - c), r = {
                    width: c,
                    height: s,
                    x: u,
                    y: d
                };
                else if (oi(t)) p = (f = oP(t, !0, "fixed" === n)).top + t.clientTop, v = f.left + t.clientLeft, m = ol(t) ? oA(t) : rz(1), r = {
                    width: t.clientWidth * m.x,
                    height: t.clientHeight * m.y,
                    x: v * m.x,
                    y: p * m.y
                };
                else {
                    var r, o, a, i, l, c, s, u, d, f, p, v, m, h = ok(e);
                    r = {
                        x: t.x - h.x,
                        y: t.y - h.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return r3(r)
            }

            function o_(e, t, n) {
                var r = ol(t),
                    o = oo(t),
                    a = "fixed" === n,
                    i = oP(e, !0, a, t),
                    l = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    c = rz(0);
                if (r || !r && !a)
                    if (("body" !== on(t) || ou(o)) && (l = oS(t)), r) {
                        var s = oP(t, !0, a, t);
                        c.x = s.x + t.clientLeft, c.y = s.y + t.clientTop
                    } else o && (c.x = oT(o));
                a && !r && o && (c.x = oT(o));
                var u = !o || r || a ? rz(0) : oO(o, l);
                return {
                    x: i.left + l.scrollLeft - c.x - u.x,
                    y: i.top + l.scrollTop - c.y - u.y,
                    width: i.width,
                    height: i.height
                }
            }

            function oI(e) {
                return "static" === ow(e).position
            }

            function oF(e, t) {
                if (!ol(e) || "fixed" === ow(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return oo(e) === n && (n = n.ownerDocument.body), n
            }

            function oU(e, t) {
                var n, r = or(e);
                if (op(e)) return r;
                if (!ol(e)) {
                    for (var o = oC(e); o && !ox(o);) {
                        if (oi(o) && !oI(o)) return o;
                        o = oC(o)
                    }
                    return r
                }
                for (var a = oF(e, t); a && (n = a, od.has(on(n))) && oI(a);) a = oF(a, t);
                return a && ox(a) && oI(a) && !og(a) ? r : a || function(e) {
                    for (var t = oC(e); ol(t) && !ox(t);) {
                        if (og(t)) return t;
                        if (op(t)) break;
                        t = oC(t)
                    }
                    return null
                }(e) || r
            }
            var oB = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        o = "fixed" === e.strategy,
                        a = oo(r),
                        i = !!t && op(t.floating);
                    if (r === a || i && o) return n;
                    var l = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        c = rz(1),
                        s = rz(0),
                        u = ol(r);
                    if ((u || !u && !o) && (("body" !== on(r) || ou(a)) && (l = oS(r)), ol(r))) {
                        var d = oP(r);
                        c = oA(r), s.x = d.x + r.clientLeft, s.y = d.y + r.clientTop
                    }
                    var f = !a || u || o ? rz(0) : oO(a, l);
                    return {
                        width: n.width * c.x,
                        height: n.height * c.y,
                        x: n.x * c.x - l.scrollLeft * c.x + s.x + f.x,
                        y: n.y * c.y - l.scrollTop * c.y + s.y + f.y
                    }
                },
                getDocumentElement: oo,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        o = e.strategy,
                        a = tl("clippingAncestors" === n ? op(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = oE(e, [], !1).filter(function(e) {
                                    return oi(e) && "body" !== on(e)
                                }), o = null, a = "fixed" === ow(e).position, i = a ? oC(e) : e; oi(i) && !ox(i);) {
                                var l = ow(i),
                                    c = og(i);
                                c || "fixed" !== l.position || (o = null), (a ? !c && !o : !c && "static" === l.position && !!o && oD.has(o.position) || ou(i) && !c && function e(t, n) {
                                    var r = oC(t);
                                    return !(r === n || !oi(r) || ox(r)) && ("fixed" === ow(r).position || e(r, n))
                                }(e, i)) ? r = r.filter(function(e) {
                                    return e !== i
                                }) : o = l, i = oC(i)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        i = a[0],
                        l = a.reduce(function(e, n) {
                            var r = oM(t, n, o);
                            return e.top = rU(r.top, e.top), e.right = rF(r.right, e.right), e.bottom = rF(r.bottom, e.bottom), e.left = rU(r.left, e.left), e
                        }, oM(t, i, o));
                    return {
                        width: l.right - l.left,
                        height: l.bottom - l.top,
                        x: l.left,
                        y: l.top
                    }
                },
                getOffsetParent: oU,
                getElementRects: function(e) {
                    return ew(function() {
                        var t, n, r, o;
                        return eS(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return t = this.getOffsetParent || oU, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = a.sent(), r = {}, o = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = o_.apply(void 0, o.concat([a.sent(), e.strategy])), r.floating = {
                                        x: 0,
                                        y: 0,
                                        width: n.width,
                                        height: n.height
                                    }, r)]
                            }
                        })
                    }).call(this)
                },
                getClientRects: function(e) {
                    return Array.from(e.getClientRects())
                },
                getDimensions: function(e) {
                    var t = oR(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: oA,
                isElement: oi,
                isRTL: function(e) {
                    return "rtl" === ow(e).direction
                }
            };

            function oW(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function oz(e, t, n, r) {
                void 0 === r && (r = {});
                var o, a = r.ancestorScroll,
                    i = void 0 === a || a,
                    l = r.ancestorResize,
                    c = void 0 === l || l,
                    s = r.elementResize,
                    u = void 0 === s ? "function" == typeof ResizeObserver : s,
                    d = r.layoutShift,
                    f = void 0 === d ? "function" == typeof IntersectionObserver : d,
                    p = r.animationFrame,
                    v = void 0 !== p && p,
                    m = oj(e),
                    h = i || c ? tl(m ? oE(m) : []).concat(tl(oE(t))) : [];
                h.forEach(function(e) {
                    i && e.addEventListener("scroll", n, {
                        passive: !0
                    }), c && e.addEventListener("resize", n)
                });
                var g = m && f ? function(e, t) {
                        var n, r = null,
                            o = oo(e);

                        function a() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function i(l, c) {
                            void 0 === l && (l = !1), void 0 === c && (c = 1), a();
                            var s = e.getBoundingClientRect(),
                                u = s.left,
                                d = s.top,
                                f = s.width,
                                p = s.height;
                            if (l || t(), f && p) {
                                var v = {
                                        rootMargin: -rW(d) + "px " + -rW(o.clientWidth - (u + f)) + "px " + -rW(o.clientHeight - (d + p)) + "px " + -rW(u) + "px",
                                        threshold: rU(0, rF(1, c)) || 1
                                    },
                                    m = !0;
                                try {
                                    r = new IntersectionObserver(h, ta(eo({}, v), {
                                        root: o.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(h, v)
                                }
                                r.observe(e)
                            }

                            function h(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== c) {
                                    if (!m) return i();
                                    r ? i(!1, r) : n = setTimeout(function() {
                                        i(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || oW(s, e.getBoundingClientRect()) || i(), m = !1
                            }
                        }(!0), a
                    }(m, n) : null,
                    y = -1,
                    b = null;
                u && (b = new ResizeObserver(function(e) {
                    var r = ev(e, 1)[0];
                    r && r.target === m && b && (b.unobserve(t), cancelAnimationFrame(y), y = requestAnimationFrame(function() {
                        var e;
                        null == (e = b) || e.observe(t)
                    })), n()
                }), m && !v && b.observe(m), b.observe(t));
                var x = v ? oP(e) : null;
                return v && function t() {
                        var r = oP(e);
                        x && !oW(x, r) && n(), x = r, o = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        h.forEach(function(e) {
                            i && e.removeEventListener("scroll", n), c && e.removeEventListener("resize", n)
                        }), null == g || g(), null == (e = b) || e.disconnect(), b = null, v && cancelAnimationFrame(o)
                    }
            }
            var oH = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return ew(function() {
                                var n, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A, L, k, P, T, O, D, M, _, I, F;
                                return eS(this, function(U) {
                                    switch (U.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, o = t.placement, a = t.rects, i = t.platform, l = t.elements, c = t.middlewareData, u = (s = rX(e, t) || {}).element, f = void 0 === (d = s.padding) ? 0 : d, null == u) return [2, {}];
                                            return p = r4(f), v = {
                                                x: n,
                                                y: r
                                            }, h = rG(m = rY(rQ(o))), [4, i.getDimensions(u)];
                                        case 1:
                                            return g = U.sent(), b = (y = "y" === m) ? "top" : "left", x = y ? "bottom" : "right", w = y ? "clientHeight" : "clientWidth", S = a.reference[h] + a.reference[m] - v[m] - a.floating[h], C = v[m] - a.reference[m], [4, null == i.getOffsetParent ? void 0 : i.getOffsetParent(u)];
                                        case 2:
                                            if (R = !(N = (E = U.sent()) ? E[w] : 0)) return [3, 4];
                                            return [4, null == i.isElement ? void 0 : i.isElement(E)];
                                        case 3:
                                            R = !U.sent(), U.label = 4;
                                        case 4:
                                            return R && (N = l.floating[w] || a.floating[h]), j = S / 2 - C / 2, A = N / 2 - g[h] / 2 - 1, L = rF(p[b], A), k = rF(p[x], A), P = L, T = N - g[h] - k, D = rU(P, rF(O = N / 2 - g[h] / 2 + j, T)), _ = (M = !c.arrow && null != rq(o) && O !== D && a.reference[h] / 2 - (O < P ? L : k) - g[h] / 2 < 0) ? O < P ? O - P : O - T : 0, [2, (er(F = {}, m, v[m] + _), er(F, "data", eo((er(I = {}, m, D), er(I, "centerOffset", O - D - _), I), M && {
                                                alignmentOffset: _
                                            })), er(F, "reset", M), F)]
                                    }
                                })
                            })()
                        }
                    }
                },
                oV = function(e, t, n) {
                    var r, o = new Map,
                        a = eo({
                            platform: oB
                        }, n),
                        i = ta(eo({}, a.platform), {
                            _c: o
                        });
                    return r = ta(eo({}, a), {
                        platform: i
                    }), ew(function() {
                        var n, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A;
                        return eS(this, function(L) {
                            switch (L.label) {
                                case 0:
                                    return o = void 0 === (n = r.placement) ? "bottom" : n, i = void 0 === (a = r.strategy) ? "absolute" : a, c = void 0 === (l = r.middleware) ? [] : l, s = r.platform, u = c.filter(Boolean), [4, null == s.isRTL ? void 0 : s.isRTL(t)];
                                case 1:
                                    return d = L.sent(), [4, s.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: i
                                    })];
                                case 2:
                                    v = (p = r6(f = L.sent(), o, d)).x, m = p.y, h = o, g = {}, y = 0, b = 0, L.label = 3;
                                case 3:
                                    if (!(b < u.length)) return [3, 11];
                                    return w = (x = u[b]).name, [4, (0, x.fn)({
                                        x: v,
                                        y: m,
                                        initialPlacement: o,
                                        placement: h,
                                        strategy: i,
                                        middlewareData: g,
                                        rects: f,
                                        platform: s,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (C = (S = L.sent()).x, E = S.y, N = S.data, R = S.reset, v = null != C ? C : v, m = null != E ? E : m, g = ta(eo({}, g), er({}, w, eo({}, g[w], N))), !(R && y <= 50)) return [3, 10];
                                    if (y++, (void 0 === R ? "undefined" : (0, e4._)(R)) !== "object") return [3, 9];
                                    if (R.placement && (h = R.placement), !R.rects) return [3, 8];
                                    if (!0 !== R.rects) return [3, 6];
                                    return [4, s.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: i
                                    })];
                                case 5:
                                    return j = L.sent(), [3, 7];
                                case 6:
                                    j = R.rects, L.label = 7;
                                case 7:
                                    f = j, L.label = 8;
                                case 8:
                                    v = (A = r6(f, h, d)).x, m = A.y, L.label = 9;
                                case 9:
                                    b = -1, L.label = 10;
                                case 10:
                                    return b++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: v,
                                        y: m,
                                        placement: h,
                                        strategy: i,
                                        middlewareData: g
                                    }]
                            }
                        })
                    })()
                },
                oX = "u" > typeof document ? em.useLayoutEffect : function() {};

            function oK(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : (0, e4._)(e)) !== (void 0 === t ? "undefined" : (0, e4._)(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : (0, e4._)(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!oK(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (o = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, o[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, o, a = o[r];
                        if (("_owner" !== a || !e.$$typeof) && !oK(e[a], t[a])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function oq(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function oY(e, t) {
                var n = oq(e);
                return Math.round(t * n) / n
            }

            function oG(e) {
                var t = em.useRef(e);
                return oX(function() {
                    t.current = e
                }), t
            }

            function oZ(e) {
                void 0 === e && (e = {});
                var t = e.placement,
                    n = void 0 === t ? "bottom" : t,
                    r = e.strategy,
                    o = void 0 === r ? "absolute" : r,
                    a = e.middleware,
                    i = void 0 === a ? [] : a,
                    l = e.platform,
                    c = e.elements,
                    s = void 0 === c ? {} : c,
                    u = s.reference,
                    d = s.floating,
                    f = e.transform,
                    p = void 0 === f || f,
                    v = e.whileElementsMounted,
                    m = e.open,
                    h = ev(em.useState({
                        x: 0,
                        y: 0,
                        strategy: o,
                        placement: n,
                        middlewareData: {},
                        isPositioned: !1
                    }), 2),
                    g = h[0],
                    y = h[1],
                    b = ev(em.useState(i), 2),
                    x = b[0],
                    w = b[1];
                oK(x, i) || w(i);
                var S = ev(em.useState(null), 2),
                    C = S[0],
                    E = S[1],
                    N = ev(em.useState(null), 2),
                    R = N[0],
                    j = N[1],
                    A = em.useCallback(function(e) {
                        e !== T.current && (T.current = e, E(e))
                    }, []),
                    L = em.useCallback(function(e) {
                        e !== O.current && (O.current = e, j(e))
                    }, []),
                    k = u || C,
                    P = d || R,
                    T = em.useRef(null),
                    O = em.useRef(null),
                    D = em.useRef(g),
                    M = null != v,
                    _ = oG(v),
                    I = oG(l),
                    F = oG(m),
                    U = em.useCallback(function() {
                        if (T.current && O.current) {
                            var e = {
                                placement: n,
                                strategy: o,
                                middleware: x
                            };
                            I.current && (e.platform = I.current), oV(T.current, O.current, e).then(function(e) {
                                var t = ta(eo({}, e), {
                                    isPositioned: !1 !== F.current
                                });
                                B.current && !oK(D.current, t) && (D.current = t, tw.flushSync(function() {
                                    y(t)
                                }))
                            })
                        }
                    }, [x, n, o, I, F]);
                oX(function() {
                    !1 === m && D.current.isPositioned && (D.current.isPositioned = !1, y(function(e) {
                        return ta(eo({}, e), {
                            isPositioned: !1
                        })
                    }))
                }, [m]);
                var B = em.useRef(!1);
                oX(function() {
                    return B.current = !0,
                        function() {
                            B.current = !1
                        }
                }, []), oX(function() {
                    if (k && (T.current = k), P && (O.current = P), k && P) {
                        if (_.current) return _.current(k, P, U);
                        U()
                    }
                }, [k, P, U, _, M]);
                var W = em.useMemo(function() {
                        return {
                            reference: T,
                            floating: O,
                            setReference: A,
                            setFloating: L
                        }
                    }, [A, L]),
                    z = em.useMemo(function() {
                        return {
                            reference: k,
                            floating: P
                        }
                    }, [k, P]),
                    H = em.useMemo(function() {
                        var e = {
                            position: o,
                            left: 0,
                            top: 0
                        };
                        if (!z.floating) return e;
                        var t = oY(z.floating, g.x),
                            n = oY(z.floating, g.y);
                        return p ? eo(ta(eo({}, e), {
                            transform: "translate(" + t + "px, " + n + "px)"
                        }), oq(z.floating) >= 1.5 && {
                            willChange: "transform"
                        }) : {
                            position: o,
                            left: t,
                            top: n
                        }
                    }, [o, p, z.floating, g.x, g.y]);
                return em.useMemo(function() {
                    return ta(eo({}, g), {
                        update: U,
                        refs: W,
                        elements: z,
                        floatingStyles: H
                    })
                }, [g, U, W, z, H])
            }
            var oQ = function(e, t) {
                    var n;
                    return ta(eo({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return ew(function() {
                                var t, r, o, a, i, l, c;
                                return eS(this, function(s) {
                                    switch (s.label) {
                                        case 0:
                                            var u;
                                            return o = e.x, a = e.y, i = e.placement, l = e.middlewareData, [4, (u = n, ew(function() {
                                                var t, n, r, o, a, i, l, c, s, d, f, p, v, m;
                                                return eS(this, function(h) {
                                                    switch (h.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return o = h.sent(), a = rK(t), i = rq(t), l = "y" === rQ(t), c = oe.has(a) ? -1 : 1, s = o && l ? -1 : 1, p = (f = "number" == typeof(d = rX(u, e)) ? {
                                                                mainAxis: d,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: d.mainAxis || 0,
                                                                crossAxis: d.crossAxis || 0,
                                                                alignmentAxis: d.alignmentAxis
                                                            }).mainAxis, v = f.crossAxis, m = f.alignmentAxis, i && "number" == typeof m && (v = "end" === i ? -1 * m : m), [2, l ? {
                                                                x: v * s,
                                                                y: p * c
                                                            } : {
                                                                x: p * c,
                                                                y: v * s
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (c = s.sent(), i === (null == (t = l.offset) ? void 0 : t.placement) && null != (r = l.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: o + c.x,
                                                y: a + c.y,
                                                data: ta(eo({}, c), {
                                                    placement: i
                                                })
                                            }]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                oJ = function(e, t) {
                    var n;
                    return ta(eo({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return ew(function() {
                                var t, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A, L;
                                return eS(this, function(k) {
                                    switch (k.label) {
                                        case 0:
                                            return t = e.x, r = e.y, o = e.placement, l = void 0 === (i = (a = rX(n, e)).mainAxis) || i, s = void 0 !== (c = a.crossAxis) && c, d = void 0 === (u = a.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : u, f = e5(a, ["mainAxis", "crossAxis", "limiter"]), p = {
                                                x: t,
                                                y: r
                                            }, [4, r9(e, f)];
                                        case 1:
                                            return v = k.sent(), g = p[h = rY(m = rQ(rK(o)))], y = p[m], l && (b = "y" === h ? "top" : "left", x = "y" === h ? "bottom" : "right", w = g + v[b], S = g - v[x], g = rU(w, rF(g, S))), s && (C = "y" === m ? "top" : "left", E = "y" === m ? "bottom" : "right", N = y + v[C], R = y - v[E], y = rU(N, rF(y, R))), A = d.fn(ta(eo({}, e), (er(j = {}, h, g), er(j, m, y), j))), [2, ta(eo({}, A), {
                                                data: {
                                                    x: A.x - t,
                                                    y: A.y - r,
                                                    enabled: (er(L = {}, h, l), er(L, m, s), L)
                                                }
                                            })]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                o$ = function(e, t) {
                    var n;
                    return ta(eo({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                o = e.y,
                                a = e.placement,
                                i = e.rects,
                                l = e.middlewareData,
                                c = rX(n, e),
                                s = c.offset,
                                u = c.mainAxis,
                                d = c.crossAxis,
                                f = {
                                    x: r,
                                    y: o
                                },
                                p = rQ(a),
                                v = rY(p),
                                m = f[v],
                                h = f[p],
                                g = rX(void 0 === s ? 0 : s, e),
                                y = "number" == typeof g ? {
                                    mainAxis: g,
                                    crossAxis: 0
                                } : eo({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, g);
                            if (void 0 === u || u) {
                                var b = "y" === v ? "height" : "width",
                                    x = i.reference[v] - i.floating[b] + y.mainAxis,
                                    w = i.reference[v] + i.reference[b] - y.mainAxis;
                                m < x ? m = x : m > w && (m = w)
                            }
                            if (void 0 === d || d) {
                                var S, C, E = "y" === v ? "width" : "height",
                                    N = oe.has(rK(a)),
                                    R = i.reference[p] - i.floating[E] + (N && (null == (S = l.offset) ? void 0 : S[p]) || 0) + (N ? 0 : y.crossAxis),
                                    j = i.reference[p] + i.reference[E] + (N ? 0 : (null == (C = l.offset) ? void 0 : C[p]) || 0) - (N ? y.crossAxis : 0);
                                h < R ? h = R : h > j && (h = j)
                            }
                            return er(t = {}, v, m), er(t, p, h), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                o0 = function(e, t) {
                    var n;
                    return ta(eo({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return ew(function() {
                                var t, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A, L, k, P, T, O, D, M, _, I, F, U, B, W;
                                return eS(this, function(z) {
                                    var H, V, X, K, q, Y, G, Z, Q, J, $, ee, et, en, er;
                                    switch (z.label) {
                                        case 0:
                                            if (o = e.placement, a = e.middlewareData, i = e.rects, l = e.initialPlacement, c = e.platform, s = e.elements, f = void 0 === (d = (u = rX(n, e)).mainAxis) || d, v = void 0 === (p = u.crossAxis) || p, m = u.fallbackPlacements, g = void 0 === (h = u.fallbackStrategy) ? "bestFit" : h, b = void 0 === (y = u.fallbackAxisSideDirection) ? "none" : y, w = void 0 === (x = u.flipAlignment) || x, S = e5(u, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = a.arrow) && t.alignmentOffset) return [2, {}];
                                            return C = rK(o), E = rQ(l), N = rK(l) === l, [4, null == c.isRTL ? void 0 : c.isRTL(s.floating)];
                                        case 1:
                                            return R = z.sent(), j = m || (N || !w ? [r5(l)] : (V = r5(H = l), [rJ(H), V, rJ(V)])), A = "none" !== b, !m && A && (L = j).push.apply(L, tl((X = l, K = w, q = b, Y = R, G = rq(X), Z = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? r0 : r$;
                                                        return t ? r$ : r0;
                                                    case "left":
                                                    case "right":
                                                        return t ? r1 : r2;
                                                    default:
                                                        return []
                                                }
                                            }(rK(X), "start" === q, Y), G && (Z = Z.map(function(e) {
                                                return e + "-" + G
                                            }), K && (Z = Z.concat(Z.map(rJ)))), Z))), k = [l].concat(tl(j)), [4, r9(e, S)];
                                        case 2:
                                            if (P = z.sent(), T = [], O = (null == (r = a.flip) ? void 0 : r.overflows) || [], f && T.push(P[C]), v && (Q = o, J = i, void 0 === ($ = R) && ($ = !1), ee = rq(Q), en = rG(et = rY(rQ(Q))), er = "x" === et ? ee === ($ ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", J.reference[en] > J.floating[en] && (er = r5(er)), D = [er, r5(er)], T.push(P[D[0]], P[D[1]])), O = tl(O).concat([{
                                                    placement: o,
                                                    overflows: T
                                                }]), !T.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((F = k[I = ((null == (M = a.flip) ? void 0 : M.index) || 0) + 1]) && ("alignment" !== v || E === rQ(F) || O.every(function(e) {
                                                        return rQ(e.placement) !== E || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: I,
                                                        overflows: O
                                                    },
                                                    reset: {
                                                        placement: F
                                                    }
                                                }];
                                                if (!(U = null == (_ = O.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : _.placement)) switch (g) {
                                                    case "bestFit":
                                                        (W = null == (B = O.filter(function(e) {
                                                            if (A) {
                                                                var t = rQ(e.placement);
                                                                return t === E || "y" === t
                                                            }
                                                            return !0
                                                        }).map(function(e) {
                                                            return [e.placement, e.overflows.filter(function(e) {
                                                                return e > 0
                                                            }).reduce(function(e, t) {
                                                                return e + t
                                                            }, 0)]
                                                        }).sort(function(e, t) {
                                                            return e[1] - t[1]
                                                        })[0]) ? void 0 : B[0]) && (U = W);
                                                        break;
                                                    case "initialPlacement":
                                                        U = l
                                                }
                                                if (o !== U) return [2, {
                                                    reset: {
                                                        placement: U
                                                    }
                                                }]
                                            }
                                            return [2, {}]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                o1 = function(e, t) {
                    var n;
                    return ta(eo({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return ew(function() {
                                var t, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S, C, E, N, R, j, A, L, k, P;
                                return eS(this, function(T) {
                                    switch (T.label) {
                                        case 0:
                                            return o = e.placement, a = e.rects, i = e.platform, l = e.elements, u = void 0 === (s = (c = rX(n, e)).apply) ? function() {} : s, [4, r9(e, e5(c, ["apply"]))];
                                        case 1:
                                            if (d = T.sent(), f = rK(o), p = rq(o), v = "y" === rQ(o), h = (m = a.floating).width, g = m.height, "top" !== f && "bottom" !== f) return [3, 3];
                                            return y = f, [4, null == i.isRTL ? void 0 : i.isRTL(l.floating)];
                                        case 2:
                                            return b = p === (T.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            b = f, y = "end" === p ? "top" : "bottom", T.label = 4;
                                        case 4:
                                            return x = g - d.top - d.bottom, w = h - d.left - d.right, S = rF(g - d[y], x), C = rF(h - d[b], w), E = !e.middlewareData.shift, N = S, R = C, null != (t = e.middlewareData.shift) && t.enabled.x && (R = w), null != (r = e.middlewareData.shift) && r.enabled.y && (N = x), E && !p && (j = rU(d.left, 0), A = rU(d.right, 0), L = rU(d.top, 0), k = rU(d.bottom, 0), v ? R = h - 2 * (0 !== j || 0 !== A ? j + A : rU(d.left, d.right)) : N = g - 2 * (0 !== L || 0 !== k ? L + k : rU(d.top, d.bottom))), [4, u(ta(eo({}, e), {
                                                availableWidth: R,
                                                availableHeight: N
                                            }))];
                                        case 5:
                                            return T.sent(), [4, i.getDimensions(l.floating)];
                                        case 6:
                                            if (P = T.sent(), h !== P.width || g !== P.height) return [2, {
                                                reset: {
                                                    rects: !0
                                                }
                                            }];
                                            return [2, {}]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                o2 = function(e, t) {
                    var n;
                    return ta(eo({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return ew(function() {
                                var t, r, o, a, i, l, c;
                                return eS(this, function(s) {
                                    switch (s.label) {
                                        case 0:
                                            switch (t = e.rects, a = void 0 === (o = (r = rX(n, e)).strategy) ? "referenceHidden" : o, i = e5(r, ["strategy"]), a) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, r9(e, ta(eo({}, i), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: l = r7(s.sent(), t.reference),
                                                    referenceHidden: r8(l)
                                                }
                                            }];
                                        case 3:
                                            return [4, r9(e, ta(eo({}, i), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: c = r7(s.sent(), t.floating),
                                                    escaped: r8(c)
                                                }
                                            }];
                                        case 5:
                                            return [2, {}];
                                        case 6:
                                            return [2]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                o5 = function(e, t) {
                    return ta(eo({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                o = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? oH({
                                element: r.current,
                                padding: o
                            }).fn(t) : {} : r ? oH({
                                element: r,
                                padding: o
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                o4 = em.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e5(e, ["children"]),
                        o = em.Children.toArray(n),
                        a = o.find(o9);
                    if (a) {
                        var i = a.props.children,
                            l = o.map(function(e) {
                                return e !== a ? e : em.Children.count(i) > 1 ? em.Children.only(null) : em.isValidElement(i) ? i.props.children : null
                            });
                        return (0, K.jsx)(o3, ta(eo({}, r), {
                            ref: t,
                            children: em.isValidElement(i) ? em.cloneElement(i, void 0, l) : null
                        }))
                    }
                    return (0, K.jsx)(o3, ta(eo({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            o4.displayName = "Slot";
            var o3 = em.forwardRef(function(e, t) {
                var n = e.children,
                    r = e5(e, ["children"]);
                if (em.isValidElement(n)) {
                    var o, a, i, l, c, s = (c = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (c = (l = null == (i = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref;
                    return em.cloneElement(n, ta(eo({}, function(e, t) {
                        var n = eo({}, t);
                        for (var r in t) ! function(r) {
                            var o = e[r],
                                a = t[r];
                            /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                a.apply(void 0, tl(t)), o.apply(void 0, tl(t))
                            } : o && (n[r] = o) : "style" === r ? n[r] = eo({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                        }(r);
                        return eo({}, e, n)
                    }(r, n.props)), {
                        ref: t ? rk(t, s) : s
                    }))
                }
                return em.Children.count(n) > 1 ? em.Children.only(null) : null
            });
            o3.displayName = "SlotClone";
            var o6 = function(e) {
                var t = e.children;
                return (0, K.jsx)(K.Fragment, {
                    children: t
                })
            };

            function o9(e) {
                return em.isValidElement(e) && e.type === o6
            }
            var o7 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = em.forwardRef(function(e, n) {
                        var r = e.asChild,
                            o = e5(e, ["asChild"]),
                            a = r ? o4 : t;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, K.jsx)(a, ta(eo({}, o), {
                            ref: n
                        }))
                    });
                    return n.displayName = "Primitive.".concat(t), ta(eo({}, e), er({}, t, n))
                }, {}),
                o8 = em.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        o = e.height,
                        a = e5(e, ["children", "width", "height"]);
                    return (0, K.jsx)(o7.svg, ta(eo({}, a), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === o ? 5 : o,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, K.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function ae(e) {
                var t = em.useRef(e);
                return em.useEffect(function() {
                    t.current = e
                }), em.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(tl(r)))
                    }
                }, [])
            }
            o8.displayName = "Arrow";
            var at = "Popper",
                an = ev(rT(at), 2),
                ar = an[0],
                ao = an[1],
                aa = ev(ar(at), 2),
                ai = aa[0],
                al = aa[1],
                ac = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = ev(em.useState(null), 2),
                        o = r[0],
                        a = r[1];
                    return (0, K.jsx)(ai, {
                        scope: t,
                        anchor: o,
                        onAnchorChange: a,
                        children: n
                    })
                };
            ac.displayName = at;
            var as = "PopperAnchor",
                au = em.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        o = e5(e, ["__scopePopper", "virtualRef"]),
                        a = al(as, n),
                        i = em.useRef(null),
                        l = rP(t, i);
                    return em.useEffect(function() {
                        a.onAnchorChange((null == r ? void 0 : r.current) || i.current)
                    }), r ? null : (0, K.jsx)(o7.div, ta(eo({}, o), {
                        ref: l
                    }))
                });
            au.displayName = as;
            var ad = "PopperContent",
                af = ev(ar(ad), 2),
                ap = af[0],
                av = af[1],
                am = em.forwardRef(function(e, t) {
                    var n, r, o, a, i, l, c, s, u, d, f, p = e.__scopePopper,
                        v = e.side,
                        m = e.sideOffset,
                        h = e.align,
                        g = void 0 === h ? "center" : h,
                        y = e.alignOffset,
                        b = e.arrowPadding,
                        x = e.avoidCollisions,
                        w = void 0 === x || x,
                        S = e.collisionBoundary,
                        C = void 0 === S ? [] : S,
                        E = e.collisionPadding,
                        N = void 0 === E ? 0 : E,
                        R = e.sticky,
                        j = e.hideWhenDetached,
                        A = e.updatePositionStrategy,
                        L = void 0 === A ? "optimized" : A,
                        k = e.onPlaced,
                        P = e5(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        T = al(ad, p),
                        O = ev(em.useState(null), 2),
                        D = O[0],
                        M = O[1],
                        _ = rP(t, function(e) {
                            return M(e)
                        }),
                        I = ev(em.useState(null), 2),
                        F = I[0],
                        U = I[1],
                        B = (r = (n = ev(em.useState(void 0), 2))[0], o = n[1], rD(function() {
                            if (F) {
                                o({
                                    width: F.offsetWidth,
                                    height: F.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var a = r.borderBoxSize,
                                                i = Array.isArray(a) ? a[0] : a;
                                            t = i.inlineSize, n = i.blockSize
                                        } else t = F.offsetWidth, n = F.offsetHeight;
                                        o({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(F, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(F)
                                    }
                            }
                            o(void 0)
                        }, [F]), r),
                        W = null != (a = null == B ? void 0 : B.width) ? a : 0,
                        z = null != (i = null == B ? void 0 : B.height) ? i : 0,
                        H = "number" == typeof N ? N : eo({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, N),
                        V = Array.isArray(C) ? C : [C],
                        X = V.length > 0,
                        q = {
                            padding: H,
                            boundary: V.filter(ab),
                            altBoundary: X
                        },
                        Y = oZ({
                            strategy: "fixed",
                            placement: (void 0 === v ? "bottom" : v) + ("center" !== g ? "-" + g : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return oz.apply(void 0, tl(t).concat([{
                                    animationFrame: "always" === L
                                }]))
                            },
                            elements: {
                                reference: T.anchor
                            },
                            middleware: [oQ({
                                mainAxis: (void 0 === m ? 0 : m) + z,
                                alignmentAxis: void 0 === y ? 0 : y
                            }), w && oJ(eo({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === R ? "partial" : R) ? o$() : void 0
                            }, q)), w && o0(eo({}, q)), o1(ta(eo({}, q), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        o = e.availableHeight,
                                        a = n.reference,
                                        i = a.width,
                                        l = a.height,
                                        c = t.floating.style;
                                    c.setProperty("--radix-popper-available-width", "".concat(r, "px")), c.setProperty("--radix-popper-available-height", "".concat(o, "px")), c.setProperty("--radix-popper-anchor-width", "".concat(i, "px")), c.setProperty("--radix-popper-anchor-height", "".concat(l, "px"))
                                }
                            })), F && o5({
                                element: F,
                                padding: void 0 === b ? 0 : b
                            }), ax({
                                arrowWidth: W,
                                arrowHeight: z
                            }), void 0 !== j && j && o2(eo({
                                strategy: "referenceHidden"
                            }, q))]
                        }),
                        G = Y.refs,
                        Z = Y.floatingStyles,
                        Q = Y.placement,
                        J = Y.isPositioned,
                        $ = Y.middlewareData,
                        ee = ev(aw(Q), 2),
                        et = ee[0],
                        en = ee[1],
                        ea = ae(k);
                    rD(function() {
                        J && (null == ea || ea())
                    }, [J, ea]);
                    var ei = null == (l = $.arrow) ? void 0 : l.x,
                        el = null == (c = $.arrow) ? void 0 : c.y,
                        ec = (null == (s = $.arrow) ? void 0 : s.centerOffset) !== 0,
                        es = ev(em.useState(), 2),
                        eu = es[0],
                        ed = es[1];
                    return rD(function() {
                        D && ed(window.getComputedStyle(D).zIndex)
                    }, [D]), (0, K.jsx)("div", {
                        ref: G.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: eo(ta(eo({}, Z), er({
                            transform: J ? Z.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: eu
                        }, "--radix-popper-transform-origin", [null == (u = $.transformOrigin) ? void 0 : u.x, null == (d = $.transformOrigin) ? void 0 : d.y].join(" "))), (null == (f = $.hide) ? void 0 : f.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, K.jsx)(ap, {
                            scope: p,
                            placedSide: et,
                            onArrowChange: U,
                            arrowX: ei,
                            arrowY: el,
                            shouldHideArrow: ec,
                            children: (0, K.jsx)(o7.div, ta(eo({
                                "data-side": et,
                                "data-align": en
                            }, P), {
                                ref: _,
                                style: ta(eo({}, P.style), {
                                    animation: J ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            am.displayName = ad;
            var ah = "PopperArrow",
                ag = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                ay = em.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        o = e5(e, ["__scopePopper"]),
                        a = av(ah, r),
                        i = ag[a.placedSide];
                    return (0, K.jsx)("span", {
                        ref: a.onArrowChange,
                        style: (er(n = {
                            position: "absolute",
                            left: a.arrowX,
                            top: a.arrowY
                        }, i, 0), er(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [a.placedSide]), er(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [a.placedSide]), er(n, "visibility", a.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, K.jsx)(o8, ta(eo({}, o), {
                            ref: t,
                            style: ta(eo({}, o.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function ab(e) {
                return null !== e
            }
            ay.displayName = ah;
            var ax = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, o, a, i, l = t.placement,
                            c = t.rects,
                            s = t.middlewareData,
                            u = (null == (o = s.arrow) ? void 0 : o.centerOffset) !== 0,
                            d = u ? 0 : e.arrowWidth,
                            f = u ? 0 : e.arrowHeight,
                            p = ev(aw(l), 2),
                            v = p[0],
                            m = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [p[1]],
                            h = (null != (n = null == (a = s.arrow) ? void 0 : a.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (i = s.arrow) ? void 0 : i.y) ? r : 0) + f / 2,
                            y = "",
                            b = "";
                        return "bottom" === v ? (y = u ? m : "".concat(h, "px"), b = "".concat(-f, "px")) : "top" === v ? (y = u ? m : "".concat(h, "px"), b = "".concat(c.floating.height + f, "px")) : "right" === v ? (y = "".concat(-f, "px"), b = u ? m : "".concat(g, "px")) : "left" === v && (y = "".concat(c.floating.width + f, "px"), b = u ? m : "".concat(g, "px")), {
                            data: {
                                x: y,
                                y: b
                            }
                        }
                    }
                }
            };

            function aw(e) {
                var t = ev(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var aS = em.forwardRef(function(e, t) {
                var n, r, o = e.container,
                    a = e5(e, ["container"]),
                    i = ev(em.useState(!1), 2),
                    l = i[0],
                    c = i[1];
                rD(function() {
                    return c(!0)
                }, []);
                var s = o || l && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return s ? tS().createPortal((0, K.jsx)(o7.div, ta(eo({}, a), {
                    ref: t
                })), s) : null
            });
            aS.displayName = "Portal";
            var aC = function(e) {
                var t, n, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y = e.present,
                    b = e.children,
                    x = (t = y, a = (o = ev(em.useState(), 2))[0], i = o[1], l = em.useRef({}), c = em.useRef(t), s = em.useRef("none"), d = (u = ev((n = t ? "mounted" : "unmounted", r = {
                        mounted: {
                            UNMOUNT: "unmounted",
                            ANIMATION_OUT: "unmountSuspended"
                        },
                        unmountSuspended: {
                            MOUNT: "mounted",
                            ANIMATION_END: "unmounted"
                        },
                        unmounted: {
                            MOUNT: "mounted"
                        }
                    }, em.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], em.useEffect(function() {
                        var e = aE(l.current);
                        s.current = "mounted" === d ? e : "none"
                    }, [d]), rD(function() {
                        var e = l.current,
                            n = c.current;
                        if (n !== t) {
                            var r = s.current,
                                o = aE(e);
                            t ? f("MOUNT") : "none" === o || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== o ? f("ANIMATION_OUT") : f("UNMOUNT"), c.current = t
                        }
                    }, [t, f]), rD(function() {
                        if (a) {
                            var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = aE(l.current).includes(e.animationName);
                                    if (e.target === a && r && (f("ANIMATION_END"), !c.current)) {
                                        var o = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = o)
                                        })
                                    }
                                },
                                o = function(e) {
                                    e.target === a && (s.current = aE(l.current))
                                };
                            return a.addEventListener("animationstart", o), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), a.removeEventListener("animationstart", o), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [a, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: em.useCallback(function(e) {
                            e && (l.current = getComputedStyle(e)), i(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: x.isPresent
                    }) : em.Children.only(b),
                    S = rP(x.ref, (g = (h = null == (v = Object.getOwnPropertyDescriptor((p = w).props, "ref")) ? void 0 : v.get) && "isReactWarning" in h && h.isReactWarning) ? p.ref : (g = (h = null == (m = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : m.get) && "isReactWarning" in h && h.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof b || x.isPresent ? em.cloneElement(w, {
                    ref: S
                }) : null
            };

            function aE(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            aC.displayName = "Presence";
            var aN = em.forwardRef(function(e, t) {
                return (0, K.jsx)(o7.span, ta(eo({}, e), {
                    ref: t,
                    style: eo({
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
                    }, e.style)
                }))
            });
            aN.displayName = "VisuallyHidden";
            var aR = ev(rT("Tooltip", [ao]), 2),
                aj = aR[0];
            aR[1];
            var aA = ao(),
                aL = "TooltipProvider",
                ak = "tooltip.open",
                aP = ev(aj(aL), 2),
                aT = aP[0],
                aO = aP[1],
                aD = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        o = void 0 === r ? 300 : r,
                        a = e.disableHoverableContent,
                        i = e.children,
                        l = ev(em.useState(!0), 2),
                        c = l[0],
                        s = l[1],
                        u = em.useRef(!1),
                        d = em.useRef(0);
                    return em.useEffect(function() {
                        var e = d.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, K.jsx)(aT, {
                        scope: t,
                        isOpenDelayed: c,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: em.useCallback(function() {
                            window.clearTimeout(d.current), s(!1)
                        }, []),
                        onClose: em.useCallback(function() {
                            window.clearTimeout(d.current), d.current = window.setTimeout(function() {
                                return s(!0)
                            }, o)
                        }, [o]),
                        isPointerInTransitRef: u,
                        onPointerInTransitChange: em.useCallback(function(e) {
                            u.current = e
                        }, []),
                        disableHoverableContent: void 0 !== a && a,
                        children: i
                    })
                };
            aD.displayName = aL;
            var aM = "Tooltip",
                a_ = ev(aj(aM), 2),
                aI = a_[0],
                aF = a_[1],
                aU = function(e) {
                    var t, n, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w = e.__scopeTooltip,
                        S = e.children,
                        C = e.open,
                        E = e.defaultOpen,
                        N = e.onOpenChange,
                        R = e.disableHoverableContent,
                        j = e.delayDuration,
                        A = aO(aM, e.__scopeTooltip),
                        L = aA(w),
                        k = ev(em.useState(null), 2),
                        P = k[0],
                        T = k[1],
                        O = (s = (c = ev(em.useState(rM()), 2))[0], u = c[1], rD(function() {
                            u(function(e) {
                                return null != e ? e : String(r_++)
                            })
                        }, [void 0]), s ? "radix-".concat(s) : ""),
                        D = em.useRef(0),
                        M = null != R ? R : A.disableHoverableContent,
                        _ = null != j ? j : A.delayDuration,
                        I = em.useRef(!1),
                        F = ev((f = (d = {
                            prop: C,
                            defaultProp: void 0 !== E && E,
                            onChange: function(e) {
                                e ? (A.onOpen(), document.dispatchEvent(new CustomEvent(ak))) : A.onClose(), null == N || N(e)
                            }
                        }).prop, h = (m = ev((n = (t = {
                            defaultProp: d.defaultProp,
                            onChange: v = void 0 === (p = d.onChange) ? function() {} : p
                        }).defaultProp, r = t.onChange, a = ev(o = em.useState(n), 1)[0], i = em.useRef(a), l = ae(r), em.useEffect(function() {
                            i.current !== a && (l(a), i.current = a)
                        }, [a, i, l]), o), 2))[0], g = m[1], b = (y = void 0 !== f) ? f : h, x = ae(v), [b, em.useCallback(function(e) {
                            if (y) {
                                var t = "function" == typeof e ? e(f) : e;
                                t !== f && x(t)
                            } else g(e)
                        }, [y, f, g, x])]), 2),
                        U = F[0],
                        B = void 0 !== U && U,
                        W = F[1],
                        z = em.useMemo(function() {
                            return B ? I.current ? "delayed-open" : "instant-open" : "closed"
                        }, [B]),
                        H = em.useCallback(function() {
                            window.clearTimeout(D.current), D.current = 0, I.current = !1, W(!0)
                        }, [W]),
                        V = em.useCallback(function() {
                            window.clearTimeout(D.current), D.current = 0, W(!1)
                        }, [W]),
                        X = em.useCallback(function() {
                            window.clearTimeout(D.current), D.current = window.setTimeout(function() {
                                I.current = !0, W(!0), D.current = 0
                            }, _)
                        }, [_, W]);
                    return em.useEffect(function() {
                        return function() {
                            D.current && (window.clearTimeout(D.current), D.current = 0)
                        }
                    }, []), (0, K.jsx)(ac, ta(eo({}, L), {
                        children: (0, K.jsx)(aI, {
                            scope: w,
                            contentId: O,
                            open: B,
                            stateAttribute: z,
                            trigger: P,
                            onTriggerChange: T,
                            onTriggerEnter: em.useCallback(function() {
                                A.isOpenDelayed ? X() : H()
                            }, [A.isOpenDelayed, X, H]),
                            onTriggerLeave: em.useCallback(function() {
                                M ? V() : (window.clearTimeout(D.current), D.current = 0)
                            }, [V, M]),
                            onOpen: H,
                            onClose: V,
                            disableHoverableContent: M,
                            children: S
                        })
                    }))
                };
            aU.displayName = aM;
            var aB = "TooltipTrigger",
                aW = em.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e5(e, ["__scopeTooltip"]),
                        o = aF(aB, n),
                        a = aO(aB, n),
                        i = aA(n),
                        l = rP(t, em.useRef(null), o.onTriggerChange),
                        c = em.useRef(!1),
                        s = em.useRef(!1),
                        u = em.useCallback(function() {
                            return c.current = !1
                        }, []);
                    return em.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", u)
                        }
                    }, [u]), (0, K.jsx)(au, ta(eo({
                        asChild: !0
                    }, i), {
                        children: (0, K.jsx)(o7.button, ta(eo({
                            "aria-describedby": o.open ? o.contentId : void 0,
                            "data-state": o.stateAttribute
                        }, r), {
                            ref: l,
                            onPointerMove: rA(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (s.current || a.isPointerInTransitRef.current || (o.onTriggerEnter(), s.current = !0))
                            }),
                            onPointerLeave: rA(e.onPointerLeave, function() {
                                o.onTriggerLeave(), s.current = !1
                            }),
                            onPointerDown: rA(e.onPointerDown, function() {
                                c.current = !0, document.addEventListener("pointerup", u, {
                                    once: !0
                                })
                            }),
                            onFocus: rA(e.onFocus, function() {
                                c.current || o.onOpen()
                            }),
                            onBlur: rA(e.onBlur, o.onClose),
                            onClick: rA(e.onClick, o.onClose)
                        }))
                    }))
                });
            aW.displayName = aB;
            var az = "TooltipPortal",
                aH = ev(aj(az, {
                    forceMount: void 0
                }), 2),
                aV = aH[0],
                aX = aH[1],
                aK = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        o = e.container,
                        a = aF(az, t);
                    return (0, K.jsx)(aV, {
                        scope: t,
                        forceMount: n,
                        children: (0, K.jsx)(aC, {
                            present: n || a.open,
                            children: (0, K.jsx)(aS, {
                                asChild: !0,
                                container: o,
                                children: r
                            })
                        })
                    })
                };
            aK.displayName = az;
            var aq = "TooltipContent",
                aY = em.forwardRef(function(e, t) {
                    var n = aX(aq, e.__scopeTooltip),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        a = e.side,
                        i = void 0 === a ? "top" : a,
                        l = e5(e, ["forceMount", "side"]),
                        c = aF(aq, e.__scopeTooltip);
                    return (0, K.jsx)(aC, {
                        present: o || c.open,
                        children: c.disableHoverableContent ? (0, K.jsx)(a$, ta(eo({
                            side: i
                        }, l), {
                            ref: t
                        })) : (0, K.jsx)(aG, ta(eo({
                            side: i
                        }, l), {
                            ref: t
                        }))
                    })
                }),
                aG = em.forwardRef(function(e, t) {
                    var n = aF(aq, e.__scopeTooltip),
                        r = aO(aq, e.__scopeTooltip),
                        o = em.useRef(null),
                        a = rP(t, o),
                        i = ev(em.useState(null), 2),
                        l = i[0],
                        c = i[1],
                        s = n.trigger,
                        u = n.onClose,
                        d = o.current,
                        f = r.onPointerInTransitChange,
                        p = em.useCallback(function() {
                            c(null), f(!1)
                        }, [f]),
                        v = em.useCallback(function(e, t) {
                            var n, r, o, a, i, l, s = e.currentTarget,
                                u = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                d = function(e, t) {
                                    var n = Math.abs(t.top - e.y),
                                        r = Math.abs(t.bottom - e.y),
                                        o = Math.abs(t.right - e.x),
                                        a = Math.abs(t.left - e.x);
                                    switch (Math.min(n, r, o, a)) {
                                        case a:
                                            return "left";
                                        case o:
                                            return "right";
                                        case n:
                                            return "top";
                                        case r:
                                            return "bottom";
                                        default:
                                            throw Error("unreachable")
                                    }
                                }(u, s.getBoundingClientRect()),
                                p = function(e, t) {
                                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 5,
                                        r = [];
                                    switch (t) {
                                        case "top":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y + n
                                            }, {
                                                x: e.x + n,
                                                y: e.y + n
                                            });
                                            break;
                                        case "bottom":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y - n
                                            }, {
                                                x: e.x + n,
                                                y: e.y - n
                                            });
                                            break;
                                        case "left":
                                            r.push({
                                                x: e.x + n,
                                                y: e.y - n
                                            }, {
                                                x: e.x + n,
                                                y: e.y + n
                                            });
                                            break;
                                        case "right":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y - n
                                            }, {
                                                x: e.x - n,
                                                y: e.y + n
                                            })
                                    }
                                    return r
                                }(u, d),
                                v = (r = (n = t.getBoundingClientRect()).top, o = n.right, a = n.bottom, [{
                                    x: i = n.left,
                                    y: r
                                }, {
                                    x: o,
                                    y: r
                                }, {
                                    x: o,
                                    y: a
                                }, {
                                    x: i,
                                    y: a
                                }]);
                            c(((l = tl(p).concat(tl(v)).slice()).sort(function(e, t) {
                                return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                            }), function(e) {
                                if (e.length <= 1) return e.slice();
                                for (var t = [], n = 0; n < e.length; n++) {
                                    for (var r = e[n]; t.length >= 2;) {
                                        var o = t[t.length - 1],
                                            a = t[t.length - 2];
                                        if ((o.x - a.x) * (r.y - a.y) >= (o.y - a.y) * (r.x - a.x)) t.pop();
                                        else break
                                    }
                                    t.push(r)
                                }
                                t.pop();
                                for (var i = [], l = e.length - 1; l >= 0; l--) {
                                    for (var c = e[l]; i.length >= 2;) {
                                        var s = i[i.length - 1],
                                            u = i[i.length - 2];
                                        if ((s.x - u.x) * (c.y - u.y) >= (s.y - u.y) * (c.x - u.x)) i.pop();
                                        else break
                                    }
                                    i.push(c)
                                }
                                return (i.pop(), 1 === t.length && 1 === i.length && t[0].x === i[0].x && t[0].y === i[0].y) ? t : t.concat(i)
                            }(l))), f(!0)
                        }, [f]);
                    return em.useEffect(function() {
                        return function() {
                            return p()
                        }
                    }, [p]), em.useEffect(function() {
                        if (s && d) {
                            var e = function(e) {
                                    return v(e, d)
                                },
                                t = function(e) {
                                    return v(e, s)
                                };
                            return s.addEventListener("pointerleave", e), d.addEventListener("pointerleave", t),
                                function() {
                                    s.removeEventListener("pointerleave", e), d.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [s, d, v, p]), em.useEffect(function() {
                        if (l) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == s ? void 0 : s.contains(t)) || (null == d ? void 0 : d.contains(t)),
                                    o = ! function(e, t) {
                                        for (var n = e.x, r = e.y, o = !1, a = 0, i = t.length - 1; a < t.length; i = a++) {
                                            var l = t[a].x,
                                                c = t[a].y,
                                                s = t[i].x,
                                                u = t[i].y;
                                            c > r != u > r && n < (s - l) * (r - c) / (u - c) + l && (o = !o)
                                        }
                                        return o
                                    }(n, l);
                                r ? p() : o && (p(), u())
                            };
                            return document.addEventListener("pointermove", e),
                                function() {
                                    return document.removeEventListener("pointermove", e)
                                }
                        }
                    }, [s, d, l, u, p]), (0, K.jsx)(a$, ta(eo({}, e), {
                        ref: a
                    }))
                }),
                aZ = ev(aj(aM, {
                    isInside: !1
                }), 2),
                aQ = aZ[0],
                aJ = aZ[1],
                a$ = em.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        o = e["aria-label"],
                        a = e.onEscapeKeyDown,
                        i = e.onPointerDownOutside,
                        l = e5(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        c = aF(aq, n),
                        s = aA(n),
                        u = c.onClose;
                    return em.useEffect(function() {
                        return document.addEventListener(ak, u),
                            function() {
                                return document.removeEventListener(ak, u)
                            }
                    }, [u]), em.useEffect(function() {
                        if (c.trigger) {
                            var e = function(e) {
                                var t = e.target;
                                (null == t ? void 0 : t.contains(c.trigger)) && u()
                            };
                            return window.addEventListener("scroll", e, {
                                    capture: !0
                                }),
                                function() {
                                    return window.removeEventListener("scroll", e, {
                                        capture: !0
                                    })
                                }
                        }
                    }, [c.trigger, u]), (0, K.jsx)(tb.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: a,
                        onPointerDownOutside: i,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: u,
                        children: (0, K.jsxs)(am, ta(eo({
                            "data-state": c.stateAttribute
                        }, s, l), {
                            ref: t,
                            style: eo({}, l.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, K.jsx)(o6, {
                                children: r
                            }), (0, K.jsx)(aQ, {
                                scope: n,
                                isInside: !0,
                                children: (0, K.jsx)(aN, {
                                    id: c.contentId,
                                    role: "tooltip",
                                    children: o || r
                                })
                            })]
                        }))
                    })
                });
            aY.displayName = aq;
            var a0 = "TooltipArrow",
                a1 = em.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e5(e, ["__scopeTooltip"]),
                        o = aA(n);
                    return aJ(a0, n).isInside ? null : (0, K.jsx)(ay, ta(eo({}, o, r), {
                        ref: t
                    }))
                });

            function a2(e) {
                var t = e.position,
                    n = e.hasBeak,
                    r = e.title,
                    o = e.description,
                    a = e.ariaLabel,
                    i = e.delayDurationMs,
                    l = e.children,
                    c = e.open,
                    s = e.onOpenChange,
                    u = e.contentClassName,
                    d = ev(t.split("-"), 2),
                    f = d[0],
                    p = d[1],
                    v = null != a ? a : "string" == typeof r && null == o ? r : void 0;
                return em.createElement(aD, {
                    delayDuration: void 0 === i ? 500 : i
                }, em.createElement(aU, {
                    open: c,
                    onOpenChange: s
                }, l, em.createElement(aK, null, em.createElement(aY, {
                    side: f,
                    align: p,
                    "aria-label": v,
                    className: e3("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", u),
                    sideOffset: 5
                }, (void 0 === n || n) && em.createElement(a1, {
                    asChild: !0
                }, em.createElement(rj, {
                    className: "content-[var(--inverse-surface-0)]"
                })), em.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, em.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, r), o && em.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, o))))))
            }

            function a5(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return em.createElement(aW, {
                    asChild: n,
                    className: r
                }, t)
            }
            a1.displayName = a0;
            var a4 = function(e) {
                    var t = e.title,
                        n = e.description,
                        r = e.position;
                    return eh().createElement(a2, {
                        position: void 0 === r ? "top-center" : r,
                        title: t,
                        description: n
                    }, eh().createElement(a5, {
                        asChild: !0
                    }, eh().createElement("span", {
                        role: "button",
                        tabIndex: 0,
                        "aria-label": t,
                        className: "flex items-center content-muted",
                        "data-testid": "label-tooltip-trigger"
                    }, eh().createElement(tt, {
                        name: "icon-regular-circle-i",
                        size: "Small"
                    }))))
                },
                a3 = {
                    Standard: "bg-none",
                    Contrast: "bg-shift-200",
                    Utility: "bg-none"
                },
                a6 = {
                    Standard: "stroke-standard",
                    Contrast: "stroke-none",
                    Utility: "stroke-none"
                };

            function a9(e, t) {
                var n = ev(t, 2),
                    r = n[0];
                return Math.min(n[1], Math.max(r, e))
            }
            var a7 = em.createContext(void 0);

            function a8(e) {
                var t = em.useContext(a7);
                return e || t || "ltr"
            }
            var ie = em.forwardRef(function(e, t) {
                var n = e.children,
                    r = e.width,
                    o = e.height,
                    a = e5(e, ["children", "width", "height"]);
                return (0, K.jsx)(tR.svg, ta(eo({}, a), {
                    ref: t,
                    width: void 0 === r ? 10 : r,
                    height: void 0 === o ? 5 : o,
                    viewBox: "0 0 30 10",
                    preserveAspectRatio: "none",
                    children: e.asChild ? n : (0, K.jsx)("polygon", {
                        points: "0,0 30,0 15,10"
                    })
                }))
            });
            ie.displayName = "Arrow";
            var it = "Popper",
                ir = ev(td(it), 2),
                io = ir[0],
                ia = ir[1],
                ii = ev(io(it), 2),
                il = ii[0],
                ic = ii[1],
                is = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = ev(em.useState(null), 2),
                        o = r[0],
                        a = r[1];
                    return (0, K.jsx)(il, {
                        scope: t,
                        anchor: o,
                        onAnchorChange: a,
                        children: n
                    })
                };
            is.displayName = it;
            var iu = "PopperAnchor",
                id = em.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        o = e5(e, ["__scopePopper", "virtualRef"]),
                        a = ic(iu, n),
                        i = em.useRef(null),
                        l = tu(t, i);
                    return em.useEffect(function() {
                        a.onAnchorChange((null == r ? void 0 : r.current) || i.current)
                    }), r ? null : (0, K.jsx)(tR.div, ta(eo({}, o), {
                        ref: l
                    }))
                });
            id.displayName = iu;
            var ip = "PopperContent",
                iv = ev(io(ip), 2),
                im = iv[0],
                ih = iv[1],
                ig = em.forwardRef(function(e, t) {
                    var n, r, o, a, i, l, c, s, u, d, f, p = e.__scopePopper,
                        v = e.side,
                        m = e.sideOffset,
                        h = e.align,
                        g = void 0 === h ? "center" : h,
                        y = e.alignOffset,
                        b = e.arrowPadding,
                        x = e.avoidCollisions,
                        w = void 0 === x || x,
                        S = e.collisionBoundary,
                        C = void 0 === S ? [] : S,
                        E = e.collisionPadding,
                        N = void 0 === E ? 0 : E,
                        R = e.sticky,
                        j = e.hideWhenDetached,
                        A = e.updatePositionStrategy,
                        L = void 0 === A ? "optimized" : A,
                        k = e.onPlaced,
                        P = e5(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        T = ic(ip, p),
                        O = ev(em.useState(null), 2),
                        D = O[0],
                        M = O[1],
                        _ = tu(t, function(e) {
                            return M(e)
                        }),
                        I = ev(em.useState(null), 2),
                        F = I[0],
                        U = I[1],
                        B = (r = (n = ev(em.useState(void 0), 2))[0], o = n[1], tp(function() {
                            if (F) {
                                o({
                                    width: F.offsetWidth,
                                    height: F.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var a = r.borderBoxSize,
                                                i = Array.isArray(a) ? a[0] : a;
                                            t = i.inlineSize, n = i.blockSize
                                        } else t = F.offsetWidth, n = F.offsetHeight;
                                        o({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(F, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(F)
                                    }
                            }
                            o(void 0)
                        }, [F]), r),
                        W = null != (a = null == B ? void 0 : B.width) ? a : 0,
                        z = null != (i = null == B ? void 0 : B.height) ? i : 0,
                        H = "number" == typeof N ? N : eo({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, N),
                        V = Array.isArray(C) ? C : [C],
                        X = V.length > 0,
                        q = {
                            padding: H,
                            boundary: V.filter(iw),
                            altBoundary: X
                        },
                        Y = oZ({
                            strategy: "fixed",
                            placement: (void 0 === v ? "bottom" : v) + ("center" !== g ? "-" + g : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return oz.apply(void 0, tl(t).concat([{
                                    animationFrame: "always" === L
                                }]))
                            },
                            elements: {
                                reference: T.anchor
                            },
                            middleware: [oQ({
                                mainAxis: (void 0 === m ? 0 : m) + z,
                                alignmentAxis: void 0 === y ? 0 : y
                            }), w && oJ(eo({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === R ? "partial" : R) ? o$() : void 0
                            }, q)), w && o0(eo({}, q)), o1(ta(eo({}, q), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        o = e.availableHeight,
                                        a = n.reference,
                                        i = a.width,
                                        l = a.height,
                                        c = t.floating.style;
                                    c.setProperty("--radix-popper-available-width", "".concat(r, "px")), c.setProperty("--radix-popper-available-height", "".concat(o, "px")), c.setProperty("--radix-popper-anchor-width", "".concat(i, "px")), c.setProperty("--radix-popper-anchor-height", "".concat(l, "px"))
                                }
                            })), F && o5({
                                element: F,
                                padding: void 0 === b ? 0 : b
                            }), iS({
                                arrowWidth: W,
                                arrowHeight: z
                            }), void 0 !== j && j && o2(eo({
                                strategy: "referenceHidden"
                            }, q))]
                        }),
                        G = Y.refs,
                        Z = Y.floatingStyles,
                        Q = Y.placement,
                        J = Y.isPositioned,
                        $ = Y.middlewareData,
                        ee = ev(iC(Q), 2),
                        et = ee[0],
                        en = ee[1],
                        ea = tg(k);
                    tp(function() {
                        J && (null == ea || ea())
                    }, [J, ea]);
                    var ei = null == (l = $.arrow) ? void 0 : l.x,
                        el = null == (c = $.arrow) ? void 0 : c.y,
                        ec = (null == (s = $.arrow) ? void 0 : s.centerOffset) !== 0,
                        es = ev(em.useState(), 2),
                        eu = es[0],
                        ed = es[1];
                    return tp(function() {
                        D && ed(window.getComputedStyle(D).zIndex)
                    }, [D]), (0, K.jsx)("div", {
                        ref: G.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: eo(ta(eo({}, Z), er({
                            transform: J ? Z.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: eu
                        }, "--radix-popper-transform-origin", [null == (u = $.transformOrigin) ? void 0 : u.x, null == (d = $.transformOrigin) ? void 0 : d.y].join(" "))), (null == (f = $.hide) ? void 0 : f.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, K.jsx)(im, {
                            scope: p,
                            placedSide: et,
                            onArrowChange: U,
                            arrowX: ei,
                            arrowY: el,
                            shouldHideArrow: ec,
                            children: (0, K.jsx)(tR.div, ta(eo({
                                "data-side": et,
                                "data-align": en
                            }, P), {
                                ref: _,
                                style: ta(eo({}, P.style), {
                                    animation: J ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            ig.displayName = ip;
            var iy = "PopperArrow",
                ib = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                ix = em.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        o = e5(e, ["__scopePopper"]),
                        a = ih(iy, r),
                        i = ib[a.placedSide];
                    return (0, K.jsx)("span", {
                        ref: a.onArrowChange,
                        style: (er(n = {
                            position: "absolute",
                            left: a.arrowX,
                            top: a.arrowY
                        }, i, 0), er(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [a.placedSide]), er(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [a.placedSide]), er(n, "visibility", a.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, K.jsx)(ie, ta(eo({}, o), {
                            ref: t,
                            style: ta(eo({}, o.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function iw(e) {
                return null !== e
            }
            ix.displayName = iy;
            var iS = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, o, a, i, l = t.placement,
                            c = t.rects,
                            s = t.middlewareData,
                            u = (null == (o = s.arrow) ? void 0 : o.centerOffset) !== 0,
                            d = u ? 0 : e.arrowWidth,
                            f = u ? 0 : e.arrowHeight,
                            p = ev(iC(l), 2),
                            v = p[0],
                            m = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [p[1]],
                            h = (null != (n = null == (a = s.arrow) ? void 0 : a.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (i = s.arrow) ? void 0 : i.y) ? r : 0) + f / 2,
                            y = "",
                            b = "";
                        return "bottom" === v ? (y = u ? m : "".concat(h, "px"), b = "".concat(-f, "px")) : "top" === v ? (y = u ? m : "".concat(h, "px"), b = "".concat(c.floating.height + f, "px")) : "right" === v ? (y = "".concat(-f, "px"), b = u ? m : "".concat(g, "px")) : "left" === v && (y = "".concat(c.floating.width + f, "px"), b = u ? m : "".concat(g, "px")), {
                            data: {
                                x: y,
                                y: b
                            }
                        }
                    }
                }
            };

            function iC(e) {
                var t = ev(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var iE = em.forwardRef(function(e, t) {
                return (0, K.jsx)(tR.span, ta(eo({}, e), {
                    ref: t,
                    style: eo({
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
                    }, e.style)
                }))
            });
            iE.displayName = "VisuallyHidden";
            var iN = [" ", "Enter", "ArrowUp", "ArrowDown"],
                iR = [" ", "Enter"],
                ij = "Select",
                iA = ev((m = (v = ev(td(p = ij + "CollectionProvider"), 2))[0], h = v[1], y = (g = ev(m(p, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], b = g[1], (x = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = eh().useRef(null),
                        o = eh().useRef(new Map).current;
                    return (0, K.jsx)(y, {
                        scope: t,
                        itemMap: o,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = p, S = tC(w = ij + "CollectionSlot"), (C = eh().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        o = tu(t, b(w, n).collectionRef);
                    return (0, K.jsx)(S, {
                        ref: o,
                        children: r
                    })
                })).displayName = w, N = "data-radix-collection-item", R = tC(E = ij + "CollectionItemSlot"), (j = eh().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        o = e5(e, ["scope", "children"]),
                        a = eh().useRef(null),
                        i = tu(t, a),
                        l = b(E, n);
                    return eh().useEffect(function() {
                        return l.itemMap.set(a, eo({
                                ref: a
                            }, o)),
                            function() {
                                l.itemMap.delete(a)
                            }
                    }), (0, K.jsx)(R, ta(eo({}, er({}, N, "")), {
                        ref: i,
                        children: r
                    }))
                })).displayName = E, [{
                    Provider: x,
                    Slot: C,
                    ItemSlot: j
                }, function(e) {
                    var t = b(ij + "CollectionConsumer", e);
                    return eh().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(N, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, h]), 3),
                iL = iA[0],
                ik = iA[1],
                iP = ev(td(ij, [iA[2], ia]), 2),
                iT = iP[0];
            iP[1];
            var iO = ia(),
                iD = ev(iT(ij), 2),
                iM = iD[0],
                i_ = iD[1],
                iI = ev(iT(ij), 2),
                iF = iI[0],
                iU = iI[1],
                iB = function(e) {
                    var t = e.__scopeSelect,
                        n = e.children,
                        r = e.open,
                        o = e.defaultOpen,
                        a = e.onOpenChange,
                        i = e.value,
                        l = e.defaultValue,
                        c = e.onValueChange,
                        s = e.dir,
                        u = e.name,
                        d = e.autoComplete,
                        f = e.disabled,
                        p = e.required,
                        v = e.form,
                        m = iO(t),
                        h = ev(em.useState(null), 2),
                        g = h[0],
                        y = h[1],
                        b = ev(em.useState(null), 2),
                        x = b[0],
                        w = b[1],
                        S = ev(em.useState(!1), 2),
                        C = S[0],
                        E = S[1],
                        N = a8(s),
                        R = ev(ty({
                            prop: r,
                            defaultProp: o,
                            onChange: a
                        }), 2),
                        j = R[0],
                        A = R[1],
                        L = ev(ty({
                            prop: i,
                            defaultProp: l,
                            onChange: c
                        }), 2),
                        k = L[0],
                        P = L[1],
                        T = em.useRef(null),
                        O = !g || v || !!g.closest("form"),
                        D = ev(em.useState(new Set), 2),
                        M = D[0],
                        _ = D[1],
                        I = Array.from(M).map(function(e) {
                            return e.props.value
                        }).join(";");
                    return (0, K.jsx)(is, ta(eo({}, m), {
                        children: (0, K.jsxs)(iM, {
                            required: p,
                            scope: t,
                            trigger: g,
                            onTriggerChange: y,
                            valueNode: x,
                            onValueNodeChange: w,
                            valueNodeHasChildren: C,
                            onValueNodeHasChildrenChange: E,
                            contentId: th(),
                            value: k,
                            onValueChange: P,
                            open: void 0 !== j && j,
                            onOpenChange: A,
                            dir: N,
                            triggerPointerDownPosRef: T,
                            disabled: f,
                            children: [(0, K.jsx)(iL.Provider, {
                                scope: t,
                                children: (0, K.jsx)(iF, {
                                    scope: e.__scopeSelect,
                                    onNativeOptionAdd: em.useCallback(function(e) {
                                        _(function(t) {
                                            return new Set(t).add(e)
                                        })
                                    }, []),
                                    onNativeOptionRemove: em.useCallback(function(e) {
                                        _(function(t) {
                                            var n = new Set(t);
                                            return n.delete(e), n
                                        })
                                    }, []),
                                    children: n
                                })
                            }), O ? (0, K.jsxs)(lm, {
                                "aria-hidden": !0,
                                required: p,
                                tabIndex: -1,
                                name: u,
                                autoComplete: d,
                                value: k,
                                onChange: function(e) {
                                    return P(e.target.value)
                                },
                                disabled: f,
                                form: v,
                                children: [void 0 === k ? (0, K.jsx)("option", {
                                    value: ""
                                }) : null, Array.from(M)]
                            }, I) : null]
                        })
                    }))
                };
            iB.displayName = ij;
            var iW = "SelectTrigger",
                iz = em.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.disabled,
                        o = e5(e, ["__scopeSelect", "disabled"]),
                        a = iO(n),
                        i = i_(iW, n),
                        l = i.disabled || void 0 !== r && r,
                        c = tu(t, i.onTriggerChange),
                        s = ik(n),
                        u = em.useRef("touch"),
                        d = ev(lh(function(e) {
                            var t = s().filter(function(e) {
                                    return !e.disabled
                                }),
                                n = t.find(function(e) {
                                    return e.value === i.value
                                }),
                                r = lg(t, e, n);
                            void 0 !== r && i.onValueChange(r.value)
                        }), 3),
                        f = d[0],
                        p = d[1],
                        v = d[2],
                        m = function(e) {
                            l || (i.onOpenChange(!0), v()), e && (i.triggerPointerDownPosRef.current = {
                                x: Math.round(e.pageX),
                                y: Math.round(e.pageY)
                            })
                        };
                    return (0, K.jsx)(id, ta(eo({
                        asChild: !0
                    }, a), {
                        children: (0, K.jsx)(tR.button, ta(eo({
                            type: "button",
                            role: "combobox",
                            "aria-controls": i.contentId,
                            "aria-expanded": i.open,
                            "aria-required": i.required,
                            "aria-autocomplete": "none",
                            dir: i.dir,
                            "data-state": i.open ? "open" : "closed",
                            disabled: l,
                            "data-disabled": l ? "" : void 0,
                            "data-placeholder": lv(i.value) ? "" : void 0
                        }, o), {
                            ref: c,
                            onClick: ti(o.onClick, function(e) {
                                e.currentTarget.focus(), "mouse" !== u.current && m(e)
                            }),
                            onPointerDown: ti(o.onPointerDown, function(e) {
                                u.current = e.pointerType;
                                var t = e.target;
                                t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (m(e), e.preventDefault())
                            }),
                            onKeyDown: ti(o.onKeyDown, function(e) {
                                var t = "" !== f.current;
                                e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || p(e.key), (!t || " " !== e.key) && iN.includes(e.key) && (m(), e.preventDefault())
                            })
                        }))
                    }))
                });
            iz.displayName = iW;
            var iH = "SelectValue",
                iV = em.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = (e.className, e.style, e.children),
                        o = e.placeholder,
                        a = e5(e, ["__scopeSelect", "className", "style", "children", "placeholder"]),
                        i = i_(iH, n),
                        l = i.onValueNodeHasChildrenChange,
                        c = void 0 !== r,
                        s = tu(t, i.onValueNodeChange);
                    return tp(function() {
                        l(c)
                    }, [l, c]), (0, K.jsx)(tR.span, ta(eo({}, a), {
                        ref: s,
                        style: {
                            pointerEvents: "none"
                        },
                        children: lv(i.value) ? (0, K.jsx)(K.Fragment, {
                            children: void 0 === o ? "" : o
                        }) : r
                    }))
                });
            iV.displayName = iH;
            var iX = em.forwardRef(function(e, t) {
                e.__scopeSelect;
                var n = e.children,
                    r = e5(e, ["__scopeSelect", "children"]);
                return (0, K.jsx)(tR.span, ta(eo({
                    "aria-hidden": !0
                }, r), {
                    ref: t,
                    children: n || "▼"
                }))
            });
            iX.displayName = "SelectIcon";
            var iK = function(e) {
                return (0, K.jsx)(tj, eo({
                    asChild: !0
                }, e))
            };
            iK.displayName = "SelectPortal";
            var iq = "SelectContent",
                iY = em.forwardRef(function(e, t) {
                    var n = i_(iq, e.__scopeSelect),
                        r = ev(em.useState(), 2),
                        o = r[0],
                        a = r[1];
                    return (tp(function() {
                        a(new DocumentFragment)
                    }, []), n.open) ? (0, K.jsx)(i$, ta(eo({}, e), {
                        ref: t
                    })) : o ? tw.createPortal((0, K.jsx)(iZ, {
                        scope: e.__scopeSelect,
                        children: (0, K.jsx)(iL.Slot, {
                            scope: e.__scopeSelect,
                            children: (0, K.jsx)("div", {
                                children: e.children
                            })
                        })
                    }), o) : null
                });
            iY.displayName = iq;
            var iG = ev(iT(iq), 2),
                iZ = iG[0],
                iQ = iG[1],
                iJ = tC("SelectContent.RemoveScroll"),
                i$ = em.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.position,
                        o = void 0 === r ? "item-aligned" : r,
                        a = e.onCloseAutoFocus,
                        i = e.onEscapeKeyDown,
                        l = e.onPointerDownOutside,
                        c = e.side,
                        s = e.sideOffset,
                        u = e.align,
                        d = e.alignOffset,
                        f = e.arrowPadding,
                        p = e.collisionBoundary,
                        v = e.collisionPadding,
                        m = e.sticky,
                        h = e.hideWhenDetached,
                        g = e.avoidCollisions,
                        y = e5(e, ["__scopeSelect", "position", "onCloseAutoFocus", "onEscapeKeyDown", "onPointerDownOutside", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "avoidCollisions"]),
                        b = i_(iq, n),
                        x = ev(em.useState(null), 2),
                        w = x[0],
                        S = x[1],
                        C = ev(em.useState(null), 2),
                        E = C[0],
                        N = C[1],
                        R = tu(t, function(e) {
                            return S(e)
                        }),
                        j = ev(em.useState(null), 2),
                        A = j[0],
                        L = j[1],
                        k = ev(em.useState(null), 2),
                        P = k[0],
                        T = k[1],
                        O = ik(n),
                        D = ev(em.useState(!1), 2),
                        M = D[0],
                        _ = D[1],
                        I = em.useRef(!1);
                    em.useEffect(function() {
                        if (w) return np(w)
                    }, [w]), (0, tk.useFocusGuards)();
                    var F = em.useCallback(function(e) {
                            var t = e8(O().map(function(e) {
                                    return e.ref.current
                                })),
                                n = t[0],
                                r = ev(t.slice(1).slice(-1), 1)[0],
                                o = document.activeElement,
                                a = !0,
                                i = !1,
                                l = void 0;
                            try {
                                for (var c, s = e[Symbol.iterator](); !(a = (c = s.next()).done); a = !0) {
                                    var u = c.value;
                                    if (u === o || (null == u || u.scrollIntoView({
                                            block: "nearest"
                                        }), u === n && E && (E.scrollTop = 0), u === r && E && (E.scrollTop = E.scrollHeight), null == u || u.focus(), document.activeElement !== o)) return
                                }
                            } catch (e) {
                                i = !0, l = e
                            } finally {
                                try {
                                    a || null == s.return || s.return()
                                } finally {
                                    if (i) throw l
                                }
                            }
                        }, [O, E]),
                        U = em.useCallback(function() {
                            return F([A, w])
                        }, [F, A, w]);
                    em.useEffect(function() {
                        M && U()
                    }, [M, U]);
                    var B = b.onOpenChange,
                        W = b.triggerPointerDownPosRef;
                    em.useEffect(function() {
                        if (w) {
                            var e = {
                                    x: 0,
                                    y: 0
                                },
                                t = function(t) {
                                    var n, r, o, a;
                                    e = {
                                        x: Math.abs(Math.round(t.pageX) - (null != (n = null == (o = W.current) ? void 0 : o.x) ? n : 0)),
                                        y: Math.abs(Math.round(t.pageY) - (null != (r = null == (a = W.current) ? void 0 : a.y) ? r : 0))
                                    }
                                },
                                n = function(n) {
                                    e.x <= 10 && e.y <= 10 ? n.preventDefault() : w.contains(n.target) || B(!1), document.removeEventListener("pointermove", t), W.current = null
                                };
                            return null !== W.current && (document.addEventListener("pointermove", t), document.addEventListener("pointerup", n, {
                                    capture: !0,
                                    once: !0
                                })),
                                function() {
                                    document.removeEventListener("pointermove", t), document.removeEventListener("pointerup", n, {
                                        capture: !0
                                    })
                                }
                        }
                    }, [w, B, W]), em.useEffect(function() {
                        var e = function() {
                            return B(!1)
                        };
                        return window.addEventListener("blur", e), window.addEventListener("resize", e),
                            function() {
                                window.removeEventListener("blur", e), window.removeEventListener("resize", e)
                            }
                    }, [B]);
                    var z = ev(lh(function(e) {
                            var t = O().filter(function(e) {
                                    return !e.disabled
                                }),
                                n = t.find(function(e) {
                                    return e.ref.current === document.activeElement
                                }),
                                r = lg(t, e, n);
                            r && setTimeout(function() {
                                return r.ref.current.focus()
                            })
                        }), 2),
                        H = z[0],
                        V = z[1],
                        X = em.useCallback(function(e, t, n) {
                            var r = !I.current && !n;
                            (void 0 !== b.value && b.value === t || r) && (L(e), r && (I.current = !0))
                        }, [b.value]),
                        q = em.useCallback(function() {
                            return null == w ? void 0 : w.focus()
                        }, [w]),
                        Y = em.useCallback(function(e, t, n) {
                            var r = !I.current && !n;
                            (void 0 !== b.value && b.value === t || r) && T(e)
                        }, [b.value]),
                        G = "popper" === o ? i1 : i0,
                        Z = G === i1 ? {
                            side: c,
                            sideOffset: s,
                            align: u,
                            alignOffset: d,
                            arrowPadding: f,
                            collisionBoundary: p,
                            collisionPadding: v,
                            sticky: m,
                            hideWhenDetached: h,
                            avoidCollisions: g
                        } : {};
                    return (0, K.jsx)(iZ, {
                        scope: n,
                        content: w,
                        viewport: E,
                        onViewportChange: N,
                        itemRefCallback: X,
                        selectedItem: A,
                        onItemLeave: q,
                        itemTextRefCallback: Y,
                        focusSelectedItem: U,
                        selectedItemText: P,
                        position: o,
                        isPositioned: M,
                        searchRef: H,
                        children: (0, K.jsx)(ni, {
                            as: iJ,
                            allowPinchZoom: !0,
                            children: (0, K.jsx)(tx.FocusScope, {
                                asChild: !0,
                                trapped: b.open,
                                onMountAutoFocus: function(e) {
                                    e.preventDefault()
                                },
                                onUnmountAutoFocus: ti(a, function(e) {
                                    var t;
                                    null == (t = b.trigger) || t.focus({
                                        preventScroll: !0
                                    }), e.preventDefault()
                                }),
                                children: (0, K.jsx)(tb.DismissableLayer, {
                                    asChild: !0,
                                    disableOutsidePointerEvents: !0,
                                    onEscapeKeyDown: i,
                                    onPointerDownOutside: l,
                                    onFocusOutside: function(e) {
                                        return e.preventDefault()
                                    },
                                    onDismiss: function() {
                                        return b.onOpenChange(!1)
                                    },
                                    children: (0, K.jsx)(G, ta(eo({
                                        role: "listbox",
                                        id: b.contentId,
                                        "data-state": b.open ? "open" : "closed",
                                        dir: b.dir,
                                        onContextMenu: function(e) {
                                            return e.preventDefault()
                                        }
                                    }, y, Z), {
                                        onPlaced: function() {
                                            return _(!0)
                                        },
                                        ref: R,
                                        style: eo({
                                            display: "flex",
                                            flexDirection: "column",
                                            outline: "none"
                                        }, y.style),
                                        onKeyDown: ti(y.onKeyDown, function(e) {
                                            var t = e.ctrlKey || e.altKey || e.metaKey;
                                            if ("Tab" === e.key && e.preventDefault(), t || 1 !== e.key.length || V(e.key), ["ArrowUp", "ArrowDown", "Home", "End"].includes(e.key)) {
                                                var n = O().filter(function(e) {
                                                    return !e.disabled
                                                }).map(function(e) {
                                                    return e.ref.current
                                                });
                                                if (["ArrowUp", "End"].includes(e.key) && (n = n.slice().reverse()), ["ArrowUp", "ArrowDown"].includes(e.key)) {
                                                    var r = e.target,
                                                        o = n.indexOf(r);
                                                    n = n.slice(o + 1)
                                                }
                                                setTimeout(function() {
                                                    return F(n)
                                                }), e.preventDefault()
                                            }
                                        })
                                    }))
                                })
                            })
                        })
                    })
                });
            i$.displayName = "SelectContentImpl";
            var i0 = em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.onPlaced,
                    o = e5(e, ["__scopeSelect", "onPlaced"]),
                    a = i_(iq, n),
                    i = iQ(iq, n),
                    l = ev(em.useState(null), 2),
                    c = l[0],
                    s = l[1],
                    u = ev(em.useState(null), 2),
                    d = u[0],
                    f = u[1],
                    p = tu(t, function(e) {
                        return f(e)
                    }),
                    v = ik(n),
                    m = em.useRef(!1),
                    h = em.useRef(!0),
                    g = i.viewport,
                    y = i.selectedItem,
                    b = i.selectedItemText,
                    x = i.focusSelectedItem,
                    w = em.useCallback(function() {
                        if (a.trigger && a.valueNode && c && d && g && y && b) {
                            var e = a.trigger.getBoundingClientRect(),
                                t = d.getBoundingClientRect(),
                                n = a.valueNode.getBoundingClientRect(),
                                o = b.getBoundingClientRect();
                            if ("rtl" !== a.dir) {
                                var i = o.left - t.left,
                                    l = n.left - i,
                                    s = e.left - l,
                                    u = e.width + s,
                                    f = Math.max(u, t.width),
                                    p = a9(l, [10, Math.max(10, window.innerWidth - 10 - f)]);
                                c.style.minWidth = u + "px", c.style.left = p + "px"
                            } else {
                                var h = t.right - o.right,
                                    x = window.innerWidth - n.right - h,
                                    w = window.innerWidth - e.right - x,
                                    S = e.width + w,
                                    C = Math.max(S, t.width),
                                    E = a9(x, [10, Math.max(10, window.innerWidth - 10 - C)]);
                                c.style.minWidth = S + "px", c.style.right = E + "px"
                            }
                            var N = v(),
                                R = window.innerHeight - 20,
                                j = g.scrollHeight,
                                A = window.getComputedStyle(d),
                                L = parseInt(A.borderTopWidth, 10),
                                k = parseInt(A.paddingTop, 10),
                                P = parseInt(A.borderBottomWidth, 10),
                                T = L + k + j + parseInt(A.paddingBottom, 10) + P,
                                O = Math.min(5 * y.offsetHeight, T),
                                D = window.getComputedStyle(g),
                                M = parseInt(D.paddingTop, 10),
                                _ = parseInt(D.paddingBottom, 10),
                                I = e.top + e.height / 2 - 10,
                                F = y.offsetHeight / 2,
                                U = L + k + (y.offsetTop + F);
                            if (U <= I) {
                                var B = N.length > 0 && y === N[N.length - 1].ref.current;
                                c.style.bottom = "0px";
                                var W = Math.max(R - I, F + (B ? _ : 0) + (d.clientHeight - g.offsetTop - g.offsetHeight) + P);
                                c.style.height = U + W + "px"
                            } else {
                                var z = N.length > 0 && y === N[0].ref.current;
                                c.style.top = "0px";
                                var H = Math.max(I, L + g.offsetTop + (z ? M : 0) + F);
                                c.style.height = H + (T - U) + "px", g.scrollTop = U - I + g.offsetTop
                            }
                            c.style.margin = "".concat(10, "px 0"), c.style.minHeight = O + "px", c.style.maxHeight = R + "px", null == r || r(), requestAnimationFrame(function() {
                                return m.current = !0
                            })
                        }
                    }, [v, a.trigger, a.valueNode, c, d, g, y, b, a.dir, r]);
                tp(function() {
                    return w()
                }, [w]);
                var S = ev(em.useState(), 2),
                    C = S[0],
                    E = S[1];
                tp(function() {
                    d && E(window.getComputedStyle(d).zIndex)
                }, [d]);
                var N = em.useCallback(function(e) {
                    e && !0 === h.current && (w(), null == x || x(), h.current = !1)
                }, [w, x]);
                return (0, K.jsx)(i5, {
                    scope: n,
                    contentWrapper: c,
                    shouldExpandOnScrollRef: m,
                    onScrollButtonChange: N,
                    children: (0, K.jsx)("div", {
                        ref: s,
                        style: {
                            display: "flex",
                            flexDirection: "column",
                            position: "fixed",
                            zIndex: C
                        },
                        children: (0, K.jsx)(tR.div, ta(eo({}, o), {
                            ref: p,
                            style: eo({
                                boxSizing: "border-box",
                                maxHeight: "100%"
                            }, o.style)
                        }))
                    })
                })
            });
            i0.displayName = "SelectItemAlignedPosition";
            var i1 = em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.align,
                    o = e.collisionPadding,
                    a = e5(e, ["__scopeSelect", "align", "collisionPadding"]),
                    i = iO(n);
                return (0, K.jsx)(ig, ta(eo({}, i, a), {
                    ref: t,
                    align: void 0 === r ? "start" : r,
                    collisionPadding: void 0 === o ? 10 : o,
                    style: eo({
                        boxSizing: "border-box"
                    }, a.style, {
                        "--radix-select-content-transform-origin": "var(--radix-popper-transform-origin)",
                        "--radix-select-content-available-width": "var(--radix-popper-available-width)",
                        "--radix-select-content-available-height": "var(--radix-popper-available-height)",
                        "--radix-select-trigger-width": "var(--radix-popper-anchor-width)",
                        "--radix-select-trigger-height": "var(--radix-popper-anchor-height)"
                    })
                }))
            });
            i1.displayName = "SelectPopperPosition";
            var i2 = ev(iT(iq, {}), 2),
                i5 = i2[0],
                i4 = i2[1],
                i3 = "SelectViewport",
                i6 = em.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.nonce,
                        o = e5(e, ["__scopeSelect", "nonce"]),
                        a = iQ(i3, n),
                        i = i4(i3, n),
                        l = tu(t, a.onViewportChange),
                        c = em.useRef(0);
                    return (0, K.jsxs)(K.Fragment, {
                        children: [(0, K.jsx)("style", {
                            dangerouslySetInnerHTML: {
                                __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                            },
                            nonce: r
                        }), (0, K.jsx)(iL.Slot, {
                            scope: n,
                            children: (0, K.jsx)(tR.div, ta(eo({
                                "data-radix-select-viewport": "",
                                role: "presentation"
                            }, o), {
                                ref: l,
                                style: eo({
                                    position: "relative",
                                    flex: 1,
                                    overflow: "hidden auto"
                                }, o.style),
                                onScroll: ti(o.onScroll, function(e) {
                                    var t = e.currentTarget,
                                        n = i.contentWrapper,
                                        r = i.shouldExpandOnScrollRef;
                                    if ((null == r ? void 0 : r.current) && n) {
                                        var o = Math.abs(c.current - t.scrollTop);
                                        if (o > 0) {
                                            var a = window.innerHeight - 20,
                                                l = Math.max(parseFloat(n.style.minHeight), parseFloat(n.style.height));
                                            if (l < a) {
                                                var s = l + o,
                                                    u = Math.min(a, s),
                                                    d = s - u;
                                                n.style.height = u + "px", "0px" === n.style.bottom && (t.scrollTop = d > 0 ? d : 0, n.style.justifyContent = "flex-end")
                                            }
                                        }
                                    }
                                    c.current = t.scrollTop
                                })
                            }))
                        })]
                    })
                });
            i6.displayName = i3;
            var i9 = "SelectGroup",
                i7 = ev(iT(i9), 2),
                i8 = i7[0],
                le = i7[1];
            em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e5(e, ["__scopeSelect"]),
                    o = th();
                return (0, K.jsx)(i8, {
                    scope: n,
                    id: o,
                    children: (0, K.jsx)(tR.div, ta(eo({
                        role: "group",
                        "aria-labelledby": o
                    }, r), {
                        ref: t
                    }))
                })
            }).displayName = i9;
            var lt = "SelectLabel";
            em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e5(e, ["__scopeSelect"]),
                    o = le(lt, n);
                return (0, K.jsx)(tR.div, ta(eo({
                    id: o.id
                }, r), {
                    ref: t
                }))
            }).displayName = lt;
            var ln = "SelectItem",
                lr = ev(iT(ln), 2),
                lo = lr[0],
                la = lr[1],
                li = em.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.value,
                        o = e.disabled,
                        a = void 0 !== o && o,
                        i = e.textValue,
                        l = e5(e, ["__scopeSelect", "value", "disabled", "textValue"]),
                        c = i_(ln, n),
                        s = iQ(ln, n),
                        u = c.value === r,
                        d = ev(em.useState(null != i ? i : ""), 2),
                        f = d[0],
                        p = d[1],
                        v = ev(em.useState(!1), 2),
                        m = v[0],
                        h = v[1],
                        g = tu(t, function(e) {
                            var t;
                            return null == (t = s.itemRefCallback) ? void 0 : t.call(s, e, r, a)
                        }),
                        y = th(),
                        b = em.useRef("touch"),
                        x = function() {
                            a || (c.onValueChange(r), c.onOpenChange(!1))
                        };
                    if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
                    return (0, K.jsx)(lo, {
                        scope: n,
                        value: r,
                        disabled: a,
                        textId: y,
                        isSelected: u,
                        onItemTextChange: em.useCallback(function(e) {
                            p(function(t) {
                                var n;
                                return t || (null != (n = null == e ? void 0 : e.textContent) ? n : "").trim()
                            })
                        }, []),
                        children: (0, K.jsx)(iL.ItemSlot, {
                            scope: n,
                            value: r,
                            disabled: a,
                            textValue: f,
                            children: (0, K.jsx)(tR.div, ta(eo({
                                role: "option",
                                "aria-labelledby": y,
                                "data-highlighted": m ? "" : void 0,
                                "aria-selected": u && m,
                                "data-state": u ? "checked" : "unchecked",
                                "aria-disabled": a || void 0,
                                "data-disabled": a ? "" : void 0,
                                tabIndex: a ? void 0 : -1
                            }, l), {
                                ref: g,
                                onFocus: ti(l.onFocus, function() {
                                    return h(!0)
                                }),
                                onBlur: ti(l.onBlur, function() {
                                    return h(!1)
                                }),
                                onClick: ti(l.onClick, function() {
                                    "mouse" !== b.current && x()
                                }),
                                onPointerUp: ti(l.onPointerUp, function() {
                                    "mouse" === b.current && x()
                                }),
                                onPointerDown: ti(l.onPointerDown, function(e) {
                                    b.current = e.pointerType
                                }),
                                onPointerMove: ti(l.onPointerMove, function(e) {
                                    if (b.current = e.pointerType, a) {
                                        var t;
                                        null == (t = s.onItemLeave) || t.call(s)
                                    } else "mouse" === b.current && e.currentTarget.focus({
                                        preventScroll: !0
                                    })
                                }),
                                onPointerLeave: ti(l.onPointerLeave, function(e) {
                                    if (e.currentTarget === document.activeElement) {
                                        var t;
                                        null == (t = s.onItemLeave) || t.call(s)
                                    }
                                }),
                                onKeyDown: ti(l.onKeyDown, function(e) {
                                    var t;
                                    ((null == (t = s.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (iR.includes(e.key) && x(), " " === e.key && e.preventDefault())
                                })
                            }))
                        })
                    })
                });
            li.displayName = ln;
            var ll = "SelectItemText",
                lc = em.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = (e.className, e.style, e5(e, ["__scopeSelect", "className", "style"])),
                        o = i_(ll, n),
                        a = iQ(ll, n),
                        i = la(ll, n),
                        l = iU(ll, n),
                        c = ev(em.useState(null), 2),
                        s = c[0],
                        u = c[1],
                        d = tu(t, function(e) {
                            return u(e)
                        }, i.onItemTextChange, function(e) {
                            var t;
                            return null == (t = a.itemTextRefCallback) ? void 0 : t.call(a, e, i.value, i.disabled)
                        }),
                        f = null == s ? void 0 : s.textContent,
                        p = em.useMemo(function() {
                            return (0, K.jsx)("option", {
                                value: i.value,
                                disabled: i.disabled,
                                children: f
                            }, i.value)
                        }, [i.disabled, i.value, f]),
                        v = l.onNativeOptionAdd,
                        m = l.onNativeOptionRemove;
                    return tp(function() {
                        return v(p),
                            function() {
                                return m(p)
                            }
                    }, [v, m, p]), (0, K.jsxs)(K.Fragment, {
                        children: [(0, K.jsx)(tR.span, ta(eo({
                            id: i.textId
                        }, r), {
                            ref: d
                        })), i.isSelected && o.valueNode && !o.valueNodeHasChildren ? tw.createPortal(r.children, o.valueNode) : null]
                    })
                });
            lc.displayName = ll;
            var ls = "SelectItemIndicator";
            em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e5(e, ["__scopeSelect"]);
                return la(ls, n).isSelected ? (0, K.jsx)(tR.span, ta(eo({
                    "aria-hidden": !0
                }, r), {
                    ref: t
                })) : null
            }).displayName = ls;
            var lu = "SelectScrollUpButton";
            em.forwardRef(function(e, t) {
                var n = iQ(lu, e.__scopeSelect),
                    r = i4(lu, e.__scopeSelect),
                    o = ev(em.useState(!1), 2),
                    a = o[0],
                    i = o[1],
                    l = tu(t, r.onScrollButtonChange);
                return tp(function() {
                    if (n.viewport && n.isPositioned) {
                        var e = function() {
                                i(t.scrollTop > 0)
                            },
                            t = n.viewport;
                        return e(), t.addEventListener("scroll", e),
                            function() {
                                return t.removeEventListener("scroll", e)
                            }
                    }
                }, [n.viewport, n.isPositioned]), a ? (0, K.jsx)(lf, ta(eo({}, e), {
                    ref: l,
                    onAutoScroll: function() {
                        var e = n.viewport,
                            t = n.selectedItem;
                        e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
                    }
                })) : null
            }).displayName = lu;
            var ld = "SelectScrollDownButton";
            em.forwardRef(function(e, t) {
                var n = iQ(ld, e.__scopeSelect),
                    r = i4(ld, e.__scopeSelect),
                    o = ev(em.useState(!1), 2),
                    a = o[0],
                    i = o[1],
                    l = tu(t, r.onScrollButtonChange);
                return tp(function() {
                    if (n.viewport && n.isPositioned) {
                        var e = function() {
                                var e = t.scrollHeight - t.clientHeight;
                                i(Math.ceil(t.scrollTop) < e)
                            },
                            t = n.viewport;
                        return e(), t.addEventListener("scroll", e),
                            function() {
                                return t.removeEventListener("scroll", e)
                            }
                    }
                }, [n.viewport, n.isPositioned]), a ? (0, K.jsx)(lf, ta(eo({}, e), {
                    ref: l,
                    onAutoScroll: function() {
                        var e = n.viewport,
                            t = n.selectedItem;
                        e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
                    }
                })) : null
            }).displayName = ld;
            var lf = em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.onAutoScroll,
                    o = e5(e, ["__scopeSelect", "onAutoScroll"]),
                    a = iQ("SelectScrollButton", n),
                    i = em.useRef(null),
                    l = ik(n),
                    c = em.useCallback(function() {
                        null !== i.current && (window.clearInterval(i.current), i.current = null)
                    }, []);
                return em.useEffect(function() {
                    return function() {
                        return c()
                    }
                }, [c]), tp(function() {
                    var e, t = l().find(function(e) {
                        return e.ref.current === document.activeElement
                    });
                    null == t || null == (e = t.ref.current) || e.scrollIntoView({
                        block: "nearest"
                    })
                }, [l]), (0, K.jsx)(tR.div, ta(eo({
                    "aria-hidden": !0
                }, o), {
                    ref: t,
                    style: eo({
                        flexShrink: 0
                    }, o.style),
                    onPointerDown: ti(o.onPointerDown, function() {
                        null === i.current && (i.current = window.setInterval(r, 50))
                    }),
                    onPointerMove: ti(o.onPointerMove, function() {
                        var e;
                        null == (e = a.onItemLeave) || e.call(a), null === i.current && (i.current = window.setInterval(r, 50))
                    }),
                    onPointerLeave: ti(o.onPointerLeave, function() {
                        c()
                    })
                }))
            });
            em.forwardRef(function(e, t) {
                e.__scopeSelect;
                var n = e5(e, ["__scopeSelect"]);
                return (0, K.jsx)(tR.div, ta(eo({
                    "aria-hidden": !0
                }, n), {
                    ref: t
                }))
            }).displayName = "SelectSeparator";
            var lp = "SelectArrow";

            function lv(e) {
                return "" === e || void 0 === e
            }
            em.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e5(e, ["__scopeSelect"]),
                    o = iO(n),
                    a = i_(lp, n),
                    i = iQ(lp, n);
                return a.open && "popper" === i.position ? (0, K.jsx)(ix, ta(eo({}, o, r), {
                    ref: t
                })) : null
            }).displayName = lp;
            var lm = em.forwardRef(function(e, t) {
                var n, r = e.value,
                    o = e5(e, ["value"]),
                    a = em.useRef(null),
                    i = tu(t, a),
                    l = (n = em.useRef({
                        value: r,
                        previous: r
                    }), em.useMemo(function() {
                        return n.current.value !== r && (n.current.previous = n.current.value, n.current.value = r), n.current.previous
                    }, [r]));
                return em.useEffect(function() {
                    var e = a.current,
                        t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
                    if (l !== r && t) {
                        var n = new Event("change", {
                            bubbles: !0
                        });
                        t.call(e, r), e.dispatchEvent(n)
                    }
                }, [l, r]), (0, K.jsx)(iE, {
                    asChild: !0,
                    children: (0, K.jsx)("select", ta(eo({}, o), {
                        ref: i,
                        defaultValue: r
                    }))
                })
            });

            function lh(e) {
                var t = tg(e),
                    n = em.useRef(""),
                    r = em.useRef(0),
                    o = em.useCallback(function(e) {
                        var o = n.current + e;
                        t(o),
                            function e(t) {
                                n.current = t, window.clearTimeout(r.current), "" !== t && (r.current = window.setTimeout(function() {
                                    return e("")
                                }, 1e3))
                            }(o)
                    }, [t]),
                    a = em.useCallback(function() {
                        n.current = "", window.clearTimeout(r.current)
                    }, []);
                return em.useEffect(function() {
                    return function() {
                        return window.clearTimeout(r.current)
                    }
                }, []), [n, o, a]
            }

            function lg(e, t, n) {
                var r, o, a = t.length > 1 && Array.from(t).every(function(e) {
                        return e === t[0]
                    }) ? t[0] : t,
                    i = n ? e.indexOf(n) : -1,
                    l = (r = e, o = Math.max(i, 0), r.map(function(e, t) {
                        return r[(o + t) % r.length]
                    }));
                1 === a.length && (l = l.filter(function(e) {
                    return e !== n
                }));
                var c = l.find(function(e) {
                    return e.textValue.toLowerCase().startsWith(a.toLowerCase())
                });
                return c !== n ? c : void 0
            }
            lm.displayName = "BubbleSelect";
            var ly = (0, em.createContext)(null),
                lb = {
                    XSmall: "size-300",
                    Small: "size-400",
                    Medium: "size-500",
                    Large: "size-600"
                },
                lx = {
                    XSmall: "padding-x-medium",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                lw = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                lS = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                lC = {
                    XSmall: "gap-xsmall",
                    Small: "gap-small",
                    Medium: "gap-small",
                    Large: "gap-small"
                },
                lE = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                lN = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                },
                lR = (0, em.forwardRef)(function(e, t) {
                    var n = e.label,
                        r = e.labelTooltip,
                        o = e.ariaLabelledBy,
                        a = e.ariaLabel,
                        i = e.className,
                        l = e.size,
                        c = e.variant,
                        s = void 0 === c ? "Standard" : c,
                        u = e.value,
                        d = e.placeholder,
                        f = e.isDisabled,
                        p = e.hasError,
                        v = e.hint,
                        m = e.onValueChange,
                        h = e.onOpenChange,
                        g = e.children,
                        y = rR(),
                        b = (0, em.useMemo)(function() {
                            return {
                                size: l
                            }
                        }, [l]),
                        x = n ? eh().createElement("span", {
                            id: y,
                            className: e3(lw[l], "content-emphasis")
                        }, n) : null;
                    return eh().createElement(ly.Provider, {
                        value: b
                    }, eh().createElement("div", {
                        className: e3("flex flex-col", f && ["opacity-[0.5]", "pointer-events-none"], lC[l], i)
                    }, x && (r ? eh().createElement("div", {
                        className: "flex items-center gap-xsmall"
                    }, x, eh().createElement(a4, r)) : x), eh().createElement(iB, {
                        value: u,
                        disabled: f,
                        onValueChange: m,
                        onOpenChange: h
                    }, eh().createElement(iz, {
                        className: e3("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", a3[s], a6[s], lE[l], lN[l], lx[l], lS[l], p ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", void 0 === u ? "content-muted" : "content-default"),
                        ref: t,
                        "aria-labelledby": n ? y : o,
                        "aria-label": a
                    }, eh().createElement(e9, null), eh().createElement("div", {
                        className: "grow-1 text-truncate-split text-align-x-left"
                    }, eh().createElement(iV, {
                        placeholder: d
                    })), eh().createElement(iX, {
                        className: e3(lb[l], "icon icon-regular-chevron-large-down content-default")
                    })), eh().createElement(iK, null, eh().createElement(iY, {
                        position: "popper",
                        className: "padding-y-small foundation-web-portal-zindex",
                        style: {
                            maxHeight: "var(--radix-select-content-available-height)"
                        }
                    }, g))), v && eh().createElement("span", {
                        className: e3("text-caption-small", {
                            "content-system-alert": p,
                            "content-default": !p
                        })
                    }, v)))
                });

            function lj(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }
            lR.displayName = "Dropdown", "u" > typeof window && window.document && window.document.createElement;

            function lA(e, t, n) {
                return (lA = rS() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var o = new(Function.bind.apply(e, r));
                    return n && rC(o, n.prototype), o
                }).apply(null, arguments)
            }

            function lL(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (lL = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return lA(e, arguments, rw(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), rC(n, e)
                })(e)
            }
            lL(Map);
            var lk = em[" useInsertionEffect ".trim().toString()] || tp;
            Symbol("RADIX:SYNC_STATE");
            var lP = "rovingFocusGroup.onEntryFocus",
                lT = {
                    bubbles: !1,
                    cancelable: !0
                },
                lO = "RovingFocusGroup",
                lD = ev((k = (L = ev(td(A = lO + "CollectionProvider"), 2))[0], P = L[1], O = (T = ev(k(A, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], D = T[1], (M = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = eh().useRef(null),
                        o = eh().useRef(new Map).current;
                    return (0, K.jsx)(O, {
                        scope: t,
                        itemMap: o,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = A, I = nq(_ = lO + "CollectionSlot"), (F = eh().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        o = tu(t, D(_, n).collectionRef);
                    return (0, K.jsx)(I, {
                        ref: o,
                        children: r
                    })
                })).displayName = _, B = "data-radix-collection-item", W = nq(U = lO + "CollectionItemSlot"), (z = eh().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        o = e5(e, ["scope", "children"]),
                        a = eh().useRef(null),
                        i = tu(t, a),
                        l = D(U, n);
                    return eh().useEffect(function() {
                        return l.itemMap.set(a, eo({
                                ref: a
                            }, o)),
                            function() {
                                l.itemMap.delete(a)
                            }
                    }), (0, K.jsx)(W, ta(eo({}, er({}, B, "")), {
                        ref: i,
                        children: r
                    }))
                })).displayName = U, [{
                    Provider: M,
                    Slot: F,
                    ItemSlot: z
                }, function(e) {
                    var t = D(lO + "CollectionConsumer", e);
                    return eh().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(B, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, P]), 3),
                lM = lD[0],
                l_ = lD[1],
                lI = ev(td(lO, [lD[2]]), 2),
                lF = lI[0];
            lI[1];
            var lU = ev(lF(lO), 2),
                lB = lU[0],
                lW = lU[1],
                lz = em.forwardRef(function(e, t) {
                    return (0, K.jsx)(lM.Provider, {
                        scope: e.__scopeRovingFocusGroup,
                        children: (0, K.jsx)(lM.Slot, {
                            scope: e.__scopeRovingFocusGroup,
                            children: (0, K.jsx)(lH, ta(eo({}, e), {
                                ref: t
                            }))
                        })
                    })
                });
            lz.displayName = lO;
            var lH = em.forwardRef(function(e, t) {
                    var n, r, o, a, i, l, c, s, u, d, f, p, v, m, h, g, y, b, x, w, S = e.__scopeRovingFocusGroup,
                        C = e.orientation,
                        E = e.loop,
                        N = e.dir,
                        R = e.currentTabStopId,
                        j = e.defaultCurrentTabStopId,
                        A = e.onCurrentTabStopIdChange,
                        L = e.onEntryFocus,
                        k = e.preventScrollOnEntryFocus,
                        P = void 0 !== k && k,
                        T = e5(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                        O = em.useRef(null),
                        D = tu(t, O),
                        M = a8(N),
                        _ = ev((d = (u = {
                            prop: R,
                            defaultProp: null != j ? j : null,
                            onChange: A,
                            caller: lO
                        }).prop, f = u.defaultProp, p = u.onChange, v = u.caller, h = (m = ev((r = (n = {
                            defaultProp: f,
                            onChange: void 0 === p ? function() {} : p
                        }).defaultProp, o = n.onChange, i = (a = ev(em.useState(r), 2))[0], l = a[1], c = em.useRef(i), s = em.useRef(o), lk(function() {
                            s.current = o
                        }, [o]), em.useEffect(function() {
                            if (c.current !== i) {
                                var e;
                                null == (e = s.current) || e.call(s, i), c.current = i
                            }
                        }, [i, c]), [i, l, s]), 3))[0], g = m[1], y = m[2], x = (b = void 0 !== d) ? d : h, w = em.useRef(void 0 !== d), em.useEffect(function() {
                            var e = w.current;
                            if (e !== b) {
                                var t = b ? "controlled" : "uncontrolled";
                                console.warn("".concat(v, " is changing from ").concat(e ? "controlled" : "uncontrolled", " to ").concat(t, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
                            }
                            w.current = b
                        }, [b, v]), [x, em.useCallback(function(e) {
                            if (b) {
                                var t, n = "function" == typeof e ? e(d) : e;
                                n !== d && (null == (t = y.current) || t.call(y, n))
                            } else g(e)
                        }, [b, d, g, y])]), 2),
                        I = _[0],
                        F = _[1],
                        U = ev(em.useState(!1), 2),
                        B = U[0],
                        W = U[1],
                        z = tg(L),
                        H = l_(S),
                        V = em.useRef(!1),
                        X = ev(em.useState(0), 2),
                        q = X[0],
                        Y = X[1];
                    return em.useEffect(function() {
                        var e = O.current;
                        if (e) return e.addEventListener(lP, z),
                            function() {
                                return e.removeEventListener(lP, z)
                            }
                    }, [z]), (0, K.jsx)(lB, {
                        scope: S,
                        orientation: C,
                        dir: M,
                        loop: void 0 !== E && E,
                        currentTabStopId: I,
                        onItemFocus: em.useCallback(function(e) {
                            return F(e)
                        }, [F]),
                        onItemShiftTab: em.useCallback(function() {
                            return W(!0)
                        }, []),
                        onFocusableItemAdd: em.useCallback(function() {
                            return Y(function(e) {
                                return e + 1
                            })
                        }, []),
                        onFocusableItemRemove: em.useCallback(function() {
                            return Y(function(e) {
                                return e - 1
                            })
                        }, []),
                        children: (0, K.jsx)(nZ.div, ta(eo({
                            tabIndex: B || 0 === q ? -1 : 0,
                            "data-orientation": C
                        }, T), {
                            ref: D,
                            style: eo({
                                outline: "none"
                            }, e.style),
                            onMouseDown: lj(e.onMouseDown, function() {
                                V.current = !0
                            }),
                            onFocus: lj(e.onFocus, function(e) {
                                var t = !V.current;
                                if (e.target === e.currentTarget && t && !B) {
                                    var n = new CustomEvent(lP, lT);
                                    if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                        var r = H().filter(function(e) {
                                            return e.focusable
                                        });
                                        lq([r.find(function(e) {
                                            return e.active
                                        }), r.find(function(e) {
                                            return e.id === I
                                        })].concat(tl(r)).filter(Boolean).map(function(e) {
                                            return e.ref.current
                                        }), P)
                                    }
                                }
                                V.current = !1
                            }),
                            onBlur: lj(e.onBlur, function() {
                                return W(!1)
                            })
                        }))
                    })
                }),
                lV = "RovingFocusGroupItem",
                lX = em.forwardRef(function(e, t) {
                    var n = e.__scopeRovingFocusGroup,
                        r = e.focusable,
                        o = void 0 === r || r,
                        a = e.active,
                        i = e.tabStopId,
                        l = e.children,
                        c = e5(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                        s = th(),
                        u = i || s,
                        d = lW(lV, n),
                        f = d.currentTabStopId === u,
                        p = l_(n),
                        v = d.onFocusableItemAdd,
                        m = d.onFocusableItemRemove,
                        h = d.currentTabStopId;
                    return em.useEffect(function() {
                        if (o) return v(),
                            function() {
                                return m()
                            }
                    }, [o, v, m]), (0, K.jsx)(lM.ItemSlot, {
                        scope: n,
                        id: u,
                        focusable: o,
                        active: void 0 !== a && a,
                        children: (0, K.jsx)(nZ.span, ta(eo({
                            tabIndex: f ? 0 : -1,
                            "data-orientation": d.orientation
                        }, c), {
                            ref: t,
                            onMouseDown: lj(e.onMouseDown, function(e) {
                                o ? d.onItemFocus(u) : e.preventDefault()
                            }),
                            onFocus: lj(e.onFocus, function() {
                                return d.onItemFocus(u)
                            }),
                            onKeyDown: lj(e.onKeyDown, function(e) {
                                if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                                if (e.target === e.currentTarget) {
                                    var t = function(e, t, n) {
                                        var r, o = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                        if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(o)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(o))) return lK[o]
                                    }(e, d.orientation, d.dir);
                                    if (void 0 !== t) {
                                        if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
                                        e.preventDefault();
                                        var n = p().filter(function(e) {
                                            return e.focusable
                                        }).map(function(e) {
                                            return e.ref.current
                                        });
                                        if ("last" === t) n.reverse();
                                        else if ("prev" === t || "next" === t) {
                                            "prev" === t && n.reverse();
                                            var r, o, a = n.indexOf(e.currentTarget);
                                            n = d.loop ? (r = n, o = a + 1, r.map(function(e, t) {
                                                return r[(o + t) % r.length]
                                            })) : n.slice(a + 1)
                                        }
                                        setTimeout(function() {
                                            return lq(n)
                                        })
                                    }
                                }
                            }),
                            children: "function" == typeof l ? l({
                                isCurrentTabStop: f,
                                hasTabStop: null != h
                            }) : l
                        }))
                    })
                });
            lX.displayName = lV;
            var lK = {
                ArrowLeft: "prev",
                ArrowUp: "prev",
                ArrowRight: "next",
                ArrowDown: "next",
                PageUp: "first",
                Home: "first",
                PageDown: "last",
                End: "last"
            };

            function lq(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = document.activeElement,
                    r = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var i, l = e[Symbol.iterator](); !(r = (i = l.next()).done); r = !0) {
                        var c = i.value;
                        if (c === n || (c.focus({
                                preventScroll: t
                            }), document.activeElement !== n)) return
                    }
                } catch (e) {
                    o = !0, a = e
                } finally {
                    try {
                        r || null == l.return || l.return()
                    } finally {
                        if (o) throw a
                    }
                }
            }
            var lY = {
                    XSmall: "radius-medium",
                    Small: "radius-large",
                    Medium: "radius-large",
                    Large: "radius-large"
                },
                lG = {
                    XSmall: "padding-xsmall",
                    Small: "padding-small",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                lZ = {
                    XSmall: "padding-x-medium",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                lQ = {
                    XSmall: "padding-y-xsmall",
                    Small: "padding-y-small",
                    Medium: "padding-y-small",
                    Large: "padding-y-medium"
                },
                lJ = {
                    XSmall: "gap-x-medium",
                    Small: "gap-x-medium",
                    Medium: "gap-x-medium",
                    Large: "gap-x-large"
                },
                l$ = {
                    XSmall: "gap-y-xxsmall",
                    Small: "gap-y-xxsmall",
                    Medium: "gap-y-xsmall",
                    Large: "gap-y-xsmall"
                },
                l0 = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                l1 = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                l2 = (0, em.createContext)(null),
                l5 = function() {
                    var e = (0, em.useContext)(l2);
                    if (!e) throw Error("Menu components must be used within a Menu");
                    return e
                },
                l4 = function(e) {
                    var t, n = e.children,
                        r = e.className,
                        o = e.size,
                        a = (0, em.useContext)(ly),
                        i = a ? "dropdown" : "standalone",
                        l = null != (t = null != o ? o : null == a ? void 0 : a.size) ? t : "Medium",
                        c = (0, em.useMemo)(function() {
                            return {
                                size: l,
                                mode: i
                            }
                        }, [l, i]),
                        s = e3("foundation-web-menu bg-surface-100 stroke-standard stroke-default shadow-transient-high", lY[l], r),
                        u = "standalone" === i ? eh().createElement(lz, {
                            asChild: !0,
                            orientation: "vertical",
                            loop: !0
                        }, eh().createElement("div", {
                            role: "menu",
                            tabIndex: -1,
                            className: s
                        }, n)) : eh().createElement("div", {
                            className: s
                        }, n);
                    return eh().createElement(l2.Provider, {
                        value: c
                    }, "dropdown" === i ? eh().createElement(i6, {
                        asChild: !0,
                        style: {
                            width: "var(--radix-popper-anchor-width)"
                        }
                    }, u) : u)
                },
                l3 = function(e) {
                    var t = e.children,
                        n = e.className,
                        r = l5().size;
                    return eh().createElement("div", {
                        role: "group",
                        className: e3(lG[r], n)
                    }, t)
                },
                l6 = function(e) {
                    var t, n = e.value,
                        r = e.leading,
                        o = e.title,
                        a = e.description,
                        i = e.trailing,
                        l = e.disabled,
                        c = e.className,
                        s = e.onSelect,
                        u = e.asChild,
                        d = e.children,
                        f = e5(e, ["value", "leading", "title", "description", "trailing", "disabled", "className", "onSelect", "asChild", "children"]),
                        p = l5(),
                        v = p.size,
                        m = p.mode,
                        h = e3(e6, "foundation-web-menu-item flex items-center content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full", l0[v], lZ[v], lQ[v], lJ[v], l1[v], l && "opacity-[0.5]", l && "pointer-events-none", c),
                        g = eh().createElement("span", {
                            className: "foundation-web-menu-item-title text-no-wrap text-truncate-split content-emphasis"
                        }, o);
                    switch (m) {
                        case "dropdown":
                            g = eh().createElement(lc, {
                                asChild: !0
                            }, g);
                            break;
                        case "standalone":
                            break;
                        default:
                            console.error("Invalid menu mode:", m)
                    }
                    var y = eh().createElement(eh().Fragment, null, !l && eh().createElement(e9, null), r, eh().createElement("div", {
                        className: e3("grow-1 text-truncate-split flex flex-col", l$[v])
                    }, g, a && eh().createElement("div", {
                        className: "foundation-web-menu-item-description content-muted"
                    }, a)), i);
                    if (u) {
                        f.as;
                        var b = e5(f, ["as"]),
                            x = eh().Children.only(d),
                            w = void 0 === o && x.props.children;
                        t = eh().createElement(rr, ta(eo({}, b), {
                            role: "standalone" === m ? "menuitem" : void 0,
                            "aria-disabled": l || void 0,
                            className: h,
                            style: {
                                outlineOffset: 0
                            },
                            onClick: l ? void 0 : s
                        }), w ? eh().cloneElement(x, {}, eh().createElement(eh().Fragment, null, !l && eh().createElement(e9, null), x.props.children)) : eh().cloneElement(x, {}, y))
                    } else if ("a" === f.as) {
                        f.as;
                        var S = f.href,
                            C = e5(f, ["as", "href"]);
                        t = eh().createElement("a", ta(eo({}, C), {
                            role: "standalone" === m ? "menuitem" : void 0,
                            "aria-disabled": l,
                            href: l ? void 0 : S,
                            className: h,
                            style: {
                                outlineOffset: 0,
                                textDecoration: "none"
                            },
                            onClick: l ? void 0 : s
                        }), y)
                    } else {
                        f.as;
                        var E = e5(f, ["as"]);
                        t = eh().createElement("button", ta(eo({
                            type: "button"
                        }, E), {
                            role: "standalone" === m ? "menuitem" : void 0,
                            "aria-disabled": l,
                            className: h,
                            style: {
                                outlineOffset: 0
                            },
                            onClick: l ? void 0 : s
                        }), y)
                    }
                    return "dropdown" === m ? eh().createElement(li, {
                        value: n,
                        disabled: l,
                        asChild: !0
                    }, t) : eh().createElement(lX, {
                        asChild: !0,
                        focusable: !0,
                        tabStopId: n
                    }, t)
                },
                l9 = {
                    Small: {
                        dimension: 16,
                        strokeWidth: 2,
                        textClass: "text-caption-small"
                    },
                    Medium: {
                        dimension: 32,
                        strokeWidth: 3,
                        textClass: "text-caption-small",
                        valueContainerSize: 36
                    },
                    Large: {
                        dimension: 48,
                        strokeWidth: 4,
                        textClass: "text-caption-medium",
                        valueContainerSize: 52
                    }
                },
                l7 = eh().forwardRef(function(e, t) {
                    var n = e8([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        a = r.className,
                        i = r.size,
                        l = void 0 === i ? "Large" : i,
                        c = r.variant,
                        s = r.value,
                        u = r.showValue,
                        d = void 0 !== u && u,
                        f = r.ariaLabel,
                        p = e5(r, ["className", "size", "variant", "value", "showValue", "ariaLabel"]),
                        v = ev(o, 1)[0],
                        m = l9[l],
                        h = m.dimension,
                        g = m.strokeWidth,
                        y = m.textClass,
                        b = m.valueContainerSize,
                        x = (h - g) / 2,
                        w = 2 * Math.PI * x,
                        S = h / 2,
                        C = Math.min(100, Math.max(0, void 0 === s ? 0 : s)),
                        E = d && void 0 !== b ? b : h,
                        N = "Determinate" === (void 0 === c ? "Determinate" : c);
                    return eh().createElement("div", eo({
                        ref: v,
                        className: e3("foundation-web-progress-circle inline-flex items-center justify-center", a),
                        role: "progressbar",
                        "aria-label": f,
                        "aria-valuemin": N ? 0 : void 0,
                        "aria-valuemax": N ? 100 : void 0,
                        "aria-valuenow": N ? C : void 0,
                        style: {
                            width: E,
                            height: E
                        }
                    }, p), eh().createElement("svg", {
                        width: h,
                        height: h,
                        viewBox: "0 0 ".concat(h, " ").concat(h),
                        className: "relative"
                    }, eh().createElement("circle", {
                        cx: S,
                        cy: S,
                        r: x,
                        fill: "none",
                        strokeWidth: g,
                        style: {
                            stroke: "var(--color-shift-200)"
                        }
                    }), eh().createElement("circle", {
                        cx: S,
                        cy: S,
                        r: x,
                        fill: "none",
                        strokeWidth: g,
                        strokeDasharray: N ? w : "".concat(.75 * w, " ").concat(.25 * w),
                        strokeDashoffset: N ? w * (1 - C / 100) : 0,
                        strokeLinecap: "round",
                        className: e3(!N && "foundation-web-progress-circle-indeterminate"),
                        style: N ? {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transform: "rotate(-90deg)",
                            transformOrigin: "50% 50%",
                            transition: "stroke-dashoffset 0.3s ease-out"
                        } : {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transformOrigin: "50% 50%"
                        }
                    })), N && d && "Large" === l && eh().createElement("div", {
                        className: e3("absolute content-emphasis flex items-center justify-center", y),
                        "aria-hidden": "true"
                    }, eh().createElement("span", null, Math.round(C)), eh().createElement("span", null, "%")))
                });
            l7.displayName = "ProgressCircle";
            var l8 = rE.eventStreamService.eventTypes,
                ce = "Localization",
                ct = {
                    changeLanguage: {
                        name: "changeLanguage",
                        type: l8.formInteraction,
                        context: ce,
                        requiredParams: ["userId", "newSupportedLocaleCode", "previousSupportedLocaleCode"]
                    },
                    changeLanguageModal: {
                        name: "changeLanguageModal",
                        type: l8.formInteraction,
                        context: ce,
                        requiredParams: ["userId", "newSupportedLocaleCode"]
                    }
                },
                cn = rE.dataStores.localeDataStore,
                cr = function(e) {
                    return e.locale && e.locale.nativeName ? e.isEnabledForFullExperience ? e.locale.nativeName : "".concat(e.locale.nativeName, "*") : ""
                },
                co = function(e) {
                    var t;
                    if ("function" != typeof e && null !== e) throw TypeError("Super expression must either be null or a function");

                    function n(e) {
                        var t;
                        if (!tz(this, n)) throw TypeError("Cannot call a class as a function");
                        return (t = function(e, t, n) {
                            t = rw(t);
                            var r = rS() ? Reflect.construct(t, n || [], rw(e).constructor) : t.apply(e, n);
                            if (r && ("object" === (0, e4._)(r) || "function" == typeof r)) return r;
                            if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                            return e
                        }(this, n, [e])).state = {
                            supportedLocales: [],
                            userLocale: {},
                            showUnsupportedModal: !1,
                            isUserLocaleUnsupported: !1,
                            isLocaleUpdateInProgress: !1
                        }, t.handleNativeLanguageChange = t.handleNativeLanguageChange.bind(t), t.hideUnsupportedModal = t.hideUnsupportedModal.bind(t), t
                    }
                    return n.prototype = Object.create(e && e.prototype, {
                            constructor: {
                                value: n,
                                writable: !0,
                                configurable: !0
                            }
                        }), e && rC(n, e), t = [{
                            key: "componentDidMount",
                            value: function() {
                                this.loadSupportedLocales()
                            }
                        }, {
                            key: "handleLanguageChange",
                            value: function(e) {
                                var t = this,
                                    n = eo({}, e.locale),
                                    r = this.state.userLocale,
                                    o = this.props,
                                    a = o.isAuthenticatedUser,
                                    i = o.onLanguageChange,
                                    l = eo({}, r);
                                a ? (this.setState({
                                    isLocaleUpdateInProgress: !0
                                }), cn.setUserLocale(n.locale).then(function() {
                                    return ew(function() {
                                        return eS(this, function(t) {
                                            switch (t.label) {
                                                case 0:
                                                    return [4, ew(function() {
                                                        return eS(this, function(e) {
                                                            switch (e.label) {
                                                                case 0:
                                                                    return [4, el.httpService.post({
                                                                        url: "".concat(eV().authApi, "/v2/session/refresh"),
                                                                        withCredentials: !0
                                                                    }, {})];
                                                                case 1:
                                                                    return e.sent(), [2]
                                                            }
                                                        })
                                                    })()];
                                                case 1:
                                                    return t.sent(), e.isEnabledForFullExperience ? i(n) : (this.showUnsupportedLocaleMessage(), this.showUnsupportedLocaleModal(n)), [2]
                                            }
                                        })
                                    }).call(t)
                                }, function(e) {
                                    console.error(e)
                                }).finally(function() {
                                    t.setState({
                                        isLocaleUpdateInProgress: !1
                                    })
                                })) : i(n), this.setUserLocaleByLocaleCode(n.locale), rE.eventStreamService.sendEvent(ct.changeLanguage, {
                                    userId: ea.authenticatedUser.id,
                                    newSupportedLocaleCode: n.locale,
                                    previousSupportedLocaleCode: l.locale.locale
                                })
                            }
                        }, {
                            key: "getFoundationSelector",
                            value: function() {
                                var e, t, n = this,
                                    r = this.state,
                                    o = r.supportedLocales,
                                    a = r.userLocale,
                                    i = r.isLocaleUpdateInProgress,
                                    l = (e = Object).assign.apply(e, tl(o.map(function(e) {
                                        return er({}, e.locale.locale, e)
                                    })));
                                return (0, K.jsx)(lR, {
                                    value: null == a || null == (t = a.locale) ? void 0 : t.locale,
                                    className: "form-group",
                                    onValueChange: function(e) {
                                        return n.handleLanguageChange(l[e])
                                    },
                                    size: "Medium",
                                    placeholder: "Language",
                                    isDisabled: i,
                                    children: (0, K.jsx)(l4, {
                                        children: (0, K.jsx)(l3, {
                                            children: o.map(function(e) {
                                                return (0, K.jsx)(l6, {
                                                    title: cr(e),
                                                    value: e.locale.locale
                                                }, e.locale.id)
                                            })
                                        })
                                    })
                                })
                            }
                        }, {
                            key: "handleNativeLanguageChange",
                            value: function(e) {
                                var t = this.state.supportedLocales,
                                    n = e.target.value,
                                    r = t.find(function(e) {
                                        return e.locale.locale === n
                                    });
                                this.handleLanguageChange(r)
                            }
                        }, {
                            key: "getNativeSelector",
                            value: function() {
                                var e = this.state,
                                    t = e.supportedLocales,
                                    n = e.userLocale,
                                    r = t.map(function(e) {
                                        return {
                                            value: e.locale.locale,
                                            key: e.locale.id,
                                            label: cr(e)
                                        }
                                    }),
                                    o = n.locale && n.locale.locale;
                                return r.length > 0 && (0, K.jsx)("select", {
                                    id: "language-switcher",
                                    className: "flex items-center justify-between width-full bg-none stroke-standard stroke-contrast-alpha cursor-pointer radius-medium height-1000 text-body-medium padding-x-medium",
                                    value: o,
                                    onChange: this.handleNativeLanguageChange,
                                    children: r.map(function(e) {
                                        return (0, K.jsx)("option", {
                                            value: e.value,
                                            className: "flex width-full items-center bg-none padding-x-medium stroke-standard ",
                                            children: e.label
                                        }, e.key)
                                    })
                                })
                            }
                        }, {
                            key: "getSelector",
                            value: function() {
                                return this.props.isNative ? this.getNativeSelector() : this.getFoundationSelector()
                            }
                        }, {
                            key: "setUserLocaleByLocaleCode",
                            value: function(e) {
                                var t = this.findSupportedLocaleByLocaleCode(e);
                                this.setState({
                                    userLocale: eo({}, t)
                                }), t.isEnabledForFullExperience || this.showUnsupportedLocaleMessage()
                            }
                        }, {
                            key: "sortSupportedLocalesByFullExperience",
                            value: function(e) {
                                if (Array.isArray(e)) {
                                    var t = e.filter(function(e) {
                                            return e.isEnabledForFullExperience
                                        }).sort(function(e, t) {
                                            return e.locale.nativeName > t.locale.nativeName ? 1 : -1
                                        }),
                                        n = e.filter(function(e) {
                                            return !e.isEnabledForFullExperience
                                        }).sort(function(e, t) {
                                            return e.locale.nativeName > t.locale.nativeName ? 1 : -1
                                        });
                                    return tl(t).concat(tl(n))
                                }
                                return e
                            }
                        }, {
                            key: "filterLocalesBySeoSupport",
                            value: function(e) {
                                return Array.isArray(e) ? e.filter(function(e) {
                                    return e.isEnabledForFullExperience && 2 === e.locale.language.languageCode.length
                                }).sort(function(e, t) {
                                    return e.locale.nativeName > t.locale.nativeName ? 1 : -1
                                }) : e
                            }
                        }, {
                            key: "findSupportedLocaleByLocaleCode",
                            value: function(e) {
                                return this.state.supportedLocales.find(function(t) {
                                    return t.locale.locale === e
                                })
                            }
                        }, {
                            key: "loadSupportedLocales",
                            value: function() {
                                var e = this;
                                cn.getLocalesWithCache(6e5).then(function(t) {
                                    e.props.hideSeoUnsupportedLocales ? e.setState({
                                        supportedLocales: e.filterLocalesBySeoSupport(t.data)
                                    }) : e.setState({
                                        supportedLocales: e.sortSupportedLocalesByFullExperience(t.data)
                                    }), e.loadUserLocale()
                                }, function(e) {
                                    console.error(e)
                                })
                            }
                        }, {
                            key: "loadUserLocale",
                            value: function() {
                                var e = this,
                                    t = el.urlService.getQueryParam("locale");
                                if (t) this.setUserLocaleByLocaleCode(t);
                                else {
                                    var n = this.props.isAuthenticatedUser;
                                    cn.getUserLocale().then(function(t) {
                                        var r = n ? t.data.ugc.locale : t.data.signupAndLogin.locale;
                                        e.setUserLocaleByLocaleCode(r)
                                    }, function(e) {
                                        console.error(e)
                                    })
                                }
                            }
                        }, {
                            key: "showUnsupportedLocaleModal",
                            value: function(e) {
                                this.props.showWarningModalForUnsupportedLocale && (this.setState({
                                    showUnsupportedModal: !0
                                }), rE.eventStreamService.sendEvent(ct.changeLanguageModal, {
                                    userId: ea.authenticatedUser.id,
                                    newSupportedLocaleCode: e.locale
                                }))
                            }
                        }, {
                            key: "hideUnsupportedModal",
                            value: function() {
                                (0, this.props.onLanguageChange)(this.state.userLocale)
                            }
                        }, {
                            key: "showUnsupportedLocaleMessage",
                            value: function() {
                                this.props.showWarningMessageForUnsupportedLocale && this.setState({
                                    isUserLocaleUnsupported: !0
                                })
                            }
                        }, {
                            key: "render",
                            value: function() {
                                var e = this.props.translate,
                                    t = this.state,
                                    n = t.showUnsupportedModal,
                                    r = t.isUserLocaleUnsupported,
                                    o = t.supportedLocales,
                                    a = t.userLocale;
                                return (0, K.jsxs)(eh().Fragment, {
                                    children: [o.length > 0 && a.locale ? (0, K.jsx)("div", {
                                        className: "language-selector-wrapper",
                                        children: this.getSelector()
                                    }) : (0, K.jsx)(l7, {
                                        variant: "Indeterminate",
                                        size: "Medium"
                                    }), n && (0, K.jsx)(n4, {
                                        open: n,
                                        isModal: !0,
                                        size: "Medium",
                                        type: "Default",
                                        children: (0, K.jsxs)(n3, {
                                            children: [(0, K.jsxs)(n6, {
                                                className: "flex flex-col gap-y-xsmall items-center",
                                                children: [(0, K.jsx)(n9, {
                                                    className: "text-heading-medium",
                                                    children: e("Heading.UnsupportedLanguage")
                                                }), (0, K.jsx)("div", {
                                                    className: "text-body-medium content-default",
                                                    children: e("Description.UnsupportedLanguage")
                                                })]
                                            }), (0, K.jsx)(n7, {
                                                className: "flex gap-x-small items-center",
                                                children: (0, K.jsx)(ru, {
                                                    variant: "Standard",
                                                    className: "fill",
                                                    size: "Medium",
                                                    onClick: this.hideUnsupportedModal,
                                                    children: e("Action.Ok")
                                                })
                                            })]
                                        })
                                    }), r && (0, K.jsx)("div", {
                                        className: "row",
                                        children: (0, K.jsx)("span", {
                                            className: "text text-error",
                                            children: e("Description.UnsupportedLanguage")
                                        })
                                    })]
                                })
                            }
                        }],
                        function(e, t) {
                            for (var n = 0; n < t.length; n++) {
                                var r = t[n];
                                r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                            }
                        }(n.prototype, t), n
                }(eh().Component);

            function ca(e) {
                var t = el.pageName.PageNameProvider.getInternalPageName(),
                    n = (0, ec.removeUrlLocale)(window.location.pathname),
                    r = "/" === n.toLowerCase() || "Login" === t || "CreateAccount" === t || "Landing" === t,
                    o = null === ea.authenticatedUser || void 0 === ea.authenticatedUser ? void 0 : ea.authenticatedUser.isAuthenticated,
                    a = ei.DeviceMeta && new ei.DeviceMeta,
                    i = a && (a.isPhone || a.isTablet),
                    l = o || r,
                    c = e.translate;
                return (0, K.jsxs)("div", {
                    className: "footer",
                    children: [(0, K.jsx)(rx, eo({}, e)), (0, K.jsxs)("div", {
                        className: "row copyright-container flex items-center justify-between padding-top-xlarge gutter-x-small",
                        children: [(0, K.jsx)("div", {
                            className: "col-sm-6 col-md-3",
                            children: l && (0, K.jsx)(co, {
                                translate: c,
                                onLanguageChange: function(e) {
                                    var t = e.locale,
                                        o = e.language;
                                    if (r && t) {
                                        var a = Object.fromEntries(new URLSearchParams(window.location.search)),
                                            i = {
                                                pathname: "/".concat(o.languageCode).concat("/" === n ? "" : n),
                                                query: a
                                            };
                                        window.location.href = el.urlService.formatUrl(i)
                                    } else window.location.reload()
                                },
                                isAuthenticatedUser: o,
                                showWarningMessageForUnsupportedLocale: !1,
                                hideSeoUnsupportedLocales: r,
                                isNative: i
                            })
                        }), (0, K.jsx)("div", {
                            className: l ? "col-sm-6 col-md-9" : "col-sm-12",
                            children: (0, K.jsx)(es, eo({}, e))
                        })]
                    })]
                })
            }

            function ci(e) {
                var t = e.translate,
                    n = e.intl;
                return (0, K.jsx)(ca, {
                    translate: t,
                    intl: n
                })
            }
            co.defaultProps = {
                onLanguageChange: function() {},
                isAuthenticatedUser: !1,
                isNative: !1,
                showWarningModalForUnsupportedLocale: !0,
                showWarningMessageForUnsupportedLocale: !0,
                hideSeoUnsupportedLocales: !1
            }, co.propTypes = {
                isAuthenticatedUser: et().bool,
                onLanguageChange: et().func,
                isNative: et().bool,
                showWarningModalForUnsupportedLocale: et().bool,
                showWarningMessageForUnsupportedLocale: et().bool,
                translate: et().func.isRequired,
                hideSeoUnsupportedLocales: et().bool
            }, ca.propTypes = {
                translate: et().func.isRequired
            }, ci.propTypes = {
                translate: et().func.isRequired,
                intl: et().shape({
                    getRobloxLocale: et().func.isRequired
                }).isRequired
            };
            var cl = (0, Z.withTranslations)(ci, en.P),
                cc = function(e, t) {
                    ei.DeviceMeta && rE.hybridService && new ei.DeviceMeta().isInApp && rE.hybridService.localization && rE.hybridService.localization(e, t)
                };

            function cs(e) {
                var t = e.translate,
                    n = null === ea.authenticatedUser || void 0 === ea.authenticatedUser ? void 0 : ea.authenticatedUser.isAuthenticated;
                return (0, K.jsx)(co, {
                    onLanguageChange: function(e) {
                        var t = e.locale;
                        t && cc(t, function() {
                            console.warn("Language Change Hybrid Event: ".concat(t))
                        }), window.location.reload()
                    },
                    translate: t,
                    isAuthenticatedUser: n
                })
            }
            window.Roblox.AccountSettingsLanguageSelector = cs, cs.propTypes = {
                translate: et().func.isRequired
            };
            var cu = (0, Z.withTranslations)(cs, en.P),
                cd = "account-settings-language-selector";
            G()(function() {
                var e = document.getElementById("footer-container");
                if (e) {
                    var t = (0, K.jsx)(q.QueryClientProvider, {
                        client: Z.queryClient,
                        children: (0, K.jsx)(cl, {})
                    });
                    (0, Z.renderWithErrorBoundary)(t, e)
                }
                var n = document.getElementById(cd),
                    r = 10,
                    o = function() {
                        (n = document.getElementById(cd)) || !(r > 0) ? n && (0, Z.renderWithErrorBoundary)((0, K.jsx)(cu, {}), n): (r -= 1, setTimeout(o, 200))
                    };
                o(), window.location.pathname.toLowerCase().indexOf("/my/account") > -1 && (window.onhashchange = function() {
                    if ("#!/info" === window.location.hash) {
                        var e = document.getElementById(cd);
                        e && (0, Z.renderWithErrorBoundary)((0, K.jsx)(cu, {}), e)
                    }
                })
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "Footer");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/footer-501bf445a3214ab4.js.map