! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "f9e326df85cb5d60e5e2193ad732211cbbed8d3f"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "47f4d07e-96c3-4ca5-9280-dd22ed0a5ae2", e._sentryDebugIdIdentifier = "sentry-dbid-47f4d07e-96c3-4ca5-9280-dd22ed0a5ae2")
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
            977: function(e, t, n) {
                var r = n(844),
                    a = 0 / 0,
                    i = /^\s+|\s+$/g,
                    o = /^[-+]0x[0-9a-f]+$/i,
                    l = /^0b[01]+$/i,
                    s = /^0o[0-7]+$/i,
                    c = parseInt,
                    u = (void 0 === n.g ? "undefined" : r._(n.g)) == "object" && n.g && n.g.Object === Object && n.g,
                    d = ("u" < typeof self ? "undefined" : r._(self)) == "object" && self && self.Object === Object && self,
                    f = u || d || Function("return this")(),
                    m = Object.prototype.toString,
                    p = Math.max,
                    v = Math.min,
                    h = function() {
                        return f.Date.now()
                    };

                function g(e) {
                    var t = void 0 === e ? "undefined" : r._(e);
                    return !!e && ("object" == t || "function" == t)
                }

                function b(e) {
                    if ("number" == typeof e) return e;
                    if ((void 0 === (t = e) ? "undefined" : r._(t)) == "symbol" || t && (void 0 === t ? "undefined" : r._(t)) == "object" && "[object Symbol]" == m.call(t)) return a;
                    if (g(e)) {
                        var t, n = "function" == typeof e.valueOf ? e.valueOf() : e;
                        e = g(n) ? n + "" : n
                    }
                    if ("string" != typeof e) return 0 === e ? e : +e;
                    e = e.replace(i, "");
                    var u = l.test(e);
                    return u || s.test(e) ? c(e.slice(2), u ? 2 : 8) : o.test(e) ? a : +e
                }
                e.exports = function(e, t, n) {
                    var r, a, i, o, l, s, c = 0,
                        u = !1,
                        d = !1,
                        f = !0;
                    if ("function" != typeof e) throw TypeError("Expected a function");

                    function m(t) {
                        var n = r,
                            i = a;
                        return r = a = void 0, c = t, o = e.apply(i, n)
                    }

                    function y(e) {
                        var n = e - s,
                            r = e - c;
                        return void 0 === s || n >= t || n < 0 || d && r >= i
                    }

                    function x() {
                        var e, n, r, a = h();
                        if (y(a)) return w(a);
                        l = setTimeout(x, (e = a - s, n = a - c, r = t - e, d ? v(r, i - n) : r))
                    }

                    function w(e) {
                        return (l = void 0, f && r) ? m(e) : (r = a = void 0, o)
                    }

                    function S() {
                        var e, n = h(),
                            i = y(n);
                        if (r = arguments, a = this, s = n, i) {
                            if (void 0 === l) return c = e = s, l = setTimeout(x, t), u ? m(e) : o;
                            if (d) return l = setTimeout(x, t), m(s)
                        }
                        return void 0 === l && (l = setTimeout(x, t)), o
                    }
                    return t = b(t) || 0, g(n) && (u = !!n.leading, i = (d = "maxWait" in n) ? p(b(n.maxWait) || 0, t) : i, f = "trailing" in n ? !!n.trailing : f), S.cancel = function() {
                        void 0 !== l && clearTimeout(l), c = 0, r = s = a = l = void 0
                    }, S.flush = function() {
                        return void 0 === l ? o : w(h())
                    }, S
                }
            }
        },
        t = {};

    function n(r) {
        var a = t[r];
        if (void 0 !== a) return a.exports;
        var i = t[r] = {
            exports: {}
        };
        return e[r](i, i.exports, n), i.exports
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
        }, n.g = function() {
            if ("object" == typeof globalThis) return globalThis;
            try {
                return this || Function("return this")()
            } catch (e) {
                if ("object" == typeof window) return window
            }
        }(), n.o = function(e, t) {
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
            var e, t, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j, k, A, L, P, O, M, I, D, _, F, z, U, H, W, V, B, K, q, X = window.ReactJSX,
                Y = window.Roblox["core-scripts"].util.ready,
                G = n.n(Y),
                Q = window.Roblox["core-scripts"].react;

            function $(e) {
                if (Array.isArray(e)) return e
            }

            function Z() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function J(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function ee(e, t) {
                if (e) {
                    if ("string" == typeof e) return J(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return J(e, t)
                }
            }

            function et(e, t) {
                return $(e) || function(e, t) {
                    var n, r, a = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != a) {
                        var i = [],
                            o = !0,
                            l = !1;
                        try {
                            for (a = a.call(e); !(o = (n = a.next()).done) && (i.push(n.value), !t || i.length !== t); o = !0);
                        } catch (e) {
                            l = !0, r = e
                        } finally {
                            try {
                                o || null == a.return || a.return()
                            } finally {
                                if (l) throw r
                            }
                        }
                        return i
                    }
                }(e, t) || ee(e, t) || Z()
            }
            var en = window.React,
                er = n.n(en),
                ea = window.ReactStyleGuide,
                ei = JSON.parse('{"P":["Common.AssetTypes","CommonUI.Controls","Authentication.TwoStepVerification","IAPExperience.PurchaseError","Purchasing.PurchaseDialog","Feature.NotApproved","Feature.Trades"]}'),
                eo = /\/(?:trades|users)(?:\/.*)?$/,
                el = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : window.location.pathname;
                    return e.replace(eo, "")
                },
                es = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : window.location.pathname,
                        t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : window.location.search,
                        n = /\/trades\/(\d+)\/counter\/?$/.exec(e);
                    if (n) return {
                        view: "counter",
                        tradeId: parseInt(n[1], 10)
                    };
                    var r = /\/users\/(\d+)\/trade\/?$/.exec(e);
                    return r ? {
                        view: "create",
                        userId: parseInt(r[1], 10)
                    } : /\/trades\/?$/.test(e) ? {
                        view: "list",
                        tab: new URLSearchParams(t).get("tab") || void 0
                    } : null
                },
                ec = function(e) {
                    var t, n, r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : el();
                    switch (e.view) {
                        case "counter":
                            return "".concat(r, "/trades/").concat(null != (t = e.tradeId) ? t : "", "/counter");
                        case "create":
                            return "".concat(r, "/users/").concat(null != (n = e.userId) ? n : "", "/trade");
                        default:
                            return "".concat(r, "/trades").concat(e.tab ? "?tab=".concat(encodeURIComponent(e.tab)) : "")
                    }
                },
                eu = (0, en.createContext)(null),
                ed = eu.Provider,
                ef = function() {
                    var e = (0, en.useContext)(eu);
                    if (!e) throw Error("useTradesRouter must be used within a TradesRouterProvider");
                    return e
                },
                em = window.Roblox["core-scripts"].meta.user,
                ep = window.Roblox["core-scripts"].environmentUrls,
                ev = n.n(ep),
                eh = window.Roblox["core-scripts"].endpoints,
                eg = {
                    states: {
                        tradesList: "trades-list",
                        tradeWithUser: "trade-with-user",
                        counterTrade: "counter-trade"
                    },
                    urls: {
                        tradesApi: ev().tradesApi,
                        inventoryApi: ev().inventoryApi,
                        usersApi: ev().usersApi,
                        privacySettings: (0, eh.getAbsoluteUrl)("/my/account#!/privacy"),
                        settings: (0, eh.getAbsoluteUrl)("/my/account#!/security"),
                        membership: (0, eh.getAbsoluteUrl)("/premium/membership"),
                        limitedsCatalog: (0, eh.getAbsoluteUrl)("/catalog?Category=1&salesTypeFilter=2&CreatorName=Roblox"),
                        badRequest: (0, eh.getAbsoluteUrl)("/request-error?code=400"),
                        forbidden: (0, eh.getAbsoluteUrl)("/request-error?code=403"),
                        get2SVConfiguration: "".concat(ev().twoStepVerificationApi, "/v1/users/{userId}/configuration"),
                        generate: "".concat(ev().tradesApi, "/v1/trade-friction/two-step-verification/generate"),
                        redeem: "".concat(ev().tradesApi, "/v1/trade-friction/two-step-verification/redeem"),
                        getSettings: "".concat(ev().apiGatewayUrl, "/user-settings-api/v1/user-settings"),
                        setTradeQuality: "".concat(ev().apiGatewayUrl, "/user-settings-api/v1/user-settings")
                    },
                    tradeStatusType: {
                        inbound: "Inbound",
                        outbound: "Outbound",
                        inactive: "Inactive",
                        completed: "Completed"
                    },
                    tradeQualityType: {
                        none: "None",
                        low: "Low",
                        medium: "Medium",
                        high: "High"
                    },
                    tradeStatus: {
                        unknown: "Unknown",
                        open: "Open",
                        pending: "Pending",
                        completed: "Completed",
                        expired: "Expired",
                        declined: "Declined",
                        rejectedDueToError: "RejectedDueToError",
                        countered: "Countered",
                        processing: "Processing",
                        interventionRequired: "InterventionRequired"
                    },
                    tradeErrors: {
                        invalidTrade: 2,
                        inactiveTrade: 3,
                        unauthorized: 4,
                        tradeSystemUnavailable: 5,
                        needsConfirmation: 6,
                        userCannotTrade: 7,
                        invalidPartner: 10,
                        invalidUserAssets: 12,
                        tradeUnbalanced: 15,
                        tradeQualityInsufficient: 16,
                        insufficientRobux: 17,
                        tooManyRobux: 18,
                        cannotTradeWithSelf: 21,
                        userPrivacyTooStrict: 22,
                        tradeFrictionEncountered: 23,
                        robuxRequiresPlus: 30
                    },
                    tradeEligibility: {
                        legalOrRegulatoryRestrictions: "IneligibleLegalOrRegulatoryRestrictions",
                        ageCheckRequired: "IneligibleAgeCheckRequired",
                        freeTradesLimitReached: "IneligibleFreeTradesLimitReached"
                    },
                    freeTradesWindow: {
                        month: "Month"
                    },
                    freeTradesUpsellStorageKey: "Roblox.Trades.FreeTradesUpsell",
                    canTradeWithStatus: {
                        canTrade: "CanTrade",
                        senderCannotTrade: "SenderCannotTrade",
                        senderAgeCheckRequired: "SenderAgeCheckRequired",
                        cannotTradeWithSelf: "CannotTradeWithSelf",
                        unknownError: "UnknownError"
                    },
                    invalidUserAssetReason: {
                        doesNotExist: "DoesNotExist",
                        notOwned: "NotOwned",
                        recipientNeedsMembership: "RecipientNeedsMembership",
                        contentRatingRestricted: "ContentRatingRestricted",
                        recipientNeedsHigherMembershipType: "RecipientNeedsHigherMembershipType",
                        notTradeable: "NotTradeable"
                    },
                    tradesVisiblePerPage: 10,
                    tradesLoadedPerPage: 25,
                    maxItemsPerSide: 4,
                    getTradableItemsLimit: 50,
                    holdingPeriodDays: 2,
                    minRobux: 0,
                    maxRobux: 1e7,
                    maxRobuxAsPercentOfValue: 50,
                    minValueRatio: "50%",
                    inventoryFilters: [{
                        labelKey: "Label.AllCategories",
                        value: ""
                    }, {
                        labelKey: "Label.HatAccessories",
                        value: "HatAccessory"
                    }, {
                        labelKey: "Label.HairAccessories",
                        value: "HairAccessory"
                    }, {
                        labelKey: "Label.FaceAccessories",
                        value: "FaceAccessory"
                    }, {
                        labelKey: "Label.NeckAccessories",
                        value: "NeckAccessory"
                    }, {
                        labelKey: "Label.ShoulderAccessories",
                        value: "ShoulderAccessory"
                    }, {
                        labelKey: "Label.FrontAccessories",
                        value: "FrontAccessory"
                    }, {
                        labelKey: "Label.BackAccessories",
                        value: "BackAccessory"
                    }, {
                        labelKey: "Label.WaistAccessories",
                        value: "WaistAccessory"
                    }, {
                        labelKey: "Label.Gear",
                        value: "Gear"
                    }, {
                        labelKey: "Label.Faces",
                        value: "Face"
                    }, {
                        labelKey: "Label.JacketAccessory",
                        value: "JacketAccessory"
                    }, {
                        labelKey: "Label.SweaterAccessory",
                        value: "SweaterAccessory"
                    }, {
                        labelKey: "Label.DressSkirtAccessory",
                        value: "DressSkirtAccessory"
                    }, {
                        labelKey: "Label.Characters",
                        value: "Character"
                    }, {
                        labelKey: "Label.Heads",
                        value: "DynamicHead"
                    }, {
                        labelKey: "Label.Shoes",
                        value: "Shoes"
                    }, {
                        labelKey: "Label.Animations",
                        value: "Animation"
                    }],
                    inventorySearchDebounceMs: 500,
                    inventorySearchMaxLength: 100,
                    tradesList: {
                        scrollBarLazyLoadDistancePx: 200
                    },
                    economicRestrictionsViolationLabels: {
                        FraudPaymentAuthorizationAttempt: "Label.Sublabel.FraudPaymentAbuse",
                        FraudVirtualEconomyAbuse: "Label.Sublabel.FraudVirtualEconomyAbuse",
                        FraudAbuseOfAffiliateSystem: "Label.Sublabel.FraudAbuseOfTheAffiliateSystem",
                        FraudAttemptedUnauthorizedPaymentMethodUse: "Label.Sublabel.FraudAttemptedUnauthorizedPaymentMethodUse",
                        FraudRepeatedRefundRequests: "Label.Sublabel.FraudRepeatedRefundRequests",
                        FraudSuspiciousRefundRequests: "Label.Sublabel.FraudSuspiciousRefundRequests",
                        FraudUnauthorizedPurchase: "Label.Sublabel.FraudUnauthorizedPurchase",
                        FraudUseOfUnauthorizedOffPlatformTransactions: "Label.Sublabel.FraudUseOfUnauthorizedOffPlatformTransactions",
                        FraudUseOfUnauthorizedPaymentMethod: "Label.Sublabel.FraudUseOfUnauthorizedPaymentMethod",
                        FraudSuspiciousAccountPatterns: "Label.Sublabel.FraudSuspiciousAccountPatterns",
                        FraudChargeback: "Label.AbuseType.Chargeback"
                    }
                };

            function eb(e, t, n, r, a, i, o) {
                try {
                    var l = e[i](o),
                        s = l.value
                } catch (e) {
                    n(e);
                    return
                }
                l.done ? t(s) : Promise.resolve(s).then(r, a)
            }

            function ey(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, a) {
                        var i = e.apply(t, n);

                        function o(e) {
                            eb(i, r, a, o, l, "next", e)
                        }

                        function l(e) {
                            eb(i, r, a, o, l, "throw", e)
                        }
                        o(void 0)
                    })
                }
            }

            function ex(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function ew(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        ex(e, t, n[t])
                    })
                }
                return e
            }

            function eS(e, t) {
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

            function eC(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function eN(e) {
                return function(e) {
                    if (Array.isArray(e)) return J(e)
                }(e) || eC(e) || ee(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }
            var eE = n(844);

            function eT(e, t) {
                var n, r, a, i = {
                        label: 0,
                        sent: function() {
                            if (1 & a[0]) throw a[1];
                            return a[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    l = Object.defineProperty;
                return l(o, "next", {
                    value: s(0)
                }), l(o, "throw", {
                    value: s(1)
                }), l(o, "return", {
                    value: s(2)
                }), "function" == typeof Symbol && l(o, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), o;

                function s(l) {
                    return function(s) {
                        var c = [l, s];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, c[0] && (i = 0)), i;) try {
                            if (n = 1, r && (a = 2 & c[0] ? r.return : c[0] ? r.throw || ((a = r.return) && a.call(r), 0) : r.next) && !(a = a.call(r, c[1])).done) return a;
                            switch (r = 0, a && (c = [2 & c[0], a.value]), c[0]) {
                                case 0:
                                case 1:
                                    a = c;
                                    break;
                                case 4:
                                    return i.label++, {
                                        value: c[1],
                                        done: !1
                                    };
                                case 5:
                                    i.label++, r = c[1], c = [0];
                                    continue;
                                case 7:
                                    c = i.ops.pop(), i.trys.pop();
                                    continue;
                                default:
                                    if (!(a = (a = i.trys).length > 0 && a[a.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        i = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!a || c[1] > a[0] && c[1] < a[3])) {
                                        i.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && i.label < a[1]) {
                                        i.label = a[1], a = c;
                                        break
                                    }
                                    if (a && i.label < a[2]) {
                                        i.label = a[2], i.ops.push(c);
                                        break
                                    }
                                    a[2] && i.ops.pop(), i.trys.pop();
                                    continue
                            }
                            c = t.call(e, i)
                        } catch (e) {
                            c = [6, e], r = 0
                        } finally {
                            n = a = 0
                        }
                        if (5 & c[0]) throw c[1];
                        return {
                            value: c[0] ? c[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var eR = window.Roblox["core-scripts"].format.string,
                ej = window.Roblox["core-scripts"].http.http,
                ek = window.Roblox["core-scripts"].format.number,
                eA = window.Roblox["core-scripts"].meta.device,
                eL = window.Roblox["core-scripts"].intl.intl,
                eP = n.n(eL),
                eO = function(e) {
                    var t = parseInt(String(e), 10);
                    return t >= eg.minRobux && t <= eg.maxRobux
                },
                eM = function(e) {
                    return Number.isInteger(parseInt(String(e), 10))
                },
                eI = function() {
                    return 30
                },
                eD = function(e) {
                    return eO(e) ? e - Math.ceil(.3 * e) : 0
                },
                e_ = function(e) {
                    var t, n = e.items.reduce(function(e, t) {
                            return e + (t.recentAveragePrice ? t.recentAveragePrice : 0)
                        }, 0),
                        r = null != (t = e.robux) ? t : 0;
                    return eM(r) && eO(r) && (n += parseInt(String(r), 10)), n
                },
                eF = function(e) {
                    return null == e || "" === e || eM(e) && eO(e)
                },
                ez = function(e, t) {
                    var n;
                    return e.serialNumber ? t("Label.SerialNumber", {
                        serialNumber: (0, ek.formatNumber)(e.serialNumber),
                        totalNumber: (0, ek.formatNumber)(null != (n = e.assetStock) ? n : 0)
                    }) : t("Label.NoSerialNumber")
                },
                eU = function(e, t) {
                    var n = e.assetStock ? (0, ek.formatNumber)(e.assetStock) : "";
                    if (null != e.serialNumber) {
                        var r = (0, ek.formatNumber)(e.serialNumber);
                        return n ? "#".concat(r, "/").concat(n) : "#".concat(r)
                    }
                    var a = t("Label.NoSerialNumber");
                    return n ? "".concat(a, " /").concat(n) : a
                },
                eH = function(e) {
                    return null != e && e.limit > 0 && e.remaining >= 0
                },
                eW = function(e) {
                    var t;
                    return eH(e) && (null != (t = null == e ? void 0 : e.remaining) ? t : 0) <= 0
                },
                eV = function() {
                    var e;
                    return !!(null == (e = (0, eA.getDeviceMeta)()) ? void 0 : e.isPhone)
                },
                eB = function(e) {
                    return new(eP())().getDateTimeFormatter().getShortDate(new Date(e))
                },
                eK = function(e, t) {
                    return (0, eR.concat)([(0, eR.escapeHtml)(null != e ? e : ""), (0, eR.escapeHtml)(null != t ? t : "")], void 0, !0)
                },
                eq = function(e) {
                    return ey(function() {
                        var t, n, r, a;
                        return eT(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = {
                                        url: "".concat(eg.urls.tradesApi, "/v1/trades/").concat(e.tradeStatusType),
                                        withCredentials: !0
                                    }, n = {
                                        cursor: e.cursor,
                                        limit: e.count,
                                        sortOrder: "Desc"
                                    }, [4, ej.get(t, n)];
                                case 1:
                                    return a = ((r = i.sent().data).data || []).map(function(t) {
                                        return eS(ew({}, t), {
                                            tradeStatusType: e.tradeStatusType,
                                            user: t.user ? eS(ew({}, t.user), {
                                                nameForDisplay: t.user.displayName
                                            }) : t.user
                                        })
                                    }), [2, {
                                        nextPageCursor: r.nextPageCursor,
                                        items: a
                                    }]
                            }
                        })
                    })()
                },
                eX = function(e, t) {
                    return ey(function() {
                        var n, r, a, i;
                        return eT(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return a = {
                                        url: "".concat(eg.urls.tradesApi, "/v2/trades/").concat(t),
                                        withCredentials: !0
                                    }, [4, ej.get(a)];
                                case 1:
                                    if (!(i = o.sent().data)) return [2, null];
                                    return (null == (n = i.participantAOffer.user) ? void 0 : n.id) === e ? i.user = i.participantBOffer.user : (null == (r = i.participantBOffer.user) ? void 0 : r.id) === e && (i.user = i.participantAOffer.user), i.user && (i.user.nameForDisplay = eK(i.user.displayName, i.user.name)), i.offers = [i.participantAOffer, i.participantBOffer], [2, i]
                            }
                        })
                    })()
                },
                eY = null,
                eG = new Set,
                eQ = function(e) {
                    V = e, eG.forEach(function(t) {
                        t(e)
                    })
                },
                e$ = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = e.refresh;
                    return void 0 !== t && t && (eY = null), null != eY || (eY = ej.get({
                        url: "".concat(eg.urls.tradesApi, "/v2/users/me/can-trade"),
                        withCredentials: !0
                    }).then(function(e) {
                        var t = e.data,
                            n = null != t ? t : null;
                        return eQ(n), n
                    }).catch(function(e) {
                        throw eY = null, e
                    })), eY
                },
                eZ = function() {
                    e$({
                        refresh: !0
                    }).catch(function() {})
                },
                eJ = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = t.itemTargetType,
                        r = t.cursor,
                        a = t.limit,
                        i = void 0 === a ? eg.getTradableItemsLimit : a,
                        o = t.search;
                    return ey(function() {
                        var t, a, l, s;
                        return eT(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return a = {
                                        url: "".concat(eg.urls.tradesApi, "/v2/users/").concat(e, "/tradableItems"),
                                        withCredentials: !0
                                    }, l = {
                                        sortBy: "CreationTime",
                                        sortOrder: "Desc",
                                        limit: i
                                    }, r && (l.cursor = r), n && (l.itemTargetTypes = n), o && (l.search = o), [4, ej.get(a, l)];
                                case 1:
                                    return [2, {
                                        items: ((s = c.sent().data).items || []).reduce(function(e, t) {
                                            return eN(e).concat(eN(t.instances || []))
                                        }, []).map(function(t) {
                                            return eS(ew({}, t), {
                                                id: t.collectibleItemInstanceId,
                                                userId: e
                                            })
                                        }),
                                        nextPageCursor: null != (t = s.nextPageCursor) ? t : null
                                    }]
                            }
                        })
                    })()
                },
                e0 = function(e) {
                    for (var t = null == e ? void 0 : e.response, n = 0, r = [e, null == e ? void 0 : e.data, null == t ? void 0 : t.data]; n < r.length; n++) {
                        var a = function(e) {
                            try {
                                return ej.getApiErrorCodes(e) || []
                            } catch (e) {
                                return []
                            }
                        }(r[n]);
                        if (a.length > 0) return a
                    }
                    return []
                },
                e1 = function(e) {
                    return "string" == typeof e ? e.replace(/[^a-z]/gi, "").toLowerCase() : null
                },
                e2 = function(e) {
                    var t;
                    return (null != (t = e1(e)) ? t : "").endsWith("agecheckrequired")
                },
                e4 = function(e) {
                    var t;
                    return (null != (t = e1(e)) ? t : "").endsWith("freetradeslimitreached")
                },
                e5 = function(e) {
                    if (7 === e) return !0;
                    if ("string" != typeof e) return !1;
                    var t = e.replace(/[^a-z]/gi, "").toLowerCase();
                    return "reasonsenderagecheckrequired" === t || "senderagecheckrequired" === t
                },
                e3 = function(e) {
                    var t = new WeakSet,
                        n = function(e) {
                            return !(!e || (void 0 === e ? "undefined" : (0, eE._)(e)) !== "object" || t.has(e)) && (t.add(e), Object.entries(e).some(function(e) {
                                var t = et(e, 2),
                                    r = t[0],
                                    a = t[1],
                                    i = r.replace(/[^a-z]/gi, "").toLowerCase();
                                return !!("senderagecheckrequired" === i || "reason" === i && e5(a)) || n(a)
                            }))
                        };
                    return n(e)
                },
                e6 = function(e) {
                    var t = function(e) {
                            if (!e || (void 0 === e ? "undefined" : (0, eE._)(e)) !== "object") return null;
                            var t = e.errors;
                            return Array.isArray(t) ? t : null
                        },
                        n = null == e ? void 0 : e.response,
                        r = t(e) || t(null == e ? void 0 : e.data) || t(null == n ? void 0 : n.data);
                    return r && r.length > 0 ? r[0] : null
                },
                e7 = function(e) {
                    return ey(function() {
                        var t, n, r;
                        return eT(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return [4, ey(function() {
                                        var t, n, r;
                                        return eT(this, function(a) {
                                            switch (a.label) {
                                                case 0:
                                                    if (e3(e)) return [2, !0];
                                                    if ((null != (t = null == (n = e6(e)) ? void 0 : n.code) ? t : e0(e)[0]) !== eg.tradeErrors.userCannotTrade) return [2, !1];
                                                    a.label = 1;
                                                case 1:
                                                    return a.trys.push([1, 3, , 4]), [4, e$({
                                                        refresh: !0
                                                    })];
                                                case 2:
                                                    return [2, e2(null == (r = a.sent()) ? void 0 : r.tradeEligibility)];
                                                case 3:
                                                    return a.sent(), [2, !1];
                                                case 4:
                                                    return [2]
                                            }
                                        })
                                    })()];
                                case 1:
                                    if (a.sent()) return [2, "ageCheck"];
                                    if ((null != (t = null == (n = e6(e)) ? void 0 : n.code) ? t : e0(e)[0]) !== eg.tradeErrors.userCannotTrade) return [2, "cannotTrade"];
                                    a.label = 2;
                                case 2:
                                    return a.trys.push([2, 4, , 5]), [4, e$()];
                                case 3:
                                    if (e4(null == (r = a.sent()) ? void 0 : r.tradeEligibility) || eW(null == r ? void 0 : r.freeTradesAllowance)) return [2, "upsell"];
                                    return [3, 5];
                                case 4:
                                    return a.sent(), [3, 5];
                                case 5:
                                    return [2, "cannotTrade"]
                            }
                        })
                    })()
                },
                e8 = window.Roblox["core-scripts"].eventStream,
                e9 = "tradesListInteraction",
                te = "tradeRequestInteractionV2",
                tt = "tradeRequestSent",
                tn = "tradePageView",
                tr = "tradeViewed",
                ta = "tradeCenterFirstVisit",
                ti = "tradeFilterClick",
                to = "tradeBannerDismiss",
                tl = function() {
                    var e;
                    return eH(null == (e = V) ? void 0 : e.freeTradesAllowance)
                },
                ts = function(e) {
                    return eS(ew({}, e), {
                        pg: "v2",
                        framework: "react",
                        isUsingFreeTrades: tl()
                    })
                },
                tc = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    (0, e8.sendEventWithTarget)(e, t, ts(n))
                },
                tu = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                        r = Roblox.AXAnalyticsService,
                        a = Roblox.AXSendTrackingActionType;
                    if (r && "function" == typeof r.sendAXTracking) {
                        var i = e === tn || e === ta || e === tr ? null == a ? void 0 : a.View : null == a ? void 0 : a.Click;
                        r.sendAXTracking({
                            itemName: e,
                            actionType: i,
                            metaData: {
                                metaData: JSON.stringify(ew({
                                    context: t
                                }, ts(n)))
                            }
                        })
                    }
                },
                td = function(e) {
                    return null !== e && (void 0 === e ? "undefined" : (0, eE._)(e)) === "object" ? e : null
                },
                tf = function(e) {
                    var t = td(e);
                    if (t && Array.isArray(t.errors) && 0 !== t.errors.length) return t.errors
                },
                tm = function(e) {
                    if ("string" == typeof e) return e;
                    if ("number" == typeof e || "boolean" == typeof e || (void 0 === e ? "undefined" : (0, eE._)(e)) === "bigint") return String(e);
                    try {
                        var t = JSON.stringify(e);
                        if ("string" == typeof t) return t;
                        return "unserializable error"
                    } catch (e) {
                        return "unserializable error"
                    }
                },
                tp = function(e) {
                    if (void 0 !== e) return tm(e)
                },
                tv = function(e) {
                    return "string" == typeof e && e.length > 0 ? e : void 0
                },
                th = function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    var r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, l = t[Symbol.iterator](); !(r = (o = l.next()).done); r = !0) {
                            var s, c = o.value,
                                u = null != (s = td(null == c ? void 0 : c.config)) ? s : c;
                            if (u) {
                                var d = tv(u.url),
                                    f = tv(u.baseURL),
                                    m = d && /^https?:\/\//i.test(d) ? d : f && d ? "".concat(f.replace(/\/$/, ""), "/").concat(d.replace(/^\//, "")) : null != d ? d : f,
                                    p = tv(u.method);
                                if (m || p) return {
                                    url: m,
                                    method: p
                                }
                            }
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == l.return || l.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                    return {}
                },
                tg = function(e) {
                    if (null == e) return {};
                    if ("string" == typeof e) return {
                        errorMessage: e
                    };
                    var t, n, r, a, i, o, l, s = td(e);
                    if (!s) return {
                        errorMessage: tm(e)
                    };
                    var c = td(s.response),
                        u = null != (t = s.data) ? t : null == c ? void 0 : c.data,
                        d = null != (n = tf(s)) ? n : tf(u),
                        f = null == d ? void 0 : d[0],
                        m = null != (r = "number" == typeof s.status ? s.status : void 0) ? r : "number" == typeof(null == c ? void 0 : c.status) ? c.status : void 0,
                        p = null != (a = "string" == typeof s.statusText ? s.statusText : void 0) ? a : "string" == typeof(null == c ? void 0 : c.statusText) ? c.statusText : void 0,
                        v = "string" == typeof s.name ? s.name : void 0,
                        h = "string" == typeof s.message ? s.message : void 0,
                        g = null != (i = null != (o = null == f ? void 0 : f.message) ? o : h) ? i : p,
                        b = null != (l = null == f ? void 0 : f.code) ? l : "number" == typeof s.code ? s.code : void 0,
                        y = "number" == typeof s.code || "string" == typeof s.code ? s.code : void 0,
                        x = th(s, c),
                        w = x.url,
                        S = x.method;
                    return {
                        errorStatus: m,
                        errorCode: b,
                        errorMessage: g,
                        errorName: v,
                        errorUrl: w,
                        errorMethod: S,
                        error: tp({
                            status: m,
                            statusText: p,
                            url: w,
                            method: S,
                            data: null != u ? u : d ? {
                                errors: d
                            } : void 0,
                            name: v,
                            message: h,
                            code: y
                        })
                    }
                },
                tb = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    tu("tradeError", e, ew({}, n, tg(t)))
                },
                ty = function(e) {
                    var t = e.offers;
                    if (!t || t.length < 2) return {};
                    var n = function(e) {
                            return e.items.reduce(function(e, t) {
                                return e + (Number(t.recentAveragePrice) || 0)
                            }, 0)
                        },
                        r = Number(t[1].robux) || 0,
                        a = Number(t[0].robux) || 0,
                        i = {
                            totalValueOffered: r += n(t[1]),
                            totalValueRequested: a += n(t[0]),
                            robuxOffered: Number(t[1].robux) || 0,
                            robuxRequested: Number(t[0].robux) || 0
                        };
                    return [0, 1, 2, 3].forEach(function(e) {
                        i["itemValueOffered_".concat(e + 1)] = t[1].items.length > e && t[1].items[e].recentAveragePrice || 0, i["itemValueRequested_".concat(e + 1)] = t[0].items.length > e && t[0].items[e].recentAveragePrice || 0
                    }), i
                },
                tx = function() {
                    var e = "",
                        t = "direct";
                    try {
                        var n = "u" > typeof document && document.referrer || "";
                        if (n) {
                            var r = new URL(n);
                            e = r.host + r.pathname, t = "u" > typeof window && r.host === window.location.host ? /\/users\/\d+/i.test(r.pathname) ? "profile" : "/" === r.pathname || /\/home/i.test(r.pathname) ? "home" : /\/trades/i.test(r.pathname) ? "tradesInternal" : "internalOther" : "external"
                        }
                    } catch (e) {}
                    return {
                        referrer: e,
                        entrySource: t
                    }
                },
                tw = "rbx.trades.hasVisitedTradeCenter",
                tS = function() {
                    try {
                        if (!window.localStorage || "true" === window.localStorage.getItem(tw)) return !1;
                        return window.localStorage.setItem(tw, "true"), !0
                    } catch (e) {
                        return !1
                    }
                },
                tC = function() {
                    var e = (0, en.useRef)(!1);
                    (0, en.useEffect)(function() {
                        if (!e.current) {
                            e.current = !0;
                            var t, n, r = tx(),
                                a = tS();
                            tu(tn, "tradesList", {
                                state: eg.states.tradesList,
                                referrer: r.referrer,
                                entrySource: r.entrySource,
                                isFirstVisit: a
                            }), a && (t = null == (n = (0, em.authenticatedUser)()) ? void 0 : n.id, ey(function() {
                                var e, n, r;
                                return eT(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            if (!t || t <= 0) return [2, !1];
                                            e = {
                                                url: "".concat(eg.urls.tradesApi, "/v2/users/").concat(t, "/tradableItems"),
                                                withCredentials: !0
                                            }, n = {
                                                limit: 10,
                                                sortBy: "CreationTime",
                                                sortOrder: "Desc"
                                            }, a.label = 1;
                                        case 1:
                                            return a.trys.push([1, 3, , 4]), [4, ej.get(e, n)];
                                        case 2:
                                            return [2, Array.isArray(null == (r = a.sent().data) ? void 0 : r.items) && r.items.length > 0];
                                        case 3:
                                            return a.sent(), [2, !1];
                                        case 4:
                                            return [2]
                                    }
                                })
                            })()).then(function(e) {
                                tu(ta, "tradesList", {
                                    entrySource: r.entrySource,
                                    ownsLimiteds: e
                                })
                            }).catch(function() {})
                        }
                    }, [])
                },
                tN = "[trades-react]",
                tE = function() {
                    try {
                        return "false" !== window.localStorage.getItem("tradesReactDebug")
                    } catch (e) {
                        return !0
                    }
                },
                tT = function() {
                    for (var e, t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    tE() && (e = console).log.apply(e, [tN].concat(eN(n)))
                },
                tR = function() {
                    for (var e, t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    tE() && (e = console).warn.apply(e, [tN].concat(eN(n)))
                },
                tj = function() {
                    for (var e, t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    (e = console).error.apply(e, [tN].concat(eN(n)))
                },
                tk = "rbx.HideMoneyPageBanner",
                tA = "rbx.HideRegionalRestrictionsBanner",
                tL = function(e) {
                    try {
                        return !!window.localStorage && "true" === window.localStorage.getItem(e)
                    } catch (e) {
                        return !1
                    }
                },
                tP = function(e) {
                    try {
                        var t;
                        null == (t = window.localStorage) || t.setItem(e, "true")
                    } catch (e) {}
                },
                tO = function() {
                    var e = (0, Q.useTranslation)().translate,
                        t = et((0, en.useState)(!tL(tk)), 2),
                        n = t[0],
                        r = t[1],
                        a = et((0, en.useState)(!1), 2),
                        i = a[0],
                        o = a[1],
                        l = et((0, en.useState)(tL(tA)), 2),
                        s = l[0],
                        c = l[1];
                    (0, en.useEffect)(function() {
                        e$().then(function(e) {
                            o((null == e ? void 0 : e.tradeEligibility) === eg.tradeEligibility.legalOrRegulatoryRestrictions)
                        }).catch(function() {
                            o(!1)
                        })
                    }, []);
                    var u = function() {
                            r(!1), tu(to, "close", {
                                banner: "moneyPage"
                            }), tP(tk)
                        },
                        d = function() {
                            c(!0), tu(to, "close", {
                                banner: "regionalRestrictions"
                            }), tP(tA)
                        };
                    return (0, X.jsxs)(er().Fragment, {
                        children: [n && (0, X.jsxs)("div", {
                            className: "message-banner money-page-banner",
                            children: [(0, X.jsx)("span", {
                                dangerouslySetInnerHTML: {
                                    __html: e("Message.TransactionsAndSummaryMoved", {
                                        robuxIcon: "<span class='icon-robux-gray-16x16'></span>"
                                    })
                                }
                            }), (0, X.jsx)("span", {
                                className: "icon-close cursor-pointer",
                                role: "button",
                                tabIndex: 0,
                                "aria-label": e("Action.Close"),
                                onClick: u,
                                onKeyDown: function(e) {
                                    ("Enter" === e.key || " " === e.key) && u()
                                }
                            })]
                        }), i && !s && (0, X.jsxs)("div", {
                            className: "message-banner regional-restrictions-banner",
                            children: [(0, X.jsx)("span", {
                                children: e("Error.TradeRestrictedByRegionalRestrictions")
                            }), (0, X.jsx)("span", {
                                className: "icon-close cursor-pointer",
                                role: "button",
                                tabIndex: 0,
                                "aria-label": e("Action.Close"),
                                onClick: d,
                                onKeyDown: function(e) {
                                    ("Enter" === e.key || " " === e.key) && d()
                                }
                            })]
                        })]
                    })
                };

            function tM(e) {
                return (tM = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function tI() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (tI = function() {
                    return !!e
                })()
            }

            function tD(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function t_(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function tF(e, t) {
                return (tF = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }
            var tz = function(e) {
                var t, n;
                if ("function" != typeof e && null !== e) throw TypeError("Super expression must either be null or a function");

                function r(e) {
                    var t;
                    if (!tD(this, r)) throw TypeError("Cannot call a class as a function");
                    return (t = function(e, t, n) {
                        t = tM(t);
                        var r = tI() ? Reflect.construct(t, n || [], tM(e).constructor) : t.apply(e, n);
                        if (r && ("object" === (0, eE._)(r) || "function" == typeof r)) return r;
                        if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                        return e
                    }(this, r, [e])).state = {
                        hasError: !1
                    }, t
                }
                return r.prototype = Object.create(e && e.prototype, {
                    constructor: {
                        value: r,
                        writable: !0,
                        configurable: !0
                    }
                }), e && tF(r, e), t = [{
                    key: "componentDidCatch",
                    value: function(e, t) {
                        tj("render error caught by boundary:", e, null == t ? void 0 : t.componentStack), tb("renderErrorBoundary", e, {
                            componentStack: null == t ? void 0 : t.componentStack
                        })
                    }
                }, {
                    key: "render",
                    value: function() {
                        var e = this.state,
                            t = e.hasError,
                            n = e.message,
                            r = this.props,
                            a = r.children,
                            i = r.fallbackMessage;
                        return t ? (0, X.jsxs)("div", {
                            className: "section-content-off",
                            children: [(0, X.jsx)("p", {
                                className: "no-items text-error",
                                children: i
                            }), n && (0, X.jsx)("p", {
                                className: "text-footer",
                                children: n
                            })]
                        }) : a
                    }
                }], n = [{
                    key: "getDerivedStateFromError",
                    value: function(e) {
                        return {
                            hasError: !0,
                            message: null == e ? void 0 : e.message
                        }
                    }
                }], t && t_(r.prototype, t), n && t_(r, n), r
            }(er().Component);

            function tU(e, t) {
                if (null == e) return {};
                var n, r, a, i = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (a = 0, n = Reflect.ownKeys(Object(e)); a < n.length; a++) r = n[a], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                    return i
                }
                if (i = function(e, t) {
                        if (null == e) return {};
                        var n, r, a = {},
                            i = Object.getOwnPropertyNames(e);
                        for (r = 0; r < i.length; r++) n = i[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (a[n] = e[n]);
                        return a
                    }(e, t), Object.getOwnPropertySymbols)
                    for (a = 0, n = Object.getOwnPropertySymbols(e); a < n.length; a++) r = n[a], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                return i
            }

            function tH(e) {
                return $(e) || eC(e) || ee(e) || Z()
            }
            var tW = function() {
                    for (var e, t, n = 0, r = "", a = arguments.length; n < a; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, a = "";
                        if ("string" == typeof t || "number" == typeof t) a += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, eE._)(t)))
                            if (Array.isArray(t)) {
                                var i = t.length;
                                for (n = 0; n < i; n++) t[n] && (r = e(t[n])) && (a && (a += " "), a += r)
                            } else
                                for (r in t) t[r] && (a && (a += " "), a += r);
                        return a
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                tV = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                tB = function(e) {
                    var t = e.className;
                    return er().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: tW("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                tK = "opacity-[0.5]";

            function tq(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function tX() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = tq(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : tq(t[e], null)
                        }
                    }
                }
            }

            function tY() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return en.useCallback(tX.apply(void 0, eN(t)), t)
            }
            var tG = Symbol.for("react.lazy"),
                tQ = en[" use ".trim().toString()];

            function t$(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, eE._)(e)) === "object" && "$$typeof" in e && e.$$typeof === tG && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, eE._)(t)) === "object" && null !== t && "then" in t
            }
            var tZ = ((e = en.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tU(e, ["children"]);
                    if (t$(n) && "function" == typeof tQ && (n = tQ(n._payload)), en.isValidElement(n)) {
                        var a, i, o, l, s, c = (s = (l = null == (i = Object.getOwnPropertyDescriptor((a = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? a.ref : (s = (l = null == (o = Object.getOwnPropertyDescriptor(a, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? a.props.ref : a.props.ref || a.ref,
                            u = function(e, t) {
                                var n = ew({}, t);
                                for (var r in t) ! function(r) {
                                    var a = e[r],
                                        i = t[r];
                                    /^on[A-Z]/.test(r) ? a && i ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = i.apply(void 0, eN(t));
                                        return a.apply(void 0, eN(t)), r
                                    } : a && (n[r] = a) : "style" === r ? n[r] = ew({}, a, i) : "className" === r && (n[r] = [a, i].filter(Boolean).join(" "))
                                }(r);
                                return ew({}, e, n)
                            }(r, n.props);
                        return n.type !== en.Fragment && (u.ref = t ? tX(t, c) : c), en.cloneElement(n, u)
                    }
                    return en.Children.count(n) > 1 ? en.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), t = e, (r = en.forwardRef(function(e, n) {
                    var r = e.children,
                        a = tU(e, ["children"]);
                    t$(r) && "function" == typeof tQ && (r = tQ(r._payload));
                    var i = en.Children.toArray(r),
                        o = i.find(t0);
                    if (o) {
                        var l = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : en.Children.count(l) > 1 ? en.Children.only(null) : en.isValidElement(l) ? l.props.children : null
                            });
                        return (0, X.jsx)(t, eS(ew({}, a), {
                            ref: n,
                            children: en.isValidElement(l) ? en.cloneElement(l, void 0, s) : null
                        }))
                    }
                    return (0, X.jsx)(t, eS(ew({}, a), {
                        ref: n,
                        children: r
                    }))
                })).displayName = "".concat("Slot", ".Slot"), r),
                tJ = Symbol("radix.slottable");

            function t0(e) {
                return en.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === tJ
            }
            var t1 = {
                    Large: "size-1200",
                    Medium: "size-1000",
                    Small: "size-800",
                    XSmall: "size-600"
                },
                t2 = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-700"
                },
                t4 = {
                    Large: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    Medium: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    Small: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    XSmall: {
                        circular: "radius-circle",
                        square: "radius-small"
                    }
                },
                t5 = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-alert",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                t3 = {
                    Emphasis: "bg-action-standard",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                t6 = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-shift-300",
                    OverMedia: "bg-over-media-0"
                },
                t7 = {
                    Default: {
                        Emphasis: "content-action-emphasis",
                        Standard: "content-action-standard",
                        Alert: "content-action-alert",
                        Utility: "content-emphasis",
                        OverMedia: "content-emphasis"
                    },
                    Inverse: {
                        Emphasis: "content-inverse-action-emphasis",
                        Standard: "content-inverse-action-standard",
                        Alert: "content-inverse-action-alert",
                        Utility: "content-inverse-emphasis",
                        OverMedia: "content-inverse-emphasis"
                    }
                },
                t8 = {
                    Default: {
                        Emphasis: "content-action-standard",
                        Standard: "content-action-standard",
                        Alert: "content-action-standard",
                        Utility: "content-emphasis",
                        OverMedia: "content-emphasis"
                    },
                    Inverse: {
                        Emphasis: "content-inverse-action-standard",
                        Standard: "content-inverse-action-standard",
                        Alert: "content-inverse-action-standard",
                        Utility: "content-inverse-emphasis",
                        OverMedia: "content-inverse-emphasis"
                    }
                },
                t9 = (0, en.forwardRef)(function(e, t) {
                    var n, r = tH([e, t]),
                        a = r[0],
                        i = r.slice(1),
                        o = a.className,
                        l = a.icon,
                        s = a.ariaLabel,
                        c = a.isDisabled,
                        u = void 0 !== c && c,
                        d = a.isCircular,
                        f = a.isSelected,
                        m = a.size,
                        p = void 0 === m ? "Large" : m,
                        v = a.variant,
                        h = void 0 === v ? "Emphasis" : v,
                        g = a.iconColor,
                        b = void 0 === g ? "Default" : g,
                        y = a.asChild,
                        x = a.children,
                        w = tU(a, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                        S = et(i, 1)[0];
                    n = u ? t3[h] : void 0 !== f && f ? t6[h] : t5[h];
                    var C = tW("foundation-web-icon-button", u ? tK : [tV, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", t1[p], t4[p][void 0 !== d && d ? "circular" : "square"], n, o),
                        N = er().createElement(er().Fragment, null, er().createElement(tB, null), er().createElement("span", {
                            className: tW("icon", l, t2[p], u ? t8[b][h] : t7[b][h])
                        }));
                    if (y) {
                        w.as;
                        var E = tU(w, ["as"]),
                            T = er().Children.only(x);
                        return er().createElement(tZ, eS(ew({
                            ref: S
                        }, E), {
                            className: C,
                            "aria-label": s,
                            "aria-disabled": u || void 0
                        }), er().cloneElement(T, {}, N))
                    }
                    if ("a" === w.as) {
                        w.as;
                        var R = w.href,
                            j = tU(w, ["as", "href"]);
                        return er().createElement("a", eS(ew({
                            ref: S
                        }, j), {
                            "aria-label": s,
                            "aria-disabled": u,
                            href: u ? void 0 : R,
                            className: C
                        }), N)
                    }
                    w.as;
                    var k = tU(w, ["as"]);
                    return er().createElement("button", eS(ew({
                        ref: S,
                        type: "button"
                    }, k), {
                        "aria-label": s,
                        disabled: u,
                        className: C
                    }), N)
                }),
                ne = {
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
                nt = er().forwardRef(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.className,
                        o = r.size,
                        l = void 0 === o ? "Large" : o,
                        s = r.variant,
                        c = r.value,
                        u = r.showValue,
                        d = void 0 !== u && u,
                        f = r.ariaLabel,
                        m = tU(r, ["className", "size", "variant", "value", "showValue", "ariaLabel"]),
                        p = et(a, 1)[0],
                        v = ne[l],
                        h = v.dimension,
                        g = v.strokeWidth,
                        b = v.textClass,
                        y = v.valueContainerSize,
                        x = (h - g) / 2,
                        w = 2 * Math.PI * x,
                        S = h / 2,
                        C = Math.min(100, Math.max(0, void 0 === c ? 0 : c)),
                        N = d && void 0 !== y ? y : h,
                        E = "Determinate" === (void 0 === s ? "Determinate" : s);
                    return er().createElement("div", ew({
                        ref: p,
                        className: tW("foundation-web-progress-circle inline-flex items-center justify-center", i),
                        role: "progressbar",
                        "aria-label": f,
                        "aria-valuemin": E ? 0 : void 0,
                        "aria-valuemax": E ? 100 : void 0,
                        "aria-valuenow": E ? C : void 0,
                        style: {
                            width: N,
                            height: N
                        }
                    }, m), er().createElement("svg", {
                        width: h,
                        height: h,
                        viewBox: "0 0 ".concat(h, " ").concat(h),
                        className: "relative"
                    }, er().createElement("circle", {
                        cx: S,
                        cy: S,
                        r: x,
                        fill: "none",
                        strokeWidth: g,
                        style: {
                            stroke: "var(--color-shift-200)"
                        }
                    }), er().createElement("circle", {
                        cx: S,
                        cy: S,
                        r: x,
                        fill: "none",
                        strokeWidth: g,
                        strokeDasharray: E ? w : "".concat(.75 * w, " ").concat(.25 * w),
                        strokeDashoffset: E ? w * (1 - C / 100) : 0,
                        strokeLinecap: "round",
                        className: tW(!E && "foundation-web-progress-circle-indeterminate"),
                        style: E ? {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transform: "rotate(-90deg)",
                            transformOrigin: "50% 50%",
                            transition: "stroke-dashoffset 0.3s ease-out"
                        } : {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transformOrigin: "50% 50%"
                        }
                    })), E && d && "Large" === l && er().createElement("div", {
                        className: tW("absolute content-emphasis flex items-center justify-center", b),
                        "aria-hidden": "true"
                    }, er().createElement("span", null, Math.round(C)), er().createElement("span", null, "%")))
                });
            nt.displayName = "ProgressCircle";
            var nn = window.Roblox["core-scripts"].localStorage.localStorage,
                nr = n.n(nn),
                na = function() {
                    var e, t, n = null != (e = null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id) ? e : 0;
                    return "".concat(eg.freeTradesUpsellStorageKey, "-").concat(n)
                },
                ni = function() {
                    var e = nr().getLocalStorage(na());
                    return e && (void 0 === e ? "undefined" : (0, eE._)(e)) === "object" ? e : null
                },
                no = function() {
                    var e;
                    return !!(null == (e = ni()) ? void 0 : e.dismissedAt)
                },
                nl = function() {
                    nr().setLocalStorage(na(), {
                        dismissedAt: Date.now()
                    })
                },
                ns = function(e, t) {
                    var n = new Set(e.map(function(e) {
                        return e.id
                    }));
                    return eN(e).concat(eN(t.filter(function(e) {
                        return !n.has(e.id)
                    })))
                },
                nc = function() {
                    var e = et((0, en.useState)([]), 2),
                        t = e[0],
                        n = e[1],
                        r = et((0, en.useState)(!1), 2),
                        a = r[0],
                        i = r[1],
                        o = et((0, en.useState)(!1), 2),
                        l = o[0],
                        s = o[1],
                        c = et((0, en.useState)(!1), 2),
                        u = c[0],
                        d = c[1],
                        f = et((0, en.useState)(!1), 2),
                        m = f[0],
                        p = f[1],
                        v = (0, en.useRef)(""),
                        h = (0, en.useRef)(eg.tradeStatusType.inbound),
                        g = (0, en.useRef)(!1);
                    return {
                        trades: t,
                        loading: a,
                        noResults: l,
                        hasMore: u,
                        loadFailed: m,
                        loadFirstPage: (0, en.useCallback)(function(e) {
                            return ey(function() {
                                var t, r;
                                return eT(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            h.current = e, v.current = "", g.current = !0, n([]), s(!1), d(!1), p(!1), i(!0), a.label = 1;
                                        case 1:
                                            return a.trys.push([1, 3, 4, 5]), [4, eq({
                                                cursor: "",
                                                tradeStatusType: e,
                                                count: eg.tradesLoadedPerPage
                                            })];
                                        case 2:
                                            return v.current = (t = a.sent()).nextPageCursor, n(t.items), s(0 === t.items.length), d(null != t.nextPageCursor), [2, t.items];
                                        case 3:
                                            throw r = a.sent(), p(!0), r;
                                        case 4:
                                            return g.current = !1, i(!1), [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        }, []),
                        loadNextPage: (0, en.useCallback)(function() {
                            return ey(function() {
                                var e, t;
                                return eT(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            if (g.current || null === v.current || void 0 === v.current) return [2, []];
                                            g.current = !0, p(!1), i(!0), r.label = 1;
                                        case 1:
                                            return r.trys.push([1, 3, 4, 5]), [4, eq({
                                                cursor: v.current || "",
                                                tradeStatusType: h.current,
                                                count: eg.tradesLoadedPerPage
                                            })];
                                        case 2:
                                            return v.current = (e = r.sent()).nextPageCursor, n(function(t) {
                                                return ns(t, e.items)
                                            }), d(null != e.nextPageCursor), [2, e.items];
                                        case 3:
                                            throw t = r.sent(), p(!0), t;
                                        case 4:
                                            return g.current = !1, i(!1), [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        }, []),
                        removeTrade: (0, en.useCallback)(function(e) {
                            n(function(t) {
                                var n = t.filter(function(t) {
                                    return t.id !== e
                                });
                                return 0 === n.length && s(!0), n
                            })
                        }, []),
                        setNoResults: s
                    }
                },
                nu = function() {
                    var e, t, n, r = et((0, en.useState)(void 0), 2),
                        a = r[0],
                        i = r[1];
                    (0, en.useEffect)(function() {
                        var e = !0,
                            t = function(t) {
                                if (e) {
                                    var n;
                                    i(null != (n = null == t ? void 0 : t.freeTradesAllowance) ? n : null)
                                }
                            };
                        e$().then(t).catch(function() {
                            t(null)
                        });
                        var n = (eG.add(t), function() {
                            eG.delete(t)
                        });
                        return function() {
                            e = !1, n()
                        }
                    }, []);
                    var o = eH(a),
                        l = (0, em.isBlackbirdUser)();
                    return {
                        isLoaded: void 0 !== a,
                        remaining: null != (e = null == a ? void 0 : a.remaining) ? e : 0,
                        total: null != (t = null == a ? void 0 : a.limit) ? t : 0,
                        window: null != (n = null == a ? void 0 : a.window) ? n : "",
                        shouldShowQuota: o,
                        shouldShowUpsell: !l || o,
                        isOutOfTrades: eW(a)
                    }
                },
                nd = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                nf = er().forwardRef(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.name,
                        o = r.size,
                        l = r.className,
                        s = (r.children, tU(r, ["name", "size", "className", "children"])),
                        c = et(a, 1)[0];
                    return er().createElement("span", ew({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: tW("grow-0 shrink-0 basis-auto icon", i, nd[void 0 === o ? "Medium" : o], l)
                    }, s))
                });
            nf.displayName = "Icon", (0, en.createContext)(null), (0, en.createContext)(null);
            var nm = (0, en.createContext)(null),
                np = {
                    Small: "XSmall",
                    Medium: "Small",
                    Large: "Medium"
                },
                nv = {
                    Small: ["height-600", "text-label-small"],
                    Medium: ["height-800", "text-label-medium"],
                    Large: ["height-1000", "text-label-medium"]
                },
                nh = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-large"
                },
                ng = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-medium"
                },
                nb = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-large"
                },
                ny = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-medium"
                },
                nx = {
                    Small: "padding-left-xsmall",
                    Medium: "padding-left-[var(--size-150)]",
                    Large: "padding-left-small"
                },
                nw = {
                    Small: "padding-right-[var(--size-150)]",
                    Medium: "padding-right-small",
                    Large: "padding-right-[var(--size-250)]"
                },
                nS = {
                    Standard: "bg-shift-300",
                    Utility: "bg-none"
                },
                nC = {
                    Small: "size-[var(--icon-size-xsmall)]",
                    Medium: "size-[var(--icon-size-small)]",
                    Large: "size-[var(--icon-size-medium)]"
                },
                nN = function(e) {
                    var t = e.iconName,
                        n = e.node,
                        r = e.size;
                    return null != t ? er().createElement(nf, {
                        name: t,
                        size: np[r]
                    }) : null != n ? er().createElement("span", {
                        className: tW("inline-flex items-center justify-center shrink-0", nC[r])
                    }, n) : null
                },
                nE = (0, en.forwardRef)(function(e, t) {
                    var n, r = tH([e, t]),
                        a = r[0],
                        i = r.slice(1),
                        o = a.className,
                        l = a.style,
                        s = a.text,
                        c = a.isDisabled,
                        u = a.size,
                        d = a.variant,
                        f = void 0 === d ? "Standard" : d,
                        m = a.leadingIconName,
                        p = a.leadingIconNode,
                        v = a.trailingIconName,
                        h = a.trailingIconNode,
                        g = tU(a, ["className", "style", "text", "isDisabled", "size", "variant", "leadingIconName", "leadingIconNode", "trailingIconName", "trailingIconNode"]),
                        b = et(i, 1)[0],
                        y = (0, en.useContext)(nm),
                        x = null != (n = null == y ? void 0 : y.size) ? n : void 0 === u ? "Medium" : u,
                        w = void 0 !== c && c || (null == y ? void 0 : y.isDisabled) || !1,
                        S = null != m || null != p,
                        C = null != v || null != h,
                        N = tW(w ? tK : [tV, "cursor-pointer"], "relative flex justify-center items-center radius-circle stroke-none", S ? ng[x] : nh[x], C ? ny[x] : nb[x], nv[x], o),
                        E = er().createElement(er().Fragment, null, er().createElement(tB, null), er().createElement(nN, {
                            iconName: m,
                            node: p,
                            size: x
                        }), er().createElement("span", {
                            className: tW("padding-y-xsmall text-no-wrap text-truncate-end", S && nx[x], C && nw[x])
                        }, s), er().createElement(nN, {
                            iconName: v,
                            node: h,
                            size: x
                        })),
                        T = ew({
                            textDecoration: "none"
                        }, l);
                    if ("a" === g.as) {
                        g.as;
                        var R = g.href,
                            j = tU(g, ["as", "href"]);
                        return er().createElement("a", eS(ew({
                            ref: b
                        }, j), {
                            "aria-disabled": w,
                            href: w ? void 0 : R,
                            className: tW(N, nS[f], "content-action-utility"),
                            style: T
                        }), E)
                    }
                    g.as;
                    var k = g.isChecked,
                        A = g.onCheckedChange,
                        L = tU(g, ["as", "isChecked", "onCheckedChange"]);
                    return er().createElement("button", eS(ew({
                        ref: b,
                        type: "button"
                    }, L), {
                        className: tW(k ? "bg-inverse-surface-0" : nS[f], k ? "content-inverse-emphasis" : "content-action-utility", N),
                        style: T,
                        "aria-pressed": k,
                        disabled: w,
                        onClick: null == A ? void 0 : function() {
                            return A(!k)
                        }
                    }), E)
                }),
                nT = function(e) {
                    var t = e.options,
                        n = e.value,
                        r = e.onSelect,
                        a = (0, en.useRef)(null),
                        i = (0, en.useRef)({}),
                        o = et((0, en.useState)(!1), 2),
                        l = o[0],
                        s = o[1],
                        c = et((0, en.useState)(!1), 2),
                        u = c[0],
                        d = c[1],
                        f = (0, en.useCallback)(function() {
                            var e = a.current;
                            e && (s(e.scrollLeft > 1), d(e.scrollWidth - e.clientWidth - e.scrollLeft > 1))
                        }, []);
                    return (0, en.useEffect)(function() {
                        return f(), window.addEventListener("resize", f),
                            function() {
                                window.removeEventListener("resize", f)
                            }
                    }, [f, t]), (0, en.useEffect)(function() {
                        var e;
                        null == (e = i.current[n]) || e.scrollIntoView({
                            block: "nearest",
                            inline: "nearest"
                        })
                    }, [n]), (0, X.jsxs)("div", {
                        className: "trade-filter-chips",
                        children: [(0, X.jsx)("div", {
                            className: "trade-filter-chips-scroll",
                            ref: a,
                            onScroll: f,
                            role: "group",
                            children: t.map(function(e) {
                                return (0, X.jsx)(nE, {
                                    ref: function(t) {
                                        i.current[e.value] = t
                                    },
                                    text: e.label,
                                    size: "Medium",
                                    isChecked: e.value === n,
                                    onCheckedChange: function() {
                                        r(e.value)
                                    }
                                }, e.value)
                            })
                        }), l && (0, X.jsx)("div", {
                            className: "trade-filter-chips-fade-start",
                            "aria-hidden": !0
                        }), u && (0, X.jsx)("div", {
                            className: "trade-filter-chips-fade-end",
                            "aria-hidden": !0
                        })]
                    })
                },
                nR = (0, en.forwardRef)(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.className,
                        o = r.style,
                        l = r.orientation,
                        s = void 0 === l ? "horizontal" : l,
                        c = r.variant,
                        u = void 0 === c ? "Standard" : c,
                        d = tU(r, ["className", "style", "orientation", "variant"]),
                        f = et(a, 1)[0],
                        m = "vertical" === s,
                        p = {};
                    return m || "Inset" !== u ? m || "InsetLeft" !== u ? m || "InsetRight" !== u || (p = {
                        marginRight: "var(--padding-xlarge)"
                    }) : p = {
                        marginLeft: "var(--padding-xlarge)"
                    } : p = {
                        marginLeft: "var(--padding-xlarge)",
                        marginRight: "var(--padding-xlarge)"
                    }, er().createElement("div", eS(ew({
                        ref: f
                    }, d), {
                        role: "separator",
                        "data-orientation": s,
                        "aria-orientation": s,
                        style: ew({
                            borderRightWidth: 0,
                            borderBottomWidth: 0,
                            boxSizing: "border-box",
                            borderStyle: "solid"
                        }, m ? {
                            height: "100%",
                            width: 0,
                            borderLeftWidth: "var(--stroke-standard)",
                            borderTopWidth: 0
                        } : "Thick" === u ? {
                            height: "var(--size-250)",
                            borderTop: "var(--stroke-standard)",
                            borderLeftWidth: 0,
                            background: "var(--color-common-heavydivider, rgba(0, 0, 0, 0.50))"
                        } : {
                            height: 0,
                            borderTopWidth: "var(--stroke-standard)",
                            borderLeftWidth: 0
                        }, p, o),
                        className: tW("stroke-default self-stretch", i)
                    }))
                });
            nR.displayName = "Divider";
            var nj = window.RobloxThumbnails,
                nk = function(e) {
                    var t, n;
                    return (null == (t = e.user) ? void 0 : t.id) === (null == (n = (0, em.authenticatedUser)()) ? void 0 : n.id)
                },
                nA = function(e, t) {
                    var n = eg.tradeStatus;
                    switch (e) {
                        case n.open:
                            return t("Label.TradeStatusOpen");
                        case n.pending:
                            return t("Label.TradeStatusPending");
                        case n.completed:
                            return t("Label.TradeStatusCompleted");
                        case n.expired:
                            return t("Label.TradeStatusExpired");
                        case n.declined:
                            return t("Label.TradeStatusDeclined");
                        case n.rejectedDueToError:
                            return t("Label.TradeStatusRejectedDueToError");
                        case n.countered:
                            return t("Label.TradeStatusCountered");
                        case n.processing:
                            return t("Label.TradeStatusProcessing");
                        case n.interventionRequired:
                            return t("Label.TradeStatusInterventionRequired");
                        default:
                            return t("Label.TradeStatusUnknown")
                    }
                },
                nL = function(e, t, n) {
                    var r = nk(t),
                        a = eg.tradeStatusType;
                    switch (e.tradeStatusType) {
                        case a.completed:
                            return n(r ? "Label.ItemsYouGave" : "Label.ItemsYouReceived");
                        case a.inactive:
                            return n(r ? "Label.ItemsWouldHaveGiven" : "Label.ItemsWouldHaveReceived");
                        case a.inbound:
                        case a.outbound:
                        default:
                            return n(r ? "Label.ItemsYouWillGive" : "Label.ItemsYouWillReceive")
                    }
                },
                nP = function(e) {
                    var t, n = e.trade,
                        r = e.isSelected,
                        a = e.onClick,
                        i = e.onProfileClick,
                        o = (0, Q.useTranslation)().translate,
                        l = n.user;
                    return (0, X.jsxs)("div", {
                        className: "trade-row".concat(r ? " selected" : ""),
                        onClick: function() {
                            a(n)
                        },
                        role: "button",
                        tabIndex: 0,
                        onKeyDown: function(e) {
                            ("Enter" === e.key || " " === e.key) && a(n)
                        },
                        children: [(0, X.jsx)(nR, {
                            className: "trade-row-divider"
                        }), (0, X.jsx)("div", {
                            className: "trade-row-container",
                            children: (0, X.jsx)("div", {
                                className: "trade-row-details",
                                children: (0, X.jsxs)("div", {
                                    children: [(0, X.jsx)("div", {
                                        className: "avatar avatar-headshot avatar-headshot-sm",
                                        children: l ? (0, X.jsx)("a", {
                                            href: "/users/".concat(l.id, "/profile"),
                                            target: "_self",
                                            className: "avatar-card-link",
                                            onClick: function(e) {
                                                e.stopPropagation(), i(n, "listRow")
                                            },
                                            children: (0, X.jsx)(nj.Thumbnail2d, {
                                                type: nj.ThumbnailTypes.avatarHeadshot,
                                                targetId: l.id,
                                                size: nj.ThumbnailAvatarHeadshotSize.size60,
                                                containerClass: "avatar-card-image"
                                            })
                                        }) : (0, X.jsx)("span", {
                                            className: "avatar-card-image"
                                        })
                                    }), (0, X.jsx)("div", {
                                        className: "text-lead",
                                        children: null != (t = null == l ? void 0 : l.nameForDisplay) ? t : ""
                                    }), (0, X.jsx)("div", {
                                        className: "text-date-hint",
                                        children: nA(n.status, o)
                                    }), (0, X.jsx)("span", {
                                        className: "font-caption-body text-date-hint text trade-sent-date",
                                        children: eB(n.created)
                                    })]
                                })
                            })
                        })]
                    })
                },
                nO = function(e) {
                    var t = e.width,
                        n = e.height;
                    return er().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, er().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                nM = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                nI = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                nD = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                n_ = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                nF = (0, en.forwardRef)(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.children,
                        o = r.className,
                        l = r.style,
                        s = r.isDisabled,
                        c = void 0 !== s && s,
                        u = r.isLoading,
                        d = void 0 !== u && u,
                        f = r.icon,
                        m = r.size,
                        p = void 0 === m ? "Large" : m,
                        v = r.variant,
                        h = void 0 === v ? "Emphasis" : v,
                        g = r.asChild,
                        b = tU(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        y = et(a, 1)[0],
                        x = tW("foundation-web-button", c ? tK : [tV, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", nI[p], c ? n_[h] : nD[h], o),
                        w = ew({
                            textDecoration: "none"
                        }, l),
                        S = function(e) {
                            return er().createElement(er().Fragment, null, er().createElement(tB, null), d && er().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, er().createElement(nO, {
                                width: nM[p],
                                height: nM[p]
                            })), er().createElement("span", {
                                className: tW("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, f && er().createElement(nf, {
                                name: f,
                                size: p
                            }), er().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        b.as;
                        var C = tU(b, ["as"]),
                            N = er().Children.only(i);
                        return er().createElement(tZ, eS(ew({
                            ref: y
                        }, C), {
                            className: x,
                            style: w,
                            "aria-disabled": c || void 0
                        }), er().cloneElement(N, {}, S(N.props.children)))
                    }
                    if ("a" === b.as) {
                        b.as;
                        var E = b.href,
                            T = tU(b, ["as", "href"]);
                        return er().createElement("a", eS(ew({
                            ref: y
                        }, T), {
                            "aria-disabled": c,
                            href: c ? void 0 : E,
                            className: x,
                            style: w
                        }), S(i))
                    }
                    b.as;
                    var R = tU(b, ["as"]);
                    return er().createElement("button", eS(ew({
                        ref: y,
                        type: "button"
                    }, R), {
                        disabled: c,
                        className: x,
                        style: w
                    }), S(i))
                }),
                nz = function(e) {
                    var t = window.Roblox.AccessManagementUpsellV2Service;
                    return t ? t.startAccessManagementUpsell({
                        featureName: "TriggerFacialAgeEstimationRecourse",
                        namespace: "account_identity/AgeCheck",
                        isAsyncCall: !1,
                        featureSpecificData: {
                            context: "trades",
                            source: e
                        }
                    }) : Promise.reject(Error("AccessManagementUpsellV2Service is unavailable"))
                },
                nU = function() {
                    return ey(function() {
                        var e, t;
                        return eT(this, function(n) {
                            switch (n.label) {
                                case 0:
                                    return t = eg.urls.get2SVConfiguration.replace("{userId}", String(null == (e = (0, em.authenticatedUser)()) ? void 0 : e.id)), [4, ej.get({
                                        url: t,
                                        withCredentials: !0
                                    })];
                                case 1:
                                    return [2, n.sent().data.methods.some(function(e) {
                                        return e.enabled
                                    })]
                            }
                        })
                    })()
                },
                nH = function() {
                    window.location.href = eg.urls.settings
                },
                nW = function(e, t) {
                    switch (e[0]) {
                        case 2:
                        case 4:
                            return t("Error.TradeUnauthorized");
                        case 6:
                            return t("Error.WaitingForConfirmation");
                        case 10:
                            return t("Error.InvalidTradePartner");
                        case 7:
                            return t("Error.TradeUsersCannotTrade");
                        case 3:
                            return t("Error.TradeInactive");
                        case 5:
                            return t("Error.TradeSystemUnavailable");
                        case 23:
                            return t("Error.TradeFrictionEncountered");
                        default:
                            return t("Error.TradeUnknownError")
                    }
                },
                nV = function(e, t) {
                    var n = eg.invalidUserAssetReason;
                    switch (e) {
                        case n.doesNotExist:
                            return t("Error.UserAssetDoesNotExist");
                        case n.notOwned:
                            return t("Error.UserAssetNotOwned");
                        case n.recipientNeedsMembership:
                        case n.recipientNeedsHigherMembershipType:
                            return t("Error.RequiresPremiumMembership");
                        case n.contentRatingRestricted:
                            return t("Error.UserAssetContentRestricted");
                        case n.notTradeable:
                            return t("Error.UserAssetNotTradeable");
                        default:
                            return t("Error.UserAssetUnknownError")
                    }
                },
                nB = window.Roblox.AccountIntegrityChallengeService.TwoStepVerification,
                nK = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = (0, Q.useTranslation)().translate,
                        r = (0, en.useRef)(""),
                        a = (0, en.useRef)(0),
                        i = (0, en.useRef)(t);
                    i.current = t;
                    var o = function() {
                            window.location.reload()
                        },
                        l = function() {
                            e.warning(n("Response.VerificationError"), 100, 6e3)
                        },
                        s = function(t) {
                            var a, s;
                            (a = r.current, s = t.verificationToken, ey(function() {
                                return eT(this, function(e) {
                                    switch (e.label) {
                                        case 0:
                                            return [4, ej.post({
                                                url: eg.urls.redeem,
                                                withCredentials: !0
                                            }, {
                                                challengeToken: a,
                                                verificationToken: s
                                            })];
                                        case 1:
                                            return [2, e.sent().data]
                                    }
                                })
                            })()).then(function(t) {
                                if (t) {
                                    var r;
                                    e.success(n("Response.SuccessfulVerificationV2"), 100, 6e3), (null != (r = i.current.onVerificationSuccess) ? r : o)()
                                } else l()
                            }).catch(l)
                        },
                        c = function() {
                            ey(function() {
                                return eT(this, function(e) {
                                    switch (e.label) {
                                        case 0:
                                            return [4, ej.post({
                                                url: eg.urls.generate,
                                                withCredentials: !0
                                            }, {})];
                                        case 1:
                                            return [2, e.sent().data]
                                    }
                                })
                            })().then(function(e) {
                                var t;
                                r.current = e, nB.renderChallenge({
                                    containerId: "2sv-popup-container",
                                    userId: null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id,
                                    challengeId: e,
                                    actionType: nB.ActionType.ItemTrade,
                                    renderInline: !1,
                                    shouldShowRememberDeviceCheckbox: !1,
                                    onChallengeCompleted: s,
                                    onChallengeInvalidated: function() {
                                        a.current < 3 && c(), a.current += 1
                                    },
                                    onModalChallengeAbandoned: function() {
                                        var e;
                                        (null != (e = i.current.onChallengeAbandoned) ? e : o)()
                                    }
                                })
                            }).catch(l)
                        };
                    return {
                        start: function() {
                            a.current = 0, c()
                        }
                    }
                },
                nq = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                nX = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                nY = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        a = e.className,
                        i = tU(e, ["variant", "size", "isCircular", "className"]);
                    return er().createElement("button", ew({
                        type: "button",
                        className: tW("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", tV, nX[t], nq[n], r && "radius-circle", a)
                    }, i), er().createElement(tB, null), er().createElement(nf, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function nG(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    a = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === a || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function nQ(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return en.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return en.useMemo(function() {
                                return ex({}, "__scope".concat(e), eS(ew({}, n), ex({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var a = en.createContext(r),
                        i = n.length;
                    n = eN(n).concat([r]);
                    var o = function(t) {
                        var n, r = t.scope,
                            o = t.children,
                            l = tU(t, ["scope", "children"]),
                            s = (null == r || null == (n = r[e]) ? void 0 : n[i]) || a,
                            c = en.useMemo(function() {
                                return l
                            }, Object.values(l));
                        return (0, X.jsx)(s.Provider, {
                            value: c,
                            children: o
                        })
                    };
                    return o.displayName = t + "Provider", [o, function(n, o) {
                        var l, s = (null == o || null == (l = o[e]) ? void 0 : l[i]) || a,
                            c = en.useContext(s);
                        if (c) return c;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, n$.apply(void 0, [r].concat(eN(t)))]
            }

            function n$() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var a = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                a = n.scopeName;
                            return ew({}, e, r(t)["__scope".concat(a)])
                        }, {});
                        return en.useMemo(function() {
                            return ex({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return a.scopeName = r.scopeName, a
            }
            var nZ = (null == (B = globalThis) ? void 0 : B.document) ? en.useLayoutEffect : function() {},
                nJ = en[" useId ".trim().toString()] || function() {},
                n0 = 0;

            function n1(e) {
                var t = et(en.useState(nJ()), 2),
                    n = t[0],
                    r = t[1];
                return nZ(function() {
                    e || r(function(e) {
                        return null != e ? e : String(n0++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function n2(e) {
                var t = en.useRef(e);
                return en.useEffect(function() {
                    t.current = e
                }), en.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), a = 0; a < n; a++) r[a] = arguments[a];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eN(r)))
                    }
                }, [])
            }

            function n4(e) {
                var t, n, r, a, i, o, l, s = e.prop,
                    c = e.defaultProp,
                    u = e.onChange,
                    d = void 0 === u ? function() {} : u,
                    f = et((n = (t = {
                        defaultProp: c,
                        onChange: d
                    }).defaultProp, r = t.onChange, i = et(a = en.useState(n), 1)[0], o = en.useRef(i), l = n2(r), en.useEffect(function() {
                        o.current !== i && (l(i), o.current = i)
                    }, [i, o, l]), a), 2),
                    m = f[0],
                    p = f[1],
                    v = void 0 !== s,
                    h = v ? s : m,
                    g = n2(d);
                return [h, en.useCallback(function(e) {
                    if (v) {
                        var t = "function" == typeof e ? e(s) : e;
                        t !== s && g(t)
                    } else p(e)
                }, [v, s, p, g])]
            }
            var n5 = window.RadixUI["react-dismissable-layer"],
                n3 = window.RadixUI["react-focus-scope"],
                n6 = window.ReactDOM,
                n7 = n.n(n6);

            function n8(e) {
                var t, n, r = (t = e, (n = en.forwardRef(function(e, t) {
                        var n = e.children,
                            r = tU(e, ["children"]);
                        if (en.isValidElement(n)) {
                            var a, i, o, l, s, c = (s = (l = null == (i = Object.getOwnPropertyDescriptor((a = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? a.ref : (s = (l = null == (o = Object.getOwnPropertyDescriptor(a, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? a.props.ref : a.props.ref || a.ref,
                                u = function(e, t) {
                                    var n = ew({}, t);
                                    for (var r in t) ! function(r) {
                                        var a = e[r],
                                            i = t[r];
                                        /^on[A-Z]/.test(r) ? a && i ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            i.apply(void 0, eN(t)), a.apply(void 0, eN(t))
                                        } : a && (n[r] = a) : "style" === r ? n[r] = ew({}, a, i) : "className" === r && (n[r] = [a, i].filter(Boolean).join(" "))
                                    }(r);
                                    return ew({}, e, n)
                                }(r, n.props);
                            return n.type !== en.Fragment && (u.ref = t ? tX(t, c) : c), en.cloneElement(n, u)
                        }
                        return en.Children.count(n) > 1 ? en.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    a = en.forwardRef(function(e, t) {
                        var n = e.children,
                            a = tU(e, ["children"]),
                            i = en.Children.toArray(n),
                            o = i.find(re);
                        if (o) {
                            var l = o.props.children,
                                s = i.map(function(e) {
                                    return e !== o ? e : en.Children.count(l) > 1 ? en.Children.only(null) : en.isValidElement(l) ? l.props.children : null
                                });
                            return (0, X.jsx)(r, eS(ew({}, a), {
                                ref: t,
                                children: en.isValidElement(l) ? en.cloneElement(l, void 0, s) : null
                            }))
                        }
                        return (0, X.jsx)(r, eS(ew({}, a), {
                            ref: t,
                            children: n
                        }))
                    });
                return a.displayName = "".concat(e, ".Slot"), a
            }
            var n9 = Symbol("radix.slottable");

            function re(e) {
                return en.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === n9
            }
            var rt = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = n8("Primitive.".concat(t)),
                        r = en.forwardRef(function(e, r) {
                            var a = e.asChild,
                                i = tU(e, ["asChild"]),
                                o = a ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, X.jsx)(o, eS(ew({}, i), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), eS(ew({}, e), ex({}, t, r))
                }, {}),
                rn = en.forwardRef(function(e, t) {
                    var n, r, a = e.container,
                        i = tU(e, ["container"]),
                        o = et(en.useState(!1), 2),
                        l = o[0],
                        s = o[1];
                    nZ(function() {
                        return s(!0)
                    }, []);
                    var c = a || l && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return c ? n7().createPortal((0, X.jsx)(rt.div, eS(ew({}, i), {
                        ref: t
                    })), c) : null
                });
            rn.displayName = "Portal";
            var rr = function(e) {
                var t, n, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b = e.present,
                    y = e.children,
                    x = (t = b, i = (a = et(en.useState(), 2))[0], o = a[1], l = en.useRef({}), s = en.useRef(t), c = en.useRef("none"), d = (u = et((n = t ? "mounted" : "unmounted", r = {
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
                    }, en.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], en.useEffect(function() {
                        var e = ra(l.current);
                        c.current = "mounted" === d ? e : "none"
                    }, [d]), nZ(function() {
                        var e = l.current,
                            n = s.current;
                        if (n !== t) {
                            var r = c.current,
                                a = ra(e);
                            t ? f("MOUNT") : "none" === a || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== a ? f("ANIMATION_OUT") : f("UNMOUNT"), s.current = t
                        }
                    }, [t, f]), nZ(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = ra(l.current).includes(e.animationName);
                                    if (e.target === i && r && (f("ANIMATION_END"), !s.current)) {
                                        var a = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = a)
                                        })
                                    }
                                },
                                a = function(e) {
                                    e.target === i && (c.current = ra(l.current))
                                };
                            return i.addEventListener("animationstart", a), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", a), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [i, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: en.useCallback(function(e) {
                            e && (l.current = getComputedStyle(e)), o(e)
                        }, [])
                    }),
                    w = "function" == typeof y ? y({
                        present: x.isPresent
                    }) : en.Children.only(y),
                    S = tY(x.ref, (g = (h = null == (p = Object.getOwnPropertyDescriptor((m = w).props, "ref")) ? void 0 : p.get) && "isReactWarning" in h && h.isReactWarning) ? m.ref : (g = (h = null == (v = Object.getOwnPropertyDescriptor(m, "ref")) ? void 0 : v.get) && "isReactWarning" in h && h.isReactWarning) ? m.props.ref : m.props.ref || m.ref);
                return "function" == typeof y || x.isPresent ? en.cloneElement(w, {
                    ref: S
                }) : null
            };

            function ra(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            rr.displayName = "Presence";
            var ri = window.RadixUI["react-focus-guards"],
                ro = function() {
                    return (ro = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var a in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, a) && (e[a] = t[a]);
                        return e
                    }).apply(this, arguments)
                };

            function rl(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var a = 0, r = Object.getOwnPropertySymbols(e); a < r.length; a++) 0 > t.indexOf(r[a]) && Object.prototype.propertyIsEnumerable.call(e, r[a]) && (n[r[a]] = e[r[a]]);
                return n
            }
            var rs = "right-scroll-bar-position",
                rc = "width-before-scroll-bar";

            function ru(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var rd = "u" > typeof window ? en.useLayoutEffect : en.useEffect,
                rf = new WeakMap,
                rm = (void 0 === a && (a = {}), (void 0 === i && (i = function(e) {
                    return e
                }), o = [], l = !1, s = {
                    read: function() {
                        if (l) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return o.length ? o[o.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = i(e, l);
                        return o.push(t),
                            function() {
                                o = o.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (l = !0; o.length;) {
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
                        l = !0;
                        var t = [];
                        if (o.length) {
                            var n = o;
                            o = [], n.forEach(e), t = o
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            a = function() {
                                return Promise.resolve().then(r)
                            };
                        a(), o = {
                            push: function(e) {
                                t.push(e), a()
                            },
                            filter: function(e) {
                                return t = t.filter(e), o
                            }
                        }
                    }
                }).options = ro({
                    async: !0,
                    ssr: !1
                }, a), s),
                rp = function() {},
                rv = en.forwardRef(function(e, t) {
                    var n, r, a, i, o = en.useRef(null),
                        l = en.useState({
                            onScrollCapture: rp,
                            onWheelCapture: rp,
                            onTouchMoveCapture: rp
                        }),
                        s = l[0],
                        c = l[1],
                        u = e.forwardProps,
                        d = e.children,
                        f = e.className,
                        m = e.removeScrollBar,
                        p = e.enabled,
                        v = e.shards,
                        h = e.sideCar,
                        g = e.noRelative,
                        b = e.noIsolation,
                        y = e.inert,
                        x = e.allowPinchZoom,
                        w = e.as,
                        S = e.gapMode,
                        C = rl(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        N = (n = [o, t], r = function(e) {
                            return n.forEach(function(t) {
                                return ru(t, e)
                            })
                        }, (a = (0, en.useState)(function() {
                            return {
                                value: null,
                                callback: r,
                                facade: {
                                    get current() {
                                        return a.value
                                    },
                                    set current(value) {
                                        var e = a.value;
                                        e !== value && (a.value = value, a.callback(value, e))
                                    }
                                }
                            }
                        })[0]).callback = r, i = a.facade, rd(function() {
                            var e = rf.get(i);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    a = i.current;
                                t.forEach(function(e) {
                                    r.has(e) || ru(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || ru(e, a)
                                })
                            }
                            rf.set(i, n)
                        }, [n]), i),
                        E = ro(ro({}, C), s);
                    return en.createElement(en.Fragment, null, p && en.createElement(h, {
                        sideCar: rm,
                        removeScrollBar: m,
                        shards: v,
                        noRelative: g,
                        noIsolation: b,
                        inert: y,
                        setCallbacks: c,
                        allowPinchZoom: !!x,
                        lockRef: o,
                        gapMode: S
                    }), u ? en.cloneElement(en.Children.only(d), ro(ro({}, E), {
                        ref: N
                    })) : en.createElement(void 0 === w ? "div" : w, ro({}, E, {
                        className: f,
                        ref: N
                    }), d))
                });
            rv.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, rv.classNames = {
                fullWidth: rc,
                zeroRight: rs
            };
            var rh = function(e) {
                var t = e.sideCar,
                    n = rl(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return en.createElement(r, ro({}, n))
            };
            rh.isSideCarExport = !0;
            var rg = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = K || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var a, i;
                                (a = t).styleSheet ? a.styleSheet.cssText = r : a.appendChild(document.createTextNode(r)), i = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(i)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                rb = function() {
                    var e = rg();
                    return function(t, n) {
                        en.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                ry = function() {
                    var e = rb();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                rx = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                rw = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                rS = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        a = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [rw(n), rw(r), rw(a)]
                },
                rC = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return rx;
                    var t = rS(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                rN = ry(),
                rE = "data-scroll-locked",
                rT = function(e, t, n, r) {
                    var a = e.left,
                        i = e.top,
                        o = e.right,
                        l = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(l, "px ").concat(r, ";\n  }\n  body[").concat(rE, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(a, "px;\n    padding-top: ").concat(i, "px;\n    padding-right: ").concat(o, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(l, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(l, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(rs, " {\n    right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(rc, " {\n    margin-right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(rs, " .").concat(rs, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(rc, " .").concat(rc, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(rE, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(l, "px;\n  }\n")
                },
                rR = function() {
                    var e = parseInt(document.body.getAttribute(rE) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                rj = function() {
                    en.useEffect(function() {
                        return document.body.setAttribute(rE, (rR() + 1).toString()),
                            function() {
                                var e = rR() - 1;
                                e <= 0 ? document.body.removeAttribute(rE) : document.body.setAttribute(rE, e.toString())
                            }
                    }, [])
                },
                rk = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        a = void 0 === r ? "margin" : r;
                    rj();
                    var i = en.useMemo(function() {
                        return rC(a)
                    }, [a]);
                    return en.createElement(rN, {
                        styles: rT(i, !t, a, n ? "" : "!important")
                    })
                },
                rA = !1;
            if ("u" > typeof window) try {
                var rL = Object.defineProperty({}, "passive", {
                    get: function() {
                        return rA = !0, !0
                    }
                });
                window.addEventListener("test", rL, rL), window.removeEventListener("test", rL, rL)
            } catch (e) {
                rA = !1
            }
            var rP = !!rA && {
                    passive: !1
                },
                rO = function(e, t) {
                    if (!tD(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                rM = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && tD(r, ShadowRoot) && (r = r.host), rI(e, r)) {
                            var a = rD(e, r);
                            if (a[1] > a[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                rI = function(e, t) {
                    return "v" === e ? rO(t, "overflowY") : rO(t, "overflowX")
                },
                rD = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                r_ = function(e, t, n, r, a) {
                    var i, o = (i = window.getComputedStyle(t).direction, "h" === e && "rtl" === i ? -1 : 1),
                        l = o * r,
                        s = n.target,
                        c = t.contains(s),
                        u = !1,
                        d = l > 0,
                        f = 0,
                        m = 0;
                    do {
                        if (!s) break;
                        var p = rD(e, s),
                            v = p[0],
                            h = p[1] - p[2] - o * v;
                        (v || h) && rI(e, s) && (f += h, m += v);
                        var g = s.parentNode;
                        s = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!c && s !== document.body || c && (t.contains(s) || t === s));
                    return d && (a && 1 > Math.abs(f) || !a && l > f) ? u = !0 : !d && (a && 1 > Math.abs(m) || !a && -l > m) && (u = !0), u
                },
                rF = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                rz = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                rU = function(e) {
                    return e && "current" in e ? e.current : e
                },
                rH = 0,
                rW = [],
                rV = (c = function(e) {
                    var t = en.useRef([]),
                        n = en.useRef([0, 0]),
                        r = en.useRef(),
                        a = en.useState(rH++)[0],
                        i = en.useState(ry)[0],
                        o = en.useRef(e);
                    en.useEffect(function() {
                        o.current = e
                    }, [e]), en.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(a));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, a = 0, i = t.length; a < i; a++) !r && a in t || (r || (r = Array.prototype.slice.call(t, 0, a)), r[a] = t[a]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(rU), !0).filter(Boolean);
                            return t.forEach(function(e) {
                                    return e.classList.add("allow-interactivity-".concat(a))
                                }),
                                function() {
                                    document.body.classList.remove("block-interactivity-".concat(a)), t.forEach(function(e) {
                                        return e.classList.remove("allow-interactivity-".concat(a))
                                    })
                                }
                        }
                    }, [e.inert, e.lockRef.current, e.shards]);
                    var l = en.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !o.current.allowPinchZoom;
                            var a, i = rF(e),
                                l = n.current,
                                s = "deltaX" in e ? e.deltaX : l[0] - i[0],
                                c = "deltaY" in e ? e.deltaY : l[1] - i[1],
                                u = e.target,
                                d = Math.abs(s) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === u.type) return !1;
                            var f = rM(d, u);
                            if (!f) return !0;
                            if (f ? a = d : (a = "v" === d ? "h" : "v", f = rM(d, u)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (s || c) && (r.current = a), !a) return !0;
                            var m = r.current || a;
                            return r_(m, t, e, "h" === m ? s : c, !0)
                        }, []),
                        s = en.useCallback(function(e) {
                            if (rW.length && rW[rW.length - 1] === i) {
                                var n = "deltaY" in e ? rz(e) : rF(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var a = (o.current.shards || []).map(rU).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (a.length > 0 ? l(e, a[0]) : !o.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = en.useCallback(function(e, n, r, a) {
                            var i = {
                                name: e,
                                delta: n,
                                target: r,
                                should: a,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) tD(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(i), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== i
                                })
                            }, 1)
                        }, []),
                        u = en.useCallback(function(e) {
                            n.current = rF(e), r.current = void 0
                        }, []),
                        d = en.useCallback(function(t) {
                            c(t.type, rz(t), t.target, l(t, e.lockRef.current))
                        }, []),
                        f = en.useCallback(function(t) {
                            c(t.type, rF(t), t.target, l(t, e.lockRef.current))
                        }, []);
                    en.useEffect(function() {
                        return rW.push(i), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", s, rP), document.addEventListener("touchmove", s, rP), document.addEventListener("touchstart", u, rP),
                            function() {
                                rW = rW.filter(function(e) {
                                    return e !== i
                                }), document.removeEventListener("wheel", s, rP), document.removeEventListener("touchmove", s, rP), document.removeEventListener("touchstart", u, rP)
                            }
                    }, []);
                    var m = e.removeScrollBar,
                        p = e.inert;
                    return en.createElement(en.Fragment, null, p ? en.createElement(i, {
                        styles: "\n  .block-interactivity-".concat(a, " {pointer-events: none;}\n  .allow-interactivity-").concat(a, " {pointer-events: all;}\n")
                    }) : null, m ? en.createElement(rk, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, rm.useMedium(c), rh),
                rB = en.forwardRef(function(e, t) {
                    return en.createElement(rv, ro({}, e, {
                        ref: t,
                        sideCar: rV
                    }))
                });
            rB.classNames = rv.classNames;
            var rK = new WeakMap,
                rq = new WeakMap,
                rX = {},
                rY = 0,
                rG = function(e) {
                    return e && (e.host || rG(e.parentNode))
                },
                rQ = function(e, t, n, r) {
                    var a = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = rG(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    rX[n] || (rX[n] = new WeakMap);
                    var i = rX[n],
                        o = [],
                        l = new Set,
                        s = new Set(a),
                        c = function(e) {
                            !e || l.has(e) || (l.add(e), c(e.parentNode))
                        };
                    a.forEach(c);
                    var u = function(e) {
                        !e || s.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (l.has(e)) u(e);
                            else try {
                                var t = e.getAttribute(r),
                                    a = null !== t && "false" !== t,
                                    s = (rK.get(e) || 0) + 1,
                                    c = (i.get(e) || 0) + 1;
                                rK.set(e, s), i.set(e, c), o.push(e), 1 === s && a && rq.set(e, !0), 1 === c && e.setAttribute(n, "true"), a || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return u(t), l.clear(), rY++,
                        function() {
                            o.forEach(function(e) {
                                var t = rK.get(e) - 1,
                                    a = i.get(e) - 1;
                                rK.set(e, t), i.set(e, a), t || (rq.has(e) || e.removeAttribute(r), rq.delete(e)), a || e.removeAttribute(n)
                            }), --rY || (rK = new WeakMap, rK = new WeakMap, rq = new WeakMap, rX = {})
                        }
                },
                r$ = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        a = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return a ? (r.push.apply(r, Array.from(a.querySelectorAll("[aria-live], script"))), rQ(r, a, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                rZ = "Dialog",
                rJ = et(nQ(rZ), 2),
                r0 = rJ[0];
            rJ[1];
            var r1 = et(r0(rZ), 2),
                r2 = r1[0],
                r4 = r1[1],
                r5 = function(e) {
                    var t = e.__scopeDialog,
                        n = e.children,
                        r = e.open,
                        a = e.defaultOpen,
                        i = e.onOpenChange,
                        o = e.modal,
                        l = en.useRef(null),
                        s = en.useRef(null),
                        c = et(n4({
                            prop: r,
                            defaultProp: a,
                            onChange: i
                        }), 2),
                        u = c[0],
                        d = c[1];
                    return (0, X.jsx)(r2, {
                        scope: t,
                        triggerRef: l,
                        contentRef: s,
                        contentId: n1(),
                        titleId: n1(),
                        descriptionId: n1(),
                        open: void 0 !== u && u,
                        onOpenChange: d,
                        onOpenToggle: en.useCallback(function() {
                            return d(function(e) {
                                return !e
                            })
                        }, [d]),
                        modal: void 0 === o || o,
                        children: n
                    })
                };
            r5.displayName = rZ;
            var r3 = "DialogTrigger";
            en.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = tU(e, ["__scopeDialog"]),
                    a = r4(r3, n),
                    i = tY(t, a.triggerRef);
                return (0, X.jsx)(rt.button, eS(ew({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": a.open,
                    "aria-controls": a.contentId,
                    "data-state": ah(a.open)
                }, r), {
                    ref: i,
                    onClick: nG(e.onClick, a.onOpenToggle)
                }))
            }).displayName = r3;
            var r6 = "DialogPortal",
                r7 = et(r0(r6, {
                    forceMount: void 0
                }), 2),
                r8 = r7[0],
                r9 = r7[1],
                ae = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        a = e.container,
                        i = r4(r6, t);
                    return (0, X.jsx)(r8, {
                        scope: t,
                        forceMount: n,
                        children: en.Children.map(r, function(e) {
                            return (0, X.jsx)(rr, {
                                present: n || i.open,
                                children: (0, X.jsx)(rn, {
                                    asChild: !0,
                                    container: a,
                                    children: e
                                })
                            })
                        })
                    })
                };
            ae.displayName = r6;
            var at = "DialogOverlay",
                an = en.forwardRef(function(e, t) {
                    var n = r9(at, e.__scopeDialog),
                        r = e.forceMount,
                        a = void 0 === r ? n.forceMount : r,
                        i = tU(e, ["forceMount"]),
                        o = r4(at, e.__scopeDialog);
                    return o.modal ? (0, X.jsx)(rr, {
                        present: a || o.open,
                        children: (0, X.jsx)(aa, eS(ew({}, i), {
                            ref: t
                        }))
                    }) : null
                });
            an.displayName = at;
            var ar = n8("DialogOverlay.RemoveScroll"),
                aa = en.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tU(e, ["__scopeDialog"]),
                        a = r4(at, n);
                    return (0, X.jsx)(rB, {
                        as: ar,
                        allowPinchZoom: !0,
                        shards: [a.contentRef],
                        children: (0, X.jsx)(rt.div, eS(ew({
                            "data-state": ah(a.open)
                        }, r), {
                            ref: t,
                            style: ew({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                ai = "DialogContent",
                ao = en.forwardRef(function(e, t) {
                    var n = r9(ai, e.__scopeDialog),
                        r = e.forceMount,
                        a = void 0 === r ? n.forceMount : r,
                        i = tU(e, ["forceMount"]),
                        o = r4(ai, e.__scopeDialog);
                    return (0, X.jsx)(rr, {
                        present: a || o.open,
                        children: o.modal ? (0, X.jsx)(al, eS(ew({}, i), {
                            ref: t
                        })) : (0, X.jsx)(as, eS(ew({}, i), {
                            ref: t
                        }))
                    })
                });
            ao.displayName = ai;
            var al = en.forwardRef(function(e, t) {
                    var n = r4(ai, e.__scopeDialog),
                        r = en.useRef(null),
                        a = tY(t, n.contentRef, r);
                    return en.useEffect(function() {
                        var e = r.current;
                        if (e) return r$(e)
                    }, []), (0, X.jsx)(ac, eS(ew({}, e), {
                        ref: a,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: nG(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: nG(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: nG(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                as = en.forwardRef(function(e, t) {
                    var n = r4(ai, e.__scopeDialog),
                        r = en.useRef(!1),
                        a = en.useRef(!1);
                    return (0, X.jsx)(ac, eS(ew({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var i, o;
                            null == (i = e.onCloseAutoFocus) || i.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, a.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (i = e.onInteractOutside) || i.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (a.current = !0));
                            var i, o, l = t.target;
                            (null == (o = n.triggerRef.current) ? void 0 : o.contains(l)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && a.current && t.preventDefault()
                        }
                    }))
                }),
                ac = en.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        a = e.onOpenAutoFocus,
                        i = e.onCloseAutoFocus,
                        o = tU(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        l = r4(ai, n),
                        s = en.useRef(null),
                        c = tY(t, s);
                    return (0, ri.useFocusGuards)(), (0, X.jsxs)(X.Fragment, {
                        children: [(0, X.jsx)(n3.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: a,
                            onUnmountAutoFocus: i,
                            children: (0, X.jsx)(n5.DismissableLayer, eS(ew({
                                role: "dialog",
                                id: l.contentId,
                                "aria-describedby": l.descriptionId,
                                "aria-labelledby": l.titleId,
                                "data-state": ah(l.open)
                            }, o), {
                                ref: c,
                                onDismiss: function() {
                                    return l.onOpenChange(!1)
                                }
                            }))
                        }), (0, X.jsxs)(X.Fragment, {
                            children: [(0, X.jsx)(ax, {
                                titleId: l.titleId
                            }), (0, X.jsx)(aw, {
                                contentRef: s,
                                descriptionId: l.descriptionId
                            })]
                        })]
                    })
                }),
                au = "DialogTitle",
                ad = en.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tU(e, ["__scopeDialog"]),
                        a = r4(au, n);
                    return (0, X.jsx)(rt.h2, eS(ew({
                        id: a.titleId
                    }, r), {
                        ref: t
                    }))
                });
            ad.displayName = au;
            var af = "DialogDescription",
                am = en.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tU(e, ["__scopeDialog"]),
                        a = r4(af, n);
                    return (0, X.jsx)(rt.p, eS(ew({
                        id: a.descriptionId
                    }, r), {
                        ref: t
                    }))
                });
            am.displayName = af;
            var ap = "DialogClose",
                av = en.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tU(e, ["__scopeDialog"]),
                        a = r4(ap, n);
                    return (0, X.jsx)(rt.button, eS(ew({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: nG(e.onClick, function() {
                            return a.onOpenChange(!1)
                        })
                    }))
                });

            function ah(e) {
                return e ? "open" : "closed"
            }
            av.displayName = ap;
            var ag = "DialogTitleWarning",
                ab = et((u = {
                    contentName: ai,
                    titleName: au,
                    docsSlug: "dialog"
                }, d = en.createContext(u), (f = function(e) {
                    var t = e.children,
                        n = tU(e, ["children"]),
                        r = en.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, X.jsx)(d.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = ag + "Provider", [f, function(e) {
                    var t = en.useContext(d);
                    if (t) return t;
                    if (void 0 !== u) return u;
                    throw Error("`".concat(e, "` must be used within `").concat(ag, "`"))
                }]), 2),
                ay = (ab[0], ab[1]),
                ax = function(e) {
                    var t = e.titleId,
                        n = ay(ag),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return en.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                aw = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = ay("DialogDescriptionWarning"),
                        a = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return en.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(a))
                    }, [a, t, n]), null
                };

            function aS(e) {
                var t, n, r = (t = e, (n = en.forwardRef(function(e, t) {
                        var n = e.children,
                            r = tU(e, ["children"]);
                        if (en.isValidElement(n)) {
                            var a, i, o, l, s, c = (s = (l = null == (i = Object.getOwnPropertyDescriptor((a = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? a.ref : (s = (l = null == (o = Object.getOwnPropertyDescriptor(a, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? a.props.ref : a.props.ref || a.ref,
                                u = function(e, t) {
                                    var n = ew({}, t);
                                    for (var r in t) ! function(r) {
                                        var a = e[r],
                                            i = t[r];
                                        /^on[A-Z]/.test(r) ? a && i ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            var r = i.apply(void 0, eN(t));
                                            return a.apply(void 0, eN(t)), r
                                        } : a && (n[r] = a) : "style" === r ? n[r] = ew({}, a, i) : "className" === r && (n[r] = [a, i].filter(Boolean).join(" "))
                                    }(r);
                                    return ew({}, e, n)
                                }(r, n.props);
                            return n.type !== en.Fragment && (u.ref = t ? tX(t, c) : c), en.cloneElement(n, u)
                        }
                        return en.Children.count(n) > 1 ? en.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    a = en.forwardRef(function(e, t) {
                        var n = e.children,
                            a = tU(e, ["children"]),
                            i = en.Children.toArray(n),
                            o = i.find(aN);
                        if (o) {
                            var l = o.props.children,
                                s = i.map(function(e) {
                                    return e !== o ? e : en.Children.count(l) > 1 ? en.Children.only(null) : en.isValidElement(l) ? l.props.children : null
                                });
                            return (0, X.jsx)(r, eS(ew({}, a), {
                                ref: t,
                                children: en.isValidElement(l) ? en.cloneElement(l, void 0, s) : null
                            }))
                        }
                        return (0, X.jsx)(r, eS(ew({}, a), {
                            ref: t,
                            children: n
                        }))
                    });
                return a.displayName = "".concat(e, ".Slot"), a
            }
            var aC = Symbol("radix.slottable");

            function aN(e) {
                return en.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === aC
            }
            var aE = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = aS("Primitive.".concat(t)),
                        r = en.forwardRef(function(e, r) {
                            var a = e.asChild,
                                i = tU(e, ["asChild"]),
                                o = a ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, X.jsx)(o, eS(ew({}, i), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), eS(ew({}, e), ex({}, t, r))
                }, {}),
                aT = Object.freeze({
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
                aR = en.forwardRef(function(e, t) {
                    return (0, X.jsx)(aE.span, eS(ew({}, e), {
                        ref: t,
                        style: ew({}, aT, e.style)
                    }))
                });
            aR.displayName = "VisuallyHidden";
            var aj = (0, en.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                ak = function() {
                    var e = (0, en.useContext)(aj);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                aA = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                aL = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                aP = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                aO = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        a = e.size,
                        i = e.type,
                        o = void 0 === i ? "Default" : i,
                        l = e.isModal,
                        s = e.hasCloseAffordance,
                        c = e.closeLabel,
                        u = e.hasMarginTop,
                        d = void 0 === u || u,
                        f = e.hasMarginBottom,
                        m = void 0 === f || f,
                        p = e.hasDescription,
                        v = void 0 !== p && p,
                        h = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== h && h,
                        b = (0, en.useMemo)(function() {
                            return {
                                size: a,
                                isModal: l,
                                type: o,
                                hasCloseAffordance: s,
                                closeLabel: c,
                                hasMarginTop: d,
                                hasMarginBottom: m,
                                hasDescription: v
                            }
                        }, [a, l, o, s, c, d, m, v]);
                    return (0, en.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), er().createElement(aj.Provider, {
                        value: b
                    }, er().createElement(r5, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            aO.displayName = "Dialog";
            var aM = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    a = e.overlayClassName,
                    i = e.overlayStyle,
                    o = e.onOpenAutoFocus,
                    l = tU(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    s = ak(),
                    c = s.size,
                    u = s.isModal,
                    d = s.hasCloseAffordance,
                    f = s.closeLabel,
                    m = s.hasDescription,
                    p = tW("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", u && "bg-common-backdrop", a),
                    v = tW("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return er().createElement(ae, null, er().createElement(an, {
                    className: p,
                    style: i
                }, er().createElement(ao, ew({
                    className: v,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: o
                }, !m && {
                    "aria-describedby": void 0
                }, l), d && er().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, er().createElement(av, {
                    asChild: !0
                }, er().createElement(nY, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": f
                }))), t)))
            };
            aM.displayName = "DialogContent";
            var aI = function(e) {
                var t = e.children,
                    n = e.className,
                    r = tU(e, ["children", "className"]),
                    a = ak(),
                    i = a.size,
                    o = a.hasMarginTop,
                    l = a.hasMarginBottom,
                    s = tW(aA[i], o && aL[i], l && aP[i], n);
                return er().createElement("div", ew({
                    className: s
                }, r), t)
            };
            aI.displayName = "DialogBody";
            var aD = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    a = tU(e, ["children", "className", "hidden"]),
                    i = er().createElement(ad, ew({
                        className: n
                    }, a), t);
                return r ? er().createElement(aR, null, i) : i
            };
            aD.displayName = "DialogTitle";
            var a_ = function(e) {
                var t = e.children,
                    n = e.className,
                    r = tU(e, ["children", "className"]),
                    a = ak().size,
                    i = tW(aA[a], aP[a], n);
                return er().createElement("div", ew({
                    className: i
                }, r), t)
            };
            a_.displayName = "DialogFooter";
            var aF = function(e) {
                var t = e.open,
                    n = e.title,
                    r = e.body,
                    a = e.footerNote,
                    i = e.actionText,
                    o = e.actionVariant,
                    l = e.neutralText,
                    s = e.showAction,
                    c = e.closeLabel,
                    u = e.onAction,
                    d = e.onCancel;
                return (0, X.jsx)(aO, {
                    open: t,
                    onOpenChange: function(e) {
                        e || d()
                    },
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !0,
                    closeLabel: c,
                    children: (0, X.jsxs)(aM, {
                        style: {
                            width: "100%"
                        },
                        children: [(0, X.jsxs)(aI, {
                            children: [(0, X.jsx)(aD, {
                                children: n
                            }), (0, X.jsx)("div", {
                                className: "text-content-emphasis",
                                children: r
                            })]
                        }), (0, X.jsxs)(a_, {
                            children: [(0, X.jsxs)("div", {
                                className: "flex gap-x-small",
                                children: [(void 0 === s || s) && (0, X.jsx)(nF, {
                                    variant: void 0 === o ? "Emphasis" : o,
                                    size: "Medium",
                                    className: "fill basis-0",
                                    onClick: function() {
                                        null == u || u()
                                    },
                                    children: i
                                }), (0, X.jsx)(nF, {
                                    variant: "Standard",
                                    size: "Medium",
                                    className: "fill basis-0",
                                    onClick: d,
                                    children: l
                                })]
                            }), a && (0, X.jsx)("div", {
                                className: "padding-top-medium",
                                children: a
                            })]
                        })]
                    })
                })
            };

            function az(e) {
                var t = e.className;
                return er().createElement("svg", {
                    xmlns: "http://www.w3.org/2000/svg",
                    width: "13",
                    height: "6",
                    viewBox: "0 0 13 6",
                    fill: "none",
                    className: tW("block", t),
                    style: {
                        marginTop: -1
                    }
                }, er().createElement("path", {
                    d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                    fill: "currentColor"
                }))
            }

            function aU(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    a = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === a || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function aH(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function aW() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = aH(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : aH(t[e], null)
                        }
                    }
                }
            }

            function aV() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return en.useCallback(aW.apply(void 0, eN(t)), t)
            }

            function aB(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return en.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return en.useMemo(function() {
                                return ex({}, "__scope".concat(e), eS(ew({}, n), ex({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var a = en.createContext(r),
                        i = n.length;
                    n = eN(n).concat([r]);
                    var o = function(t) {
                        var n, r = t.scope,
                            o = t.children,
                            l = tU(t, ["scope", "children"]),
                            s = (null == r || null == (n = r[e]) ? void 0 : n[i]) || a,
                            c = en.useMemo(function() {
                                return l
                            }, Object.values(l));
                        return (0, X.jsx)(s.Provider, {
                            value: c,
                            children: o
                        })
                    };
                    return o.displayName = t + "Provider", [o, function(n, o) {
                        var l, s = (null == o || null == (l = o[e]) ? void 0 : l[i]) || a,
                            c = en.useContext(s);
                        if (c) return c;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, aK.apply(void 0, [r].concat(eN(t)))]
            }

            function aK() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var a = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                a = n.scopeName;
                            return ew({}, e, r(t)["__scope".concat(a)])
                        }, {});
                        return en.useMemo(function() {
                            return ex({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return a.scopeName = r.scopeName, a
            }
            var aq = (null == (q = globalThis) ? void 0 : q.document) ? en.useLayoutEffect : function() {},
                aX = en["useId".toString()] || function() {},
                aY = 0,
                aG = ["top", "right", "bottom", "left"],
                aQ = Math.min,
                a$ = Math.max,
                aZ = Math.round,
                aJ = Math.floor,
                a0 = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                a1 = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                a2 = {
                    start: "end",
                    end: "start"
                };

            function a4(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function a5(e) {
                return e.split("-")[0]
            }

            function a3(e) {
                return e.split("-")[1]
            }

            function a6(e) {
                return "x" === e ? "y" : "x"
            }

            function a7(e) {
                return "y" === e ? "height" : "width"
            }
            var a8 = new Set(["top", "bottom"]);

            function a9(e) {
                return a8.has(a5(e)) ? "y" : "x"
            }

            function ie(e) {
                return e.replace(/start|end/g, function(e) {
                    return a2[e]
                })
            }
            var it = ["left", "right"],
                ir = ["right", "left"],
                ia = ["top", "bottom"],
                ii = ["bottom", "top"];

            function io(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return a1[e]
                })
            }

            function il(e) {
                return "number" != typeof e ? ew({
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

            function is(e) {
                var t = e.x,
                    n = e.y,
                    r = e.width,
                    a = e.height;
                return {
                    width: r,
                    height: a,
                    top: n,
                    left: t,
                    right: t + r,
                    bottom: n + a,
                    x: t,
                    y: n
                }
            }

            function ic(e, t, n) {
                var r, a = e.reference,
                    i = e.floating,
                    o = a9(t),
                    l = a6(a9(t)),
                    s = a7(l),
                    c = a5(t),
                    u = "y" === o,
                    d = a.x + a.width / 2 - i.width / 2,
                    f = a.y + a.height / 2 - i.height / 2,
                    m = a[s] / 2 - i[s] / 2;
                switch (c) {
                    case "top":
                        r = {
                            x: d,
                            y: a.y - i.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: d,
                            y: a.y + a.height
                        };
                        break;
                    case "right":
                        r = {
                            x: a.x + a.width,
                            y: f
                        };
                        break;
                    case "left":
                        r = {
                            x: a.x - i.width,
                            y: f
                        };
                        break;
                    default:
                        r = {
                            x: a.x,
                            y: a.y
                        }
                }
                switch (a3(t)) {
                    case "start":
                        r[l] -= m * (n && u ? -1 : 1);
                        break;
                    case "end":
                        r[l] += m * (n && u ? -1 : 1)
                }
                return r
            }

            function iu(e, t) {
                return ey(function() {
                    var n, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j, k, A, L, P;
                    return eT(this, function(O) {
                        switch (O.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, a = e.y, i = e.platform, o = e.rects, l = e.elements, s = e.strategy, d = void 0 === (u = (c = a4(t, e)).boundary) ? "clippingAncestors" : u, m = void 0 === (f = c.rootBoundary) ? "viewport" : f, v = void 0 === (p = c.elementContext) ? "floating" : p, g = void 0 !== (h = c.altBoundary) && h, y = il(void 0 === (b = c.padding) ? 0 : b), x = "floating" === v ? "reference" : "floating", w = l[g ? x : v], C = i.getClippingRect, N = {}, [4, null == i.isElement ? void 0 : i.isElement(w)];
                            case 1:
                                if (!(null == (n = O.sent()) || n)) return [3, 2];
                                return E = w, [3, 5];
                            case 2:
                                if (T = w.contextElement) return [3, 4];
                                return [4, null == i.getDocumentElement ? void 0 : i.getDocumentElement(l.floating)];
                            case 3:
                                T = O.sent(), O.label = 4;
                            case 4:
                                E = T, O.label = 5;
                            case 5:
                                return [4, C.apply(i, [(N.element = E, N.boundary = d, N.rootBoundary = m, N.strategy = s, N)])];
                            case 6:
                                return S = is.apply(void 0, [O.sent()]), R = "floating" === v ? {
                                    x: r,
                                    y: a,
                                    width: o.floating.width,
                                    height: o.floating.height
                                } : o.reference, [4, null == i.getOffsetParent ? void 0 : i.getOffsetParent(l.floating)];
                            case 7:
                                return j = O.sent(), [4, null == i.isElement ? void 0 : i.isElement(j)];
                            case 8:
                                if (!O.sent()) return [3, 10];
                                return [4, null == i.getScale ? void 0 : i.getScale(j)];
                            case 9:
                                return A = O.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                A = {
                                    x: 1,
                                    y: 1
                                }, O.label = 11;
                            case 11:
                                if (k = A, !i.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, i.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: l,
                                    rect: R,
                                    offsetParent: j,
                                    strategy: s
                                })];
                            case 12:
                                return P = O.sent(), [3, 14];
                            case 13:
                                P = R, O.label = 14;
                            case 14:
                                return L = is.apply(void 0, [P]), [2, {
                                    top: (S.top - L.top + y.top) / k.y,
                                    bottom: (L.bottom - S.bottom + y.bottom) / k.y,
                                    left: (S.left - L.left + y.left) / k.x,
                                    right: (L.right - S.right + y.right) / k.x
                                }]
                        }
                    })
                })()
            }

            function id(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function im(e) {
                return aG.some(function(t) {
                    return e[t] >= 0
                })
            }
            var ip = new Set(["left", "top"]);

            function iv() {
                return "u" > typeof window
            }

            function ih(e) {
                return iy(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function ig(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function ib(e) {
                var t;
                return null == (t = (iy(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function iy(e) {
                return !!iv() && (tD(e, Node) || tD(e, ig(e).Node))
            }

            function ix(e) {
                return !!iv() && (tD(e, Element) || tD(e, ig(e).Element))
            }

            function iw(e) {
                return !!iv() && (tD(e, HTMLElement) || tD(e, ig(e).HTMLElement))
            }

            function iS(e) {
                return !(!iv() || "u" < typeof ShadowRoot) && (tD(e, ShadowRoot) || tD(e, ig(e).ShadowRoot))
            }
            var iC = new Set(["inline", "contents"]);

            function iN(e) {
                var t = iI(e),
                    n = t.overflow,
                    r = t.overflowX,
                    a = t.overflowY,
                    i = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + a + r) && !iC.has(i)
            }
            var iE = new Set(["table", "td", "th"]),
                iT = [":popover-open", ":modal"];

            function iR(e) {
                return iT.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var ij = ["transform", "translate", "scale", "rotate", "perspective"],
                ik = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                iA = ["paint", "layout", "strict", "content"];

            function iL(e) {
                var t = iP(),
                    n = ix(e) ? iI(e) : e;
                return ij.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || ik.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || iA.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function iP() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var iO = new Set(["html", "body", "#document"]);

            function iM(e) {
                return iO.has(ih(e))
            }

            function iI(e) {
                return ig(e).getComputedStyle(e)
            }

            function iD(e) {
                return ix(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function i_(e) {
                if ("html" === ih(e)) return e;
                var t = e.assignedSlot || e.parentNode || iS(e) && e.host || ib(e);
                return iS(t) ? t.host : t
            }

            function iF(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, a = function e(t) {
                        var n = i_(t);
                        return iM(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : iw(n) && iN(n) ? n : e(n)
                    }(e),
                    i = a === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    o = ig(a);
                if (i) {
                    var l = iz(o);
                    return t.concat(o, o.visualViewport || [], iN(a) ? a : [], l && n ? iF(l) : [])
                }
                return t.concat(a, iF(a, [], n))
            }

            function iz(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function iU(e) {
                var t = iI(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    a = iw(e),
                    i = a ? e.offsetWidth : n,
                    o = a ? e.offsetHeight : r,
                    l = aZ(n) !== i || aZ(r) !== o;
                return l && (n = i, r = o), {
                    width: n,
                    height: r,
                    $: l
                }
            }

            function iH(e) {
                return ix(e) ? e : e.contextElement
            }

            function iW(e) {
                var t = iH(e);
                if (!iw(t)) return a0(1);
                var n = t.getBoundingClientRect(),
                    r = iU(t),
                    a = r.width,
                    i = r.height,
                    o = r.$,
                    l = (o ? aZ(n.width) : n.width) / a,
                    s = (o ? aZ(n.height) : n.height) / i;
                return l && Number.isFinite(l) || (l = 1), s && Number.isFinite(s) || (s = 1), {
                    x: l,
                    y: s
                }
            }
            var iV = a0(0);

            function iB(e) {
                var t = ig(e);
                return iP() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : iV
            }

            function iK(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var a, i = e.getBoundingClientRect(),
                    o = iH(e),
                    l = a0(1);
                t && (r ? ix(r) && (l = iW(r)) : l = iW(e));
                var s = (void 0 === (a = n) && (a = !1), r && (!a || r === ig(o)) && a) ? iB(o) : a0(0),
                    c = (i.left + s.x) / l.x,
                    u = (i.top + s.y) / l.y,
                    d = i.width / l.x,
                    f = i.height / l.y;
                if (o)
                    for (var m = ig(o), p = r && ix(r) ? ig(r) : r, v = m, h = iz(v); h && r && p !== v;) {
                        var g = iW(h),
                            b = h.getBoundingClientRect(),
                            y = iI(h),
                            x = b.left + (h.clientLeft + parseFloat(y.paddingLeft)) * g.x,
                            w = b.top + (h.clientTop + parseFloat(y.paddingTop)) * g.y;
                        c *= g.x, u *= g.y, d *= g.x, f *= g.y, c += x, u += w, h = iz(v = ig(h))
                    }
                return is({
                    width: d,
                    height: f,
                    x: c,
                    y: u
                })
            }

            function iq(e, t) {
                var n = iD(e).scrollLeft;
                return t ? t.left + n : iK(ib(e)).left + n
            }

            function iX(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - iq(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var iY = new Set(["absolute", "fixed"]);

            function iG(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = ig(e),
                        r = ib(e),
                        a = n.visualViewport,
                        i = r.clientWidth,
                        o = r.clientHeight,
                        l = 0,
                        s = 0;
                    if (a) {
                        i = a.width, o = a.height;
                        var c = iP();
                        (!c || c && "fixed" === t) && (l = a.offsetLeft, s = a.offsetTop)
                    }
                    var u = iq(r);
                    if (u <= 0) {
                        var d = r.ownerDocument,
                            f = d.body,
                            m = getComputedStyle(f),
                            p = "CSS1Compat" === d.compatMode && parseFloat(m.marginLeft) + parseFloat(m.marginRight) || 0,
                            v = Math.abs(r.clientWidth - f.clientWidth - p);
                        v <= 25 && (i -= v)
                    } else u <= 25 && (i += u);
                    return {
                        width: i,
                        height: o,
                        x: l,
                        y: s
                    }
                }(e, n);
                else if ("document" === t) a = ib(e), i = ib(a), o = iD(a), l = a.ownerDocument.body, s = a$(i.scrollWidth, i.clientWidth, l.scrollWidth, l.clientWidth), c = a$(i.scrollHeight, i.clientHeight, l.scrollHeight, l.clientHeight), u = -o.scrollLeft + iq(a), d = -o.scrollTop, "rtl" === iI(l).direction && (u += a$(i.clientWidth, l.clientWidth) - s), r = {
                    width: s,
                    height: c,
                    x: u,
                    y: d
                };
                else if (ix(t)) m = (f = iK(t, !0, "fixed" === n)).top + t.clientTop, p = f.left + t.clientLeft, v = iw(t) ? iW(t) : a0(1), r = {
                    width: t.clientWidth * v.x,
                    height: t.clientHeight * v.y,
                    x: p * v.x,
                    y: m * v.y
                };
                else {
                    var r, a, i, o, l, s, c, u, d, f, m, p, v, h = iB(e);
                    r = {
                        x: t.x - h.x,
                        y: t.y - h.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return is(r)
            }

            function iQ(e, t, n) {
                var r = iw(t),
                    a = ib(t),
                    i = "fixed" === n,
                    o = iK(e, !0, i, t),
                    l = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    s = a0(0);
                if (r || !r && !i)
                    if (("body" !== ih(t) || iN(a)) && (l = iD(t)), r) {
                        var c = iK(t, !0, i, t);
                        s.x = c.x + t.clientLeft, s.y = c.y + t.clientTop
                    } else a && (s.x = iq(a));
                i && !r && a && (s.x = iq(a));
                var u = !a || r || i ? a0(0) : iX(a, l);
                return {
                    x: o.left + l.scrollLeft - s.x - u.x,
                    y: o.top + l.scrollTop - s.y - u.y,
                    width: o.width,
                    height: o.height
                }
            }

            function i$(e) {
                return "static" === iI(e).position
            }

            function iZ(e, t) {
                if (!iw(e) || "fixed" === iI(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return ib(e) === n && (n = n.ownerDocument.body), n
            }

            function iJ(e, t) {
                var n, r = ig(e);
                if (iR(e)) return r;
                if (!iw(e)) {
                    for (var a = i_(e); a && !iM(a);) {
                        if (ix(a) && !i$(a)) return a;
                        a = i_(a)
                    }
                    return r
                }
                for (var i = iZ(e, t); i && (n = i, iE.has(ih(n))) && i$(i);) i = iZ(i, t);
                return i && iM(i) && i$(i) && !iL(i) ? r : i || function(e) {
                    for (var t = i_(e); iw(t) && !iM(t);) {
                        if (iL(t)) return t;
                        if (iR(t)) break;
                        t = i_(t)
                    }
                    return null
                }(e) || r
            }
            var i0 = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        a = "fixed" === e.strategy,
                        i = ib(r),
                        o = !!t && iR(t.floating);
                    if (r === i || o && a) return n;
                    var l = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        s = a0(1),
                        c = a0(0),
                        u = iw(r);
                    if ((u || !u && !a) && (("body" !== ih(r) || iN(i)) && (l = iD(r)), iw(r))) {
                        var d = iK(r);
                        s = iW(r), c.x = d.x + r.clientLeft, c.y = d.y + r.clientTop
                    }
                    var f = !i || u || a ? a0(0) : iX(i, l);
                    return {
                        width: n.width * s.x,
                        height: n.height * s.y,
                        x: n.x * s.x - l.scrollLeft * s.x + c.x + f.x,
                        y: n.y * s.y - l.scrollTop * s.y + c.y + f.y
                    }
                },
                getDocumentElement: ib,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        a = e.strategy,
                        i = eN("clippingAncestors" === n ? iR(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = iF(e, [], !1).filter(function(e) {
                                    return ix(e) && "body" !== ih(e)
                                }), a = null, i = "fixed" === iI(e).position, o = i ? i_(e) : e; ix(o) && !iM(o);) {
                                var l = iI(o),
                                    s = iL(o);
                                s || "fixed" !== l.position || (a = null), (i ? !s && !a : !s && "static" === l.position && !!a && iY.has(a.position) || iN(o) && !s && function e(t, n) {
                                    var r = i_(t);
                                    return !(r === n || !ix(r) || iM(r)) && ("fixed" === iI(r).position || e(r, n))
                                }(e, o)) ? r = r.filter(function(e) {
                                    return e !== o
                                }) : a = l, o = i_(o)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        o = i[0],
                        l = i.reduce(function(e, n) {
                            var r = iG(t, n, a);
                            return e.top = a$(r.top, e.top), e.right = aQ(r.right, e.right), e.bottom = aQ(r.bottom, e.bottom), e.left = a$(r.left, e.left), e
                        }, iG(t, o, a));
                    return {
                        width: l.right - l.left,
                        height: l.bottom - l.top,
                        x: l.left,
                        y: l.top
                    }
                },
                getOffsetParent: iJ,
                getElementRects: function(e) {
                    return ey(function() {
                        var t, n, r, a;
                        return eT(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = this.getOffsetParent || iJ, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = i.sent(), r = {}, a = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = iQ.apply(void 0, a.concat([i.sent(), e.strategy])), r.floating = {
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
                    var t = iU(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: iW,
                isElement: ix,
                isRTL: function(e) {
                    return "rtl" === iI(e).direction
                }
            };

            function i1(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function i2(e, t, n, r) {
                void 0 === r && (r = {});
                var a, i = r.ancestorScroll,
                    o = void 0 === i || i,
                    l = r.ancestorResize,
                    s = void 0 === l || l,
                    c = r.elementResize,
                    u = void 0 === c ? "function" == typeof ResizeObserver : c,
                    d = r.layoutShift,
                    f = void 0 === d ? "function" == typeof IntersectionObserver : d,
                    m = r.animationFrame,
                    p = void 0 !== m && m,
                    v = iH(e),
                    h = o || s ? eN(v ? iF(v) : []).concat(eN(iF(t))) : [];
                h.forEach(function(e) {
                    o && e.addEventListener("scroll", n, {
                        passive: !0
                    }), s && e.addEventListener("resize", n)
                });
                var g = v && f ? function(e, t) {
                        var n, r = null,
                            a = ib(e);

                        function i() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function o(l, s) {
                            void 0 === l && (l = !1), void 0 === s && (s = 1), i();
                            var c = e.getBoundingClientRect(),
                                u = c.left,
                                d = c.top,
                                f = c.width,
                                m = c.height;
                            if (l || t(), f && m) {
                                var p = {
                                        rootMargin: -aJ(d) + "px " + -aJ(a.clientWidth - (u + f)) + "px " + -aJ(a.clientHeight - (d + m)) + "px " + -aJ(u) + "px",
                                        threshold: a$(0, aQ(1, s)) || 1
                                    },
                                    v = !0;
                                try {
                                    r = new IntersectionObserver(h, eS(ew({}, p), {
                                        root: a.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(h, p)
                                }
                                r.observe(e)
                            }

                            function h(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== s) {
                                    if (!v) return o();
                                    r ? o(!1, r) : n = setTimeout(function() {
                                        o(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || i1(c, e.getBoundingClientRect()) || o(), v = !1
                            }
                        }(!0), i
                    }(v, n) : null,
                    b = -1,
                    y = null;
                u && (y = new ResizeObserver(function(e) {
                    var r = et(e, 1)[0];
                    r && r.target === v && y && (y.unobserve(t), cancelAnimationFrame(b), b = requestAnimationFrame(function() {
                        var e;
                        null == (e = y) || e.observe(t)
                    })), n()
                }), v && !p && y.observe(v), y.observe(t));
                var x = p ? iK(e) : null;
                return p && function t() {
                        var r = iK(e);
                        x && !i1(x, r) && n(), x = r, a = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        h.forEach(function(e) {
                            o && e.removeEventListener("scroll", n), s && e.removeEventListener("resize", n)
                        }), null == g || g(), null == (e = y) || e.disconnect(), y = null, p && cancelAnimationFrame(a)
                    }
            }
            var i4 = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return ey(function() {
                                var n, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j, k, A, L, P, O, M, I, D, _, F;
                                return eT(this, function(z) {
                                    switch (z.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, a = t.placement, i = t.rects, o = t.platform, l = t.elements, s = t.middlewareData, u = (c = a4(e, t) || {}).element, f = void 0 === (d = c.padding) ? 0 : d, null == u) return [2, {}];
                                            return m = il(f), p = {
                                                x: n,
                                                y: r
                                            }, h = a7(v = a6(a9(a))), [4, o.getDimensions(u)];
                                        case 1:
                                            return g = z.sent(), y = (b = "y" === v) ? "top" : "left", x = b ? "bottom" : "right", w = b ? "clientHeight" : "clientWidth", S = i.reference[h] + i.reference[v] - p[v] - i.floating[h], C = p[v] - i.reference[v], [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(u)];
                                        case 2:
                                            if (T = !(E = (N = z.sent()) ? N[w] : 0)) return [3, 4];
                                            return [4, null == o.isElement ? void 0 : o.isElement(N)];
                                        case 3:
                                            T = !z.sent(), z.label = 4;
                                        case 4:
                                            return T && (E = l.floating[w] || i.floating[h]), R = S / 2 - C / 2, j = E / 2 - g[h] / 2 - 1, k = aQ(m[y], j), A = aQ(m[x], j), L = k, P = E - g[h] - A, M = a$(L, aQ(O = E / 2 - g[h] / 2 + R, P)), D = (I = !s.arrow && null != a3(a) && O !== M && i.reference[h] / 2 - (O < L ? k : A) - g[h] / 2 < 0) ? O < L ? O - L : O - P : 0, [2, (ex(F = {}, v, p[v] + D), ex(F, "data", ew((ex(_ = {}, v, M), ex(_, "centerOffset", O - M - D), _), I && {
                                                alignmentOffset: D
                                            })), ex(F, "reset", I), F)]
                                    }
                                })
                            })()
                        }
                    }
                },
                i5 = function(e, t, n) {
                    var r, a = new Map,
                        i = ew({
                            platform: i0
                        }, n),
                        o = eS(ew({}, i.platform), {
                            _c: a
                        });
                    return r = eS(ew({}, i), {
                        platform: o
                    }), ey(function() {
                        var n, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j;
                        return eT(this, function(k) {
                            switch (k.label) {
                                case 0:
                                    return a = void 0 === (n = r.placement) ? "bottom" : n, o = void 0 === (i = r.strategy) ? "absolute" : i, s = void 0 === (l = r.middleware) ? [] : l, c = r.platform, u = s.filter(Boolean), [4, null == c.isRTL ? void 0 : c.isRTL(t)];
                                case 1:
                                    return d = k.sent(), [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: o
                                    })];
                                case 2:
                                    p = (m = ic(f = k.sent(), a, d)).x, v = m.y, h = a, g = {}, b = 0, y = 0, k.label = 3;
                                case 3:
                                    if (!(y < u.length)) return [3, 11];
                                    return w = (x = u[y]).name, [4, (0, x.fn)({
                                        x: p,
                                        y: v,
                                        initialPlacement: a,
                                        placement: h,
                                        strategy: o,
                                        middlewareData: g,
                                        rects: f,
                                        platform: c,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (C = (S = k.sent()).x, N = S.y, E = S.data, T = S.reset, p = null != C ? C : p, v = null != N ? N : v, g = eS(ew({}, g), ex({}, w, ew({}, g[w], E))), !(T && b <= 50)) return [3, 10];
                                    if (b++, (void 0 === T ? "undefined" : (0, eE._)(T)) !== "object") return [3, 9];
                                    if (T.placement && (h = T.placement), !T.rects) return [3, 8];
                                    if (!0 !== T.rects) return [3, 6];
                                    return [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: o
                                    })];
                                case 5:
                                    return R = k.sent(), [3, 7];
                                case 6:
                                    R = T.rects, k.label = 7;
                                case 7:
                                    f = R, k.label = 8;
                                case 8:
                                    p = (j = ic(f, h, d)).x, v = j.y, k.label = 9;
                                case 9:
                                    y = -1, k.label = 10;
                                case 10:
                                    return y++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: p,
                                        y: v,
                                        placement: h,
                                        strategy: o,
                                        middlewareData: g
                                    }]
                            }
                        })
                    })()
                },
                i3 = "u" > typeof document ? en.useLayoutEffect : function() {};

            function i6(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : (0, eE._)(e)) !== (void 0 === t ? "undefined" : (0, eE._)(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : (0, eE._)(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!i6(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (a = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, a[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, a, i = a[r];
                        if (("_owner" !== i || !e.$$typeof) && !i6(e[i], t[i])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function i7(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function i8(e, t) {
                var n = i7(e);
                return Math.round(t * n) / n
            }

            function i9(e) {
                var t = en.useRef(e);
                return i3(function() {
                    t.current = e
                }), t
            }

            function oe(e) {
                void 0 === e && (e = {});
                var t = e.placement,
                    n = void 0 === t ? "bottom" : t,
                    r = e.strategy,
                    a = void 0 === r ? "absolute" : r,
                    i = e.middleware,
                    o = void 0 === i ? [] : i,
                    l = e.platform,
                    s = e.elements,
                    c = void 0 === s ? {} : s,
                    u = c.reference,
                    d = c.floating,
                    f = e.transform,
                    m = void 0 === f || f,
                    p = e.whileElementsMounted,
                    v = e.open,
                    h = et(en.useState({
                        x: 0,
                        y: 0,
                        strategy: a,
                        placement: n,
                        middlewareData: {},
                        isPositioned: !1
                    }), 2),
                    g = h[0],
                    b = h[1],
                    y = et(en.useState(o), 2),
                    x = y[0],
                    w = y[1];
                i6(x, o) || w(o);
                var S = et(en.useState(null), 2),
                    C = S[0],
                    N = S[1],
                    E = et(en.useState(null), 2),
                    T = E[0],
                    R = E[1],
                    j = en.useCallback(function(e) {
                        e !== P.current && (P.current = e, N(e))
                    }, []),
                    k = en.useCallback(function(e) {
                        e !== O.current && (O.current = e, R(e))
                    }, []),
                    A = u || C,
                    L = d || T,
                    P = en.useRef(null),
                    O = en.useRef(null),
                    M = en.useRef(g),
                    I = null != p,
                    D = i9(p),
                    _ = i9(l),
                    F = i9(v),
                    z = en.useCallback(function() {
                        if (P.current && O.current) {
                            var e = {
                                placement: n,
                                strategy: a,
                                middleware: x
                            };
                            _.current && (e.platform = _.current), i5(P.current, O.current, e).then(function(e) {
                                var t = eS(ew({}, e), {
                                    isPositioned: !1 !== F.current
                                });
                                U.current && !i6(M.current, t) && (M.current = t, n6.flushSync(function() {
                                    b(t)
                                }))
                            })
                        }
                    }, [x, n, a, _, F]);
                i3(function() {
                    !1 === v && M.current.isPositioned && (M.current.isPositioned = !1, b(function(e) {
                        return eS(ew({}, e), {
                            isPositioned: !1
                        })
                    }))
                }, [v]);
                var U = en.useRef(!1);
                i3(function() {
                    return U.current = !0,
                        function() {
                            U.current = !1
                        }
                }, []), i3(function() {
                    if (A && (P.current = A), L && (O.current = L), A && L) {
                        if (D.current) return D.current(A, L, z);
                        z()
                    }
                }, [A, L, z, D, I]);
                var H = en.useMemo(function() {
                        return {
                            reference: P,
                            floating: O,
                            setReference: j,
                            setFloating: k
                        }
                    }, [j, k]),
                    W = en.useMemo(function() {
                        return {
                            reference: A,
                            floating: L
                        }
                    }, [A, L]),
                    V = en.useMemo(function() {
                        var e = {
                            position: a,
                            left: 0,
                            top: 0
                        };
                        if (!W.floating) return e;
                        var t = i8(W.floating, g.x),
                            n = i8(W.floating, g.y);
                        return m ? ew(eS(ew({}, e), {
                            transform: "translate(" + t + "px, " + n + "px)"
                        }), i7(W.floating) >= 1.5 && {
                            willChange: "transform"
                        }) : {
                            position: a,
                            left: t,
                            top: n
                        }
                    }, [a, m, W.floating, g.x, g.y]);
                return en.useMemo(function() {
                    return eS(ew({}, g), {
                        update: z,
                        refs: H,
                        elements: W,
                        floatingStyles: V
                    })
                }, [g, z, H, W, V])
            }
            var ot = function(e, t) {
                    var n;
                    return eS(ew({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return ey(function() {
                                var t, r, a, i, o, l, s;
                                return eT(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            var u;
                                            return a = e.x, i = e.y, o = e.placement, l = e.middlewareData, [4, (u = n, ey(function() {
                                                var t, n, r, a, i, o, l, s, c, d, f, m, p, v;
                                                return eT(this, function(h) {
                                                    switch (h.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return a = h.sent(), i = a5(t), o = a3(t), l = "y" === a9(t), s = ip.has(i) ? -1 : 1, c = a && l ? -1 : 1, m = (f = "number" == typeof(d = a4(u, e)) ? {
                                                                mainAxis: d,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: d.mainAxis || 0,
                                                                crossAxis: d.crossAxis || 0,
                                                                alignmentAxis: d.alignmentAxis
                                                            }).mainAxis, p = f.crossAxis, v = f.alignmentAxis, o && "number" == typeof v && (p = "end" === o ? -1 * v : v), [2, l ? {
                                                                x: p * c,
                                                                y: m * s
                                                            } : {
                                                                x: m * s,
                                                                y: p * c
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (s = c.sent(), o === (null == (t = l.offset) ? void 0 : t.placement) && null != (r = l.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: a + s.x,
                                                y: i + s.y,
                                                data: eS(ew({}, s), {
                                                    placement: o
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
                on = function(e, t) {
                    var n;
                    return eS(ew({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return ey(function() {
                                var t, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j, k;
                                return eT(this, function(A) {
                                    switch (A.label) {
                                        case 0:
                                            return t = e.x, r = e.y, a = e.placement, l = void 0 === (o = (i = a4(n, e)).mainAxis) || o, c = void 0 !== (s = i.crossAxis) && s, d = void 0 === (u = i.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : u, f = tU(i, ["mainAxis", "crossAxis", "limiter"]), m = {
                                                x: t,
                                                y: r
                                            }, [4, iu(e, f)];
                                        case 1:
                                            return p = A.sent(), g = m[h = a6(v = a9(a5(a)))], b = m[v], l && (y = "y" === h ? "top" : "left", x = "y" === h ? "bottom" : "right", w = g + p[y], S = g - p[x], g = a$(w, aQ(g, S))), c && (C = "y" === v ? "top" : "left", N = "y" === v ? "bottom" : "right", E = b + p[C], T = b - p[N], b = a$(E, aQ(b, T))), j = d.fn(eS(ew({}, e), (ex(R = {}, h, g), ex(R, v, b), R))), [2, eS(ew({}, j), {
                                                data: {
                                                    x: j.x - t,
                                                    y: j.y - r,
                                                    enabled: (ex(k = {}, h, l), ex(k, v, c), k)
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
                or = function(e, t) {
                    var n;
                    return eS(ew({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                a = e.y,
                                i = e.placement,
                                o = e.rects,
                                l = e.middlewareData,
                                s = a4(n, e),
                                c = s.offset,
                                u = s.mainAxis,
                                d = s.crossAxis,
                                f = {
                                    x: r,
                                    y: a
                                },
                                m = a9(i),
                                p = a6(m),
                                v = f[p],
                                h = f[m],
                                g = a4(void 0 === c ? 0 : c, e),
                                b = "number" == typeof g ? {
                                    mainAxis: g,
                                    crossAxis: 0
                                } : ew({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, g);
                            if (void 0 === u || u) {
                                var y = "y" === p ? "height" : "width",
                                    x = o.reference[p] - o.floating[y] + b.mainAxis,
                                    w = o.reference[p] + o.reference[y] - b.mainAxis;
                                v < x ? v = x : v > w && (v = w)
                            }
                            if (void 0 === d || d) {
                                var S, C, N = "y" === p ? "width" : "height",
                                    E = ip.has(a5(i)),
                                    T = o.reference[m] - o.floating[N] + (E && (null == (S = l.offset) ? void 0 : S[m]) || 0) + (E ? 0 : b.crossAxis),
                                    R = o.reference[m] + o.reference[N] + (E ? 0 : (null == (C = l.offset) ? void 0 : C[m]) || 0) - (E ? b.crossAxis : 0);
                                h < T ? h = T : h > R && (h = R)
                            }
                            return ex(t = {}, p, v), ex(t, m, h), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                oa = function(e, t) {
                    var n;
                    return eS(ew({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return ey(function() {
                                var t, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j, k, A, L, P, O, M, I, D, _, F, z, U, H;
                                return eT(this, function(W) {
                                    var V, B, K, q, X, Y, G, Q, $, Z, J, ee, et, en, er;
                                    switch (W.label) {
                                        case 0:
                                            if (a = e.placement, i = e.middlewareData, o = e.rects, l = e.initialPlacement, s = e.platform, c = e.elements, f = void 0 === (d = (u = a4(n, e)).mainAxis) || d, p = void 0 === (m = u.crossAxis) || m, v = u.fallbackPlacements, g = void 0 === (h = u.fallbackStrategy) ? "bestFit" : h, y = void 0 === (b = u.fallbackAxisSideDirection) ? "none" : b, w = void 0 === (x = u.flipAlignment) || x, S = tU(u, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = i.arrow) && t.alignmentOffset) return [2, {}];
                                            return C = a5(a), N = a9(l), E = a5(l) === l, [4, null == s.isRTL ? void 0 : s.isRTL(c.floating)];
                                        case 1:
                                            return T = W.sent(), R = v || (E || !w ? [io(l)] : (B = io(V = l), [ie(V), B, ie(B)])), j = "none" !== y, !v && j && (k = R).push.apply(k, eN((K = l, q = w, X = y, Y = T, G = a3(K), Q = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? ir : it;
                                                        return t ? it : ir;
                                                    case "left":
                                                    case "right":
                                                        return t ? ia : ii;
                                                    default:
                                                        return []
                                                }
                                            }(a5(K), "start" === X, Y), G && (Q = Q.map(function(e) {
                                                return e + "-" + G
                                            }), q && (Q = Q.concat(Q.map(ie)))), Q))), A = [l].concat(eN(R)), [4, iu(e, S)];
                                        case 2:
                                            if (L = W.sent(), P = [], O = (null == (r = i.flip) ? void 0 : r.overflows) || [], f && P.push(L[C]), p && ($ = a, Z = o, void 0 === (J = T) && (J = !1), ee = a3($), en = a7(et = a6(a9($))), er = "x" === et ? ee === (J ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", Z.reference[en] > Z.floating[en] && (er = io(er)), M = [er, io(er)], P.push(L[M[0]], L[M[1]])), O = eN(O).concat([{
                                                    placement: a,
                                                    overflows: P
                                                }]), !P.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((F = A[_ = ((null == (I = i.flip) ? void 0 : I.index) || 0) + 1]) && ("alignment" !== p || N === a9(F) || O.every(function(e) {
                                                        return a9(e.placement) !== N || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: _,
                                                        overflows: O
                                                    },
                                                    reset: {
                                                        placement: F
                                                    }
                                                }];
                                                if (!(z = null == (D = O.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : D.placement)) switch (g) {
                                                    case "bestFit":
                                                        (H = null == (U = O.filter(function(e) {
                                                            if (j) {
                                                                var t = a9(e.placement);
                                                                return t === N || "y" === t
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
                                                        })[0]) ? void 0 : U[0]) && (z = H);
                                                        break;
                                                    case "initialPlacement":
                                                        z = l
                                                }
                                                if (a !== z) return [2, {
                                                    reset: {
                                                        placement: z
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
                oi = function(e, t) {
                    var n;
                    return eS(ew({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return ey(function() {
                                var t, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w, S, C, N, E, T, R, j, k, A, L;
                                return eT(this, function(P) {
                                    switch (P.label) {
                                        case 0:
                                            return a = e.placement, i = e.rects, o = e.platform, l = e.elements, u = void 0 === (c = (s = a4(n, e)).apply) ? function() {} : c, [4, iu(e, tU(s, ["apply"]))];
                                        case 1:
                                            if (d = P.sent(), f = a5(a), m = a3(a), p = "y" === a9(a), h = (v = i.floating).width, g = v.height, "top" !== f && "bottom" !== f) return [3, 3];
                                            return b = f, [4, null == o.isRTL ? void 0 : o.isRTL(l.floating)];
                                        case 2:
                                            return y = m === (P.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            y = f, b = "end" === m ? "top" : "bottom", P.label = 4;
                                        case 4:
                                            return x = g - d.top - d.bottom, w = h - d.left - d.right, S = aQ(g - d[b], x), C = aQ(h - d[y], w), N = !e.middlewareData.shift, E = S, T = C, null != (t = e.middlewareData.shift) && t.enabled.x && (T = w), null != (r = e.middlewareData.shift) && r.enabled.y && (E = x), N && !m && (R = a$(d.left, 0), j = a$(d.right, 0), k = a$(d.top, 0), A = a$(d.bottom, 0), p ? T = h - 2 * (0 !== R || 0 !== j ? R + j : a$(d.left, d.right)) : E = g - 2 * (0 !== k || 0 !== A ? k + A : a$(d.top, d.bottom))), [4, u(eS(ew({}, e), {
                                                availableWidth: T,
                                                availableHeight: E
                                            }))];
                                        case 5:
                                            return P.sent(), [4, o.getDimensions(l.floating)];
                                        case 6:
                                            if (L = P.sent(), h !== L.width || g !== L.height) return [2, {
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
                oo = function(e, t) {
                    var n;
                    return eS(ew({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return ey(function() {
                                var t, r, a, i, o, l, s;
                                return eT(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            switch (t = e.rects, i = void 0 === (a = (r = a4(n, e)).strategy) ? "referenceHidden" : a, o = tU(r, ["strategy"]), i) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, iu(e, eS(ew({}, o), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: l = id(c.sent(), t.reference),
                                                    referenceHidden: im(l)
                                                }
                                            }];
                                        case 3:
                                            return [4, iu(e, eS(ew({}, o), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: s = id(c.sent(), t.floating),
                                                    escaped: im(s)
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
                ol = function(e, t) {
                    return eS(ew({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                a = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? i4({
                                element: r.current,
                                padding: a
                            }).fn(t) : {} : r ? i4({
                                element: r,
                                padding: a
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                os = en.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tU(e, ["children"]),
                        a = en.Children.toArray(n),
                        i = a.find(od);
                    if (i) {
                        var o = i.props.children,
                            l = a.map(function(e) {
                                return e !== i ? e : en.Children.count(o) > 1 ? en.Children.only(null) : en.isValidElement(o) ? o.props.children : null
                            });
                        return (0, X.jsx)(oc, eS(ew({}, r), {
                            ref: t,
                            children: en.isValidElement(o) ? en.cloneElement(o, void 0, l) : null
                        }))
                    }
                    return (0, X.jsx)(oc, eS(ew({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            os.displayName = "Slot";
            var oc = en.forwardRef(function(e, t) {
                var n = e.children,
                    r = tU(e, ["children"]);
                if (en.isValidElement(n)) {
                    var a, i, o, l, s, c = (s = (l = null == (i = Object.getOwnPropertyDescriptor((a = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in l && l.isReactWarning) ? a.ref : (s = (l = null == (o = Object.getOwnPropertyDescriptor(a, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? a.props.ref : a.props.ref || a.ref;
                    return en.cloneElement(n, eS(ew({}, function(e, t) {
                        var n = ew({}, t);
                        for (var r in t) ! function(r) {
                            var a = e[r],
                                i = t[r];
                            /^on[A-Z]/.test(r) ? a && i ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                i.apply(void 0, eN(t)), a.apply(void 0, eN(t))
                            } : a && (n[r] = a) : "style" === r ? n[r] = ew({}, a, i) : "className" === r && (n[r] = [a, i].filter(Boolean).join(" "))
                        }(r);
                        return ew({}, e, n)
                    }(r, n.props)), {
                        ref: t ? aW(t, c) : c
                    }))
                }
                return en.Children.count(n) > 1 ? en.Children.only(null) : null
            });
            oc.displayName = "SlotClone";
            var ou = function(e) {
                var t = e.children;
                return (0, X.jsx)(X.Fragment, {
                    children: t
                })
            };

            function od(e) {
                return en.isValidElement(e) && e.type === ou
            }
            var of = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                var n = en.forwardRef(function(e, n) {
                    var r = e.asChild,
                        a = tU(e, ["asChild"]),
                        i = r ? os : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, X.jsx)(i, eS(ew({}, a), {
                        ref: n
                    }))
                });
                return n.displayName = "Primitive.".concat(t), eS(ew({}, e), ex({}, t, n))
            }, {}), om = en.forwardRef(function(e, t) {
                var n = e.children,
                    r = e.width,
                    a = e.height,
                    i = tU(e, ["children", "width", "height"]);
                return (0, X.jsx)(of.svg, eS(ew({}, i), {
                    ref: t,
                    width: void 0 === r ? 10 : r,
                    height: void 0 === a ? 5 : a,
                    viewBox: "0 0 30 10",
                    preserveAspectRatio: "none",
                    children: e.asChild ? n : (0, X.jsx)("polygon", {
                        points: "0,0 30,0 15,10"
                    })
                }))
            });

            function op(e) {
                var t = en.useRef(e);
                return en.useEffect(function() {
                    t.current = e
                }), en.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), a = 0; a < n; a++) r[a] = arguments[a];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eN(r)))
                    }
                }, [])
            }
            om.displayName = "Arrow";
            var ov = "Popper",
                oh = et(aB(ov), 2),
                og = oh[0],
                ob = oh[1],
                oy = et(og(ov), 2),
                ox = oy[0],
                ow = oy[1],
                oS = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = et(en.useState(null), 2),
                        a = r[0],
                        i = r[1];
                    return (0, X.jsx)(ox, {
                        scope: t,
                        anchor: a,
                        onAnchorChange: i,
                        children: n
                    })
                };
            oS.displayName = ov;
            var oC = "PopperAnchor",
                oN = en.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        a = tU(e, ["__scopePopper", "virtualRef"]),
                        i = ow(oC, n),
                        o = en.useRef(null),
                        l = aV(t, o);
                    return en.useEffect(function() {
                        i.onAnchorChange((null == r ? void 0 : r.current) || o.current)
                    }), r ? null : (0, X.jsx)(of.div, eS(ew({}, a), {
                        ref: l
                    }))
                });
            oN.displayName = oC;
            var oE = "PopperContent",
                oT = et(og(oE), 2),
                oR = oT[0],
                oj = oT[1],
                ok = en.forwardRef(function(e, t) {
                    var n, r, a, i, o, l, s, c, u, d, f, m = e.__scopePopper,
                        p = e.side,
                        v = e.sideOffset,
                        h = e.align,
                        g = void 0 === h ? "center" : h,
                        b = e.alignOffset,
                        y = e.arrowPadding,
                        x = e.avoidCollisions,
                        w = void 0 === x || x,
                        S = e.collisionBoundary,
                        C = void 0 === S ? [] : S,
                        N = e.collisionPadding,
                        E = void 0 === N ? 0 : N,
                        T = e.sticky,
                        R = e.hideWhenDetached,
                        j = e.updatePositionStrategy,
                        k = void 0 === j ? "optimized" : j,
                        A = e.onPlaced,
                        L = tU(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        P = ow(oE, m),
                        O = et(en.useState(null), 2),
                        M = O[0],
                        I = O[1],
                        D = aV(t, function(e) {
                            return I(e)
                        }),
                        _ = et(en.useState(null), 2),
                        F = _[0],
                        z = _[1],
                        U = (r = (n = et(en.useState(void 0), 2))[0], a = n[1], aq(function() {
                            if (F) {
                                a({
                                    width: F.offsetWidth,
                                    height: F.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var i = r.borderBoxSize,
                                                o = Array.isArray(i) ? i[0] : i;
                                            t = o.inlineSize, n = o.blockSize
                                        } else t = F.offsetWidth, n = F.offsetHeight;
                                        a({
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
                            a(void 0)
                        }, [F]), r),
                        H = null != (i = null == U ? void 0 : U.width) ? i : 0,
                        W = null != (o = null == U ? void 0 : U.height) ? o : 0,
                        V = "number" == typeof E ? E : ew({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, E),
                        B = Array.isArray(C) ? C : [C],
                        K = B.length > 0,
                        q = {
                            padding: V,
                            boundary: B.filter(oO),
                            altBoundary: K
                        },
                        Y = oe({
                            strategy: "fixed",
                            placement: (void 0 === p ? "bottom" : p) + ("center" !== g ? "-" + g : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return i2.apply(void 0, eN(t).concat([{
                                    animationFrame: "always" === k
                                }]))
                            },
                            elements: {
                                reference: P.anchor
                            },
                            middleware: [ot({
                                mainAxis: (void 0 === v ? 0 : v) + W,
                                alignmentAxis: void 0 === b ? 0 : b
                            }), w && on(ew({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === T ? "partial" : T) ? or() : void 0
                            }, q)), w && oa(ew({}, q)), oi(eS(ew({}, q), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        a = e.availableHeight,
                                        i = n.reference,
                                        o = i.width,
                                        l = i.height,
                                        s = t.floating.style;
                                    s.setProperty("--radix-popper-available-width", "".concat(r, "px")), s.setProperty("--radix-popper-available-height", "".concat(a, "px")), s.setProperty("--radix-popper-anchor-width", "".concat(o, "px")), s.setProperty("--radix-popper-anchor-height", "".concat(l, "px"))
                                }
                            })), F && ol({
                                element: F,
                                padding: void 0 === y ? 0 : y
                            }), oM({
                                arrowWidth: H,
                                arrowHeight: W
                            }), void 0 !== R && R && oo(ew({
                                strategy: "referenceHidden"
                            }, q))]
                        }),
                        G = Y.refs,
                        Q = Y.floatingStyles,
                        $ = Y.placement,
                        Z = Y.isPositioned,
                        J = Y.middlewareData,
                        ee = et(oI($), 2),
                        er = ee[0],
                        ea = ee[1],
                        ei = op(A);
                    aq(function() {
                        Z && (null == ei || ei())
                    }, [Z, ei]);
                    var eo = null == (l = J.arrow) ? void 0 : l.x,
                        el = null == (s = J.arrow) ? void 0 : s.y,
                        es = (null == (c = J.arrow) ? void 0 : c.centerOffset) !== 0,
                        ec = et(en.useState(), 2),
                        eu = ec[0],
                        ed = ec[1];
                    return aq(function() {
                        M && ed(window.getComputedStyle(M).zIndex)
                    }, [M]), (0, X.jsx)("div", {
                        ref: G.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: ew(eS(ew({}, Q), ex({
                            transform: Z ? Q.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: eu
                        }, "--radix-popper-transform-origin", [null == (u = J.transformOrigin) ? void 0 : u.x, null == (d = J.transformOrigin) ? void 0 : d.y].join(" "))), (null == (f = J.hide) ? void 0 : f.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, X.jsx)(oR, {
                            scope: m,
                            placedSide: er,
                            onArrowChange: z,
                            arrowX: eo,
                            arrowY: el,
                            shouldHideArrow: es,
                            children: (0, X.jsx)(of.div, eS(ew({
                                "data-side": er,
                                "data-align": ea
                            }, L), {
                                ref: D,
                                style: eS(ew({}, L.style), {
                                    animation: Z ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            ok.displayName = oE;
            var oA = "PopperArrow",
                oL = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                oP = en.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        a = tU(e, ["__scopePopper"]),
                        i = oj(oA, r),
                        o = oL[i.placedSide];
                    return (0, X.jsx)("span", {
                        ref: i.onArrowChange,
                        style: (ex(n = {
                            position: "absolute",
                            left: i.arrowX,
                            top: i.arrowY
                        }, o, 0), ex(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [i.placedSide]), ex(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [i.placedSide]), ex(n, "visibility", i.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, X.jsx)(om, eS(ew({}, a), {
                            ref: t,
                            style: eS(ew({}, a.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function oO(e) {
                return null !== e
            }
            oP.displayName = oA;
            var oM = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, a, i, o, l = t.placement,
                            s = t.rects,
                            c = t.middlewareData,
                            u = (null == (a = c.arrow) ? void 0 : a.centerOffset) !== 0,
                            d = u ? 0 : e.arrowWidth,
                            f = u ? 0 : e.arrowHeight,
                            m = et(oI(l), 2),
                            p = m[0],
                            v = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [m[1]],
                            h = (null != (n = null == (i = c.arrow) ? void 0 : i.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (o = c.arrow) ? void 0 : o.y) ? r : 0) + f / 2,
                            b = "",
                            y = "";
                        return "bottom" === p ? (b = u ? v : "".concat(h, "px"), y = "".concat(-f, "px")) : "top" === p ? (b = u ? v : "".concat(h, "px"), y = "".concat(s.floating.height + f, "px")) : "right" === p ? (b = "".concat(-f, "px"), y = u ? v : "".concat(g, "px")) : "left" === p && (b = "".concat(s.floating.width + f, "px"), y = u ? v : "".concat(g, "px")), {
                            data: {
                                x: b,
                                y: y
                            }
                        }
                    }
                }
            };

            function oI(e) {
                var t = et(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var oD = en.forwardRef(function(e, t) {
                var n, r, a = e.container,
                    i = tU(e, ["container"]),
                    o = et(en.useState(!1), 2),
                    l = o[0],
                    s = o[1];
                aq(function() {
                    return s(!0)
                }, []);
                var c = a || l && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return c ? n7().createPortal((0, X.jsx)(of.div, eS(ew({}, i), {
                    ref: t
                })), c) : null
            });
            oD.displayName = "Portal";
            var o_ = function(e) {
                var t, n, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b = e.present,
                    y = e.children,
                    x = (t = b, i = (a = et(en.useState(), 2))[0], o = a[1], l = en.useRef({}), s = en.useRef(t), c = en.useRef("none"), d = (u = et((n = t ? "mounted" : "unmounted", r = {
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
                    }, en.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], en.useEffect(function() {
                        var e = oF(l.current);
                        c.current = "mounted" === d ? e : "none"
                    }, [d]), aq(function() {
                        var e = l.current,
                            n = s.current;
                        if (n !== t) {
                            var r = c.current,
                                a = oF(e);
                            t ? f("MOUNT") : "none" === a || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== a ? f("ANIMATION_OUT") : f("UNMOUNT"), s.current = t
                        }
                    }, [t, f]), aq(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = oF(l.current).includes(e.animationName);
                                    if (e.target === i && r && (f("ANIMATION_END"), !s.current)) {
                                        var a = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = a)
                                        })
                                    }
                                },
                                a = function(e) {
                                    e.target === i && (c.current = oF(l.current))
                                };
                            return i.addEventListener("animationstart", a), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", a), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [i, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: en.useCallback(function(e) {
                            e && (l.current = getComputedStyle(e)), o(e)
                        }, [])
                    }),
                    w = "function" == typeof y ? y({
                        present: x.isPresent
                    }) : en.Children.only(y),
                    S = aV(x.ref, (g = (h = null == (p = Object.getOwnPropertyDescriptor((m = w).props, "ref")) ? void 0 : p.get) && "isReactWarning" in h && h.isReactWarning) ? m.ref : (g = (h = null == (v = Object.getOwnPropertyDescriptor(m, "ref")) ? void 0 : v.get) && "isReactWarning" in h && h.isReactWarning) ? m.props.ref : m.props.ref || m.ref);
                return "function" == typeof y || x.isPresent ? en.cloneElement(w, {
                    ref: S
                }) : null
            };

            function oF(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            o_.displayName = "Presence";
            var oz = en.forwardRef(function(e, t) {
                return (0, X.jsx)(of.span, eS(ew({}, e), {
                    ref: t,
                    style: ew({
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
            oz.displayName = "VisuallyHidden";
            var oU = et(aB("Tooltip", [ob]), 2),
                oH = oU[0];
            oU[1];
            var oW = ob(),
                oV = "TooltipProvider",
                oB = "tooltip.open",
                oK = et(oH(oV), 2),
                oq = oK[0],
                oX = oK[1],
                oY = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        a = void 0 === r ? 300 : r,
                        i = e.disableHoverableContent,
                        o = e.children,
                        l = et(en.useState(!0), 2),
                        s = l[0],
                        c = l[1],
                        u = en.useRef(!1),
                        d = en.useRef(0);
                    return en.useEffect(function() {
                        var e = d.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, X.jsx)(oq, {
                        scope: t,
                        isOpenDelayed: s,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: en.useCallback(function() {
                            window.clearTimeout(d.current), c(!1)
                        }, []),
                        onClose: en.useCallback(function() {
                            window.clearTimeout(d.current), d.current = window.setTimeout(function() {
                                return c(!0)
                            }, a)
                        }, [a]),
                        isPointerInTransitRef: u,
                        onPointerInTransitChange: en.useCallback(function(e) {
                            u.current = e
                        }, []),
                        disableHoverableContent: void 0 !== i && i,
                        children: o
                    })
                };
            oY.displayName = oV;
            var oG = "Tooltip",
                oQ = et(oH(oG), 2),
                o$ = oQ[0],
                oZ = oQ[1],
                oJ = function(e) {
                    var t, n, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b, y, x, w = e.__scopeTooltip,
                        S = e.children,
                        C = e.open,
                        N = e.defaultOpen,
                        E = e.onOpenChange,
                        T = e.disableHoverableContent,
                        R = e.delayDuration,
                        j = oX(oG, e.__scopeTooltip),
                        k = oW(w),
                        A = et(en.useState(null), 2),
                        L = A[0],
                        P = A[1],
                        O = (c = (s = et(en.useState(aX()), 2))[0], u = s[1], aq(function() {
                            u(function(e) {
                                return null != e ? e : String(aY++)
                            })
                        }, [void 0]), c ? "radix-".concat(c) : ""),
                        M = en.useRef(0),
                        I = null != T ? T : j.disableHoverableContent,
                        D = null != R ? R : j.delayDuration,
                        _ = en.useRef(!1),
                        F = et((f = (d = {
                            prop: C,
                            defaultProp: void 0 !== N && N,
                            onChange: function(e) {
                                e ? (j.onOpen(), document.dispatchEvent(new CustomEvent(oB))) : j.onClose(), null == E || E(e)
                            }
                        }).prop, h = (v = et((n = (t = {
                            defaultProp: d.defaultProp,
                            onChange: p = void 0 === (m = d.onChange) ? function() {} : m
                        }).defaultProp, r = t.onChange, i = et(a = en.useState(n), 1)[0], o = en.useRef(i), l = op(r), en.useEffect(function() {
                            o.current !== i && (l(i), o.current = i)
                        }, [i, o, l]), a), 2))[0], g = v[1], y = (b = void 0 !== f) ? f : h, x = op(p), [y, en.useCallback(function(e) {
                            if (b) {
                                var t = "function" == typeof e ? e(f) : e;
                                t !== f && x(t)
                            } else g(e)
                        }, [b, f, g, x])]), 2),
                        z = F[0],
                        U = void 0 !== z && z,
                        H = F[1],
                        W = en.useMemo(function() {
                            return U ? _.current ? "delayed-open" : "instant-open" : "closed"
                        }, [U]),
                        V = en.useCallback(function() {
                            window.clearTimeout(M.current), M.current = 0, _.current = !1, H(!0)
                        }, [H]),
                        B = en.useCallback(function() {
                            window.clearTimeout(M.current), M.current = 0, H(!1)
                        }, [H]),
                        K = en.useCallback(function() {
                            window.clearTimeout(M.current), M.current = window.setTimeout(function() {
                                _.current = !0, H(!0), M.current = 0
                            }, D)
                        }, [D, H]);
                    return en.useEffect(function() {
                        return function() {
                            M.current && (window.clearTimeout(M.current), M.current = 0)
                        }
                    }, []), (0, X.jsx)(oS, eS(ew({}, k), {
                        children: (0, X.jsx)(o$, {
                            scope: w,
                            contentId: O,
                            open: U,
                            stateAttribute: W,
                            trigger: L,
                            onTriggerChange: P,
                            onTriggerEnter: en.useCallback(function() {
                                j.isOpenDelayed ? K() : V()
                            }, [j.isOpenDelayed, K, V]),
                            onTriggerLeave: en.useCallback(function() {
                                I ? B() : (window.clearTimeout(M.current), M.current = 0)
                            }, [B, I]),
                            onOpen: V,
                            onClose: B,
                            disableHoverableContent: I,
                            children: S
                        })
                    }))
                };
            oJ.displayName = oG;
            var o0 = "TooltipTrigger",
                o1 = en.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = tU(e, ["__scopeTooltip"]),
                        a = oZ(o0, n),
                        i = oX(o0, n),
                        o = oW(n),
                        l = aV(t, en.useRef(null), a.onTriggerChange),
                        s = en.useRef(!1),
                        c = en.useRef(!1),
                        u = en.useCallback(function() {
                            return s.current = !1
                        }, []);
                    return en.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", u)
                        }
                    }, [u]), (0, X.jsx)(oN, eS(ew({
                        asChild: !0
                    }, o), {
                        children: (0, X.jsx)(of.button, eS(ew({
                            "aria-describedby": a.open ? a.contentId : void 0,
                            "data-state": a.stateAttribute
                        }, r), {
                            ref: l,
                            onPointerMove: aU(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (c.current || i.isPointerInTransitRef.current || (a.onTriggerEnter(), c.current = !0))
                            }),
                            onPointerLeave: aU(e.onPointerLeave, function() {
                                a.onTriggerLeave(), c.current = !1
                            }),
                            onPointerDown: aU(e.onPointerDown, function() {
                                s.current = !0, document.addEventListener("pointerup", u, {
                                    once: !0
                                })
                            }),
                            onFocus: aU(e.onFocus, function() {
                                s.current || a.onOpen()
                            }),
                            onBlur: aU(e.onBlur, a.onClose),
                            onClick: aU(e.onClick, a.onClose)
                        }))
                    }))
                });
            o1.displayName = o0;
            var o2 = "TooltipPortal",
                o4 = et(oH(o2, {
                    forceMount: void 0
                }), 2),
                o5 = o4[0],
                o3 = o4[1],
                o6 = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        a = e.container,
                        i = oZ(o2, t);
                    return (0, X.jsx)(o5, {
                        scope: t,
                        forceMount: n,
                        children: (0, X.jsx)(o_, {
                            present: n || i.open,
                            children: (0, X.jsx)(oD, {
                                asChild: !0,
                                container: a,
                                children: r
                            })
                        })
                    })
                };
            o6.displayName = o2;
            var o7 = "TooltipContent",
                o8 = en.forwardRef(function(e, t) {
                    var n = o3(o7, e.__scopeTooltip),
                        r = e.forceMount,
                        a = void 0 === r ? n.forceMount : r,
                        i = e.side,
                        o = void 0 === i ? "top" : i,
                        l = tU(e, ["forceMount", "side"]),
                        s = oZ(o7, e.__scopeTooltip);
                    return (0, X.jsx)(o_, {
                        present: a || s.open,
                        children: s.disableHoverableContent ? (0, X.jsx)(lr, eS(ew({
                            side: o
                        }, l), {
                            ref: t
                        })) : (0, X.jsx)(o9, eS(ew({
                            side: o
                        }, l), {
                            ref: t
                        }))
                    })
                }),
                o9 = en.forwardRef(function(e, t) {
                    var n = oZ(o7, e.__scopeTooltip),
                        r = oX(o7, e.__scopeTooltip),
                        a = en.useRef(null),
                        i = aV(t, a),
                        o = et(en.useState(null), 2),
                        l = o[0],
                        s = o[1],
                        c = n.trigger,
                        u = n.onClose,
                        d = a.current,
                        f = r.onPointerInTransitChange,
                        m = en.useCallback(function() {
                            s(null), f(!1)
                        }, [f]),
                        p = en.useCallback(function(e, t) {
                            var n, r, a, i, o, l, c = e.currentTarget,
                                u = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                d = function(e, t) {
                                    var n = Math.abs(t.top - e.y),
                                        r = Math.abs(t.bottom - e.y),
                                        a = Math.abs(t.right - e.x),
                                        i = Math.abs(t.left - e.x);
                                    switch (Math.min(n, r, a, i)) {
                                        case i:
                                            return "left";
                                        case a:
                                            return "right";
                                        case n:
                                            return "top";
                                        case r:
                                            return "bottom";
                                        default:
                                            throw Error("unreachable")
                                    }
                                }(u, c.getBoundingClientRect()),
                                m = function(e, t) {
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
                                p = (r = (n = t.getBoundingClientRect()).top, a = n.right, i = n.bottom, [{
                                    x: o = n.left,
                                    y: r
                                }, {
                                    x: a,
                                    y: r
                                }, {
                                    x: a,
                                    y: i
                                }, {
                                    x: o,
                                    y: i
                                }]);
                            s(((l = eN(m).concat(eN(p)).slice()).sort(function(e, t) {
                                return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                            }), function(e) {
                                if (e.length <= 1) return e.slice();
                                for (var t = [], n = 0; n < e.length; n++) {
                                    for (var r = e[n]; t.length >= 2;) {
                                        var a = t[t.length - 1],
                                            i = t[t.length - 2];
                                        if ((a.x - i.x) * (r.y - i.y) >= (a.y - i.y) * (r.x - i.x)) t.pop();
                                        else break
                                    }
                                    t.push(r)
                                }
                                t.pop();
                                for (var o = [], l = e.length - 1; l >= 0; l--) {
                                    for (var s = e[l]; o.length >= 2;) {
                                        var c = o[o.length - 1],
                                            u = o[o.length - 2];
                                        if ((c.x - u.x) * (s.y - u.y) >= (c.y - u.y) * (s.x - u.x)) o.pop();
                                        else break
                                    }
                                    o.push(s)
                                }
                                return (o.pop(), 1 === t.length && 1 === o.length && t[0].x === o[0].x && t[0].y === o[0].y) ? t : t.concat(o)
                            }(l))), f(!0)
                        }, [f]);
                    return en.useEffect(function() {
                        return function() {
                            return m()
                        }
                    }, [m]), en.useEffect(function() {
                        if (c && d) {
                            var e = function(e) {
                                    return p(e, d)
                                },
                                t = function(e) {
                                    return p(e, c)
                                };
                            return c.addEventListener("pointerleave", e), d.addEventListener("pointerleave", t),
                                function() {
                                    c.removeEventListener("pointerleave", e), d.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [c, d, p, m]), en.useEffect(function() {
                        if (l) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == c ? void 0 : c.contains(t)) || (null == d ? void 0 : d.contains(t)),
                                    a = ! function(e, t) {
                                        for (var n = e.x, r = e.y, a = !1, i = 0, o = t.length - 1; i < t.length; o = i++) {
                                            var l = t[i].x,
                                                s = t[i].y,
                                                c = t[o].x,
                                                u = t[o].y;
                                            s > r != u > r && n < (c - l) * (r - s) / (u - s) + l && (a = !a)
                                        }
                                        return a
                                    }(n, l);
                                r ? m() : a && (m(), u())
                            };
                            return document.addEventListener("pointermove", e),
                                function() {
                                    return document.removeEventListener("pointermove", e)
                                }
                        }
                    }, [c, d, l, u, m]), (0, X.jsx)(lr, eS(ew({}, e), {
                        ref: i
                    }))
                }),
                le = et(oH(oG, {
                    isInside: !1
                }), 2),
                lt = le[0],
                ln = le[1],
                lr = en.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        a = e["aria-label"],
                        i = e.onEscapeKeyDown,
                        o = e.onPointerDownOutside,
                        l = tU(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        s = oZ(o7, n),
                        c = oW(n),
                        u = s.onClose;
                    return en.useEffect(function() {
                        return document.addEventListener(oB, u),
                            function() {
                                return document.removeEventListener(oB, u)
                            }
                    }, [u]), en.useEffect(function() {
                        if (s.trigger) {
                            var e = function(e) {
                                var t = e.target;
                                (null == t ? void 0 : t.contains(s.trigger)) && u()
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
                    }, [s.trigger, u]), (0, X.jsx)(n5.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: i,
                        onPointerDownOutside: o,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: u,
                        children: (0, X.jsxs)(ok, eS(ew({
                            "data-state": s.stateAttribute
                        }, c, l), {
                            ref: t,
                            style: ew({}, l.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, X.jsx)(ou, {
                                children: r
                            }), (0, X.jsx)(lt, {
                                scope: n,
                                isInside: !0,
                                children: (0, X.jsx)(oz, {
                                    id: s.contentId,
                                    role: "tooltip",
                                    children: a || r
                                })
                            })]
                        }))
                    })
                });
            o8.displayName = o7;
            var la = "TooltipArrow",
                li = en.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = tU(e, ["__scopeTooltip"]),
                        a = oW(n);
                    return ln(la, n).isInside ? null : (0, X.jsx)(oP, eS(ew({}, a, r), {
                        ref: t
                    }))
                });

            function lo(e) {
                var t = e.position,
                    n = e.hasBeak,
                    r = e.title,
                    a = e.description,
                    i = e.ariaLabel,
                    o = e.delayDurationMs,
                    l = e.children,
                    s = e.open,
                    c = e.onOpenChange,
                    u = e.contentClassName,
                    d = et(t.split("-"), 2),
                    f = d[0],
                    m = d[1],
                    p = null != i ? i : "string" == typeof r && null == a ? r : void 0;
                return en.createElement(oY, {
                    delayDuration: void 0 === o ? 500 : o
                }, en.createElement(oJ, {
                    open: s,
                    onOpenChange: c
                }, l, en.createElement(o6, null, en.createElement(o8, {
                    side: f,
                    align: m,
                    "aria-label": p,
                    className: tW("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", u),
                    sideOffset: 5
                }, (void 0 === n || n) && en.createElement(li, {
                    asChild: !0
                }, en.createElement(az, {
                    className: "content-[var(--inverse-surface-0)]"
                })), en.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, en.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, r), a && en.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, a))))))
            }

            function ll(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return en.createElement(o1, {
                    asChild: n,
                    className: r
                }, t)
            }
            li.displayName = la;
            var ls = function(e) {
                    var t = e.item,
                        n = e.overlay,
                        r = (0, Q.useTranslation)().translate,
                        a = t.itemTarget.itemType,
                        i = ea.ItemCardUtils.checkIfBundle(a),
                        o = null != t.serialNumber,
                        l = eU(t, r),
                        s = function() {
                            return (0, X.jsxs)(er().Fragment, {
                                children: [(0, X.jsx)("span", {
                                    className: "icon-shop-limited"
                                }), o && (0, X.jsxs)("span", {
                                    className: "limited-number-container",
                                    children: [(0, X.jsx)("span", {
                                        className: "font-caption-header",
                                        children: "#"
                                    }), (0, X.jsx)("span", {
                                        className: "font-caption-header text-subheader limited-number",
                                        children: t.serialNumber
                                    })]
                                })]
                            })
                        },
                        c = l ? (0, X.jsx)(lo, {
                            position: "top-center",
                            delayDurationMs: 0,
                            contentClassName: "trade-serial-tooltip",
                            title: l,
                            children: (0, X.jsxs)("span", {
                                className: "limited-icon-container",
                                children: [s(), (0, X.jsx)(ll, {
                                    asChild: !0,
                                    children: (0, X.jsx)("span", {
                                        className: "limited-hover-target",
                                        "aria-hidden": "true",
                                        children: s()
                                    })
                                })]
                            })
                        }) : (0, X.jsx)("span", {
                            className: "limited-icon-container",
                            children: s()
                        });
                    return (0, X.jsx)(ea.ItemCard, {
                        id: t.itemTarget.targetId,
                        name: t.itemName,
                        type: a,
                        creatorName: void 0,
                        creatorType: "",
                        creatorTargetId: 0,
                        price: t.recentAveragePrice,
                        lowestPrice: void 0,
                        priceStatus: void 0,
                        premiumPricing: void 0,
                        unitsAvailableForConsumption: void 0,
                        itemStatus: void 0,
                        itemRestrictions: void 0,
                        thumbnail2d: (0, X.jsxs)(er().Fragment, {
                            children: [(0, X.jsx)(nj.Thumbnail2d, {
                                type: i ? nj.ThumbnailTypes.bundleThumbnail : nj.ThumbnailTypes.assetThumbnail,
                                targetId: t.itemTarget.targetId,
                                size: nj.DefaultThumbnailSize
                            }), c, n]
                        })
                    })
                },
                lc = function(e) {
                    var t = e.offer,
                        n = e.label,
                        r = (0, Q.useTranslation)().translate,
                        a = !!(t.robux && t.robux > 0);
                    return (0, X.jsxs)("div", {
                        className: "trade-list-detail-offer",
                        children: [(0, X.jsx)(nR, {
                            className: "trade-offer-divider"
                        }), (0, X.jsx)("h3", {
                            className: "trade-list-detail-offer-header font-header-1",
                            children: n
                        }), (0, X.jsx)("ul", {
                            className: "hlist item-cards item-cards-stackable",
                            children: t.items.map(function(e) {
                                return (0, X.jsx)("li", {
                                    className: "list-item item-card trade-item-card",
                                    children: (0, X.jsx)(ls, {
                                        item: e
                                    })
                                }, e.collectibleItemInstanceId)
                            })
                        }), (0, X.jsxs)("div", {
                            children: [a && (0, X.jsxs)("div", {
                                className: "robux-line",
                                children: [(0, X.jsx)("span", {
                                    className: "text-label",
                                    children: r("Label.RobuxOfferedAfterFee", {
                                        percent: "".concat(eI())
                                    })
                                }), (0, X.jsxs)("span", {
                                    className: "robux-line-amount",
                                    children: [(0, X.jsx)("span", {
                                        className: "icon-robux-gray-16x16"
                                    }), (0, X.jsx)("span", {
                                        className: "text-label robux-line-value",
                                        children: (0, ek.formatNumber)(eD(t.robux))
                                    })]
                                })]
                            }), (0, X.jsxs)("div", {
                                className: "robux-line",
                                children: [(0, X.jsx)("span", {
                                    className: "text-lead",
                                    children: r("Label.TotalValue")
                                }), (0, X.jsxs)("span", {
                                    className: "robux-line-amount",
                                    children: [(0, X.jsx)("span", {
                                        className: "icon-robux-16x16"
                                    }), (0, X.jsx)("span", {
                                        className: "text-robux-lg robux-line-value",
                                        children: (0, ek.formatNumber)(e_(t))
                                    })]
                                })]
                            })]
                        })]
                    })
                },
                lu = function(e) {
                    var t = e.type,
                        n = e.sideSheetSide,
                        r = e.isSideSheetFlush,
                        a = e.centerSheetSize,
                        i = e.children,
                        o = e.overlayClassName,
                        l = e.contentClassName,
                        s = e.onOpenAutoFocus,
                        c = e.onCloseAutoFocus,
                        u = e.onPointerDownOutside,
                        d = e.onEscapeKeyDown,
                        f = e.onInteractOutside;
                    return er().createElement(ae, null, er().createElement(an, {
                        "data-testid": "fui-base-sheet-overlay",
                        "data-type": t,
                        "data-side": "sideSheet" === t ? void 0 === n ? "right" : n : void 0,
                        "data-flush": "sideSheet" === t ? void 0 !== r && r : void 0,
                        "data-size": "centerSheet" === t ? void 0 === a ? "Medium" : a : void 0,
                        className: tW("fui-base-sheet-overlay", "foundation-web-portal-zindex fixed inset-[0] flex", o)
                    }, er().createElement(ao, {
                        "data-testid": "fui-base-sheet-content",
                        className: tW("fui-base-sheet-content relative bg-surface-100 stroke-muted stroke-standard shadow-transient-high", "flex flex-col clip", l),
                        onOpenAutoFocus: s,
                        onCloseAutoFocus: c,
                        onPointerDownOutside: u,
                        onEscapeKeyDown: d,
                        onInteractOutside: f
                    }, i)))
                },
                ld = function(e) {
                    return ("function" != typeof e.checkVisibility || e.checkVisibility()) && !("disabled" in e && e.disabled || "true" === e.getAttribute("aria-disabled"))
                },
                lf = function(e) {
                    tD(e, HTMLInputElement) && "function" == typeof e.select && e.select()
                },
                lm = function(e) {
                    var t = e.currentTarget;
                    if (t) {
                        var n = t.querySelectorAll("[data-autofocus-priority]");
                        if (0 !== n.length) {
                            var r = [];
                            n.forEach(function(e) {
                                var t = parseInt(e.getAttribute("data-autofocus-priority") || "", 10);
                                !Number.isNaN(t) && tD(e, HTMLElement) && r.push({
                                    element: e,
                                    priority: t
                                })
                            }), r.sort(function(e, t) {
                                return e.priority - t.priority
                            });
                            var a = r.find(function(e) {
                                return ld(e.element)
                            });
                            if (a) {
                                e.preventDefault();
                                var i = document.activeElement === a.element;
                                a.element.focus(), i || lf(a.element)
                            }
                        }
                    }
                };
            n(977);
            var lp = "u" > typeof window ? en.useLayoutEffect : en.useEffect,
                lv = "u" < typeof window;

            function lh(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = t.defaultValue,
                    r = void 0 !== n && n,
                    a = t.initializeWithValue,
                    i = void 0 === a || a,
                    o = function(e) {
                        return lv ? r : window.matchMedia(e).matches
                    },
                    l = et((0, en.useState)(function() {
                        return i ? o(e) : r
                    }), 2),
                    s = l[0],
                    c = l[1];

                function u() {
                    c(o(e))
                }
                return lp(function() {
                    var t = window.matchMedia(e);
                    return u(), t.addListener ? t.addListener(u) : t.addEventListener("change", u),
                        function() {
                            t.removeListener ? t.removeListener(u) : t.removeEventListener("change", u)
                        }
                }, [e]), s
            }
            var lg = (0, en.createContext)(null),
                lb = function() {
                    var e = (0, en.useContext)(lg);
                    if (!e) throw Error("Sheet components must be used within a Sheet");
                    return e
                },
                ly = "padding-x-xlarge",
                lx = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.defaultOpen,
                        a = e.children;
                    return er().createElement(r5, {
                        open: t,
                        onOpenChange: n,
                        defaultOpen: r,
                        modal: !0
                    }, a)
                },
                lw = function(e) {
                    var t, n = e.children,
                        r = e.centerSheetSize,
                        a = void 0 === r ? "Medium" : r,
                        i = e.largeScreenVariant,
                        o = void 0 === i ? "center" : i,
                        l = e.closeLabel,
                        s = e.className,
                        c = e.mobilePortraitClassName,
                        u = e.mobileLandscapeClassName,
                        d = e.largeScreenClassName,
                        f = e.onOpenAutoFocus,
                        m = e.onCloseAutoFocus,
                        p = e.onPointerDownOutside,
                        v = e.onEscapeKeyDown,
                        h = e.onInteractOutside,
                        g = lh("(orientation: portrait) and (max-width: 600px)"),
                        b = lh("(orientation: landscape) and (max-height: 600px)");
                    t = g ? "bottomSheet" : b || "side" === o ? "sideSheet" : "centerSheet";
                    var y = (0, en.useMemo)(function() {
                            return {
                                centerSheetSize: a,
                                largeScreenVariant: o,
                                closeLabel: l,
                                isPortraitMobile: g,
                                isLandscapeMobile: b,
                                type: t
                            }
                        }, [a, o, l, g, b, t]),
                        x = tW(s, g && c, b && u, !g && !b && d);
                    return er().createElement(lg.Provider, {
                        value: y
                    }, er().createElement(lu, {
                        type: t,
                        sideSheetSide: "right",
                        isSideSheetFlush: b,
                        centerSheetSize: a,
                        contentClassName: x,
                        onOpenAutoFocus: null != f ? f : lm,
                        onCloseAutoFocus: m,
                        onPointerDownOutside: p,
                        onEscapeKeyDown: v,
                        onInteractOutside: h
                    }, n))
                },
                lS = (0, en.forwardRef)(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.children,
                        o = r.className,
                        l = r.hasPaddingX,
                        s = tU(r, ["children", "className", "hasPaddingX"]),
                        c = et(a, 1)[0],
                        u = lb().type;
                    return er().createElement("div", ew({
                        ref: c,
                        className: tW("scroll-y", (void 0 === l || l) && ly, "sideSheet" === u ? "grow-1" : "", o)
                    }, s), i)
                });
            lS.displayName = "SheetBody";
            var lC = function(e) {
                    var t = e.className,
                        n = e.children,
                        r = e.navigation,
                        a = e.utilities,
                        i = e.visuallyHideTitleText,
                        o = lb().closeLabel,
                        l = er().createElement(ad, {
                            className: "text-heading-small margin-none"
                        }, n);
                    return er().createElement("div", {
                        className: tW(t, r ? "padding-left-medium" : "padding-left-xlarge", "padding-right-small padding-y-small", "flex items-center justify-between")
                    }, er().createElement("div", {
                        className: tW("flex items-center", r && "gap-xsmall")
                    }, r, i ? er().createElement(aR, null, l) : l), er().createElement("div", {
                        className: tW("flex items-center", a && "gap-xxsmall")
                    }, a, er().createElement("div", {
                        className: "fui-sheet-close-affordance-container"
                    }, er().createElement(av, {
                        asChild: !0
                    }, er().createElement(t9, {
                        variant: "Utility",
                        size: "Medium",
                        icon: "icon-regular-x",
                        ariaLabel: o || "",
                        "data-autofocus-priority": "1000"
                    })))))
                },
                lN = function(e) {
                    var t = e.children,
                        n = e.className,
                        r = tU(e, ["children", "className"]);
                    return er().createElement(er().Fragment, null, er().createElement(nR, null), er().createElement("div", ew({
                        className: tW(ly, "margin-y-small shrink-0", n)
                    }, r), t))
                },
                lE = function(e) {
                    return er().createElement(am, ew({
                        asChild: !0
                    }, e))
                },
                lT = [{
                    icon: "icon-regular-hand-two-arrows-horizontal",
                    labelKey: "Label.UnlimitedTradesPerMonth"
                }, {
                    icon: "icon-regular-tag",
                    labelKey: "Label.PercentOffInGameItemsAvatarsAndMore",
                    values: {
                        percent: 10
                    }
                }, {
                    icon: "icon-regular-tag-arrow-up",
                    labelKey: "Label.PercentOffTheseItemsAfterMonths",
                    values: {
                        percent: 20,
                        months: 2
                    }
                }, {
                    icon: "icon-regular-controller",
                    labelKey: "Label.FreeAndUnlimitedPrivateServers"
                }, {
                    icon: "icon-regular-robux",
                    labelKey: "Label.SendRobuxForFree"
                }],
                lR = function(e) {
                    var t = e.isOpen,
                        n = e.onOpenChange,
                        r = e.onGetPlusClick,
                        a = e.titleKey,
                        i = (0, Q.useTranslation)().translate;
                    return (0, X.jsx)(lx, {
                        open: t,
                        onOpenChange: n,
                        children: (0, X.jsxs)(lw, {
                            largeScreenVariant: "center",
                            className: "trades-sheet trades-sheet-flush-actions",
                            mobilePortraitClassName: "trades-sheet-full-bleed",
                            closeLabel: i("Action.Close"),
                            children: [(0, X.jsx)(lC, {
                                children: (0, X.jsxs)("span", {
                                    className: "trade-plus-upsell-title",
                                    children: [(0, X.jsx)(nf, {
                                        name: "icon-regular-roblox-plus",
                                        size: "Large"
                                    }), i(void 0 === a ? "Header.GetUnlimitedTradesWithPlus" : a)]
                                })
                            }), (0, X.jsx)(lS, {
                                children: (0, X.jsx)("ul", {
                                    className: "trade-plus-benefits",
                                    children: lT.map(function(e) {
                                        return (0, X.jsxs)("li", {
                                            className: "trade-plus-benefit",
                                            children: [(0, X.jsx)(nf, {
                                                name: e.icon,
                                                size: "Medium",
                                                className: "trade-plus-benefit-icon",
                                                "aria-hidden": !0
                                            }), i(e.labelKey, e.values)]
                                        }, e.labelKey)
                                    })
                                })
                            }), (0, X.jsx)(lN, {
                                className: "trade-plus-upsell-actions",
                                children: (0, X.jsx)(nF, {
                                    as: "a",
                                    href: eg.urls.membership,
                                    onClick: r,
                                    variant: "Emphasis",
                                    size: "Medium",
                                    children: i("Action.GetPlus")
                                })
                            })]
                        })
                    })
                },
                lj = function(e) {
                    var t = e.title,
                        n = e.description;
                    return (0, X.jsxs)(er().Fragment, {
                        children: [(0, X.jsxs)("div", {
                            className: "trade-age-check-art",
                            children: [(0, X.jsxs)("span", {
                                className: "trade-age-check-art-card trade-age-check-art-card-shield",
                                children: [(0, X.jsx)("span", {
                                    className: "tilted-glyph-frame"
                                }), (0, X.jsx)(nf, {
                                    name: "icon-regular-shield-check",
                                    className: "tilted-glyph",
                                    size: "XXLarge"
                                })]
                            }), (0, X.jsxs)("span", {
                                className: "trade-age-check-art-card trade-age-check-art-card-trade",
                                children: [(0, X.jsx)("span", {
                                    className: "tilted-glyph-frame"
                                }), (0, X.jsx)(nf, {
                                    name: "icon-regular-hand-two-arrows-horizontal",
                                    className: "tilted-glyph",
                                    size: "XXLarge"
                                })]
                            })]
                        }), (0, X.jsxs)("div", {
                            className: "trade-age-check-copy",
                            children: [(0, X.jsx)("h2", {
                                className: "trade-age-check-title",
                                "aria-hidden": !0,
                                children: t
                            }), n]
                        })]
                    })
                },
                lk = function(e) {
                    var t = e.isOpen,
                        n = e.onOpenChange,
                        r = e.onContinue,
                        a = (0, Q.useTranslation)().translate,
                        i = (0, en.useMemo)(function() {
                            return eV()
                        }, []),
                        o = a("Title.LetsCheckYourAge"),
                        l = (0, X.jsx)("p", {
                            className: "trade-age-check-description",
                            children: a("Message.ThisMakesSendingAndReceiving")
                        }),
                        s = (0, X.jsx)(nF, {
                            variant: "Emphasis",
                            size: "Medium",
                            onClick: r,
                            children: a("Action.Continue")
                        });
                    return i ? (0, X.jsx)(lx, {
                        open: t,
                        onOpenChange: n,
                        children: (0, X.jsxs)(lw, {
                            largeScreenVariant: "center",
                            className: "trades-sheet trades-sheet-flush-actions",
                            mobilePortraitClassName: "trades-sheet-full-bleed",
                            closeLabel: a("Action.Close"),
                            children: [(0, X.jsx)(lC, {
                                visuallyHideTitleText: !0,
                                children: o
                            }), (0, X.jsx)(lS, {
                                children: (0, X.jsx)(lj, {
                                    title: o,
                                    description: (0, X.jsx)(lE, {
                                        children: l
                                    })
                                })
                            }), (0, X.jsx)(lN, {
                                className: "trade-age-check-actions",
                                children: s
                            })]
                        })
                    }) : (0, X.jsx)(aO, {
                        open: t,
                        onOpenChange: n,
                        size: "Medium",
                        isModal: !0,
                        hasCloseAffordance: !0,
                        closeLabel: a("Action.Close"),
                        children: (0, X.jsxs)(aM, {
                            style: {
                                width: "100%"
                            },
                            children: [(0, X.jsxs)(aI, {
                                children: [(0, X.jsx)(aD, {
                                    hidden: !0,
                                    children: o
                                }), (0, X.jsx)(lj, {
                                    title: o,
                                    description: l
                                })]
                            }), (0, X.jsx)(a_, {
                                className: "trade-age-check-actions",
                                children: s
                            })]
                        })
                    })
                },
                lA = function(e) {
                    var t = e.trade,
                        n = e.detailLoading,
                        r = e.isMobile,
                        a = e.onBack,
                        i = e.onProfileClick,
                        o = e.onTradeRemoved,
                        l = e.systemFeedbackService,
                        s = (0, Q.useTranslation)().translate,
                        c = ef().navigate,
                        u = nK(l),
                        d = nu(),
                        f = et((0, en.useState)(null), 2),
                        m = f[0],
                        p = f[1],
                        v = et((0, en.useState)(""), 2),
                        h = v[0],
                        g = v[1],
                        b = et((0, en.useState)(!1), 2),
                        y = b[0],
                        x = b[1],
                        w = (0, en.useRef)(!1),
                        S = (0, en.useRef)(null);
                    if (!t) return r ? null : (0, X.jsx)("div", {
                        className: "trade-detail-placeholder",
                        children: s("Label.TradeDetailsWillShowUpHere")
                    });
                    var C = t.status === eg.tradeStatus.open,
                        N = t.tradeStatusType === eg.tradeStatusType.inbound,
                        E = t.tradeStatusType === eg.tradeStatusType.outbound,
                        T = t.offers ? t.offers.toSorted(function(e, t) {
                            return Number(nk(t)) - Number(nk(e))
                        }) : [],
                        R = function(e) {
                            var t = Math.ceil(e.ExpirationTimeInMinutes / 60),
                                n = s(eg.economicRestrictionsViolationLabels[e.FailureReason]);
                            g(t > 24 ? s("Text.EconomicRestrictionsDaysGeneral", {
                                violation: n,
                                day: Math.ceil(t / 24)
                            }) : s("Text.EconomicRestrictionsHoursGeneral", {
                                violation: n,
                                hour: t
                            })), p("economic")
                        },
                        j = function(e) {
                            w.current ? l.warning(s("Response.VerificationError")) : (S.current = e, p("ageCheck"))
                        },
                        k = function() {
                            tT("processAccept: accepting trade", t.id), x(!0);
                            var e, n = eS(ew({}, ty(t)), {
                                tradeId: t.id
                            });
                            (e = t.id, ey(function() {
                                var t, n;
                                return eT(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return t = {
                                                url: "".concat(eg.urls.tradesApi, "/v1/trades/").concat(e, "/accept"),
                                                withCredentials: !0
                                            }, [4, ej.post(t)];
                                        case 1:
                                            return [2, null != (n = r.sent().data) ? n : {}]
                                    }
                                })
                            })()).then(function(e) {
                                if (tT("processAccept: acceptTrade resolved", e), void 0 !== e.FailureReason && void 0 !== e.ExpirationTimeInMinutes) {
                                    R({
                                        FailureReason: e.FailureReason,
                                        ExpirationTimeInMinutes: e.ExpirationTimeInMinutes
                                    }), x(!1);
                                    return
                                }
                                x(!1), l.success(s("Message.AcceptedTrade")), eZ(), o(t.id), tc(e9, "accept", n), tu("tradeCompleted", "accept", n)
                            }).catch(function(e) {
                                var n = e0(e);
                                if (tR("processAccept: acceptTrade failed", n, e), tb("accept", e, {
                                        tradeId: t.id
                                    }), n.includes(eg.tradeErrors.userCannotTrade)) {
                                    x(!1), e7(e).then(function(e) {
                                        "ageCheck" === e ? j(k) : "upsell" === e ? p("plusUpsell") : l.warning(nW(n, s))
                                    }).catch(function() {
                                        l.warning(nW(n, s))
                                    });
                                    return
                                }
                                n.includes(eg.tradeErrors.tradeFrictionEncountered) ? nU().then(function(e) {
                                    e ? u.start() : p("verificationRedirect")
                                }).catch(function() {
                                    p("verificationRedirect")
                                }) : (x(!1), l.warning(nW(n, s)))
                            })
                        },
                        A = function() {
                            tT("processDecline: declining trade", t.id), x(!0);
                            var e, n = eS(ew({}, ty(t)), {
                                tradeId: t.id
                            });
                            (e = t.id, ey(function() {
                                var t;
                                return eT(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return t = {
                                                url: "".concat(eg.urls.tradesApi, "/v1/trades/").concat(e, "/decline"),
                                                withCredentials: !0
                                            }, [4, ej.post(t)];
                                        case 1:
                                            return n.sent(), [2]
                                    }
                                })
                            })()).then(function() {
                                tT("processDecline: declineTrade resolved"), x(!1), l.success(s("Message.DeclineTradeSuccess")), o(t.id), tu(E ? "tradeCanceled" : "tradeDeclined", E ? "cancel" : "decline", n)
                            }).catch(function(e) {
                                x(!1), tR("processDecline: declineTrade failed", e0(e), e), tb(E ? "cancel" : "decline", e, {
                                    tradeId: t.id
                                }), l.warning(nW(e0(e), s))
                            })
                        };
                    return (0, X.jsxs)("div", {
                        children: [(0, X.jsxs)("h2", {
                            className: "trades-header-nowrap font-title",
                            children: [r && (0, X.jsx)(t9, {
                                className: "trade-detail-back",
                                icon: "icon-regular-arrow-small-left",
                                ariaLabel: s("Action.Back"),
                                variant: "Utility",
                                size: "Small",
                                onClick: a
                            }), t.user ? (0, X.jsx)("a", {
                                className: "paired-name",
                                href: "/users/".concat(t.user.id, "/profile"),
                                target: "_blank",
                                rel: "noreferrer",
                                "aria-label": t.user.nameForDisplay,
                                onClick: function() {
                                    i(t, "detailHeader")
                                },
                                dangerouslySetInnerHTML: {
                                    __html: s("Label.TradeWithPartner", {
                                        username: t.user.nameForDisplay
                                    })
                                }
                            }) : (0, X.jsx)("span", {
                                className: "paired-name",
                                dangerouslySetInnerHTML: {
                                    __html: s("Label.TradeWithPartner", {
                                        username: ""
                                    })
                                }
                            })]
                        }), C && (0, X.jsxs)("div", {
                            className: "text-label",
                            children: [s("Label.TradeExpiresOn", {
                                date: ""
                            }), eB(t.expiration)]
                        }), (!t.offers || n) && (0, X.jsx)("div", {
                            className: "flex justify-center margin-y-large",
                            children: (0, X.jsx)(nt, {
                                ariaLabel: s("Label.Loading", void 0, "Loading"),
                                size: "Medium",
                                variant: "Indeterminate"
                            })
                        }), (0, X.jsx)("div", {
                            className: "col-xs-12",
                            children: T.map(function(e, n) {
                                var r, a;
                                return (0, X.jsx)(lc, {
                                    offer: e,
                                    label: nL(t, e, s)
                                }, null != (r = null == (a = e.user) ? void 0 : a.id) ? r : n)
                            })
                        }), C && (0, X.jsxs)("div", {
                            className: "trade-buttons",
                            children: [N && (0, X.jsx)(nF, {
                                variant: "Emphasis",
                                size: "Medium",
                                isDisabled: y,
                                onClick: function() {
                                    if (d.isOutOfTrades) {
                                        tT("accept button clicked while out of trades, opening upsell"), tc(e9, "acceptOutOfTradesUpsell"), p("plusUpsell");
                                        return
                                    }
                                    tT("accept button clicked, opening confirm dialog"), w.current = !1, p("accept")
                                },
                                children: s("Action.AcceptTrade")
                            }), N && t.user && (0, X.jsx)(nF, {
                                variant: "Standard",
                                size: "Medium",
                                isDisabled: y,
                                onClick: function() {
                                    tT("onCounter: countering trade", t.id), tc(e9, "counter"), c({
                                        view: "counter",
                                        tradeId: t.id
                                    })
                                },
                                children: s("Action.CounterTrade")
                            }), (N || E) && (0, X.jsx)(nF, {
                                variant: "Standard",
                                size: "Medium",
                                isDisabled: y,
                                onClick: function() {
                                    tT("decline button clicked, opening confirm dialog"), p("decline")
                                },
                                children: s("Action.DeclineTrade")
                            }), y && (0, X.jsx)("span", {
                                className: "trade-buttons-loading",
                                children: (0, X.jsx)(nt, {
                                    ariaLabel: s("Label.Loading", void 0, "Loading"),
                                    size: "Small",
                                    variant: "Indeterminate"
                                })
                            })]
                        }), (0, X.jsx)(aF, {
                            open: "accept" === m,
                            title: s("Header.AcceptTrade"),
                            body: s("Label.TradesAreFinalOnceComplete"),
                            actionText: s("Action.AcceptTrade"),
                            actionVariant: "Emphasis",
                            neutralText: s("Action.Cancel"),
                            closeLabel: s("Action.Close"),
                            footerNote: (0, X.jsx)("div", {
                                className: "text-footer",
                                children: s("Label.ItemsMayBeHeldUpToDaysAfterTrading", {
                                    days: eg.holdingPeriodDays
                                })
                            }),
                            onAction: function() {
                                p(null), k()
                            },
                            onCancel: function() {
                                p(null)
                            }
                        }), (0, X.jsx)(aF, {
                            open: "decline" === m,
                            title: s("Heading.DeclineTrade"),
                            body: s("Message.DeclineTrade"),
                            actionText: s("Action.DeclineTrade"),
                            actionVariant: "Emphasis",
                            neutralText: s("Action.Cancel"),
                            closeLabel: s("Action.Close"),
                            footerNote: N ? (0, X.jsx)("div", {
                                className: "text-footer",
                                dangerouslySetInnerHTML: {
                                    __html: s("Message.LowballTrades", {
                                        startLink: '<a class="text-link" href="'.concat(eg.urls.privacySettings, '">'),
                                        endLink: "</a>"
                                    })
                                }
                            }) : void 0,
                            onAction: function() {
                                p(null), A(), tc(e9, "decline")
                            },
                            onCancel: function() {
                                p(null)
                            }
                        }), (0, X.jsx)(aF, {
                            open: "economic" === m,
                            title: s("Heading.EconomicRestrictionsError"),
                            body: h,
                            showAction: !1,
                            neutralText: s("Action.Cancel"),
                            closeLabel: s("Action.Close"),
                            onCancel: function() {
                                p(null)
                            }
                        }), (0, X.jsx)(aF, {
                            open: "verificationRedirect" === m,
                            title: s("Heading.TwoStepVerificationRequired"),
                            body: s("Message.TwoStepVerificationRequired"),
                            actionText: s("Action.GoToSecurity"),
                            actionVariant: "Emphasis",
                            neutralText: s("Action.Cancel"),
                            closeLabel: s("Action.Close"),
                            onAction: function() {
                                p(null), nH()
                            },
                            onCancel: function() {
                                p(null), x(!1)
                            }
                        }), (0, X.jsx)(lR, {
                            isOpen: "plusUpsell" === m,
                            onOpenChange: function(e) {
                                e || p(null)
                            },
                            onGetPlusClick: function() {
                                tc(e9, "getPlusUpsell")
                            }
                        }), (0, X.jsx)(lk, {
                            isOpen: "ageCheck" === m,
                            onOpenChange: function(e) {
                                e || p(null)
                            },
                            onContinue: function() {
                                p(null), w.current = !0;
                                var e = S.current;
                                nz("accept-trade").then(function(t) {
                                    t && (null == e || e())
                                }).catch(function(e) {
                                    tR("startAgeCheck: FAE flow failed", e), tb("facialAgeEstimation", e, {
                                        source: "acceptTrade"
                                    }), l.warning(s("Response.VerificationError"))
                                })
                            }
                        })]
                    })
                },
                lL = function(e) {
                    var t, n, r = e.title,
                        a = e.subtitle,
                        i = e.action,
                        o = e.className;
                    return (0, X.jsxs)("div", {
                        className: "col-xs-12 trades-empty-state".concat(o ? " ".concat(o) : ""),
                        children: [(0, X.jsxs)("div", {
                            className: "trades-empty-state-art",
                            children: [(0, X.jsx)("span", {
                                className: "tilted-glyph-frame"
                            }), (0, X.jsx)(nf, {
                                name: "icon-regular-hand-two-arrows-horizontal",
                                className: "tilted-glyph",
                                size: "XXLarge"
                            })]
                        }), (0, X.jsxs)("div", {
                            className: "trades-empty-state-copy",
                            children: [(0, X.jsx)("div", {
                                className: "trades-empty-state-title",
                                children: r
                            }), (0, X.jsx)("div", {
                                className: "trades-empty-state-subtitle",
                                children: a
                            })]
                        }), i && (i.href ? (0, X.jsx)(nF, {
                            as: "a",
                            href: i.href,
                            onClick: i.onClick,
                            variant: null != (t = i.variant) ? t : "Standard",
                            size: "Medium",
                            children: i.label
                        }) : (0, X.jsx)(nF, {
                            onClick: i.onClick,
                            variant: null != (n = i.variant) ? n : "Standard",
                            size: "Medium",
                            children: i.label
                        }))]
                    })
                },
                lP = {
                    Compact: "gap-small",
                    Default: "gap-medium"
                },
                lO = {
                    Compact: "text-body-small",
                    Default: "text-body-medium"
                },
                lM = {
                    Standard: "bg-none [box-shadow:inset_0_0_0_var(--stroke-standard)_var(--color-stroke-default)]",
                    Emphasis: "bg-shift-200"
                },
                lI = {
                    Standard: "[box-shadow:inset_0_calc(var(--stroke-standard)*-1)_0_0_var(--color-stroke-default)]",
                    Emphasis: "[background-image:linear-gradient(var(--color-shift-200),var(--color-shift-200))]"
                },
                lD = (0, en.forwardRef)(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.children,
                        o = r.leading,
                        l = r.trailing,
                        s = r.variant,
                        c = void 0 === s ? "Standard" : s,
                        u = r.density,
                        d = r.isAffixed,
                        f = void 0 !== d && d,
                        m = r.className,
                        p = tU(r, ["children", "leading", "trailing", "variant", "density", "isAffixed", "className"]),
                        v = et(a, 1)[0],
                        h = null != u ? u : f ? "Default" : "Compact",
                        g = "Compact" === h ? "padding-medium" : "padding-large";
                    return "Default" === h && f && (g = "padding-y-large padding-x-xlarge"), er().createElement("div", ew({
                        ref: v,
                        className: tW("foundation-web-context-banner flex items-center width-full min-width-0 [box-sizing:border-box]", g, f ? tW("sticky top-[0] [z-index:1] radius-none bg-surface-100", lI[c]) : tW("radius-medium", lM[c]), m)
                    }, p), er().createElement("div", {
                        className: "flex items-center wrap width-full min-width-0 gap-x-large gap-y-small padding-y-xxsmall min-height-600 [box-sizing:border-box]"
                    }, er().createElement("div", {
                        className: tW("flex items-center grow-1 basis-0 min-width-[min(200px,100%)]", lP[h])
                    }, o && er().createElement("div", {
                        className: "flex items-center shrink-0"
                    }, o), er().createElement("div", {
                        className: tW("content-emphasis min-width-0 text-wrap [overflow-wrap:anywhere]", lO[h])
                    }, i)), l && er().createElement("div", {
                        className: "flex items-center shrink-0 margin-left-auto"
                    }, l)))
                });
            lD.displayName = "ContextBanner";
            var l_ = function(e) {
                    var t = e.message;
                    return (0, X.jsx)(lD, {
                        className: "trades-quota-banner",
                        density: "Default",
                        leading: (0, X.jsx)(nf, {
                            name: "icon-regular-hand-two-arrows-horizontal",
                            size: "Medium"
                        }),
                        children: (0, X.jsx)("span", {
                            className: "trades-quota-banner-message",
                            children: t
                        })
                    })
                },
                lF = function(e) {
                    var t = e.title,
                        n = e.body,
                        r = e.ctaLabel,
                        a = e.ctaHref,
                        i = e.dismissLabel,
                        o = e.onCtaClick,
                        l = e.onDismiss;
                    return (0, X.jsxs)("div", {
                        className: "trades-upsell-card",
                        children: [(0, X.jsxs)("div", {
                            className: "trades-upsell-card-content",
                            children: [(0, X.jsxs)("div", {
                                className: "trades-upsell-card-copy",
                                children: [(0, X.jsx)("div", {
                                    className: "trades-upsell-card-title",
                                    children: t
                                }), (0, X.jsx)("div", {
                                    className: "trades-upsell-card-body",
                                    children: n
                                })]
                            }), (0, X.jsx)(nF, {
                                as: "a",
                                href: a,
                                onClick: o,
                                variant: "SoftEmphasis",
                                size: "Small",
                                children: r
                            })]
                        }), (0, X.jsxs)("div", {
                            className: "trades-upsell-card-media",
                            children: [(0, X.jsx)("span", {
                                className: "tilted-glyph-frame"
                            }), (0, X.jsx)(nf, {
                                name: "icon-regular-roblox-plus",
                                className: "tilted-glyph",
                                size: "XXLarge"
                            })]
                        }), (0, X.jsx)(t9, {
                            className: "trades-upsell-card-dismiss",
                            icon: "icon-regular-x",
                            ariaLabel: i,
                            variant: "OverMedia",
                            size: "XSmall",
                            isCircular: !0,
                            onClick: l
                        })]
                    })
                },
                lz = [{
                    icon: "icon-regular-shopping-cart",
                    titleKey: "Label.ShopForRobloxLimitedItems",
                    descriptionKey: "Label.YouMustOwnALimitedToStartTrading"
                }, {
                    icon: "icon-regular-magnifying-glass",
                    titleKey: "Label.FindATrader",
                    descriptionKey: "Label.TradeWithUsersThroughTheirProfile"
                }, {
                    icon: "icon-regular-hand-two-arrows-horizontal",
                    titleKey: "Label.SendOffer",
                    descriptionKey: "Label.ChooseTheItemsYouWantToTrade"
                }, {
                    icon: "icon-filled-hand-two-arrows-horizontal",
                    titleKey: "Label.Review",
                    descriptionKey: "Label.TheOtherUserReviewsYourOffer"
                }, {
                    icon: "icon-filled-person-clock",
                    titleKey: "Label.AwaitResponse",
                    descriptionKey: "Label.TheyAcceptRejectOrCounter"
                }, {
                    icon: "icon-regular-two-arrows-left-right",
                    titleKey: "Label.CompleteTheTrade"
                }],
                lU = function(e) {
                    var t = e.isOpen,
                        n = e.onOpenChange,
                        r = e.onShopClick,
                        a = e.onLearnMoreClick,
                        i = (0, Q.useTranslation)().translate;
                    return (0, X.jsx)(lx, {
                        open: t,
                        onOpenChange: n,
                        children: (0, X.jsxs)(lw, {
                            largeScreenVariant: "center",
                            className: "trades-sheet",
                            mobilePortraitClassName: "trades-sheet-full-bleed",
                            closeLabel: i("Action.Close"),
                            children: [(0, X.jsx)(lC, {
                                children: i("Header.HowToTrade")
                            }), (0, X.jsx)(lS, {
                                children: (0, X.jsx)("ol", {
                                    className: "how-to-trade-steps",
                                    children: lz.map(function(e) {
                                        return (0, X.jsxs)("li", {
                                            className: "how-to-trade-step",
                                            children: [(0, X.jsx)(nf, {
                                                name: e.icon,
                                                size: "Large",
                                                className: "how-to-trade-step-icon"
                                            }), (0, X.jsxs)("div", {
                                                children: [(0, X.jsx)("div", {
                                                    className: "how-to-trade-step-title",
                                                    children: i(e.titleKey)
                                                }), e.descriptionKey && (0, X.jsx)("div", {
                                                    className: "how-to-trade-step-description",
                                                    children: i(e.descriptionKey)
                                                })]
                                            })]
                                        }, e.titleKey)
                                    })
                                })
                            }), (0, X.jsxs)(lN, {
                                className: "how-to-trade-actions",
                                children: [(0, X.jsx)(nF, {
                                    as: "a",
                                    href: eg.urls.limitedsCatalog,
                                    onClick: r,
                                    variant: "Emphasis",
                                    size: "Medium",
                                    children: i("Action.Shop")
                                }), (0, X.jsx)(nF, {
                                    as: "a",
                                    href: i("Link.HowToTrade"),
                                    target: "_blank",
                                    rel: "noopener noreferrer",
                                    onClick: a,
                                    variant: "Standard",
                                    size: "Medium",
                                    icon: "icon-regular-arrow-up-right-from-square",
                                    children: i("Action.LearnMore")
                                })]
                            })]
                        })
                    })
                },
                lH = 0,
                lW = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, en.useRef)();
                    return t.current || (lH += 1, t.current = "".concat(e).concat(lH)), t.current
                },
                lV = function(e) {
                    var t = e.title,
                        n = e.description,
                        r = e.position;
                    return er().createElement(lo, {
                        position: void 0 === r ? "top-center" : r,
                        title: t,
                        description: n
                    }, er().createElement(ll, {
                        asChild: !0
                    }, er().createElement("span", {
                        role: "button",
                        tabIndex: 0,
                        "aria-label": t,
                        className: "flex items-center content-muted",
                        "data-testid": "label-tooltip-trigger"
                    }, er().createElement(nf, {
                        name: "icon-regular-circle-i",
                        size: "Small"
                    }))))
                };

            function lB(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    a = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === a || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }
            "u" > typeof window && window.document && window.document.createElement;

            function lK(e, t, n) {
                return (lK = tI() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var a = new(Function.bind.apply(e, r));
                    return n && tF(a, n.prototype), a
                }).apply(null, arguments)
            }

            function lq(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (lq = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return lK(e, arguments, tM(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), tF(n, e)
                })(e)
            }
            lq(Map);
            var lX = en[" useInsertionEffect ".trim().toString()] || nZ;

            function lY(e) {
                var t, n, r, a, i, o, l, s, c = e.prop,
                    u = e.defaultProp,
                    d = e.onChange,
                    f = e.caller,
                    m = et((n = (t = {
                        defaultProp: u,
                        onChange: void 0 === d ? function() {} : d
                    }).defaultProp, r = t.onChange, i = (a = et(en.useState(n), 2))[0], o = a[1], l = en.useRef(i), s = en.useRef(r), lX(function() {
                        s.current = r
                    }, [r]), en.useEffect(function() {
                        if (l.current !== i) {
                            var e;
                            null == (e = s.current) || e.call(s, i), l.current = i
                        }
                    }, [i, l]), [i, o, s]), 3),
                    p = m[0],
                    v = m[1],
                    h = m[2],
                    g = void 0 !== c,
                    b = g ? c : p,
                    y = en.useRef(void 0 !== c);
                return en.useEffect(function() {
                    var e = y.current;
                    if (e !== g) {
                        var t = g ? "controlled" : "uncontrolled";
                        console.warn("".concat(f, " is changing from ").concat(e ? "controlled" : "uncontrolled", " to ").concat(t, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
                    }
                    y.current = g
                }, [g, f]), [b, en.useCallback(function(e) {
                    if (g) {
                        var t, n = "function" == typeof e ? e(c) : e;
                        n !== c && (null == (t = h.current) || t.call(h, n))
                    } else v(e)
                }, [g, c, v, h])]
            }
            Symbol("RADIX:SYNC_STATE");
            var lG = en.createContext(void 0);

            function lQ(e) {
                var t = en.useContext(lG);
                return e || t || "ltr"
            }
            var l$ = "rovingFocusGroup.onEntryFocus",
                lZ = {
                    bubbles: !1,
                    cancelable: !0
                },
                lJ = "RovingFocusGroup",
                l0 = et((v = (p = et(nQ(m = lJ + "CollectionProvider"), 2))[0], h = p[1], b = (g = et(v(m, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], y = g[1], (x = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = er().useRef(null),
                        a = er().useRef(new Map).current;
                    return (0, X.jsx)(b, {
                        scope: t,
                        itemMap: a,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = m, S = aS(w = lJ + "CollectionSlot"), (C = er().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        a = tY(t, y(w, n).collectionRef);
                    return (0, X.jsx)(S, {
                        ref: a,
                        children: r
                    })
                })).displayName = w, E = "data-radix-collection-item", T = aS(N = lJ + "CollectionItemSlot"), (R = er().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        a = tU(e, ["scope", "children"]),
                        i = er().useRef(null),
                        o = tY(t, i),
                        l = y(N, n);
                    return er().useEffect(function() {
                        return l.itemMap.set(i, ew({
                                ref: i
                            }, a)),
                            function() {
                                l.itemMap.delete(i)
                            }
                    }), (0, X.jsx)(T, eS(ew({}, ex({}, E, "")), {
                        ref: o,
                        children: r
                    }))
                })).displayName = N, [{
                    Provider: x,
                    Slot: C,
                    ItemSlot: R
                }, function(e) {
                    var t = y(lJ + "CollectionConsumer", e);
                    return er().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(E, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, h]), 3),
                l1 = l0[0],
                l2 = l0[1],
                l4 = et(nQ(lJ, [l0[2]]), 2),
                l5 = l4[0],
                l3 = l4[1],
                l6 = et(l5(lJ), 2),
                l7 = l6[0],
                l8 = l6[1],
                l9 = en.forwardRef(function(e, t) {
                    return (0, X.jsx)(l1.Provider, {
                        scope: e.__scopeRovingFocusGroup,
                        children: (0, X.jsx)(l1.Slot, {
                            scope: e.__scopeRovingFocusGroup,
                            children: (0, X.jsx)(se, eS(ew({}, e), {
                                ref: t
                            }))
                        })
                    })
                });
            l9.displayName = lJ;
            var se = en.forwardRef(function(e, t) {
                    var n = e.__scopeRovingFocusGroup,
                        r = e.orientation,
                        a = e.loop,
                        i = e.dir,
                        o = e.currentTabStopId,
                        l = e.defaultCurrentTabStopId,
                        s = e.onCurrentTabStopIdChange,
                        c = e.onEntryFocus,
                        u = e.preventScrollOnEntryFocus,
                        d = void 0 !== u && u,
                        f = tU(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                        m = en.useRef(null),
                        p = tY(t, m),
                        v = lQ(i),
                        h = et(lY({
                            prop: o,
                            defaultProp: null != l ? l : null,
                            onChange: s,
                            caller: lJ
                        }), 2),
                        g = h[0],
                        b = h[1],
                        y = et(en.useState(!1), 2),
                        x = y[0],
                        w = y[1],
                        S = n2(c),
                        C = l2(n),
                        N = en.useRef(!1),
                        E = et(en.useState(0), 2),
                        T = E[0],
                        R = E[1];
                    return en.useEffect(function() {
                        var e = m.current;
                        if (e) return e.addEventListener(l$, S),
                            function() {
                                return e.removeEventListener(l$, S)
                            }
                    }, [S]), (0, X.jsx)(l7, {
                        scope: n,
                        orientation: r,
                        dir: v,
                        loop: void 0 !== a && a,
                        currentTabStopId: g,
                        onItemFocus: en.useCallback(function(e) {
                            return b(e)
                        }, [b]),
                        onItemShiftTab: en.useCallback(function() {
                            return w(!0)
                        }, []),
                        onFocusableItemAdd: en.useCallback(function() {
                            return R(function(e) {
                                return e + 1
                            })
                        }, []),
                        onFocusableItemRemove: en.useCallback(function() {
                            return R(function(e) {
                                return e - 1
                            })
                        }, []),
                        children: (0, X.jsx)(aE.div, eS(ew({
                            tabIndex: x || 0 === T ? -1 : 0,
                            "data-orientation": r
                        }, f), {
                            ref: p,
                            style: ew({
                                outline: "none"
                            }, e.style),
                            onMouseDown: lB(e.onMouseDown, function() {
                                N.current = !0
                            }),
                            onFocus: lB(e.onFocus, function(e) {
                                var t = !N.current;
                                if (e.target === e.currentTarget && t && !x) {
                                    var n = new CustomEvent(l$, lZ);
                                    if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                        var r = C().filter(function(e) {
                                            return e.focusable
                                        });
                                        sa([r.find(function(e) {
                                            return e.active
                                        }), r.find(function(e) {
                                            return e.id === g
                                        })].concat(eN(r)).filter(Boolean).map(function(e) {
                                            return e.ref.current
                                        }), d)
                                    }
                                }
                                N.current = !1
                            }),
                            onBlur: lB(e.onBlur, function() {
                                return w(!1)
                            })
                        }))
                    })
                }),
                st = "RovingFocusGroupItem",
                sn = en.forwardRef(function(e, t) {
                    var n = e.__scopeRovingFocusGroup,
                        r = e.focusable,
                        a = void 0 === r || r,
                        i = e.active,
                        o = e.tabStopId,
                        l = e.children,
                        s = tU(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                        c = n1(),
                        u = o || c,
                        d = l8(st, n),
                        f = d.currentTabStopId === u,
                        m = l2(n),
                        p = d.onFocusableItemAdd,
                        v = d.onFocusableItemRemove,
                        h = d.currentTabStopId;
                    return en.useEffect(function() {
                        if (a) return p(),
                            function() {
                                return v()
                            }
                    }, [a, p, v]), (0, X.jsx)(l1.ItemSlot, {
                        scope: n,
                        id: u,
                        focusable: a,
                        active: void 0 !== i && i,
                        children: (0, X.jsx)(aE.span, eS(ew({
                            tabIndex: f ? 0 : -1,
                            "data-orientation": d.orientation
                        }, s), {
                            ref: t,
                            onMouseDown: lB(e.onMouseDown, function(e) {
                                a ? d.onItemFocus(u) : e.preventDefault()
                            }),
                            onFocus: lB(e.onFocus, function() {
                                return d.onItemFocus(u)
                            }),
                            onKeyDown: lB(e.onKeyDown, function(e) {
                                if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                                if (e.target === e.currentTarget) {
                                    var t = function(e, t, n) {
                                        var r, a = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                        if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(a)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(a))) return sr[a]
                                    }(e, d.orientation, d.dir);
                                    if (void 0 !== t) {
                                        if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
                                        e.preventDefault();
                                        var n = m().filter(function(e) {
                                            return e.focusable
                                        }).map(function(e) {
                                            return e.ref.current
                                        });
                                        if ("last" === t) n.reverse();
                                        else if ("prev" === t || "next" === t) {
                                            "prev" === t && n.reverse();
                                            var r, a, i = n.indexOf(e.currentTarget);
                                            n = d.loop ? (r = n, a = i + 1, r.map(function(e, t) {
                                                return r[(a + t) % r.length]
                                            })) : n.slice(i + 1)
                                        }
                                        setTimeout(function() {
                                            return sa(n)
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
            sn.displayName = st;
            var sr = {
                ArrowLeft: "prev",
                ArrowUp: "prev",
                ArrowRight: "next",
                ArrowDown: "next",
                PageUp: "first",
                Home: "first",
                PageDown: "last",
                End: "last"
            };

            function sa(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = document.activeElement,
                    r = !0,
                    a = !1,
                    i = void 0;
                try {
                    for (var o, l = e[Symbol.iterator](); !(r = (o = l.next()).done); r = !0) {
                        var s = o.value;
                        if (s === n || (s.focus({
                                preventScroll: t
                            }), document.activeElement !== n)) return
                    }
                } catch (e) {
                    a = !0, i = e
                } finally {
                    try {
                        r || null == l.return || l.return()
                    } finally {
                        if (a) throw i
                    }
                }
            }

            function si(e) {
                var t = et(en.useState(void 0), 2),
                    n = t[0],
                    r = t[1];
                return nZ(function() {
                    if (e) {
                        r({
                            width: e.offsetWidth,
                            height: e.offsetHeight
                        });
                        var t = new ResizeObserver(function(t) {
                            if (Array.isArray(t) && t.length) {
                                var n, a, i = t[0];
                                if ("borderBoxSize" in i) {
                                    var o = i.borderBoxSize,
                                        l = Array.isArray(o) ? o[0] : o;
                                    n = l.inlineSize, a = l.blockSize
                                } else n = e.offsetWidth, a = e.offsetHeight;
                                r({
                                    width: n,
                                    height: a
                                })
                            }
                        });
                        return t.observe(e, {
                                box: "border-box"
                            }),
                            function() {
                                return t.unobserve(e)
                            }
                    }
                    r(void 0)
                }, [e]), n
            }

            function so(e) {
                var t = en.useRef({
                    value: e,
                    previous: e
                });
                return en.useMemo(function() {
                    return t.current.value !== e && (t.current.previous = t.current.value, t.current.value = e), t.current.previous
                }, [e])
            }
            var sl = function(e) {
                var t, n, r, a, i, o, l, s, c, u, d, f, m, p, v, h, g, b = e.present,
                    y = e.children,
                    x = (t = b, i = (a = et(en.useState(), 2))[0], o = a[1], l = en.useRef(null), s = en.useRef(t), c = en.useRef("none"), d = (u = et((n = t ? "mounted" : "unmounted", r = {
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
                    }, en.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], en.useEffect(function() {
                        var e = ss(l.current);
                        c.current = "mounted" === d ? e : "none"
                    }, [d]), nZ(function() {
                        var e = l.current,
                            n = s.current;
                        if (n !== t) {
                            var r = c.current,
                                a = ss(e);
                            t ? f("MOUNT") : "none" === a || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== a ? f("ANIMATION_OUT") : f("UNMOUNT"), s.current = t
                        }
                    }, [t, f]), nZ(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = ss(l.current).includes(CSS.escape(e.animationName));
                                    if (e.target === i && r && (f("ANIMATION_END"), !s.current)) {
                                        var a = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = a)
                                        })
                                    }
                                },
                                a = function(e) {
                                    e.target === i && (c.current = ss(l.current))
                                };
                            return i.addEventListener("animationstart", a), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", a), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [i, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: en.useCallback(function(e) {
                            l.current = e ? getComputedStyle(e) : null, o(e)
                        }, [])
                    }),
                    w = "function" == typeof y ? y({
                        present: x.isPresent
                    }) : en.Children.only(y),
                    S = tY(x.ref, (g = (h = null == (p = Object.getOwnPropertyDescriptor((m = w).props, "ref")) ? void 0 : p.get) && "isReactWarning" in h && h.isReactWarning) ? m.ref : (g = (h = null == (v = Object.getOwnPropertyDescriptor(m, "ref")) ? void 0 : v.get) && "isReactWarning" in h && h.isReactWarning) ? m.props.ref : m.props.ref || m.ref);
                return "function" == typeof y || x.isPresent ? en.cloneElement(w, {
                    ref: S
                }) : null
            };

            function ss(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            sl.displayName = "Presence";
            var sc = "Radio",
                su = et(nQ(sc), 2),
                sd = su[0],
                sf = su[1],
                sm = et(sd(sc), 2),
                sp = sm[0],
                sv = sm[1],
                sh = en.forwardRef(function(e, t) {
                    var n = e.__scopeRadio,
                        r = e.name,
                        a = e.checked,
                        i = void 0 !== a && a,
                        o = e.required,
                        l = e.disabled,
                        s = e.value,
                        c = void 0 === s ? "on" : s,
                        u = e.onCheck,
                        d = e.form,
                        f = tU(e, ["__scopeRadio", "name", "checked", "required", "disabled", "value", "onCheck", "form"]),
                        m = et(en.useState(null), 2),
                        p = m[0],
                        v = m[1],
                        h = tY(t, function(e) {
                            return v(e)
                        }),
                        g = en.useRef(!1),
                        b = !p || d || !!p.closest("form");
                    return (0, X.jsxs)(sp, {
                        scope: n,
                        checked: i,
                        disabled: l,
                        children: [(0, X.jsx)(aE.button, eS(ew({
                            type: "button",
                            role: "radio",
                            "aria-checked": i,
                            "data-state": sx(i),
                            "data-disabled": l ? "" : void 0,
                            disabled: l,
                            value: c
                        }, f), {
                            ref: h,
                            onClick: lB(e.onClick, function(e) {
                                i || null == u || u(), b && (g.current = e.isPropagationStopped(), g.current || e.stopPropagation())
                            })
                        })), b && (0, X.jsx)(sy, {
                            control: p,
                            bubbles: !g.current,
                            name: r,
                            value: c,
                            checked: i,
                            required: o,
                            disabled: l,
                            form: d,
                            style: {
                                transform: "translateX(-100%)"
                            }
                        })]
                    })
                });
            sh.displayName = sc;
            var sg = "RadioIndicator",
                sb = en.forwardRef(function(e, t) {
                    var n = e.__scopeRadio,
                        r = e.forceMount,
                        a = tU(e, ["__scopeRadio", "forceMount"]),
                        i = sv(sg, n);
                    return (0, X.jsx)(sl, {
                        present: r || i.checked,
                        children: (0, X.jsx)(aE.span, eS(ew({
                            "data-state": sx(i.checked),
                            "data-disabled": i.disabled ? "" : void 0
                        }, a), {
                            ref: t
                        }))
                    })
                });
            sb.displayName = sg;
            var sy = en.forwardRef(function(e, t) {
                var n = tH([e, t]),
                    r = n[0],
                    a = n.slice(1),
                    i = (r.__scopeRadio, r.control),
                    o = r.checked,
                    l = r.bubbles,
                    s = void 0 === l || l,
                    c = tU(r, ["__scopeRadio", "control", "checked", "bubbles"]),
                    u = et(a, 1)[0],
                    d = en.useRef(null),
                    f = tY(d, u),
                    m = so(o),
                    p = si(i);
                return en.useEffect(function() {
                    var e = d.current;
                    if (e) {
                        var t = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set;
                        if (m !== o && t) {
                            var n = new Event("click", {
                                bubbles: s
                            });
                            t.call(e, o), e.dispatchEvent(n)
                        }
                    }
                }, [m, o, s]), (0, X.jsx)(aE.input, eS(ew({
                    type: "radio",
                    "aria-hidden": !0,
                    defaultChecked: o
                }, c), {
                    tabIndex: -1,
                    ref: f,
                    style: eS(ew({}, c.style, p), {
                        position: "absolute",
                        pointerEvents: "none",
                        opacity: 0,
                        margin: 0
                    })
                }))
            });

            function sx(e) {
                return e ? "checked" : "unchecked"
            }
            sy.displayName = "RadioBubbleInput";
            var sw = ["ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight"],
                sS = "RadioGroup",
                sC = et(nQ(sS, [l3, sf]), 2),
                sN = sC[0];
            sC[1];
            var sE = l3(),
                sT = sf(),
                sR = et(sN(sS), 2),
                sj = sR[0],
                sk = sR[1],
                sA = en.forwardRef(function(e, t) {
                    var n = e.__scopeRadioGroup,
                        r = e.name,
                        a = e.defaultValue,
                        i = e.value,
                        o = e.required,
                        l = void 0 !== o && o,
                        s = e.disabled,
                        c = void 0 !== s && s,
                        u = e.orientation,
                        d = e.dir,
                        f = e.loop,
                        m = e.onValueChange,
                        p = tU(e, ["__scopeRadioGroup", "name", "defaultValue", "value", "required", "disabled", "orientation", "dir", "loop", "onValueChange"]),
                        v = sE(n),
                        h = lQ(d),
                        g = et(lY({
                            prop: i,
                            defaultProp: null != a ? a : null,
                            onChange: m,
                            caller: sS
                        }), 2),
                        b = g[0],
                        y = g[1];
                    return (0, X.jsx)(sj, {
                        scope: n,
                        name: r,
                        required: l,
                        disabled: c,
                        value: b,
                        onValueChange: y,
                        children: (0, X.jsx)(l9, eS(ew({
                            asChild: !0
                        }, v), {
                            orientation: u,
                            dir: h,
                            loop: void 0 === f || f,
                            children: (0, X.jsx)(aE.div, eS(ew({
                                role: "radiogroup",
                                "aria-required": l,
                                "aria-orientation": u,
                                "data-disabled": c ? "" : void 0,
                                dir: h
                            }, p), {
                                ref: t
                            }))
                        }))
                    })
                });
            sA.displayName = sS;
            var sL = "RadioGroupItem",
                sP = en.forwardRef(function(e, t) {
                    var n = e.__scopeRadioGroup,
                        r = e.disabled,
                        a = tU(e, ["__scopeRadioGroup", "disabled"]),
                        i = sk(sL, n),
                        o = i.disabled || r,
                        l = sE(n),
                        s = sT(n),
                        c = en.useRef(null),
                        u = tY(t, c),
                        d = i.value === a.value,
                        f = en.useRef(!1);
                    return en.useEffect(function() {
                        var e = function(e) {
                                sw.includes(e.key) && (f.current = !0)
                            },
                            t = function() {
                                return f.current = !1
                            };
                        return document.addEventListener("keydown", e), document.addEventListener("keyup", t),
                            function() {
                                document.removeEventListener("keydown", e), document.removeEventListener("keyup", t)
                            }
                    }, []), (0, X.jsx)(sn, eS(ew({
                        asChild: !0
                    }, l), {
                        focusable: !o,
                        active: d,
                        children: (0, X.jsx)(sh, eS(ew({
                            disabled: o,
                            required: i.required,
                            checked: d
                        }, s, a), {
                            name: i.name,
                            ref: u,
                            onCheck: function() {
                                return i.onValueChange(a.value)
                            },
                            onKeyDown: lB(function(e) {
                                "Enter" === e.key && e.preventDefault()
                            }),
                            onFocus: lB(a.onFocus, function() {
                                var e;
                                f.current && (null == (e = c.current) || e.click())
                            })
                        }))
                    }))
                });
            sP.displayName = sL;
            var sO = en.forwardRef(function(e, t) {
                var n = e.__scopeRadioGroup,
                    r = tU(e, ["__scopeRadioGroup"]),
                    a = sT(n);
                return (0, X.jsx)(sb, eS(ew({}, a, r), {
                    ref: t
                }))
            });
            sO.displayName = "RadioGroupIndicator";
            var sM = "Medium",
                sI = "Start",
                sD = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-600"
                },
                s_ = {
                    XSmall: "size-150",
                    Small: "size-200",
                    Medium: "size-250",
                    Large: "size-250"
                },
                sF = {
                    XSmall: "gap-medium",
                    Small: "gap-medium",
                    Medium: "gap-medium",
                    Large: "gap-large"
                },
                sz = {
                    XSmall: "gap-medium",
                    Small: "gap-large",
                    Medium: "gap-large"
                },
                sU = {
                    XSmall: "gap-small",
                    Small: "gap-medium",
                    Medium: "gap-medium"
                },
                sH = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium"
                },
                sW = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                sV = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                sB = (0, en.createContext)({
                    size: sM,
                    placement: sI
                }),
                sK = function() {
                    var e = (0, en.useContext)(sB);
                    if (!e) throw Error("Radio must be used within a RadioGroup");
                    return e
                },
                sq = er().forwardRef(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.groupLabel,
                        o = r.labelTooltip,
                        l = r.size,
                        s = r.placement,
                        c = r.isDisabled,
                        u = r.className,
                        d = r.children,
                        f = r.id,
                        m = tU(r, ["groupLabel", "labelTooltip", "size", "placement", "isDisabled", "className", "children", "id"]),
                        p = et(a, 1)[0],
                        v = lW(),
                        h = f || v,
                        g = null != l ? l : sM,
                        b = null != s ? s : sI,
                        y = (0, en.useMemo)(function() {
                            return {
                                size: g,
                                placement: b,
                                disabled: null != c && c
                            }
                        }, [g, b, c]),
                        x = i ? er().createElement("label", {
                            htmlFor: h,
                            className: tW("foundation-web-radio-group-label", sH[g], "content-default", !o && "padding-bottom-small")
                        }, i) : null,
                        w = x && o ? er().createElement("div", {
                            className: "flex items-center gap-xsmall padding-bottom-small"
                        }, x, er().createElement(lV, o)) : x;
                    return er().createElement(sB.Provider, {
                        value: y
                    }, er().createElement("div", {
                        className: tW("flex fill flex-col", sz[g])
                    }, w, er().createElement(sA, ew({
                        ref: p,
                        id: h,
                        className: tW("foundation-web-radio-group", "flex flex-col", sU[g], u)
                    }, m), d)))
                });
            sq.displayName = "RadioGroup";
            var sX = er().forwardRef(function(e, t) {
                var n, r = tH([e, t]),
                    a = r[0],
                    i = r.slice(1),
                    o = a.className,
                    l = a.value,
                    s = a.isDisabled,
                    c = a.label,
                    u = a["aria-label"],
                    d = a["aria-labelledby"],
                    f = a.hint,
                    m = a.id,
                    p = a.size,
                    v = a.placement,
                    h = tU(a, ["className", "value", "isDisabled", "label", "aria-label", "aria-labelledby", "hint", "id", "size", "placement"]),
                    g = et(i, 1)[0],
                    b = (0, en.useRef)(null),
                    y = (0, en.useRef)(null),
                    x = et((0, en.useState)(!1), 2),
                    w = x[0],
                    S = x[1],
                    C = sK(),
                    N = C.size,
                    E = C.placement,
                    T = C.disabled,
                    R = null != p ? p : N,
                    j = null != v ? v : E,
                    k = lW(),
                    A = m || k,
                    L = void 0 !== c && "" !== c,
                    P = "".concat(A, "Label"),
                    O = L ? P : d,
                    M = !!f,
                    I = s || T;
                return (0, en.useEffect)(function() {
                    var e = new ResizeObserver(function() {
                        var e = b.current,
                            t = y.current,
                            n = function(e) {
                                if (!e) return !1;
                                var t = parseFloat(getComputedStyle(e).lineHeight);
                                return Math.round(e.scrollHeight / t) > 1
                            };
                        S(n(e) || n(t))
                    });
                    return b.current && e.observe(b.current), y.current && e.observe(y.current),
                        function() {
                            return e.disconnect()
                        }
                }, [M, L]), er().createElement("div", {
                    className: tW("flex gap-medium", (ex(n = {}, tK, I), ex(n, "cursor-pointer", !I), ex(n, "flex-row", "Start" === j), ex(n, "flex-row-reverse", "End" === j), n))
                }, er().createElement(sP, ew({
                    ref: g,
                    className: tW("foundation-web-radio", tV, !I && "cursor-pointer", "padding-none shrink-0 grow-0 basis-auto flex items-center justify-center bg-none data-[state=checked]:bg-action-sub-emphasis radius-circle stroke-contrast-alpha stroke-standard", sF[R], sD[R], o),
                    disabled: I,
                    value: l,
                    id: A,
                    "aria-describedby": M ? "".concat(A, "Hint") : void 0,
                    "aria-label": u,
                    "aria-labelledby": O
                }, h), er().createElement(tB, null), er().createElement(sO, {
                    className: tW("radius-circle bg-inverse-action-sub-emphasis", s_[R])
                })), er().createElement("div", {
                    className: tW("flex fill flex-col width-full", {
                        "gap-xsmall": w,
                        "gap-none": !w,
                        "padding-top-xxsmall": "XSmall" !== R
                    })
                }, L && er().createElement("label", {
                    ref: b,
                    id: P,
                    htmlFor: A,
                    "aria-describedby": M ? "".concat(A, "Hint") : void 0,
                    className: tW(sW[R], "content-emphasis", !I && "cursor-pointer")
                }, c), M && er().createElement("div", {
                    ref: y,
                    id: "".concat(A, "Hint"),
                    className: tW(sV[R], "content-default")
                }, f)))
            });
            sX.displayName = "Radio";
            var sY = function(e) {
                    var t = e.isOpen,
                        n = e.onOpenChange,
                        r = e.options,
                        a = e.value,
                        i = e.onSelect,
                        o = (0, Q.useTranslation)().translate;
                    return (0, X.jsx)(lx, {
                        open: t,
                        onOpenChange: n,
                        children: (0, X.jsxs)(lw, {
                            largeScreenVariant: "center",
                            className: "trades-sheet",
                            mobilePortraitClassName: "trades-sheet-full-bleed",
                            closeLabel: o("Action.Close"),
                            children: [(0, X.jsx)(lC, {
                                children: o("Header.TradeQualityFilter")
                            }), (0, X.jsxs)(lS, {
                                children: [(0, X.jsx)(lE, {
                                    children: (0, X.jsx)("p", {
                                        className: "trade-quality-sheet-description",
                                        children: o("Message.TradeQualityMessage")
                                    })
                                }), (0, X.jsx)(sq, {
                                    value: a,
                                    onValueChange: i,
                                    placement: "End",
                                    size: "Medium",
                                    children: r.map(function(e) {
                                        return (0, X.jsx)(sX, {
                                            value: e.value,
                                            label: e.label
                                        }, e.value)
                                    })
                                })]
                            })]
                        })
                    })
                },
                sG = [{
                    value: eg.tradeStatusType.inbound,
                    labelKey: "Label.Received",
                    emptyTitleKey: "Label.YouHaveNoTradesRecieved",
                    emptySubtitleKey: "Label.AllOffersWillBeHere"
                }, {
                    value: eg.tradeStatusType.outbound,
                    labelKey: "Label.Sent",
                    emptyTitleKey: "Label.YouHaveNoTradesSent",
                    emptySubtitleKey: "Label.AllYourRequestsWillBeHere"
                }, {
                    value: eg.tradeStatusType.completed,
                    labelKey: "Label.Completed",
                    emptyTitleKey: "Label.YouHaveNoCompletedTrades",
                    emptySubtitleKey: "Label.AllCompletedTradesWillBeHere"
                }, {
                    value: eg.tradeStatusType.inactive,
                    labelKey: "Label.Closed",
                    emptyTitleKey: "Label.YouHaveNoClosedTrades",
                    emptySubtitleKey: "Label.AllClosedTradesWillBeHere"
                }],
                sQ = [{
                    value: eg.tradeQualityType.none,
                    labelKey: "Label.None"
                }, {
                    value: eg.tradeQualityType.low,
                    labelKey: "Label.Low"
                }, {
                    value: eg.tradeQualityType.medium,
                    labelKey: "Label.Medium"
                }, {
                    value: eg.tradeQualityType.high,
                    labelKey: "Label.High"
                }],
                s$ = function(e) {
                    var t, n = e.systemFeedbackService,
                        r = (0, Q.useTranslation)().translate,
                        a = nc(),
                        i = nu(),
                        o = (0, en.useMemo)(function() {
                            return eV()
                        }, []),
                        l = et((0, en.useState)(eg.tradeStatusType.inbound), 2),
                        s = l[0],
                        c = l[1],
                        u = et((0, en.useState)(eg.tradeQualityType.none), 2),
                        d = u[0],
                        f = u[1],
                        m = et((0, en.useState)(null), 2),
                        p = m[0],
                        v = m[1],
                        h = et((0, en.useState)(!1), 2),
                        g = h[0],
                        b = h[1],
                        y = et((0, en.useState)("list"), 2),
                        x = y[0],
                        w = y[1],
                        S = et((0, en.useState)(!1), 2),
                        C = S[0],
                        N = S[1],
                        E = et((0, en.useState)(!1), 2),
                        T = E[0],
                        R = E[1],
                        j = et((0, en.useState)(no), 2),
                        k = j[0],
                        A = j[1],
                        L = (0, en.useRef)(null),
                        P = (0, en.useRef)(null),
                        O = (0, en.useMemo)(function() {
                            return sG.map(function(e) {
                                return {
                                    value: e.value,
                                    label: r(e.labelKey)
                                }
                            })
                        }, [r]),
                        M = (0, en.useMemo)(function() {
                            return sQ.map(function(e) {
                                return {
                                    value: e.value,
                                    label: r(e.labelKey)
                                }
                            })
                        }, [r]),
                        I = null != (t = sG.find(function(e) {
                            return e.value === s
                        })) ? t : sG[0],
                        D = (0, en.useCallback)(function(e) {
                            var t;
                            (L.current = e ? e.id : null, e) ? (v(eS(ew({}, e), {
                                offers: void 0
                            })), b(!0), eX(null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id, e.id).then(function(t) {
                                if (t && L.current === e.id) {
                                    var n = eS(ew({}, t), {
                                        id: e.id,
                                        tradeStatusType: e.tradeStatusType,
                                        expiration: e.expiration,
                                        status: e.status
                                    });
                                    v(n), b(!1), tu(tr, "viewTrade", eS(ew({}, ty(n)), {
                                        tradeId: n.id,
                                        tradeStatusType: n.tradeStatusType
                                    }))
                                }
                            }).catch(function(e) {
                                tb("viewTrade", e), b(!1)
                            })) : v(null)
                        }, []),
                        _ = (0, en.useCallback)(function(e) {
                            c(e), v(null), L.current = null, P.current && (P.current.scrollTop = 0);
                            var t = new URL(window.location.href);
                            t.searchParams.set("tab", e), window.history.replaceState({}, "", t.toString()), a.loadFirstPage(e).then(function(e) {
                                e.length > 0 && D(e[0])
                            }).catch(function(t) {
                                tb("loadTradesList", t, {
                                    tab: e
                                }), n.warning(r("Error.FailedToLoadTradesList"))
                            })
                        }, [a, D, n, r]);
                    (0, en.useEffect)(function() {
                        ey(function() {
                            var e;
                            return eT(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return e = {
                                            url: "".concat(eg.urls.tradesApi, "/v1/trades/expire-outdated"),
                                            withCredentials: !0
                                        }, [4, ej.post(e)];
                                    case 1:
                                        return t.sent(), [2]
                                }
                            })
                        })().catch(function() {}), ey(function() {
                            var e;
                            return eT(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return e = {
                                            url: eg.urls.getSettings,
                                            withCredentials: !0
                                        }, [4, ej.get(e)];
                                    case 1:
                                        return [2, t.sent().data]
                                }
                            })
                        })().then(function(e) {
                            (null == e ? void 0 : e.tradeQualityFilter) && f(e.tradeQualityFilter)
                        }).catch(function() {});
                        var e, t, n = new URLSearchParams(window.location.search).get("tab");
                        _(null != (e = null == (t = sG.find(function(e) {
                            return e.value === n
                        })) ? void 0 : t.value) ? e : sG[0].value)
                    }, []);
                    var F = (0, en.useCallback)(function() {
                            a.loadNextPage().catch(function(e) {
                                tb("loadTradesList", e, {
                                    paged: !0
                                }), n.warning(r("Error.FailedToLoadTradesList"))
                            })
                        }, [a, n, r]),
                        z = (0, en.useCallback)(function() {
                            var e = P.current;
                            e && !a.loading && a.hasMore && e.scrollTop + e.offsetHeight >= e.scrollHeight - eg.tradesList.scrollBarLazyLoadDistancePx && F()
                        }, [F, a.loading, a.hasMore]);
                    (0, en.useEffect)(function() {
                        var e = P.current;
                        e && !a.loading && a.hasMore && !a.loadFailed && e.scrollHeight <= e.clientHeight + eg.tradesList.scrollBarLazyLoadDistancePx && F()
                    }, [a.trades, a.loading, a.hasMore, a.loadFailed, F]);
                    var U = function(e) {
                            D(e), w("detail"), tc(e9, "viewTrade")
                        },
                        H = function(e, t) {
                            var n;
                            tu("tradeProfileClick", t, {
                                tradeStatusType: e.tradeStatusType || s,
                                partnerId: null == (n = e.user) ? void 0 : n.id,
                                tradeId: e.id
                            })
                        },
                        W = function() {
                            R(!0), tc(e9, "tradeInfo")
                        },
                        V = i.window.replace(/[^a-z]/gi, "").toLowerCase().includes(eg.freeTradesWindow.month.toLowerCase()) ? "Message.FreeTradesLeftThisMonth" : "Label.FreeTradesRemaining";
                    return (0, X.jsxs)("div", {
                        className: "trades-react".concat(o ? " is-mobile" : ""),
                        children: [(!o || "list" === x) && (0, X.jsxs)("div", {
                            className: "col-xs-12 col-sm-4 trade-row-list",
                            children: [(0, X.jsxs)("div", {
                                className: "trades-header",
                                children: [(0, X.jsx)("h1", {
                                    children: r("Heading.TradesList")
                                }), (0, X.jsxs)("div", {
                                    className: "trades-header-actions",
                                    children: [(0, X.jsx)(t9, {
                                        onClick: W,
                                        icon: "icon-regular-circle-i",
                                        ariaLabel: r("Header.HowToTrade"),
                                        variant: "Utility",
                                        size: "Medium"
                                    }), (0, X.jsx)(t9, {
                                        onClick: function() {
                                            N(!0), tc(e9, "tradeQualityFilter")
                                        },
                                        icon: "icon-regular-gear",
                                        ariaLabel: r("Header.TradeQualityFilter"),
                                        variant: "Utility",
                                        size: "Medium"
                                    })]
                                })]
                            }), (0, X.jsx)(nT, {
                                options: O,
                                value: s,
                                onSelect: function(e) {
                                    var t = e === s;
                                    if (!t || !a.loading) {
                                        var n = t ? "refreshTradeCategory" : "switchTradeCategory";
                                        tc(e9, n, {
                                            category: e
                                        }), tu(ti, n, {
                                            filterType: "statusTab",
                                            value: e
                                        }), _(e)
                                    }
                                }
                            }), i.shouldShowQuota && (0, X.jsx)(l_, {
                                message: r(V, {
                                    number: i.remaining,
                                    maxNumber: i.total
                                })
                            }), i.shouldShowUpsell && !k && (0, X.jsx)(lF, {
                                title: r("Label.UnlockUnlimitedTrades"),
                                body: r("Message.CompleteAsManyTradesAsYouWantWithPlus"),
                                ctaLabel: r("Action.Subscribe"),
                                ctaHref: eg.urls.membership,
                                dismissLabel: r("Action.Close"),
                                onCtaClick: function() {
                                    tc(e9, "getPlusUpsell")
                                },
                                onDismiss: function() {
                                    nl(), A(!0), tu(to, "close", {
                                        banner: "freeTradesUpsell"
                                    })
                                }
                            }), (0, X.jsxs)("div", {
                                id: "trade-row-scroll-container",
                                ref: P,
                                onScroll: z,
                                children: [a.trades.map(function(e) {
                                    return (0, X.jsx)(nP, {
                                        trade: e,
                                        isSelected: (null == p ? void 0 : p.id) === e.id,
                                        onClick: U,
                                        onProfileClick: H
                                    }, e.id)
                                }), a.loading && (0, X.jsx)("div", {
                                    className: "flex justify-center margin-y-small",
                                    children: (0, X.jsx)(nt, {
                                        ariaLabel: r("Label.Loading", void 0, "Loading"),
                                        size: "Medium",
                                        variant: "Indeterminate"
                                    })
                                }), a.noResults && !a.loading && (0, X.jsx)(lL, {
                                    title: r(I.emptyTitleKey),
                                    subtitle: r(I.emptySubtitleKey),
                                    action: {
                                        label: r("Action.LearnMore"),
                                        onClick: W
                                    }
                                })]
                            })]
                        }), (!o || "detail" === x) && (0, X.jsx)("div", {
                            className: "col-xs-12 col-sm-8 trades-list-detail",
                            children: (0, X.jsx)(lA, {
                                trade: p,
                                detailLoading: g,
                                isMobile: o,
                                onBack: function() {
                                    w("list")
                                },
                                onProfileClick: H,
                                onTradeRemoved: function(e) {
                                    var t = (null == p ? void 0 : p.id) === e,
                                        n = a.trades.filter(function(t) {
                                            return t.id !== e
                                        });
                                    a.removeTrade(e), t && (n.length > 0 ? D(n[0]) : (D(null), w("list"))), z()
                                },
                                systemFeedbackService: n
                            })
                        }), (0, X.jsx)(lU, {
                            isOpen: T,
                            onOpenChange: R,
                            onShopClick: function() {
                                tc(e9, "shopLimiteds")
                            },
                            onLearnMoreClick: function() {
                                tu("tradeHowToTradeClick", "howToTrade")
                            }
                        }), (0, X.jsx)(sY, {
                            isOpen: C,
                            onOpenChange: N,
                            options: M,
                            value: d,
                            onSelect: function(e) {
                                f(e), ey(function() {
                                    var t;
                                    return eT(this, function(n) {
                                        switch (n.label) {
                                            case 0:
                                                return t = {
                                                    url: eg.urls.setTradeQuality,
                                                    withCredentials: !0
                                                }, [4, ej.post(t, {
                                                    tradeQualityFilter: e
                                                })];
                                            case 1:
                                                return n.sent(), [2]
                                        }
                                    })
                                })().catch(function() {}), tu(ti, "tradeQuality", {
                                    filterType: "tradeQuality",
                                    value: e
                                })
                            }
                        })]
                    })
                },
                sZ = new Set(["_self", "_parent", "_top"]),
                sJ = {
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                s0 = {
                    Standard: "content-emphasis",
                    Emphasis: "content-emphasis",
                    Inverse: "content-inverse-default"
                },
                s1 = (0, en.forwardRef)(function(e, t) {
                    var n, r, a, i = tH([e, t]),
                        o = i[0],
                        l = i.slice(1),
                        s = o.children,
                        c = o.className,
                        u = o.size,
                        d = o.color,
                        f = o.variant,
                        m = o.underline,
                        p = void 0 === m ? "hover" : m,
                        v = o.isExternal,
                        h = o.asChild,
                        g = tU(o, ["children", "className", "size", "color", "variant", "underline", "isExternal", "asChild"]),
                        b = et(l, 1)[0],
                        y = (n = null != (a = g.as) ? a : "a", r = "button" === g.as ? void 0 : g.target, void 0 !== v ? v : "button" !== n && void 0 !== r && !sZ.has(r)),
                        x = tW("foundation-web-link", "button" === g.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === (void 0 === f ? "Standalone" : f) || y) && "inline-flex items-center gap-xsmall", void 0 !== u && sJ[u], s0[void 0 === d ? "Emphasis" : d], "always" === p ? "underline" : "no-underline", "hover" === p && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", c),
                        w = y ? er().createElement("span", {
                            "aria-hidden": !0,
                            "data-testid": "foundation-web-icon",
                            className: tW("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
                        }) : null;
                    if (h) {
                        g.as;
                        var S = tU(g, ["as"]),
                            C = er().Children.only(s);
                        return er().isValidElement(C) ? er().createElement(tZ, eS(ew({
                            ref: b
                        }, S), {
                            className: x
                        }), er().cloneElement(C, {}, er().createElement(er().Fragment, null, C.props.children, w))) : null
                    }
                    if ("button" === g.as) {
                        g.as;
                        var N = g.type,
                            E = tU(g, ["as", "type"]);
                        return er().createElement("button", eS(ew({
                            ref: b,
                            type: null != N ? N : "button"
                        }, E), {
                            className: x
                        }), s, w)
                    }
                    g.as;
                    var T = tU(g, ["as"]);
                    return er().createElement("a", eS(ew({
                        ref: b
                    }, T), {
                        className: x
                    }), s, w)
                });
            s1.displayName = "Link";
            var s2 = function() {
                    var e = et((0, en.useState)(void 0), 2),
                        t = e[0],
                        n = e[1];
                    return (0, en.useEffect)(function() {
                        var e = !0;
                        return e$().then(function(t) {
                                if (e) {
                                    var r;
                                    n(null != (r = null == t ? void 0 : t.tradeEligibility) ? r : null)
                                }
                            }).catch(function() {
                                e && n(null)
                            }),
                            function() {
                                e = !1
                            }
                    }, []), {
                        isLoaded: void 0 !== t,
                        isRequired: e2(t)
                    }
                },
                s4 = function(e) {
                    var t, n, r = et((0, en.useState)(void 0), 2),
                        a = r[0],
                        i = r[1];
                    return (0, en.useEffect)(function() {
                        if (null != e && !(e <= 0)) {
                            var t = !0;
                            return ey(function() {
                                    var t, n, r;
                                    return eT(this, function(a) {
                                        switch (a.label) {
                                            case 0:
                                                return n = {
                                                    url: "".concat(eg.urls.tradesApi, "/v2/users/").concat(e, "/can-trade-with"),
                                                    withCredentials: !0
                                                }, [4, ej.get(n)];
                                            case 1:
                                                return [2, null != (t = null == (r = a.sent().data) ? void 0 : r.currencyTransferEligibility) ? t : null]
                                        }
                                    })
                                })().then(function(e) {
                                    t && i(e)
                                }).catch(function() {
                                    t && i(null)
                                }),
                                function() {
                                    t = !1
                                }
                        }
                    }, [e]), {
                        isLoaded: void 0 !== a,
                        canSend: null == (t = null == a ? void 0 : a.canSend) || t,
                        canRequest: null == (n = null == a ? void 0 : a.canRequest) || n
                    }
                },
                s5 = eg.maxItemsPerSide,
                s3 = eg.tradeErrors,
                s6 = function(e) {
                    for (var t = [], n = 0; n < s5; n += 1) e[n] ? t.push({
                        type: "item",
                        tradableItem: e[n]
                    }) : 0 === n || e[n - 1] ? t.push({
                        type: "add-item"
                    }) : t.push({
                        type: "empty"
                    });
                    return t
                },
                s7 = function(e) {
                    return eS(ew({}, e), {
                        slots: s6(e.items)
                    })
                },
                s8 = function(e) {
                    var t = (0, Q.useTranslation)().translate,
                        n = ef(),
                        r = n.route,
                        a = n.navigate,
                        i = (0, en.useRef)(function() {}),
                        o = nK(e, {
                            onVerificationSuccess: function() {
                                i.current()
                            },
                            onChallengeAbandoned: function() {}
                        }),
                        l = et((0, en.useState)([]), 2),
                        s = l[0],
                        c = l[1],
                        u = et((0, en.useState)(!1), 2),
                        d = u[0],
                        f = u[1],
                        m = et((0, en.useState)(null), 2),
                        p = m[0],
                        v = m[1],
                        h = et((0, en.useState)(null), 2),
                        g = h[0],
                        b = h[1],
                        y = et((0, en.useState)(null), 2),
                        x = y[0],
                        w = y[1],
                        S = et((0, en.useState)(!1), 2),
                        C = S[0],
                        N = S[1],
                        E = et((0, en.useState)(!1), 2),
                        T = E[0],
                        R = E[1],
                        j = et((0, en.useState)(null), 2),
                        k = j[0],
                        A = j[1],
                        L = et((0, en.useState)(!1), 2),
                        P = L[0],
                        O = L[1],
                        M = et((0, en.useState)(!1), 2),
                        I = M[0],
                        D = M[1],
                        _ = et((0, en.useState)(void 0), 2),
                        F = _[0],
                        z = _[1],
                        U = et((0, en.useState)(!1), 2),
                        H = U[0],
                        W = U[1],
                        V = nu(),
                        B = s4(null == g ? void 0 : g.id),
                        K = s2(),
                        q = (0, en.useRef)([]),
                        X = (0, en.useRef)(null),
                        Y = (0, en.useRef)(null),
                        G = (0, en.useRef)({}),
                        $ = (0, en.useRef)(!1),
                        Z = (0, en.useRef)(!1),
                        J = (0, en.useRef)(function() {}),
                        ee = (0, en.useRef)(function() {}),
                        er = (0, en.useCallback)(function(e) {
                            q.current = e, c(e)
                        }, []),
                        ea = (0, en.useCallback)(function() {
                            w(null)
                        }, []),
                        ei = (0, en.useCallback)(function(e) {
                            e.id && G.current[e.id] && (G.current[e.id] = null)
                        }, []),
                        eo = function(e) {
                            return q.current.find(function(t) {
                                return t.user.id === e
                            })
                        },
                        el = (0, en.useCallback)(function(e) {
                            var t = eo(e.userId);
                            return !!(null == t ? void 0 : t.items.some(function(t) {
                                return t.id === e.id
                            }))
                        }, []),
                        es = (0, en.useCallback)(function(e) {
                            var t = eo(e);
                            return !!(t && t.items.length >= s5)
                        }, []),
                        ec = (0, en.useCallback)(function(e) {
                            return el(e) || es(e.userId) || !!e.isOnHold
                        }, [el, es]),
                        eu = (0, en.useCallback)(function(e) {
                            return !!(e.id && G.current[e.id])
                        }, []),
                        ed = (0, en.useCallback)(function(e) {
                            return nV(e.id ? G.current[e.id] : null, t)
                        }, [t]),
                        ep = (0, en.useCallback)(function(e) {
                            var t = eo(e.userId);
                            !t || t.items.length >= s5 || t.items.some(function(t) {
                                return t.id === e.id
                            }) || e.isOnHold || (er(q.current.map(function(t) {
                                return t.user.id === e.userId ? s7(eS(ew({}, t), {
                                    items: eN(t.items).concat([e])
                                })) : s7(eS(ew({}, t), {
                                    items: t.items.filter(function(t) {
                                        return t.id !== e.id
                                    })
                                }))
                            })), ei(e), ea())
                        }, [ei, ea, er]),
                        ev = (0, en.useCallback)(function(e) {
                            er(q.current.map(function(t) {
                                return s7(eS(ew({}, t), {
                                    items: t.items.filter(function(t) {
                                        return t.id !== e.id
                                    })
                                }))
                            })), ei(e), ea()
                        }, [ei, ea, er]),
                        eh = (0, en.useCallback)(function(e) {
                            el(e) ? (ev(e), tc(te, "itemRemoved")) : (ep(e), tc(te, "itemAdded"))
                        }, [ep, el, ev]),
                        eb = B.isLoaded && !B.canRequest,
                        ex = (0, en.useRef)(eb);
                    ex.current = eb, (0, en.useEffect)(function() {
                        if (eb) {
                            var e, t = null == (e = X.current) ? void 0 : e.id;
                            null != t && q.current.some(function(e) {
                                return e.user.id === t && null !== e.robux
                            }) && er(q.current.map(function(e) {
                                return e.user.id === t ? eS(ew({}, e), {
                                    robux: null
                                }) : e
                            }))
                        }
                    }, [er, eb, s]);
                    var eC = (0, en.useCallback)(function(e, t) {
                            if (e !== (null == (n = X.current) ? void 0 : n.id) || !ex.current) {
                                var n, r = t.replace(/[^0-9]/g, ""),
                                    a = "" === r ? null : parseInt(r, 10);
                                0 === a && (a = null), er(q.current.map(function(t) {
                                    return t.user.id === e ? eS(ew({}, t), {
                                        robux: a
                                    }) : t
                                }))
                            }
                        }, [er]),
                        eE = (0, en.useCallback)(function(e) {
                            e.robux && e.robux > 0 && tc(te, "robuxAdded")
                        }, []),
                        eR = function() {
                            var e = q.current.map(function(e) {
                                    return {
                                        userId: e.user.id,
                                        robux: e.robux ? parseInt(String(e.robux), 10) : 0,
                                        collectibleItemInstanceIds: e.items.map(function(e) {
                                            return e.id
                                        })
                                    }
                                }),
                                t = e.find(function(e) {
                                    var t;
                                    return e.userId === (null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id)
                                }),
                                n = e.find(function(e) {
                                    var t;
                                    return e.userId !== (null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id)
                                });
                            return {
                                senderOffer: t,
                                recipientOffer: eS(ew({}, n), {
                                    robux: ex.current ? 0 : n.robux
                                })
                            }
                        },
                        eA = function() {
                            return q.current.some(function(e) {
                                return !!(e.robux && e.robux > 0)
                            })
                        },
                        eL = function(e) {
                            var n, r, a = Math.ceil((null != (n = e.ExpirationTimeInMinutes) ? n : 0) / 60),
                                i = t(eg.economicRestrictionsViolationLabels[null != (r = e.FailureReason) ? r : ""]);
                            A(a > 24 ? t("Text.EconomicRestrictionsDaysGeneral", {
                                violation: i,
                                day: Math.ceil(a / 24)
                            }) : t("Text.EconomicRestrictionsHoursGeneral", {
                                violation: i,
                                hour: a
                            }))
                        },
                        eP = function(e) {
                            var t, n;
                            switch (null != (t = null == (n = e6(e)) ? void 0 : n.code) ? t : e0(e)[0]) {
                                case s3.unauthorized:
                                    return "unauthorized";
                                case s3.userCannotTrade:
                                    return "userCannotTrade";
                                case s3.userPrivacyTooStrict:
                                    return "userPrivacyTooStrict";
                                case s3.invalidUserAssets:
                                    return "invalidUserAssets";
                                case s3.tradeUnbalanced:
                                    return "tradeUnbalanced";
                                case s3.tradeQualityInsufficient:
                                    return "tradeQualityInsufficient";
                                case s3.insufficientRobux:
                                    return "insufficientRobux";
                                case s3.tooManyRobux:
                                    return "tooManyRobux";
                                case s3.robuxRequiresPlus:
                                    return "robuxRequiresPlus";
                                case s3.tradeFrictionEncountered:
                                    return "tradeFrictionEncountered";
                                default:
                                    return "unknown"
                            }
                        },
                        eO = function(n) {
                            $.current ? e.warning(t("Response.VerificationError")) : (J.current = n, W(!0))
                        },
                        eM = function(n) {
                            e7(n).then(function(n) {
                                if ("ageCheck" === n) return void eO(function() {
                                    i.current()
                                });
                                if ("upsell" === n) {
                                    z(void 0), D(!0);
                                    return
                                }
                                e.warning(t("Error.TradeUsersCannotTrade"))
                            }).catch(function() {
                                e.warning(t("Error.TradeUsersCannotTrade"))
                            })
                        },
                        eI = function(n) {
                            var r, a = e6(n),
                                i = null != (r = null == a ? void 0 : a.code) ? r : e0(n)[0];
                            switch (i) {
                                case s3.unauthorized:
                                    e.warning(t("Error.TradeUnauthorized"));
                                    break;
                                case s3.userCannotTrade:
                                    eM(n);
                                    break;
                                case s3.userPrivacyTooStrict:
                                    e.warning((null == a ? void 0 : a.field) === "sender" ? t("Error.YourPrivacyTooStrict") : t("Error.PartnerPrivacyTooStrict"));
                                    break;
                                case s3.invalidUserAssets:
                                    break;
                                case s3.tradeUnbalanced:
                                    w(t("Error.TradeUnbalanced", {
                                        ratio: eg.minValueRatio
                                    }));
                                    break;
                                case s3.tradeQualityInsufficient:
                                    w(t("Error.TradeQualityInsufficient", {
                                        minValue: (0, ek.formatNumber)(Number(null == a ? void 0 : a.fieldData) || 0)
                                    }));
                                    break;
                                case s3.insufficientRobux:
                                    w(t("Error.YouDoNotHaveEnoughRobux"));
                                    break;
                                case s3.tooManyRobux:
                                    w(t((null == a ? void 0 : a.field) === "sender" ? "Error.RequestHasTooManyRobux" : "Error.OfferHasTooManyRobux", {
                                        percent: eg.maxRobuxAsPercentOfValue
                                    }));
                                    break;
                                case s3.robuxRequiresPlus:
                                    e.warning(t("Message.YouCanOnlyRequestRobuxFromPlusUsers", void 0, "This user needs Roblox Plus to send Robux as part of the trade"));
                                    break;
                                case s3.tradeFrictionEncountered:
                                    nU().then(function(e) {
                                        e ? o.start() : O(!0)
                                    }).catch(function() {
                                        O(!0)
                                    });
                                    break;
                                default:
                                    e.warning(nW(null != i ? [i] : [], t))
                            }
                        },
                        eD = (0, en.useCallback)(function() {
                            a({
                                view: "list",
                                tab: eg.tradeStatusType.outbound
                            })
                        }, [a]),
                        e_ = (0, en.useCallback)(function() {
                            var n, r, a = q.current,
                                i = null !== Y.current,
                                o = eR();
                            N(!0);
                            var l = a.find(function(e) {
                                    var t;
                                    return e.user.id === (null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id)
                                }),
                                s = eS(ew({}, ty({
                                    offers: [a.find(function(e) {
                                        var t;
                                        return e.user.id !== (null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id)
                                    }), l]
                                })), {
                                    hasRobux: eA(),
                                    partnerId: null == (r = X.current) ? void 0 : r.id
                                }),
                                c = i ? "counter" : "newTrade";
                            (i ? (n = Y.current, ey(function() {
                                var e, t;
                                return eT(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return e = {
                                                url: "".concat(eg.urls.tradesApi, "/v2/trades/").concat(n, "/counter"),
                                                withCredentials: !0
                                            }, [4, ej.post(e, o)];
                                        case 1:
                                            return [2, null != (t = r.sent().data) ? t : {}]
                                    }
                                })
                            })()) : ey(function() {
                                var e, t;
                                return eT(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return e = {
                                                url: "".concat(eg.urls.tradesApi, "/v2/trades/send"),
                                                withCredentials: !0
                                            }, [4, ej.post(e, o)];
                                        case 1:
                                            return [2, null != (t = n.sent().data) ? t : {}]
                                    }
                                })
                            })()).then(function(n) {
                                if (N(!1), void 0 !== n.FailureReason && void 0 !== n.ExpirationTimeInMinutes) return void eL(n);
                                var r = eS(ew({}, s), {
                                    success: !0
                                });
                                (null == n ? void 0 : n.tradeId) && (r.tradeId = n.tradeId), tc(tt, c, r);
                                var a = tx();
                                tu(i ? "tradeCountered" : "tradeInitiated", c, eS(ew({}, r), {
                                    entrySource: a.entrySource,
                                    referrer: a.referrer
                                })), e.success(t(i ? "Message.TradeCounteredSuccess" : "Message.TradeSentSuccess")), eZ(), eD()
                            }, function(e) {
                                tc(tt, c, eS(ew({}, s), {
                                    success: !1,
                                    reason: eP(e)
                                })), tb(i ? "counterTrade" : "sendTrade", e, {
                                    reason: eP(e)
                                }), N(!1), eI(e)
                            })
                        }, [eD, e, t]);
                    i.current = e_;
                    var ez = (0, en.useCallback)(function() {
                        if ($.current = !1, K.isRequired && !Z.current) return void eO(function() {
                            ee.current()
                        });
                        if (V.isOutOfTrades) {
                            z(void 0), D(!0);
                            return
                        }
                        if (B.isLoaded && !B.canSend && eA()) {
                            z("Title.TradeWithRobuxWithPlus"), D(!0);
                            return
                        }((ea(), q.current.length > 0 && q.current.every(function(e) {
                            return e.items.length > 0
                        })) ? !q.current.every(function(e) {
                            return eF(e.robux)
                        }) && (w(t("Error.InvalidRobux")), 1) : (w(t("Label.OffersNeedItems")), 1)) || (ea(), G.current = {}, R(!0))
                    }, [K.isRequired, ea, B.canSend, B.isLoaded, t, V.isOutOfTrades]);
                    ee.current = ez;
                    var eU = (0, en.useCallback)(function() {
                            R(!1)
                        }, []),
                        eW = (0, en.useCallback)(function() {
                            R(!1), e_()
                        }, [e_]),
                        eV = (0, en.useCallback)(function() {
                            A(null)
                        }, []),
                        eB = (0, en.useCallback)(function() {
                            O(!1)
                        }, []),
                        eq = (0, en.useCallback)(function() {
                            D(!1), z(void 0)
                        }, []),
                        eY = (0, en.useCallback)(function() {
                            W(!1)
                        }, []),
                        eG = (0, en.useCallback)(function(e, n, r) {
                            var a, i = e.id === (null == (a = (0, em.authenticatedUser)()) ? void 0 : a.id);
                            return s7({
                                isMyOffer: i,
                                label: t(i ? "Label.YourOffer" : "Label.YourRequest"),
                                robux: null != n ? n : null,
                                items: r || [],
                                slots: [],
                                user: e
                            })
                        }, [t]),
                        eQ = (0, en.useCallback)(function(e, t) {
                            return ey(function() {
                                var n, r;
                                return eT(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            if (!e.length || !t) return [2];
                                            return n = new Set(e), [4, ey(function() {
                                                var e, n, r, a;
                                                return eT(this, function(i) {
                                                    switch (i.label) {
                                                        case 0:
                                                            if (!t || t <= 0) return [2, []];
                                                            e = [], i.label = 1;
                                                        case 1:
                                                            i.trys.push([1, 6, , 7]), i.label = 2;
                                                        case 2:
                                                            return [4, eJ(t, {
                                                                cursor: n
                                                            })];
                                                        case 3:
                                                            a = i.sent(), (r = e).push.apply(r, eN(a.items)), n = a.nextPageCursor || void 0, i.label = 4;
                                                        case 4:
                                                            if (n) return [3, 2];
                                                            i.label = 5;
                                                        case 5:
                                                            return [3, 7];
                                                        case 6:
                                                            return i.sent(), [2, e];
                                                        case 7:
                                                            return [2, e]
                                                    }
                                                })
                                            })()];
                                        case 1:
                                            if (!(r = a.sent().filter(function(e) {
                                                    return n.has(e.collectibleItemInstanceId)
                                                }).slice(0, s5).map(function(e) {
                                                    return eS(ew({}, e), {
                                                        userId: t,
                                                        id: e.collectibleItemInstanceId
                                                    })
                                                })).length) return [2];
                                            return er(q.current.map(function(e) {
                                                return e.user.id === t ? s7(eS(ew({}, e), {
                                                    items: eN(e.items).concat(eN(r))
                                                })) : e
                                            })), r.forEach(ei), [2]
                                    }
                                })
                            })()
                        }, [ei, er]),
                        e1 = (0, en.useCallback)(function() {
                            if ("u" > typeof URLSearchParams) {
                                var e = new URLSearchParams(window.location.search),
                                    t = function(t) {
                                        return (e.get(t) || "").split(",").map(function(e) {
                                            return e.trim()
                                        }).filter(Boolean)
                                    },
                                    n = t("oitems"),
                                    r = t("ritems");
                                if (n.length) {
                                    var a = q.current.find(function(e) {
                                        return e.isMyOffer
                                    });
                                    eQ(n, null == a ? void 0 : a.user.id).catch(function(e) {
                                        tb("addItemsFromUrl", e)
                                    })
                                }
                                if (r.length) {
                                    var i = q.current.find(function(e) {
                                        return !e.isMyOffer
                                    });
                                    eQ(r, null == i ? void 0 : i.user.id).catch(function(e) {
                                        tb("addItemsFromUrl", e)
                                    })
                                }
                            }
                        }, [eQ]),
                        e5 = (0, en.useCallback)(function(n) {
                            ey(function() {
                                var e, t, r, a;
                                return eT(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            if (!n || n <= 0) throw Error("Invalid user id");
                                            return t = {
                                                url: "".concat(eg.urls.usersApi, "/v1/users"),
                                                withCredentials: !0
                                            }, [4, ej.post(t, {
                                                userIds: [n]
                                            })];
                                        case 1:
                                            if (!(a = null == (r = i.sent().data) || null == (e = r.data) ? void 0 : e[0])) throw Error("User not found");
                                            return [2, {
                                                id: a.id,
                                                name: a.name,
                                                displayName: a.displayName,
                                                nameForDisplay: eK(a.displayName, a.name)
                                            }]
                                    }
                                })
                            })().then(function(e) {
                                tT("openNewTrade: loaded partner", e);
                                var t, n = null != (t = (0, em.authenticatedUser)()) ? t : {},
                                    r = n.id,
                                    a = n.name,
                                    i = n.displayName,
                                    o = {
                                        id: r,
                                        name: a,
                                        displayName: i,
                                        nameForDisplay: eK(i, a)
                                    },
                                    l = [eG(e, null, []), eG(o, null, [])];
                                b(e), X.current = e, er(l), f(!0), e1()
                            }).catch(function(n) {
                                tR("openNewTrade: getUserById failed", n), tb("loadTradePartner", n), v(t("Message.InvalidUser")), e.warning(t("Message.InvalidUser"))
                            })
                        }, [e1, er, eG, e, t]),
                        e3 = (0, en.useCallback)(function(e) {
                            tT("openNewTrade: userId=", e, "me=", null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id), er([]), Y.current = null, f(!1), v(null);
                            var t, n = eg.canTradeWithStatus,
                                r = eg.urls;
                            Promise.all([ey(function() {
                                var t, n;
                                return eT(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return t = {
                                                url: "".concat(eg.urls.tradesApi, "/v1/users/").concat(e, "/can-trade-with"),
                                                withCredentials: !0
                                            }, [4, ej.get(t)];
                                        case 1:
                                            return [2, null != (n = r.sent().data) ? n : null]
                                    }
                                })
                            })(), e$().catch(function() {
                                return null
                            })]).then(function(t) {
                                var a = et(t, 2),
                                    i = a[0],
                                    o = a[1],
                                    l = null == i ? void 0 : i.status;
                                (tT("openNewTrade: canTradeWith status=", l, "tradeEligibility=", null == o ? void 0 : o.tradeEligibility), l === n.canTrade || e2(l) || e4(l)) ? e5(e): l === n.senderCannotTrade ? e2(null == o ? void 0 : o.tradeEligibility) || e4(null == o ? void 0 : o.tradeEligibility) || eH(null == o ? void 0 : o.freeTradesAllowance) ? e5(e) : window.location.href = r.membership : window.location.href = l && l !== n.cannotTradeWithSelf && l !== n.unknownError ? r.forbidden : r.badRequest
                            }).catch(function(e) {
                                tR("openNewTrade: canTradeWith failed", e), tb("canTradeWith", e), window.location.href = r.badRequest
                            })
                        }, [er, e5]),
                        e8 = (0, en.useCallback)(function(n) {
                            var r;
                            tT("openCounterTrade: tradeId=", n), er([]), Y.current = n, f(!1), v(null), eX(null == (r = (0, em.authenticatedUser)()) ? void 0 : r.id, n).then(function(e) {
                                if (tT("openCounterTrade: loaded trade", e), !e || !e.offers) {
                                    tR("openCounterTrade: trade has no offers", e), v(t("Error.TradeUnknownError"));
                                    return
                                }
                                if (e.offers.some(function(e) {
                                        return !e.user
                                    })) {
                                    tR("openCounterTrade: trade has a moderated/null participant", e), v(t("Error.TradeUnknownError"));
                                    return
                                }
                                var n, r, a = e.offers.map(function(t) {
                                        var n, r, a = t.items.map(function(e) {
                                            return eS(ew({}, e), {
                                                id: e.collectibleItemInstanceId,
                                                userId: t.user.id
                                            })
                                        });
                                        return eG(eS(ew({}, t.user), {
                                            nameForDisplay: null != (n = null == (r = e.user) ? void 0 : r.nameForDisplay) ? n : t.user.nameForDisplay
                                        }), t.robux, a)
                                    }),
                                    i = null != (n = null == (r = a.find(function(e) {
                                        return !e.isMyOffer
                                    })) ? void 0 : r.user) ? n : null;
                                b(i), X.current = i, er(a), f(!0)
                            }).catch(function(n) {
                                tR("openCounterTrade: getTrade failed", n), tb("openCounterTrade", n), v(t("Error.TradeUnknownError")), e.warning(t("Error.TradeUnknownError"))
                            })
                        }, [er, eG, e, t]);
                    return (0, en.useEffect)(function() {
                        tT("useTradeRequest init effect for route", r), "create" === r.view && r.userId ? e3(r.userId) : "counter" === r.view && r.tradeId ? e8(r.tradeId) : tR("useTradeRequest: route missing required params", r)
                    }, [r.view, r.userId, r.tradeId]), {
                        loaded: d,
                        initError: p,
                        partner: g,
                        offers: s,
                        error: x,
                        tradePending: C,
                        isCounterTrade: null !== Y.current,
                        isRobuxAmountValid: eF,
                        toggleItem: eh,
                        removeItem: ev,
                        setRobux: eC,
                        onRobuxBlur: eE,
                        isItemInOffers: el,
                        isItemUnavailable: ec,
                        doesItemHaveError: eu,
                        getItemErrorReason: ed,
                        isPartnerRobuxLocked: eb,
                        confirmSendOpen: T,
                        requestSend: ez,
                        cancelSend: eU,
                        confirmSend: eW,
                        economicBody: k,
                        dismissEconomic: eV,
                        verificationRedirectOpen: P,
                        dismissVerificationRedirect: eB,
                        plusUpsellOpen: I,
                        plusUpsellTitleKey: F,
                        dismissPlusUpsell: eq,
                        ageCheckPromptOpen: H,
                        dismissAgeCheckPrompt: eY,
                        startAgeCheck: function() {
                            W(!1), $.current = !0;
                            var n = null === Y.current ? "send-trade" : "counter-trade";
                            nz(n).then(function(e) {
                                e && (Z.current = !0, J.current())
                            }).catch(function(r) {
                                tR("startAgeCheck: FAE flow failed", r), tb("facialAgeEstimation", r, {
                                    source: n
                                }), e.warning(t("Response.VerificationError"))
                            })
                        }
                    }
                },
                s9 = eg.getTradableItemsLimit,
                ce = function(e) {
                    var t = et((0, en.useState)([]), 2),
                        n = t[0],
                        r = t[1],
                        a = et((0, en.useState)(!1), 2),
                        i = a[0],
                        o = a[1],
                        l = et((0, en.useState)(!1), 2),
                        s = l[0],
                        c = l[1],
                        u = et((0, en.useState)(""), 2),
                        d = u[0],
                        f = u[1],
                        m = et((0, en.useState)(""), 2),
                        p = m[0],
                        v = m[1],
                        h = et((0, en.useState)(!1), 2),
                        g = h[0],
                        b = h[1],
                        y = et((0, en.useState)(!1), 2),
                        x = y[0],
                        w = y[1],
                        S = et((0, en.useState)(1), 2),
                        C = S[0],
                        N = S[1],
                        E = (0, Q.useDebounce)(p.trim(), eg.inventorySearchDebounceMs),
                        T = (0, en.useRef)(window.innerWidth < 991 ? 12 : 10),
                        R = (0, en.useRef)([]),
                        j = (0, en.useRef)(0),
                        k = (0, en.useRef)(null),
                        A = (0, en.useRef)(0),
                        L = (0, en.useCallback)(function() {
                            var e = T.current,
                                t = j.current * e,
                                n = R.current;
                            r(n.slice(t, t + e)), b(j.current > 0), w(n.length > t + e || null !== k.current), N(j.current + 1)
                        }, []),
                        P = (0, en.useCallback)(function(t, n, r) {
                            return ey(function() {
                                var a;
                                return eT(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            return [4, eJ(e, {
                                                itemTargetType: t || void 0,
                                                cursor: k.current || void 0,
                                                limit: s9,
                                                search: n || void 0
                                            })];
                                        case 1:
                                            if (a = i.sent(), A.current !== r) return [2, !1];
                                            return R.current = eN(R.current).concat(eN(a.items)), k.current = a.nextPageCursor, [2, !0]
                                    }
                                })
                            })()
                        }, [e]),
                        O = (0, en.useCallback)(function(t, n) {
                            var a = A.current + 1;
                            A.current = a, R.current = [], j.current = 0, k.current = null, r([]), b(!1), w(!1), N(1), c(!1), o(!0), P(t, n, a).then(function(e) {
                                e && (L(), o(!1))
                            }).catch(function(t) {
                                A.current === a && (tR("useInventoryPager: failed to load inventory for user", e, t), o(!1), c(!0))
                            })
                        }, [P, L, e]);
                    (0, en.useEffect)(function() {
                        O("", "")
                    }, [e]);
                    var M = (0, en.useRef)(E);
                    (0, en.useEffect)(function() {
                        M.current !== E && (M.current = E, O(d, E))
                    }, [E, d, O]);
                    var I = (0, en.useCallback)(function(e) {
                            f(e), O(e, E)
                        }, [E, O]),
                        D = (0, en.useCallback)(function() {
                            if (!i) {
                                var t = T.current,
                                    n = (j.current + 1) * t,
                                    r = n + t,
                                    a = R.current;
                                if (a.length >= r || null === k.current && a.length > n) {
                                    j.current += 1, L();
                                    return
                                }
                                if (null !== k.current) {
                                    var l = A.current;
                                    o(!0), ey(function() {
                                        return eT(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    if (!(R.current.length < r && null !== k.current)) return [3, 2];
                                                    return [4, P(d, E, l)];
                                                case 1:
                                                    if (!e.sent()) return [2];
                                                    return [3, 0];
                                                case 2:
                                                    return [2]
                                            }
                                        })
                                    })().then(function() {
                                        A.current === l && (R.current.length > n && (j.current += 1), L(), o(!1))
                                    }).catch(function(t) {
                                        A.current === l && (tR("useInventoryPager: failed to load inventory for user", e, t), o(!1), c(!0))
                                    })
                                }
                            }
                        }, [E, d, i, P, L, e]),
                        _ = (0, en.useCallback)(function() {
                            i || j.current <= 0 || (j.current -= 1, L())
                        }, [i, L]);
                    return {
                        items: n,
                        loading: i,
                        loadFailed: s,
                        filter: d,
                        search: p,
                        appliedSearch: E,
                        hasPrev: g,
                        hasNext: x,
                        page: C,
                        setFilter: I,
                        setSearch: v,
                        loadNext: D,
                        loadPrev: _
                    }
                },
                ct = en.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        a = e.height,
                        i = tU(e, ["children", "width", "height"]);
                    return (0, X.jsx)(rt.svg, eS(ew({}, i), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === a ? 5 : a,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, X.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });
            ct.displayName = "Arrow";
            var cn = "Popper",
                cr = et(nQ(cn), 2),
                ca = cr[0],
                ci = cr[1],
                co = et(ca(cn), 2),
                cl = co[0],
                cs = co[1],
                cc = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = et(en.useState(null), 2),
                        a = r[0],
                        i = r[1];
                    return (0, X.jsx)(cl, {
                        scope: t,
                        anchor: a,
                        onAnchorChange: i,
                        children: n
                    })
                };
            cc.displayName = cn;
            var cu = "PopperAnchor",
                cd = en.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        a = tU(e, ["__scopePopper", "virtualRef"]),
                        i = cs(cu, n),
                        o = en.useRef(null),
                        l = tY(t, o);
                    return en.useEffect(function() {
                        i.onAnchorChange((null == r ? void 0 : r.current) || o.current)
                    }), r ? null : (0, X.jsx)(rt.div, eS(ew({}, a), {
                        ref: l
                    }))
                });
            cd.displayName = cu;
            var cf = "PopperContent",
                cm = et(ca(cf), 2),
                cp = cm[0],
                cv = cm[1],
                ch = en.forwardRef(function(e, t) {
                    var n, r, a, i, o, l, s, c, u = e.__scopePopper,
                        d = e.side,
                        f = e.sideOffset,
                        m = e.align,
                        p = void 0 === m ? "center" : m,
                        v = e.alignOffset,
                        h = e.arrowPadding,
                        g = e.avoidCollisions,
                        b = void 0 === g || g,
                        y = e.collisionBoundary,
                        x = void 0 === y ? [] : y,
                        w = e.collisionPadding,
                        S = void 0 === w ? 0 : w,
                        C = e.sticky,
                        N = e.hideWhenDetached,
                        E = e.updatePositionStrategy,
                        T = void 0 === E ? "optimized" : E,
                        R = e.onPlaced,
                        j = tU(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        k = cs(cf, u),
                        A = et(en.useState(null), 2),
                        L = A[0],
                        P = A[1],
                        O = tY(t, function(e) {
                            return P(e)
                        }),
                        M = et(en.useState(null), 2),
                        I = M[0],
                        D = M[1],
                        _ = si(I),
                        F = null != (n = null == _ ? void 0 : _.width) ? n : 0,
                        z = null != (r = null == _ ? void 0 : _.height) ? r : 0,
                        U = "number" == typeof S ? S : ew({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, S),
                        H = Array.isArray(x) ? x : [x],
                        W = H.length > 0,
                        V = {
                            padding: U,
                            boundary: H.filter(cx),
                            altBoundary: W
                        },
                        B = oe({
                            strategy: "fixed",
                            placement: (void 0 === d ? "bottom" : d) + ("center" !== p ? "-" + p : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return i2.apply(void 0, eN(t).concat([{
                                    animationFrame: "always" === T
                                }]))
                            },
                            elements: {
                                reference: k.anchor
                            },
                            middleware: [ot({
                                mainAxis: (void 0 === f ? 0 : f) + z,
                                alignmentAxis: void 0 === v ? 0 : v
                            }), b && on(ew({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === C ? "partial" : C) ? or() : void 0
                            }, V)), b && oa(ew({}, V)), oi(eS(ew({}, V), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        a = e.availableHeight,
                                        i = n.reference,
                                        o = i.width,
                                        l = i.height,
                                        s = t.floating.style;
                                    s.setProperty("--radix-popper-available-width", "".concat(r, "px")), s.setProperty("--radix-popper-available-height", "".concat(a, "px")), s.setProperty("--radix-popper-anchor-width", "".concat(o, "px")), s.setProperty("--radix-popper-anchor-height", "".concat(l, "px"))
                                }
                            })), I && ol({
                                element: I,
                                padding: void 0 === h ? 0 : h
                            }), cw({
                                arrowWidth: F,
                                arrowHeight: z
                            }), void 0 !== N && N && oo(ew({
                                strategy: "referenceHidden"
                            }, V))]
                        }),
                        K = B.refs,
                        q = B.floatingStyles,
                        Y = B.placement,
                        G = B.isPositioned,
                        Q = B.middlewareData,
                        $ = et(cS(Y), 2),
                        Z = $[0],
                        J = $[1],
                        ee = n2(R);
                    nZ(function() {
                        G && (null == ee || ee())
                    }, [G, ee]);
                    var er = null == (a = Q.arrow) ? void 0 : a.x,
                        ea = null == (i = Q.arrow) ? void 0 : i.y,
                        ei = (null == (o = Q.arrow) ? void 0 : o.centerOffset) !== 0,
                        eo = et(en.useState(), 2),
                        el = eo[0],
                        es = eo[1];
                    return nZ(function() {
                        L && es(window.getComputedStyle(L).zIndex)
                    }, [L]), (0, X.jsx)("div", {
                        ref: K.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: ew(eS(ew({}, q), ex({
                            transform: G ? q.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: el
                        }, "--radix-popper-transform-origin", [null == (l = Q.transformOrigin) ? void 0 : l.x, null == (s = Q.transformOrigin) ? void 0 : s.y].join(" "))), (null == (c = Q.hide) ? void 0 : c.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, X.jsx)(cp, {
                            scope: u,
                            placedSide: Z,
                            onArrowChange: D,
                            arrowX: er,
                            arrowY: ea,
                            shouldHideArrow: ei,
                            children: (0, X.jsx)(rt.div, eS(ew({
                                "data-side": Z,
                                "data-align": J
                            }, j), {
                                ref: O,
                                style: eS(ew({}, j.style), {
                                    animation: G ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            ch.displayName = cf;
            var cg = "PopperArrow",
                cb = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                cy = en.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        a = tU(e, ["__scopePopper"]),
                        i = cv(cg, r),
                        o = cb[i.placedSide];
                    return (0, X.jsx)("span", {
                        ref: i.onArrowChange,
                        style: (ex(n = {
                            position: "absolute",
                            left: i.arrowX,
                            top: i.arrowY
                        }, o, 0), ex(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [i.placedSide]), ex(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [i.placedSide]), ex(n, "visibility", i.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, X.jsx)(ct, eS(ew({}, a), {
                            ref: t,
                            style: eS(ew({}, a.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function cx(e) {
                return null !== e
            }
            cy.displayName = cg;
            var cw = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, a, i, o, l = t.placement,
                            s = t.rects,
                            c = t.middlewareData,
                            u = (null == (a = c.arrow) ? void 0 : a.centerOffset) !== 0,
                            d = u ? 0 : e.arrowWidth,
                            f = u ? 0 : e.arrowHeight,
                            m = et(cS(l), 2),
                            p = m[0],
                            v = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [m[1]],
                            h = (null != (n = null == (i = c.arrow) ? void 0 : i.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (o = c.arrow) ? void 0 : o.y) ? r : 0) + f / 2,
                            b = "",
                            y = "";
                        return "bottom" === p ? (b = u ? v : "".concat(h, "px"), y = "".concat(-f, "px")) : "top" === p ? (b = u ? v : "".concat(h, "px"), y = "".concat(s.floating.height + f, "px")) : "right" === p ? (b = "".concat(-f, "px"), y = u ? v : "".concat(g, "px")) : "left" === p && (b = "".concat(s.floating.width + f, "px"), y = u ? v : "".concat(g, "px")), {
                            data: {
                                x: b,
                                y: y
                            }
                        }
                    }
                }
            };

            function cS(e) {
                var t = et(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var cC = "Popover",
                cN = et(nQ(cC, [ci]), 2),
                cE = cN[0];
            cN[1];
            var cT = ci(),
                cR = et(cE(cC), 2),
                cj = cR[0],
                ck = cR[1],
                cA = function(e) {
                    var t = e.__scopePopover,
                        n = e.children,
                        r = e.open,
                        a = e.defaultOpen,
                        i = e.onOpenChange,
                        o = e.modal,
                        l = cT(t),
                        s = en.useRef(null),
                        c = et(en.useState(!1), 2),
                        u = c[0],
                        d = c[1],
                        f = et(n4({
                            prop: r,
                            defaultProp: a,
                            onChange: i
                        }), 2),
                        m = f[0],
                        p = f[1];
                    return (0, X.jsx)(cc, eS(ew({}, l), {
                        children: (0, X.jsx)(cj, {
                            scope: t,
                            contentId: n1(),
                            triggerRef: s,
                            open: void 0 !== m && m,
                            onOpenChange: p,
                            onOpenToggle: en.useCallback(function() {
                                return p(function(e) {
                                    return !e
                                })
                            }, [p]),
                            hasCustomAnchor: u,
                            onCustomAnchorAdd: en.useCallback(function() {
                                return d(!0)
                            }, []),
                            onCustomAnchorRemove: en.useCallback(function() {
                                return d(!1)
                            }, []),
                            modal: void 0 !== o && o,
                            children: n
                        })
                    }))
                };
            cA.displayName = cC;
            var cL = "PopoverAnchor";
            en.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = tU(e, ["__scopePopover"]),
                    a = ck(cL, n),
                    i = cT(n),
                    o = a.onCustomAnchorAdd,
                    l = a.onCustomAnchorRemove;
                return en.useEffect(function() {
                    return o(),
                        function() {
                            return l()
                        }
                }, [o, l]), (0, X.jsx)(cd, eS(ew({}, i, r), {
                    ref: t
                }))
            }).displayName = cL;
            var cP = "PopoverTrigger",
                cO = en.forwardRef(function(e, t) {
                    var n = e.__scopePopover,
                        r = tU(e, ["__scopePopover"]),
                        a = ck(cP, n),
                        i = cT(n),
                        o = tY(t, a.triggerRef),
                        l = (0, X.jsx)(rt.button, eS(ew({
                            type: "button",
                            "aria-haspopup": "dialog",
                            "aria-expanded": a.open,
                            "aria-controls": a.contentId,
                            "data-state": cq(a.open)
                        }, r), {
                            ref: o,
                            onClick: nG(e.onClick, a.onOpenToggle)
                        }));
                    return a.hasCustomAnchor ? l : (0, X.jsx)(cd, eS(ew({
                        asChild: !0
                    }, i), {
                        children: l
                    }))
                });
            cO.displayName = cP;
            var cM = "PopoverPortal",
                cI = et(cE(cM, {
                    forceMount: void 0
                }), 2),
                cD = cI[0],
                c_ = cI[1],
                cF = function(e) {
                    var t = e.__scopePopover,
                        n = e.forceMount,
                        r = e.children,
                        a = e.container,
                        i = ck(cM, t);
                    return (0, X.jsx)(cD, {
                        scope: t,
                        forceMount: n,
                        children: (0, X.jsx)(rr, {
                            present: n || i.open,
                            children: (0, X.jsx)(rn, {
                                asChild: !0,
                                container: a,
                                children: r
                            })
                        })
                    })
                };
            cF.displayName = cM;
            var cz = "PopoverContent",
                cU = en.forwardRef(function(e, t) {
                    var n = c_(cz, e.__scopePopover),
                        r = e.forceMount,
                        a = void 0 === r ? n.forceMount : r,
                        i = tU(e, ["forceMount"]),
                        o = ck(cz, e.__scopePopover);
                    return (0, X.jsx)(rr, {
                        present: a || o.open,
                        children: o.modal ? (0, X.jsx)(cW, eS(ew({}, i), {
                            ref: t
                        })) : (0, X.jsx)(cV, eS(ew({}, i), {
                            ref: t
                        }))
                    })
                });
            cU.displayName = cz;
            var cH = n8("PopoverContent.RemoveScroll"),
                cW = en.forwardRef(function(e, t) {
                    var n = ck(cz, e.__scopePopover),
                        r = en.useRef(null),
                        a = tY(t, r),
                        i = en.useRef(!1);
                    return en.useEffect(function() {
                        var e = r.current;
                        if (e) return r$(e)
                    }, []), (0, X.jsx)(rB, {
                        as: cH,
                        allowPinchZoom: !0,
                        children: (0, X.jsx)(cB, eS(ew({}, e), {
                            ref: a,
                            trapFocus: n.open,
                            disableOutsidePointerEvents: !0,
                            onCloseAutoFocus: nG(e.onCloseAutoFocus, function(e) {
                                var t;
                                e.preventDefault(), i.current || null == (t = n.triggerRef.current) || t.focus()
                            }),
                            onPointerDownOutside: nG(e.onPointerDownOutside, function(e) {
                                var t = e.detail.originalEvent,
                                    n = 0 === t.button && !0 === t.ctrlKey;
                                i.current = 2 === t.button || n
                            }, {
                                checkForDefaultPrevented: !1
                            }),
                            onFocusOutside: nG(e.onFocusOutside, function(e) {
                                return e.preventDefault()
                            }, {
                                checkForDefaultPrevented: !1
                            })
                        }))
                    })
                }),
                cV = en.forwardRef(function(e, t) {
                    var n = ck(cz, e.__scopePopover),
                        r = en.useRef(!1),
                        a = en.useRef(!1);
                    return (0, X.jsx)(cB, eS(ew({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var i, o;
                            null == (i = e.onCloseAutoFocus) || i.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, a.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (i = e.onInteractOutside) || i.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (a.current = !0));
                            var i, o, l = t.target;
                            (null == (o = n.triggerRef.current) ? void 0 : o.contains(l)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && a.current && t.preventDefault()
                        }
                    }))
                }),
                cB = en.forwardRef(function(e, t) {
                    var n = e.__scopePopover,
                        r = e.trapFocus,
                        a = e.onOpenAutoFocus,
                        i = e.onCloseAutoFocus,
                        o = e.disableOutsidePointerEvents,
                        l = e.onEscapeKeyDown,
                        s = e.onPointerDownOutside,
                        c = e.onFocusOutside,
                        u = e.onInteractOutside,
                        d = tU(e, ["__scopePopover", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus", "disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside"]),
                        f = ck(cz, n),
                        m = cT(n);
                    return (0, ri.useFocusGuards)(), (0, X.jsx)(n3.FocusScope, {
                        asChild: !0,
                        loop: !0,
                        trapped: r,
                        onMountAutoFocus: a,
                        onUnmountAutoFocus: i,
                        children: (0, X.jsx)(n5.DismissableLayer, {
                            asChild: !0,
                            disableOutsidePointerEvents: o,
                            onInteractOutside: u,
                            onEscapeKeyDown: l,
                            onPointerDownOutside: s,
                            onFocusOutside: c,
                            onDismiss: function() {
                                return f.onOpenChange(!1)
                            },
                            children: (0, X.jsx)(ch, eS(ew({
                                "data-state": cq(f.open),
                                role: "dialog",
                                id: f.contentId
                            }, m, d), {
                                ref: t,
                                style: ew({}, d.style, {
                                    "--radix-popover-content-transform-origin": "var(--radix-popper-transform-origin)",
                                    "--radix-popover-content-available-width": "var(--radix-popper-available-width)",
                                    "--radix-popover-content-available-height": "var(--radix-popper-available-height)",
                                    "--radix-popover-trigger-width": "var(--radix-popper-anchor-width)",
                                    "--radix-popover-trigger-height": "var(--radix-popper-anchor-height)"
                                })
                            }))
                        })
                    })
                }),
                cK = "PopoverClose";

            function cq(e) {
                return e ? "open" : "closed"
            }
            en.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = tU(e, ["__scopePopover"]),
                    a = ck(cK, n);
                return (0, X.jsx)(rt.button, eS(ew({
                    type: "button"
                }, r), {
                    ref: t,
                    onClick: nG(e.onClick, function() {
                        return a.onOpenChange(!1)
                    })
                }))
            }).displayName = cK, en.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = tU(e, ["__scopePopover"]),
                    a = cT(n);
                return (0, X.jsx)(cy, eS(ew({}, a, r), {
                    ref: t
                }))
            }).displayName = "PopoverArrow";
            var cX = function(e) {
                var t, n, r, a, i, o, l = null != (t = null == (r = (a = window).matchMedia) || null == (n = r.call(a, "(pointer: coarse)")) ? void 0 : n.matches) && t,
                    s = null == (i = document.activeElement) ? void 0 : i.matches(":focus-visible");
                if (l && !s) return void e.preventDefault();
                var c = null == (o = e.currentTarget) ? void 0 : o.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
                c && (e.preventDefault(), c.focus())
            };

            function cY(e) {
                var t = e.open,
                    n = e.defaultOpen,
                    r = e.onOpenChange,
                    a = e.children;
                return en.createElement(cA, {
                    open: t,
                    defaultOpen: n,
                    onOpenChange: r
                }, a)
            }

            function cG(e) {
                var t = e.asChild,
                    n = e.disabled,
                    r = e.className,
                    a = e.children;
                return en.createElement(cO, {
                    asChild: t,
                    disabled: n,
                    className: r
                }, a)
            }

            function cQ(e) {
                var t = e.side,
                    n = e.align,
                    r = e.sideOffset,
                    a = e.className,
                    i = e.children,
                    o = e.ariaLabel,
                    l = e.onOpenAutoFocus,
                    s = tU(e, ["side", "align", "sideOffset", "className", "children", "ariaLabel", "onOpenAutoFocus"]);
                return en.createElement(cF, null, en.createElement(cU, eS(ew({
                    side: void 0 === t ? "bottom" : t,
                    align: void 0 === n ? "center" : n,
                    sideOffset: void 0 === r ? 4 : r
                }, s), {
                    "aria-label": null != o ? o : s["aria-label"],
                    onOpenAutoFocus: null != l ? l : cX,
                    className: tW("foundation-web-portal-zindex", a)
                }), i))
            }
            var c$ = {
                    Standard: "bg-none",
                    Contrast: "bg-shift-200",
                    Utility: "bg-none"
                },
                cZ = {
                    Standard: "stroke-standard",
                    Contrast: "stroke-none",
                    Utility: "stroke-none"
                };

            function cJ(e, t) {
                var n = et(t, 2),
                    r = n[0];
                return Math.min(n[1], Math.max(r, e))
            }
            var c0 = en.forwardRef(function(e, t) {
                return (0, X.jsx)(rt.span, eS(ew({}, e), {
                    ref: t,
                    style: ew({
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
            c0.displayName = "VisuallyHidden";
            var c1 = [" ", "Enter", "ArrowUp", "ArrowDown"],
                c2 = [" ", "Enter"],
                c4 = "Select",
                c5 = et((A = (k = et(nQ(j = c4 + "CollectionProvider"), 2))[0], L = k[1], O = (P = et(A(j, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], M = P[1], (I = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = er().useRef(null),
                        a = er().useRef(new Map).current;
                    return (0, X.jsx)(O, {
                        scope: t,
                        itemMap: a,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = j, _ = n8(D = c4 + "CollectionSlot"), (F = er().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        a = tY(t, M(D, n).collectionRef);
                    return (0, X.jsx)(_, {
                        ref: a,
                        children: r
                    })
                })).displayName = D, U = "data-radix-collection-item", H = n8(z = c4 + "CollectionItemSlot"), (W = er().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        a = tU(e, ["scope", "children"]),
                        i = er().useRef(null),
                        o = tY(t, i),
                        l = M(z, n);
                    return er().useEffect(function() {
                        return l.itemMap.set(i, ew({
                                ref: i
                            }, a)),
                            function() {
                                l.itemMap.delete(i)
                            }
                    }), (0, X.jsx)(H, eS(ew({}, ex({}, U, "")), {
                        ref: o,
                        children: r
                    }))
                })).displayName = z, [{
                    Provider: I,
                    Slot: F,
                    ItemSlot: W
                }, function(e) {
                    var t = M(c4 + "CollectionConsumer", e);
                    return er().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(U, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, L]), 3),
                c3 = c5[0],
                c6 = c5[1],
                c7 = et(nQ(c4, [c5[2], ci]), 2),
                c8 = c7[0];
            c7[1];
            var c9 = ci(),
                ue = et(c8(c4), 2),
                ut = ue[0],
                un = ue[1],
                ur = et(c8(c4), 2),
                ua = ur[0],
                ui = ur[1],
                uo = function(e) {
                    var t = e.__scopeSelect,
                        n = e.children,
                        r = e.open,
                        a = e.defaultOpen,
                        i = e.onOpenChange,
                        o = e.value,
                        l = e.defaultValue,
                        s = e.onValueChange,
                        c = e.dir,
                        u = e.name,
                        d = e.autoComplete,
                        f = e.disabled,
                        m = e.required,
                        p = e.form,
                        v = c9(t),
                        h = et(en.useState(null), 2),
                        g = h[0],
                        b = h[1],
                        y = et(en.useState(null), 2),
                        x = y[0],
                        w = y[1],
                        S = et(en.useState(!1), 2),
                        C = S[0],
                        N = S[1],
                        E = lQ(c),
                        T = et(n4({
                            prop: r,
                            defaultProp: a,
                            onChange: i
                        }), 2),
                        R = T[0],
                        j = T[1],
                        k = et(n4({
                            prop: o,
                            defaultProp: l,
                            onChange: s
                        }), 2),
                        A = k[0],
                        L = k[1],
                        P = en.useRef(null),
                        O = !g || p || !!g.closest("form"),
                        M = et(en.useState(new Set), 2),
                        I = M[0],
                        D = M[1],
                        _ = Array.from(I).map(function(e) {
                            return e.props.value
                        }).join(";");
                    return (0, X.jsx)(cc, eS(ew({}, v), {
                        children: (0, X.jsxs)(ut, {
                            required: m,
                            scope: t,
                            trigger: g,
                            onTriggerChange: b,
                            valueNode: x,
                            onValueNodeChange: w,
                            valueNodeHasChildren: C,
                            onValueNodeHasChildrenChange: N,
                            contentId: n1(),
                            value: A,
                            onValueChange: L,
                            open: void 0 !== R && R,
                            onOpenChange: j,
                            dir: E,
                            triggerPointerDownPosRef: P,
                            disabled: f,
                            children: [(0, X.jsx)(c3.Provider, {
                                scope: t,
                                children: (0, X.jsx)(ua, {
                                    scope: e.__scopeSelect,
                                    onNativeOptionAdd: en.useCallback(function(e) {
                                        D(function(t) {
                                            return new Set(t).add(e)
                                        })
                                    }, []),
                                    onNativeOptionRemove: en.useCallback(function(e) {
                                        D(function(t) {
                                            var n = new Set(t);
                                            return n.delete(e), n
                                        })
                                    }, []),
                                    children: n
                                })
                            }), O ? (0, X.jsxs)(uK, {
                                "aria-hidden": !0,
                                required: m,
                                tabIndex: -1,
                                name: u,
                                autoComplete: d,
                                value: A,
                                onChange: function(e) {
                                    return L(e.target.value)
                                },
                                disabled: f,
                                form: p,
                                children: [void 0 === A ? (0, X.jsx)("option", {
                                    value: ""
                                }) : null, Array.from(I)]
                            }, _) : null]
                        })
                    }))
                };
            uo.displayName = c4;
            var ul = "SelectTrigger",
                us = en.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.disabled,
                        a = tU(e, ["__scopeSelect", "disabled"]),
                        i = c9(n),
                        o = un(ul, n),
                        l = o.disabled || void 0 !== r && r,
                        s = tY(t, o.onTriggerChange),
                        c = c6(n),
                        u = en.useRef("touch"),
                        d = et(uq(function(e) {
                            var t = c().filter(function(e) {
                                    return !e.disabled
                                }),
                                n = t.find(function(e) {
                                    return e.value === o.value
                                }),
                                r = uX(t, e, n);
                            void 0 !== r && o.onValueChange(r.value)
                        }), 3),
                        f = d[0],
                        m = d[1],
                        p = d[2],
                        v = function(e) {
                            l || (o.onOpenChange(!0), p()), e && (o.triggerPointerDownPosRef.current = {
                                x: Math.round(e.pageX),
                                y: Math.round(e.pageY)
                            })
                        };
                    return (0, X.jsx)(cd, eS(ew({
                        asChild: !0
                    }, i), {
                        children: (0, X.jsx)(rt.button, eS(ew({
                            type: "button",
                            role: "combobox",
                            "aria-controls": o.contentId,
                            "aria-expanded": o.open,
                            "aria-required": o.required,
                            "aria-autocomplete": "none",
                            dir: o.dir,
                            "data-state": o.open ? "open" : "closed",
                            disabled: l,
                            "data-disabled": l ? "" : void 0,
                            "data-placeholder": uB(o.value) ? "" : void 0
                        }, a), {
                            ref: s,
                            onClick: nG(a.onClick, function(e) {
                                e.currentTarget.focus(), "mouse" !== u.current && v(e)
                            }),
                            onPointerDown: nG(a.onPointerDown, function(e) {
                                u.current = e.pointerType;
                                var t = e.target;
                                t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (v(e), e.preventDefault())
                            }),
                            onKeyDown: nG(a.onKeyDown, function(e) {
                                var t = "" !== f.current;
                                e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || m(e.key), (!t || " " !== e.key) && c1.includes(e.key) && (v(), e.preventDefault())
                            })
                        }))
                    }))
                });
            us.displayName = ul;
            var uc = "SelectValue",
                uu = en.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = (e.className, e.style, e.children),
                        a = e.placeholder,
                        i = tU(e, ["__scopeSelect", "className", "style", "children", "placeholder"]),
                        o = un(uc, n),
                        l = o.onValueNodeHasChildrenChange,
                        s = void 0 !== r,
                        c = tY(t, o.onValueNodeChange);
                    return nZ(function() {
                        l(s)
                    }, [l, s]), (0, X.jsx)(rt.span, eS(ew({}, i), {
                        ref: c,
                        style: {
                            pointerEvents: "none"
                        },
                        children: uB(o.value) ? (0, X.jsx)(X.Fragment, {
                            children: void 0 === a ? "" : a
                        }) : r
                    }))
                });
            uu.displayName = uc;
            var ud = en.forwardRef(function(e, t) {
                e.__scopeSelect;
                var n = e.children,
                    r = tU(e, ["__scopeSelect", "children"]);
                return (0, X.jsx)(rt.span, eS(ew({
                    "aria-hidden": !0
                }, r), {
                    ref: t,
                    children: n || "▼"
                }))
            });
            ud.displayName = "SelectIcon";
            var uf = function(e) {
                return (0, X.jsx)(rn, ew({
                    asChild: !0
                }, e))
            };
            uf.displayName = "SelectPortal";
            var um = "SelectContent",
                up = en.forwardRef(function(e, t) {
                    var n = un(um, e.__scopeSelect),
                        r = et(en.useState(), 2),
                        a = r[0],
                        i = r[1];
                    return (nZ(function() {
                        i(new DocumentFragment)
                    }, []), n.open) ? (0, X.jsx)(uy, eS(ew({}, e), {
                        ref: t
                    })) : a ? n6.createPortal((0, X.jsx)(uh, {
                        scope: e.__scopeSelect,
                        children: (0, X.jsx)(c3.Slot, {
                            scope: e.__scopeSelect,
                            children: (0, X.jsx)("div", {
                                children: e.children
                            })
                        })
                    }), a) : null
                });
            up.displayName = um;
            var uv = et(c8(um), 2),
                uh = uv[0],
                ug = uv[1],
                ub = n8("SelectContent.RemoveScroll"),
                uy = en.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.position,
                        a = void 0 === r ? "item-aligned" : r,
                        i = e.onCloseAutoFocus,
                        o = e.onEscapeKeyDown,
                        l = e.onPointerDownOutside,
                        s = e.side,
                        c = e.sideOffset,
                        u = e.align,
                        d = e.alignOffset,
                        f = e.arrowPadding,
                        m = e.collisionBoundary,
                        p = e.collisionPadding,
                        v = e.sticky,
                        h = e.hideWhenDetached,
                        g = e.avoidCollisions,
                        b = tU(e, ["__scopeSelect", "position", "onCloseAutoFocus", "onEscapeKeyDown", "onPointerDownOutside", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "avoidCollisions"]),
                        y = un(um, n),
                        x = et(en.useState(null), 2),
                        w = x[0],
                        S = x[1],
                        C = et(en.useState(null), 2),
                        N = C[0],
                        E = C[1],
                        T = tY(t, function(e) {
                            return S(e)
                        }),
                        R = et(en.useState(null), 2),
                        j = R[0],
                        k = R[1],
                        A = et(en.useState(null), 2),
                        L = A[0],
                        P = A[1],
                        O = c6(n),
                        M = et(en.useState(!1), 2),
                        I = M[0],
                        D = M[1],
                        _ = en.useRef(!1);
                    en.useEffect(function() {
                        if (w) return r$(w)
                    }, [w]), (0, ri.useFocusGuards)();
                    var F = en.useCallback(function(e) {
                            var t = tH(O().map(function(e) {
                                    return e.ref.current
                                })),
                                n = t[0],
                                r = et(t.slice(1).slice(-1), 1)[0],
                                a = document.activeElement,
                                i = !0,
                                o = !1,
                                l = void 0;
                            try {
                                for (var s, c = e[Symbol.iterator](); !(i = (s = c.next()).done); i = !0) {
                                    var u = s.value;
                                    if (u === a || (null == u || u.scrollIntoView({
                                            block: "nearest"
                                        }), u === n && N && (N.scrollTop = 0), u === r && N && (N.scrollTop = N.scrollHeight), null == u || u.focus(), document.activeElement !== a)) return
                                }
                            } catch (e) {
                                o = !0, l = e
                            } finally {
                                try {
                                    i || null == c.return || c.return()
                                } finally {
                                    if (o) throw l
                                }
                            }
                        }, [O, N]),
                        z = en.useCallback(function() {
                            return F([j, w])
                        }, [F, j, w]);
                    en.useEffect(function() {
                        I && z()
                    }, [I, z]);
                    var U = y.onOpenChange,
                        H = y.triggerPointerDownPosRef;
                    en.useEffect(function() {
                        if (w) {
                            var e = {
                                    x: 0,
                                    y: 0
                                },
                                t = function(t) {
                                    var n, r, a, i;
                                    e = {
                                        x: Math.abs(Math.round(t.pageX) - (null != (n = null == (a = H.current) ? void 0 : a.x) ? n : 0)),
                                        y: Math.abs(Math.round(t.pageY) - (null != (r = null == (i = H.current) ? void 0 : i.y) ? r : 0))
                                    }
                                },
                                n = function(n) {
                                    e.x <= 10 && e.y <= 10 ? n.preventDefault() : w.contains(n.target) || U(!1), document.removeEventListener("pointermove", t), H.current = null
                                };
                            return null !== H.current && (document.addEventListener("pointermove", t), document.addEventListener("pointerup", n, {
                                    capture: !0,
                                    once: !0
                                })),
                                function() {
                                    document.removeEventListener("pointermove", t), document.removeEventListener("pointerup", n, {
                                        capture: !0
                                    })
                                }
                        }
                    }, [w, U, H]), en.useEffect(function() {
                        var e = function() {
                            return U(!1)
                        };
                        return window.addEventListener("blur", e), window.addEventListener("resize", e),
                            function() {
                                window.removeEventListener("blur", e), window.removeEventListener("resize", e)
                            }
                    }, [U]);
                    var W = et(uq(function(e) {
                            var t = O().filter(function(e) {
                                    return !e.disabled
                                }),
                                n = t.find(function(e) {
                                    return e.ref.current === document.activeElement
                                }),
                                r = uX(t, e, n);
                            r && setTimeout(function() {
                                return r.ref.current.focus()
                            })
                        }), 2),
                        V = W[0],
                        B = W[1],
                        K = en.useCallback(function(e, t, n) {
                            var r = !_.current && !n;
                            (void 0 !== y.value && y.value === t || r) && (k(e), r && (_.current = !0))
                        }, [y.value]),
                        q = en.useCallback(function() {
                            return null == w ? void 0 : w.focus()
                        }, [w]),
                        Y = en.useCallback(function(e, t, n) {
                            var r = !_.current && !n;
                            (void 0 !== y.value && y.value === t || r) && P(e)
                        }, [y.value]),
                        G = "popper" === a ? uw : ux,
                        Q = G === uw ? {
                            side: s,
                            sideOffset: c,
                            align: u,
                            alignOffset: d,
                            arrowPadding: f,
                            collisionBoundary: m,
                            collisionPadding: p,
                            sticky: v,
                            hideWhenDetached: h,
                            avoidCollisions: g
                        } : {};
                    return (0, X.jsx)(uh, {
                        scope: n,
                        content: w,
                        viewport: N,
                        onViewportChange: E,
                        itemRefCallback: K,
                        selectedItem: j,
                        onItemLeave: q,
                        itemTextRefCallback: Y,
                        focusSelectedItem: z,
                        selectedItemText: L,
                        position: a,
                        isPositioned: I,
                        searchRef: V,
                        children: (0, X.jsx)(rB, {
                            as: ub,
                            allowPinchZoom: !0,
                            children: (0, X.jsx)(n3.FocusScope, {
                                asChild: !0,
                                trapped: y.open,
                                onMountAutoFocus: function(e) {
                                    e.preventDefault()
                                },
                                onUnmountAutoFocus: nG(i, function(e) {
                                    var t;
                                    null == (t = y.trigger) || t.focus({
                                        preventScroll: !0
                                    }), e.preventDefault()
                                }),
                                children: (0, X.jsx)(n5.DismissableLayer, {
                                    asChild: !0,
                                    disableOutsidePointerEvents: !0,
                                    onEscapeKeyDown: o,
                                    onPointerDownOutside: l,
                                    onFocusOutside: function(e) {
                                        return e.preventDefault()
                                    },
                                    onDismiss: function() {
                                        return y.onOpenChange(!1)
                                    },
                                    children: (0, X.jsx)(G, eS(ew({
                                        role: "listbox",
                                        id: y.contentId,
                                        "data-state": y.open ? "open" : "closed",
                                        dir: y.dir,
                                        onContextMenu: function(e) {
                                            return e.preventDefault()
                                        }
                                    }, b, Q), {
                                        onPlaced: function() {
                                            return D(!0)
                                        },
                                        ref: T,
                                        style: ew({
                                            display: "flex",
                                            flexDirection: "column",
                                            outline: "none"
                                        }, b.style),
                                        onKeyDown: nG(b.onKeyDown, function(e) {
                                            var t = e.ctrlKey || e.altKey || e.metaKey;
                                            if ("Tab" === e.key && e.preventDefault(), t || 1 !== e.key.length || B(e.key), ["ArrowUp", "ArrowDown", "Home", "End"].includes(e.key)) {
                                                var n = O().filter(function(e) {
                                                    return !e.disabled
                                                }).map(function(e) {
                                                    return e.ref.current
                                                });
                                                if (["ArrowUp", "End"].includes(e.key) && (n = n.slice().reverse()), ["ArrowUp", "ArrowDown"].includes(e.key)) {
                                                    var r = e.target,
                                                        a = n.indexOf(r);
                                                    n = n.slice(a + 1)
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
            uy.displayName = "SelectContentImpl";
            var ux = en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.onPlaced,
                    a = tU(e, ["__scopeSelect", "onPlaced"]),
                    i = un(um, n),
                    o = ug(um, n),
                    l = et(en.useState(null), 2),
                    s = l[0],
                    c = l[1],
                    u = et(en.useState(null), 2),
                    d = u[0],
                    f = u[1],
                    m = tY(t, function(e) {
                        return f(e)
                    }),
                    p = c6(n),
                    v = en.useRef(!1),
                    h = en.useRef(!0),
                    g = o.viewport,
                    b = o.selectedItem,
                    y = o.selectedItemText,
                    x = o.focusSelectedItem,
                    w = en.useCallback(function() {
                        if (i.trigger && i.valueNode && s && d && g && b && y) {
                            var e = i.trigger.getBoundingClientRect(),
                                t = d.getBoundingClientRect(),
                                n = i.valueNode.getBoundingClientRect(),
                                a = y.getBoundingClientRect();
                            if ("rtl" !== i.dir) {
                                var o = a.left - t.left,
                                    l = n.left - o,
                                    c = e.left - l,
                                    u = e.width + c,
                                    f = Math.max(u, t.width),
                                    m = cJ(l, [10, Math.max(10, window.innerWidth - 10 - f)]);
                                s.style.minWidth = u + "px", s.style.left = m + "px"
                            } else {
                                var h = t.right - a.right,
                                    x = window.innerWidth - n.right - h,
                                    w = window.innerWidth - e.right - x,
                                    S = e.width + w,
                                    C = Math.max(S, t.width),
                                    N = cJ(x, [10, Math.max(10, window.innerWidth - 10 - C)]);
                                s.style.minWidth = S + "px", s.style.right = N + "px"
                            }
                            var E = p(),
                                T = window.innerHeight - 20,
                                R = g.scrollHeight,
                                j = window.getComputedStyle(d),
                                k = parseInt(j.borderTopWidth, 10),
                                A = parseInt(j.paddingTop, 10),
                                L = parseInt(j.borderBottomWidth, 10),
                                P = k + A + R + parseInt(j.paddingBottom, 10) + L,
                                O = Math.min(5 * b.offsetHeight, P),
                                M = window.getComputedStyle(g),
                                I = parseInt(M.paddingTop, 10),
                                D = parseInt(M.paddingBottom, 10),
                                _ = e.top + e.height / 2 - 10,
                                F = b.offsetHeight / 2,
                                z = k + A + (b.offsetTop + F);
                            if (z <= _) {
                                var U = E.length > 0 && b === E[E.length - 1].ref.current;
                                s.style.bottom = "0px";
                                var H = Math.max(T - _, F + (U ? D : 0) + (d.clientHeight - g.offsetTop - g.offsetHeight) + L);
                                s.style.height = z + H + "px"
                            } else {
                                var W = E.length > 0 && b === E[0].ref.current;
                                s.style.top = "0px";
                                var V = Math.max(_, k + g.offsetTop + (W ? I : 0) + F);
                                s.style.height = V + (P - z) + "px", g.scrollTop = z - _ + g.offsetTop
                            }
                            s.style.margin = "".concat(10, "px 0"), s.style.minHeight = O + "px", s.style.maxHeight = T + "px", null == r || r(), requestAnimationFrame(function() {
                                return v.current = !0
                            })
                        }
                    }, [p, i.trigger, i.valueNode, s, d, g, b, y, i.dir, r]);
                nZ(function() {
                    return w()
                }, [w]);
                var S = et(en.useState(), 2),
                    C = S[0],
                    N = S[1];
                nZ(function() {
                    d && N(window.getComputedStyle(d).zIndex)
                }, [d]);
                var E = en.useCallback(function(e) {
                    e && !0 === h.current && (w(), null == x || x(), h.current = !1)
                }, [w, x]);
                return (0, X.jsx)(uC, {
                    scope: n,
                    contentWrapper: s,
                    shouldExpandOnScrollRef: v,
                    onScrollButtonChange: E,
                    children: (0, X.jsx)("div", {
                        ref: c,
                        style: {
                            display: "flex",
                            flexDirection: "column",
                            position: "fixed",
                            zIndex: C
                        },
                        children: (0, X.jsx)(rt.div, eS(ew({}, a), {
                            ref: m,
                            style: ew({
                                boxSizing: "border-box",
                                maxHeight: "100%"
                            }, a.style)
                        }))
                    })
                })
            });
            ux.displayName = "SelectItemAlignedPosition";
            var uw = en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.align,
                    a = e.collisionPadding,
                    i = tU(e, ["__scopeSelect", "align", "collisionPadding"]),
                    o = c9(n);
                return (0, X.jsx)(ch, eS(ew({}, o, i), {
                    ref: t,
                    align: void 0 === r ? "start" : r,
                    collisionPadding: void 0 === a ? 10 : a,
                    style: ew({
                        boxSizing: "border-box"
                    }, i.style, {
                        "--radix-select-content-transform-origin": "var(--radix-popper-transform-origin)",
                        "--radix-select-content-available-width": "var(--radix-popper-available-width)",
                        "--radix-select-content-available-height": "var(--radix-popper-available-height)",
                        "--radix-select-trigger-width": "var(--radix-popper-anchor-width)",
                        "--radix-select-trigger-height": "var(--radix-popper-anchor-height)"
                    })
                }))
            });
            uw.displayName = "SelectPopperPosition";
            var uS = et(c8(um, {}), 2),
                uC = uS[0],
                uN = uS[1],
                uE = "SelectViewport",
                uT = en.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.nonce,
                        a = tU(e, ["__scopeSelect", "nonce"]),
                        i = ug(uE, n),
                        o = uN(uE, n),
                        l = tY(t, i.onViewportChange),
                        s = en.useRef(0);
                    return (0, X.jsxs)(X.Fragment, {
                        children: [(0, X.jsx)("style", {
                            dangerouslySetInnerHTML: {
                                __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                            },
                            nonce: r
                        }), (0, X.jsx)(c3.Slot, {
                            scope: n,
                            children: (0, X.jsx)(rt.div, eS(ew({
                                "data-radix-select-viewport": "",
                                role: "presentation"
                            }, a), {
                                ref: l,
                                style: ew({
                                    position: "relative",
                                    flex: 1,
                                    overflow: "hidden auto"
                                }, a.style),
                                onScroll: nG(a.onScroll, function(e) {
                                    var t = e.currentTarget,
                                        n = o.contentWrapper,
                                        r = o.shouldExpandOnScrollRef;
                                    if ((null == r ? void 0 : r.current) && n) {
                                        var a = Math.abs(s.current - t.scrollTop);
                                        if (a > 0) {
                                            var i = window.innerHeight - 20,
                                                l = Math.max(parseFloat(n.style.minHeight), parseFloat(n.style.height));
                                            if (l < i) {
                                                var c = l + a,
                                                    u = Math.min(i, c),
                                                    d = c - u;
                                                n.style.height = u + "px", "0px" === n.style.bottom && (t.scrollTop = d > 0 ? d : 0, n.style.justifyContent = "flex-end")
                                            }
                                        }
                                    }
                                    s.current = t.scrollTop
                                })
                            }))
                        })]
                    })
                });
            uT.displayName = uE;
            var uR = "SelectGroup",
                uj = et(c8(uR), 2),
                uk = uj[0],
                uA = uj[1];
            en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tU(e, ["__scopeSelect"]),
                    a = n1();
                return (0, X.jsx)(uk, {
                    scope: n,
                    id: a,
                    children: (0, X.jsx)(rt.div, eS(ew({
                        role: "group",
                        "aria-labelledby": a
                    }, r), {
                        ref: t
                    }))
                })
            }).displayName = uR;
            var uL = "SelectLabel";
            en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tU(e, ["__scopeSelect"]),
                    a = uA(uL, n);
                return (0, X.jsx)(rt.div, eS(ew({
                    id: a.id
                }, r), {
                    ref: t
                }))
            }).displayName = uL;
            var uP = "SelectItem",
                uO = et(c8(uP), 2),
                uM = uO[0],
                uI = uO[1],
                uD = en.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.value,
                        a = e.disabled,
                        i = void 0 !== a && a,
                        o = e.textValue,
                        l = tU(e, ["__scopeSelect", "value", "disabled", "textValue"]),
                        s = un(uP, n),
                        c = ug(uP, n),
                        u = s.value === r,
                        d = et(en.useState(null != o ? o : ""), 2),
                        f = d[0],
                        m = d[1],
                        p = et(en.useState(!1), 2),
                        v = p[0],
                        h = p[1],
                        g = tY(t, function(e) {
                            var t;
                            return null == (t = c.itemRefCallback) ? void 0 : t.call(c, e, r, i)
                        }),
                        b = n1(),
                        y = en.useRef("touch"),
                        x = function() {
                            i || (s.onValueChange(r), s.onOpenChange(!1))
                        };
                    if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
                    return (0, X.jsx)(uM, {
                        scope: n,
                        value: r,
                        disabled: i,
                        textId: b,
                        isSelected: u,
                        onItemTextChange: en.useCallback(function(e) {
                            m(function(t) {
                                var n;
                                return t || (null != (n = null == e ? void 0 : e.textContent) ? n : "").trim()
                            })
                        }, []),
                        children: (0, X.jsx)(c3.ItemSlot, {
                            scope: n,
                            value: r,
                            disabled: i,
                            textValue: f,
                            children: (0, X.jsx)(rt.div, eS(ew({
                                role: "option",
                                "aria-labelledby": b,
                                "data-highlighted": v ? "" : void 0,
                                "aria-selected": u && v,
                                "data-state": u ? "checked" : "unchecked",
                                "aria-disabled": i || void 0,
                                "data-disabled": i ? "" : void 0,
                                tabIndex: i ? void 0 : -1
                            }, l), {
                                ref: g,
                                onFocus: nG(l.onFocus, function() {
                                    return h(!0)
                                }),
                                onBlur: nG(l.onBlur, function() {
                                    return h(!1)
                                }),
                                onClick: nG(l.onClick, function() {
                                    "mouse" !== y.current && x()
                                }),
                                onPointerUp: nG(l.onPointerUp, function() {
                                    "mouse" === y.current && x()
                                }),
                                onPointerDown: nG(l.onPointerDown, function(e) {
                                    y.current = e.pointerType
                                }),
                                onPointerMove: nG(l.onPointerMove, function(e) {
                                    if (y.current = e.pointerType, i) {
                                        var t;
                                        null == (t = c.onItemLeave) || t.call(c)
                                    } else "mouse" === y.current && e.currentTarget.focus({
                                        preventScroll: !0
                                    })
                                }),
                                onPointerLeave: nG(l.onPointerLeave, function(e) {
                                    if (e.currentTarget === document.activeElement) {
                                        var t;
                                        null == (t = c.onItemLeave) || t.call(c)
                                    }
                                }),
                                onKeyDown: nG(l.onKeyDown, function(e) {
                                    var t;
                                    ((null == (t = c.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (c2.includes(e.key) && x(), " " === e.key && e.preventDefault())
                                })
                            }))
                        })
                    })
                });
            uD.displayName = uP;
            var u_ = "SelectItemText",
                uF = en.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = (e.className, e.style, tU(e, ["__scopeSelect", "className", "style"])),
                        a = un(u_, n),
                        i = ug(u_, n),
                        o = uI(u_, n),
                        l = ui(u_, n),
                        s = et(en.useState(null), 2),
                        c = s[0],
                        u = s[1],
                        d = tY(t, function(e) {
                            return u(e)
                        }, o.onItemTextChange, function(e) {
                            var t;
                            return null == (t = i.itemTextRefCallback) ? void 0 : t.call(i, e, o.value, o.disabled)
                        }),
                        f = null == c ? void 0 : c.textContent,
                        m = en.useMemo(function() {
                            return (0, X.jsx)("option", {
                                value: o.value,
                                disabled: o.disabled,
                                children: f
                            }, o.value)
                        }, [o.disabled, o.value, f]),
                        p = l.onNativeOptionAdd,
                        v = l.onNativeOptionRemove;
                    return nZ(function() {
                        return p(m),
                            function() {
                                return v(m)
                            }
                    }, [p, v, m]), (0, X.jsxs)(X.Fragment, {
                        children: [(0, X.jsx)(rt.span, eS(ew({
                            id: o.textId
                        }, r), {
                            ref: d
                        })), o.isSelected && a.valueNode && !a.valueNodeHasChildren ? n6.createPortal(r.children, a.valueNode) : null]
                    })
                });
            uF.displayName = u_;
            var uz = "SelectItemIndicator";
            en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tU(e, ["__scopeSelect"]);
                return uI(uz, n).isSelected ? (0, X.jsx)(rt.span, eS(ew({
                    "aria-hidden": !0
                }, r), {
                    ref: t
                })) : null
            }).displayName = uz;
            var uU = "SelectScrollUpButton";
            en.forwardRef(function(e, t) {
                var n = ug(uU, e.__scopeSelect),
                    r = uN(uU, e.__scopeSelect),
                    a = et(en.useState(!1), 2),
                    i = a[0],
                    o = a[1],
                    l = tY(t, r.onScrollButtonChange);
                return nZ(function() {
                    if (n.viewport && n.isPositioned) {
                        var e = function() {
                                o(t.scrollTop > 0)
                            },
                            t = n.viewport;
                        return e(), t.addEventListener("scroll", e),
                            function() {
                                return t.removeEventListener("scroll", e)
                            }
                    }
                }, [n.viewport, n.isPositioned]), i ? (0, X.jsx)(uW, eS(ew({}, e), {
                    ref: l,
                    onAutoScroll: function() {
                        var e = n.viewport,
                            t = n.selectedItem;
                        e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
                    }
                })) : null
            }).displayName = uU;
            var uH = "SelectScrollDownButton";
            en.forwardRef(function(e, t) {
                var n = ug(uH, e.__scopeSelect),
                    r = uN(uH, e.__scopeSelect),
                    a = et(en.useState(!1), 2),
                    i = a[0],
                    o = a[1],
                    l = tY(t, r.onScrollButtonChange);
                return nZ(function() {
                    if (n.viewport && n.isPositioned) {
                        var e = function() {
                                var e = t.scrollHeight - t.clientHeight;
                                o(Math.ceil(t.scrollTop) < e)
                            },
                            t = n.viewport;
                        return e(), t.addEventListener("scroll", e),
                            function() {
                                return t.removeEventListener("scroll", e)
                            }
                    }
                }, [n.viewport, n.isPositioned]), i ? (0, X.jsx)(uW, eS(ew({}, e), {
                    ref: l,
                    onAutoScroll: function() {
                        var e = n.viewport,
                            t = n.selectedItem;
                        e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
                    }
                })) : null
            }).displayName = uH;
            var uW = en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.onAutoScroll,
                    a = tU(e, ["__scopeSelect", "onAutoScroll"]),
                    i = ug("SelectScrollButton", n),
                    o = en.useRef(null),
                    l = c6(n),
                    s = en.useCallback(function() {
                        null !== o.current && (window.clearInterval(o.current), o.current = null)
                    }, []);
                return en.useEffect(function() {
                    return function() {
                        return s()
                    }
                }, [s]), nZ(function() {
                    var e, t = l().find(function(e) {
                        return e.ref.current === document.activeElement
                    });
                    null == t || null == (e = t.ref.current) || e.scrollIntoView({
                        block: "nearest"
                    })
                }, [l]), (0, X.jsx)(rt.div, eS(ew({
                    "aria-hidden": !0
                }, a), {
                    ref: t,
                    style: ew({
                        flexShrink: 0
                    }, a.style),
                    onPointerDown: nG(a.onPointerDown, function() {
                        null === o.current && (o.current = window.setInterval(r, 50))
                    }),
                    onPointerMove: nG(a.onPointerMove, function() {
                        var e;
                        null == (e = i.onItemLeave) || e.call(i), null === o.current && (o.current = window.setInterval(r, 50))
                    }),
                    onPointerLeave: nG(a.onPointerLeave, function() {
                        s()
                    })
                }))
            });
            en.forwardRef(function(e, t) {
                e.__scopeSelect;
                var n = tU(e, ["__scopeSelect"]);
                return (0, X.jsx)(rt.div, eS(ew({
                    "aria-hidden": !0
                }, n), {
                    ref: t
                }))
            }).displayName = "SelectSeparator";
            var uV = "SelectArrow";

            function uB(e) {
                return "" === e || void 0 === e
            }
            en.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tU(e, ["__scopeSelect"]),
                    a = c9(n),
                    i = un(uV, n),
                    o = ug(uV, n);
                return i.open && "popper" === o.position ? (0, X.jsx)(cy, eS(ew({}, a, r), {
                    ref: t
                })) : null
            }).displayName = uV;
            var uK = en.forwardRef(function(e, t) {
                var n = e.value,
                    r = tU(e, ["value"]),
                    a = en.useRef(null),
                    i = tY(t, a),
                    o = so(n);
                return en.useEffect(function() {
                    var e = a.current,
                        t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
                    if (o !== n && t) {
                        var r = new Event("change", {
                            bubbles: !0
                        });
                        t.call(e, n), e.dispatchEvent(r)
                    }
                }, [o, n]), (0, X.jsx)(c0, {
                    asChild: !0,
                    children: (0, X.jsx)("select", eS(ew({}, r), {
                        ref: i,
                        defaultValue: n
                    }))
                })
            });

            function uq(e) {
                var t = n2(e),
                    n = en.useRef(""),
                    r = en.useRef(0),
                    a = en.useCallback(function(e) {
                        var a = n.current + e;
                        t(a),
                            function e(t) {
                                n.current = t, window.clearTimeout(r.current), "" !== t && (r.current = window.setTimeout(function() {
                                    return e("")
                                }, 1e3))
                            }(a)
                    }, [t]),
                    i = en.useCallback(function() {
                        n.current = "", window.clearTimeout(r.current)
                    }, []);
                return en.useEffect(function() {
                    return function() {
                        return window.clearTimeout(r.current)
                    }
                }, []), [n, a, i]
            }

            function uX(e, t, n) {
                var r, a, i = t.length > 1 && Array.from(t).every(function(e) {
                        return e === t[0]
                    }) ? t[0] : t,
                    o = n ? e.indexOf(n) : -1,
                    l = (r = e, a = Math.max(o, 0), r.map(function(e, t) {
                        return r[(a + t) % r.length]
                    }));
                1 === i.length && (l = l.filter(function(e) {
                    return e !== n
                }));
                var s = l.find(function(e) {
                    return e.textValue.toLowerCase().startsWith(i.toLowerCase())
                });
                return s !== n ? s : void 0
            }
            uK.displayName = "BubbleSelect";
            var uY = (0, en.createContext)(null),
                uG = {
                    XSmall: "size-300",
                    Small: "size-400",
                    Medium: "size-500",
                    Large: "size-600"
                },
                uQ = {
                    XSmall: "padding-x-medium",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                u$ = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                uZ = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                uJ = {
                    XSmall: "gap-xsmall",
                    Small: "gap-small",
                    Medium: "gap-small",
                    Large: "gap-small"
                },
                u0 = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                u1 = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                };
            (0, en.forwardRef)(function(e, t) {
                var n = e.label,
                    r = e.labelTooltip,
                    a = e.ariaLabelledBy,
                    i = e.ariaLabel,
                    o = e.className,
                    l = e.size,
                    s = e.variant,
                    c = void 0 === s ? "Standard" : s,
                    u = e.value,
                    d = e.placeholder,
                    f = e.isDisabled,
                    m = e.hasError,
                    p = e.hint,
                    v = e.onValueChange,
                    h = e.onOpenChange,
                    g = e.children,
                    b = lW(),
                    y = (0, en.useMemo)(function() {
                        return {
                            size: l
                        }
                    }, [l]),
                    x = n ? er().createElement("span", {
                        id: b,
                        className: tW(u$[l], "content-emphasis")
                    }, n) : null;
                return er().createElement(uY.Provider, {
                    value: y
                }, er().createElement("div", {
                    className: tW("flex flex-col", f && ["opacity-[0.5]", "pointer-events-none"], uJ[l], o)
                }, x && (r ? er().createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, x, er().createElement(lV, r)) : x), er().createElement(uo, {
                    value: u,
                    disabled: f,
                    onValueChange: v,
                    onOpenChange: h
                }, er().createElement(us, {
                    className: tW("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", c$[c], cZ[c], u0[l], u1[l], uQ[l], uZ[l], m ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", void 0 === u ? "content-muted" : "content-default"),
                    ref: t,
                    "aria-labelledby": n ? b : a,
                    "aria-label": i
                }, er().createElement(tB, null), er().createElement("div", {
                    className: "grow-1 text-truncate-split text-align-x-left"
                }, er().createElement(uu, {
                    placeholder: d
                })), er().createElement(ud, {
                    className: tW(uG[l], "icon icon-regular-chevron-large-down content-default")
                })), er().createElement(uf, null, er().createElement(up, {
                    position: "popper",
                    className: "padding-y-small foundation-web-portal-zindex",
                    style: {
                        maxHeight: "var(--radix-select-content-available-height)"
                    }
                }, g))), p && er().createElement("span", {
                    className: tW("text-caption-small", {
                        "content-system-alert": m,
                        "content-default": !m
                    })
                }, p)))
            }).displayName = "Dropdown";
            var u2 = {
                    XSmall: "radius-medium",
                    Small: "radius-large",
                    Medium: "radius-large",
                    Large: "radius-large"
                },
                u4 = {
                    XSmall: "padding-xsmall",
                    Small: "padding-small",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                u5 = {
                    XSmall: "padding-x-medium",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                u3 = {
                    XSmall: "padding-y-xsmall",
                    Small: "padding-y-small",
                    Medium: "padding-y-small",
                    Large: "padding-y-medium"
                },
                u6 = {
                    XSmall: "gap-x-medium",
                    Small: "gap-x-medium",
                    Medium: "gap-x-medium",
                    Large: "gap-x-large"
                },
                u7 = {
                    XSmall: "gap-y-xxsmall",
                    Small: "gap-y-xxsmall",
                    Medium: "gap-y-xsmall",
                    Large: "gap-y-xsmall"
                },
                u8 = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                u9 = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                de = (0, en.createContext)(null),
                dt = function() {
                    var e = (0, en.useContext)(de);
                    if (!e) throw Error("Menu components must be used within a Menu");
                    return e
                },
                dn = function(e) {
                    var t, n = e.children,
                        r = e.className,
                        a = e.size,
                        i = (0, en.useContext)(uY),
                        o = i ? "dropdown" : "standalone",
                        l = null != (t = null != a ? a : null == i ? void 0 : i.size) ? t : "Medium",
                        s = (0, en.useMemo)(function() {
                            return {
                                size: l,
                                mode: o
                            }
                        }, [l, o]),
                        c = tW("foundation-web-menu bg-surface-100 stroke-standard stroke-default shadow-transient-high", u2[l], r),
                        u = "standalone" === o ? er().createElement(l9, {
                            asChild: !0,
                            orientation: "vertical",
                            loop: !0
                        }, er().createElement("div", {
                            role: "menu",
                            tabIndex: -1,
                            className: c
                        }, n)) : er().createElement("div", {
                            className: c
                        }, n);
                    return er().createElement(de.Provider, {
                        value: s
                    }, "dropdown" === o ? er().createElement(uT, {
                        asChild: !0,
                        style: {
                            width: "var(--radix-popper-anchor-width)"
                        }
                    }, u) : u)
                },
                dr = function(e) {
                    var t = e.children,
                        n = e.className,
                        r = dt().size;
                    return er().createElement("div", {
                        role: "group",
                        className: tW(u4[r], n)
                    }, t)
                },
                da = function(e) {
                    var t, n = e.value,
                        r = e.leading,
                        a = e.title,
                        i = e.description,
                        o = e.trailing,
                        l = e.disabled,
                        s = e.className,
                        c = e.onSelect,
                        u = e.asChild,
                        d = e.children,
                        f = tU(e, ["value", "leading", "title", "description", "trailing", "disabled", "className", "onSelect", "asChild", "children"]),
                        m = dt(),
                        p = m.size,
                        v = m.mode,
                        h = tW(tV, "foundation-web-menu-item flex items-center content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full", u8[p], u5[p], u3[p], u6[p], u9[p], l && "opacity-[0.5]", l && "pointer-events-none", s),
                        g = er().createElement("span", {
                            className: "foundation-web-menu-item-title text-no-wrap text-truncate-split content-emphasis"
                        }, a);
                    switch (v) {
                        case "dropdown":
                            g = er().createElement(uF, {
                                asChild: !0
                            }, g);
                            break;
                        case "standalone":
                            break;
                        default:
                            console.error("Invalid menu mode:", v)
                    }
                    var b = er().createElement(er().Fragment, null, !l && er().createElement(tB, null), r, er().createElement("div", {
                        className: tW("grow-1 text-truncate-split flex flex-col", u7[p])
                    }, g, i && er().createElement("div", {
                        className: "foundation-web-menu-item-description content-muted"
                    }, i)), o);
                    if (u) {
                        f.as;
                        var y = tU(f, ["as"]),
                            x = er().Children.only(d),
                            w = void 0 === a && x.props.children;
                        t = er().createElement(tZ, eS(ew({}, y), {
                            role: "standalone" === v ? "menuitem" : void 0,
                            "aria-disabled": l || void 0,
                            className: h,
                            style: {
                                outlineOffset: 0
                            },
                            onClick: l ? void 0 : c
                        }), w ? er().cloneElement(x, {}, er().createElement(er().Fragment, null, !l && er().createElement(tB, null), x.props.children)) : er().cloneElement(x, {}, b))
                    } else if ("a" === f.as) {
                        f.as;
                        var S = f.href,
                            C = tU(f, ["as", "href"]);
                        t = er().createElement("a", eS(ew({}, C), {
                            role: "standalone" === v ? "menuitem" : void 0,
                            "aria-disabled": l,
                            href: l ? void 0 : S,
                            className: h,
                            style: {
                                outlineOffset: 0,
                                textDecoration: "none"
                            },
                            onClick: l ? void 0 : c
                        }), b)
                    } else {
                        f.as;
                        var N = tU(f, ["as"]);
                        t = er().createElement("button", eS(ew({
                            type: "button"
                        }, N), {
                            role: "standalone" === v ? "menuitem" : void 0,
                            "aria-disabled": l,
                            className: h,
                            style: {
                                outlineOffset: 0
                            },
                            onClick: l ? void 0 : c
                        }), b)
                    }
                    return "dropdown" === v ? er().createElement(uD, {
                        value: n,
                        disabled: l,
                        asChild: !0
                    }, t) : er().createElement(sn, {
                        asChild: !0,
                        focusable: !0,
                        tabStopId: n
                    }, t)
                },
                di = function(e) {
                    var t, n = e.options,
                        r = e.value,
                        a = e.onSelect,
                        i = e.ariaLabel,
                        o = et((0, en.useState)(!1), 2),
                        l = o[0],
                        s = o[1],
                        c = n.find(function(e) {
                            return e.value === r
                        });
                    return (0, X.jsxs)(cY, {
                        open: l,
                        onOpenChange: s,
                        children: [(0, X.jsx)(cG, {
                            asChild: !0,
                            children: (0, X.jsx)(nE, {
                                className: "filter-dropdown-chip",
                                text: null != (t = null == c ? void 0 : c.label) ? t : "",
                                size: "Medium",
                                trailingIconName: "icon-filled-chevron-large-down",
                                isChecked: l,
                                onCheckedChange: s
                            })
                        }), (0, X.jsx)(cQ, {
                            align: "start",
                            ariaLabel: i,
                            className: "filter-dropdown-menu",
                            children: (0, X.jsx)(dn, {
                                size: "Medium",
                                children: (0, X.jsx)(dr, {
                                    children: n.map(function(e) {
                                        return (0, X.jsx)(da, {
                                            value: e.value,
                                            title: e.label,
                                            trailing: e.value === r ? (0, X.jsx)(nf, {
                                                name: "icon-filled-check",
                                                size: "Small"
                                            }) : void 0,
                                            onSelect: function() {
                                                s(!1), a(e.value)
                                            }
                                        }, e.value)
                                    })
                                })
                            })
                        })]
                    })
                },
                dl = function(e) {
                    var t = e.item,
                        n = e.selected,
                        r = e.unavailable,
                        a = e.onClick,
                        i = (0, Q.useTranslation)().translate,
                        o = function() {
                            a(t)
                        },
                        l = r ? (0, X.jsxs)("div", {
                            className: "item-card-equipped",
                            children: [n && (0, X.jsx)("span", {
                                className: "icon-check-selection"
                            }), t.isOnHold && (0, X.jsxs)("div", {
                                className: "item-card-holding",
                                children: [(0, X.jsx)("div", {
                                    className: "icon-uiblox-pending"
                                }), (0, X.jsx)("div", {
                                    className: "item-card-holding-label font-header-2",
                                    children: i("Label.Holding")
                                })]
                            })]
                        }) : null;
                    return (0, X.jsx)("div", {
                        className: "trade-inventory-card".concat(r ? " is-unavailable" : ""),
                        role: "button",
                        tabIndex: 0,
                        "aria-pressed": n,
                        onClickCapture: function(e) {
                            e.target.closest(".item-card-thumb-container") && (e.preventDefault(), e.stopPropagation(), o())
                        },
                        onKeyDown: function(e) {
                            ("Enter" === e.key || " " === e.key) && (e.preventDefault(), o())
                        },
                        children: (0, X.jsx)(ls, {
                            item: t,
                            overlay: l
                        })
                    })
                },
                ds = {
                    XSmall: "padding-x-small",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-medium"
                },
                dc = {
                    XSmall: "gap-x-xsmall",
                    Small: "gap-x-small",
                    Medium: "gap-x-small",
                    Large: "gap-x-small"
                },
                du = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                },
                dd = {
                    Rounded: {
                        XSmall: "radius-small",
                        Small: "radius-medium",
                        Medium: "radius-medium",
                        Large: "radius-medium"
                    },
                    Pill: {
                        XSmall: "radius-circle",
                        Small: "radius-circle",
                        Medium: "radius-circle",
                        Large: "radius-circle"
                    },
                    Square: {
                        XSmall: "radius-none",
                        Small: "radius-none",
                        Medium: "radius-none",
                        Large: "radius-none"
                    }
                },
                df = {
                    XSmall: ["text-body-small", "placeholder:text-body-small"],
                    Small: ["text-body-small", "placeholder:text-body-small"],
                    Medium: ["text-body-medium", "placeholder:text-body-medium"],
                    Large: ["text-body-large", "placeholder:text-body-large"]
                },
                dm = "Large",
                dp = (0, en.forwardRef)(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.label,
                        o = r.leadingIconName,
                        l = r.trailingIconName,
                        s = r.leadingIconNode,
                        c = r.trailingIconNode,
                        u = r.hasError,
                        d = r.error,
                        f = r.helperText,
                        m = r.size,
                        p = void 0 === m ? dm : m,
                        v = r.variant,
                        h = void 0 === v ? "Standard" : v,
                        g = r.shape,
                        b = r.isRequired,
                        y = r.isDisabled,
                        x = r.className,
                        w = r.style,
                        S = r.inputContainerClassName,
                        C = r.inputContainerStyle,
                        N = r.id,
                        E = r.placeholder,
                        T = tU(r, ["label", "leadingIconName", "trailingIconName", "leadingIconNode", "trailingIconNode", "hasError", "error", "helperText", "size", "variant", "shape", "isRequired", "isDisabled", "className", "style", "inputContainerClassName", "inputContainerStyle", "id", "placeholder"]),
                        R = et(a, 1)[0],
                        j = lW(),
                        k = N || j,
                        A = "".concat(k, "-description"),
                        L = null != p ? p : dm,
                        P = u || !!d,
                        O = d || f,
                        M = null != o ? o : void 0 === s ? "icon-regular-magnifying-glass" : void 0,
                        I = (0, en.useMemo)(function() {
                            return M ? er().createElement(nf, {
                                name: M,
                                size: L,
                                className: "content-emphasis",
                                "data-testid": "search-input-leading-icon"
                            }) : s
                        }, [M, s, L]),
                        D = (0, en.useMemo)(function() {
                            return l ? er().createElement(nf, {
                                name: l,
                                size: L,
                                className: "content-emphasis",
                                "data-testid": "search-input-trailing-icon"
                            }) : c
                        }, [L, l, c]);
                    return er().createElement("div", {
                        "data-testid": "search-input-wrapper",
                        className: tW("flex width-full flex-col gap-small", x, ex({}, tK, y)),
                        style: w
                    }, i && er().createElement("label", {
                        htmlFor: k,
                        className: tW("text-title-small content-emphasis")
                    }, i, b && er().createElement(er().Fragment, null, " ", er().createElement("span", {
                        className: "content-default"
                    }, "*"))), er().createElement("div", {
                        "data-testid": "search-input-container",
                        className: tW("foundation-web-input flex items-center width-full", !y && "relative clip group/interactable focus-visible:outline-focus disabled:outline-none", cZ[h], c$[h], S, du[L], dd[void 0 === g ? "Rounded" : g][L], ds[L], dc[L], P ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                        style: C
                    }, er().createElement(tB, {
                        className: "pointer-events-none"
                    }), I && er().createElement("div", {
                        className: "flex shrink-0 items-center"
                    }, I), er().createElement("input", ew({
                        type: "search",
                        id: k,
                        ref: R,
                        placeholder: void 0 === E ? "Search" : E,
                        className: tW("width-full min-width-0 padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted [appearance:none]", df[L], "[&::-webkit-search-cancel-button]:hidden [&::-webkit-search-decoration]:hidden [&::-webkit-search-results-button]:hidden [&::-webkit-search-results-decoration]:hidden"),
                        "aria-invalid": P,
                        "aria-describedby": O ? A : void 0,
                        required: b,
                        disabled: y
                    }, T)), D && er().createElement("div", {
                        className: "flex shrink-0 items-center",
                        "data-testid": "search-input-trailing-accessory"
                    }, D)), O && er().createElement("span", {
                        id: A,
                        className: tW("text-caption-small", {
                            "content-system-alert": P,
                            "content-default": !P
                        })
                    }, O))
                });
            dp.displayName = "SearchInput";
            var dv = function(e) {
                    var t = e.isOpen,
                        n = e.value,
                        r = e.onChange,
                        a = e.onOpen,
                        i = e.onClose,
                        o = (0, Q.useTranslation)().translate,
                        l = (0, en.useRef)(null),
                        s = o("Label.Search"),
                        c = o("Action.Close");
                    (0, en.useEffect)(function() {
                        if (t) {
                            var e;
                            null == (e = l.current) || e.focus()
                        }
                    }, [t]);
                    var u = function() {
                        r(""), i()
                    };
                    return (0, X.jsx)("div", {
                        className: "inventory-search".concat(t ? " is-open" : ""),
                        children: t ? (0, X.jsx)(dp, {
                            ref: l,
                            size: "Medium",
                            name: "inventory-search",
                            value: n,
                            placeholder: s,
                            maxLength: eg.inventorySearchMaxLength,
                            autoComplete: "off",
                            "aria-label": s,
                            trailingIconNode: (0, X.jsx)(t9, {
                                className: "inventory-search-clear",
                                icon: "icon-regular-x",
                                ariaLabel: c,
                                variant: "Utility",
                                size: "XSmall",
                                isCircular: !0,
                                onClick: u
                            }),
                            onChange: function(e) {
                                r(e.target.value)
                            },
                            onKeyDown: function(e) {
                                "Escape" === e.key && (e.preventDefault(), u())
                            }
                        }) : (0, X.jsx)(t9, {
                            className: "inventory-search-toggle",
                            icon: "icon-regular-magnifying-glass",
                            ariaLabel: s,
                            variant: "Utility",
                            size: "Small",
                            isCircular: !0,
                            onClick: a
                        })
                    })
                },
                dh = function(e) {
                    var t, n = e.user,
                        r = e.onItemClick,
                        a = e.isItemInOffers,
                        i = e.isItemUnavailable,
                        o = (0, Q.useTranslation)().translate,
                        l = ce(n.id),
                        s = n.id === (null == (t = (0, em.authenticatedUser)()) ? void 0 : t.id),
                        c = et((0, en.useState)(!1), 2),
                        u = c[0],
                        d = c[1],
                        f = (0, en.useMemo)(function() {
                            return eg.inventoryFilters.map(function(e) {
                                return {
                                    value: e.value,
                                    label: o(e.labelKey)
                                }
                            })
                        }, [o]),
                        m = s ? o("Label.YourInventory") : o("Label.TheirInventory", {
                            username: n.displayName
                        }),
                        p = !l.loading && !l.loadFailed && 0 === l.items.length;
                    return (0, X.jsxs)("div", {
                        className: "col-xs-12 trade-inventory-panel",
                        children: [(0, X.jsx)("div", {
                            className: "row inventory-panel-header",
                            children: (0, X.jsx)("h2", {
                                className: "inventory-label paired-name",
                                children: m
                            })
                        }), (0, X.jsxs)("div", {
                            className: "inventory-filter-row",
                            children: [(0, X.jsx)(di, {
                                options: f,
                                value: l.filter,
                                onSelect: function(e) {
                                    l.setFilter(e), tc(te, "switchAccessoryType", {
                                        type: e || null
                                    }), tu(ti, "switchAccessoryType", {
                                        filterType: "inventoryCategory",
                                        value: e || null
                                    })
                                },
                                ariaLabel: o("Label.Category")
                            }), (0, X.jsx)(dv, {
                                isOpen: u,
                                value: l.search,
                                onChange: l.setSearch,
                                onOpen: function() {
                                    d(!0)
                                },
                                onClose: function() {
                                    d(!1)
                                }
                            })]
                        }), (0, X.jsxs)("div", {
                            children: [(0, X.jsx)("ul", {
                                className: "hlist item-cards item-cards-stackable",
                                children: l.items.map(function(e) {
                                    return (0, X.jsx)("li", {
                                        className: "list-item item-card trade-item-card",
                                        children: (0, X.jsx)(dl, {
                                            item: e,
                                            selected: a(e),
                                            unavailable: i(e),
                                            onClick: r
                                        })
                                    }, e.id)
                                })
                            }), l.loading && (0, X.jsx)("div", {
                                className: "flex justify-center margin-y-small",
                                children: (0, X.jsx)(nt, {
                                    ariaLabel: o("Label.Loading", void 0, "Loading"),
                                    size: "Medium",
                                    variant: "Indeterminate"
                                })
                            }), !l.loading && l.loadFailed && (0, X.jsx)("div", {
                                className: "col-xs-12 container-empty",
                                children: o("Error.TradeUnknownError")
                            }), p && ("" !== l.appliedSearch ? (0, X.jsx)("div", {
                                className: "col-xs-12 container-empty",
                                children: o("Label.NoResultsFound", void 0, "No results found")
                            }) : s ? "" !== l.filter ? (0, X.jsx)("div", {
                                className: "col-xs-12 container-empty",
                                children: o("Label.YourInventoryEmpty")
                            }) : (0, X.jsx)(lL, {
                                className: "trade-inventory-empty-state",
                                title: o("Label.YouHaveNoRobloxLimiteds"),
                                subtitle: o("Label.ShopForMoreToStartTrading")
                            }) : (0, X.jsx)("div", {
                                className: "col-xs-12 container-empty",
                                children: o("Label.TheirInventoryEmpty")
                            })), (l.hasPrev || l.hasNext) && (0, X.jsxs)("div", {
                                className: "trade-inventory-pager",
                                children: [(0, X.jsx)(t9, {
                                    icon: "icon-regular-chevron-small-left",
                                    variant: "Utility",
                                    size: "Small",
                                    isCircular: !0,
                                    isDisabled: !l.hasPrev || l.loading,
                                    ariaLabel: o("Action.Back"),
                                    onClick: l.loadPrev
                                }), (0, X.jsx)("span", {
                                    className: "trade-inventory-pager-label",
                                    children: o("Label.CurrentPage", {
                                        currentPage: l.page
                                    })
                                }), (0, X.jsx)(t9, {
                                    icon: "icon-regular-chevron-small-right",
                                    variant: "Utility",
                                    size: "Small",
                                    isCircular: !0,
                                    isDisabled: !l.hasNext || l.loading,
                                    ariaLabel: o("Action.Next"),
                                    onClick: function() {
                                        tc(te, "inventoryPage"), l.loadNext()
                                    }
                                })]
                            })]
                        })]
                    })
                },
                dg = {
                    XSmall: "padding-x-small",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-medium"
                },
                db = {
                    XSmall: "gap-x-xsmall",
                    Small: "gap-x-small",
                    Medium: "gap-x-small",
                    Large: "gap-x-small"
                },
                dy = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                },
                dx = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                dw = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                dS = {
                    XSmall: ["text-body-small", "placeholder:text-body-small"],
                    Small: ["text-body-small", "placeholder:text-body-small"],
                    Medium: ["text-body-medium", "placeholder:text-body-medium"],
                    Large: ["text-body-large", "placeholder:text-body-large"]
                },
                dC = (0, en.forwardRef)(function(e, t) {
                    var n = tH([e, t]),
                        r = n[0],
                        a = n.slice(1),
                        i = r.label,
                        o = r.labelTooltip,
                        l = r.leadingIconName,
                        s = r.trailingIconName,
                        c = r.leadingIconNode,
                        u = r.trailingIconNode,
                        d = r.hasError,
                        f = r.error,
                        m = r.helperText,
                        p = r.size,
                        v = r.variant,
                        h = void 0 === v ? "Standard" : v,
                        g = r.isRequired,
                        b = r.isDisabled,
                        y = r.className,
                        x = r.style,
                        w = r.inputContainerClassName,
                        S = r.inputContainerClassStyle,
                        C = r.id,
                        N = tU(r, ["label", "labelTooltip", "leadingIconName", "trailingIconName", "leadingIconNode", "trailingIconNode", "hasError", "error", "helperText", "size", "variant", "isRequired", "isDisabled", "className", "style", "inputContainerClassName", "inputContainerClassStyle", "id"]),
                        E = et(a, 1)[0],
                        T = lW(),
                        R = C || T,
                        j = "".concat(R, "-description"),
                        k = null != p ? p : "Large",
                        A = d || !!f,
                        L = f || m,
                        P = (0, en.useMemo)(function() {
                            return l ? er().createElement(nf, {
                                name: l,
                                size: k,
                                className: "content-emphasis",
                                "data-testid": "text-input-leading-icon"
                            }) : c
                        }, [l, c, k]),
                        O = (0, en.useMemo)(function() {
                            return s ? er().createElement(nf, {
                                name: s,
                                size: k,
                                className: "content-emphasis",
                                "data-testid": "text-input-trailing-icon"
                            }) : u
                        }, [k, s, u]),
                        M = i ? er().createElement("label", {
                            htmlFor: R,
                            className: tW(dw[k], "content-emphasis")
                        }, i, g && er().createElement(er().Fragment, null, " ", er().createElement("span", {
                            className: "content-default"
                        }, "*"))) : null;
                    return er().createElement("div", {
                        "data-testid": "text-input-wrapper",
                        className: tW("flex width-full flex-col gap-small ".concat(y), ex({}, tK, b)),
                        style: x
                    }, M && (o ? er().createElement("div", {
                        className: "flex items-center gap-xsmall"
                    }, M, er().createElement(lV, o)) : M), er().createElement("div", {
                        "data-testid": "text-input-container",
                        className: tW("foundation-web-input flex items-center width-full", cZ[h], c$[h], w, dy[k], dx[k], dg[k], db[k], A ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                        style: S
                    }, P, er().createElement("input", eS(ew({
                        type: "text",
                        id: R,
                        ref: E,
                        className: tW("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", dS[k]),
                        style: {
                            appearance: "none"
                        },
                        "aria-invalid": A,
                        "aria-describedby": L ? j : void 0,
                        required: g
                    }, N), {
                        disabled: b
                    })), O), L && er().createElement("span", {
                        id: j,
                        className: tW("text-caption-small", {
                            "content-system-alert": A,
                            "content-default": !A
                        })
                    }, L))
                });
            dC.displayName = "TextInput";
            var dN = function(e) {
                    var t, n = e.offer,
                        r = e.onRemoveItem,
                        a = e.onRobuxChange,
                        i = e.onRobuxBlur,
                        o = e.isRobuxValid,
                        l = e.doesItemHaveError,
                        s = e.getItemErrorReason,
                        c = e.robuxLocked,
                        u = void 0 !== c && c,
                        d = (0, Q.useTranslation)().translate,
                        f = o(n.robux),
                        m = !!(n.robux && n.robux > 0),
                        p = d("Message.YouCanOnlyRequestRobuxFromPlusUsers", void 0, "This user needs Roblox Plus to send Robux as part of the trade"),
                        v = function(e) {
                            var t = "Bundle" === e.itemTarget.itemType,
                                n = "".concat(t ? "/bundles" : "/catalog", "/").concat(e.itemTarget.targetId, "/").concat(encodeURIComponent(e.itemName.trim().replace(/[^\w\s-]/g, "").replace(/\s+/g, "-"))),
                                a = l(e);
                            return (0, X.jsxs)("div", {
                                className: "trade-request-item".concat(a ? " invalid-request-item" : ""),
                                children: [(0, X.jsx)(t9, {
                                    className: "trade-request-item-remove",
                                    icon: "icon-regular-x",
                                    ariaLabel: "".concat(d("Action.Remove"), " ").concat(e.itemName),
                                    variant: "Utility",
                                    size: "Small",
                                    isCircular: !0,
                                    onClick: function() {
                                        r(e)
                                    }
                                }), (0, X.jsx)(nj.Thumbnail2d, {
                                    type: t ? nj.ThumbnailTypes.bundleThumbnail : nj.ThumbnailTypes.assetThumbnail,
                                    targetId: e.itemTarget.targetId,
                                    size: nj.DefaultThumbnailSize
                                }), (0, X.jsx)("div", {
                                    className: "text-lead item-name",
                                    title: e.itemName,
                                    children: (0, X.jsx)("span", {
                                        children: (0, X.jsx)("a", {
                                            href: n,
                                            target: "_blank",
                                            rel: "noreferrer",
                                            children: e.itemName
                                        })
                                    })
                                }), !!e.recentAveragePrice && (0, X.jsxs)("div", {
                                    className: "item-value",
                                    children: [(0, X.jsx)("span", {
                                        className: "icon-robux-16x16"
                                    }), (0, X.jsx)("span", {
                                        className: "text-robux",
                                        children: (0, ek.formatNumber)(e.recentAveragePrice || 0)
                                    })]
                                }), a && (0, X.jsx)("span", {
                                    className: "text-error",
                                    children: s(e)
                                })]
                            })
                        };
                    return (0, X.jsxs)("div", {
                        className: "trade-request-window-offer",
                        children: [(0, X.jsx)("h2", {
                            children: n.label
                        }), n.slots.map(function(e, t) {
                            if ("item" === e.type && e.tradableItem) {
                                var n;
                                return (0, X.jsx)("div", {
                                    title: ez(e.tradableItem, d),
                                    children: v(e.tradableItem)
                                }, null != (n = e.tradableItem.id) ? n : t)
                            }
                            return "add-item" === e.type ? (0, X.jsx)("div", {
                                className: "trade-request-item draggable-border"
                            }, "add-".concat(t)) : (0, X.jsx)("div", {
                                className: "trade-request-item blank-item"
                            }, "empty-".concat(t))
                        }), (0, X.jsx)(dC, {
                            className: "robux-input-group".concat(u ? " robux-input-group-locked" : ""),
                            size: "Medium",
                            name: "robux",
                            type: "text",
                            inputMode: "numeric",
                            pattern: "\\d*",
                            autoComplete: "off",
                            placeholder: u ? p : d("Label.PlusRobuxAmount"),
                            value: null === n.robux ? "" : String(n.robux),
                            isDisabled: u,
                            hasError: !f,
                            leadingIconName: "icon-regular-robux",
                            title: u ? p : void 0,
                            "aria-label": u ? p : void 0,
                            onChange: function(e) {
                                u || a(n.user.id, e.target.value)
                            },
                            onBlur: function() {
                                i(n)
                            }
                        }), m && (0, X.jsxs)("div", {
                            className: "robux-line",
                            children: [(0, X.jsx)("span", {
                                className: "text-secondary",
                                children: d("Label.AfterRobuxFee", {
                                    percent: "".concat(eI())
                                })
                            }), (0, X.jsxs)("span", {
                                className: "robux-line-amount",
                                children: [(0, X.jsx)("span", {
                                    className: "icon-robux-16x16"
                                }), (0, X.jsx)("span", {
                                    className: "text-secondary robux-line-value",
                                    children: (0, ek.formatNumber)(eD(null != (t = n.robux) ? t : 0))
                                })]
                            })]
                        }), (0, X.jsxs)("div", {
                            className: "robux-line",
                            children: [(0, X.jsx)("span", {
                                className: "text-lead",
                                children: d("Label.TotalValue")
                            }), (0, X.jsxs)("span", {
                                className: "robux-line-amount",
                                children: [(0, X.jsx)("span", {
                                    className: "icon-robux-16x16"
                                }), (0, X.jsx)("span", {
                                    className: "text-robux-lg robux-line-value",
                                    children: (0, ek.formatNumber)(e_(n))
                                })]
                            })]
                        })]
                    })
                },
                dE = function(e) {
                    var t, n = e.route,
                        r = e.systemFeedbackService,
                        a = (0, Q.useTranslation)().translate,
                        i = ef().navigate,
                        o = (0, en.useMemo)(function() {
                            return eV()
                        }, []),
                        l = s8(r),
                        s = (0, en.useRef)(!1);
                    (0, en.useEffect)(function() {
                        if (!s.current) {
                            s.current = !0;
                            var e = "counter" === n.view,
                                t = tx();
                            tu(tn, e ? "counterTrade" : "createTrade", {
                                state: e ? eg.states.counterTrade : eg.states.tradeWithUser,
                                referrer: t.referrer,
                                entrySource: t.entrySource
                            })
                        }
                    }, [n.view]);
                    var c = (0, en.useMemo)(function() {
                        return l.offers.toSorted(function(e, t) {
                            return Number(t.isMyOffer) - Number(e.isMyOffer)
                        })
                    }, [l.offers]);
                    return tT("TradeRequest render: view=", n.view, "loaded=", l.loaded, "initError=", l.initError, "offers=", l.offers.length), (0, X.jsxs)("div", {
                        className: "trades-react trade-request-react".concat(o ? " is-mobile" : ""),
                        children: [(0, X.jsxs)("div", {
                            className: "trade-request-window",
                            children: [(0, X.jsxs)(s1, {
                                as: "button",
                                type: "button",
                                className: "trade-request-back",
                                underline: "always",
                                onClick: function() {
                                    i({
                                        view: "list"
                                    })
                                },
                                children: [(0, X.jsx)(nf, {
                                    name: "icon-regular-arrow-small-left",
                                    size: "Small"
                                }), (0, X.jsx)("span", {
                                    children: a("Action.BackToTrades")
                                })]
                            }), (0, X.jsx)("h1", {
                                className: "trades-header-nowrap",
                                children: l.partner && (0, X.jsx)("span", {
                                    className: "paired-name",
                                    dangerouslySetInnerHTML: {
                                        __html: a("Label.TradeWithPartner", {
                                            username: l.partner.nameForDisplay
                                        })
                                    }
                                })
                            }), (0, X.jsx)("span", {
                                className: "trade-holding-container",
                                children: (0, X.jsx)(lo, {
                                    position: "bottom-end",
                                    title: a("Label.HoldingPolicy"),
                                    description: a("Message.HoldingPolicy"),
                                    children: (0, X.jsx)(ll, {
                                        asChild: !0,
                                        children: (0, X.jsxs)("span", {
                                            className: "tooltip-container",
                                            tabIndex: 0,
                                            children: [(0, X.jsx)("span", {
                                                className: "font-caption-body text trade-holding-period-label",
                                                children: a("Label.HoldingPeriod")
                                            }), (0, X.jsx)("span", {
                                                className: "icon-actions-info-sm"
                                            })]
                                        })
                                    })
                                })
                            }), !l.loaded && !l.initError && (0, X.jsx)("div", {
                                className: "trade-request-loading flex justify-center margin-y-large",
                                children: (0, X.jsx)(nt, {
                                    ariaLabel: a("Label.Loading", void 0, "Loading"),
                                    size: "Medium",
                                    variant: "Indeterminate"
                                })
                            }), l.initError && (0, X.jsx)("div", {
                                className: "text-error section-content-off",
                                children: l.initError
                            }), l.loaded && (0, X.jsx)("div", {
                                className: "trade-request-window-body",
                                children: c.map(function(e, t) {
                                    return (0, X.jsxs)(er().Fragment, {
                                        children: [(0, X.jsx)("div", {
                                            className: "inventory-panel-holder",
                                            children: (0, X.jsx)(dh, {
                                                user: e.user,
                                                onItemClick: l.toggleItem,
                                                isItemInOffers: l.isItemInOffers,
                                                isItemUnavailable: l.isItemUnavailable
                                            })
                                        }), (0, X.jsx)("div", {
                                            className: "trade-request-window-offers-parent",
                                            children: (0, X.jsxs)("div", {
                                                className: "trade-request-window-offers",
                                                children: [(0, X.jsx)(dN, {
                                                    offer: e,
                                                    onRemoveItem: l.removeItem,
                                                    onRobuxChange: l.setRobux,
                                                    onRobuxBlur: l.onRobuxBlur,
                                                    isRobuxValid: l.isRobuxAmountValid,
                                                    doesItemHaveError: l.doesItemHaveError,
                                                    getItemErrorReason: l.getItemErrorReason,
                                                    robuxLocked: !e.isMyOffer && l.isPartnerRobuxLocked
                                                }), t === c.length - 1 && (0, X.jsxs)(er().Fragment, {
                                                    children: [l.error && (0, X.jsx)("div", {
                                                        className: "text-error",
                                                        children: l.error
                                                    }), (0, X.jsx)(nF, {
                                                        className: "width-full",
                                                        variant: "Emphasis",
                                                        size: "Medium",
                                                        isDisabled: l.tradePending,
                                                        isLoading: l.tradePending,
                                                        onClick: l.requestSend,
                                                        children: a("Label.RequestTrade")
                                                    })]
                                                })]
                                            })
                                        })]
                                    }, e.user.id)
                                })
                            })]
                        }), (0, X.jsx)(aF, {
                            open: l.confirmSendOpen,
                            title: a("Header.SendOffer"),
                            body: a("Label.TradesAreFinalOnceComplete"),
                            actionText: a("Action.SendTrade"),
                            actionVariant: "Emphasis",
                            neutralText: a("Action.Cancel"),
                            closeLabel: a("Action.Close"),
                            footerNote: (0, X.jsx)("div", {
                                className: "text-footer",
                                children: a("Label.ItemsMayBeHeldUpToDaysAfterTrading", {
                                    days: eg.holdingPeriodDays
                                })
                            }),
                            onAction: l.confirmSend,
                            onCancel: l.cancelSend
                        }), (0, X.jsx)(aF, {
                            open: null !== l.economicBody,
                            title: a("Heading.EconomicRestrictionsError"),
                            body: null != (t = l.economicBody) ? t : "",
                            showAction: !1,
                            neutralText: a("Action.Cancel"),
                            closeLabel: a("Action.Close"),
                            onCancel: l.dismissEconomic
                        }), (0, X.jsx)(aF, {
                            open: l.verificationRedirectOpen,
                            title: a("Heading.TwoStepVerificationRequired"),
                            body: a("Message.TwoStepVerificationRequired"),
                            actionText: a("Action.GoToSecurity"),
                            actionVariant: "Emphasis",
                            neutralText: a("Action.Cancel"),
                            closeLabel: a("Action.Close"),
                            onAction: function() {
                                l.dismissVerificationRedirect(), nH()
                            },
                            onCancel: l.dismissVerificationRedirect
                        }), (0, X.jsx)(lR, {
                            isOpen: l.plusUpsellOpen,
                            titleKey: l.plusUpsellTitleKey,
                            onOpenChange: function(e) {
                                e || l.dismissPlusUpsell()
                            },
                            onGetPlusClick: function() {
                                tc(te, "getPlusUpsell")
                            }
                        }), (0, X.jsx)(lk, {
                            isOpen: l.ageCheckPromptOpen,
                            onOpenChange: function(e) {
                                e || l.dismissAgeCheckPrompt()
                            },
                            onContinue: l.startAgeCheck
                        })]
                    })
                },
                dT = function(e) {
                    var t = e.systemFeedbackService;
                    return tC(), (0, X.jsxs)(er().Fragment, {
                        children: [(0, X.jsx)(tO, {}), (0, X.jsx)(s$, {
                            systemFeedbackService: t
                        })]
                    })
                },
                dR = function() {
                    var e = (0, Q.useTranslation)().translate,
                        t = (0, ea.useSystemFeedback)(),
                        n = t.SystemFeedbackComponent,
                        r = t.systemFeedbackService,
                        a = et((0, en.useState)(function() {
                            var e;
                            return null != (e = es()) ? e : {
                                view: "list"
                            }
                        }), 2),
                        i = a[0],
                        o = a[1],
                        l = (0, en.useCallback)(function(e) {
                            var t = ec(e);
                            tT("navigate ->", e, "path:", t), window.history.pushState(null, "", t), o(e)
                        }, []);
                    return (0, en.useEffect)(function() {
                        var e = function() {
                            var e, t = null != (e = es()) ? e : {
                                view: "list"
                            };
                            tT("popstate ->", t), o(t)
                        };
                        return window.addEventListener("popstate", e),
                            function() {
                                window.removeEventListener("popstate", e)
                            }
                    }, []), tT("render app view:", i.view, i), (0, X.jsxs)(ed, {
                        value: {
                            route: i,
                            navigate: l
                        },
                        children: [(0, X.jsx)(tz, {
                            fallbackMessage: e("Error.FailedToLoadTradesList"),
                            children: "list" === i.view ? (0, X.jsx)(dT, {
                                systemFeedbackService: r
                            }) : (0, X.jsx)(dE, {
                                route: i,
                                systemFeedbackService: r
                            })
                        }), (0, X.jsx)(n, {}), (0, X.jsx)("div", {
                            id: "2sv-popup-container"
                        })]
                    })
                },
                dj = function() {
                    return (0, X.jsx)(Q.TranslationProvider, {
                        config: ei.P,
                        children: (0, X.jsx)(ea.SystemFeedbackProvider, {
                            children: (0, X.jsx)(dR, {})
                        })
                    })
                };
            G()(function() {
                var e = document.getElementById("trades-web-app") || document.getElementById("trades-container");
                if (!e) {
                    tj("No container found for React trades mounting (looked for #trades-web-app / #trades-container)."), tb("mount", "No container found for React trades mounting");
                    return
                }
                e.classList.add("trades-container"), tT("mounting React trades into", "#".concat(e.id), "route:", es());
                try {
                    (0, Q.renderWithErrorBoundary)((0, X.jsx)(dj, {}), e), tT("React trades mounted successfully")
                } catch (e) {
                    tj("React trades failed to mount", e), tb("mount", e)
                }
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "Trades");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/trades-b2484481ce1cd810.js.map