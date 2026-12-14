! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "d968183d54f1c303987c9c720507e07aa16f1368"
        };
        var r = (new e.Error).stack;
        r && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[r] = "33b215cc-81a2-49e3-9975-bafa45a63c7a", e._sentryDebugIdIdentifier = "sentry-dbid-33b215cc-81a2-49e3-9975-bafa45a63c7a")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e = {},
        r = {};

    function t(n) {
        var o = r[n];
        if (void 0 !== o) return o.exports;
        var a = r[n] = {
            exports: {}
        };
        return e[n](a, a.exports, t), a.exports
    }
    t.m = e, t.n = function(e) {
        var r = e && e.__esModule ? function() {
            return e.default
        } : function() {
            return e
        };
        return t.d(r, {
            a: r
        }), r
    }, t.d = function(e, r) {
        for (var n in r) t.o(r, n) && !t.o(e, n) && Object.defineProperty(e, n, {
            enumerable: !0,
            get: r[n]
        })
    }, t.o = function(e, r) {
        return Object.prototype.hasOwnProperty.call(e, r)
    }, t.r = function(e) {
        "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
            value: "Module"
        }), Object.defineProperty(e, "__esModule", {
            value: !0
        })
    }, t.rv = function() {
        return "1.7.12"
    }, t.ruid = "bundler=rspack@1.7.12";
    var n = window.ReactJSX,
        o = window.CoreUtilities,
        a = window.Roblox["core-scripts"].react;

    function i(e, r, t, n, o, a, i) {
        try {
            var c = e[a](i),
                s = c.value
        } catch (e) {
            t(e);
            return
        }
        c.done ? r(s) : Promise.resolve(s).then(n, o)
    }

    function c(e) {
        return function() {
            var r = this,
                t = arguments;
            return new Promise(function(n, o) {
                var a = e.apply(r, t);

                function c(e) {
                    i(a, n, o, c, s, "next", e)
                }

                function s(e) {
                    i(a, n, o, c, s, "throw", e)
                }
                c(void 0)
            })
        }
    }

    function s(e, r) {
        (null == r || r > e.length) && (r = e.length);
        for (var t = 0, n = Array(r); t < r; t++) n[t] = e[t];
        return n
    }

    function l(e, r) {
        return function(e) {
            if (Array.isArray(e)) return e
        }(e) || function(e, r) {
            var t, n, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != o) {
                var a = [],
                    i = !0,
                    c = !1;
                try {
                    for (o = o.call(e); !(i = (t = o.next()).done) && (a.push(t.value), !r || a.length !== r); i = !0);
                } catch (e) {
                    c = !0, n = e
                } finally {
                    try {
                        i || null == o.return || o.return()
                    } finally {
                        if (c) throw n
                    }
                }
                return a
            }
        }(e, r) || function(e, r) {
            if (e) {
                if ("string" == typeof e) return s(e, r);
                var t = Object.prototype.toString.call(e).slice(8, -1);
                if ("Object" === t && e.constructor && (t = e.constructor.name), "Map" === t || "Set" === t) return Array.from(t);
                if ("Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t)) return s(e, r)
            }
        }(e, r) || function() {
            throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }

    function u(e, r) {
        var t, n, o, a = {
                label: 0,
                sent: function() {
                    if (1 & o[0]) throw o[1];
                    return o[1]
                },
                trys: [],
                ops: []
            },
            i = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
            c = Object.defineProperty;
        return c(i, "next", {
            value: s(0)
        }), c(i, "throw", {
            value: s(1)
        }), c(i, "return", {
            value: s(2)
        }), "function" == typeof Symbol && c(i, Symbol.iterator, {
            value: function() {
                return this
            }
        }), i;

        function s(c) {
            return function(s) {
                var l = [c, s];
                if (t) throw TypeError("Generator is already executing.");
                for (; i && (i = 0, l[0] && (a = 0)), a;) try {
                    if (t = 1, n && (o = 2 & l[0] ? n.return : l[0] ? n.throw || ((o = n.return) && o.call(n), 0) : n.next) && !(o = o.call(n, l[1])).done) return o;
                    switch (n = 0, o && (l = [2 & l[0], o.value]), l[0]) {
                        case 0:
                        case 1:
                            o = l;
                            break;
                        case 4:
                            return a.label++, {
                                value: l[1],
                                done: !1
                            };
                        case 5:
                            a.label++, n = l[1], l = [0];
                            continue;
                        case 7:
                            l = a.ops.pop(), a.trys.pop();
                            continue;
                        default:
                            if (!(o = (o = a.trys).length > 0 && o[o.length - 1]) && (6 === l[0] || 2 === l[0])) {
                                a = 0;
                                continue
                            }
                            if (3 === l[0] && (!o || l[1] > o[0] && l[1] < o[3])) {
                                a.label = l[1];
                                break
                            }
                            if (6 === l[0] && a.label < o[1]) {
                                a.label = o[1], o = l;
                                break
                            }
                            if (o && a.label < o[2]) {
                                a.label = o[2], a.ops.push(l);
                                break
                            }
                            o[2] && a.ops.pop(), a.trys.pop();
                            continue
                    }
                    l = r.call(e, a)
                } catch (e) {
                    l = [6, e], n = 0
                } finally {
                    t = o = 0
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
        f = window.PropTypes,
        p = t.n(f),
        m = window.ReactUtilities,
        y = window.Roblox,
        g = y.EnvironmentUrls.userAgreementsServiceApi,
        v = function() {
            var e = {
                withCredentials: !0,
                url: "".concat(g, "/v1/agreements-resolution/").concat("web")
            };
            return o.httpService.get(e)
        },
        h = function(e) {
            var r = {
                acceptances: e.map(function(e) {
                    return {
                        agreementId: e
                    }
                })
            };
            return o.httpService.post({
                withCredentials: !0,
                url: "".concat(g, "/v1/acceptances")
            }, r)
        },
        b = window.ReactStyleGuide,
        w = "Roblox.UserAgreements",
        S = {
            TermsOfService: "Modal.Agreement.TermsOfService",
            PrivacyPolicy: "Modal.Agreement.PrivacyPolicy",
            RiderTerms: "Modal.Agreement.RiderTerms",
            ChildrenPrivacyPolicy: "Modal.Agreement.ChildrenPrivacyPolicy"
        };

    function T(e, r) {
        return null != r && "u" > typeof Symbol && r[Symbol.hasInstance] ? !!r[Symbol.hasInstance](e) : e instanceof r
    }
    var x = window.CoreRobloxUtilities,
        A = window.HeaderScripts,
        R = function(e) {
            var r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null;
            if (e && !T(r, Date)) throw TypeError("if doesUserNeedToAcceptAgreements is true then must provide a valid Date");
            var t = {
                doesUserNeedToAcceptAgreements: e
            };
            if (T(r, Date)) t.lastFetchTimestamp = r.toISOString();
            else try {
                t.lastFetchTimestamp = x.localStorageService.getLocalStorage(w).lastFetchTimestamp
            } catch (e) {
                if (T(e, SyntaxError)) return void x.localStorageService.removeLocalStorage(w);
                throw e
            }
            try {
                x.localStorageService.setLocalStorage(w, t)
            } catch (e) {
                console.error("Error updating doesUserNeedToAcceptAgreements ".concat(e))
            }
        },
        j = l((0, b.createModal)(), 2),
        I = j[0],
        P = j[1],
        U = function(e) {
            var r = e.translate,
                t = e.agreements,
                o = (0, n.jsxs)("div", {
                    className: "agreement-modal-body",
                    children: [(0, n.jsx)(function() {
                        var e, o = null == (e = t.find(function(e) {
                            return null != e.agreementBodyText
                        })) ? void 0 : e.agreementBodyText;
                        return (0, n.jsx)("div", {
                            children: null != o ? o : r("Modal.Body")
                        })
                    }, {}), (0, n.jsx)(function() {
                        var e = t.map(function(e) {
                            return (0, n.jsx)("li", {
                                className: "agreement-item",
                                children: (0, n.jsx)(b.Link, {
                                    url: e.displayUrl,
                                    target: "_blank",
                                    rel: "noreferrer",
                                    className: "text-link",
                                    children: r(S[e.agreementType])
                                })
                            }, e.id)
                        });
                        return (0, n.jsx)("ul", {
                            children: e
                        })
                    }, {
                        agreements: t
                    })]
                });
            return (0, d.useEffect)(function() {
                P.open()
            }, []), (0, n.jsx)(I, {
                title: r("Modal.Title"),
                body: o,
                neutralButtonText: r("Modal.Agree"),
                onNeutral: function() {
                    return c(function() {
                        var e;
                        return u(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    return r.trys.push([0, 2, , 3]), [4, h(t.map(function(e) {
                                        return e.id
                                    }))];
                                case 1:
                                    return r.sent(), R(!1), [3, 3];
                                case 2:
                                    return e = r.sent(), console.error("Error accepting user agreements ".concat(e)), [3, 3];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                id: "user-agreements-checker-modal",
                closeable: !1
            })
        };
    U.propTypes = {
        translate: p().func.isRequired,
        agreements: p().arrayOf(p().shape({
            displayUrl: p().string.isRequired,
            id: p().string.isRequired,
            agreementType: p().string.isRequired,
            clientType: p().string.isRequired,
            regulationType: p().string.isRequired,
            agreementBodyText: p().string
        })).isRequired
    };
    var E = function(e) {
        var r = e.translate,
            t = l((0, d.useState)([]), 2),
            o = t[0],
            a = t[1];
        return ((0, d.useEffect)(function() {
            var e = new Date;
            c(function() {
                var r, t, n, o;
                return u(this, function(i) {
                    switch (i.label) {
                        case 0:
                            r = !1, i.label = 1;
                        case 1:
                            var s;
                            return i.trys.push([1, 3, , 4]), [4, (s = e, c(function() {
                                var e, r, t, n;
                                return u(this, function(o) {
                                    switch (o.label) {
                                        case 0:
                                            if (y.DeviceMeta && (0, y.DeviceMeta)().isInApp || !A.authenticatedUser.isAuthenticated) return [2, !1];
                                            try {
                                                e = x.localStorageService.getLocalStorage(w)
                                            } catch (e) {
                                                if (T(e, SyntaxError)) return [2, !0];
                                                throw e
                                            }
                                            if (null === e || Number.isNaN(r = Date.parse(e.lastFetchTimestamp)) || e.doesUserNeedToAcceptAgreements) return [2, !0];
                                            t = s.getTime(), o.label = 1;
                                        case 1:
                                            return o.trys.push([1, 3, , 4]), [4, y.Guac.callBehaviour("user-agreements-policy")];
                                        case 2:
                                            return n = o.sent().cooldownPeriodInMs, [3, 4];
                                        case 3:
                                            return o.sent(), n = 864e5, [3, 4];
                                        case 4:
                                            return [2, t > r + n]
                                    }
                                })
                            })())];
                        case 2:
                            return r = i.sent(), [3, 4];
                        case 3:
                            return t = i.sent(), console.error("Error calling shouldFetchAgreements ".concat(t)), [3, 4];
                        case 4:
                            if (!r) return [3, 8];
                            i.label = 5;
                        case 5:
                            return i.trys.push([5, 7, , 8]), [4, v()];
                        case 6:
                            return a((n = i.sent()).data), n.data.length > 0 ? R(!0, e) : R(!1, e), [3, 8];
                        case 7:
                            return o = i.sent(), console.error("Error fetching or caching user agreements ".concat(o)), [3, 8];
                        case 8:
                            return [2]
                    }
                })
            })()
        }, []), o.length > 0) ? (0, n.jsx)(U, {
            translate: r,
            agreements: o
        }) : null
    };
    E.propTypes = {
        translate: p().func.isRequired
    };
    var M = (0, m.withTranslations)(E, {
            common: ["CommonUI.UserAgreements", "CommonUI.Controls"],
            feature: null
        }),
        O = JSON.parse('{"P":["CommonUI.UserAgreements","CommonUI.Controls"]}');
    (0, o.ready)(function() {
        var e = document.getElementById("user-agreements-checker-container");
        null !== e && (0, a.renderWithErrorBoundary)((0, n.jsx)(a.TranslationProvider, {
            config: O.P,
            children: (0, n.jsx)(M, {})
        }), e)
    })
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "UserAgreementsChecker");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/userAgreementsChecker-333ccc0e06efc758.js.map