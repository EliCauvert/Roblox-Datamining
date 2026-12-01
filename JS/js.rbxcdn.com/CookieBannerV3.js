! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "18bbcbe519e03d761ebcbb726ea0e34369c3a407"
        };
        var n = (new e.Error).stack;
        n && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[n] = "7b3208b5-cbfd-49b9-9597-c88adb4ae537", e._sentryDebugIdIdentifier = "sentry-dbid-7b3208b5-cbfd-49b9-9597-c88adb4ae537")
    } catch (e) {}
}(),
function() {
    var e = {
            844: function(e, n, t) {
                "use strict";

                function o(e) {
                    return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
                }
                t.r(n), t.d(n, {
                    _: function() {
                        return o
                    }
                })
            },
            611: function(e, n, t) {
                var o = t(844);
                !
                /*!
                	Copyright (c) 2018 Jed Watson.
                	Licensed under the MIT License (MIT), see
                	http://jedwatson.github.io/classnames
                */
                function() {
                    "use strict";
                    var n = {}.hasOwnProperty;

                    function t() {
                        for (var e = "", a = 0; a < arguments.length; a++) {
                            var r = arguments[a];
                            r && (e = i(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : o._(e)) !== "object") return "";
                                if (Array.isArray(e)) return t.apply(null, e);
                                if (e.toString !== Object.prototype.toString && !e.toString.toString().includes("[native code]")) return e.toString();
                                var a = "";
                                for (var r in e) n.call(e, r) && e[r] && (a = i(a, r));
                                return a
                            }(r)))
                        }
                        return e
                    }

                    function i(e, n) {
                        return n ? e ? e + " " + n : e + n : e
                    }
                    e.exports ? (t.default = t, e.exports = t) : "function" == typeof define && "object" === o._(define.amd) && define.amd ? define("classnames", [], function() {
                        return t
                    }) : window.classNames = t
                }()
            }
        },
        n = {};

    function t(o) {
        var i = n[o];
        if (void 0 !== i) return i.exports;
        var a = n[o] = {
            exports: {}
        };
        return e[o](a, a.exports, t), a.exports
    }
    t.m = e, t.n = function(e) {
            var n = e && e.__esModule ? function() {
                return e.default
            } : function() {
                return e
            };
            return t.d(n, {
                a: n
            }), n
        }, t.d = function(e, n) {
            for (var o in n) t.o(n, o) && !t.o(e, o) && Object.defineProperty(e, o, {
                enumerable: !0,
                get: n[o]
            })
        }, t.o = function(e, n) {
            return Object.prototype.hasOwnProperty.call(e, n)
        }, t.r = function(e) {
            "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
                value: "Module"
            }), Object.defineProperty(e, "__esModule", {
                value: !0
            })
        }, t.rv = function() {
            return "1.7.12"
        }, t.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e = window.ReactJSX,
                n = window.Roblox["core-scripts"].util.ready,
                o = t.n(n),
                i = window.Roblox["core-scripts"].react,
                a = {
                    banner: "banner",
                    consentTool: "consentTool"
                };

            function r(e, n, t, o, i, a, r) {
                try {
                    var s = e[a](r),
                        c = s.value
                } catch (e) {
                    t(e);
                    return
                }
                s.done ? n(c) : Promise.resolve(c).then(o, i)
            }

            function s(e) {
                return function() {
                    var n = this,
                        t = arguments;
                    return new Promise(function(o, i) {
                        var a = e.apply(n, t);

                        function s(e) {
                            r(a, o, i, s, c, "next", e)
                        }

                        function c(e) {
                            r(a, o, i, s, c, "throw", e)
                        }
                        s(void 0)
                    })
                }
            }

            function c(e, n) {
                (null == n || n > e.length) && (n = e.length);
                for (var t = 0, o = Array(n); t < n; t++) o[t] = e[t];
                return o
            }

            function l(e, n) {
                return function(e) {
                    if (Array.isArray(e)) return e
                }(e) || function(e, n) {
                    var t, o, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var a = [],
                            r = !0,
                            s = !1;
                        try {
                            for (i = i.call(e); !(r = (t = i.next()).done) && (a.push(t.value), !n || a.length !== n); r = !0);
                        } catch (e) {
                            s = !0, o = e
                        } finally {
                            try {
                                r || null == i.return || i.return()
                            } finally {
                                if (s) throw o
                            }
                        }
                        return a
                    }
                }(e, n) || function(e, n) {
                    if (e) {
                        if ("string" == typeof e) return c(e, n);
                        var t = Object.prototype.toString.call(e).slice(8, -1);
                        if ("Object" === t && e.constructor && (t = e.constructor.name), "Map" === t || "Set" === t) return Array.from(t);
                        if ("Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t)) return c(e, n)
                    }
                }(e, n) || function() {
                    throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function u(e, n) {
                var t, o, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    r = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    s = Object.defineProperty;
                return s(r, "next", {
                    value: c(0)
                }), s(r, "throw", {
                    value: c(1)
                }), s(r, "return", {
                    value: c(2)
                }), "function" == typeof Symbol && s(r, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), r;

                function c(s) {
                    return function(c) {
                        var l = [s, c];
                        if (t) throw TypeError("Generator is already executing.");
                        for (; r && (r = 0, l[0] && (a = 0)), a;) try {
                            if (t = 1, o && (i = 2 & l[0] ? o.return : l[0] ? o.throw || ((i = o.return) && i.call(o), 0) : o.next) && !(i = i.call(o, l[1])).done) return i;
                            switch (o = 0, i && (l = [2 & l[0], i.value]), l[0]) {
                                case 0:
                                case 1:
                                    i = l;
                                    break;
                                case 4:
                                    return a.label++, {
                                        value: l[1],
                                        done: !1
                                    };
                                case 5:
                                    a.label++, o = l[1], l = [0];
                                    continue;
                                case 7:
                                    l = a.ops.pop(), a.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === l[0] || 2 === l[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === l[0] && (!i || l[1] > i[0] && l[1] < i[3])) {
                                        a.label = l[1];
                                        break
                                    }
                                    if (6 === l[0] && a.label < i[1]) {
                                        a.label = i[1], i = l;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(l);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            l = n.call(e, a)
                        } catch (e) {
                            l = [6, e], o = 0
                        } finally {
                            t = i = 0
                        }
                        if (5 & l[0]) throw l[1];
                        return {
                            value: l[0] ? l[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var d = window.React,
                f = function(e) {
                    var n, t = "".concat(e, "="),
                        o = null == (n = document.cookie.split("; ").find(function(e) {
                            return e.startsWith(t)
                        })) ? void 0 : n.slice(t.length);
                    return null == o ? null : {
                        name: e,
                        value: decodeURIComponent(o)
                    }
                },
                p = function(e, n, t) {
                    var o, i = null == t.sameSite ? "" : ";samesite=".concat(t.sameSite),
                        a = null == t.domain ? "" : ";domain=".concat(t.domain),
                        r = ";path=".concat(null != (o = t.path) ? o : "/"),
                        s = null == t.expires ? "" : ";expires=".concat(t.expires.toUTCString()),
                        c = null == t.maxAge ? "" : ";max-age=".concat(t.maxAge);
                    document.cookie = "".concat(e, "=").concat(encodeURIComponent(n), ";secure").concat(i).concat(a).concat(r).concat(s).concat(c)
                },
                m = function(e, n, t) {
                    p(e, n, t)
                },
                b = function(e, n) {
                    p(e, "", {
                        domain: n.domain,
                        path: n.path,
                        expires: new Date(0)
                    })
                },
                h = JSON.parse('{"w":["CommonUI.Messages","CommonUI.Controls","Feature.Tracking"]}'),
                x = window.Roblox["core-scripts"].guac,
                y = "RBXcb",
                g = "Description.PrivacyPolicy",
                v = "{privacyPolicyLink}",
                k = window.Roblox["core-scripts"].environmentUrls,
                j = t.n(k),
                N = function(e, n) {
                    f(y) && b(y, {
                        domain: j().domain
                    });
                    var t = "",
                        o = [];
                    n.forEach(function(i, a) {
                        e.includes(i) ? t += "".concat(i, "=true&") : (t += "".concat(i, "=false&"), o.push(i)), a === n.length - 1 && (t = t.slice(0, -1))
                    }), o.forEach(function(e) {
                        b(e, {
                            domain: j().domain
                        })
                    }), m(y, t, {
                        maxAge: 15552e3,
                        domain: j().domain
                    })
                },
                w = function() {
                    var e = f(y);
                    return !!e && !!e.value.split("&").find(function(e) {
                        return "true" === e.split("=")[1]
                    })
                },
                C = window.Roblox["core-scripts"].intl.intl,
                S = t.n(C),
                D = window.ReactStyleGuide,
                A = window.CoreUtilities,
                R = window.Roblox["core-scripts"].endpoints,
                L = (0, R.getAbsoluteUrl)("/info/privacy"),
                E = (0, R.getAbsoluteUrl)("/support"),
                B = function(n) {
                    var t = n.nonEssentialCookieList,
                        o = n.closeBanner,
                        i = n.showConsentTool,
                        a = n.translate,
                        r = new(S())().getRobloxLocale(),
                        s = a("Description.CookieBannerContent"),
                        c = s.indexOf(v),
                        l = A.urlService.getUrlWithLocale("string" == typeof L ? L : "", r),
                        u = (0, e.jsx)("span", {
                            className: "text",
                            children: s.substring(0, c)
                        }),
                        f = v.length,
                        p = (0, e.jsx)("span", {
                            className: "text",
                            children: s.substring(c + f)
                        }),
                        m = (0, e.jsx)("a", {
                            className: "text-link",
                            target: "_blank",
                            href: l,
                            rel: "noreferrer",
                            children: a(g)
                        }),
                        b = function(e) {
                            N(e, t), o()
                        };
                    return (0, e.jsxs)(d.Fragment, {
                        children: [(0, e.jsxs)("div", {
                            className: "cookie-banner",
                            children: [(0, e.jsxs)("div", {
                                className: "cookie-description-content",
                                children: [u, m, p]
                            }), (0, e.jsx)("div", {
                                children: (0, e.jsxs)("div", {
                                    className: "cookie-button-container",
                                    children: [(0, e.jsx)(D.Button, {
                                        className: "see-all-link btn-secondary-md consent-tool-link",
                                        onClick: i,
                                        children: a("Action.SetCookieOptions")
                                    }), (0, e.jsxs)("div", {
                                        className: "cookie-btn-float",
                                        children: [(0, e.jsx)(D.Button, {
                                            className: "btn-secondary-lg cookie-btn",
                                            onClick: function() {
                                                b([""])
                                            },
                                            children: a("Action.DeclineAll")
                                        }), (0, e.jsx)(D.Button, {
                                            className: "btn-cta-lg cookie-btn",
                                            onClick: function() {
                                                b(t)
                                            },
                                            children: a("Action.AcceptAll")
                                        })]
                                    })]
                                })
                            })]
                        }), (0, e.jsx)("div", {
                            className: "cookie-banner-bg",
                            onClick: function() {
                                b([""])
                            },
                            "aria-hidden": "true"
                        })]
                    })
                },
                T = t(611),
                I = t.n(T),
                O = "RBXViralAcquisition",
                P = "Description.RBXViralAcquisition",
                _ = "RBXSource",
                U = "Description.RBXSource",
                H = "RBXSessionTracking",
                X = "Description.RBXSessionTracking",
                G = "Heading.GoogleAnalytics",
                M = [{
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
                V = function(n) {
                    var t = n.cookieName,
                        o = n.description;
                    return (0, e.jsxs)("div", {
                        className: "cookie-item",
                        children: [(0, e.jsx)("p", {
                            className: "cookie-name font-body text",
                            children: t
                        }), (0, e.jsx)("p", {
                            className: "cookie-description font-footer",
                            children: o
                        })]
                    })
                },
                W = function(n) {
                    var t = n.translate,
                        o = n.isNonEssentialCookieListVisible,
                        i = I()({
                            hidden: !o
                        }),
                        a = M.map(function(n) {
                            return (0, e.jsxs)("div", {
                                className: "google-analytics-company-info-sec",
                                children: [(0, e.jsx)("p", {
                                    className: "font-caption-header text-emphasis",
                                    children: t(n.label)
                                }), (0, e.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: t(n.content)
                                })]
                            }, n.label)
                        }),
                        r = (0, e.jsx)("a", {
                            className: "text-link",
                            target: "_blank",
                            href: "https://support.google.com/analytics/answer/11397207",
                            rel: "noreferrer",
                            children: t(G)
                        }),
                        s = t("Description.GAReadMore"),
                        c = s.indexOf("{googleAnalyticsLink}"),
                        l = (0, e.jsxs)("p", {
                            className: "font-caption-body text",
                            children: [s.substring(0, c), r]
                        }),
                        u = (0, e.jsxs)("div", {
                            children: [(0, e.jsxs)("a", {
                                className: "font-header-2 text-emphasis",
                                href: "https://marketingplatform.google.com/about/analytics/",
                                children: [t(G), (0, e.jsx)("span", {
                                    className: "icon-nav-external-link-sm cookie-external-link-icon"
                                })]
                            }), (0, e.jsxs)("div", {
                                children: [(0, e.jsx)("span", {
                                    className: "google-analytics-info-subheader",
                                    children: t("Label.OwnedBy")
                                }), (0, e.jsx)("span", {
                                    className: "font-caption-header text-emphasis",
                                    children: "Google Inc."
                                })]
                            }), (0, e.jsx)("p", {
                                className: "text-emphasis google-analytics-company-info-sec",
                                children: t("Heading.GoogleAnalyticsPurpose")
                            }), (0, e.jsx)("span", {
                                className: "font-caption-body text",
                                children: t("Description.GoogleAnalyticsPurpose")
                            }), (0, e.jsx)("p", {
                                className: "text-emphasis google-analytics-company-info-sec",
                                children: t("Heading.CompanyCollection")
                            }), a, l]
                        }),
                        d = (0, e.jsxs)("div", {
                            className: "analytics-cookie-list",
                            children: [(0, e.jsx)(V, {
                                cookieName: O,
                                description: t(P)
                            }), (0, e.jsx)(V, {
                                cookieName: _,
                                description: t(U)
                            }), (0, e.jsx)(V, {
                                cookieName: H,
                                description: t(X)
                            })]
                        });
                    return (0, e.jsxs)("div", {
                        className: i,
                        children: [d, u]
                    })
                },
                q = l((0, D.createModal)(), 2),
                F = q[0],
                J = q[1],
                z = function(n) {
                    var t = n.nonEssentialCookieList,
                        o = n.essentialCookieList,
                        i = n.translate,
                        r = n.closeConsentTool,
                        s = w(),
                        c = l((0, d.useState)(s), 2),
                        u = c[0],
                        f = c[1],
                        p = l((0, d.useState)(!1), 2),
                        m = p[0],
                        b = p[1],
                        h = l((0, d.useState)(!1), 2),
                        x = h[0],
                        y = h[1];
                    (0, d.useEffect)(function() {
                        J.open()
                    }, []);
                    var v = I()({
                            hidden: !m
                        }),
                        k = I()("cookie-consent-tool-collaps", {
                            on: x
                        }),
                        j = I()("cookie-consent-tool-collaps font-header-2 text-emphasis ", {
                            on: m
                        }),
                        C = new(S())().getRobloxLocale(),
                        R = A.urlService.getUrlWithLocale("string" == typeof L ? L : "", C),
                        B = (0, e.jsx)("div", {
                            className: "cookie-consent-tool-info-link",
                            children: (0, e.jsxs)("a", {
                                className: "text-link",
                                target: "_blank",
                                href: R,
                                rel: "noreferrer",
                                children: [i(g), (0, e.jsx)("span", {
                                    className: "icon-nav-external-link-sm cookie-external-link-icon"
                                })]
                            })
                        }),
                        T = (0, e.jsx)("div", {
                            className: "cookie-consent-tool-info-link",
                            children: (0, e.jsxs)("a", {
                                className: "text-link",
                                target: "_blank",
                                href: "string" == typeof E ? E : "",
                                rel: "noreferrer",
                                children: [i("Action.RequestData"), (0, e.jsx)("span", {
                                    className: "icon-nav-external-link-sm cookie-external-link-icon"
                                })]
                            })
                        }),
                        O = (0, e.jsxs)("div", {
                            children: [(0, e.jsxs)("div", {
                                className: "static-section",
                                children: [(0, e.jsx)("div", {
                                    className: "font-header-2 text-emphasis google-analytics-company-info-sec",
                                    children: i("Heading.InformationCollection")
                                }), (0, e.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: i("Description.InformationCollection")
                                })]
                            }), (0, e.jsxs)("div", {
                                className: "static-section",
                                children: [(0, e.jsx)("div", {
                                    className: "font-header-2 text-emphasis google-analytics-company-info-sec",
                                    children: i("Heading.InformationCollection2")
                                }), (0, e.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: i("Description.InformationCollection2")
                                })]
                            }), (0, e.jsxs)("div", {
                                className: "static-section",
                                children: [(0, e.jsx)("div", {
                                    className: "font-header-2 text-emphasis google-analytics-company-info-sec",
                                    children: i("Heading.InformationPartnerCollection")
                                }), (0, e.jsx)("p", {
                                    className: "font-caption-body text",
                                    children: i("Description.InformationPartnerCollection")
                                })]
                            })]
                        }),
                        P = (0, e.jsxs)("div", {
                            children: [(0, e.jsx)("button", {
                                className: k,
                                type: "button",
                                onClick: function() {
                                    y(!x)
                                },
                                children: (0, e.jsx)("span", {
                                    className: "font-header-2 text-emphasis",
                                    children: i("Heading.AnalyticsCookies")
                                })
                            }), (0, e.jsx)(D.Toggle, {
                                className: "cookie-toggle",
                                isOn: u,
                                onToggle: function() {
                                    f(!u)
                                }
                            })]
                        }),
                        _ = o.map(function(n) {
                            return (0, e.jsx)(V, {
                                cookieName: n.cookieName,
                                description: i(n.description)
                            }, n.cookieName)
                        }),
                        U = (0, e.jsxs)("div", {
                            children: [T, B]
                        }),
                        H = (0, e.jsxs)("div", {
                            className: "essential-cookie-section",
                            children: [(0, e.jsx)("button", {
                                className: j,
                                type: "button",
                                onClick: function() {
                                    b(!m)
                                },
                                children: i("Heading.EssentialCookies")
                            }), (0, e.jsx)("div", {
                                className: v,
                                children: _
                            })]
                        }),
                        X = (0, e.jsxs)("div", {
                            className: "cookie-consent-tool-body",
                            children: [O, U, H, P, (0, e.jsx)(W, {
                                isNonEssentialCookieListVisible: x,
                                translate: i
                            })]
                        });
                    return (0, e.jsx)(F, {
                        title: i("Heading.CookieSettings"),
                        body: X,
                        actionButtonShow: !0,
                        actionButtonText: i("Action.SavePreferences"),
                        neutralButtonText: i("Action.Cancel"),
                        onAction: function() {
                            N(u ? t : [], t), r(null)
                        },
                        onNeutral: function() {
                            r(a.banner)
                        },
                        id: "cookie-consent-tool-modal",
                        size: "lg"
                    })
                },
                Y = (0, i.withTranslations)(function(n) {
                    var t = n.translate,
                        o = l((0, d.useState)([]), 2),
                        i = o[0],
                        r = o[1],
                        c = l((0, d.useState)([]), 2),
                        p = c[0],
                        m = c[1],
                        b = l((0, d.useState)(null), 2),
                        h = b[0],
                        g = b[1];
                    switch ((0, d.useEffect)(function() {
                            var e = f(y);
                            (null == e || "" === e.value) && s(function() {
                                var e;
                                return u(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return [4, s(function() {
                                                return u(this, function(e) {
                                                    switch (e.label) {
                                                        case 0:
                                                            return [4, (0, x.callBehaviour)("cookie-policy")];
                                                        case 1:
                                                            return [2, e.sent()]
                                                    }
                                                })
                                            })()];
                                        case 1:
                                            return (e = n.sent()).ShouldDisplayCookieBannerV3 && e.EssentialCookieList ? (r(e.NonEssentialCookieList), m(e.EssentialCookieList), g(a.banner)) : N(e.NonEssentialCookieList, e.NonEssentialCookieList), [2]
                                    }
                                })
                            })()
                        }, []), h) {
                        case a.banner:
                            return (0, e.jsx)(B, {
                                translate: t,
                                nonEssentialCookieList: i,
                                closeBanner: function() {
                                    g(null)
                                },
                                showConsentTool: function() {
                                    g(a.consentTool)
                                }
                            });
                        case a.consentTool:
                            return (0, e.jsx)(z, {
                                translate: t,
                                essentialCookieList: p,
                                nonEssentialCookieList: i,
                                closeConsentTool: g
                            });
                        default:
                            return (0, e.jsx)("div", {})
                    }
                }, h.w),
                $ = document.getElementById("cookie-banner-wrapper");
            o()(function() {
                $ && (0, i.renderWithErrorBoundary)((0, e.jsx)(Y, {}), $)
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "CookieBannerV3");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/cookieBannerV3-d3b669479edd35b6.js.map