! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "e9b036a3791ecfb4e49ba54c50e3d1a5fd51531f"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "4e4bdfcb-5c9b-4a42-943e-b85f17ed79ee", e._sentryDebugIdIdentifier = "sentry-dbid-4e4bdfcb-5c9b-4a42-943e-b85f17ed79ee")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e, t, n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R, N, I, D, B, O, U, M, F, L, k, H, j, G, W, V, X, z, K, Y, q, Z, Q, J = {},
        $ = {};

    function ee(e) {
        var t = $[e];
        if (void 0 !== t) return t.exports;
        var n = $[e] = {
            exports: {}
        };
        return J[e](n, n.exports, ee), n.exports
    }
    ee.m = J, ee.n = function(e) {
        var t = e && e.__esModule ? function() {
            return e.default
        } : function() {
            return e
        };
        return ee.d(t, {
            a: t
        }), t
    }, ee.d = function(e, t) {
        for (var n in t) ee.o(t, n) && !ee.o(e, n) && Object.defineProperty(e, n, {
            enumerable: !0,
            get: t[n]
        })
    }, ee.o = function(e, t) {
        return Object.prototype.hasOwnProperty.call(e, t)
    }, ee.r = function(e) {
        "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
            value: "Module"
        }), Object.defineProperty(e, "__esModule", {
            value: !0
        })
    }, ee.nc = void 0, ee.rv = function() {
        return "1.7.12"
    }, ee.ruid = "bundler=rspack@1.7.12";
    var et = window.React,
        en = ee.n(et),
        er = window.ReactDOM,
        ei = ee.n(er),
        ea = globalThis.window,
        eo = globalThis.document,
        eu = void 0 === ea ? void 0 : ea,
        el = void 0 === eo ? void 0 : eo;

    function es(e, t, n, r, i, a, o) {
        try {
            var u = e[a](o),
                l = u.value
        } catch (e) {
            n(e);
            return
        }
        u.done ? t(l) : Promise.resolve(l).then(r, i)
    }

    function ec(e) {
        return function() {
            var t = this,
                n = arguments;
            return new Promise(function(r, i) {
                var a = e.apply(t, n);

                function o(e) {
                    es(a, r, i, o, u, "next", e)
                }

                function u(e) {
                    es(a, r, i, o, u, "throw", e)
                }
                o(void 0)
            })
        }
    }

    function ed(e, t) {
        return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
    }

    function ef(e, t) {
        if (!ed(e, t)) throw TypeError("Cannot call a class as a function")
    }

    function eh(e, t) {
        for (var n = 0; n < t.length; n++) {
            var r = t[n];
            r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
        }
    }

    function ep(e, t, n) {
        return t && eh(e.prototype, t), n && eh(e, n), e
    }

    function em(e, t, n) {
        return t in e ? Object.defineProperty(e, t, {
            value: n,
            enumerable: !0,
            configurable: !0,
            writable: !0
        }) : e[t] = n, e
    }

    function ev(e, t) {
        var n, r, i, a = {
                label: 0,
                sent: function() {
                    if (1 & i[0]) throw i[1];
                    return i[1]
                },
                trys: [],
                ops: []
            },
            o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
            u = Object.defineProperty;
        return u(o, "next", {
            value: l(0)
        }), u(o, "throw", {
            value: l(1)
        }), u(o, "return", {
            value: l(2)
        }), "function" == typeof Symbol && u(o, Symbol.iterator, {
            value: function() {
                return this
            }
        }), o;

        function l(u) {
            return function(l) {
                var s = [u, l];
                if (n) throw TypeError("Generator is already executing.");
                for (; o && (o = 0, s[0] && (a = 0)), a;) try {
                    if (n = 1, r && (i = 2 & s[0] ? r.return : s[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, s[1])).done) return i;
                    switch (r = 0, i && (s = [2 & s[0], i.value]), s[0]) {
                        case 0:
                        case 1:
                            i = s;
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
                            if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                a = 0;
                                continue
                            }
                            if (3 === s[0] && (!i || s[1] > i[0] && s[1] < i[3])) {
                                a.label = s[1];
                                break
                            }
                            if (6 === s[0] && a.label < i[1]) {
                                a.label = i[1], i = s;
                                break
                            }
                            if (i && a.label < i[2]) {
                                a.label = i[2], a.ops.push(s);
                                break
                            }
                            i[2] && a.ops.pop(), a.trys.pop();
                            continue
                    }
                    s = t.call(e, a)
                } catch (e) {
                    s = [6, e], r = 0
                } finally {
                    n = i = 0
                }
                if (5 & s[0]) throw s[1];
                return {
                    value: s[0] ? s[1] : void 0,
                    done: !0
                }
            }
        }
    }
    var eg = window.Roblox["core-scripts"].intl.intl,
        eE = ee.n(eg),
        ey = window.Roblox["core-scripts"].intl.translation,
        eb = window.Roblox["core-lib"].index;

    function ex(e) {
        if (Array.isArray(e)) return e
    }

    function e_() {
        throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
    }

    function eC(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
        return r
    }

    function ew(e, t) {
        if (e) {
            if ("string" == typeof e) return eC(e, t);
            var n = Object.prototype.toString.call(e).slice(8, -1);
            if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
            if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return eC(e, t)
        }
    }

    function eA(e, t) {
        return ex(e) || function(e, t) {
            var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != i) {
                var a = [],
                    o = !0,
                    u = !1;
                try {
                    for (i = i.call(e); !(o = (n = i.next()).done) && (a.push(n.value), !t || a.length !== t); o = !0);
                } catch (e) {
                    u = !0, r = e
                } finally {
                    try {
                        o || null == i.return || i.return()
                    } finally {
                        if (u) throw r
                    }
                }
                return a
            }
        }(e, t) || ew(e, t) || e_()
    }

    function eS(e) {
        if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
    }

    function eP(e) {
        return function(e) {
            if (Array.isArray(e)) return eC(e)
        }(e) || eS(e) || ew(e) || function() {
            throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }
    eP(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(eP(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
    var eT = eP(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(eP(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
        eR = eP(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(eP(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"])),
        eN = function(e) {
            var t = eA(e.split("-"), 2),
                n = t[0],
                r = t[1];
            return "".concat(n, "-").concat(null == r ? void 0 : r.toUpperCase())
        };
    eP(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(eP(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
    var eI = new Map([
        ["zh_cjv", "zh_cn"]
    ]);

    function eD() {
        var e, t;
        return null != (e = null != (t = function() {
            if (!("u" < typeof document)) {
                var e = document.documentElement.lang;
                if (e) return (0, eb.arrayIncludes)(eR, e) ? e.toLowerCase() : void 0
            }
        }()) ? t : function() {
            if ("u" < typeof document) return;
            var e, t = document.querySelector('meta[name="locale-data"]');
            if (ed(t, HTMLMetaElement)) {
                var n = t.dataset.languageCode;
                if (n) {
                    var r = null != (e = eI.get(n)) ? e : n;
                    if ((0, eb.arrayIncludes)(eT, r)) return r.replace("_", "-")
                }
            }
        }()) ? e : "en-us"
    }
    var eB = function(e, t) {
            var n;
            return (n = eD(), {
                dateTime: function(e, t) {
                    try {
                        return new Intl.DateTimeFormat(eN(n), t).format(ed(e, Date) ? e : new Date(e))
                    } catch (e) {
                        return ""
                    }
                },
                number: function(e, t) {
                    try {
                        return new Intl.NumberFormat(eN(n), t).format(e)
                    } catch (t) {
                        return String(e)
                    }
                }
            }).dateTime(e, t)
        },
        eO = window.Roblox["core-scripts"].util.upsell;

    function eU(e) {
        for (var t = 1; t < arguments.length; t++) {
            var n = null != arguments[t] ? arguments[t] : {},
                r = Object.keys(n);
            "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                return Object.getOwnPropertyDescriptor(n, e).enumerable
            }))), r.forEach(function(t) {
                em(e, t, n[t])
            })
        }
        return e
    }

    function eM(e, t) {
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
    var eF = "function" == typeof crypto.randomUUID,
        eL = function() {
            var e = new Uint8Array(16);
            crypto.getRandomValues(e);
            var t = Array.from(e, function(e, t) {
                return (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")
            });
            return "".concat(t.slice(0, 4).join(""), "-").concat(t.slice(4, 6).join(""), "-").concat(t.slice(6, 8).join(""), "-") + "".concat(t.slice(8, 10).join(""), "-").concat(t.slice(10, 16).join(""))
        },
        ek = function() {
            return eF ? crypto.randomUUID() : eL()
        },
        eH = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i,
        ej = window.Roblox["core-scripts"].meta.device,
        eG = window.Roblox["core-scripts"].environmentUrls,
        eW = ee.n(eG),
        eV = function e() {
            var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                baseUrl: ""
            };
            ef(this, e), em(this, "configuration", void 0), em(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
        },
        eX = function() {
            function e() {
                var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : new eV;
                ef(this, e), em(this, "configuration", void 0), em(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
            }
            return ep(e, [{
                key: "sendEvent",
                value: function(e) {
                    var t = e.localTime,
                        n = e.target,
                        r = e.eventType,
                        i = e.context,
                        a = e.additionalProperties,
                        o = e.currentUrl,
                        u = e.guestId,
                        l = e.sessionId,
                        s = t.toISOString(),
                        c = new URL("".concat(this.baseUrl, "/pe"));
                    return c.searchParams.append("t", n), c.searchParams.append("evt", r), c.searchParams.append("ctx", i), c.searchParams.append("lt", s), c.searchParams.append("url", o || window.location.href), void 0 !== u && c.searchParams.append("gid", u), void 0 !== l && c.searchParams.append("sid", l), void 0 !== a && Object.keys(a).forEach(function(e) {
                        var t;
                        c.searchParams.append(e, (null != (t = a[e]) ? t : "").toString())
                    }), fetch(c.href, {
                        credentials: "same-origin"
                    })
                }
            }, {
                key: "sendEventViaImg",
                value: function(e, t) {
                    var n = this.buildEventUrl(e),
                        r = new Image;
                    return r.src = n.href, r.onload = function() {
                        void 0 !== t && t(!0)
                    }, r.onerror = function() {
                        void 0 !== t && t(!1)
                    }, r
                }
            }, {
                key: "sendEventViaFetch",
                value: function(e, t) {
                    return ec(function() {
                        var n;
                        return ev(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    return [4, fetch(this.buildEventUrl(e).href, {
                                        mode: "cors",
                                        credentials: "include",
                                        keepalive: !0
                                    }).then(function(e) {
                                        return e.ok
                                    }, function() {
                                        return !1
                                    })];
                                case 1:
                                    return n = r.sent(), null == t || t(n), [2]
                            }
                        })
                    }).call(this)
                }
            }, {
                key: "buildEventUrl",
                value: function(e) {
                    var t = e.localTime,
                        n = e.target,
                        r = e.eventType,
                        i = e.context,
                        a = e.additionalProperties,
                        o = e.currentUrl,
                        u = e.guestId,
                        l = e.sessionId,
                        s = t.toISOString(),
                        c = new URL("".concat(this.baseUrl, "/e.png"));
                    return c.searchParams.append("t", n), c.searchParams.append("evt", r), c.searchParams.append("ctx", i), c.searchParams.append("lt", s), c.searchParams.append("url", o || window.location.href), void 0 !== u && c.searchParams.append("gid", u), void 0 !== l && c.searchParams.append("sid", l), void 0 !== a && Object.keys(a).forEach(function(e) {
                        var t;
                        c.searchParams.append(e, (null != (t = a[e]) ? t : "").toString())
                    }), c
                }
            }]), e
        }(),
        ez = function(e) {
            var t, n = "".concat(e, "="),
                r = null == (t = document.cookie.split("; ").find(function(e) {
                    return e.startsWith(n)
                })) ? void 0 : t.slice(n.length);
            return null == r ? null : {
                name: e,
                value: decodeURIComponent(r)
            }
        },
        eK = function(e, t, n) {
            var r, i = null == n.sameSite ? "" : ";samesite=".concat(n.sameSite),
                a = null == n.domain ? "" : ";domain=".concat(n.domain),
                o = ";path=".concat(null != (r = n.path) ? r : "/"),
                u = null == n.expires ? "" : ";expires=".concat(n.expires.toUTCString()),
                l = null == n.maxAge ? "" : ";max-age=".concat(n.maxAge);
            document.cookie = "".concat(e, "=").concat(encodeURIComponent(t), ";secure").concat(i).concat(a).concat(o).concat(u).concat(l)
        },
        eY = function(e, t, n) {
            eK(e, t, n)
        },
        eq = function(e, t) {
            eK(e, "", {
                domain: t.domain,
                path: t.path,
                expires: new Date(0)
            })
        },
        eZ = "RBXPaymentsFlowContext",
        eQ = {
            WEB_ROBUX_PURCHASE: "WebRobuxPurchase",
            MOBILE_WEB_ROBUX_PURCHASE: "MobileWebRobuxPurchase",
            MOBILE_WEB_PREMIUM_PURCHASE: "MobileWebPremiumPurchase",
            WEB_PREMIUM_PURCHASE: "WebPremiumPurchase",
            WEB_CATALOG_ROBUX_UPSELL: "WebCatalogRobuxUpsell",
            WEB_CATALOG_PREMIUM_UPSELL: "WebCatalogPremiumUpsell",
            WEB_CATALOG_COLLECTIVE_ITEM_ROBUX_UPSELL: "WebCatalogCollectiveItemRobuxUpsell",
            WEB_CATALOG_BUNDLE_ITEM_ROBUX_UPSELL: "WebCatalogBundleItemRobuxUpsell",
            WEB_PAID_GAME_ROBUX_UPSELL: "WebPaidGameRobuxUpsell",
            WEB_GAME_PASS_ROBUX_UPSELL: "WebGamePassRobuxUpsell",
            WEB_DEVELOPER_PRODUCT_ROBUX_UPSELL: "WebDeveloperProductRobuxUpsell",
            WEB_PRIVATE_SERVER_ROBUX_UPSELL: "WebPrivateServerRobuxUpsell",
            WEB_CATALOG_CART_ROBUX_UPSELL: "WebCatalogCartRobuxUpsell",
            WEBVIEW_ROBUX_PURCHASE: "WebViewRobuxPurchase",
            WEBVIEW_PREMIUM_PURCHASE: "WebViewPremiumPurchase",
            WEB_ROBUX_GIFT_PURCHASE: "WebRobuxGiftPurchase",
            WEB_ROBUX_GIFT_POST_CHECKOUT: "WebRobuxGiftPostCheckout",
            WEB_GIFT_CARD_PURCHASE: "WebGiftCardPurchase",
            WEB_REDEEM_PAGE: "WebRedeemPage",
            WEB_PAYMENT_METHODS_SETTING: "WebPaymentMethodsSetting",
            WEB_ROBLOX_PLUS_PURCHASE: "WebRobloxPlusPurchase",
            MOBILE_WEB_ROBLOX_PLUS_PURCHASE: "MobileWebRobloxPlusPurchase",
            WEBVIEW_ROBLOX_PLUS_PURCHASE: "WebViewRobloxPlusPurchase",
            WEB_CATALOG_SINGLE_ITEM_PLUS_UPSELL: "WebCatalogSingleItemPlusUpsell",
            WEB_CATALOG_RESALE_ITEM_PLUS_UPSELL: "WebCatalogResaleItemPlusUpsell",
            WEB_CATALOG_BUNDLE_ITEM_PLUS_UPSELL: "WebCatalogBundleItemPlusUpsell",
            WEB_DEVELOPER_SUBSCRIPTION_PLUS_UPSELL: "WebDeveloperSubscriptionPlusUpsell",
            WEB_GAME_PASS_PLUS_UPSELL: "WebGamePassPlusUpsell",
            WEB_DEVELOPER_PRODUCT_PLUS_UPSELL: "WebDeveloperProductPlusUpsell",
            WEB_PRIVATE_SERVER_PLUS_UPSELL: "WebPrivateServerPlusUpsell",
            WEB_APP_THEME_PLUS_UPSELL: "WebAppThemePlusUpsell",
            WEB_PROFILE_FRAME_PLUS_UPSELL: "WebProfileFramePlusUpsell"
        },
        eJ = {
            ROBUX_UPSELL: "RobuxUpsell",
            ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE: "RobuxUpsellExceedLargestPackage",
            PURCHASE_WARNING: "PurchaseWarning",
            LEAVE_ROBLOX_WARNING: "LeaveRobloxWarning",
            PREMIUM_DISCLOSURES: "PremiumDisclosures",
            PRODUCT_PURCHASE: "ProductPurchase",
            PRODUCT_PURCHASE_IMPRESSION: "ProductPurchaseImpression",
            PRODUCT_PURCHASE_LOADING: "ProductPurchaseLoading",
            PRODUCT_PURCHASE_QUICK_PAY: "ProductPurchaseQuickPay",
            QUICK_PAY_3DS: "QuickPay3DS",
            PREMIUM_PURCHASE: "PremiumPurchase",
            MEMBERSHIP: "Membership",
            MEMBERSHIP_ANGULAR: "MembershipAngular",
            PREMIUM_UPSELL: "PremiumUpsell",
            PAYMENT_METHOD: "PaymentMethod",
            MOBILE_PAYMENT_METHOD: "MobilePaymentMethod",
            MOBILE_PAYMENT_METHOD_SAMSUNG_PAY: "MobilePaymentMethodSamsungPay",
            MOBILE_PAYMENT_METHOD_REDEEM_CREDIT: "MobilePaymentMethodRedeemCredit",
            NAVIGATION_MENU: "NavigationMenu",
            PREPARE_PAYMENT_ERROR_OCCURRED: "PreparePaymentErrorOccured",
            XSOLLA: "Xsolla",
            XSOLLA_OTHER: "Xsolla Other",
            XSOLLA_SAVED_PAYMENT_METHOD: "Xsolla SavedCard",
            PAYPAL_POST_PROCESS: "Paypal Post Process",
            BRAINTREE_POST_PROCESS: "Braintree Post Process",
            BRAINTREE_PAYPAL_SAVED_PAYMENT: "Braintree PayPal Checkout With Saved Profile",
            ROBLOX_CREDIT: "Roblox Credit",
            ROBLOX_CREDIT_CHECKOUT: "Roblox Credit Checkout",
            ROBLOX_CREDIT_CHECKOUT_WITH_TAX: "Roblox Credit Checkout With Tax",
            ROBLOX_CREDIT_CHECKOUT_WITHOUT_TAX: "Roblox Credit Checkout Without Tax",
            ROBLOX_CREDIT_CAPTCHA: "Roblox Credit Captcha",
            LOADING: "Loading",
            CHECKOUT_SUCCESS: "Checkout Success",
            MOBILE_WEB_CHECKOUT_SUCCESS: "MobileWebCheckoutSuccess",
            SUCCESS: "Success",
            ERROR: "Error",
            NAVIGATION_ROBUX_TEXT: "NavigationRobuxText",
            NAVIGATION_DROPDOWN_MENU: "NavigationDropdownMenu",
            LEFT_NAVIGATION_BAR: "LeftNavigationBar",
            TRANSACTION_PAGE: "TransactionPage",
            CATALOG_LIST_PAGE: "CatalogListPage",
            ROBLOX_CREDIT_SETTING_BILLING_PAGE: "RobloxCreditBillingPage",
            REDEEM_ROBLOX_CARD_PAGE: "RedeemRobloxCardPage",
            PURCHASE_VPC_MODAL: "PurchaseVpcModal",
            OPTIMIZED_PURCHASE_VPC_MODAL: "OptimizedPurchaseVpcModal",
            ROBUX_GIFT_LANDING_PAGE: "RobuxGiftLandingPage",
            ROBUX_GIFT_BUNDLE_MESSAGE_PAGE: "RobuxGiftBundleMessagePage",
            ROBUX_GIFT_PRODUCT_SELECTION: "RobuxGiftProductSelection",
            ROBUX_GIFT_MESSAGE_SELECTION: "RobuxGiftMessageSelection",
            ROBUX_GIFT_PHONE_SUBMISSION: "RobuxGiftPhoneSubmission",
            ROBUX_GIFT_PHONE_AUTHENTICATION: "RobuxGiftPhoneAuthentication",
            ROBUX_GIFT_POST_CHECKOUT_SUCCESS: "RobuxGiftPostCheckoutSuccess",
            ROBUX_GIFT_POST_CHECKOUT_FAILURE: "RobuxGiftPostCheckoutFailure",
            ROBUX_GIFT_REQUEST_BANNER: "WebRobuxGiftRequestBanner",
            GIFT_CARD: "GiftCard",
            SHOP_GIFT_CARDS: "ShopGiftCards",
            ECONOMIC_RESTRICTION_ERROR: "EconomicRestrictionError",
            CREDIT_PACKAGE_PURCHASE_MODAL_WITH_TAX: "CreditPackagePurchaseModalWithTax",
            CREDIT_PACKAGE_PURCHASE_MODAL_WITHOUT_TAX: "CreditPackagePurchaseModalWithoutTax",
            CREDIT_CONVERSION_MODAL_WITH_TAX: "CreditConversionModalWithTax",
            CREDIT_CONVERSION_MODAL_WITHOUT_TAX: "CreditConversionModalWithoutTax",
            CREDIT_BALANCE_BIILLING_ADDRESS_FORM: "CreditBalanceBillingAddressForm",
            ROBUX_REDIRECT_BANNER: "RobuxRedirectBanner",
            NUVEI_REDIRECTED_TO_EXTERNAL_PAYMENT_PAGE: "NuveiRedirectedToExternalPaymentPage",
            NUVEI_SIMPLY_CONNECT_LOADED: "NuveiSimplyConnectLoaded",
            NUVEI_TRANSACTION_APPROVED: "NuveiTransactionApproved",
            NUVEI_TRANSACTION_DECLINED: "NuveiTransactionDeclined",
            NUVEI_TRANSACTION_PENDING: "NuveiTransactionPending",
            NUVEI_SESSION_TIMED_OUT: "NuveiSessionTimedOut",
            NUVEI: "Nuvei",
            ROBUX_GIFT: "RobuxGift",
            ROBUX_GIFT_MODAL: "RobuxGiftModal",
            POST_PURCHASE: "PostPurchase",
            FIRST_TIME_PURCHASE_CONSENT_MODAL: "FirstTimePurchaseConsentModal",
            ROBLOX_PLUS_LANDING: "RobloxPlusLanding",
            ROBLOX_PLUS_UPSELL_BANNER: "RobloxPlusUpsellBanner",
            ROBLOX_PLUS_BUY_ROBUX: "RobloxPlusBuyRobux",
            ROBUX_SEND_TRANSFERS: "RobuxSendTransfers",
            ROBUX_PENDING_TRANSFERS: "RobuxPendingTransfers",
            REDEEM_CREDIT_FOOTER: "RedeemCreditFooter",
            REDEEM_CREDIT_GET_PLUS_MODAL: "RedeemCreditGetPlusModal",
            IOS_PURCHASE_RESTART_ALERT: "IosPurchaseRestartAlert",
            NATIVE_PURCHASE_UI_SHOWN_TIME: "NativePurchaseUiShownTime",
            EARLY_CLICK: "EarlyClick",
            BUY_ROBUX_HYDRATION: "BuyRobuxHydration",
            PURCHASE_SPINNER: "PurchaseSpinner"
        },
        e$ = {
            VIEW_SHOWN: "ViewShown",
            USER_INPUT: "UserInput"
        },
        e0 = eM(eU({}, {
            U13PaymentModal: "U13PaymentModal",
            U13MonthlyThreshold1Modal: "U13MonthlyThreshold1Modal",
            U13MonthlyThreshold2Modal: "U13MonthlyThreshold2Modal",
            ParentalConsentWarningPaymentModal13To17: "ParentalConsentWarningPaymentModal13To17",
            RequireEmailVerification: "RequireEmailVerification"
        }, {
            FraudPaymentAuthorizationAttempt: "FraudPaymentAuthorizationAttempt",
            FraudVirtualEconomyAbuse: "FraudVirtualEconomyAbuse",
            FraudAbuseOfAffiliateSystem: "FraudAbuseOfAffiliateSystem",
            FraudAttemptedUnauthorizedPaymentMethodUse: "FraudAttemptedUnauthorizedPaymentMethodUse",
            FraudRepeatedRefundRequests: "FraudRepeatedRefundRequests",
            FraudSuspiciousRefundRequests: "FraudSuspiciousRefundRequests",
            FraudUnauthorizedPurchase: "FraudUnauthorizedPurchase",
            FraudUseOfUnauthorizedOffPlatformTransactions: "FraudUseOfUnauthorizedOffPlatformTransactions",
            FraudUseOfUnauthorizedPaymentMethod: "FraudUseOfUnauthorizedPaymentMethod",
            FraudSuspiciousAccountPatterns: "FraudSuspiciousAccountPatterns",
            FraudChargeback: "FraudChargeback",
            None: "None",
            PurchaseNotEnabled: "PurchaseNotEnabled",
            SpendLimitExceeded: "SpendLimitExceeded"
        }), {
            SUBMIT_ORDER: "Submit Order",
            REDEEM: "Redeem",
            BUY_ROBUX: "Buy Robux",
            BUY_ROBUX_AND_ITEM: "Buy Robux and Item",
            BUY_GIFT_CARD: "Buy Gift Card",
            CONTINUE_TO_CASHSTAR: "Continue to Cashstar",
            CONTINUE_TO_VNG: "Continue to Vng",
            EXTERNAL_LINK_MODAL: "External Link Modal",
            CANCEL: "Cancel",
            CLOSE: "Close",
            CONTINUE: "Continue",
            BACK: "Back",
            CARD_NUMBER_FORM: "Card Number Form",
            PAY_NOW: "Pay Now",
            PROCEED_TO_CHECKOUT: "Proceed to Checkout",
            SEND_RECEIPT_TO_EMAIL: "Send receipt to email",
            OPEN_EXTERNAL_LINK: "External Link",
            PAYMENT_METHOD_LIST: "Other payment method list",
            GIFT_CARD: "Gift Card",
            OK: "OK",
            PREMIUM: "Premium",
            GET_PREMIUM: "Get Premium",
            GO_TO_ROBUX_STORE: "Go To Robux Store",
            U13_PAYMENT_MODAL: "U13PaymentModal",
            U13_PARENTAL_CONSENT_WARNING: "U13ParentalConsentWarning",
            PAYMENT_MODAL_13_TO_17: "PaymentModal13To17",
            U13_MONTHLY_THRESHOLD_1_MODAL: "U13MonthlyThreshold1Modal",
            U13_MONTHLY_THRESHOLD_2_MODAL: "U13MonthlyThreshold2Modal",
            REQUIRE_EMAIL_VERIFICATION: "RequireEmailVerification",
            PURCHASE: "PURCHASE",
            REQUIRE_TWO_STEP_VERIFICATION: "RequireTwoStepVerification",
            ROBUX_ICON: "Robux Icon",
            PAGE_REFRESHED: "PageRefreshed",
            BACK_FORWARD_DETECTED: "Back/Forward Triggered",
            PAGE_LOADED_FROM_BACK_FORWARD_CACHE: "Back/Forward Triggered & Loaded From Cache",
            GO_TO_ROBUX_PURCHASE_PAGE: "Go to Robux Purchase Page",
            BILLING_EMAIL_NOT_PREFILLED: "Billing Email Not Prefilled",
            CREDIT_CONVERSION: "Credit Conversion",
            GO_TO_SETTINGS: "Go to Settings",
            PREPARE_PAYMENT_REQUEST_FETCH_FAILED: "PreparePaymentRequestFetchFailed",
            PREPARE_PAYMENT_REQUEST_FLOOD_CHECKED: "PreparePaymentRequestFloodChecked",
            PREPARE_PAYMENT_REQUEST_REDIRECTED: "PreparePaymentRequestRedirected",
            PAYMENT_METHOD_DROPDOWN: "Payment Method Dropdown",
            USE_DIFFERENT_PAYMENT_METHOD: "Use Different Payment Method",
            SAMSUNG_PAY_SELECTED: "Samsung Pay Selected",
            REDEEM_CREDIT_SELECTED: "Redeem Credit Selected",
            GIFT_NOW: "Gift now",
            CHECKOUT: "Checkout",
            VERIFY: "Verify",
            REQUEST_ROBUX: "Request Robux",
            BUY_NOW: "Buy Now",
            ADD_TO_CART: "Add to Cart",
            GIFT_CARD_AMOUNT_BUTTON: "GiftCardAmountButton",
            GIFT_CARD_TYPE_BUTTON: "GiftCardTypeButton",
            GIFT_CARD_RECIPIENT_TYPE_BUTTON: "GiftCardRecipientTypeButton",
            JOIN: "Join",
            BUY_REDIRECT: "Buy (redirect)",
            RETURN_TO_APP: "Return to app",
            SHOW_MORE: "Show more",
            SHOW_LESS: "Show less",
            TOGGLE_ON: "Toggle (on)",
            TOGGLE_OFF: "Toggle (off)",
            BUY: "Buy",
            PURCHASE_SUCCESS: "Purchase Success",
            CONFIRM: "Confirm",
            ROBLOX_PLUS_FREE_TRIAL: "RobloxPlusFreeTrial",
            ROBLOX_PLUS_SUBSCRIBE: "RobloxPlusSubscribe",
            ROBLOX_PLUS_BUNDLE_SHEET_OPENED: "RobloxPlusBundleSheetOpened",
            ROBLOX_PLUS_BUNDLE_TIER_SELECTED: "RobloxPlusBundleTierSelected",
            ROBLOX_PLUS_BILLING_PERIOD_SHEET_OPENED: "RobloxPlusBillingPeriodSheetOpened",
            ROBLOX_PLUS_BILLING_PERIOD_SELECTED: "RobloxPlusBillingPeriodSelected",
            ROBLOX_PLUS_BILLING_PERIOD_SHEET_DISMISSED: "RobloxPlusBillingPeriodSheetDismissed",
            ROBLOX_PLUS_LEARN_MORE: "RobloxPlusLearnMore",
            TRANSFER_SEND_BUTTON: "TransferSendButton",
            TRANSFER_SEND_SHEET: "TransferSendSheet",
            TRANSFER_SEND_USER_SELECTED: "TransferSendUserSelected",
            TRANSFER_PENDING_BUTTON: "TransferPendingButton",
            TRANSFER_PENDING_SHEET: "TransferPendingSheet",
            TRANSFER_PENDING_ACCEPT_CLICK: "TransferPendingAcceptClick",
            GET_PLUS_CLICKED: "GetPlusClicked",
            GET_ROBUX_CLICKED: "GetRobuxClicked",
            TIER_SELECTED: "TierSelected",
            SUBSCRIBE_CLICKED: "SubscribeClicked"
        }),
        e1 = {
            ABANDONED: "Abandoned",
            FAILED_PREPARE_PAYMENT_REQUEST: "FailedPreparePaymentRequest",
            PASSED_PREPARE_PAYMENT_REQUEST: "PassedPreparePaymentRequest",
            PASSED_PREPARE_PAYMENT_REQUEST_WITH_TAX: "PassedPreparePaymentRequestWithTax",
            FAILED_UPDATE_ADDRESS_FOR_CHECKOUT_SESSION: "FailedUpdateAddressForCheckoutSession",
            PASSED_UPDATE_ADDRESS_FOR_CHECKOUT_SESSION: "PassedUpdateAddressForCheckoutSession",
            FAILED_GET_APPROXIMATE_USER_LOCATION: "FailedGetApproximateUserLocation",
            PASSED_GET_APPROXIMATE_USER_LOCATION: "PassedGetApproximateUserLocation",
            FAILED_PROCESS_PAYMENT: "FailedProcessPayment",
            PASSED_PROCESS_PAYMENT: "PassedProcessPayment",
            FAILED_GET_NEXT_PURCHASABLE_METADATA: "FailedGetNextPurchasableMetadata",
            PASSED_GET_NEXT_PURCHASABLE_METADATA: "PassedGetNextPurchasableMetadata",
            REDIRECTED_TO_PREMIUM_PAGE: "RedirectedToPremiumPage",
            EXISTING_FLOW_OVERWRITTEN_BY: "ExistingFlowOverwrittenBy",
            PAYMENT_FLOW_STARTED: "PaymentFlowStarted",
            BROWSER_PAGE_CHANGED: "BrowserPageChanged",
            CAPTCHA: "Captcha",
            SUCCESS: "Success",
            ERROR: "Error",
            CONTINUE: "Continue",
            CANCEL: "Cancel",
            PAYMENT_FLOW_ENDED: "PaymentFlowEnded"
        },
        e2 = "Game Pass",
        e3 = "Private Server",
        e5 = "Bundle",
        e4 = "Package",
        e6 = "Product",
        e8 = {
            FLOW_CONTINUE: "payment-user-journey:continue",
            FLOW_REFERRER_VALID: "payment-user-journey:referrer-valid"
        },
        e9 = function() {
            return null != eu && null != el
        },
        e7 = function() {
            return {
                domain: ".".concat(eW().domain),
                maxAge: 600
            }
        },
        te = function() {
            function e(t, n) {
                ef(this, e), em(this, "purchaseFlowUuid", void 0), em(this, "triggeringContext", void 0), this.purchaseFlowUuid = t, this.triggeringContext = n
            }
            return ep(e, [{
                key: "save",
                value: function() {
                    if (e9()) {
                        var e, t, n = "".concat(null != (e = this.purchaseFlowUuid) ? e : "", ",").concat(null != (t = this.triggeringContext) ? t : ""),
                            r = e7();
                        eY(eZ, n, {
                            domain: r.domain,
                            maxAge: r.maxAge
                        })
                    }
                }
            }], [{
                key: "stop",
                value: function() {
                    e9() && eq(eZ, {
                        domain: e7().domain
                    })
                }
            }, {
                key: "loadFromCookie",
                value: function() {
                    if (!e9()) return null;
                    var t = ez(eZ);
                    if (null == t || "" === t.value) return null;
                    var n = eA(t.value.split(","), 2),
                        r = n[0],
                        i = n[1];
                    return new e("" === r ? void 0 : r, null != i && (0, eb.isStringEnum)(eQ, i) ? i : void 0)
                }
            }]), e
        }();

    function tt(e, t) {
        try {
            t()
        } catch (t) {
            try {
                console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
            } catch (e) {}
        }
    }

    function tn(e) {
        return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
    }

    function tr() {
        return null != V || (V = "".concat(eW().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), V
    }
    var ti = function() {},
        ta = function(e, t) {
            return e << 3 | t
        },
        to = ta(1, 2),
        tu = ta(2, 2),
        tl = ta(5, 2),
        ts = ta(6, 2),
        tc = ta(8, 2),
        td = ta(1, 2),
        tf = ta(2, 1),
        th = ta(3, 0),
        tp = ta(5, 2);
    ta(1, 2), ta(2, 1), ta(3, 0), ta(4, 2), ta(5, 2), ta(6, 0), ta(8, 2);
    var tm = ta(4, 0),
        tv = ta(6, 2),
        tg = ta(7, 2);
    ta(1, 0), ta(2, 2);
    var tE = ta(1, 2),
        ty = ta(2, 2),
        tb = ta(1, 2);
    ta(1, 2), ta(2, 2), ta(1, 2);
    var tx = new TextEncoder,
        t_ = function() {
            function e() {
                ef(this, e), em(this, "buf", [])
            }
            return ep(e, [{
                key: "writeVarint",
                value: function(e) {
                    if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                    var t, n = (void 0 === e ? "undefined" : tn(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                    for (n < BigInt(0) && (n += BigInt(1) << BigInt(64)); n > BigInt(127);) this.buf.push(128 | Number(n & BigInt(127))), n >>= BigInt(7);
                    this.buf.push(Number(n))
                }
            }, {
                key: "writeNumberVarint",
                value: function(e) {
                    for (var t = (e % 0x100000000 + 0x100000000) % 0x100000000, n = (Math.floor(e / 0x100000000) + 0x100000000) % 0x100000000; n > 0 || t > 127;) this.buf.push(127 & t | 128), t = (t >>> 7 | n << 25) >>> 0, n >>>= 7;
                    this.buf.push(t)
                }
            }, {
                key: "writeString",
                value: function(e) {
                    var t = tx.encode(e);
                    this.writeVarint(t.length);
                    var n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var a, o = t[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                            var u = a.value;
                            this.buf.push(u)
                        }
                    } catch (e) {
                        r = !0, i = e
                    } finally {
                        try {
                            n || null == o.return || o.return()
                        } finally {
                            if (r) throw i
                        }
                    }
                }
            }, {
                key: "writeBytes",
                value: function(e) {
                    this.writeVarint(e.length);
                    var t = !0,
                        n = !1,
                        r = void 0;
                    try {
                        for (var i, a = e[Symbol.iterator](); !(t = (i = a.next()).done); t = !0) {
                            var o = i.value;
                            this.buf.push(o)
                        }
                    } catch (e) {
                        n = !0, r = e
                    } finally {
                        try {
                            t || null == a.return || a.return()
                        } finally {
                            if (n) throw r
                        }
                    }
                }
            }, {
                key: "writeDouble",
                value: function(e) {
                    var t = new DataView(new ArrayBuffer(8));
                    t.setFloat64(0, e, !0);
                    for (var n = 0; n < 8; n += 1) this.buf.push(t.getUint8(n))
                }
            }, {
                key: "toBytes",
                value: function() {
                    return new Uint8Array(this.buf)
                }
            }]), e
        }();

    function tC(e, t, n) {
        var r = new t_;
        return r.writeVarint(ta(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
    }

    function tw(e) {
        var t = new t_;
        if (t.writeVarint(td), t.writeString(e.name), t.writeVarint(tf), t.writeDouble(e.value), t.writeVarint(th), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            var n = function(e) {
                var t = new t_,
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var a, o = Object.entries(e)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) ! function() {
                        var e = eA(a.value, 2),
                            n = e[0],
                            r = e[1];
                        if ("string" == typeof r) {
                            var i = tC(n, ta(2, 2), function(e) {
                                e.writeString(r)
                            });
                            t.writeVarint(tl), t.writeBytes(i)
                        } else if ("boolean" == typeof r) {
                            var o = tC(n, ta(2, 0), function(e) {
                                e.writeVarint(+!!r)
                            });
                            t.writeVarint(ts), t.writeBytes(o)
                        } else if ((void 0 === r ? "undefined" : tn(r)) === "bigint") {
                            var u = tC(n, ta(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(tu), t.writeBytes(u)
                        } else if ("number" == typeof r)
                            if (Number.isFinite(r))
                                if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                    var l = tC(n, ta(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(to), t.writeBytes(l)
                                } else if (Number.isInteger(r) && r >= -0x8000000000000000 && r < 0x8000000000000000) {
                            var s = tC(n, ta(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(tu), t.writeBytes(s)
                        } else {
                            var c = tC(n, ta(2, 1), function(e) {
                                e.writeDouble(r)
                            });
                            t.writeVarint(tc), t.writeBytes(c)
                        } else {
                            var d = tC(n, ta(2, 2), function(e) {
                                e.writeString(String(r))
                            });
                            t.writeVarint(tl), t.writeBytes(d)
                        }
                    }()
                } catch (e) {
                    r = !0, i = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw i
                    }
                }
                return t.toBytes()
            }(e.attributes);
            t.writeVarint(tp), t.writeBytes(n)
        }
        return t.toBytes()
    }

    function tA(e, t, n) {
        var r = new t_;
        r.writeVarint(tm), r.writeVarint(n);
        var i = !0,
            a = !1,
            o = void 0;
        try {
            for (var u, l = e[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                var s = u.value;
                r.writeVarint(tv), r.writeBytes(s)
            }
        } catch (e) {
            a = !0, o = e
        } finally {
            try {
                i || null == l.return || l.return()
            } finally {
                if (a) throw o
            }
        }
        var c = !0,
            d = !1,
            f = void 0;
        try {
            for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                var m = h.value;
                r.writeVarint(tg), r.writeBytes(m)
            }
        } catch (e) {
            d = !0, f = e
        } finally {
            try {
                c || null == p.return || p.return()
            } finally {
                if (d) throw f
            }
        }
        return r.toBytes()
    }

    function tS(e) {
        var t = new t_;
        t.writeVarint(tE), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(ty), t.writeBytes(e);
        var n = t.toBytes(),
            r = new t_;
        return r.writeVarint(tb), r.writeBytes(n), r.toBytes()
    }
    var tP = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

    function tT(e) {
        return tP.test(e)
    }
    var tR = [],
        tN = !1,
        tI = !1;

    function tD(e, t, n) {
        try {
            ! function(e, t) {
                var n, r, i = e.map(function(e) {
                        return {
                            name: e.name,
                            value: e.value,
                            timestampMs: e.timestampMs,
                            attributes: e.attributes
                        }
                    }),
                    a = Date.now();
                !0 === t || tI || "u" > typeof document && "hidden" === document.visibilityState ? (n = tS(tA(i.map(tw), [], a)).buffer, fetch("".concat(tr()).concat("/v1/events/single"), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: n,
                    credentials: "include",
                    keepalive: !0
                }).catch(ti)) : (r = tS(tA(i.map(tw), [], a)), ec(function() {
                    var e, t, n, i, a, o, u, l, s, c, d, f, h;
                    return ev(this, function(p) {
                        switch (p.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: r.buffer,
                                    compressed: !1
                                }];
                                return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(ti), t.close().catch(ti), n = [], [4, (i = e.readable.getReader()).read()];
                            case 1:
                                a = p.sent(), p.label = 2;
                            case 2:
                                if (a.done) return [3, 4];
                                return n.push(a.value), [4, i.read()];
                            case 3:
                                return a = p.sent(), [3, 2];
                            case 4:
                                o = new Uint8Array(n.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), u = 0, l = !0, s = !1, c = void 0;
                                try {
                                    for (d = n[Symbol.iterator](); !(l = (f = d.next()).done); l = !0) h = f.value, o.set(h, u), u += h.length
                                } catch (e) {
                                    s = !0, c = e
                                } finally {
                                    try {
                                        l || null == d.return || d.return()
                                    } finally {
                                        if (s) throw c
                                    }
                                }
                                return [2, {
                                    body: o.buffer,
                                    compressed: !0
                                }]
                        }
                    })
                })()).then(function(e) {
                    var t = e.body,
                        n = e.compressed,
                        r = {
                            "Content-Type": "application/x-protobuf"
                        };
                    return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(tr()).concat("/v1/events/single"), {
                        method: "POST",
                        headers: r,
                        body: t,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(ti)
            }(e, n)
        } catch (e) {
            t(e)
        }
    }

    function tB() {
        var e = !0,
            t = !1,
            n = void 0;
        try {
            for (var r, i = tR[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                var a = r.value,
                    o = a.items,
                    u = a.onFlushError,
                    l = o.splice(0);
                0 !== l.length && tD(l, u, !0)
            }
        } catch (e) {
            t = !0, n = e
        } finally {
            try {
                e || null == i.return || i.return()
            } finally {
                if (t) throw n
            }
        }
    }

    function tO(e, t) {
        var n, r, i, a = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
            o = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

        function u(e, n) {
            if (null == t ? void 0 : t.onError) try {
                t.onError(e, n)
            } catch (t) {
                console.error(e, n, t)
            } else console.error(e, n)
        }
        if (!tT(e)) return u('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                name: e
            }),
            function() {};

        function l(t) {
            u("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                name: e
            })
        }
        var s = [];
        return tR.push({
                items: s,
                onFlushError: l
            }), tN || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                "hidden" === document.visibilityState && tB()
            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                tI = !0, tB()
            }), tN = !0),
            function(t, n, r) {
                var c = "".concat(e, "_").concat(t);
                if (! function(e, t) {
                        if (!tT(e)) return !1;
                        if (t) {
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var a, o = Object.keys(t)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                    var u = a.value;
                                    if (!tT(u)) return !1
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    n || null == o.return || o.return()
                                } finally {
                                    if (r) throw i
                                }
                            }
                        }
                        return !0
                    }(c, n)) return void u("@rbx/web-telemetry: invalid event name or attribute key", {
                    name: t,
                    attributes: n
                });
                var d = null != r ? r : 1;
                if (!Number.isFinite(d)) return void u("@rbx/web-telemetry: value must be a finite number", {
                    name: t,
                    attributes: n
                });
                var f = n && Object.keys(n).length > 0 ? n : void 0;
                s.push({
                    name: c,
                    attributes: f,
                    value: d,
                    timestampMs: Date.now()
                }), s.length >= a ? (void 0 !== i && (clearTimeout(i), i = void 0), tD(s.splice(0, a), l)) : void 0 === i && (i = setTimeout(function() {
                    for (i = void 0; s.length > 0;) tD(s.splice(0, a), l)
                }, o))
            }
    }
    var tU = "PaymentsFlowAnalytics",
        tM = function(e) {
            var t = e.publish,
                n = e.captureException,
                r = e.featureName;

            function i(e, t, i) {
                if (null != i) {
                    var a = ed(i, Error) ? i.name || "Error" : "UnknownError",
                        o = r ? "".concat(r, "_").concat(e) : e;
                    return tt("captureException", function() {
                        null == n || n(i, {
                            error_counter: o
                        })
                    }), eM(eU({}, t), {
                        errorType: a
                    })
                }
                return t
            }
            return {
                trackCounter: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var i = eA(n, 2),
                        a = i[0],
                        o = i[1];
                    tt("publish", function() {
                        t(a, o)
                    })
                },
                trackError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var a = eA(n, 3),
                        o = a[0],
                        u = a[1],
                        l = a[2],
                        s = i(o, eM(eU({}, null != u ? u : {}), {
                            severity: "error"
                        }), l);
                    tt("publish", function() {
                        t(o, s)
                    })
                },
                trackCriticalError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var a = eA(n, 3),
                        o = a[0],
                        u = a[1],
                        l = a[2],
                        s = i(o, eM(eU({}, null != u ? u : {}), {
                            severity: "critical"
                        }), l);
                    tt("publish", function() {
                        t(o, s)
                    })
                }
            }
        }({
            publish: tO(tU),
            captureException: function(e, t) {
                var n;
                null == eu || null == (n = eu.Sentry) || n.captureException(e, t ? {
                    tags: t
                } : void 0)
            },
            featureName: tU
        }),
        tF = tM.trackCounter,
        tL = tM.trackError,
        tk = "__rbxPaymentsFlowListenersAttached",
        tH = function(e) {
            var t = e.currentTarget;
            return null != t && "innerText" in t && "string" == typeof t.innerText ? t.innerText : ""
        },
        tj = function(e) {
            var t;
            null == el || null == (t = el.querySelector("#header li a.robux-menu-btn")) || t.addEventListener("click", function(t) {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eQ.WEB_ROBUX_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eJ.NAVIGATION_MENU,
                    purchaseEventType: e$.USER_INPUT,
                    viewMessage: tH(t)
                })
            })
        },
        tG = function(e) {
            var t, n;
            null == el || null == (t = el.querySelector("#item-details #upgrade-button")) || t.addEventListener("click", function() {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eQ.WEB_PREMIUM_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eJ.PREMIUM_UPSELL,
                    purchaseEventType: e$.USER_INPUT,
                    viewMessage: e0.GET_PREMIUM
                })
            }), null == el || null == (n = el.querySelector("#item-details .premium-prompt a")) || n.addEventListener("click", function(t) {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eQ.WEB_PREMIUM_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eJ.PREMIUM_UPSELL,
                    purchaseEventType: e$.USER_INPUT,
                    viewMessage: tH(t)
                })
            })
        },
        tW = function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            var r = !0,
                i = !1,
                a = void 0;
            try {
                for (var o, u = t[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                    var l = o.value;
                    if (null != l && "" !== l) return l
                }
            } catch (e) {
                i = !0, a = e
            } finally {
                try {
                    r || null == u.return || u.return()
                } finally {
                    if (i) throw a
                }
            }
            return ""
        },
        tV = "__rbxPaymentsFlowUuid",
        tX = function(e) {
            if (null != e && "type" in e && "string" == typeof e.type) return e.type
        },
        tz = [{
            web: eQ.WEB_ROBUX_PURCHASE,
            webview: eQ.WEBVIEW_ROBUX_PURCHASE,
            mobileWeb: eQ.MOBILE_WEB_ROBUX_PURCHASE
        }, {
            web: eQ.WEB_PREMIUM_PURCHASE,
            webview: eQ.WEBVIEW_PREMIUM_PURCHASE,
            mobileWeb: eQ.MOBILE_WEB_PREMIUM_PURCHASE
        }, {
            web: eQ.WEB_ROBLOX_PLUS_PURCHASE,
            webview: eQ.WEBVIEW_ROBLOX_PLUS_PURCHASE,
            mobileWeb: eQ.MOBILE_WEB_ROBLOX_PLUS_PURCHASE
        }],
        tK = new eX(new eV({
            baseUrl: "https://ecsv2.".concat(eW().domain, "/www")
        })),
        tY = function() {
            return "function" == typeof(null == eu ? void 0 : eu.fetch)
        },
        tq = function() {
            var e = (0, ej.getDeviceMeta)();
            return (null == e ? void 0 : e.isIosApp) ? "iosApp" : (null == e ? void 0 : e.isAndroidApp) ? "androidApp" : [null == e ? void 0 : e.isInApp, null == e ? void 0 : e.isAmazonApp, null == e ? void 0 : e.isUWPApp, null == e ? void 0 : e.isXboxApp, null == e ? void 0 : e.isWin32App, null == e ? void 0 : e.isUniversalApp, null == e ? void 0 : e.isSamsungGalaxyStoreApp, null == e ? void 0 : e.isPcGdkApp, null == e ? void 0 : e.isStudio].some(function(e) {
                return !0 === e
            }) ? "otherApp" : "browser"
        },
        tZ = function() {
            var e;
            return null != (e = null == el ? void 0 : el.visibilityState) ? e : "unknown"
        },
        tQ = function(e, t, n, r, i) {
            var a;
            tF(e, {
                eventName: t,
                viewName: n,
                platform: r,
                visibility: tZ(),
                elapsed: (a = Date.now() - i) < 100 ? "lt100ms" : a < 1e3 ? "lt1s" : a < 1e4 ? "lt10s" : "gte10s"
            })
        },
        tJ = function(e, t, n, r) {
            var i = tq(),
                a = null != n ? n : "",
                o = "fetch" === r && tY() ? "fetch" : "img";
            tF("UserPaymentFlowEventSent", {
                transport: o,
                requestedTransport: r,
                eventName: t
            });
            var u = Date.now();
            "img" === o ? tK.sendEventViaImg(e, function(e) {
                e || tQ("UserPaymentFlowEventImgFailed", t, a, i, u)
            }) : tK.sendEventViaFetch(e, function(e) {
                e || tQ("UserPaymentFlowEventFetchFailed", t, a, i, u)
            }).catch(function(e) {
                tL("UserPaymentFlowSendEventKeepaliveError", null, e)
            })
        },
        t$ = new(function() {
            function e() {
                ef(this, e), em(this, "purchaseFlowUuid", ""), em(this, "triggerContext", void 0), em(this, "ENUM_TRIGGERING_CONTEXT", eQ), em(this, "ENUM_VIEW_NAME", eJ), em(this, "ENUM_PURCHASE_EVENT_TYPE", e$), em(this, "ENUM_VIEW_MESSAGE", e0), em(this, "ENUM_PURCHASE_STATUS", e1), em(this, "ENUM_CUSTOM_EVENT", e8), em(this, "eventMetadata", {}), em(this, "webStack", void 0), e9() && this.loadOrStartPaymentFlow()
            }
            return ep(e, [{
                key: "loadOrStartPaymentFlow",
                value: function() {
                    if (null != eu) try {
                        if (this.purchaseFlowUuid || this.tryLoadPreExistingCtx(), this.purchaseFlowUuid || this.adoptSharedFlowUuid(), !this.purchaseFlowUuid) {
                            var t = e.getUrlAnalyticId();
                            this.purchaseFlowUuid = null != t ? t : ek(), this.writePaymentFlowContextIntoCookie()
                        }
                        this.publishSharedFlowUuid()
                    } catch (e) {
                        tL("UserPaymentFlowStartFlowError", null, e)
                    }
                }
            }, {
                key: "getPaymentFlowUuid",
                value: function() {
                    return this.adoptSharedFlowUuid(), this.purchaseFlowUuid
                }
            }, {
                key: "setPaymentFlowUuid",
                value: function(e) {
                    this.purchaseFlowUuid = e, this.publishSharedFlowUuid(), this.writePaymentFlowContextIntoCookie()
                }
            }, {
                key: "setWebStack",
                value: function(e) {
                    e9() && (this.webStack = e)
                }
            }, {
                key: "mergeEventMetadata",
                value: function(e) {
                    e9() && (this.eventMetadata = eU({}, this.eventMetadata, e))
                }
            }, {
                key: "startRobuxUpsellFlow",
                value: function(e) {
                    var t = e.assetType,
                        n = e.isReseller,
                        r = e.itemId;
                    this.eventMetadata.item_type = t, this.eventMetadata.item_id = void 0 === r ? "" : r, t === e2 ? this.triggerContext = eQ.WEB_GAME_PASS_ROBUX_UPSELL : t === e6 ? this.triggerContext = eQ.WEB_DEVELOPER_PRODUCT_ROBUX_UPSELL : "Place" === t ? this.triggerContext = eQ.WEB_PAID_GAME_ROBUX_UPSELL : t === e3 ? this.triggerContext = eQ.WEB_PRIVATE_SERVER_ROBUX_UPSELL : t === e5 || t === e4 ? this.triggerContext = eQ.WEB_CATALOG_BUNDLE_ITEM_ROBUX_UPSELL : void 0 !== n && n ? this.triggerContext = eQ.WEB_CATALOG_COLLECTIVE_ITEM_ROBUX_UPSELL : this.triggerContext = eQ.WEB_CATALOG_ROBUX_UPSELL, this.writePaymentFlowContextIntoCookie()
                }
            }, {
                key: "startRobloxPlusUpsellFlow",
                value: function(e) {
                    var t = e.assetType,
                        n = e.isReseller,
                        r = e.itemId;
                    if (this.eventMetadata.item_type = t, this.eventMetadata.item_id = void 0 === r ? "" : r, void 0 !== n && n) this.triggerContext = eQ.WEB_CATALOG_RESALE_ITEM_PLUS_UPSELL;
                    else switch (t) {
                        case e2:
                            this.triggerContext = eQ.WEB_GAME_PASS_PLUS_UPSELL;
                            break;
                        case e6:
                            this.triggerContext = eQ.WEB_DEVELOPER_PRODUCT_PLUS_UPSELL;
                            break;
                        case e3:
                            this.triggerContext = eQ.WEB_PRIVATE_SERVER_PLUS_UPSELL;
                            break;
                        case e5:
                        case e4:
                            this.triggerContext = eQ.WEB_CATALOG_BUNDLE_ITEM_PLUS_UPSELL;
                            break;
                        case "Subscription":
                            this.triggerContext = eQ.WEB_DEVELOPER_SUBSCRIPTION_PLUS_UPSELL;
                            break;
                        default:
                            this.triggerContext = eQ.WEB_CATALOG_SINGLE_ITEM_PLUS_UPSELL
                    }
                    this.writePaymentFlowContextIntoCookie()
                }
            }, {
                key: "sendUserPurchaseFlowEvent",
                value: function(e) {
                    this.sendFlowEvent(e, "img")
                }
            }, {
                key: "sendUserPurchaseFlowEventViaFetch",
                value: function(e) {
                    this.sendFlowEvent(e, "fetch")
                }
            }, {
                key: "sendFlowEvent",
                value: function(t, n) {
                    var r = t.triggerContext,
                        i = t.isMidPurchaseStep,
                        a = t.viewName,
                        o = t.purchaseEventType,
                        u = t.viewMessage,
                        l = t.eventMetadata,
                        s = t.eventOnlyMetadata,
                        c = t.isTerminalView;
                    if (e9()) try {
                        var d = e.reclassifyPlatformTriggeringContext({
                            triggerContext: r
                        });
                        if (this.eventMetadata = eU({}, this.eventMetadata, void 0 === l ? {} : l), !a && !o && !u) return void tL("UserPaymentFlowWrongUsageOfMethod");
                        this.adoptSharedTriggerContext(), !this.triggerContext && (this.triggerContext = d, this.writePaymentFlowContextIntoCookie(), i && tF("UserPaymentFlowMidPurchaseStepTriggeredWithoutCtx")), this.sendEvent({
                            eventName: "UserPurchaseFlow",
                            viewName: a,
                            purchaseEventType: o,
                            viewMessage: u,
                            eventOnlyMetadata: s
                        }, n), void 0 !== c && c && this.handleTerminalPage(n)
                    } catch (e) {
                        tL("UserPaymentFlowSendUserEventError", null, e)
                    }
                }
            }, {
                key: "sendUserPurchaseStatusEvent",
                value: function(e) {
                    this.sendStatusEvent(e, "img")
                }
            }, {
                key: "sendUserPurchaseStatusEventViaFetch",
                value: function(e) {
                    this.sendStatusEvent(e, "fetch")
                }
            }, {
                key: "sendStatusEvent",
                value: function(t, n) {
                    var r = t.triggerContext,
                        i = t.status,
                        a = t.viewMessage,
                        o = t.viewName;
                    if (e9()) try {
                        var u = e.reclassifyPlatformTriggeringContext({
                            triggerContext: r
                        });
                        if (!i && !a && !o) return void tL("UserPaymentFlowWrongUsageOfMethod");
                        this.adoptSharedTriggerContext(), this.triggerContext || (this.triggerContext = u, this.writePaymentFlowContextIntoCookie()), this.sendEvent({
                            eventName: "UserPurchaseStatus",
                            viewName: o,
                            viewMessage: a,
                            status: i
                        }, n), e.isTerminalView(o) && this.handleTerminalPage(n)
                    } catch (e) {
                        tL("UserPaymentFlowSendStatusEventError", null, e)
                    }
                }
            }, {
                key: "adoptSharedTriggerContext",
                value: function() {
                    if (!this.triggerContext) {
                        this.adoptSharedFlowUuid();
                        var e = te.loadFromCookie();
                        (null == e ? void 0 : e.triggeringContext) != null && e.purchaseFlowUuid === this.purchaseFlowUuid && (this.triggerContext = e.triggeringContext)
                    }
                }
            }, {
                key: "adoptSharedFlowUuid",
                value: function() {
                    if (null != eu && tV in eu) {
                        var e = eu[tV];
                        "string" == typeof e && "" !== e && (this.purchaseFlowUuid = e)
                    }
                }
            }, {
                key: "publishSharedFlowUuid",
                value: function() {
                    null != eu && this.purchaseFlowUuid && Object.assign(eu, em({}, tV, this.purchaseFlowUuid))
                }
            }, {
                key: "writePaymentFlowContextIntoCookie",
                value: function() {
                    this.adoptSharedFlowUuid(), new te(this.purchaseFlowUuid, this.triggerContext).save()
                }
            }, {
                key: "sendEvent",
                value: function(t, n) {
                    var r = t.eventName,
                        i = t.viewName,
                        a = t.purchaseEventType,
                        o = t.viewMessage,
                        u = t.status,
                        l = t.eventOnlyMetadata;
                    if (this.adoptSharedFlowUuid(), !this.purchaseFlowUuid || !this.triggerContext) return void tL("UserPaymentFlowSendEventWithoutUuidOrCtx");
                    if (null != eu) {
                        var s = e.getReferralUrl(),
                            c = e.extractView(s),
                            d = e.extractView(eu.location.href),
                            f = "fetch" === n && tY() ? "fetch" : "img",
                            h = JSON.stringify(eM(eU({}, this.eventMetadata, l, void 0 === this.webStack ? {} : {
                                webStack: this.webStack
                            }), {
                                eventTransport: f
                            }));
                        tJ({
                            target: "www",
                            localTime: new Date,
                            eventType: r,
                            context: this.triggerContext,
                            additionalProperties: {
                                purchase_flow_uuid: this.purchaseFlowUuid,
                                view_name: i,
                                purchase_event_type: a,
                                view_message: o,
                                status: u,
                                refurl: s.substring(0, 200),
                                prev_view_path: c,
                                current_view_path: d,
                                event_metadata: h
                            }
                        }, r, i, n)
                    }
                }
            }, {
                key: "tryLoadPreExistingCtx",
                value: function() {
                    if (null != el && null != eu) try {
                        var e = el.referrer,
                            t = e && new URL(e).hostname.endsWith(eW().domain),
                            n = eu.performance.getEntriesByType("navigation")[0],
                            r = tX(n);
                        if (!t && "back_forward" !== r && "reload" !== r) return;
                        var i = te.loadFromCookie();
                        i && (i.purchaseFlowUuid && (this.purchaseFlowUuid = i.purchaseFlowUuid), i.triggeringContext && (this.triggerContext = i.triggeringContext))
                    } catch (e) {
                        tL("UserPaymentFlowLoadPreExistingCtxError", null, e)
                    }
                }
            }, {
                key: "handleTerminalPage",
                value: function(e) {
                    if (this.purchaseFlowUuid) {
                        if (!this.triggerContext) return void tL("UserPaymentFlowFlowEndedWithoutTriggerContext");
                        te.stop(), this.sendStatusEvent({
                            triggerContext: this.triggerContext,
                            status: e1.PAYMENT_FLOW_ENDED
                        }, e), tF("UserPaymentFlowFlowEnded")
                    }
                }
            }], [{
                key: "extractView",
                value: function(e) {
                    if (!e) return "";
                    var t = new URL(e);
                    return t.hostname.endsWith(".".concat(eW().domain)) ? t.pathname : "External"
                }
            }, {
                key: "isTerminalView",
                value: function(e) {
                    return e === eJ.CHECKOUT_SUCCESS
                }
            }, {
                key: "getReferralUrl",
                value: function() {
                    var e;
                    if (null == el) return "";
                    try {
                        return tW(el.referrer, null == eu || null == (e = eu.frames.top) ? void 0 : e.document.referrer)
                    } catch (e) {
                        return el.referrer
                    }
                }
            }, {
                key: "getUrlAnalyticId",
                value: function() {
                    if (null == eu) return null;
                    var e = new URLSearchParams(eu.location.search).get("analyticId");
                    return null != e && eH.test(e) ? e : null
                }
            }, {
                key: "reclassifyPlatformTriggeringContext",
                value: function(e) {
                    var t = e.triggerContext,
                        n = (0, ej.getDeviceMeta)(),
                        r = [null == n ? void 0 : n.isAmazonApp, null == n ? void 0 : n.isUWPApp, null == n ? void 0 : n.isIosApp, null == n ? void 0 : n.isAndroidApp].some(function(e) {
                            return !0 === e
                        }),
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var u, l = tz[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                            var s = u.value,
                                c = s.web,
                                d = s.webview,
                                f = s.mobileWeb;
                            if (t === c || t === d) return r ? d : c;
                            if (t === f) return r ? d : f
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    return t
                }
            }]), e
        }());
    if (null != el && (null == eu || !0 !== Reflect.get(eu, tk) && (Object.assign(eu, em({}, tk, !0)), 1))) {
        var t0 = function() {
            tj(t$), (null == el ? void 0 : el.getElementById("display-price-container")) == null && tG(t$)
        };
        "loading" === el.readyState ? el.addEventListener("DOMContentLoaded", t0) : t0()
    }
    var t1 = "/info/terms",
        t2 = "ItemPurchaseAjaxData",
        t3 = "/games/",
        t5 = "Purchasing.PurchaseDialog",
        t4 = "CommonUI.Controls",
        t6 = "Feature.Premium",
        t8 = "Game Pass",
        t9 = "Bundle",
        t7 = "Subscription",
        ne = {
            size: "150x150",
            format: "Png",
            isCircular: !1
        },
        nt = "Action.BuyRobuxAndItem",
        nn = "Action.BuyRobux",
        nr = "Action.Cancel",
        ni = "Heading.InsufficientRobux",
        na = "Heading.InsufficientRobuxNew",
        no = "Message.InsufficientRobuxAskToPurchasePackage",
        nu = "Label.PurchasingTheItem",
        nl = "Action.Ok",
        ns = "Action.Cancel",
        nc = "U13PaymentModal",
        nd = "ParentalConsentWarningPaymentModal13To17",
        nf = "U13MonthlyThreshold1Modal",
        nh = "U13MonthlyThreshold2Modal",
        np = "COOKIE_PARSE_FAILED",
        nm = "PRODUCT_INFO_REQUEST_FAILED",
        nv = "PRODUCT_INFO_EMPTY",
        ng = "PRODUCT_ID_NOT_EXIST",
        nE = "UPSELL_FAILED",
        ny = "NoTypeParsedYet",
        nb = "UpsellShown",
        nx = "UpsellCancelled",
        n_ = "UpsellCancelledFromU13Modal",
        nC = "CancelledFromLeaveRobloxModal",
        nw = "AutoPurchaseSucceed",
        nA = "AutoPurchaseFailed",
        nS = "U13PaymentModalFailedToShow",
        nP = window.Roblox["core-scripts"].http.http;

    function nT(e, t, n) {
        return ec(function() {
            var r, i, a, o, u;
            return ev(this, function(l) {
                switch (l.label) {
                    case 0:
                        r = {
                            upsell_platform: "WEB",
                            user_robux_balance: parseInt(e.userBalanceRobux, 10),
                            attempt_robux_amount: null != n ? n : t.expectedItemPrice,
                            max_packages: 1
                        }, i = {
                            url: "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat("/payments-gateway/v1/products/get-upsell-suggestions"),
                            withCredentials: !0
                        }, l.label = 1;
                    case 1:
                        return l.trys.push([1, 3, , 4]), [4, nP.post(i, r)];
                    case 2:
                        return [2, eM(eU({}, u = l.sent()), {
                            data: null == (o = u.data) || null == (a = o.products) ? void 0 : a[0]
                        })];
                    case 3:
                        return [2, Promise.reject(l.sent())];
                    case 4:
                        return [2]
                }
            })
        })()
    }
    var nR = window.Roblox["core-scripts"].format.string,
        nN = window.Roblox["core-scripts"].endpoints,
        nI = window.Roblox["core-scripts"].util.url,
        nD = function(e) {
            return e
        },
        nB = function(e) {
            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                n = Number.parseInt(e, t);
            return Number.isNaN(n) ? null : n
        },
        nO = function(e) {
            if (!e.trim()) return null;
            try {
                return BigInt(e)
            } catch (e) {
                return null
            }
        },
        nU = function(e) {
            return e > 0 && e <= Number.MAX_SAFE_INTEGER ? nD(e.toString()) : null
        },
        nM = function(e) {
            if ("function" != typeof BigInt) {
                var t = e.trim(),
                    n = /^\d+$/.test(t) ? nB(t) : null;
                return null == n ? null : Number.isSafeInteger(n) && n > 0 ? nD(n.toString()) : null
            }
            var r = nO(e);
            return null == r ? null : nU(r)
        },
        nF = "blackbird",
        nL = function(e) {
            var t = e.userid,
                n = null == t ? null : nM(t);
            return null == n ? null : {
                id: n,
                userName: e.name,
                displayName: e.displayname,
                isVerified: "true" === e.hasverifiedbadge,
                membership: e.membership === nF ? nF : void 0,
                isPremiumUser: "true" === e.ispremiumuser,
                isUnder13: "true" === e.isunder13,
                isAuthenticated: !0
            }
        },
        nk = function() {
            if (void 0 === X) {
                var e, t = null == el || null == (e = el.querySelector('meta[name="user-data"]')) ? void 0 : e.dataset;
                null != t && (X = nL(t))
            }
            return null != X ? X : void 0
        },
        nH = window.Roblox["core-scripts"].format.number;

    function nj(e) {
        var t = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
            n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
            r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
            i = (0, nH.formatNumber)(e),
            a = n ? "<s>".concat(i, "</s>") : i;
        return r ? "<span class='icon-robux-16x16 light-theme'></span><span class='text'>".concat(a, "</span>") : t ? "<span class='icon-robux-16x16'></span><span class='text-robux'>".concat(a, "</span>") : "<span class='icon-robux-gray-16x16'></span><span class='text'>".concat(a, "</span>")
    }

    function nG(e) {
        return "".concat("RBXUpsellOfferIds:").concat(e)
    }

    function nW() {
        if (eO.expireUpsellCookie(), window.history) {
            var e = new URL(window.location.href);
            e.searchParams.delete(eO.constants.UPSELL_QUERY_PARAM_KEY);
            var t = e.href;
            window.history.pushState({
                path: t
            }, "", t)
        }
    }
    var nV = window.ReactJSX,
        nX = [],
        nz = 0,
        nK = [],
        nY = function() {
            nK.forEach(function(e) {
                return e(nX)
            })
        };

    function nq() {
        var e = nz;
        nz += 1;
        var t = !1;
        return {
            render: function(n) {
                t || (nX = nX.some(function(t) {
                    return t.key === e
                }) ? nX.map(function(t) {
                    return t.key === e ? {
                        key: e,
                        element: n
                    } : t
                }) : eP(nX).concat([{
                    key: e,
                    element: n
                }]), 0 === nK.length && (null == z || z()), nY())
            },
            remove: function() {
                t = !0, nX.some(function(t) {
                    return t.key === e
                }) && (nX = nX.filter(function(t) {
                    return t.key !== e
                }), nY())
            }
        }
    }

    function nZ() {
        var e = eA((0, et.useState)(nX), 2),
            t = e[0],
            n = e[1],
            r = eA((0, et.useState)(!1), 2),
            i = r[0],
            a = r[1];
        return ((0, et.useEffect)(function() {
            var e = function(t) {
                n(t), a(nK[0] === e)
            };
            return nK.push(e), e(nX),
                function() {
                    nK.splice(nK.indexOf(e), 1), nY()
                }
        }, []), i && 0 !== t.length && el) ? (0, er.createPortal)(t.map(function(e) {
            var t = e.key,
                n = e.element;
            return (0, nV.jsx)("div", {
                children: n
            }, t)
        }), el.body) : null
    }

    function nQ(e, t) {
        if (null == e) return {};
        var n, r, i, a = {};
        if ("u" > typeof Reflect && Reflect.ownKeys) {
            for (i = 0, n = Reflect.ownKeys(Object(e)); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
            return a
        }
        if (a = function(e, t) {
                if (null == e) return {};
                var n, r, i = {},
                    a = Object.getOwnPropertyNames(e);
                for (r = 0; r < a.length; r++) n = a[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n]);
                return i
            }(e, t), Object.getOwnPropertySymbols)
            for (i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
        return a
    }

    function nJ(e) {
        return ex(e) || eS(e) || ew(e) || e_()
    }
    var n$ = function() {
            for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                var n, r, i = "";
                if ("string" == typeof t || "number" == typeof t) i += t;
                else if ("object" == (void 0 === t ? "undefined" : tn(t)))
                    if (Array.isArray(t)) {
                        var a = t.length;
                        for (n = 0; n < a; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                    } else
                        for (r in t) t[r] && (i && (i += " "), i += r);
                return i
            }(e)) && (r && (r += " "), r += t);
            return r
        },
        n0 = (0, et.createContext)(null);
    (0, et.forwardRef)(function(e, t) {
        var n = nJ([e, t]),
            r = n[0],
            i = n.slice(1),
            a = r.size,
            o = void 0 === a ? "Medium" : a,
            u = r.orientation,
            l = r.fillBehavior,
            s = void 0 === l ? "Hug" : l,
            c = r.className,
            d = r.children,
            f = nQ(r, ["size", "orientation", "fillBehavior", "className", "children"]),
            h = eA(i, 1)[0],
            p = "Vertical" === (void 0 === u ? "Horizontal" : u),
            m = !p && "Fill" === s,
            v = (0, et.useMemo)(function() {
                return {
                    size: o,
                    fill: m
                }
            }, [o, m]);
        return en().createElement("div", eM(eU({}, f), {
            ref: h,
            role: "group",
            className: n$("foundation-web-button-group flex gap-small min-width-0 max-width-full", p || "Fill" === s ? "width-full" : null, p ? "flex-col items-stretch" : null, c)
        }), en().createElement(n0.Provider, {
            value: v
        }, d))
    }).displayName = "ButtonGroup";
    var n1 = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
        n2 = function(e) {
            var t = e.className;
            return en().createElement("div", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-state-layer",
                className: n$("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
            })
        },
        n3 = {
            XSmall: "size-[var(--icon-size-xsmall)]",
            Small: "size-[var(--icon-size-small)]",
            Medium: "size-[var(--icon-size-medium)]",
            Large: "size-[var(--icon-size-large)]",
            XLarge: "size-[var(--icon-size-xlarge)]",
            XXLarge: "size-[var(--icon-size-xxlarge)]"
        },
        n5 = en().forwardRef(function(e, t) {
            var n = nJ([e, t]),
                r = n[0],
                i = n.slice(1),
                a = r.name,
                o = r.size,
                u = r.className,
                l = (r.children, nQ(r, ["name", "size", "className", "children"])),
                s = eA(i, 1)[0];
            return en().createElement("span", eU({
                ref: s,
                "aria-hidden": "true",
                "data-testid": "foundation-web-icon",
                className: n$("grow-0 shrink-0 basis-auto icon", a, n3[void 0 === o ? "Medium" : o], u)
            }, l))
        });
    n5.displayName = "Icon";
    var n4 = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        n6 = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        },
        n8 = function(e) {
            var t = e.variant,
                n = e.size,
                r = e.isCircular,
                i = e.className,
                a = nQ(e, ["variant", "size", "isCircular", "className"]);
            return en().createElement("button", eU({
                type: "button",
                className: n$("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", n1, n6[t], n4[n], r && "radius-circle", i)
            }, a), en().createElement(n2, null), en().createElement(n5, {
                name: "icon-regular-x",
                size: n
            }))
        };

    function n9(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }

    function n7(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function re() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return function(e) {
            var n = !1,
                r = t.map(function(t) {
                    var r = n7(t, e);
                    return n || "function" != typeof r || (n = !0), r
                });
            if (n) return function() {
                for (var e = 0; e < r.length; e++) {
                    var n = r[e];
                    "function" == typeof n ? n() : n7(t[e], null)
                }
            }
        }
    }

    function rt() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return et.useCallback(re.apply(void 0, eP(t)), t)
    }

    function rn(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            n = [],
            r = function() {
                var t = n.map(function(e) {
                    return et.createContext(e)
                });
                return function(n) {
                    var r = (null == n ? void 0 : n[e]) || t;
                    return et.useMemo(function() {
                        return em({}, "__scope".concat(e), eM(eU({}, n), em({}, e, r)))
                    }, [n, r])
                }
            };
        return r.scopeName = e, [function(t, r) {
            var i = et.createContext(r),
                a = n.length;
            n = eP(n).concat([r]);
            var o = function(t) {
                var n, r = t.scope,
                    o = t.children,
                    u = nQ(t, ["scope", "children"]),
                    l = (null == r || null == (n = r[e]) ? void 0 : n[a]) || i,
                    s = et.useMemo(function() {
                        return u
                    }, Object.values(u));
                return (0, nV.jsx)(l.Provider, {
                    value: s,
                    children: o
                })
            };
            return o.displayName = t + "Provider", [o, function(n, o) {
                var u, l = (null == o || null == (u = o[e]) ? void 0 : u[a]) || i,
                    s = et.useContext(l);
                if (s) return s;
                if (void 0 !== r) return r;
                throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
            }]
        }, rr.apply(void 0, [r].concat(eP(t)))]
    }

    function rr() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        var r = t[0];
        if (1 === t.length) return r;
        var i = function() {
            var e = t.map(function(e) {
                return {
                    useScope: e(),
                    scopeName: e.scopeName
                }
            });
            return function(t) {
                var n = e.reduce(function(e, n) {
                    var r = n.useScope,
                        i = n.scopeName;
                    return eU({}, e, r(t)["__scope".concat(i)])
                }, {});
                return et.useMemo(function() {
                    return em({}, "__scope".concat(r.scopeName), n)
                }, [n])
            }
        };
        return i.scopeName = r.scopeName, i
    }
    var ri = (null == (K = globalThis) ? void 0 : K.document) ? et.useLayoutEffect : function() {},
        ra = et[" useId ".trim().toString()] || function() {},
        ro = 0;

    function ru(e) {
        var t = eA(et.useState(ra()), 2),
            n = t[0],
            r = t[1];
        return ri(function() {
            e || r(function(e) {
                return null != e ? e : String(ro++)
            })
        }, [e]), e || (n ? "radix-".concat(n) : "")
    }

    function rl(e) {
        var t = et.useRef(e);
        return et.useEffect(function() {
            t.current = e
        }), et.useMemo(function() {
            return function() {
                for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eP(r)))
            }
        }, [])
    }

    function rs(e) {
        var t, n, r, i, a, o, u, l = e.prop,
            s = e.defaultProp,
            c = e.onChange,
            d = void 0 === c ? function() {} : c,
            f = eA((n = (t = {
                defaultProp: s,
                onChange: d
            }).defaultProp, r = t.onChange, a = eA(i = et.useState(n), 1)[0], o = et.useRef(a), u = rl(r), et.useEffect(function() {
                o.current !== a && (u(a), o.current = a)
            }, [a, o, u]), i), 2),
            h = f[0],
            p = f[1],
            m = void 0 !== l,
            v = m ? l : h,
            g = rl(d);
        return [v, et.useCallback(function(e) {
            if (m) {
                var t = "function" == typeof e ? e(l) : e;
                t !== l && g(t)
            } else p(e)
        }, [m, l, p, g])]
    }
    var rc = window.RadixUI["react-dismissable-layer"],
        rd = window.RadixUI["react-focus-scope"];

    function rf(e) {
        var t, n, r = (t = e, (n = et.forwardRef(function(e, t) {
                var n = e.children,
                    r = nQ(e, ["children"]);
                if (et.isValidElement(n)) {
                    var i, a, o, u, l, s = (l = (u = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                        c = function(e, t) {
                            var n = eU({}, t);
                            for (var r in t) ! function(r) {
                                var i = e[r],
                                    a = t[r];
                                /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    a.apply(void 0, eP(t)), i.apply(void 0, eP(t))
                                } : i && (n[r] = i) : "style" === r ? n[r] = eU({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                            }(r);
                            return eU({}, e, n)
                        }(r, n.props);
                    return n.type !== et.Fragment && (c.ref = t ? re(t, s) : s), et.cloneElement(n, c)
                }
                return et.Children.count(n) > 1 ? et.Children.only(null) : null
            })).displayName = "".concat(t, ".SlotClone"), n),
            i = et.forwardRef(function(e, t) {
                var n = e.children,
                    i = nQ(e, ["children"]),
                    a = et.Children.toArray(n),
                    o = a.find(rp);
                if (o) {
                    var u = o.props.children,
                        l = a.map(function(e) {
                            return e !== o ? e : et.Children.count(u) > 1 ? et.Children.only(null) : et.isValidElement(u) ? u.props.children : null
                        });
                    return (0, nV.jsx)(r, eM(eU({}, i), {
                        ref: t,
                        children: et.isValidElement(u) ? et.cloneElement(u, void 0, l) : null
                    }))
                }
                return (0, nV.jsx)(r, eM(eU({}, i), {
                    ref: t,
                    children: n
                }))
            });
        return i.displayName = "".concat(e, ".Slot"), i
    }
    var rh = Symbol("radix.slottable");

    function rp(e) {
        return et.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rh
    }
    var rm = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
            var n = rf("Primitive.".concat(t)),
                r = et.forwardRef(function(e, r) {
                    var i = e.asChild,
                        a = nQ(e, ["asChild"]),
                        o = i ? n : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nV.jsx)(o, eM(eU({}, a), {
                        ref: r
                    }))
                });
            return r.displayName = "Primitive.".concat(t), eM(eU({}, e), em({}, t, r))
        }, {}),
        rv = et.forwardRef(function(e, t) {
            var n, r, i = e.container,
                a = nQ(e, ["container"]),
                o = eA(et.useState(!1), 2),
                u = o[0],
                l = o[1];
            ri(function() {
                return l(!0)
            }, []);
            var s = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
            return s ? ei().createPortal((0, nV.jsx)(rm.div, eM(eU({}, a), {
                ref: t
            })), s) : null
        });
    rv.displayName = "Portal";
    var rg = function(e) {
        var t, n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E = e.present,
            y = e.children,
            b = (t = E, a = (i = eA(et.useState(), 2))[0], o = i[1], u = et.useRef({}), l = et.useRef(t), s = et.useRef("none"), d = (c = eA((n = t ? "mounted" : "unmounted", r = {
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
            }, et.useReducer(function(e, t) {
                var n = r[e][t];
                return null != n ? n : e
            }, n)), 2))[0], f = c[1], et.useEffect(function() {
                var e = rE(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), ri(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = rE(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), ri(function() {
                if (a) {
                    var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = rE(u.current).includes(e.animationName);
                            if (e.target === a && r && (f("ANIMATION_END"), !l.current)) {
                                var i = a.style.animationFillMode;
                                a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === a && (s.current = rE(u.current))
                        };
                    return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                        function() {
                            n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                        }
                }
                f("ANIMATION_END")
            }, [a, f]), {
                isPresent: ["mounted", "unmountSuspended"].includes(d),
                ref: et.useCallback(function(e) {
                    e && (u.current = getComputedStyle(e)), o(e)
                }, [])
            }),
            x = "function" == typeof y ? y({
                present: b.isPresent
            }) : et.Children.only(y),
            _ = rt(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? et.cloneElement(x, {
            ref: _
        }) : null
    };

    function rE(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    rg.displayName = "Presence";
    var ry = window.RadixUI["react-focus-guards"],
        rb = function() {
            return (rb = Object.assign || function(e) {
                for (var t, n = 1, r = arguments.length; n < r; n++)
                    for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                return e
            }).apply(this, arguments)
        };

    function rx(e, t) {
        var n = {};
        for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
        if (null != e && "function" == typeof Object.getOwnPropertySymbols)
            for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
        return n
    }
    var r_ = "right-scroll-bar-position",
        rC = "width-before-scroll-bar";

    function rw(e, t) {
        return "function" == typeof e ? e(t) : e && (e.current = t), e
    }
    var rA = "u" > typeof window ? et.useLayoutEffect : et.useEffect,
        rS = new WeakMap,
        rP = (void 0 === t && (t = {}), (void 0 === n && (n = function(e) {
            return e
        }), r = [], i = !1, a = {
            read: function() {
                if (i) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                return r.length ? r[r.length - 1] : null
            },
            useMedium: function(e) {
                var t = n(e, i);
                return r.push(t),
                    function() {
                        r = r.filter(function(e) {
                            return e !== t
                        })
                    }
            },
            assignSyncMedium: function(e) {
                for (i = !0; r.length;) {
                    var t = r;
                    r = [], t.forEach(e)
                }
                r = {
                    push: function(t) {
                        return e(t)
                    },
                    filter: function() {
                        return r
                    }
                }
            },
            assignMedium: function(e) {
                i = !0;
                var t = [];
                if (r.length) {
                    var n = r;
                    r = [], n.forEach(e), t = r
                }
                var a = function() {
                        var n = t;
                        t = [], n.forEach(e)
                    },
                    o = function() {
                        return Promise.resolve().then(a)
                    };
                o(), r = {
                    push: function(e) {
                        t.push(e), o()
                    },
                    filter: function(e) {
                        return t = t.filter(e), r
                    }
                }
            }
        }).options = rb({
            async: !0,
            ssr: !1
        }, t), a),
        rT = function() {},
        rR = et.forwardRef(function(e, t) {
            var n, r, i, a, o = et.useRef(null),
                u = et.useState({
                    onScrollCapture: rT,
                    onWheelCapture: rT,
                    onTouchMoveCapture: rT
                }),
                l = u[0],
                s = u[1],
                c = e.forwardProps,
                d = e.children,
                f = e.className,
                h = e.removeScrollBar,
                p = e.enabled,
                m = e.shards,
                v = e.sideCar,
                g = e.noRelative,
                E = e.noIsolation,
                y = e.inert,
                b = e.allowPinchZoom,
                x = e.as,
                _ = e.gapMode,
                C = rx(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                w = (n = [o, t], r = function(e) {
                    return n.forEach(function(t) {
                        return rw(t, e)
                    })
                }, (i = (0, et.useState)(function() {
                    return {
                        value: null,
                        callback: r,
                        facade: {
                            get current() {
                                return i.value
                            },
                            set current(value) {
                                var e = i.value;
                                e !== value && (i.value = value, i.callback(value, e))
                            }
                        }
                    }
                })[0]).callback = r, a = i.facade, rA(function() {
                    var e = rS.get(a);
                    if (e) {
                        var t = new Set(e),
                            r = new Set(n),
                            i = a.current;
                        t.forEach(function(e) {
                            r.has(e) || rw(e, null)
                        }), r.forEach(function(e) {
                            t.has(e) || rw(e, i)
                        })
                    }
                    rS.set(a, n)
                }, [n]), a),
                A = rb(rb({}, C), l);
            return et.createElement(et.Fragment, null, p && et.createElement(v, {
                sideCar: rP,
                removeScrollBar: h,
                shards: m,
                noRelative: g,
                noIsolation: E,
                inert: y,
                setCallbacks: s,
                allowPinchZoom: !!b,
                lockRef: o,
                gapMode: _
            }), c ? et.cloneElement(et.Children.only(d), rb(rb({}, A), {
                ref: w
            })) : et.createElement(void 0 === x ? "div" : x, rb({}, A, {
                className: f,
                ref: w
            }), d))
        });
    rR.defaultProps = {
        enabled: !0,
        removeScrollBar: !0,
        inert: !1
    }, rR.classNames = {
        fullWidth: rC,
        zeroRight: r_
    };
    var rN = function(e) {
        var t = e.sideCar,
            n = rx(e, ["sideCar"]);
        if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
        var r = t.read();
        if (!r) throw Error("Sidecar medium not found");
        return et.createElement(r, rb({}, n))
    };
    rN.isSideCarExport = !0;
    var rI = function() {
            var e = 0,
                t = null;
            return {
                add: function(n) {
                    if (0 == e && (t = function() {
                            if (!document) return null;
                            var e = document.createElement("style");
                            e.type = "text/css";
                            var t = Y || ee.nc;
                            return t && e.setAttribute("nonce", t), e
                        }())) {
                        var r, i;
                        (r = t).styleSheet ? r.styleSheet.cssText = n : r.appendChild(document.createTextNode(n)), i = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(i)
                    }
                    e++
                },
                remove: function() {
                    --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                }
            }
        },
        rD = function() {
            var e = rI();
            return function(t, n) {
                et.useEffect(function() {
                    return e.add(t),
                        function() {
                            e.remove()
                        }
                }, [t && n])
            }
        },
        rB = function() {
            var e = rD();
            return function(t) {
                return e(t.styles, t.dynamic), null
            }
        },
        rO = {
            left: 0,
            top: 0,
            right: 0,
            gap: 0
        },
        rU = function(e) {
            return parseInt(e || "", 10) || 0
        },
        rM = function(e) {
            var t = window.getComputedStyle(document.body),
                n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                r = t["padding" === e ? "paddingTop" : "marginTop"],
                i = t["padding" === e ? "paddingRight" : "marginRight"];
            return [rU(n), rU(r), rU(i)]
        },
        rF = function(e) {
            if (void 0 === e && (e = "margin"), "u" < typeof window) return rO;
            var t = rM(e),
                n = document.documentElement.clientWidth,
                r = window.innerWidth;
            return {
                left: t[0],
                top: t[1],
                right: t[2],
                gap: Math.max(0, r - n + t[2] - t[0])
            }
        },
        rL = rB(),
        rk = "data-scroll-locked",
        rH = function(e, t, n, r) {
            var i = e.left,
                a = e.top,
                o = e.right,
                u = e.gap;
            return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(u, "px ").concat(r, ";\n  }\n  body[").concat(rk, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(a, "px;\n    padding-right: ").concat(o, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(u, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(u, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(r_, " {\n    right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rC, " {\n    margin-right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(r_, " .").concat(r_, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(rC, " .").concat(rC, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(rk, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(u, "px;\n  }\n")
        },
        rj = function() {
            var e = parseInt(document.body.getAttribute(rk) || "0", 10);
            return isFinite(e) ? e : 0
        },
        rG = function() {
            et.useEffect(function() {
                return document.body.setAttribute(rk, (rj() + 1).toString()),
                    function() {
                        var e = rj() - 1;
                        e <= 0 ? document.body.removeAttribute(rk) : document.body.setAttribute(rk, e.toString())
                    }
            }, [])
        },
        rW = function(e) {
            var t = e.noRelative,
                n = e.noImportant,
                r = e.gapMode,
                i = void 0 === r ? "margin" : r;
            rG();
            var a = et.useMemo(function() {
                return rF(i)
            }, [i]);
            return et.createElement(rL, {
                styles: rH(a, !t, i, n ? "" : "!important")
            })
        },
        rV = !1;
    if ("u" > typeof window) try {
        var rX = Object.defineProperty({}, "passive", {
            get: function() {
                return rV = !0, !0
            }
        });
        window.addEventListener("test", rX, rX), window.removeEventListener("test", rX, rX)
    } catch (e) {
        rV = !1
    }
    var rz = !!rV && {
            passive: !1
        },
        rK = function(e, t) {
            if (!ed(e, Element)) return !1;
            var n = window.getComputedStyle(e);
            return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
        },
        rY = function(e, t) {
            var n = t.ownerDocument,
                r = t;
            do {
                if ("u" > typeof ShadowRoot && ed(r, ShadowRoot) && (r = r.host), rq(e, r)) {
                    var i = rZ(e, r);
                    if (i[1] > i[2]) return !0
                }
                r = r.parentNode
            } while (r && r !== n.body);
            return !1
        },
        rq = function(e, t) {
            return "v" === e ? rK(t, "overflowY") : rK(t, "overflowX")
        },
        rZ = function(e, t) {
            return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
        },
        rQ = function(e, t, n, r, i) {
            var a, o = (a = window.getComputedStyle(t).direction, "h" === e && "rtl" === a ? -1 : 1),
                u = o * r,
                l = n.target,
                s = t.contains(l),
                c = !1,
                d = u > 0,
                f = 0,
                h = 0;
            do {
                if (!l) break;
                var p = rZ(e, l),
                    m = p[0],
                    v = p[1] - p[2] - o * m;
                (m || v) && rq(e, l) && (f += v, h += m);
                var g = l.parentNode;
                l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
            } while (!s && l !== document.body || s && (t.contains(l) || t === l));
            return d && (i && 1 > Math.abs(f) || !i && u > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -u > h) && (c = !0), c
        },
        rJ = function(e) {
            return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
        },
        r$ = function(e) {
            return [e.deltaX, e.deltaY]
        },
        r0 = function(e) {
            return e && "current" in e ? e.current : e
        },
        r1 = 0,
        r2 = [],
        r3 = (o = function(e) {
            var t = et.useRef([]),
                n = et.useRef([0, 0]),
                r = et.useRef(),
                i = et.useState(r1++)[0],
                a = et.useState(rB)[0],
                o = et.useRef(e);
            et.useEffect(function() {
                o.current = e
            }, [e]), et.useEffect(function() {
                if (e.inert) {
                    document.body.classList.add("block-interactivity-".concat(i));
                    var t = (function(e, t, n) {
                        if (n || 2 == arguments.length)
                            for (var r, i = 0, a = t.length; i < a; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                        return e.concat(r || Array.prototype.slice.call(t))
                    })([e.lockRef.current], (e.shards || []).map(r0), !0).filter(Boolean);
                    return t.forEach(function(e) {
                            return e.classList.add("allow-interactivity-".concat(i))
                        }),
                        function() {
                            document.body.classList.remove("block-interactivity-".concat(i)), t.forEach(function(e) {
                                return e.classList.remove("allow-interactivity-".concat(i))
                            })
                        }
                }
            }, [e.inert, e.lockRef.current, e.shards]);
            var u = et.useCallback(function(e, t) {
                    if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !o.current.allowPinchZoom;
                    var i, a = rJ(e),
                        u = n.current,
                        l = "deltaX" in e ? e.deltaX : u[0] - a[0],
                        s = "deltaY" in e ? e.deltaY : u[1] - a[1],
                        c = e.target,
                        d = Math.abs(l) > Math.abs(s) ? "h" : "v";
                    if ("touches" in e && "h" === d && "range" === c.type) return !1;
                    var f = rY(d, c);
                    if (!f) return !0;
                    if (f ? i = d : (i = "v" === d ? "h" : "v", f = rY(d, c)), !f) return !1;
                    if (!r.current && "changedTouches" in e && (l || s) && (r.current = i), !i) return !0;
                    var h = r.current || i;
                    return rQ(h, t, e, "h" === h ? l : s, !0)
                }, []),
                l = et.useCallback(function(e) {
                    if (r2.length && r2[r2.length - 1] === a) {
                        var n = "deltaY" in e ? r$(e) : rJ(e),
                            r = t.current.filter(function(t) {
                                var r;
                                return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                            })[0];
                        if (r && r.should) {
                            e.cancelable && e.preventDefault();
                            return
                        }
                        if (!r) {
                            var i = (o.current.shards || []).map(r0).filter(Boolean).filter(function(t) {
                                return t.contains(e.target)
                            });
                            (i.length > 0 ? u(e, i[0]) : !o.current.noIsolation) && e.cancelable && e.preventDefault()
                        }
                    }
                }, []),
                s = et.useCallback(function(e, n, r, i) {
                    var a = {
                        name: e,
                        delta: n,
                        target: r,
                        should: i,
                        shadowParent: function(e) {
                            for (var t = null; null !== e;) ed(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                            return t
                        }(r)
                    };
                    t.current.push(a), setTimeout(function() {
                        t.current = t.current.filter(function(e) {
                            return e !== a
                        })
                    }, 1)
                }, []),
                c = et.useCallback(function(e) {
                    n.current = rJ(e), r.current = void 0
                }, []),
                d = et.useCallback(function(t) {
                    s(t.type, r$(t), t.target, u(t, e.lockRef.current))
                }, []),
                f = et.useCallback(function(t) {
                    s(t.type, rJ(t), t.target, u(t, e.lockRef.current))
                }, []);
            et.useEffect(function() {
                return r2.push(a), e.setCallbacks({
                        onScrollCapture: d,
                        onWheelCapture: d,
                        onTouchMoveCapture: f
                    }), document.addEventListener("wheel", l, rz), document.addEventListener("touchmove", l, rz), document.addEventListener("touchstart", c, rz),
                    function() {
                        r2 = r2.filter(function(e) {
                            return e !== a
                        }), document.removeEventListener("wheel", l, rz), document.removeEventListener("touchmove", l, rz), document.removeEventListener("touchstart", c, rz)
                    }
            }, []);
            var h = e.removeScrollBar,
                p = e.inert;
            return et.createElement(et.Fragment, null, p ? et.createElement(a, {
                styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
            }) : null, h ? et.createElement(rW, {
                noRelative: e.noRelative,
                gapMode: e.gapMode
            }) : null)
        }, rP.useMedium(o), rN),
        r5 = et.forwardRef(function(e, t) {
            return et.createElement(rR, rb({}, e, {
                ref: t,
                sideCar: r3
            }))
        });
    r5.classNames = rR.classNames;
    var r4 = new WeakMap,
        r6 = new WeakMap,
        r8 = {},
        r9 = 0,
        r7 = function(e) {
            return e && (e.host || r7(e.parentNode))
        },
        ie = function(e, t, n, r) {
            var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                if (t.contains(e)) return e;
                var n = r7(e);
                return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
            }).filter(function(e) {
                return !!e
            });
            r8[n] || (r8[n] = new WeakMap);
            var a = r8[n],
                o = [],
                u = new Set,
                l = new Set(i),
                s = function(e) {
                    !e || u.has(e) || (u.add(e), s(e.parentNode))
                };
            i.forEach(s);
            var c = function(e) {
                !e || l.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                    if (u.has(e)) c(e);
                    else try {
                        var t = e.getAttribute(r),
                            i = null !== t && "false" !== t,
                            l = (r4.get(e) || 0) + 1,
                            s = (a.get(e) || 0) + 1;
                        r4.set(e, l), a.set(e, s), o.push(e), 1 === l && i && r6.set(e, !0), 1 === s && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                    } catch (t) {
                        console.error("aria-hidden: cannot operate on ", e, t)
                    }
                })
            };
            return c(t), u.clear(), r9++,
                function() {
                    o.forEach(function(e) {
                        var t = r4.get(e) - 1,
                            i = a.get(e) - 1;
                        r4.set(e, t), a.set(e, i), t || (r6.has(e) || e.removeAttribute(r), r6.delete(e)), i || e.removeAttribute(n)
                    }), --r9 || (r4 = new WeakMap, r4 = new WeakMap, r6 = new WeakMap, r8 = {})
                }
        },
        it = function(e, t, n) {
            void 0 === n && (n = "data-aria-hidden");
            var r = Array.from(Array.isArray(e) ? e : [e]),
                i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
            return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), ie(r, i, n, "aria-hidden")) : function() {
                return null
            }
        },
        ir = "Dialog",
        ii = eA(rn(ir), 2),
        ia = ii[0];
    ii[1];
    var io = eA(ia(ir), 2),
        iu = io[0],
        il = io[1],
        is = function(e) {
            var t = e.__scopeDialog,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                a = e.onOpenChange,
                o = e.modal,
                u = et.useRef(null),
                l = et.useRef(null),
                s = eA(rs({
                    prop: r,
                    defaultProp: i,
                    onChange: a
                }), 2),
                c = s[0],
                d = s[1];
            return (0, nV.jsx)(iu, {
                scope: t,
                triggerRef: u,
                contentRef: l,
                contentId: ru(),
                titleId: ru(),
                descriptionId: ru(),
                open: void 0 !== c && c,
                onOpenChange: d,
                onOpenToggle: et.useCallback(function() {
                    return d(function(e) {
                        return !e
                    })
                }, [d]),
                modal: void 0 === o || o,
                children: n
            })
        };
    is.displayName = ir;
    var ic = "DialogTrigger";
    et.forwardRef(function(e, t) {
        var n = e.__scopeDialog,
            r = nQ(e, ["__scopeDialog"]),
            i = il(ic, n),
            a = rt(t, i.triggerRef);
        return (0, nV.jsx)(rm.button, eM(eU({
            type: "button",
            "aria-haspopup": "dialog",
            "aria-expanded": i.open,
            "aria-controls": i.contentId,
            "data-state": iI(i.open)
        }, r), {
            ref: a,
            onClick: n9(e.onClick, i.onOpenToggle)
        }))
    }).displayName = ic;
    var id = "DialogPortal",
        ih = eA(ia(id, {
            forceMount: void 0
        }), 2),
        ip = ih[0],
        im = ih[1],
        iv = function(e) {
            var t = e.__scopeDialog,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                a = il(id, t);
            return (0, nV.jsx)(ip, {
                scope: t,
                forceMount: n,
                children: et.Children.map(r, function(e) {
                    return (0, nV.jsx)(rg, {
                        present: n || a.open,
                        children: (0, nV.jsx)(rv, {
                            asChild: !0,
                            container: i,
                            children: e
                        })
                    })
                })
            })
        };
    iv.displayName = id;
    var ig = "DialogOverlay",
        iE = et.forwardRef(function(e, t) {
            var n = im(ig, e.__scopeDialog),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                a = nQ(e, ["forceMount"]),
                o = il(ig, e.__scopeDialog);
            return o.modal ? (0, nV.jsx)(rg, {
                present: i || o.open,
                children: (0, nV.jsx)(ib, eM(eU({}, a), {
                    ref: t
                }))
            }) : null
        });
    iE.displayName = ig;
    var iy = rf("DialogOverlay.RemoveScroll"),
        ib = et.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nQ(e, ["__scopeDialog"]),
                i = il(ig, n);
            return (0, nV.jsx)(r5, {
                as: iy,
                allowPinchZoom: !0,
                shards: [i.contentRef],
                children: (0, nV.jsx)(rm.div, eM(eU({
                    "data-state": iI(i.open)
                }, r), {
                    ref: t,
                    style: eU({
                        pointerEvents: "auto"
                    }, r.style)
                }))
            })
        }),
        ix = "DialogContent",
        i_ = et.forwardRef(function(e, t) {
            var n = im(ix, e.__scopeDialog),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                a = nQ(e, ["forceMount"]),
                o = il(ix, e.__scopeDialog);
            return (0, nV.jsx)(rg, {
                present: i || o.open,
                children: o.modal ? (0, nV.jsx)(iC, eM(eU({}, a), {
                    ref: t
                })) : (0, nV.jsx)(iw, eM(eU({}, a), {
                    ref: t
                }))
            })
        });
    i_.displayName = ix;
    var iC = et.forwardRef(function(e, t) {
            var n = il(ix, e.__scopeDialog),
                r = et.useRef(null),
                i = rt(t, n.contentRef, r);
            return et.useEffect(function() {
                var e = r.current;
                if (e) return it(e)
            }, []), (0, nV.jsx)(iA, eM(eU({}, e), {
                ref: i,
                trapFocus: n.open,
                disableOutsidePointerEvents: !0,
                onCloseAutoFocus: n9(e.onCloseAutoFocus, function(e) {
                    var t;
                    e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                }),
                onPointerDownOutside: n9(e.onPointerDownOutside, function(e) {
                    var t = e.detail.originalEvent,
                        n = 0 === t.button && !0 === t.ctrlKey;
                    (2 === t.button || n) && e.preventDefault()
                }),
                onFocusOutside: n9(e.onFocusOutside, function(e) {
                    return e.preventDefault()
                })
            }))
        }),
        iw = et.forwardRef(function(e, t) {
            var n = il(ix, e.__scopeDialog),
                r = et.useRef(!1),
                i = et.useRef(!1);
            return (0, nV.jsx)(iA, eM(eU({}, e), {
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: function(t) {
                    var a, o;
                    null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, i.current = !1
                },
                onInteractOutside: function(t) {
                    null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    var a, o, u = t.target;
                    (null == (o = n.triggerRef.current) ? void 0 : o.contains(u)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            }))
        }),
        iA = et.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = e.trapFocus,
                i = e.onOpenAutoFocus,
                a = e.onCloseAutoFocus,
                o = nQ(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                u = il(ix, n),
                l = et.useRef(null),
                s = rt(t, l);
            return (0, ry.useFocusGuards)(), (0, nV.jsxs)(nV.Fragment, {
                children: [(0, nV.jsx)(rd.FocusScope, {
                    asChild: !0,
                    loop: !0,
                    trapped: r,
                    onMountAutoFocus: i,
                    onUnmountAutoFocus: a,
                    children: (0, nV.jsx)(rc.DismissableLayer, eM(eU({
                        role: "dialog",
                        id: u.contentId,
                        "aria-describedby": u.descriptionId,
                        "aria-labelledby": u.titleId,
                        "data-state": iI(u.open)
                    }, o), {
                        ref: s,
                        onDismiss: function() {
                            return u.onOpenChange(!1)
                        }
                    }))
                }), (0, nV.jsxs)(nV.Fragment, {
                    children: [(0, nV.jsx)(iU, {
                        titleId: u.titleId
                    }), (0, nV.jsx)(iM, {
                        contentRef: l,
                        descriptionId: u.descriptionId
                    })]
                })]
            })
        }),
        iS = "DialogTitle",
        iP = et.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nQ(e, ["__scopeDialog"]),
                i = il(iS, n);
            return (0, nV.jsx)(rm.h2, eM(eU({
                id: i.titleId
            }, r), {
                ref: t
            }))
        });
    iP.displayName = iS;
    var iT = "DialogDescription";
    et.forwardRef(function(e, t) {
        var n = e.__scopeDialog,
            r = nQ(e, ["__scopeDialog"]),
            i = il(iT, n);
        return (0, nV.jsx)(rm.p, eM(eU({
            id: i.descriptionId
        }, r), {
            ref: t
        }))
    }).displayName = iT;
    var iR = "DialogClose",
        iN = et.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nQ(e, ["__scopeDialog"]),
                i = il(iR, n);
            return (0, nV.jsx)(rm.button, eM(eU({
                type: "button"
            }, r), {
                ref: t,
                onClick: n9(e.onClick, function() {
                    return i.onOpenChange(!1)
                })
            }))
        });

    function iI(e) {
        return e ? "open" : "closed"
    }
    iN.displayName = iR;
    var iD = "DialogTitleWarning",
        iB = eA((u = {
            contentName: ix,
            titleName: iS,
            docsSlug: "dialog"
        }, l = et.createContext(u), (s = function(e) {
            var t = e.children,
                n = nQ(e, ["children"]),
                r = et.useMemo(function() {
                    return n
                }, Object.values(n));
            return (0, nV.jsx)(l.Provider, {
                value: r,
                children: t
            })
        }).displayName = iD + "Provider", [s, function(e) {
            var t = et.useContext(l);
            if (t) return t;
            if (void 0 !== u) return u;
            throw Error("`".concat(e, "` must be used within `").concat(iD, "`"))
        }]), 2),
        iO = (iB[0], iB[1]),
        iU = function(e) {
            var t = e.titleId,
                n = iO(iD),
                r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
            return et.useEffect(function() {
                t && (document.getElementById(t) || console.error(r))
            }, [r, t]), null
        },
        iM = function(e) {
            var t = e.contentRef,
                n = e.descriptionId,
                r = iO("DialogDescriptionWarning"),
                i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
            return et.useEffect(function() {
                var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                n && r && (document.getElementById(n) || console.warn(i))
            }, [i, t, n]), null
        };

    function iF(e) {
        var t, n, r = (t = e, (n = et.forwardRef(function(e, t) {
                var n = e.children,
                    r = nQ(e, ["children"]);
                if (et.isValidElement(n)) {
                    var i, a, o, u, l, s = (l = (u = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                        c = function(e, t) {
                            var n = eU({}, t);
                            for (var r in t) ! function(r) {
                                var i = e[r],
                                    a = t[r];
                                /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    var r = a.apply(void 0, eP(t));
                                    return i.apply(void 0, eP(t)), r
                                } : i && (n[r] = i) : "style" === r ? n[r] = eU({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                            }(r);
                            return eU({}, e, n)
                        }(r, n.props);
                    return n.type !== et.Fragment && (c.ref = t ? re(t, s) : s), et.cloneElement(n, c)
                }
                return et.Children.count(n) > 1 ? et.Children.only(null) : null
            })).displayName = "".concat(t, ".SlotClone"), n),
            i = et.forwardRef(function(e, t) {
                var n = e.children,
                    i = nQ(e, ["children"]),
                    a = et.Children.toArray(n),
                    o = a.find(ik);
                if (o) {
                    var u = o.props.children,
                        l = a.map(function(e) {
                            return e !== o ? e : et.Children.count(u) > 1 ? et.Children.only(null) : et.isValidElement(u) ? u.props.children : null
                        });
                    return (0, nV.jsx)(r, eM(eU({}, i), {
                        ref: t,
                        children: et.isValidElement(u) ? et.cloneElement(u, void 0, l) : null
                    }))
                }
                return (0, nV.jsx)(r, eM(eU({}, i), {
                    ref: t,
                    children: n
                }))
            });
        return i.displayName = "".concat(e, ".Slot"), i
    }
    var iL = Symbol("radix.slottable");

    function ik(e) {
        return et.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === iL
    }
    var iH = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
            var n = iF("Primitive.".concat(t)),
                r = et.forwardRef(function(e, r) {
                    var i = e.asChild,
                        a = nQ(e, ["asChild"]),
                        o = i ? n : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nV.jsx)(o, eM(eU({}, a), {
                        ref: r
                    }))
                });
            return r.displayName = "Primitive.".concat(t), eM(eU({}, e), em({}, t, r))
        }, {}),
        ij = Object.freeze({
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
        iG = et.forwardRef(function(e, t) {
            return (0, nV.jsx)(iH.span, eM(eU({}, e), {
                ref: t,
                style: eU({}, ij, e.style)
            }))
        });
    iG.displayName = "VisuallyHidden";
    var iW = (0, et.createContext)({
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            hasMarginTop: !0,
            hasMarginBottom: !0,
            hasDescription: !1,
            type: "Default"
        }),
        iV = function() {
            var e = (0, et.useContext)(iW);
            if (!e) throw Error("Dialog components must be used within a Dialog");
            return e
        },
        iX = {
            Small: "padding-x-large",
            Medium: "padding-x-xlarge",
            Large: "padding-x-xlarge"
        },
        iz = {
            Small: "padding-top-large",
            Medium: "padding-top-xlarge",
            Large: "padding-top-xlarge"
        },
        iK = {
            Small: "padding-bottom-large",
            Medium: "padding-bottom-xlarge",
            Large: "padding-bottom-xlarge"
        },
        iY = function(e) {
            var t = e.open,
                n = e.onOpenChange,
                r = e.children,
                i = e.size,
                a = e.type,
                o = void 0 === a ? "Default" : a,
                u = e.isModal,
                l = e.hasCloseAffordance,
                s = e.closeLabel,
                c = e.hasMarginTop,
                d = void 0 === c || c,
                f = e.hasMarginBottom,
                h = void 0 === f || f,
                p = e.hasDescription,
                m = void 0 !== p && p,
                v = e.experimentalDisablePointerEventsStylingOnBody,
                g = void 0 !== v && v,
                E = (0, et.useMemo)(function() {
                    return {
                        size: i,
                        isModal: u,
                        type: o,
                        hasCloseAffordance: l,
                        closeLabel: s,
                        hasMarginTop: d,
                        hasMarginBottom: h,
                        hasDescription: m
                    }
                }, [i, u, o, l, s, d, h, m]);
            return (0, et.useEffect)(function() {
                g && setTimeout(function() {
                    Object.assign(document.body.style, {
                        pointerEvents: "unset"
                    })
                }, 0)
            }, [g, t]), en().createElement(iW.Provider, {
                value: E
            }, en().createElement(is, {
                open: t,
                onOpenChange: n
            }, r))
        };
    iY.displayName = "Dialog";
    var iq = function(e) {
        var t = e.children,
            n = e.className,
            r = e.style,
            i = e.overlayClassName,
            a = e.overlayStyle,
            o = e.onOpenAutoFocus,
            u = nQ(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
            l = iV(),
            s = l.size,
            c = l.isModal,
            d = l.hasCloseAffordance,
            f = l.closeLabel,
            h = l.hasDescription,
            p = n$("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
            m = n$("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
        return en().createElement(n0.Provider, {
            value: null
        }, en().createElement(iv, null, en().createElement(iE, {
            className: p,
            style: a
        }, en().createElement(i_, eU({
            className: m,
            "data-size": s,
            style: r,
            onOpenAutoFocus: o
        }, !h && {
            "aria-describedby": void 0
        }, u), d && en().createElement("div", {
            className: "absolute foundation-web-dialog-close-container"
        }, en().createElement(iN, {
            asChild: !0
        }, en().createElement(n8, {
            variant: "OverMedia",
            size: s,
            isCircular: !0,
            "aria-label": f
        }))), t))))
    };
    iq.displayName = "DialogContent";
    var iZ = function(e) {
        var t = e.children,
            n = e.className,
            r = nQ(e, ["children", "className"]),
            i = iV(),
            a = i.size,
            o = i.hasMarginTop,
            u = i.hasMarginBottom,
            l = n$(iX[a], o && iz[a], u && iK[a], n);
        return en().createElement("div", eU({
            className: l
        }, r), t)
    };
    iZ.displayName = "DialogBody";
    var iQ = function(e) {
        var t = e.children,
            n = e.className,
            r = e.hidden,
            i = nQ(e, ["children", "className", "hidden"]),
            a = en().createElement(iP, eU({
                className: n$("content-emphasis", n)
            }, i), t);
        return r ? en().createElement(iG, null, a) : a
    };
    iQ.displayName = "DialogTitle";
    var iJ = function(e) {
        var t = e.children,
            n = e.className,
            r = nQ(e, ["children", "className"]),
            i = iV().size,
            a = n$(iX[i], iK[i], n);
        return en().createElement("div", eU({
            className: a
        }, r), t)
    };
    iJ.displayName = "DialogFooter";
    var i$ = "opacity-[0.5]",
        i0 = function(e) {
            var t = e.width,
                n = e.height;
            return en().createElement("svg", {
                className: "foundation-web-loading-spinner",
                width: t,
                height: n,
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, en().createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                fill: "currentColor",
                d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
            }))
        },
        i1 = Symbol.for("react.lazy"),
        i2 = et[" use ".trim().toString()];

    function i3(e) {
        var t;
        return null != e && (void 0 === e ? "undefined" : tn(e)) === "object" && "$$typeof" in e && e.$$typeof === i1 && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : tn(t)) === "object" && null !== t && "then" in t
    }
    var i5 = ((e = et.forwardRef(function(e, t) {
            var n = e.children,
                r = nQ(e, ["children"]);
            if (i3(n) && "function" == typeof i2 && (n = i2(n._payload)), et.isValidElement(n)) {
                var i, a, o, u, l, s = (l = (u = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                    c = function(e, t) {
                        var n = eU({}, t);
                        for (var r in t) ! function(r) {
                            var i = e[r],
                                a = t[r];
                            /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                var r = a.apply(void 0, eP(t));
                                return i.apply(void 0, eP(t)), r
                            } : i && (n[r] = i) : "style" === r ? n[r] = eU({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                        }(r);
                        return eU({}, e, n)
                    }(r, n.props);
                return n.type !== et.Fragment && (c.ref = t ? re(t, s) : s), et.cloneElement(n, c)
            }
            return et.Children.count(n) > 1 ? et.Children.only(null) : null
        })).displayName = "".concat("Slot", ".SlotClone"), c = e, (d = et.forwardRef(function(e, t) {
            var n = e.children,
                r = nQ(e, ["children"]);
            i3(n) && "function" == typeof i2 && (n = i2(n._payload));
            var i = et.Children.toArray(n),
                a = i.find(i6);
            if (a) {
                var o = a.props.children,
                    u = i.map(function(e) {
                        return e !== a ? e : et.Children.count(o) > 1 ? et.Children.only(null) : et.isValidElement(o) ? o.props.children : null
                    });
                return (0, nV.jsx)(c, eM(eU({}, r), {
                    ref: t,
                    children: et.isValidElement(o) ? et.cloneElement(o, void 0, u) : null
                }))
            }
            return (0, nV.jsx)(c, eM(eU({}, r), {
                ref: t,
                children: n
            }))
        })).displayName = "".concat("Slot", ".Slot"), d),
        i4 = Symbol("radix.slottable");

    function i6(e) {
        return et.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === i4
    }
    var i8 = {
            Large: 24,
            Medium: 20,
            Small: 16,
            XSmall: 12
        },
        i9 = {
            Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
            Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
            Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
            XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
        },
        i7 = {
            Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-alert", "content-action-alert"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        ae = {
            Emphasis: ["bg-action-standard", "content-action-standard"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-standard", "content-action-standard"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-standard", "content-action-standard"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        at = (0, et.forwardRef)(function(e, t) {
            var n, r, i = nJ([e, t]),
                a = i[0],
                o = i.slice(1),
                u = a.children,
                l = a.className,
                s = a.style,
                c = a.isDisabled,
                d = void 0 !== c && c,
                f = a.isLoading,
                h = void 0 !== f && f,
                p = a.icon,
                m = a.size,
                v = a.variant,
                g = void 0 === v ? "Emphasis" : v,
                E = a.asChild,
                y = nQ(a, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                b = eA(o, 1)[0],
                x = (0, et.useContext)(n0),
                _ = null != (n = null != (r = null == x ? void 0 : x.size) ? r : m) ? n : "Large",
                C = n$("foundation-web-button", d ? i$ : [n1, "cursor-pointer"], "relative clip flex items-center justify-center stroke-none padding-y-none select-none", i9[_], d ? ae[g] : i7[g], (null == x ? void 0 : x.fill) ? "fill basis-0" : null, l),
                w = eU({
                    textDecoration: "none"
                }, s),
                A = function(e) {
                    return en().createElement(en().Fragment, null, en().createElement(n2, null), h && en().createElement("div", {
                        "aria-hidden": "true",
                        className: "absolute flex"
                    }, en().createElement(i0, {
                        width: i8[_],
                        height: i8[_]
                    })), en().createElement("span", {
                        className: n$("flex items-center min-width-0", "Large" === _ || "Medium" === _ ? "gap-small" : "gap-xsmall", h && "invisible")
                    }, p && en().createElement(n5, {
                        name: p,
                        size: _
                    }), en().createElement("span", {
                        className: "padding-y-xsmall text-truncate-end text-no-wrap"
                    }, e)))
                };
            if (E) {
                y.as;
                var S = nQ(y, ["as"]),
                    P = en().Children.only(u);
                return en().createElement(i5, eM(eU({
                    ref: b
                }, S), {
                    className: C,
                    style: w,
                    "aria-disabled": d || void 0
                }), en().cloneElement(P, {}, A(P.props.children)))
            }
            if ("a" === y.as) {
                y.as;
                var T = y.href,
                    R = nQ(y, ["as", "href"]);
                return en().createElement("a", eM(eU({
                    ref: b
                }, R), {
                    "aria-disabled": d,
                    href: d ? void 0 : T,
                    className: C,
                    style: w
                }), A(u))
            }
            y.as;
            var N = nQ(y, ["as"]);
            return en().createElement("button", eM(eU({
                ref: b,
                type: "button"
            }, N), {
                disabled: d,
                className: C,
                style: w
            }), A(u))
        });

    function an(e) {
        return (an = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
            return e.__proto__ || Object.getPrototypeOf(e)
        })(e)
    }

    function ar() {
        try {
            var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
        } catch (e) {}
        return (ar = function() {
            return !!e
        })()
    }

    function ai(e, t, n) {
        t = an(t);
        var r = ar() ? Reflect.construct(t, n || [], an(e).constructor) : t.apply(e, n);
        if (r && ("object" === tn(r) || "function" == typeof r)) return r;
        if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
        return e
    }

    function aa(e, t) {
        return (aa = Object.setPrototypeOf || function(e, t) {
            return e.__proto__ = t, e
        })(e, t)
    }

    function ao(e, t, n) {
        return (ao = ar() ? Reflect.construct : function(e, t, n) {
            var r = [null];
            r.push.apply(r, t);
            var i = new(Function.bind.apply(e, r));
            return n && aa(i, n.prototype), i
        }).apply(null, arguments)
    }

    function au(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
        e.prototype = Object.create(t && t.prototype, {
            constructor: {
                value: e,
                writable: !0,
                configurable: !0
            }
        }), t && aa(e, t)
    }

    function al(e) {
        var t = "function" == typeof Map ? new Map : void 0;
        return (al = function(e) {
            if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
            if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
            if (void 0 !== t) {
                if (t.has(e)) return t.get(e);
                t.set(e, n)
            }

            function n() {
                return ao(e, arguments, an(this).constructor)
            }
            return n.prototype = Object.create(e.prototype, {
                constructor: {
                    value: n,
                    enumerable: !1,
                    writable: !0,
                    configurable: !0
                }
            }), aa(n, e)
        })(e)
    }

    function as(e, t) {
        var n = t && t.cache ? t.cache : ap,
            r = t && t.serializer ? t.serializer : af;
        return (t && t.strategy ? t.strategy : function(e, t) {
            var n, r, i = 1 === e.length ? ac : ad;
            return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
        })(e, {
            cache: n,
            serializer: r
        })
    }

    function ac(e, t, n, r) {
        var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
            a = t.get(i);
        return void 0 === a && (a = e.call(this, r), t.set(i, a)), a
    }

    function ad(e, t, n) {
        var r = Array.prototype.slice.call(arguments, 3),
            i = n(r),
            a = t.get(i);
        return void 0 === a && (a = e.apply(this, r), t.set(i, a)), a
    }
    var af = function() {
            return JSON.stringify(arguments)
        },
        ah = function() {
            function e() {
                ef(this, e), this.cache = Object.create(null)
            }
            return ep(e, [{
                key: "get",
                value: function(e) {
                    return this.cache[e]
                }
            }, {
                key: "set",
                value: function(e, t) {
                    this.cache[e] = t
                }
            }]), e
        }(),
        ap = {
            create: function() {
                return new ah
            }
        },
        am = {
            variadic: function(e, t) {
                var n, r;
                return n = t.cache.create(), r = t.serializer, ad.bind(this, e, n, r)
            },
            monadic: function(e, t) {
                var n, r;
                return n = t.cache.create(), r = t.serializer, ac.bind(this, e, n, r)
            }
        },
        av = function(e) {
            function t(e, n) {
                ef(this, t);
                var r, i = e;
                return n && (i += ": " + n), (r = ai(this, t, [i])).code = e, n && (r.originalMessage = n), r
            }
            return au(t, e), t
        }(al(Error)),
        ag = ((f = ag || {}).MISSING_MESSAGE = "MISSING_MESSAGE", f.MISSING_FORMAT = "MISSING_FORMAT", f.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", f.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", f.INVALID_MESSAGE = "INVALID_MESSAGE", f.INVALID_KEY = "INVALID_KEY", f.FORMATTING_ERROR = "FORMATTING_ERROR", f);

    function aE(e, t) {
        return as(e, {
            cache: {
                create: function() {
                    return {
                        get: function(e) {
                            return t[e]
                        },
                        set: function(e, n) {
                            t[e] = n
                        }
                    }
                }
            },
            strategy: am.variadic
        })
    }

    function ay(e, t) {
        return aE(function() {
            for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
            return ao(e, eP(n))
        }, t)
    }

    function ab() {
        return (ab = Object.assign || function(e) {
            for (var t = 1; t < arguments.length; t++) {
                var n = arguments[t];
                for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
            }
            return e
        }).apply(this, arguments)
    }
    var ax = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
        a_ = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
        aC = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
        aw = /^(@+)?(\+|#+)?[rs]?$/g,
        aA = /(\*)(0+)|(#+)(0+)|(0+)/g,
        aS = /^(0+)$/;

    function aP(e) {
        var t = {};
        return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(aw, function(e, n, r) {
            return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
        }), t
    }

    function aT(e) {
        switch (e) {
            case "sign-auto":
                return {
                    signDisplay: "auto"
                };
            case "sign-accounting":
            case "()":
                return {
                    currencySign: "accounting"
                };
            case "sign-always":
            case "+!":
                return {
                    signDisplay: "always"
                };
            case "sign-accounting-always":
            case "()!":
                return {
                    signDisplay: "always", currencySign: "accounting"
                };
            case "sign-except-zero":
            case "+?":
                return {
                    signDisplay: "exceptZero"
                };
            case "sign-accounting-except-zero":
            case "()?":
                return {
                    signDisplay: "exceptZero", currencySign: "accounting"
                };
            case "sign-never":
            case "+_":
                return {
                    signDisplay: "never"
                }
        }
    }

    function aR(e) {
        var t = aT(e);
        return t || {}
    }
    var aN = ((h = {})[h.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", h[h.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", h[h.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", h[h.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", h[h.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", h[h.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", h[h.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", h[h.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", h[h.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", h[h.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", h[h.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", h[h.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", h[h.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", h[h.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", h[h.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", h[h.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", h[h.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", h[h.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", h[h.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", h[h.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", h[h.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", h[h.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", h[h.INVALID_TAG = 23] = "INVALID_TAG", h[h.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", h[h.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", h[h.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", h);

    function aI(e) {
        return !!(e && (void 0 === e ? "undefined" : tn(e)) === "object" && 0 === e.type)
    }

    function aD(e) {
        return !!(e && (void 0 === e ? "undefined" : tn(e)) === "object" && 1 === e.type)
    }
    var aB = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
        aO = {
            "001": ["H", "h"],
            419: ["h", "H", "hB", "hb"],
            AC: ["H", "h", "hb", "hB"],
            AD: ["H", "hB"],
            AE: ["h", "hB", "hb", "H"],
            AF: ["H", "hb", "hB", "h"],
            AG: ["h", "hb", "H", "hB"],
            AI: ["H", "h", "hb", "hB"],
            AL: ["h", "H", "hB"],
            AM: ["H", "hB"],
            AO: ["H", "hB"],
            AR: ["h", "H", "hB", "hb"],
            AS: ["h", "H"],
            AT: ["H", "hB"],
            AU: ["h", "hb", "H", "hB"],
            AW: ["H", "hB"],
            AX: ["H"],
            AZ: ["H", "hB", "h"],
            BA: ["H", "hB", "h"],
            BB: ["h", "hb", "H", "hB"],
            BD: ["h", "hB", "H"],
            BE: ["H", "hB"],
            BF: ["H", "hB"],
            BG: ["H", "hB", "h"],
            BH: ["h", "hB", "hb", "H"],
            BI: ["H", "h"],
            BJ: ["H", "hB"],
            BL: ["H", "hB"],
            BM: ["h", "hb", "H", "hB"],
            BN: ["hb", "hB", "h", "H"],
            BO: ["h", "H", "hB", "hb"],
            BQ: ["H"],
            BR: ["H", "hB"],
            BS: ["h", "hb", "H", "hB"],
            BT: ["h", "H"],
            BW: ["H", "h", "hb", "hB"],
            BY: ["H", "h"],
            BZ: ["H", "h", "hb", "hB"],
            CA: ["h", "hb", "H", "hB"],
            CC: ["H", "h", "hb", "hB"],
            CD: ["hB", "H"],
            CF: ["H", "h", "hB"],
            CG: ["H", "hB"],
            CH: ["H", "hB", "h"],
            CI: ["H", "hB"],
            CK: ["H", "h", "hb", "hB"],
            CL: ["h", "H", "hB", "hb"],
            CM: ["H", "h", "hB"],
            CN: ["H", "hB", "hb", "h"],
            CO: ["h", "H", "hB", "hb"],
            CP: ["H"],
            CR: ["h", "H", "hB", "hb"],
            CU: ["h", "H", "hB", "hb"],
            CV: ["H", "hB"],
            CW: ["H", "hB"],
            CX: ["H", "h", "hb", "hB"],
            CY: ["h", "H", "hb", "hB"],
            CZ: ["H"],
            DE: ["H", "hB"],
            DG: ["H", "h", "hb", "hB"],
            DJ: ["h", "H"],
            DK: ["H"],
            DM: ["h", "hb", "H", "hB"],
            DO: ["h", "H", "hB", "hb"],
            DZ: ["h", "hB", "hb", "H"],
            EA: ["H", "h", "hB", "hb"],
            EC: ["h", "H", "hB", "hb"],
            EE: ["H", "hB"],
            EG: ["h", "hB", "hb", "H"],
            EH: ["h", "hB", "hb", "H"],
            ER: ["h", "H"],
            ES: ["H", "hB", "h", "hb"],
            ET: ["hB", "hb", "h", "H"],
            FI: ["H"],
            FJ: ["h", "hb", "H", "hB"],
            FK: ["H", "h", "hb", "hB"],
            FM: ["h", "hb", "H", "hB"],
            FO: ["H", "h"],
            FR: ["H", "hB"],
            GA: ["H", "hB"],
            GB: ["H", "h", "hb", "hB"],
            GD: ["h", "hb", "H", "hB"],
            GE: ["H", "hB", "h"],
            GF: ["H", "hB"],
            GG: ["H", "h", "hb", "hB"],
            GH: ["h", "H"],
            GI: ["H", "h", "hb", "hB"],
            GL: ["H", "h"],
            GM: ["h", "hb", "H", "hB"],
            GN: ["H", "hB"],
            GP: ["H", "hB"],
            GQ: ["H", "hB", "h", "hb"],
            GR: ["h", "H", "hb", "hB"],
            GS: ["H", "h", "hb", "hB"],
            GT: ["h", "H", "hB", "hb"],
            GU: ["h", "hb", "H", "hB"],
            GW: ["H", "hB"],
            GY: ["h", "hb", "H", "hB"],
            HK: ["h", "hB", "hb", "H"],
            HN: ["h", "H", "hB", "hb"],
            HR: ["H", "hB"],
            HU: ["H", "h"],
            IC: ["H", "h", "hB", "hb"],
            ID: ["H"],
            IE: ["H", "h", "hb", "hB"],
            IL: ["H", "hB"],
            IM: ["H", "h", "hb", "hB"],
            IN: ["h", "H"],
            IO: ["H", "h", "hb", "hB"],
            IQ: ["h", "hB", "hb", "H"],
            IR: ["hB", "H"],
            IS: ["H"],
            IT: ["H", "hB"],
            JE: ["H", "h", "hb", "hB"],
            JM: ["h", "hb", "H", "hB"],
            JO: ["h", "hB", "hb", "H"],
            JP: ["H", "K", "h"],
            KE: ["hB", "hb", "H", "h"],
            KG: ["H", "h", "hB", "hb"],
            KH: ["hB", "h", "H", "hb"],
            KI: ["h", "hb", "H", "hB"],
            KM: ["H", "h", "hB", "hb"],
            KN: ["h", "hb", "H", "hB"],
            KP: ["h", "H", "hB", "hb"],
            KR: ["h", "H", "hB", "hb"],
            KW: ["h", "hB", "hb", "H"],
            KY: ["h", "hb", "H", "hB"],
            KZ: ["H", "hB"],
            LA: ["H", "hb", "hB", "h"],
            LB: ["h", "hB", "hb", "H"],
            LC: ["h", "hb", "H", "hB"],
            LI: ["H", "hB", "h"],
            LK: ["H", "h", "hB", "hb"],
            LR: ["h", "hb", "H", "hB"],
            LS: ["h", "H"],
            LT: ["H", "h", "hb", "hB"],
            LU: ["H", "h", "hB"],
            LV: ["H", "hB", "hb", "h"],
            LY: ["h", "hB", "hb", "H"],
            MA: ["H", "h", "hB", "hb"],
            MC: ["H", "hB"],
            MD: ["H", "hB"],
            ME: ["H", "hB", "h"],
            MF: ["H", "hB"],
            MG: ["H", "h"],
            MH: ["h", "hb", "H", "hB"],
            MK: ["H", "h", "hb", "hB"],
            ML: ["H"],
            MM: ["hB", "hb", "H", "h"],
            MN: ["H", "h", "hb", "hB"],
            MO: ["h", "hB", "hb", "H"],
            MP: ["h", "hb", "H", "hB"],
            MQ: ["H", "hB"],
            MR: ["h", "hB", "hb", "H"],
            MS: ["H", "h", "hb", "hB"],
            MT: ["H", "h"],
            MU: ["H", "h"],
            MV: ["H", "h"],
            MW: ["h", "hb", "H", "hB"],
            MX: ["h", "H", "hB", "hb"],
            MY: ["hb", "hB", "h", "H"],
            MZ: ["H", "hB"],
            NA: ["h", "H", "hB", "hb"],
            NC: ["H", "hB"],
            NE: ["H"],
            NF: ["H", "h", "hb", "hB"],
            NG: ["H", "h", "hb", "hB"],
            NI: ["h", "H", "hB", "hb"],
            NL: ["H", "hB"],
            NO: ["H", "h"],
            NP: ["H", "h", "hB"],
            NR: ["H", "h", "hb", "hB"],
            NU: ["H", "h", "hb", "hB"],
            NZ: ["h", "hb", "H", "hB"],
            OM: ["h", "hB", "hb", "H"],
            PA: ["h", "H", "hB", "hb"],
            PE: ["h", "H", "hB", "hb"],
            PF: ["H", "h", "hB"],
            PG: ["h", "H"],
            PH: ["h", "hB", "hb", "H"],
            PK: ["h", "hB", "H"],
            PL: ["H", "h"],
            PM: ["H", "hB"],
            PN: ["H", "h", "hb", "hB"],
            PR: ["h", "H", "hB", "hb"],
            PS: ["h", "hB", "hb", "H"],
            PT: ["H", "hB"],
            PW: ["h", "H"],
            PY: ["h", "H", "hB", "hb"],
            QA: ["h", "hB", "hb", "H"],
            RE: ["H", "hB"],
            RO: ["H", "hB"],
            RS: ["H", "hB", "h"],
            RU: ["H"],
            RW: ["H", "h"],
            SA: ["h", "hB", "hb", "H"],
            SB: ["h", "hb", "H", "hB"],
            SC: ["H", "h", "hB"],
            SD: ["h", "hB", "hb", "H"],
            SE: ["H"],
            SG: ["h", "hb", "H", "hB"],
            SH: ["H", "h", "hb", "hB"],
            SI: ["H", "hB"],
            SJ: ["H"],
            SK: ["H"],
            SL: ["h", "hb", "H", "hB"],
            SM: ["H", "h", "hB"],
            SN: ["H", "h", "hB"],
            SO: ["h", "H"],
            SR: ["H", "hB"],
            SS: ["h", "hb", "H", "hB"],
            ST: ["H", "hB"],
            SV: ["h", "H", "hB", "hb"],
            SX: ["H", "h", "hb", "hB"],
            SY: ["h", "hB", "hb", "H"],
            SZ: ["h", "hb", "H", "hB"],
            TA: ["H", "h", "hb", "hB"],
            TC: ["h", "hb", "H", "hB"],
            TD: ["h", "H", "hB"],
            TF: ["H", "h", "hB"],
            TG: ["H", "hB"],
            TH: ["H", "h"],
            TJ: ["H", "h"],
            TL: ["H", "hB", "hb", "h"],
            TM: ["H", "h"],
            TN: ["h", "hB", "hb", "H"],
            TO: ["h", "H"],
            TR: ["H", "hB"],
            TT: ["h", "hb", "H", "hB"],
            TW: ["hB", "hb", "h", "H"],
            TZ: ["hB", "hb", "H", "h"],
            UA: ["H", "hB", "h"],
            UG: ["hB", "hb", "H", "h"],
            UM: ["h", "hb", "H", "hB"],
            US: ["h", "hb", "H", "hB"],
            UY: ["h", "H", "hB", "hb"],
            UZ: ["H", "hB", "h"],
            VA: ["H", "h", "hB"],
            VC: ["h", "hb", "H", "hB"],
            VE: ["h", "H", "hB", "hb"],
            VG: ["h", "hb", "H", "hB"],
            VI: ["h", "hb", "H", "hB"],
            VN: ["H", "h"],
            VU: ["h", "H"],
            WF: ["H", "hB"],
            WS: ["h", "H"],
            XK: ["H", "hB", "h"],
            YE: ["h", "hB", "hb", "H"],
            YT: ["H", "hB"],
            ZA: ["H", "h", "hb", "hB"],
            ZM: ["h", "hb", "H", "hB"],
            ZW: ["H", "h"],
            "af-ZA": ["H", "h", "hB", "hb"],
            "ar-001": ["h", "hB", "hb", "H"],
            "ca-ES": ["H", "h", "hB"],
            "en-001": ["h", "hb", "H", "hB"],
            "en-HK": ["h", "hb", "H", "hB"],
            "en-IL": ["H", "h", "hb", "hB"],
            "en-MY": ["h", "hb", "H", "hB"],
            "es-BR": ["H", "h", "hB", "hb"],
            "es-ES": ["H", "h", "hB", "hb"],
            "es-GQ": ["H", "h", "hB", "hb"],
            "fr-CA": ["H", "h", "hB"],
            "gl-ES": ["H", "h", "hB"],
            "gu-IN": ["hB", "hb", "h", "H"],
            "hi-IN": ["hB", "h", "H"],
            "it-CH": ["H", "h", "hB"],
            "it-IT": ["H", "h", "hB"],
            "kn-IN": ["hB", "h", "H"],
            "ku-SY": ["H", "hB"],
            "ml-IN": ["hB", "h", "H"],
            "mr-IN": ["hB", "hb", "h", "H"],
            "pa-IN": ["hB", "hb", "h", "H"],
            "ta-IN": ["hB", "h", "hb", "H"],
            "te-IN": ["hB", "h", "H"],
            "zu-ZA": ["H", "hB", "hb", "h"]
        },
        aU = new RegExp("^".concat(aB.source, "*")),
        aM = new RegExp("".concat(aB.source, "*$"));

    function aF(e, t) {
        return {
            start: e,
            end: t
        }
    }
    var aL = !!Object.fromEntries,
        ak = !!String.prototype.trimStart,
        aH = !!String.prototype.trimEnd,
        aj = aL ? Object.fromEntries : function(e) {
            var t = {},
                n = !0,
                r = !1,
                i = void 0;
            try {
                for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                    var u = eA(a.value, 2),
                        l = u[0],
                        s = u[1];
                    t[l] = s
                }
            } catch (e) {
                r = !0, i = e
            } finally {
                try {
                    n || null == o.return || o.return()
                } finally {
                    if (r) throw i
                }
            }
            return t
        },
        aG = ak ? function(e) {
            return e.trimStart()
        } : function(e) {
            return e.replace(aU, "")
        },
        aW = aH ? function(e) {
            return e.trimEnd()
        } : function(e) {
            return e.replace(aM, "")
        },
        aV = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
        aX = function() {
            function e(t) {
                var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                ef(this, e), this.message = t, this.position = {
                    offset: 0,
                    line: 1,
                    column: 1
                }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
            }
            return ep(e, [{
                key: "parse",
                value: function() {
                    if (0 !== this.offset()) throw Error("parser can only be used once");
                    if (this.message.length > 0) {
                        var e = this.message.charCodeAt(0);
                        if (35 !== e && 39 !== e && 60 !== e && 123 !== e && 125 !== e) {
                            var t = function(e) {
                                if (0 === e.length) return null;
                                for (var t = 1, n = 1, r = 0; r < e.length;) {
                                    var i = e.charCodeAt(r);
                                    switch (i) {
                                        case 35:
                                        case 39:
                                        case 60:
                                        case 123:
                                        case 125:
                                            return null
                                    }
                                    if (10 === i) t++, n = 1, r++;
                                    else if (n++, i >= 55296 && i <= 56319 && r + 1 < e.length) {
                                        var a = e.charCodeAt(r + 1);
                                        r += a >= 56320 && a <= 57343 ? 2 : 1
                                    } else r++
                                }
                                return {
                                    offset: e.length,
                                    line: t,
                                    column: n
                                }
                            }(this.message);
                            if (t) {
                                var n = this.clonePosition();
                                return this.position = t, {
                                    val: [{
                                        type: 0,
                                        value: this.message,
                                        location: aF(n, this.clonePosition())
                                    }],
                                    err: null
                                }
                            }
                        }
                    }
                    return this.parseMessage(0, "", !1)
                }
            }, {
                key: "parseMessage",
                value: function(e, t, n) {
                    for (var r = []; !this.isEOF();) {
                        var i = this.char();
                        if (123 === i) {
                            var a = this.parseArgument(e, n);
                            if (a.err) return a;
                            r.push(a.val)
                        } else if (125 === i && e > 0) break;
                        else if (35 === i && ("plural" === t || "selectordinal" === t)) {
                            var o = this.clonePosition();
                            this.bump(), r.push({
                                type: 7,
                                location: aF(o, this.clonePosition())
                            })
                        } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                            if (60 === i && !this.ignoreTag && az(this.peek() || 0)) {
                                var u = this.parseTag(e, t);
                                if (u.err) return u;
                                r.push(u.val)
                            } else {
                                var l = this.parseLiteral(e, t);
                                if (l.err) return l;
                                r.push(l.val)
                            }
                        else if (!n) return this.error(26, aF(this.clonePosition(), this.clonePosition()));
                        else break
                    }
                    return {
                        val: r,
                        err: null
                    }
                }
            }, {
                key: "parseTag",
                value: function(e, t) {
                    var n = this.clonePosition();
                    this.bump();
                    var r = this.parseTagName();
                    if (this.bumpSpace(), this.bumpIf("/>")) return {
                        val: {
                            type: 0,
                            value: "<".concat(r, "/>"),
                            location: aF(n, this.clonePosition())
                        },
                        err: null
                    };
                    if (!this.bumpIf(">")) return this.error(23, aF(n, this.clonePosition()));
                    var i = this.parseMessage(e + 1, t, !0);
                    if (i.err) return i;
                    var a = i.val,
                        o = this.clonePosition();
                    if (!this.bumpIf("</")) return this.error(27, aF(n, this.clonePosition()));
                    if (this.isEOF() || !az(this.char())) return this.error(23, aF(o, this.clonePosition()));
                    var u = this.clonePosition();
                    return r !== this.parseTagName() ? this.error(26, aF(u, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                        val: {
                            type: 8,
                            value: r,
                            children: a,
                            location: aF(n, this.clonePosition())
                        },
                        err: null
                    } : this.error(23, aF(o, this.clonePosition()))
                }
            }, {
                key: "parseTagName",
                value: function() {
                    var e, t = this.offset();
                    for (this.bump(); !this.isEOF() && (45 === (e = this.char()) || 46 === e || e >= 48 && e <= 57 || 95 === e || e >= 97 && e <= 122 || e >= 65 && e <= 90 || 183 == e || e >= 192 && e <= 214 || e >= 216 && e <= 246 || e >= 248 && e <= 893 || e >= 895 && e <= 8191 || e >= 8204 && e <= 8205 || e >= 8255 && e <= 8256 || e >= 8304 && e <= 8591 || e >= 11264 && e <= 12271 || e >= 12289 && e <= 55295 || e >= 63744 && e <= 64975 || e >= 65008 && e <= 65533 || e >= 65536 && e <= 983039);) this.bump();
                    return this.message.slice(t, this.offset())
                }
            }, {
                key: "parseLiteral",
                value: function(e, t) {
                    for (var n = this.clonePosition(), r = "";;) {
                        var i = this.tryParseQuote(t);
                        if (i) {
                            r += i;
                            continue
                        }
                        var a = this.tryParseUnquoted(e, t);
                        if (a) {
                            r += a;
                            continue
                        }
                        var o = this.tryParseLeftAngleBracket();
                        if (o) {
                            r += o;
                            continue
                        }
                        break
                    }
                    return {
                        val: {
                            type: 0,
                            value: r,
                            location: aF(n, this.clonePosition())
                        },
                        err: null
                    }
                }
            }, {
                key: "tryParseLeftAngleBracket",
                value: function() {
                    var e;
                    return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (az(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
                }
            }, {
                key: "tryParseQuote",
                value: function(e) {
                    if (this.isEOF() || 39 !== this.char()) return null;
                    switch (this.peek()) {
                        case 39:
                            return this.bump(), this.bump(), "'";
                        case 123:
                        case 60:
                        case 62:
                        case 125:
                            break;
                        case 35:
                            if ("plural" === e || "selectordinal" === e) break;
                            return null;
                        default:
                            return null
                    }
                    this.bump();
                    var t, n = [this.char()];
                    for (this.bump(); !this.isEOF();) {
                        var r = this.char();
                        if (39 === r)
                            if (39 === this.peek()) n.push(39), this.bump();
                            else {
                                this.bump();
                                break
                            }
                        else n.push(r);
                        this.bump()
                    }
                    return (t = String).fromCodePoint.apply(t, eP(n))
                }
            }, {
                key: "tryParseUnquoted",
                value: function(e, t) {
                    if (this.isEOF()) return null;
                    var n = this.char();
                    return 60 === n || 123 === n || 35 === n && ("plural" === t || "selectordinal" === t) || 125 === n && e > 0 ? null : (this.bump(), String.fromCodePoint(n))
                }
            }, {
                key: "parseArgument",
                value: function(e, t) {
                    var n = this.clonePosition();
                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, aF(n, this.clonePosition()));
                    if (125 === this.char()) return this.bump(), this.error(2, aF(n, this.clonePosition()));
                    var r = this.parseIdentifierIfPossible().value;
                    if (!r) return this.error(3, aF(n, this.clonePosition()));
                    if (this.bumpSpace(), this.isEOF()) return this.error(1, aF(n, this.clonePosition()));
                    switch (this.char()) {
                        case 125:
                            return this.bump(), {
                                val: {
                                    type: 1,
                                    value: r,
                                    location: aF(n, this.clonePosition())
                                },
                                err: null
                            };
                        case 44:
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, aF(n, this.clonePosition()));
                            return this.parseArgumentOptions(e, t, r, n);
                        default:
                            return this.error(3, aF(n, this.clonePosition()))
                    }
                }
            }, {
                key: "parseIdentifierIfPossible",
                value: function() {
                    var e, t, n = this.clonePosition(),
                        r = this.offset(),
                        i = (e = this.message, aV.lastIndex = r, null != (t = aV.exec(e)[1]) ? t : ""),
                        a = r + i.length;
                    return this.bumpTo(a), {
                        value: i,
                        location: aF(n, this.clonePosition())
                    }
                }
            }, {
                key: "parseArgumentOptions",
                value: function(e, t, n, r) {
                    var i = this.clonePosition(),
                        a = this.parseIdentifierIfPossible().value,
                        o = this.clonePosition();
                    switch (a) {
                        case "":
                            return this.error(4, aF(i, o));
                        case "number":
                        case "date":
                        case "time":
                            this.bumpSpace();
                            var u, l = null;
                            if (this.bumpIf(",")) {
                                this.bumpSpace();
                                var s = this.clonePosition(),
                                    c = this.parseSimpleArgStyleIfPossible();
                                if (c.err) return c;
                                var d = aW(c.val);
                                if (0 === d.length) return this.error(6, aF(this.clonePosition(), this.clonePosition()));
                                l = {
                                    style: d,
                                    styleLocation: aF(s, this.clonePosition())
                                }
                            }
                            var f = this.tryParseArgumentClose(r);
                            if (f.err) return f;
                            var h = aF(r, this.clonePosition());
                            if (l && l.style.startsWith("::")) {
                                var p = aG(l.style.slice(2));
                                if ("number" === a) {
                                    var m = this.parseNumberSkeletonFromString(p, l.styleLocation);
                                    if (m.err) return m;
                                    return {
                                        val: {
                                            type: 2,
                                            value: n,
                                            location: h,
                                            style: m.val
                                        },
                                        err: null
                                    }
                                }
                                if (0 === p.length) return this.error(10, h);
                                var v, g = p;
                                return this.locale && (g = function(e, t) {
                                    for (var n = "", r = 0; r < e.length; r++) {
                                        var i = e.charAt(r);
                                        if ("j" === i) {
                                            for (var a = 0; r + 1 < e.length && e.charAt(r + 1) === i;) a++, r++;
                                            var o = 1 + (1 & a),
                                                u = a < 2 ? 1 : 3 + (a >> 1),
                                                l = function(e) {
                                                    var t, n = e.hourCycle;
                                                    if (void 0 === n && e.hourCycles && e.hourCycles.length && (n = e.hourCycles[0]), n) switch (n) {
                                                        case "h24":
                                                            return "k";
                                                        case "h23":
                                                            return "H";
                                                        case "h12":
                                                            return "h";
                                                        case "h11":
                                                            return "K";
                                                        default:
                                                            throw Error("Invalid hourCycle")
                                                    }
                                                    var r = e.language;
                                                    return "root" !== r && (t = e.maximize().region), (aO[t || ""] || aO[r || ""] || aO["".concat(r, "-001")] || aO["001"])[0]
                                                }(t);
                                            for (("H" == l || "k" == l) && (u = 0); u-- > 0;) n += "a";
                                            for (; o-- > 0;) n = l + n
                                        } else "J" === i ? n += "H" : n += i
                                    }
                                    return n
                                }(p, this.locale)), {
                                    val: {
                                        type: "date" === a ? 3 : 4,
                                        value: n,
                                        location: h,
                                        style: {
                                            type: 1,
                                            pattern: g,
                                            location: l.styleLocation,
                                            parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(ax, function(e) {
                                                var t = e.length;
                                                switch (e[0]) {
                                                    case "G":
                                                        v.era = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                        break;
                                                    case "y":
                                                        v.year = 2 === t ? "2-digit" : "numeric";
                                                        break;
                                                    case "Y":
                                                    case "u":
                                                    case "U":
                                                    case "r":
                                                        throw RangeError("`Y/u/U/r` (year) patterns are not supported, use `y` instead");
                                                    case "q":
                                                    case "Q":
                                                        throw RangeError("`q/Q` (quarter) patterns are not supported");
                                                    case "M":
                                                    case "L":
                                                        v.month = ["numeric", "2-digit", "short", "long", "narrow"][t - 1];
                                                        break;
                                                    case "w":
                                                    case "W":
                                                        throw RangeError("`w/W` (week) patterns are not supported");
                                                    case "d":
                                                        v.day = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "D":
                                                    case "F":
                                                    case "g":
                                                        throw RangeError("`D/F/g` (day) patterns are not supported, use `d` instead");
                                                    case "E":
                                                        v.weekday = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                        break;
                                                    case "e":
                                                        if (t < 4) throw RangeError("`e..eee` (weekday) patterns are not supported");
                                                        v.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                        break;
                                                    case "c":
                                                        if (t < 4) throw RangeError("`c..ccc` (weekday) patterns are not supported");
                                                        v.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                        break;
                                                    case "a":
                                                        v.hour12 = !0;
                                                        break;
                                                    case "b":
                                                    case "B":
                                                        throw RangeError("`b/B` (period) patterns are not supported, use `a` instead");
                                                    case "h":
                                                        v.hourCycle = "h12", v.hour = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "H":
                                                        v.hourCycle = "h23", v.hour = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "K":
                                                        v.hourCycle = "h11", v.hour = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "k":
                                                        v.hourCycle = "h24", v.hour = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "j":
                                                    case "J":
                                                    case "C":
                                                        throw RangeError("`j/J/C` (hour) patterns are not supported, use `h/H/K/k` instead");
                                                    case "m":
                                                        v.minute = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "s":
                                                        v.second = ["numeric", "2-digit"][t - 1];
                                                        break;
                                                    case "S":
                                                    case "A":
                                                        throw RangeError("`S/A` (second) patterns are not supported, use `s` instead");
                                                    case "z":
                                                        v.timeZoneName = t < 4 ? "short" : "long";
                                                        break;
                                                    case "Z":
                                                    case "O":
                                                    case "v":
                                                    case "V":
                                                    case "X":
                                                    case "x":
                                                        throw RangeError("`Z/O/v/V/X/x` (timeZone) patterns are not supported, use `z` instead")
                                                }
                                                return ""
                                            }), v) : {}
                                        }
                                    },
                                    err: null
                                }
                            }
                            return {
                                val: {
                                    type: "number" === a ? 2 : "date" === a ? 3 : 4,
                                    value: n,
                                    location: h,
                                    style: null != (u = null == l ? void 0 : l.style) ? u : null
                                }, err: null
                            };
                        case "plural":
                        case "selectordinal":
                        case "select":
                            var E = this.clonePosition();
                            if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, aF(E, eU({}, E)));
                            this.bumpSpace();
                            var y = this.parseIdentifierIfPossible(),
                                b = 0;
                            if ("select" !== a && "offset" === y.value) {
                                if (!this.bumpIf(":")) return this.error(13, aF(this.clonePosition(), this.clonePosition()));
                                this.bumpSpace();
                                var x = this.tryParseDecimalInteger(13, 14);
                                if (x.err) return x;
                                this.bumpSpace(), y = this.parseIdentifierIfPossible(), b = x.val
                            }
                            var _ = this.tryParsePluralOrSelectOptions(e, a, t, y);
                            if (_.err) return _;
                            var C = this.tryParseArgumentClose(r);
                            if (C.err) return C;
                            var w = aF(r, this.clonePosition());
                            if ("select" === a) return {
                                val: {
                                    type: 5,
                                    value: n,
                                    options: aj(_.val),
                                    location: w
                                },
                                err: null
                            };
                            return {
                                val: {
                                    type: 6,
                                    value: n,
                                    options: aj(_.val),
                                    offset: b,
                                    pluralType: "plural" === a ? "cardinal" : "ordinal",
                                    location: w
                                }, err: null
                            };
                        default:
                            return this.error(5, aF(i, o))
                    }
                }
            }, {
                key: "tryParseArgumentClose",
                value: function(e) {
                    return this.isEOF() || 125 !== this.char() ? this.error(1, aF(e, this.clonePosition())) : (this.bump(), {
                        val: !0,
                        err: null
                    })
                }
            }, {
                key: "parseSimpleArgStyleIfPossible",
                value: function() {
                    for (var e = 0, t = this.clonePosition(); !this.isEOF();) switch (this.char()) {
                        case 39:
                            this.bump();
                            var n = this.clonePosition();
                            if (!this.bumpUntil("'")) return this.error(11, aF(n, this.clonePosition()));
                            this.bump();
                            break;
                        case 123:
                            e += 1, this.bump();
                            break;
                        case 125:
                            if (!(e > 0)) return {
                                val: this.message.slice(t.offset, this.offset()),
                                err: null
                            };
                            e -= 1;
                            break;
                        default:
                            this.bump()
                    }
                    return {
                        val: this.message.slice(t.offset, this.offset()),
                        err: null
                    }
                }
            }, {
                key: "parseNumberSkeletonFromString",
                value: function(e, t) {
                    var n = [];
                    try {
                        n = function(e) {
                            if (0 === e.length) throw Error("Number skeleton cannot be empty");
                            var t = e.split(a_).filter(function(e) {
                                    return e.length > 0
                                }),
                                n = [],
                                r = !0,
                                i = !1,
                                a = void 0;
                            try {
                                for (var o, u = t[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                    var l = o.value.split("/");
                                    if (0 === l.length) throw Error("Invalid number skeleton");
                                    var s = nJ(l),
                                        c = s[0],
                                        d = s.slice(1),
                                        f = !0,
                                        h = !1,
                                        p = void 0;
                                    try {
                                        for (var m, v = d[Symbol.iterator](); !(f = (m = v.next()).done); f = !0) {
                                            var g = m.value;
                                            if (0 === g.length) throw Error("Invalid number skeleton")
                                        }
                                    } catch (e) {
                                        h = !0, p = e
                                    } finally {
                                        try {
                                            f || null == v.return || v.return()
                                        } finally {
                                            if (h) throw p
                                        }
                                    }
                                    n.push({
                                        stem: c,
                                        options: d
                                    })
                                }
                            } catch (e) {
                                i = !0, a = e
                            } finally {
                                try {
                                    r || null == u.return || u.return()
                                } finally {
                                    if (i) throw a
                                }
                            }
                            return n
                        }(e)
                    } catch (e) {
                        return this.error(7, t)
                    }
                    return {
                        val: {
                            type: 0,
                            tokens: n,
                            location: t,
                            parsedOptions: this.shouldParseSkeletons ? function(e) {
                                var t = {},
                                    n = !0,
                                    r = !1,
                                    i = void 0;
                                try {
                                    for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                        var u = a.value;
                                        switch (u.stem) {
                                            case "percent":
                                            case "%":
                                                t.style = "percent";
                                                continue;
                                            case "%x100":
                                                t.style = "percent", t.scale = 100;
                                                continue;
                                            case "currency":
                                                t.style = "currency", t.currency = u.options[0];
                                                continue;
                                            case "group-off":
                                            case ",_":
                                                t.useGrouping = !1;
                                                continue;
                                            case "precision-integer":
                                            case ".":
                                                t.maximumFractionDigits = 0;
                                                continue;
                                            case "measure-unit":
                                            case "unit":
                                                t.style = "unit", t.unit = u.options[0].replace(/^(.*?)-/, "");
                                                continue;
                                            case "compact-short":
                                            case "K":
                                                t.notation = "compact", t.compactDisplay = "short";
                                                continue;
                                            case "compact-long":
                                            case "KK":
                                                t.notation = "compact", t.compactDisplay = "long";
                                                continue;
                                            case "scientific":
                                                t = eU(eM(eU({}, t), {
                                                    notation: "scientific"
                                                }), u.options.reduce(function(e, t) {
                                                    return eU({}, e, aR(t))
                                                }, {}));
                                                continue;
                                            case "engineering":
                                                t = eU(eM(eU({}, t), {
                                                    notation: "engineering"
                                                }), u.options.reduce(function(e, t) {
                                                    return eU({}, e, aR(t))
                                                }, {}));
                                                continue;
                                            case "notation-simple":
                                                t.notation = "standard";
                                                continue;
                                            case "unit-width-narrow":
                                                t.currencyDisplay = "narrowSymbol", t.unitDisplay = "narrow";
                                                continue;
                                            case "unit-width-short":
                                                t.currencyDisplay = "code", t.unitDisplay = "short";
                                                continue;
                                            case "unit-width-full-name":
                                                t.currencyDisplay = "name", t.unitDisplay = "long";
                                                continue;
                                            case "unit-width-iso-code":
                                                t.currencyDisplay = "symbol";
                                                continue;
                                            case "scale":
                                                t.scale = parseFloat(u.options[0]);
                                                continue;
                                            case "rounding-mode-floor":
                                                t.roundingMode = "floor";
                                                continue;
                                            case "rounding-mode-ceiling":
                                                t.roundingMode = "ceil";
                                                continue;
                                            case "rounding-mode-down":
                                                t.roundingMode = "trunc";
                                                continue;
                                            case "rounding-mode-up":
                                                t.roundingMode = "expand";
                                                continue;
                                            case "rounding-mode-half-even":
                                                t.roundingMode = "halfEven";
                                                continue;
                                            case "rounding-mode-half-down":
                                                t.roundingMode = "halfTrunc";
                                                continue;
                                            case "rounding-mode-half-up":
                                                t.roundingMode = "halfExpand";
                                                continue;
                                            case "integer-width":
                                                if (u.options.length > 1) throw RangeError("integer-width stems only accept a single optional option");
                                                u.options[0].replace(aA, function(e, n, r, i, a, o) {
                                                    if (n) t.minimumIntegerDigits = r.length;
                                                    else if (i && a) throw Error("We currently do not support maximum integer digits");
                                                    else if (o) throw Error("We currently do not support exact integer digits");
                                                    return ""
                                                });
                                                continue
                                        }
                                        if (aS.test(u.stem)) {
                                            t.minimumIntegerDigits = u.stem.length;
                                            continue
                                        }
                                        if (aC.test(u.stem)) {
                                            if (u.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                            u.stem.replace(aC, function(e, n, r, i, a, o) {
                                                return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : a && o ? (t.minimumFractionDigits = a.length, t.maximumFractionDigits = a.length + o.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                            });
                                            var l = u.options[0];
                                            "w" === l ? t = eM(eU({}, t), {
                                                trailingZeroDisplay: "stripIfInteger"
                                            }) : l && (t = eU({}, t, aP(l)));
                                            continue
                                        }
                                        if (aw.test(u.stem)) {
                                            t = eU({}, t, aP(u.stem));
                                            continue
                                        }
                                        var s = aT(u.stem);
                                        s && (t = eU({}, t, s));
                                        var c = function(e) {
                                            var t;
                                            if ("E" === e[0] && "E" === e[1] ? (t = {
                                                    notation: "engineering"
                                                }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                    notation: "scientific"
                                                }, e = e.slice(1)), t) {
                                                var n = e.slice(0, 2);
                                                if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !aS.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                t.minimumIntegerDigits = e.length
                                            }
                                            return t
                                        }(u.stem);
                                        c && (t = eU({}, t, c))
                                    }
                                } catch (e) {
                                    r = !0, i = e
                                } finally {
                                    try {
                                        n || null == o.return || o.return()
                                    } finally {
                                        if (r) throw i
                                    }
                                }
                                return t
                            }(n) : {}
                        },
                        err: null
                    }
                }
            }, {
                key: "tryParsePluralOrSelectOptions",
                value: function(e, t, n, r) {
                    for (var i = !1, a = [], o = new Set, u = r.value, l = r.location;;) {
                        if (0 === u.length) {
                            var s, c = this.clonePosition();
                            if ("select" !== t && this.bumpIf("=")) {
                                var d = this.tryParseDecimalInteger(16, 19);
                                if (d.err) return d;
                                l = aF(c, this.clonePosition()), u = this.message.slice(c.offset, this.offset())
                            } else break
                        }
                        if (o.has(u)) return this.error("select" === t ? 21 : 20, l);
                        "other" === u && (i = !0), this.bumpSpace();
                        var f = this.clonePosition();
                        if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, aF(this.clonePosition(), this.clonePosition()));
                        var h = this.parseMessage(e + 1, t, n);
                        if (h.err) return h;
                        var p = this.tryParseArgumentClose(f);
                        if (p.err) return p;
                        a.push([u, {
                            value: h.val,
                            location: aF(f, this.clonePosition())
                        }]), o.add(u), this.bumpSpace(), u = (s = this.parseIdentifierIfPossible()).value, l = s.location
                    }
                    return 0 === a.length ? this.error("select" === t ? 15 : 16, aF(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, aF(this.clonePosition(), this.clonePosition())) : {
                        val: a,
                        err: null
                    }
                }
            }, {
                key: "tryParseDecimalInteger",
                value: function(e, t) {
                    var n = 1,
                        r = this.clonePosition();
                    this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                    for (var i = !1, a = 0; !this.isEOF();) {
                        var o = this.char();
                        if (o >= 48 && o <= 57) i = !0, a = 10 * a + (o - 48), this.bump();
                        else break
                    }
                    var u = aF(r, this.clonePosition());
                    return i ? Number.isSafeInteger(a *= n) ? {
                        val: a,
                        err: null
                    } : this.error(t, u) : this.error(e, u)
                }
            }, {
                key: "offset",
                value: function() {
                    return this.position.offset
                }
            }, {
                key: "isEOF",
                value: function() {
                    return this.offset() === this.message.length
                }
            }, {
                key: "clonePosition",
                value: function() {
                    return {
                        offset: this.position.offset,
                        line: this.position.line,
                        column: this.position.column
                    }
                }
            }, {
                key: "char",
                value: function() {
                    var e = this.position.offset;
                    if (e >= this.message.length) throw Error("out of bound");
                    var t = this.message.codePointAt(e);
                    if (void 0 === t) throw Error("Offset ".concat(e, " is at invalid UTF-16 code unit boundary"));
                    return t
                }
            }, {
                key: "error",
                value: function(e, t) {
                    return {
                        val: null,
                        err: {
                            kind: e,
                            message: this.message,
                            location: t
                        }
                    }
                }
            }, {
                key: "bump",
                value: function() {
                    if (!this.isEOF()) {
                        var e = this.char();
                        10 === e ? (this.position.line += 1, this.position.column = 1, this.position.offset += 1) : (this.position.column += 1, this.position.offset += e < 65536 ? 1 : 2)
                    }
                }
            }, {
                key: "bumpIf",
                value: function(e) {
                    if (this.message.startsWith(e, this.offset())) {
                        for (var t = 0; t < e.length; t++) this.bump();
                        return !0
                    }
                    return !1
                }
            }, {
                key: "bumpUntil",
                value: function(e) {
                    var t = this.offset(),
                        n = this.message.indexOf(e, t);
                    return n >= 0 ? (this.bumpTo(n), !0) : (this.bumpTo(this.message.length), !1)
                }
            }, {
                key: "bumpTo",
                value: function(e) {
                    if (this.offset() > e) throw Error("targetOffset ".concat(e, " must be greater than or equal to the current offset ").concat(this.offset()));
                    for (e = Math.min(e, this.message.length);;) {
                        var t = this.offset();
                        if (t === e) break;
                        if (t > e) throw Error("targetOffset ".concat(e, " is at invalid UTF-16 code unit boundary"));
                        if (this.bump(), this.isEOF()) break
                    }
                }
            }, {
                key: "bumpSpace",
                value: function() {
                    for (var e; !this.isEOF() && ((e = this.char()) >= 9 && e <= 13 || 32 === e || 133 === e || e >= 8206 && e <= 8207 || 8232 === e || 8233 === e);) this.bump()
                }
            }, {
                key: "peek",
                value: function() {
                    if (this.isEOF()) return null;
                    var e, t = this.char(),
                        n = this.offset();
                    return null != (e = this.message.charCodeAt(n + (t >= 65536 ? 2 : 1))) ? e : null
                }
            }]), e
        }();

    function az(e) {
        return e >= 97 && e <= 122 || e >= 65 && e <= 90
    }
    var aK = function(e) {
            function t(e, n, r) {
                var i;
                return ef(this, t), (i = ai(this, t, [e])).code = n, i.originalMessage = r, i
            }
            return au(t, e), ep(t, [{
                key: "toString",
                value: function() {
                    return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                }
            }]), t
        }(al(Error)),
        aY = function(e) {
            function t(e, n, r, i) {
                return ef(this, t), ai(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
            }
            return au(t, e), t
        }(aK),
        aq = function(e) {
            function t(e, n, r) {
                return ef(this, t), ai(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
            }
            return au(t, e), t
        }(aK),
        aZ = function(e) {
            function t(e, n) {
                return ef(this, t), ai(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
            }
            return au(t, e), t
        }(aK);

    function aQ(e) {
        return {
            create: function() {
                return {
                    get: function(t) {
                        return e[t]
                    },
                    set: function(t, n) {
                        e[t] = n
                    }
                }
            }
        }
    }
    var aJ = ((q = function() {
        function e(t) {
            var n, r = this,
                i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                a = arguments.length > 2 ? arguments[2] : void 0,
                o = arguments.length > 3 ? arguments[3] : void 0;
            if (ef(this, e), this.formatterCache = {
                    number: {},
                    dateTime: {},
                    pluralRules: {}
                }, this.format = function(e) {
                    var t = r.formatToParts(e);
                    if (1 === t.length) return t[0].value;
                    var n = t.reduce(function(e, t) {
                        return e.length && 0 === t.type && "string" == typeof e[e.length - 1] ? e[e.length - 1] += t.value : e.push(t.value), e
                    }, []);
                    return n.length <= 1 ? n[0] || "" : n
                }, this.formatToParts = function(e) {
                    return function e(t, n, r, i, a, o, u) {
                        if (1 === t.length && 0 === t[0].type) return [{
                            type: 0,
                            value: t[0].value
                        }];
                        var l = [],
                            s = !0,
                            c = !1,
                            d = void 0;
                        try {
                            for (var f, h = t[Symbol.iterator](); !(s = (f = h.next()).done); s = !0) {
                                var p = f.value;
                                if (0 === p.type) {
                                    l.push({
                                        type: 0,
                                        value: p.value
                                    });
                                    continue
                                }
                                if (7 === p.type) {
                                    "number" == typeof o && l.push({
                                        type: 0,
                                        value: r.getNumberFormat(n).format(o)
                                    });
                                    continue
                                }
                                var m = p.value;
                                if (!(a && m in a)) throw new aZ(m, u);
                                var v = a[m];
                                if (1 === p.type) {
                                    v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : tn(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : tn(v)) === "bigint" ? String(v) : ""), l.push({
                                        type: +("string" != typeof v),
                                        value: v
                                    });
                                    continue
                                }
                                if (3 === p.type) {
                                    var g = "string" == typeof p.style ? i.date[p.style] : aD(p.style) ? p.style.parsedOptions : void 0;
                                    l.push({
                                        type: 0,
                                        value: r.getDateTimeFormat(n, g).format(v)
                                    });
                                    continue
                                }
                                if (4 === p.type) {
                                    var E = "string" == typeof p.style ? i.time[p.style] : aD(p.style) ? p.style.parsedOptions : i.time.medium;
                                    l.push({
                                        type: 0,
                                        value: r.getDateTimeFormat(n, E).format(v)
                                    });
                                    continue
                                }
                                if (2 === p.type) {
                                    var y = "string" == typeof p.style ? i.number[p.style] : aI(p.style) ? p.style.parsedOptions : void 0;
                                    if (y && y.scale) {
                                        var b = y.scale || 1;
                                        if ((void 0 === v ? "undefined" : tn(v)) === "bigint") {
                                            if (!Number.isInteger(b)) throw TypeError("Cannot apply fractional scale ".concat(b, " to bigint value. Scale must be an integer when formatting bigint."));
                                            v *= BigInt(b)
                                        } else v *= b
                                    }
                                    l.push({
                                        type: 0,
                                        value: r.getNumberFormat(n, y).format(v)
                                    });
                                    continue
                                }
                                if (8 === p.type) {
                                    var x = p.children,
                                        _ = p.value,
                                        C = a[_];
                                    if ("function" != typeof C) throw new aq(_, "function", u);
                                    var w = C(e(x, n, r, i, a, o).map(function(e) {
                                        return e.value
                                    }));
                                    Array.isArray(w) || (w = [w]), l.push.apply(l, eP(w.map(function(e) {
                                        return {
                                            type: +("string" != typeof e),
                                            value: e
                                        }
                                    })))
                                }
                                if (5 === p.type) {
                                    var A = v,
                                        S = (Object.prototype.hasOwnProperty.call(p.options, A) ? p.options[A] : void 0) || p.options.other;
                                    if (!S) throw new aY(p.value, v, Object.keys(p.options), u);
                                    l.push.apply(l, eP(e(S.value, n, r, i, a)));
                                    continue
                                }
                                if (6 === p.type) {
                                    var P = "=".concat(v),
                                        T = Object.prototype.hasOwnProperty.call(p.options, P) ? p.options[P] : void 0;
                                    if (!T) {
                                        if (!Intl.PluralRules) throw new aK('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", u);
                                        var R = (void 0 === v ? "undefined" : tn(v)) === "bigint" ? Number(v) : v,
                                            N = r.getPluralRules(n, {
                                                type: p.pluralType
                                            }).select(R - (p.offset || 0));
                                        T = (Object.prototype.hasOwnProperty.call(p.options, N) ? p.options[N] : void 0) || p.options.other
                                    }
                                    if (!T) throw new aY(p.value, v, Object.keys(p.options), u);
                                    var I = (void 0 === v ? "undefined" : tn(v)) === "bigint" ? Number(v) : v;
                                    l.push.apply(l, eP(e(T.value, n, r, i, a, I - (p.offset || 0))));
                                    continue
                                }
                            }
                        } catch (e) {
                            c = !0, d = e
                        } finally {
                            try {
                                s || null == h.return || h.return()
                            } finally {
                                if (c) throw d
                            }
                        }
                        return l.length < 2 ? l : l.reduce(function(e, t) {
                            var n = e[e.length - 1];
                            return n && 0 === n.type && 0 === t.type ? n.value += t.value : e.push(t), e
                        }, [])
                    }(r.ast, r.locales, r.formatters, r.formats, e, void 0, r.message)
                }, this.resolvedOptions = function() {
                    var e;
                    return {
                        locale: (null == (e = r.resolvedLocale) ? void 0 : e.toString()) || Intl.NumberFormat.supportedLocalesOf(r.locales)[0]
                    }
                }, this.getAst = function() {
                    return r.ast
                }, this.locales = i, this.resolvedLocale = e.resolveLocale(i), "string" == typeof t) {
                if (this.message = t, !e.__parse) throw TypeError("IntlMessageFormat.__parse must be set to process `message` of type `string`");
                var u = o || {},
                    l = (function(e) {
                        if (null == e) throw TypeError("Cannot destructure " + e)
                    }(u), ab({}, u));
                this.ast = e.__parse(t, eM(eU({}, l), {
                    locale: this.resolvedLocale
                }))
            } else this.ast = t;
            if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
            this.formats = (n = e.formats, a ? Object.keys(n).reduce(function(e, t) {
                var r, i;
                return e[t] = (r = n[t], (i = a[t]) ? eU({}, r, i, Object.keys(r).reduce(function(e, t) {
                    return e[t] = eU({}, r[t], i[t]), e
                }, {})) : r), e
            }, eU({}, n)) : n), this.formatters = o && o.formatters || function() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                    number: {},
                    dateTime: {},
                    pluralRules: {}
                };
                return {
                    getNumberFormat: as(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return ao(Intl.NumberFormat, eP(t))
                    }, {
                        cache: aQ(e.number),
                        strategy: am.variadic
                    }),
                    getDateTimeFormat: as(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return ao(Intl.DateTimeFormat, eP(t))
                    }, {
                        cache: aQ(e.dateTime),
                        strategy: am.variadic
                    }),
                    getPluralRules: as(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return ao(Intl.PluralRules, eP(t))
                    }, {
                        cache: aQ(e.pluralRules),
                        strategy: am.variadic
                    })
                }
            }(this.formatterCache)
        }
        return ep(e, null, [{
            key: "defaultLocale",
            get: function() {
                return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
            }
        }]), e
    }()).memoizedDefaultLocale = null, q.resolveLocale = function(e) {
        if (void 0 !== Intl.Locale) {
            var t = Intl.NumberFormat.supportedLocalesOf(e);
            return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
        }
    }, q.__parse = function(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = new aX(e, t = eU({
                shouldParseSkeletons: !0,
                requiresOtherClause: !0
            }, t)).parse();
        if (n.err) {
            var r = SyntaxError(aN[n.err.kind]);
            throw r.location = n.err.location, r.originalMessage = n.err.message, r
        }
        return (null == t ? void 0 : t.captureLocation) || function e(t) {
            t.forEach(function(t) {
                if (delete t.location, 5 === t.type || 6 === t.type)
                    for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                else 2 === t.type && aI(t.style) || (3 === t.type || 4 === t.type) && aD(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
            })
        }(n.val), n.val
    }, q.formats = {
        number: {
            integer: {
                maximumFractionDigits: 0
            },
            currency: {
                style: "currency"
            },
            percent: {
                style: "percent"
            }
        },
        date: {
            short: {
                month: "numeric",
                day: "numeric",
                year: "2-digit"
            },
            medium: {
                month: "short",
                day: "numeric",
                year: "numeric"
            },
            long: {
                month: "long",
                day: "numeric",
                year: "numeric"
            },
            full: {
                weekday: "long",
                month: "long",
                day: "numeric",
                year: "numeric"
            }
        },
        time: {
            short: {
                hour: "numeric",
                minute: "numeric"
            },
            medium: {
                hour: "numeric",
                minute: "numeric",
                second: "numeric"
            },
            long: {
                hour: "numeric",
                minute: "numeric",
                second: "numeric",
                timeZoneName: "short"
            },
            full: {
                hour: "numeric",
                minute: "numeric",
                second: "numeric",
                timeZoneName: "short"
            }
        }
    }, q);

    function a$() {
        for (var e, t, n, r, i, a = arguments.length, o = Array(a), u = 0; u < a; u++) o[u] = arguments[u];
        var l = eA(o, 4),
            s = (l[0], l[1]),
            c = l[2],
            d = l[3];
        if (Array.isArray(s)) throw new av(ag.INVALID_MESSAGE, void 0);
        if ("object" == (void 0 === s ? "undefined" : tn(s))) throw new av(ag.INSUFFICIENT_PATH, void 0);
        if ("string" == typeof s) {
            var f = c || /'[{}<#|']/.test(s) ? void 0 : s;
            if (f) return f
        }
        var h = d.cache,
            p = d.formats,
            m = d.formatters,
            v = d.globalFormats,
            g = d.locale,
            E = d.timeZone;
        m.getMessageFormat || (m.getMessageFormat = aE(function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            return new aJ(t[0], t[1], t[2], eU({
                formatters: m
            }, t[3]))
        }, h.message));
        try {
            i = m.getMessageFormat(s, g, (e = aJ.formats.date, t = aJ.formats.time, n = eU({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                date: eU({}, e, n),
                time: eU({}, t, n),
                number: eU({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
            }, E && ["date", "time"].forEach(function(e) {
                var t = r[e],
                    n = !0,
                    i = !1,
                    a = void 0;
                try {
                    for (var o, u = Object.entries(t)[Symbol.iterator](); !(n = (o = u.next()).done); n = !0) {
                        var l = eA(o.value, 2),
                            s = l[0],
                            c = l[1];
                        t[s] = eU({
                            timeZone: E
                        }, c)
                    }
                } catch (e) {
                    i = !0, a = e
                } finally {
                    try {
                        n || null == u.return || u.return()
                    } finally {
                        if (i) throw a
                    }
                }
            }), r), {
                formatters: eM(eU({}, m), {
                    getDateTimeFormat: function(e, t) {
                        var n;
                        return m.getDateTimeFormat(e, eM(eU({}, t), {
                            timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : E
                        }))
                    }
                })
            })
        } catch (e) {
            throw new av(ag.INVALID_MESSAGE, void 0)
        }
        var y = i.format(c);
        return (0, et.isValidElement)(y) || Array.isArray(y) || "string" == typeof y ? y : String(y)
    }

    function a0() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return t.filter(Boolean).join(".")
    }

    function a1(e) {
        return a0(e.namespace, e.key)
    }

    function a2(e) {
        console.error(e)
    }

    function a3(e, t, n, r) {
        var i = a0(r, n);
        if (!t) throw Error(i);
        var a = t;
        return n.split(".").forEach(function(t) {
            var n = a[t];
            if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
            a = n
        }), a
    }
    a$.raw = !0;
    var a5 = (0, et.createContext)(void 0);

    function a4(e) {
        var t = e.children,
            n = e.formats,
            r = e.getMessageFallback,
            i = e.locale,
            a = e.messages,
            o = e.now,
            u = e.onError,
            l = e.timeZone,
            s = (0, et.useContext)(a5),
            c = (0, et.useMemo)(function() {
                return (null == s ? void 0 : s.cache) || {
                    dateTime: {},
                    number: {},
                    message: {},
                    relativeTime: {},
                    pluralRules: {},
                    list: {},
                    displayNames: {}
                }
            }, [i, null == s ? void 0 : s.cache]),
            d = (0, et.useMemo)(function() {
                return (null == s ? void 0 : s.formatters) || {
                    getDateTimeFormat: ay(Intl.DateTimeFormat, c.dateTime),
                    getNumberFormat: ay(Intl.NumberFormat, c.number),
                    getPluralRules: ay(Intl.PluralRules, c.pluralRules),
                    getRelativeTimeFormat: ay(Intl.RelativeTimeFormat, c.relativeTime),
                    getListFormat: ay(Intl.ListFormat, c.list),
                    getDisplayNames: ay(Intl.DisplayNames, c.displayNames)
                }
            }, [c, null == s ? void 0 : s.formatters]),
            f = (0, et.useMemo)(function() {
                var e, t, f, h, p;
                return eM(eU({}, (t = (e = {
                    locale: i,
                    formats: void 0 === n ? null == s ? void 0 : s.formats : n,
                    getMessageFallback: r || (null == s ? void 0 : s.getMessageFallback),
                    messages: void 0 === a ? null == s ? void 0 : s.messages : a,
                    now: o || (null == s ? void 0 : s.now),
                    onError: u || (null == s ? void 0 : s.onError),
                    timeZone: l || (null == s ? void 0 : s.timeZone)
                }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, eM(eU({}, nQ(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                    formats: t || void 0,
                    messages: h || void 0,
                    onError: p || a2,
                    getMessageFallback: f || a1
                }))), {
                    formatters: d,
                    cache: c
                })
            }, [c, n, d, r, i, a, o, u, s, l]);
        return (0, nV.jsx)(a5.Provider, {
            value: f,
            children: t
        })
    }

    function a6() {
        var e = (0, et.useContext)(a5);
        if (!e) throw Error(void 0);
        return e
    }
    var a8 = !1,
        a9 = "u" < typeof window,
        a7 = function(e) {
            var t = e.charCodeAt(0);
            return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
        },
        oe = function(e) {
            return e >= "0" && e <= "9"
        },
        ot = /^[0-9a-f]{4}$/i,
        on = ["number", "date", "time"],
        or = ["plural", "selectordinal"],
        oi = function() {
            function e(t) {
                ef(this, e), em(this, "source", void 0), em(this, "position", void 0), this.source = t, this.position = 0
            }
            return ep(e, [{
                key: "parse",
                value: function() {
                    var e = this.pattern();
                    return null != e && this.position === this.source.length ? e : null
                }
            }, {
                key: "peek",
                value: function() {
                    return this.source.charAt(this.position)
                }
            }, {
                key: "consume",
                value: function(e) {
                    return !!this.source.startsWith(e, this.position) && (this.position += e.length, !0)
                }
            }, {
                key: "whitespace",
                value: function() {
                    for (var e, t = this.position; e = this.peek(), " 	\n\r".includes(e) && "" !== e;) this.position += 1;
                    return this.source.slice(t, this.position)
                }
            }, {
                key: "textChar",
                value: function() {
                    var e = this.peek();
                    if ("\\" === e) {
                        var t = this.source.charAt(this.position + 1);
                        if ("\\" === t || "{" === t || "}" === t) return this.position += 2, t;
                        if ("#" === t) return this.position += 2, "\\#";
                        var n = "u" === t ? this.source.slice(this.position + 2, this.position + 6) : "",
                            r = ot.test(n) ? nB(n, 16) : null;
                        return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                    }
                    return a7(e) ? (this.position += 1, e) : null
                }
            }, {
                key: "chars",
                value: function() {
                    for (var e = "", t = this.textChar(); null != t; t = this.textChar()) e += t;
                    return e
                }
            }, {
                key: "number",
                value: function() {
                    var e = this.position;
                    if ("0" === this.peek()) this.position += 1;
                    else
                        for (; oe(this.peek());) this.position += 1;
                    return this.position === e ? null : this.source.slice(e, this.position)
                }
            }, {
                key: "options",
                value: function() {
                    for (var e = [];;) {
                        var t = this.position;
                        this.whitespace();
                        var n = this.position,
                            r = "";
                        if (this.consume("=")) {
                            var i = this.number();
                            null == i ? this.position = n : r = "=".concat(i)
                        }
                        if ("" === r && (r = this.chars()), "" === r) return this.position = t, 0 === e.length ? null : e;
                        if (this.whitespace(), !this.consume("{")) return null;
                        this.whitespace();
                        var a = this.pattern();
                        if (this.whitespace(), null == a || !this.consume("}")) return null;
                        e.push({
                            selector: r,
                            elements: a
                        })
                    }
                }
            }, {
                key: "format",
                value: function(e) {
                    var t, n = this,
                        r = on.find(function(e) {
                            return n.consume(e)
                        });
                    if (null != r) {
                        if (this.whitespace(), !this.consume(",")) return {
                            type: "argument",
                            id: e,
                            format: r
                        };
                        this.whitespace();
                        var i = this.chars();
                        return "" === i ? null : {
                            type: "argument",
                            id: e,
                            format: "".concat(r, ", ").concat(i)
                        }
                    }
                    var a = or.find(function(e) {
                            return n.consume(e)
                        }),
                        o = null != a ? a : this.consume("select") ? "select" : null;
                    if (null == o || (this.whitespace(), !this.consume(","))) return null;
                    if (this.whitespace(), "select" !== o && this.consume("offset:")) {
                        this.whitespace();
                        var u = this.number();
                        if (null == u) return null;
                        t = u
                    }
                    var l = this.options();
                    return null == l ? null : {
                        type: "argument",
                        id: e,
                        format: o,
                        offset: t,
                        options: l
                    }
                }
            }, {
                key: "argument",
                value: function() {
                    if (this.consume("{"), this.whitespace(), oe(this.peek())) t = this.number();
                    else {
                        for (var e, t, n = this.position;
                            "" !== (e = this.peek()) && !" 	\n\r,.+={}#".includes(e);) this.position += 1;
                        t = this.source.slice(n, this.position)
                    }
                    if (null == t || "" === t) return null;
                    this.whitespace();
                    var r = {
                        type: "argument",
                        id: t
                    };
                    return this.consume(",") && (this.whitespace(), r = this.format(t)), this.whitespace(), null != r && this.consume("}") ? r : null
                }
            }, {
                key: "pattern",
                value: function() {
                    for (var e = [];;) {
                        if ("{" === this.peek()) {
                            var t = this.argument();
                            if (null == t) return null;
                            e.push(t);
                            continue
                        }
                        for (var n = "";;) {
                            var r = this.position,
                                i = this.whitespace(),
                                a = this.chars();
                            if ("" === a) {
                                this.position = r;
                                break
                            }
                            n += i + a + this.whitespace()
                        }
                        if ("" === n && (n = this.whitespace()), "" === n) return e;
                        e.push({
                            type: "text",
                            value: n
                        })
                    }
                }
            }]), e
        }(),
        oa = function(e, t) {
            var n = "",
                r = !1,
                i = !0,
                a = !1,
                o = void 0;
            try {
                for (var u, l = e[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                    var s = u.value;
                    "'" === s ? n += "''" : (("{}<".includes(s) || t && "#" === s) && (r || (n += "'", r = !0)), n += s)
                }
            } catch (e) {
                a = !0, o = e
            } finally {
                try {
                    i || null == l.return || l.return()
                } finally {
                    if (a) throw o
                }
            }
            return r ? "".concat(n, "'") : n
        },
        oo = function(e, t) {
            return (t ? e.flatMap(function(e) {
                if ("text" !== e.type) return [e];
                for (var t = [], n = "", r = -2, i = 0; i < e.value.length; i += 1) {
                    var a = e.value.charAt(i);
                    "#" === a && (0 === i || "\\" !== e.value[i - 1] && r !== i - 1) ? (r = i, "" !== n && t.push({
                        type: "text",
                        value: n
                    }), t.push({
                        type: "pound"
                    }), n = "") : n += a
                }
                return "" !== n && t.push({
                    type: "text",
                    value: n
                }), t
            }) : e).map(function(e) {
                if ("text" === e.type) return oa(e.value.replaceAll("\\#", "#"), t);
                if ("pound" === e.type) return "#";
                if (null == e.format) return "{".concat(e.id, "}");
                if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                var n = "select" !== e.format,
                    r = Array.from(new Map(e.options.map(function(e) {
                        return [e.selector, e.elements]
                    })), function(e) {
                        var t = eA(e, 2),
                            r = t[0],
                            i = t[1];
                        return "".concat(r, " {").concat(oo(i, n), "}")
                    }).join(" "),
                    i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
            }).join("")
        },
        ou = function(e) {
            var t = new oi(e).parse();
            return null == t || t.every(function(e) {
                return "text" === e.type
            }) ? oa(e, !1) : oo(t, !1)
        },
        ol = function(e) {
            return e.replaceAll(".", ":")
        },
        os = function() {
            if ("u" < typeof window) return {};
            var e = window.Roblox;
            return null != e ? e : {}
        },
        oc = function(e) {
            return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                var t = eA(e, 2),
                    n = t[0],
                    r = t[1];
                return null == r ? [] : [
                    [ol(n), ou(r)]
                ]
            }))
        },
        od = function(e) {
            var t = os(),
                n = t.Lang,
                r = t.LangDynamic,
                i = t.LangDynamicDefault;
            return Object.fromEntries(e.map(function(e) {
                return [ol(e), eU({}, oc(null == i ? void 0 : i[e]), oc(null == n ? void 0 : n[e]), oc(null == r ? void 0 : r[e]))]
            }))
        },
        of = function(e) {
            var t = e.namespaces,
                n = e.locale,
                r = e.children,
                i = t.join(","),
                a = (0, et.useMemo)(function() {
                    return od(t)
                }, [i]);
            return (0, nV.jsx)(a4, {
                locale: null != n ? n : eD(),
                messages: a,
                children: r
            })
        },
        oh = (0, et.createContext)(void 0),
        op = function(e) {
            var t = e.useTranslate;
            return (0, e.render)(t())
        },
        om = function(e) {
            var t = e.translate,
                n = e.namespaces,
                r = e.useTranslate,
                i = e.render,
                a = null != t ? t : (0, et.useContext)(oh);
            return a ? (0, nV.jsx)(oh.Provider, {
                value: a,
                children: i(a)
            }) : (0, nV.jsx)(of, {
                namespaces: n,
                children: (0, nV.jsx)(op, {
                    useTranslate: r,
                    render: i
                })
            })
        },
        ov = "__FN_nvfToKPAOuiV__",
        og = "__FN_END_nvfToKPAOuiV__",
        oE = new RegExp("".concat(ov, "(\\d+)\\|")),
        oy = new RegExp("".concat(og, "(\\d+)\\|")),
        ob = function(e, t, n) {
            var r = eU({}, n),
                i = {};
            t.forEach(function(e, t) {
                var n = t.toString(),
                    a = "".concat(ov).concat(n, "|"),
                    o = "".concat(og).concat(n, "|");
                r[e.opening] = a, r[e.closing] = o, i[n] = {
                    start: a,
                    end: o,
                    render: e.render
                }
            });
            var a = function(e) {
                    var t = [],
                        n = oE.exec(e),
                        r = oy.exec(e);
                    if (r && (!n || r.index < n.index)) return null;
                    if (!n) return [e];
                    n.index > 0 && t.push(e.slice(0, n.index));
                    var o = null == n[1] ? void 0 : i[n[1]];
                    if (null == o) return null;
                    var u = e.indexOf(o.end);
                    if (u < n.index + n[0].length) return null;
                    var l = a(e.slice(n.index + n[0].length, u));
                    if (null == l) return null;
                    t.push(o.render(l));
                    var s = e.slice(u + o.end.length);
                    if (s.length > 0) {
                        var c = a(s);
                        if (null == c) return null;
                        t.push.apply(t, eP(c))
                    }
                    return t
                },
                o = a(e(r));
            return null == o ? null : o.filter(function(e) {
                return "" !== e
            }).map(function(e, t) {
                return (0, nV.jsx)(et.Fragment, {
                    children: e
                }, t)
            })
        };

    function ox(e, t) {
        try {
            t()
        } catch (t) {
            try {
                console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
            } catch (e) {}
        }
    }
    var o_ = "WwwCommon",
        oC = function(e) {
            var t = e.publish,
                n = e.captureException,
                r = e.featureName;

            function i(e, t, i) {
                if (null != i) {
                    var a = ed(i, Error) ? i.name || "Error" : "UnknownError",
                        o = r ? "".concat(r, "_").concat(e) : e;
                    return ox("captureException", function() {
                        null == n || n(i, {
                            error_counter: o
                        })
                    }), eM(eU({}, t), {
                        errorType: a
                    })
                }
                return t
            }
            return {
                trackCounter: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var i = eA(n, 2),
                        a = i[0],
                        o = i[1];
                    ox("publish", function() {
                        t(a, o)
                    })
                },
                trackError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var a = eA(n, 3),
                        o = a[0],
                        u = a[1],
                        l = a[2],
                        s = i(o, eM(eU({}, null != u ? u : {}), {
                            severity: "error"
                        }), l);
                    ox("publish", function() {
                        t(o, s)
                    })
                },
                trackCriticalError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var a = eA(n, 3),
                        o = a[0],
                        u = a[1],
                        l = a[2],
                        s = i(o, eM(eU({}, null != u ? u : {}), {
                            severity: "critical"
                        }), l);
                    ox("publish", function() {
                        t(o, s)
                    })
                }
            }
        }({
            publish: tO(o_)
        });
    oC.trackCounter;
    var ow = oC.trackError;
    oC.trackCriticalError;
    var oA = function() {
            if ("u" > typeof document) {
                var e = document.querySelector('meta[name="page-meta"]');
                return null == e ? void 0 : e.dataset.internalPageName
            }
        },
        oS = function(e) {
            return "string" == typeof e && e.length > 0
        },
        oP = function(e, t, n) {
            var r;
            "u" > typeof window && ow(e, {
                key: n,
                namespace: t,
                internalPageName: null != (r = oA()) ? r : "unknown"
            })
        },
        oT = function(e) {
            var t, n, r, i, a, o, u, l, s, c, d, f, h, p = (t = ol(e), n = {
                "!": a6().messages
            }, r = t ? "!.".concat(t) : "!", a = (i = a6()).cache, o = i.formats, u = i.formatters, l = i.getMessageFallback, s = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || a8 || !a9 || (a8 = !0, c(new av(ag.ENVIRONMENT_FALLBACK, void 0))), (0, et.useMemo)(function() {
                var e, t;
                return t = function(e, t, n) {
                        try {
                            if (!t) throw Error(void 0);
                            var r = n ? a3(e, t, n) : t;
                            if (!r) throw Error(n);
                            return r
                        } catch (e) {
                            return new av(ag.MISSING_MESSAGE, e.message)
                        }
                    }((e = {
                        cache: a,
                        formatters: u,
                        getMessageFallback: l,
                        messages: f,
                        namespace: h,
                        onError: c,
                        formats: o,
                        locale: s,
                        timeZone: d
                    }).locale, e.messages, e.namespace),
                    function(e) {
                        var t = e.cache,
                            n = e.formats,
                            r = e.formatters,
                            i = e.getMessageFallback,
                            a = void 0 === i ? a1 : i,
                            o = e.locale,
                            u = e.messagesOrError,
                            l = e.namespace,
                            s = e.onError,
                            c = e.timeZone,
                            d = ed(u, av);

                        function f(e, t, n, r) {
                            var i = new av(t, n);
                            return s(i), null != r ? r : a({
                                error: i,
                                key: e,
                                namespace: l
                            })
                        }

                        function h(e, i, h, p) {
                            var m, v, g;
                            if (d) {
                                if (!p) return s(u), a({
                                    error: u,
                                    key: e,
                                    namespace: l
                                });
                                m = p
                            } else try {
                                m = a3(o, u, e, l)
                            } catch (t) {
                                if (!p) return f(e, ag.MISSING_MESSAGE, t.message, p);
                                m = p
                            }
                            try {
                                var E, y = a0(l, e);
                                return a$(y, m, i ? (E = {}, Object.keys(i).forEach(function(e) {
                                    var t, n = 0,
                                        r = i[e];
                                    t = "function" == typeof r ? function(t) {
                                        var i = r(t);
                                        return (0, et.isValidElement)(i) ? (0, et.cloneElement)(i, {
                                            key: e + n++
                                        }) : i
                                    } : r, E[e] = t
                                }), E) : i, {
                                    cache: t,
                                    formatters: r,
                                    globalFormats: n,
                                    formats: h,
                                    locale: o,
                                    timeZone: c
                                })
                            } catch (t) {
                                return ed(t, av) ? (v = t.code, g = t.originalMessage) : (v = ag.FORMATTING_ERROR, g = t.message), f(e, v, g, p)
                            }
                        }

                        function p(e, t, n, r) {
                            var i = h(e, t, n, r);
                            return "string" != typeof i ? f(e, ag.INVALID_MESSAGE, void 0) : i
                        }
                        return p.rich = h, p.markup = function(e, t, n, r) {
                            return h(e, t, n, r)
                        }, p.raw = function(e) {
                            if (d) return s(u), a({
                                error: u,
                                key: e,
                                namespace: l
                            });
                            try {
                                return a3(o, u, e, l)
                            } catch (t) {
                                return f(e, ag.MISSING_MESSAGE, t.message)
                            }
                        }, p.has = function(e) {
                            if (d) return !1;
                            try {
                                return a3(o, u, e, l), !0
                            } catch (e) {
                                return !1
                            }
                        }, p
                    }(eM(eU({}, e), {
                        messagesOrError: t
                    }))
            }, [a, u, l, f, h, c, o, s, d]));
            return (0, et.useMemo)(function() {
                return Object.assign(function(t, n, r) {
                    var i = ol(t);
                    return void 0 === r || p.has(i) ? p(i, n) : (oP("TranslationKeyNotFound", e, i), r)
                }, {
                    rich: function(e, t) {
                        return p.rich(ol(e), t)
                    },
                    has: function(e) {
                        return oS(e) && p.has(ol(e))
                    },
                    dynamic: function(t, n) {
                        var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                        if (!oS(t)) return oP("TranslationKeyNotFound", e, String(t)), r;
                        var i = ol(t),
                            a = p.has(i);
                        return a || oP("TranslationKeyNotFound", e, i), a ? p(i, n) : r
                    },
                    html: function(t, n, r) {
                        if (!oS(t)) return oP("TranslationKeyNotFound", e, String(t)), null;
                        var i = ol(t);
                        if (!p.has(i)) return oP("TranslationKeyNotFound", e, i), null;
                        var a = ob(function(e) {
                            return p(i, e)
                        }, n, r);
                        return null == a && oP("TranslationMalformed", e, i), a
                    }
                })
            }, [p, e])
        },
        oR = function(e) {
            return e
        },
        oN = ["Purchasing.PurchaseDialog", "Authentication.TwoStepVerification", "Feature.RobloxSubscription", "Feature.NotApproved", "IAPExperience.PurchaseError", "Feature.Catalog", "Feature.BuyRobux"].map(oR);
    ["Feature.Item", "CommonUI.Messages"].map(oR), ["Feature.ItemModel"].map(oR);
    var oI = function() {
            var e;
            return e = [oT(oR("Purchasing.PurchaseDialog")), oT(oR("Authentication.TwoStepVerification")), oT(oR("Feature.RobloxSubscription")), oT(oR("Feature.NotApproved")), oT(oR("IAPExperience.PurchaseError")), oT(oR("Feature.Catalog")), oT(oR("Feature.BuyRobux"))],
                function(t, n) {
                    var r = e.find(function(e) {
                        return e.has(t)
                    });
                    return r ? r(t, n) : ""
                }
        },
        oD = function(e, t) {
            return t ? (0, nV.jsx)("div", {
                dangerouslySetInnerHTML: {
                    __html: e
                }
            }) : (0, nV.jsx)("div", {
                children: e
            })
        },
        oB = function(e) {
            var t = e.titleText,
                n = e.bodyContent,
                r = e.footerText,
                i = e.imageUrl,
                a = e.acceptText,
                o = e.declineText,
                u = e.showDecline,
                l = e.hasCloseAffordance,
                s = void 0 !== l && l,
                c = e.dismissable,
                d = void 0 === c || c,
                f = e.allowHtmlContentInBody,
                h = e.allowHtmlContentInFooter,
                p = e.onAccept,
                m = e.onDecline,
                v = e.onCancel,
                g = e.translate,
                E = function(e) {
                    d || e.preventDefault()
                };
            return (0, nV.jsx)(iY, {
                open: !0,
                onOpenChange: function(e) {
                    e || v()
                },
                isModal: !0,
                size: "Medium",
                hasCloseAffordance: s,
                closeLabel: g("Action.Close") || "Close",
                children: (0, nV.jsxs)(iq, eM(eU({
                    className: "relative width-full"
                }, {
                    onEscapeKeyDown: E,
                    onPointerDownOutside: E
                }), {
                    children: [(0, nV.jsxs)(iZ, {
                        className: "purchase-dialog-body gap-large flex flex-col",
                        children: [(0, nV.jsx)(iQ, {
                            className: s ? "purchase-dialog-title-with-close text-heading-medium" : "text-heading-medium",
                            children: t
                        }), i && (0, nV.jsx)("div", {
                            className: "flex justify-center",
                            children: (0, nV.jsx)("img", {
                                className: "modal-thumb",
                                src: i,
                                alt: ""
                            })
                        }), n && oD(n, f)]
                    }), (0, nV.jsxs)(iJ, {
                        className: "gap-small flex flex-col",
                        children: [(0, nV.jsxs)("div", {
                            className: "gap-small flex flex-row-reverse",
                            children: [(0, nV.jsx)(at, {
                                variant: "Emphasis",
                                className: "fill basis-0",
                                onClick: p,
                                children: a
                            }), (void 0 === u || u) && o && (0, nV.jsx)(at, {
                                variant: "Standard",
                                className: "fill basis-0",
                                onClick: m,
                                children: o
                            })]
                        }), (null == r ? void 0 : r.trim()) && (0, nV.jsx)("div", {
                            className: "text-footer text-center",
                            children: oD(r, h)
                        })]
                    })]
                }))
            })
        },
        oO = function(e) {
            var t = e.translate,
                n = nQ(e, ["translate"]);
            return (0, nV.jsx)(om, {
                translate: t,
                namespaces: oN,
                useTranslate: oI,
                render: function(e) {
                    return (0, nV.jsx)(oB, eM(eU({}, n), {
                        translate: e
                    }))
                }
            })
        };

    function oU(e) {
        null == Z || Z();
        var t = nq(),
            n = function() {
                Z === n && (Z = void 0, t.remove())
            };
        Z = n, t.render(en().createElement(oO, {
            titleText: e.titleText,
            bodyContent: e.bodyContent,
            footerText: e.footerText,
            imageUrl: e.imageUrl,
            acceptText: e.acceptText,
            declineText: e.declineText,
            showDecline: e.showDecline,
            hasCloseAffordance: e.xToCancel,
            dismissable: e.dismissable,
            allowHtmlContentInBody: e.allowHtmlContentInBody,
            allowHtmlContentInFooter: e.allowHtmlContentInFooter,
            onAccept: function() {
                var t, r;
                if (e.fieldValidationRequired) {
                    (null == (r = e.onAccept) ? void 0 : r.call(e)) !== !1 && n();
                    return
                }
                n(), null == (t = e.onAccept) || t.call(e)
            },
            onDecline: function() {
                var t;
                n(), null == (t = e.onDecline) || t.call(e)
            },
            onCancel: function() {
                var t;
                n(), null == (t = e.onCancel) || t.call(e)
            }
        }))
    }
    var oM = window.Roblox["core-lib"].http.index,
        oF = window.Roblox["core-lib"].url.index,
        oL = function() {
            return oF.Url.parse(eW().metricsApi).getOrThrow().withPath("/v1/games/report-event")
        },
        ok = function(e, t, n) {
            try {
                oM.postUntyped(e().withSearchParams(eU({
                    name: t
                }, n)), "", {
                    credentials: "include",
                    keepalive: !0,
                    signal: "u" > typeof AbortSignal && "function" == typeof AbortSignal.timeout ? AbortSignal.timeout(3e4) : void 0
                })
            } catch (e) {}
        },
        oH = function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            t.forEach(function(e) {
                ok(oL, e)
            })
        };

    function oj(e) {
        oH("WebCatalog" + e)
    }

    function oG(e, t) {
        t === t9 || "Package" === t ? oH("WebBundle" + e) : t === t8 ? oH("WebGamePass" + e) : t ? oj(e) : oj("UnknownErrorNoAsset")
    }

    function oW(e) {
        t$.sendUserPurchaseFlowEvent({
            triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: t$.ENUM_VIEW_NAME.PURCHASE_WARNING,
            purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN,
            viewMessage: e
        })
    }

    function oV(e, t, n, r, i) {
        return ec(function() {
            var a;
            return ev(this, function(o) {
                var u, l, s, c, d;
                switch (o.label) {
                    case 0:
                        if (!t) return n(), [2, Promise.resolve()];
                        o.label = 1;
                    case 1:
                        return o.trys.push([1, 3, , 4]), [4, (u = e.roblox_product_id, ec(function() {
                            var e, t, n, r;
                            return ev(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        t = {
                                            productId: u,
                                            is13To17ScaryModalEnabled: !(null == (e = nk()) ? void 0 : e.isPremiumUser)
                                        }, n = {
                                            url: "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat("/purchase-warning/v1/purchase-warnings"),
                                            withCredentials: !0,
                                            timeout: 5e3
                                        }, i.label = 1;
                                    case 1:
                                        return i.trys.push([1, 3, , 4]), [4, nP.get(n, t)];
                                    case 2:
                                        if (200 !== (r = i.sent()).status || !r.data.action) return [2, Promise.resolve("NoAction")];
                                        return [2, Promise.resolve(r.data.action)];
                                    case 3:
                                        return [2, Promise.reject(i.sent())];
                                    case 4:
                                        return [2]
                                }
                            })
                        })())];
                    case 2:
                        return (a = o.sent()) === nc || a === nd || a === nf || a === nh ? (a === nc ? (oW(t$.ENUM_VIEW_MESSAGE.U13_PAYMENT_MODAL), oG("ShowU13PaymentModal", null == i ? void 0 : i.assetType)) : a === nf ? (oW(t$.ENUM_VIEW_MESSAGE.U13_MONTHLY_THRESHOLD_1_MODAL), oG("ShowU13MonthlyThreshold1Modal", null == i ? void 0 : i.assetType)) : a === nh ? (oW(t$.ENUM_VIEW_MESSAGE.U13_MONTHLY_THRESHOLD_2_MODAL), oG("ShowU13MonthlyThreshold2Modal", null == i ? void 0 : i.assetType)) : (oW(t$.ENUM_VIEW_MESSAGE.PAYMENT_MODAL_13_TO_17), oG("ShowParentalConsentWarningPaymentModal13To17Modal", null == i ? void 0 : i.assetType)), l = r.getTranslationResource(t6), s = r.getTranslationResource(t4), c = {
                            lineBreak: "<br /><br />",
                            linebreak: "<br /><br />"
                        }, d = "", a === nc ? d = l.get("Description.ScaryModalBodyNew", c) : a === nd ? d = l.get("Description.ScaryModalBody13To17", {}) : a === nf ? d = l.get("Description.ScaryModalThreshold1Body", c) : a === nh && (d = l.get("Description.ScaryModalThreshold2Body", c)), oU({
                            titleText: l.get("Heading.ScaryModalTitle", {}),
                            bodyContent: '<div><span class="text-description">'.concat(d, "</span></div>").concat('<div class="text-center"><div class="icon-warning"></div></div>'),
                            declineText: s.get(ns, {}),
                            acceptText: s.get("Action.OK", {}),
                            onAccept: function() {
                                return ec(function() {
                                    var e, t;
                                    return ev(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                e = {
                                                    acknowledgement: "Confirmed".concat(a)
                                                }, t = {
                                                    url: "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat("/purchase-warning/v1/purchase-warnings/acknowledge"),
                                                    withCredentials: !0,
                                                    timeout: 5e3
                                                }, r.label = 1;
                                            case 1:
                                                return r.trys.push([1, 3, , 4]), [4, nP.post(t, e)];
                                            case 2:
                                                return r.sent(), n(), [2, Promise.resolve()];
                                            case 3:
                                                return [2, Promise.reject(r.sent())];
                                            case 4:
                                                return [2]
                                        }
                                    })
                                })().then(function() {
                                    a === nc ? oG("ConfirmU13PaymentModal", null == i ? void 0 : i.assetType) : a === nf ? oG("ConfirmU13MonthlyThreshold1Modal", null == i ? void 0 : i.assetType) : a === nh ? oG("ConfirmU13MonthlyThreshold2Modal", null == i ? void 0 : i.assetType) : oG("ConfirmParentalConsentWarningPaymentModal13To17Modal", null == i ? void 0 : i.assetType)
                                }).catch(function() {
                                    n()
                                }), !1
                            },
                            onDecline: function() {
                                return oG(n_, null == i ? void 0 : i.assetType), nW(), !1
                            },
                            onCancel: function() {
                                return oG(n_, null == i ? void 0 : i.assetType), nW(), !1
                            },
                            allowHtmlContentInBody: !0,
                            allowHtmlContentInFooter: !1,
                            fieldValidationRequired: !0,
                            xToCancel: !0
                        })) : (oG("U13PaymentModalNoAction", null == i ? void 0 : i.assetType), n()), [2, Promise.resolve()];
                    case 3:
                        return [2, Promise.reject(o.sent())];
                    case 4:
                        return [2]
                }
            })
        })()
    }

    function oX(e) {
        return "".concat("RBXUpsellSurface:").concat(e)
    }
    var oz = 0,
        oK = function() {
            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                t = (0, et.useRef)();
            return t.current || (oz += 1, t.current = "".concat(e).concat(oz)), t.current
        },
        oY = (0, et.createContext)(null);

    function oq(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }(0, et.createContext)(null), (0, et.createContext)(null), "u" > typeof window && window.document && window.document.createElement;
    var oZ = et[" useInsertionEffect ".trim().toString()] || ri;

    function oQ(e) {
        var t, n, r, i, a, o, u, l, s = e.prop,
            c = e.defaultProp,
            d = e.onChange,
            f = e.caller,
            h = eA((n = (t = {
                defaultProp: c,
                onChange: void 0 === d ? function() {} : d
            }).defaultProp, r = t.onChange, a = (i = eA(et.useState(n), 2))[0], o = i[1], u = et.useRef(a), l = et.useRef(r), oZ(function() {
                l.current = r
            }, [r]), et.useEffect(function() {
                if (u.current !== a) {
                    var e;
                    null == (e = l.current) || e.call(l, a), u.current = a
                }
            }, [a, u]), [a, o, l]), 3),
            p = h[0],
            m = h[1],
            v = h[2],
            g = void 0 !== s,
            E = g ? s : p,
            y = et.useRef(void 0 !== s);
        return et.useEffect(function() {
            var e = y.current;
            if (e !== g) {
                var t = g ? "controlled" : "uncontrolled";
                console.warn("".concat(f, " is changing from ").concat(e ? "controlled" : "uncontrolled", " to ").concat(t, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
            }
            y.current = g
        }, [g, f]), [E, et.useCallback(function(e) {
            if (g) {
                var t, n = "function" == typeof e ? e(s) : e;
                n !== s && (null == (t = v.current) || t.call(v, n))
            } else m(e)
        }, [g, s, m, v])]
    }

    function oJ(e) {
        var t = et.useRef({
            value: e,
            previous: e
        });
        return et.useMemo(function() {
            return t.current.value !== e && (t.current.previous = t.current.value, t.current.value = e), t.current.previous
        }, [e])
    }

    function o$(e) {
        var t = eA(et.useState(void 0), 2),
            n = t[0],
            r = t[1];
        return ri(function() {
            if (e) {
                r({
                    width: e.offsetWidth,
                    height: e.offsetHeight
                });
                var t = new ResizeObserver(function(t) {
                    if (Array.isArray(t) && t.length) {
                        var n, i, a = t[0];
                        if ("borderBoxSize" in a) {
                            var o = a.borderBoxSize,
                                u = Array.isArray(o) ? o[0] : o;
                            n = u.inlineSize, i = u.blockSize
                        } else n = e.offsetWidth, i = e.offsetHeight;
                        r({
                            width: n,
                            height: i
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
    Symbol("RADIX:SYNC_STATE");
    var o0 = function(e) {
        var t, n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E = e.present,
            y = e.children,
            b = (t = E, a = (i = eA(et.useState(), 2))[0], o = i[1], u = et.useRef(null), l = et.useRef(t), s = et.useRef("none"), d = (c = eA((n = t ? "mounted" : "unmounted", r = {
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
            }, et.useReducer(function(e, t) {
                var n = r[e][t];
                return null != n ? n : e
            }, n)), 2))[0], f = c[1], et.useEffect(function() {
                var e = o1(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), ri(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = o1(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), ri(function() {
                if (a) {
                    var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = o1(u.current).includes(CSS.escape(e.animationName));
                            if (e.target === a && r && (f("ANIMATION_END"), !l.current)) {
                                var i = a.style.animationFillMode;
                                a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === a && (s.current = o1(u.current))
                        };
                    return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                        function() {
                            n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                        }
                }
                f("ANIMATION_END")
            }, [a, f]), {
                isPresent: ["mounted", "unmountSuspended"].includes(d),
                ref: et.useCallback(function(e) {
                    u.current = e ? getComputedStyle(e) : null, o(e)
                }, [])
            }),
            x = "function" == typeof y ? y({
                present: b.isPresent
            }) : et.Children.only(y),
            _ = rt(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? et.cloneElement(x, {
            ref: _
        }) : null
    };

    function o1(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    o0.displayName = "Presence";
    var o2 = "Checkbox",
        o3 = eA(rn(o2), 2),
        o5 = o3[0];
    o3[1];
    var o4 = eA(o5(o2), 2),
        o6 = o4[0],
        o8 = o4[1];

    function o9(e) {
        var t = e.__scopeCheckbox,
            n = e.checked,
            r = e.children,
            i = e.defaultChecked,
            a = e.disabled,
            o = e.form,
            u = e.name,
            l = e.onCheckedChange,
            s = e.required,
            c = e.value,
            d = e.internal_do_not_use_render,
            f = eA(oQ({
                prop: n,
                defaultProp: null != i && i,
                onChange: l,
                caller: o2
            }), 2),
            h = f[0],
            p = f[1],
            m = eA(et.useState(null), 2),
            v = m[0],
            g = m[1],
            E = eA(et.useState(null), 2),
            y = E[0],
            b = E[1],
            x = et.useRef(!1),
            _ = !v || !!o || !!v.closest("form"),
            C = {
                checked: h,
                disabled: a,
                setChecked: p,
                control: v,
                setControl: g,
                name: u,
                form: o,
                value: void 0 === c ? "on" : c,
                hasConsumerStoppedPropagationRef: x,
                required: s,
                defaultChecked: !uo(i) && i,
                isFormControl: _,
                bubbleInput: y,
                setBubbleInput: b
            };
        return (0, nV.jsx)(o6, eM(eU({
            scope: t
        }, C), {
            children: "function" == typeof d ? d(C) : r
        }))
    }
    var o7 = "CheckboxTrigger",
        ue = et.forwardRef(function(e, t) {
            var n = nJ([e, t]),
                r = n[0],
                i = n.slice(1),
                a = r.__scopeCheckbox,
                o = r.onKeyDown,
                u = r.onClick,
                l = nQ(r, ["__scopeCheckbox", "onKeyDown", "onClick"]),
                s = eA(i, 1)[0],
                c = o8(o7, a),
                d = c.control,
                f = c.value,
                h = c.disabled,
                p = c.checked,
                m = c.required,
                v = c.setControl,
                g = c.setChecked,
                E = c.hasConsumerStoppedPropagationRef,
                y = c.isFormControl,
                b = c.bubbleInput,
                x = rt(s, v),
                _ = et.useRef(p);
            return et.useEffect(function() {
                var e = null == d ? void 0 : d.form;
                if (e) {
                    var t = function() {
                        return g(_.current)
                    };
                    return e.addEventListener("reset", t),
                        function() {
                            return e.removeEventListener("reset", t)
                        }
                }
            }, [d, g]), (0, nV.jsx)(iH.button, eM(eU({
                type: "button",
                role: "checkbox",
                "aria-checked": uo(p) ? "mixed" : p,
                "aria-required": m,
                "data-state": uu(p),
                "data-disabled": h ? "" : void 0,
                disabled: h,
                value: f
            }, l), {
                ref: x,
                onKeyDown: oq(o, function(e) {
                    "Enter" === e.key && e.preventDefault()
                }),
                onClick: oq(u, function(e) {
                    g(function(e) {
                        return !!uo(e) || !e
                    }), b && y && (E.current = e.isPropagationStopped(), E.current || e.stopPropagation())
                })
            }))
        });
    ue.displayName = o7;
    var ut = et.forwardRef(function(e, t) {
        var n = e.__scopeCheckbox,
            r = e.name,
            i = e.checked,
            a = e.defaultChecked,
            o = e.required,
            u = e.disabled,
            l = e.value,
            s = e.onCheckedChange,
            c = e.form,
            d = nQ(e, ["__scopeCheckbox", "name", "checked", "defaultChecked", "required", "disabled", "value", "onCheckedChange", "form"]);
        return (0, nV.jsx)(o9, {
            __scopeCheckbox: n,
            checked: i,
            defaultChecked: a,
            disabled: u,
            required: o,
            onCheckedChange: s,
            name: r,
            form: c,
            value: l,
            internal_do_not_use_render: function(e) {
                var r = e.isFormControl;
                return (0, nV.jsxs)(nV.Fragment, {
                    children: [(0, nV.jsx)(ue, eM(eU({}, d), {
                        ref: t,
                        __scopeCheckbox: n
                    })), r && (0, nV.jsx)(ua, {
                        __scopeCheckbox: n
                    })]
                })
            }
        })
    });
    ut.displayName = o2;
    var un = "CheckboxIndicator",
        ur = et.forwardRef(function(e, t) {
            var n = e.__scopeCheckbox,
                r = e.forceMount,
                i = nQ(e, ["__scopeCheckbox", "forceMount"]),
                a = o8(un, n);
            return (0, nV.jsx)(o0, {
                present: r || uo(a.checked) || !0 === a.checked,
                children: (0, nV.jsx)(iH.span, eM(eU({
                    "data-state": uu(a.checked),
                    "data-disabled": a.disabled ? "" : void 0
                }, i), {
                    ref: t,
                    style: eU({
                        pointerEvents: "none"
                    }, e.style)
                }))
            })
        });
    ur.displayName = un;
    var ui = "CheckboxBubbleInput",
        ua = et.forwardRef(function(e, t) {
            var n = nJ([e, t]),
                r = n[0],
                i = n.slice(1),
                a = r.__scopeCheckbox,
                o = nQ(r, ["__scopeCheckbox"]),
                u = eA(i, 1)[0],
                l = o8(ui, a),
                s = l.control,
                c = l.hasConsumerStoppedPropagationRef,
                d = l.checked,
                f = l.defaultChecked,
                h = l.required,
                p = l.disabled,
                m = l.name,
                v = l.value,
                g = l.form,
                E = l.bubbleInput,
                y = rt(u, l.setBubbleInput),
                b = oJ(d),
                x = o$(s);
            et.useEffect(function() {
                if (E) {
                    var e = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                        t = !c.current;
                    if (b !== d && e) {
                        var n = new Event("click", {
                            bubbles: t
                        });
                        E.indeterminate = uo(d), e.call(E, !uo(d) && d), E.dispatchEvent(n)
                    }
                }
            }, [E, b, d, c]);
            var _ = et.useRef(!uo(d) && d);
            return (0, nV.jsx)(iH.input, eM(eU({
                type: "checkbox",
                "aria-hidden": !0,
                defaultChecked: null != f ? f : _.current,
                required: h,
                disabled: p,
                name: m,
                value: v,
                form: g
            }, o), {
                tabIndex: -1,
                ref: y,
                style: eM(eU({}, o.style, x), {
                    position: "absolute",
                    pointerEvents: "none",
                    opacity: 0,
                    margin: 0,
                    transform: "translateX(-100%)"
                })
            }))
        });

    function uo(e) {
        return "indeterminate" === e
    }

    function uu(e) {
        return uo(e) ? "indeterminate" : e ? "checked" : "unchecked"
    }
    ua.displayName = ui;
    var ul = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-600"
        },
        us = {
            XSmall: "",
            Small: "",
            Medium: "",
            Large: "padding-y-xxsmall"
        },
        uc = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        ud = {
            XSmall: "",
            Small: "padding-top-xxsmall",
            Medium: "padding-top-xxsmall",
            Large: "padding-top-xxsmall"
        },
        uf = function(e) {
            var t, n, r, i, a = e.label,
                o = e.className,
                u = e.isChecked,
                l = e.isDisabled,
                s = e.size,
                c = e.hint,
                d = e.placement,
                f = e.onCheckedChange,
                h = e.id,
                p = e["aria-describedby"],
                m = nQ(e, ["label", "className", "isChecked", "isDisabled", "size", "hint", "placement", "onCheckedChange", "id", "aria-describedby"]),
                v = (0, et.useContext)(oY),
                g = null != (t = null != (n = null == v ? void 0 : v.size) ? n : s) ? t : "Medium",
                E = null != (r = null != (i = null == v ? void 0 : v.placement) ? i : d) ? r : "Start",
                y = l || (null == v ? void 0 : v.isDisabled),
                b = oK(),
                x = h || b,
                _ = v && a && c ? "".concat(x, "Hint") : void 0,
                C = a && en().createElement("label", {
                    htmlFor: x,
                    className: n$("flex flex-col grow-1 gap-xsmall", !y && "cursor-pointer")
                }, en().createElement("span", {
                    className: n$(uc[g], ud[g], "content-emphasis")
                }, a), c && en().createElement("span", {
                    id: _,
                    className: n$(v ? uc[g] : "text-body-medium", "content-default")
                }, c));
            return en().createElement("div", {
                className: n$("foundation-web-checkbox flex gap-medium", y && "opacity-[0.5]", !y && "cursor-pointer", o)
            }, "End" === E && C, en().createElement("div", {
                className: n$(us[g])
            }, en().createElement(ut, eU({
                "data-slot": "checkbox",
                className: n$(ul[g], n1, !y && "cursor-pointer", "flex items-center justify-center radius-small padding-none content-default", "data-[state=unchecked]:bg-none data-[state=unchecked]:stroke-standard data-[state=unchecked]:stroke-contrast-alpha", "data-[state=indeterminate]:bg-system-contrast data-[state=indeterminate]:stroke-none", "data-[state=checked]:bg-system-contrast data-[state=checked]:stroke-none"),
                id: x,
                checked: u,
                disabled: y,
                onCheckedChange: f,
                "aria-label": a,
                "aria-describedby": [p, _].filter(Boolean).join(" ") || void 0
            }, m), en().createElement(n2, null), en().createElement(ur, {
                "data-slot": "checkbox-indicator",
                className: n$(ul[g], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
            }))), "Start" === E && C)
        },
        uh = "Label.Free",
        up = "Label.TimedOptionDaysTimerStartsWhenYouBuy",
        um = function(e) {
            var t = e.translate,
                n = e.price,
                r = e.color,
                i = void 0 === r ? "" : r,
                a = e.useFreeText;
            return 0 === n && (void 0 === a || a) ? (0, nV.jsx)("span", {
                className: "text-robux text-free",
                children: t(uh)
            }) : (0, nV.jsxs)(en().Fragment, {
                children: [(0, nV.jsx)("span", {
                    className: "icon-robux".concat(i ? "-".concat(i) : "", "-16x16")
                }), (0, nV.jsx)("span", {
                    className: "text-robux text-body-medium",
                    style: {
                        marginLeft: "0.25rem"
                    },
                    children: (0, nH.formatNumber)(n)
                })]
            })
        },
        uv = function(e) {
            var t = e.translate,
                n = e.titleText,
                r = e.currentRobuxBalance;
            return (0, nV.jsxs)("div", {
                id: "rbx-unified-purchase-heading",
                className: "flex flex-row items-center justify-between",
                style: {
                    paddingRight: 42
                },
                children: [(0, nV.jsx)("span", {
                    className: "text-heading-medium",
                    children: n
                }), "number" == typeof r && (0, nV.jsx)("div", {
                    className: "flex flex-row items-center",
                    children: (0, nV.jsx)(um, {
                        translate: t,
                        price: r,
                        color: "",
                        useFreeText: !1
                    })
                })]
            })
        },
        ug = function(e) {
            var t = e.name;
            return (0, nV.jsx)("span", {
                className: "font-bold",
                children: t
            })
        };

    function uE(e) {
        var t = e.translate,
            n = e.price,
            r = e.color,
            i = e.useFreeText;
        return 0 === n && (void 0 === i || i) ? (0, nV.jsx)("span", {
            children: t(uh)
        }) : (0, nV.jsxs)("span", {
            className: "text-no-wrap",
            children: [(0, nV.jsx)(n5, {
                name: "icon-regular-robux",
                size: "Small",
                className: "text-align-y-center margin-right-[2px]".concat("gray" === (void 0 === r ? "" : r) ? " content-muted" : "")
            }), (0, nV.jsx)("span", {
                children: (0, nH.formatNumber)(n)
            })]
        })
    }

    function uy(e) {
        var t = e.translate,
            n = nQ(e, ["translate"]);
        return (0, nV.jsx)(om, {
            translate: t,
            namespaces: oN,
            useTranslate: oI,
            render: function(e) {
                return (0, nV.jsx)(uE, eM(eU({}, n), {
                    translate: e
                }))
            }
        })
    }
    var ub = function(e) {
            var t = e.translate,
                n = e.thumbnail,
                r = e.assetName,
                i = e.expectedPrice,
                a = e.displayPrice,
                o = e.priceSuffix,
                u = (e.thumbnailSizePx, e.rentalOptionDays),
                l = void 0 === u ? null : u,
                s = e.discountInformation,
                c = (null == s ? void 0 : s.originalPrice) != null && s.originalPrice > i;
            return (0, nV.jsxs)("div", {
                className: "flex flex-row items-center gap-large",
                children: [(0, nV.jsxs)("div", {
                    className: "relative shrink-0 unified-modal-thumbnail-container",
                    style: {
                        maxWidth: "40vw",
                        maxHeight: "40vw"
                    },
                    children: [(0, nV.jsx)("div", {
                        className: "rounded",
                        style: {
                            width: "100%",
                            height: "100%",
                            backgroundColor: "rgba(255,255,255,0.06)"
                        }
                    }), (0, nV.jsx)("div", {
                        className: "absolute unified-modal-thumbnail",
                        style: {
                            inset: 0,
                            display: "flex",
                            alignItems: "center",
                            justifyContent: "center"
                        },
                        children: n
                    })]
                }), (0, nV.jsxs)("div", {
                    className: "min-w-0 flex flex-col gap-small",
                    children: [(0, nV.jsx)("span", {
                        className: "text-body-large break-words",
                        children: (0, nV.jsx)(ug, {
                            name: r
                        })
                    }), null != l && l > 0 && (0, nV.jsxs)("div", {
                        className: "flex flex-row items-center gap-small",
                        children: [(0, nV.jsx)(n5, {
                            name: "icon-regular-clock"
                        }), (0, nV.jsx)("span", {
                            children: t(up, {
                                days: l
                            }) || "".concat(l, " days (Timer starts when you buy)")
                        })]
                    }), function() {
                        if (c) {
                            var e;
                            return (0, nV.jsxs)("div", {
                                className: "flex flex-row items-center flex-wrap gap-x-small",
                                children: [(0, nV.jsxs)("span", {
                                    className: "flex flex-row items-center",
                                    children: [(0, nV.jsx)(uy, {
                                        translate: t,
                                        price: i,
                                        color: "",
                                        useFreeText: !1
                                    }), o && (0, nV.jsx)("span", {
                                        className: "text-robux",
                                        children: o
                                    })]
                                }), (0, nV.jsxs)("span", {
                                    className: "flex flex-row items-center",
                                    style: {
                                        textDecoration: "line-through",
                                        opacity: .6
                                    },
                                    children: [(0, nV.jsx)(uy, {
                                        translate: t,
                                        price: null != (e = s.originalPrice) ? e : 0,
                                        color: "",
                                        useFreeText: !1
                                    }), o && (0, nV.jsx)("span", {
                                        className: "text-robux",
                                        children: o
                                    })]
                                })]
                            })
                        }
                        return a ? (0, nV.jsx)("div", {
                            className: "flex flex-row items-center",
                            children: (0, nV.jsxs)("span", {
                                className: "text-robux",
                                children: [a, o]
                            })
                        }) : (0, nV.jsxs)("div", {
                            className: "flex flex-row items-center",
                            children: [(0, nV.jsx)(uy, {
                                translate: t,
                                price: i,
                                color: "",
                                useFreeText: !1
                            }), o && (0, nV.jsx)("span", {
                                className: "text-robux",
                                children: o
                            })]
                        })
                    }()]
                })]
            })
        },
        ux = (0, et.createContext)(null),
        u_ = (0, et.createContext)(null),
        uC = {
            XSmall: "min-height-600",
            Small: "min-height-800",
            Medium: "min-height-1000",
            Large: "min-height-1200"
        },
        uw = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-xsmall",
            Medium: "padding-y-small",
            Large: "padding-y-small"
        },
        uA = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        uS = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        uP = (0, et.forwardRef)(function(e, t) {
            var n = e.children,
                r = e.className,
                i = e.size,
                a = void 0 === i ? "Medium" : i,
                o = e.hasDivider,
                u = void 0 !== o && o,
                l = e.isContained,
                s = void 0 !== l && l,
                c = e.isDisabled,
                d = void 0 !== c && c,
                f = (0, et.useMemo)(function() {
                    return {
                        size: a,
                        hasDivider: u,
                        isContained: s,
                        isDisabled: d
                    }
                }, [a, u, s, d]);
            return en().createElement(ux.Provider, {
                value: f
            }, en().createElement("div", {
                ref: t,
                className: n$("foundation-web-accordion", "flex flex-col items-start width-full", u && "[&>*:not(:last-child)]:[border-bottom:1px_solid_var(--color-stroke-default)]", r)
            }, n))
        }),
        uT = (0, et.forwardRef)(function(e, t) {
            var n = e.children,
                r = e.className,
                i = e.isDisabled,
                a = void 0 !== i && i,
                o = e.defaultOpen,
                u = e.isOpen,
                l = e.onOpenChange,
                s = (0, et.useContext)(ux),
                c = eA((0, et.useState)(void 0 !== o && o), 2),
                d = c[0],
                f = c[1],
                h = null != u ? u : d,
                p = oK("fui-a-");
            if (!s) throw Error("AccordionItem must be used within Accordion");
            var m = s.isContained,
                v = s.isDisabled,
                g = (0, et.useCallback)(function(e) {
                    a || v || (void 0 === u && f(e), null == l || l(e))
                }, [a, v, u, l]),
                E = (0, et.useMemo)(function() {
                    return {
                        isOpen: h,
                        setOpen: g,
                        isDisabled: a,
                        triggerId: "".concat(p, "-trigger"),
                        contentId: "".concat(p, "-content")
                    }
                }, [h, g, a, p]);
            return en().createElement(u_.Provider, {
                value: E
            }, en().createElement("div", {
                ref: t,
                "data-contained": m,
                "data-state": h ? "open" : "closed",
                className: n$("foundation-web-accordion-item", "width-full", r)
            }, n))
        }),
        uR = function(e) {
            var t = e.children,
                n = e.className,
                r = (0, et.useContext)(ux),
                i = (0, et.useContext)(u_);
            if (!r) throw Error("AccordionItemTrigger must be used within Accordion");
            if (!i) throw Error("AccordionItemTrigger must be used within AccordionItem");
            var a = r.size,
                o = r.isContained,
                u = r.isDisabled,
                l = i.isOpen,
                s = i.setOpen,
                c = i.isDisabled,
                d = u || c;
            return en().createElement("button", {
                id: i.triggerId,
                type: "button",
                className: n$(n1, "relative flex items-center justify-between gap-small cursor-pointer content-default bg-none stroke-none width-full", uC[a], uw[a], o ? "padding-x-medium" : "padding-x-none", d && ["opacity-[0.5]", "pointer-events-none"], n),
                "aria-expanded": l,
                "aria-controls": i.contentId,
                onClick: function(e) {
                    e.preventDefault(), d || s(!l)
                }
            }, en().createElement(n2, null), en().createElement("div", {
                className: "flex items-center min-width-0 grow-1"
            }, en().createElement("span", {
                className: n$("text-align-x-left", uA[a])
            }, t)), en().createElement("span", {
                className: n$("foundation-web-accordion-chevron shrink-0", uS[a], "icon icon-regular-chevron-large-down", "motion-safe:transition-transform duration-200"),
                style: {
                    transform: l ? "rotate(180deg)" : "rotate(0deg)"
                }
            }))
        },
        uN = function(e) {
            var t = e.children,
                n = e.className,
                r = (0, et.useContext)(ux),
                i = (0, et.useContext)(u_);
            if (!r) throw Error("AccordionItemContent must be used within Accordion");
            if (!i) throw Error("AccordionItemContent must be used within AccordionItem");
            var a = r.size,
                o = i.isOpen ? {} : {
                    inert: "inert"
                };
            return en().createElement("div", eM(eU({
                id: i.contentId,
                role: "region",
                "aria-labelledby": i.triggerId,
                "aria-hidden": !i.isOpen,
                "data-state": i.isOpen ? "open" : "closed",
                "data-size": a.toLowerCase()
            }, o), {
                className: n$("foundation-web-accordion-content grid clip width-full motion-safe:transition-all duration-200 ease-standard-out")
            }), en().createElement("div", {
                className: n$("foundation-web-accordion-content-inner width-full min-height-0 clip padding-top-none padding-bottom-none motion-safe:transition-transform duration-200", !i.isOpen && "pointer-events-none", n)
            }, t))
        },
        uI = "__FN_nvfToKPAOuiV__",
        uD = new RegExp("".concat(uI, "(\\d+)\\|")),
        uB = function(e, t, n, r) {
            var i = eU({}, r),
                a = {};
            null == n || n.forEach(function(e, t) {
                var n = t.toString(),
                    r = "".concat(uI).concat(n, "|"),
                    o = "".concat("__FN_END_nvfToKPAOuiV__").concat(n, "|");
                i[e.opening] = r, i[e.closing] = o, a[n] = {
                    start: r,
                    end: o,
                    render: e.render,
                    used: !1
                }
            });
            var o = e(t, i),
                u = function(e) {
                    var n = [],
                        r = uD.exec(e);
                    if (!r) return [e];
                    r.index > 0 && n.push(e.slice(0, r.index));
                    var i = r[1] && a[r[1]];
                    if (!i) return console.warn("Unexpected malformed segment", t), [];
                    i.used = !0;
                    var o = e.indexOf(i.end);
                    if (-1 === o) return console.warn("Unexpected malformed segment", t), [];
                    var l = e.slice(r.index + r[0].length, o),
                        s = i.render(u(l));
                    Array.isArray(s) ? n.push.apply(n, eP(s)) : n.push(s);
                    var c = e.slice(o + i.end.length);
                    return c.length > 0 && n.push.apply(n, eP(u(c))), n
                },
                l = u(o).filter(function(e) {
                    return "" !== e
                });
            return Object.values(a).some(function(e) {
                return !e.used
            }) ? (console.warn("Unused segments found", t), []) : l.map(function(e, t) {
                return (0, nV.jsx)(et.Fragment, {
                    children: e
                }, t)
            })
        };

    function uO(e) {
        return !!(null == e ? void 0 : e.some(function(e) {
            return "ROBLOX_PLUS" === e.discountType || "BlackbirdSubscription" === e.discountCampaign || "RobloxPlusSubscription" === e.discountCampaign || "RobloxSubscription" === e.discountCampaign
        }))
    }
    var uU = String.fromCodePoint(57346),
        uM = RegExp("".concat(uU, "|\\\\u\\{E002\\}|\\\\uE002"), "gi"),
        uF = function(e) {
            var t = e.text,
                n = e.className,
                r = e.id;
            return (0, nV.jsx)("span", {
                id: r,
                className: n$("inline", n),
                children: function(e) {
                    if (uM.lastIndex = 0, !uM.test(e)) return [e];
                    for (var t = [], n = 0, r = RegExp(uM.source, "gi"), i = r.exec(e); i;) {
                        var a = i.index;
                        a > n && t.push(e.slice(n, a)), t.push((0, nV.jsx)("span", {
                            className: "icon-robux-16x16 inline-block align-text-bottom",
                            "aria-hidden": !0
                        }, "robux-icon-".concat(a))), n = a + i[0].length, i = r.exec(e)
                    }
                    return n < e.length && t.push(e.slice(n)), t
                }(t)
            })
        },
        uL = function(e) {
            var t = e.amount,
                n = Math.abs(t);
            return (0, nV.jsxs)(en().Fragment, {
                children: [t < 0 && (0, nV.jsx)("span", {
                    className: "text-robux",
                    children: "-"
                }), (0, nV.jsx)("span", {
                    className: "icon-robux-16x16"
                }), (0, nV.jsx)("span", {
                    className: "text-robux",
                    children: (0, nH.formatNumber)(n)
                })]
            })
        },
        uk = function(e) {
            var t = e.translate,
                n = e.normalizedDiscount,
                r = e.savingsSummary,
                i = n.savedAmount,
                a = n.originalPrice,
                o = n.totalPrice,
                u = n.discountLines,
                l = eA((0, et.useState)(!1), 2),
                s = l[0],
                c = l[1],
                d = uO(u),
                f = null == r ? void 0 : r.trim(),
                h = [{
                    opening: "amountStart",
                    closing: "amountEnd",
                    render: function() {
                        return (0, nV.jsx)(uL, {
                            amount: i
                        })
                    }
                }],
                p = function(e) {
                    var n;
                    return uO([e]) ? e.localizedAttribution ? (0, nV.jsx)(uF, {
                        text: e.localizedAttribution
                    }) : t("Label.PlusBenefitDiscount", {
                        discountPercent: String(null != (n = e.discountPercent) ? n : 0)
                    }) : (0, nV.jsx)(uF, {
                        text: e.label
                    })
                };
            return (0, nV.jsx)(uP, {
                className: "text-body-medium padding-none stroke-default stroke-thick radius-medium",
                children: (0, nV.jsxs)(uT, {
                    isOpen: s,
                    onOpenChange: c,
                    children: [(0, nV.jsx)(uR, {
                        className: n$("!padding-medium bg-shift-100 width-full flex flex-row items-center justify-between", s && "[border-bottom-left-radius:0] [border-bottom-right-radius:0]"),
                        children: (0, nV.jsxs)("div", {
                            className: "flex flex-row items-center gap-x-small content-emphasis",
                            children: [d && !f && (0, nV.jsx)(n5, {
                                name: "icon-regular-roblox-plus",
                                size: "Medium"
                            }), (0, nV.jsx)("span", {
                                children: f ? (0, nV.jsx)(uF, {
                                    text: f
                                }) : d ? uB(t, "Description.SavingWithPlus", h, {
                                    robuxAmount: (0, nH.formatNumber)(i)
                                }) : t("Description.SavingRobux", {
                                    robuxAmount: (0, nH.formatNumber)(i)
                                })
                            })]
                        })
                    }), (0, nV.jsxs)(uN, {
                        className: "!padding-none",
                        children: [(0, nV.jsxs)("div", {
                            className: "padding-medium padding-bottom-small flex flex-col gap-y-small bg-shift-100 stroke-default stroke-thick",
                            style: {
                                borderTop: "0px",
                                borderLeft: "0px",
                                borderRight: "0px"
                            },
                            children: [(0, nV.jsxs)("div", {
                                className: "flex flex-row items-center justify-between content-default",
                                children: [(0, nV.jsx)("span", {
                                    children: t("Label.Subtotal")
                                }), (0, nV.jsx)("span", {
                                    className: "flex flex-row items-center",
                                    children: (0, nV.jsx)(uL, {
                                        amount: a
                                    })
                                })]
                            }), u.map(function(e, t) {
                                var n;
                                return (0, nV.jsxs)("div", {
                                    className: "flex flex-row items-center justify-between content-default",
                                    children: [(0, nV.jsx)("span", {
                                        children: p(e)
                                    }), (0, nV.jsx)("span", {
                                        className: "flex flex-row items-center",
                                        children: (0, nV.jsx)(uL, {
                                            amount: -e.discountAmount
                                        })
                                    })]
                                }, "".concat(null != (n = e.discountCampaign) ? n : "discount", "-").concat(t))
                            })]
                        }), (0, nV.jsxs)("div", {
                            className: "padding-medium flex flex-row items-center justify-between text-heading-small content-default bg-shift-100",
                            children: [(0, nV.jsx)("span", {
                                children: t("Label.Total")
                            }), (0, nV.jsx)("span", {
                                className: "flex flex-row items-center",
                                children: (0, nV.jsx)(uL, {
                                    amount: o
                                })
                            })]
                        })]
                    })]
                })
            })
        },
        uH = {
            Neutral: "bg-shift-200",
            Standard: "bg-shift-200",
            Contrast: "bg-system-contrast",
            Emphasis: "bg-system-emphasis",
            Success: "bg-[rgb(from_var(--color-system-success)_r_g_b_/_0.2)]",
            Warning: "bg-[rgb(from_var(--color-system-warning)_r_g_b_/_0.2)]",
            Alert: "bg-[rgb(from_var(--color-system-alert)_r_g_b_/_0.2)]",
            OverMediaLight: "bg-[var(--light-mode-over-media-0)]",
            OverMedia: "bg-over-media-0"
        },
        uj = {
            Neutral: "content-emphasis",
            Standard: "content-emphasis",
            Contrast: "content-inverse-emphasis",
            Emphasis: "content-[var(--dark-mode-content-emphasis)]",
            Success: "content-emphasis",
            Warning: "content-emphasis",
            Alert: "content-emphasis",
            OverMediaLight: "content-[var(--light-mode-content-emphasis)]",
            OverMedia: "content-emphasis"
        },
        uG = {
            Neutral: "content-emphasis",
            Standard: "content-emphasis",
            Contrast: "content-inverse-emphasis",
            Emphasis: "content-[var(--dark-mode-content-emphasis)]",
            Success: "content-system-success",
            Warning: "content-system-warning",
            Alert: "content-system-alert",
            OverMediaLight: "content-[var(--light-mode-content-emphasis)]",
            OverMedia: "content-emphasis"
        },
        uW = {
            Neutral: "stroke-none",
            Standard: "stroke-none",
            Contrast: "stroke-none",
            Emphasis: "stroke-none",
            Success: "stroke-none",
            Warning: "stroke-none",
            Alert: "stroke-none",
            OverMediaLight: "stroke-none",
            OverMedia: "stroke-none"
        },
        uV = {
            Small: "height-600",
            XSmall: "height-400"
        },
        uX = {
            Small: "padding-x-small",
            XSmall: "padding-x-xsmall"
        },
        uz = {
            Small: "width-600",
            XSmall: "width-400"
        },
        uK = {
            Small: "text-label-small",
            XSmall: "text-caption-small"
        },
        uY = {
            Small: "padding-y-xsmall",
            XSmall: "padding-y-none"
        },
        uq = {
            Small: "XSmall",
            XSmall: "XSmall"
        },
        uZ = {
            Pill: "radius-circle",
            Box: "radius-small"
        },
        uQ = en().forwardRef(function(e, t) {
            var n = nJ([e, t]),
                r = n[0],
                i = n.slice(1),
                a = r.className,
                o = r.label,
                u = r.variant,
                l = void 0 === u ? "Standard" : u,
                s = r.icon,
                c = r.iconPosition,
                d = void 0 === c ? "Leading" : c,
                f = r.size,
                h = void 0 === f ? "Small" : f,
                p = r.shape,
                m = nQ(r, ["className", "label", "variant", "icon", "iconPosition", "size", "shape"]),
                v = eA(i, 1)[0],
                g = s && !o,
                E = "padding-x-xxsmall";
            s && (E = "Leading" === d ? "padding-right-xxsmall" : "padding-left-xxsmall");
            var y = s && en().createElement(n5, {
                name: s,
                size: uq[h],
                className: uG[l]
            });
            return en().createElement("div", eM(eU({
                ref: v
            }, m), {
                className: n$("foundation-web-badge flex items-center select-none gap-[var(--size-150)]", uZ[void 0 === p ? "Pill" : p], uV[h], g ? [uz[h], "justify-center"] : ["width-[fit-content]", uX[h]], uH[l], uj[l], uW[l], a)
            }), "Leading" === d && y, o && en().createElement("span", {
                className: n$("text-no-wrap text-truncate-split", uK[h], uY[h], E, uj[l])
            }, o), "Trailing" === d && y)
        });
    uQ.displayName = "Badge";
    var uJ = RegExp("\\s*[(\\uFF08]([^)\\uFF09]*)[)\\uFF09]\\s*$", "u");

    function u$(e) {
        if (!(null == e ? void 0 : e.trim())) return null;
        var t = new Date(e);
        if (Number.isNaN(t.getTime()) || t.getTime() <= Date.now()) return null;
        var n = eB(new Date(t.getTime() - 1), {
            month: "short",
            day: "numeric",
            timeZone: "America/Los_Angeles"
        });
        return n.trim() ? n : null
    }
    var u0 = function(e) {
        var t, n, r = e.expirationTimeUtc,
            i = e.translate,
            a = e.id,
            o = (t = function(e) {
                return i("Label.EndsDate", {
                    date: e
                }) || "Ends ".concat(e)
            }, (n = u$(r)) ? t(n) : null);
        return o ? (0, nV.jsx)(uQ, {
            id: a,
            variant: "Neutral",
            size: "Small",
            icon: "icon-regular-clock",
            className: "bg-surface-0 shrink-0",
            label: o,
            "data-testid": "offer-expiration-badge"
        }) : null
    };

    function u1() {
        return en().createElement("span", {
            className: "foundation-web-beak"
        })
    }
    var u2 = function(e) {
        var t, n = window.getComputedStyle(e);
        return (t = Math).max.apply(t, eP([n.borderTopLeftRadius, n.borderTopRightRadius, n.borderBottomRightRadius, n.borderBottomLeftRadius].map(function(e) {
            return Number.parseFloat(e) || 0
        })))
    };

    function u3(e) {
        var t = eA(en().useState(0), 2),
            n = t[0],
            r = t[1],
            i = en().useCallback(function(e) {
                e && r(u2(e))
            }, []);
        return e ? {
            ref: i,
            arrowPadding: n
        } : {}
    }
    var u5 = ["top", "right", "bottom", "left"],
        u4 = Math.min,
        u6 = Math.max,
        u8 = Math.round,
        u9 = Math.floor,
        u7 = function(e) {
            return {
                x: e,
                y: e
            }
        },
        le = {
            left: "right",
            right: "left",
            bottom: "top",
            top: "bottom"
        },
        lt = {
            start: "end",
            end: "start"
        };

    function ln(e, t) {
        return "function" == typeof e ? e(t) : e
    }

    function lr(e) {
        return e.split("-")[0]
    }

    function li(e) {
        return e.split("-")[1]
    }

    function la(e) {
        return "x" === e ? "y" : "x"
    }

    function lo(e) {
        return "y" === e ? "height" : "width"
    }
    var lu = new Set(["top", "bottom"]);

    function ll(e) {
        return lu.has(lr(e)) ? "y" : "x"
    }

    function ls(e) {
        return e.replace(/start|end/g, function(e) {
            return lt[e]
        })
    }
    var lc = ["left", "right"],
        ld = ["right", "left"],
        lf = ["top", "bottom"],
        lh = ["bottom", "top"];

    function lp(e) {
        return e.replace(/left|right|bottom|top/g, function(e) {
            return le[e]
        })
    }

    function lm(e) {
        return "number" != typeof e ? eU({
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

    function lv(e) {
        var t = e.x,
            n = e.y,
            r = e.width,
            i = e.height;
        return {
            width: r,
            height: i,
            top: n,
            left: t,
            right: t + r,
            bottom: n + i,
            x: t,
            y: n
        }
    }

    function lg(e, t, n) {
        var r, i = e.reference,
            a = e.floating,
            o = ll(t),
            u = la(ll(t)),
            l = lo(u),
            s = lr(t),
            c = "y" === o,
            d = i.x + i.width / 2 - a.width / 2,
            f = i.y + i.height / 2 - a.height / 2,
            h = i[l] / 2 - a[l] / 2;
        switch (s) {
            case "top":
                r = {
                    x: d,
                    y: i.y - a.height
                };
                break;
            case "bottom":
                r = {
                    x: d,
                    y: i.y + i.height
                };
                break;
            case "right":
                r = {
                    x: i.x + i.width,
                    y: f
                };
                break;
            case "left":
                r = {
                    x: i.x - a.width,
                    y: f
                };
                break;
            default:
                r = {
                    x: i.x,
                    y: i.y
                }
        }
        switch (li(t)) {
            case "start":
                r[u] -= h * (n && c ? -1 : 1);
                break;
            case "end":
                r[u] += h * (n && c ? -1 : 1)
        }
        return r
    }

    function lE(e, t) {
        return ec(function() {
            var n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R, N, I, D;
            return ev(this, function(B) {
                switch (B.label) {
                    case 0:
                        return void 0 === t && (t = {}), r = e.x, i = e.y, a = e.platform, o = e.rects, u = e.elements, l = e.strategy, d = void 0 === (c = (s = ln(t, e)).boundary) ? "clippingAncestors" : c, h = void 0 === (f = s.rootBoundary) ? "viewport" : f, m = void 0 === (p = s.elementContext) ? "floating" : p, g = void 0 !== (v = s.altBoundary) && v, y = lm(void 0 === (E = s.padding) ? 0 : E), b = "floating" === m ? "reference" : "floating", x = u[g ? b : m], C = a.getClippingRect, w = {}, [4, null == a.isElement ? void 0 : a.isElement(x)];
                    case 1:
                        if (!(null == (n = B.sent()) || n)) return [3, 2];
                        return A = x, [3, 5];
                    case 2:
                        if (S = x.contextElement) return [3, 4];
                        return [4, null == a.getDocumentElement ? void 0 : a.getDocumentElement(u.floating)];
                    case 3:
                        S = B.sent(), B.label = 4;
                    case 4:
                        A = S, B.label = 5;
                    case 5:
                        return [4, C.apply(a, [(w.element = A, w.boundary = d, w.rootBoundary = h, w.strategy = l, w)])];
                    case 6:
                        return _ = lv.apply(void 0, [B.sent()]), P = "floating" === m ? {
                            x: r,
                            y: i,
                            width: o.floating.width,
                            height: o.floating.height
                        } : o.reference, [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(u.floating)];
                    case 7:
                        return T = B.sent(), [4, null == a.isElement ? void 0 : a.isElement(T)];
                    case 8:
                        if (!B.sent()) return [3, 10];
                        return [4, null == a.getScale ? void 0 : a.getScale(T)];
                    case 9:
                        return N = B.sent() || {
                            x: 1,
                            y: 1
                        }, [3, 11];
                    case 10:
                        N = {
                            x: 1,
                            y: 1
                        }, B.label = 11;
                    case 11:
                        if (R = N, !a.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                        return [4, a.convertOffsetParentRelativeRectToViewportRelativeRect({
                            elements: u,
                            rect: P,
                            offsetParent: T,
                            strategy: l
                        })];
                    case 12:
                        return D = B.sent(), [3, 14];
                    case 13:
                        D = P, B.label = 14;
                    case 14:
                        return I = lv.apply(void 0, [D]), [2, {
                            top: (_.top - I.top + y.top) / R.y,
                            bottom: (I.bottom - _.bottom + y.bottom) / R.y,
                            left: (_.left - I.left + y.left) / R.x,
                            right: (I.right - _.right + y.right) / R.x
                        }]
                }
            })
        })()
    }

    function ly(e, t) {
        return {
            top: e.top - t.height,
            right: e.right - t.width,
            bottom: e.bottom - t.height,
            left: e.left - t.width
        }
    }

    function lb(e) {
        return u5.some(function(t) {
            return e[t] >= 0
        })
    }
    var lx = new Set(["left", "top"]);

    function l_() {
        return "u" > typeof window
    }

    function lC(e) {
        return lS(e) ? (e.nodeName || "").toLowerCase() : "#document"
    }

    function lw(e) {
        var t;
        return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
    }

    function lA(e) {
        var t;
        return null == (t = (lS(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
    }

    function lS(e) {
        return !!l_() && (ed(e, Node) || ed(e, lw(e).Node))
    }

    function lP(e) {
        return !!l_() && (ed(e, Element) || ed(e, lw(e).Element))
    }

    function lT(e) {
        return !!l_() && (ed(e, HTMLElement) || ed(e, lw(e).HTMLElement))
    }

    function lR(e) {
        return !(!l_() || "u" < typeof ShadowRoot) && (ed(e, ShadowRoot) || ed(e, lw(e).ShadowRoot))
    }
    var lN = new Set(["inline", "contents"]);

    function lI(e) {
        var t = lG(e),
            n = t.overflow,
            r = t.overflowX,
            i = t.overflowY,
            a = t.display;
        return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !lN.has(a)
    }
    var lD = new Set(["table", "td", "th"]),
        lB = [":popover-open", ":modal"];

    function lO(e) {
        return lB.some(function(t) {
            try {
                return e.matches(t)
            } catch (e) {
                return !1
            }
        })
    }
    var lU = ["transform", "translate", "scale", "rotate", "perspective"],
        lM = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
        lF = ["paint", "layout", "strict", "content"];

    function lL(e) {
        var t = lk(),
            n = lP(e) ? lG(e) : e;
        return lU.some(function(e) {
            return !!n[e] && "none" !== n[e]
        }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || lM.some(function(e) {
            return (n.willChange || "").includes(e)
        }) || lF.some(function(e) {
            return (n.contain || "").includes(e)
        })
    }

    function lk() {
        return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
    }
    var lH = new Set(["html", "body", "#document"]);

    function lj(e) {
        return lH.has(lC(e))
    }

    function lG(e) {
        return lw(e).getComputedStyle(e)
    }

    function lW(e) {
        return lP(e) ? {
            scrollLeft: e.scrollLeft,
            scrollTop: e.scrollTop
        } : {
            scrollLeft: e.scrollX,
            scrollTop: e.scrollY
        }
    }

    function lV(e) {
        if ("html" === lC(e)) return e;
        var t = e.assignedSlot || e.parentNode || lR(e) && e.host || lA(e);
        return lR(t) ? t.host : t
    }

    function lX(e, t, n) {
        void 0 === t && (t = []), void 0 === n && (n = !0);
        var r, i = function e(t) {
                var n = lV(t);
                return lj(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : lT(n) && lI(n) ? n : e(n)
            }(e),
            a = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
            o = lw(i);
        if (a) {
            var u = lz(o);
            return t.concat(o, o.visualViewport || [], lI(i) ? i : [], u && n ? lX(u) : [])
        }
        return t.concat(i, lX(i, [], n))
    }

    function lz(e) {
        return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
    }

    function lK(e) {
        var t = lG(e),
            n = parseFloat(t.width) || 0,
            r = parseFloat(t.height) || 0,
            i = lT(e),
            a = i ? e.offsetWidth : n,
            o = i ? e.offsetHeight : r,
            u = u8(n) !== a || u8(r) !== o;
        return u && (n = a, r = o), {
            width: n,
            height: r,
            $: u
        }
    }

    function lY(e) {
        return lP(e) ? e : e.contextElement
    }

    function lq(e) {
        var t = lY(e);
        if (!lT(t)) return u7(1);
        var n = t.getBoundingClientRect(),
            r = lK(t),
            i = r.width,
            a = r.height,
            o = r.$,
            u = (o ? u8(n.width) : n.width) / i,
            l = (o ? u8(n.height) : n.height) / a;
        return u && Number.isFinite(u) || (u = 1), l && Number.isFinite(l) || (l = 1), {
            x: u,
            y: l
        }
    }
    var lZ = u7(0);

    function lQ(e) {
        var t = lw(e);
        return lk() && t.visualViewport ? {
            x: t.visualViewport.offsetLeft,
            y: t.visualViewport.offsetTop
        } : lZ
    }

    function lJ(e, t, n, r) {
        void 0 === t && (t = !1), void 0 === n && (n = !1);
        var i, a = e.getBoundingClientRect(),
            o = lY(e),
            u = u7(1);
        t && (r ? lP(r) && (u = lq(r)) : u = lq(e));
        var l = (void 0 === (i = n) && (i = !1), r && (!i || r === lw(o)) && i) ? lQ(o) : u7(0),
            s = (a.left + l.x) / u.x,
            c = (a.top + l.y) / u.y,
            d = a.width / u.x,
            f = a.height / u.y;
        if (o)
            for (var h = lw(o), p = r && lP(r) ? lw(r) : r, m = h, v = lz(m); v && r && p !== m;) {
                var g = lq(v),
                    E = v.getBoundingClientRect(),
                    y = lG(v),
                    b = E.left + (v.clientLeft + parseFloat(y.paddingLeft)) * g.x,
                    x = E.top + (v.clientTop + parseFloat(y.paddingTop)) * g.y;
                s *= g.x, c *= g.y, d *= g.x, f *= g.y, s += b, c += x, v = lz(m = lw(v))
            }
        return lv({
            width: d,
            height: f,
            x: s,
            y: c
        })
    }

    function l$(e, t) {
        var n = lW(e).scrollLeft;
        return t ? t.left + n : lJ(lA(e)).left + n
    }

    function l0(e, t) {
        var n = e.getBoundingClientRect();
        return {
            x: n.left + t.scrollLeft - l$(e, n),
            y: n.top + t.scrollTop
        }
    }
    var l1 = new Set(["absolute", "fixed"]);

    function l2(e, t, n) {
        if ("viewport" === t) r = function(e, t) {
            var n = lw(e),
                r = lA(e),
                i = n.visualViewport,
                a = r.clientWidth,
                o = r.clientHeight,
                u = 0,
                l = 0;
            if (i) {
                a = i.width, o = i.height;
                var s = lk();
                (!s || s && "fixed" === t) && (u = i.offsetLeft, l = i.offsetTop)
            }
            var c = l$(r);
            if (c <= 0) {
                var d = r.ownerDocument,
                    f = d.body,
                    h = getComputedStyle(f),
                    p = "CSS1Compat" === d.compatMode && parseFloat(h.marginLeft) + parseFloat(h.marginRight) || 0,
                    m = Math.abs(r.clientWidth - f.clientWidth - p);
                m <= 25 && (a -= m)
            } else c <= 25 && (a += c);
            return {
                width: a,
                height: o,
                x: u,
                y: l
            }
        }(e, n);
        else if ("document" === t) i = lA(e), a = lA(i), o = lW(i), u = i.ownerDocument.body, l = u6(a.scrollWidth, a.clientWidth, u.scrollWidth, u.clientWidth), s = u6(a.scrollHeight, a.clientHeight, u.scrollHeight, u.clientHeight), c = -o.scrollLeft + l$(i), d = -o.scrollTop, "rtl" === lG(u).direction && (c += u6(a.clientWidth, u.clientWidth) - l), r = {
            width: l,
            height: s,
            x: c,
            y: d
        };
        else if (lP(t)) h = (f = lJ(t, !0, "fixed" === n)).top + t.clientTop, p = f.left + t.clientLeft, m = lT(t) ? lq(t) : u7(1), r = {
            width: t.clientWidth * m.x,
            height: t.clientHeight * m.y,
            x: p * m.x,
            y: h * m.y
        };
        else {
            var r, i, a, o, u, l, s, c, d, f, h, p, m, v = lQ(e);
            r = {
                x: t.x - v.x,
                y: t.y - v.y,
                width: t.width,
                height: t.height
            }
        }
        return lv(r)
    }

    function l3(e, t, n) {
        var r = lT(t),
            i = lA(t),
            a = "fixed" === n,
            o = lJ(e, !0, a, t),
            u = {
                scrollLeft: 0,
                scrollTop: 0
            },
            l = u7(0);
        if (r || !r && !a)
            if (("body" !== lC(t) || lI(i)) && (u = lW(t)), r) {
                var s = lJ(t, !0, a, t);
                l.x = s.x + t.clientLeft, l.y = s.y + t.clientTop
            } else i && (l.x = l$(i));
        a && !r && i && (l.x = l$(i));
        var c = !i || r || a ? u7(0) : l0(i, u);
        return {
            x: o.left + u.scrollLeft - l.x - c.x,
            y: o.top + u.scrollTop - l.y - c.y,
            width: o.width,
            height: o.height
        }
    }

    function l5(e) {
        return "static" === lG(e).position
    }

    function l4(e, t) {
        if (!lT(e) || "fixed" === lG(e).position) return null;
        if (t) return t(e);
        var n = e.offsetParent;
        return lA(e) === n && (n = n.ownerDocument.body), n
    }

    function l6(e, t) {
        var n, r = lw(e);
        if (lO(e)) return r;
        if (!lT(e)) {
            for (var i = lV(e); i && !lj(i);) {
                if (lP(i) && !l5(i)) return i;
                i = lV(i)
            }
            return r
        }
        for (var a = l4(e, t); a && (n = a, lD.has(lC(n))) && l5(a);) a = l4(a, t);
        return a && lj(a) && l5(a) && !lL(a) ? r : a || function(e) {
            for (var t = lV(e); lT(t) && !lj(t);) {
                if (lL(t)) return t;
                if (lO(t)) break;
                t = lV(t)
            }
            return null
        }(e) || r
    }
    var l8 = {
        convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
            var t = e.elements,
                n = e.rect,
                r = e.offsetParent,
                i = "fixed" === e.strategy,
                a = lA(r),
                o = !!t && lO(t.floating);
            if (r === a || o && i) return n;
            var u = {
                    scrollLeft: 0,
                    scrollTop: 0
                },
                l = u7(1),
                s = u7(0),
                c = lT(r);
            if ((c || !c && !i) && (("body" !== lC(r) || lI(a)) && (u = lW(r)), lT(r))) {
                var d = lJ(r);
                l = lq(r), s.x = d.x + r.clientLeft, s.y = d.y + r.clientTop
            }
            var f = !a || c || i ? u7(0) : l0(a, u);
            return {
                width: n.width * l.x,
                height: n.height * l.y,
                x: n.x * l.x - u.scrollLeft * l.x + s.x + f.x,
                y: n.y * l.y - u.scrollTop * l.y + s.y + f.y
            }
        },
        getDocumentElement: lA,
        getClippingRect: function(e) {
            var t = e.element,
                n = e.boundary,
                r = e.rootBoundary,
                i = e.strategy,
                a = eP("clippingAncestors" === n ? lO(t) ? [] : function(e, t) {
                    var n = t.get(e);
                    if (n) return n;
                    for (var r = lX(e, [], !1).filter(function(e) {
                            return lP(e) && "body" !== lC(e)
                        }), i = null, a = "fixed" === lG(e).position, o = a ? lV(e) : e; lP(o) && !lj(o);) {
                        var u = lG(o),
                            l = lL(o);
                        l || "fixed" !== u.position || (i = null), (a ? !l && !i : !l && "static" === u.position && !!i && l1.has(i.position) || lI(o) && !l && function e(t, n) {
                            var r = lV(t);
                            return !(r === n || !lP(r) || lj(r)) && ("fixed" === lG(r).position || e(r, n))
                        }(e, o)) ? r = r.filter(function(e) {
                            return e !== o
                        }) : i = u, o = lV(o)
                    }
                    return t.set(e, r), r
                }(t, this._c) : [].concat(n)).concat([r]),
                o = a[0],
                u = a.reduce(function(e, n) {
                    var r = l2(t, n, i);
                    return e.top = u6(r.top, e.top), e.right = u4(r.right, e.right), e.bottom = u4(r.bottom, e.bottom), e.left = u6(r.left, e.left), e
                }, l2(t, o, i));
            return {
                width: u.right - u.left,
                height: u.bottom - u.top,
                x: u.left,
                y: u.top
            }
        },
        getOffsetParent: l6,
        getElementRects: function(e) {
            return ec(function() {
                var t, n, r, i;
                return ev(this, function(a) {
                    switch (a.label) {
                        case 0:
                            return t = this.getOffsetParent || l6, [4, (0, this.getDimensions)(e.floating)];
                        case 1:
                            return n = a.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                        case 2:
                            return [2, (r.reference = l3.apply(void 0, i.concat([a.sent(), e.strategy])), r.floating = {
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
            var t = lK(e);
            return {
                width: t.width,
                height: t.height
            }
        },
        getScale: lq,
        isElement: lP,
        isRTL: function(e) {
            return "rtl" === lG(e).direction
        }
    };

    function l9(e, t) {
        return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
    }

    function l7(e, t, n, r) {
        void 0 === r && (r = {});
        var i, a = r.ancestorScroll,
            o = void 0 === a || a,
            u = r.ancestorResize,
            l = void 0 === u || u,
            s = r.elementResize,
            c = void 0 === s ? "function" == typeof ResizeObserver : s,
            d = r.layoutShift,
            f = void 0 === d ? "function" == typeof IntersectionObserver : d,
            h = r.animationFrame,
            p = void 0 !== h && h,
            m = lY(e),
            v = o || l ? eP(m ? lX(m) : []).concat(eP(lX(t))) : [];
        v.forEach(function(e) {
            o && e.addEventListener("scroll", n, {
                passive: !0
            }), l && e.addEventListener("resize", n)
        });
        var g = m && f ? function(e, t) {
                var n, r = null,
                    i = lA(e);

                function a() {
                    var e;
                    clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                }
                return ! function o(u, l) {
                    void 0 === u && (u = !1), void 0 === l && (l = 1), a();
                    var s = e.getBoundingClientRect(),
                        c = s.left,
                        d = s.top,
                        f = s.width,
                        h = s.height;
                    if (u || t(), f && h) {
                        var p = {
                                rootMargin: -u9(d) + "px " + -u9(i.clientWidth - (c + f)) + "px " + -u9(i.clientHeight - (d + h)) + "px " + -u9(c) + "px",
                                threshold: u6(0, u4(1, l)) || 1
                            },
                            m = !0;
                        try {
                            r = new IntersectionObserver(v, eM(eU({}, p), {
                                root: i.ownerDocument
                            }))
                        } catch (e) {
                            r = new IntersectionObserver(v, p)
                        }
                        r.observe(e)
                    }

                    function v(t) {
                        var r = t[0].intersectionRatio;
                        if (r !== l) {
                            if (!m) return o();
                            r ? o(!1, r) : n = setTimeout(function() {
                                o(!1, 1e-7)
                            }, 1e3)
                        }
                        1 !== r || l9(s, e.getBoundingClientRect()) || o(), m = !1
                    }
                }(!0), a
            }(m, n) : null,
            E = -1,
            y = null;
        c && (y = new ResizeObserver(function(e) {
            var r = eA(e, 1)[0];
            r && r.target === m && y && (y.unobserve(t), cancelAnimationFrame(E), E = requestAnimationFrame(function() {
                var e;
                null == (e = y) || e.observe(t)
            })), n()
        }), m && !p && y.observe(m), y.observe(t));
        var b = p ? lJ(e) : null;
        return p && function t() {
                var r = lJ(e);
                b && !l9(b, r) && n(), b = r, i = requestAnimationFrame(t)
            }(), n(),
            function() {
                var e;
                v.forEach(function(e) {
                    o && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                }), null == g || g(), null == (e = y) || e.disconnect(), y = null, p && cancelAnimationFrame(i)
            }
    }
    var se = function(e) {
            return {
                name: "arrow",
                options: e,
                fn: function(t) {
                    return ec(function() {
                        var n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R, N, I, D, B, O, U, M, F, L;
                        return ev(this, function(k) {
                            switch (k.label) {
                                case 0:
                                    if (n = t.x, r = t.y, i = t.placement, a = t.rects, o = t.platform, u = t.elements, l = t.middlewareData, c = (s = ln(e, t) || {}).element, f = void 0 === (d = s.padding) ? 0 : d, null == c) return [2, {}];
                                    return h = lm(f), p = {
                                        x: n,
                                        y: r
                                    }, v = lo(m = la(ll(i))), [4, o.getDimensions(c)];
                                case 1:
                                    return g = k.sent(), y = (E = "y" === m) ? "top" : "left", b = E ? "bottom" : "right", x = E ? "clientHeight" : "clientWidth", _ = a.reference[v] + a.reference[m] - p[m] - a.floating[v], C = p[m] - a.reference[m], [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(c)];
                                case 2:
                                    if (S = !(A = (w = k.sent()) ? w[x] : 0)) return [3, 4];
                                    return [4, null == o.isElement ? void 0 : o.isElement(w)];
                                case 3:
                                    S = !k.sent(), k.label = 4;
                                case 4:
                                    return S && (A = u.floating[x] || a.floating[v]), P = _ / 2 - C / 2, T = A / 2 - g[v] / 2 - 1, R = u4(h[y], T), N = u4(h[b], T), I = R, D = A - g[v] - N, O = u6(I, u4(B = A / 2 - g[v] / 2 + P, D)), M = (U = !l.arrow && null != li(i) && B !== O && a.reference[v] / 2 - (B < I ? R : N) - g[v] / 2 < 0) ? B < I ? B - I : B - D : 0, [2, (em(L = {}, m, p[m] + M), em(L, "data", eU((em(F = {}, m, O), em(F, "centerOffset", B - O - M), F), U && {
                                        alignmentOffset: M
                                    })), em(L, "reset", U), L)]
                            }
                        })
                    })()
                }
            }
        },
        st = function(e, t, n) {
            var r, i = new Map,
                a = eU({
                    platform: l8
                }, n),
                o = eM(eU({}, a.platform), {
                    _c: i
                });
            return r = eM(eU({}, a), {
                platform: o
            }), ec(function() {
                var n, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T;
                return ev(this, function(R) {
                    switch (R.label) {
                        case 0:
                            return i = void 0 === (n = r.placement) ? "bottom" : n, o = void 0 === (a = r.strategy) ? "absolute" : a, l = void 0 === (u = r.middleware) ? [] : u, s = r.platform, c = l.filter(Boolean), [4, null == s.isRTL ? void 0 : s.isRTL(t)];
                        case 1:
                            return d = R.sent(), [4, s.getElementRects({
                                reference: e,
                                floating: t,
                                strategy: o
                            })];
                        case 2:
                            p = (h = lg(f = R.sent(), i, d)).x, m = h.y, v = i, g = {}, E = 0, y = 0, R.label = 3;
                        case 3:
                            if (!(y < c.length)) return [3, 11];
                            return x = (b = c[y]).name, [4, (0, b.fn)({
                                x: p,
                                y: m,
                                initialPlacement: i,
                                placement: v,
                                strategy: o,
                                middlewareData: g,
                                rects: f,
                                platform: s,
                                elements: {
                                    reference: e,
                                    floating: t
                                }
                            })];
                        case 4:
                            if (C = (_ = R.sent()).x, w = _.y, A = _.data, S = _.reset, p = null != C ? C : p, m = null != w ? w : m, g = eM(eU({}, g), em({}, x, eU({}, g[x], A))), !(S && E <= 50)) return [3, 10];
                            if (E++, (void 0 === S ? "undefined" : tn(S)) !== "object") return [3, 9];
                            if (S.placement && (v = S.placement), !S.rects) return [3, 8];
                            if (!0 !== S.rects) return [3, 6];
                            return [4, s.getElementRects({
                                reference: e,
                                floating: t,
                                strategy: o
                            })];
                        case 5:
                            return P = R.sent(), [3, 7];
                        case 6:
                            P = S.rects, R.label = 7;
                        case 7:
                            f = P, R.label = 8;
                        case 8:
                            p = (T = lg(f, v, d)).x, m = T.y, R.label = 9;
                        case 9:
                            y = -1, R.label = 10;
                        case 10:
                            return y++, [3, 3];
                        case 11:
                            return [2, {
                                x: p,
                                y: m,
                                placement: v,
                                strategy: o,
                                middlewareData: g
                            }]
                    }
                })
            })()
        },
        sn = "u" > typeof document ? et.useLayoutEffect : function() {};

    function sr(e, t) {
        if (e === t) return !0;
        if ((void 0 === e ? "undefined" : tn(e)) !== (void 0 === t ? "undefined" : tn(t))) return !1;
        if ("function" == typeof e && e.toString() === t.toString()) return !0;
        if (e && t && (void 0 === e ? "undefined" : tn(e)) === "object") {
            if (Array.isArray(e)) {
                if ((n = e.length) !== t.length) return !1;
                for (r = n; 0 != r--;)
                    if (!sr(e[r], t[r])) return !1;
                return !0
            }
            if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
            for (r = n; 0 != r--;)
                if (!({}).hasOwnProperty.call(t, i[r])) return !1;
            for (r = n; 0 != r--;) {
                var n, r, i, a = i[r];
                if (("_owner" !== a || !e.$$typeof) && !sr(e[a], t[a])) return !1
            }
            return !0
        }
        return e != e && t != t
    }

    function si(e) {
        return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
    }

    function sa(e, t) {
        var n = si(e);
        return Math.round(t * n) / n
    }

    function so(e) {
        var t = et.useRef(e);
        return sn(function() {
            t.current = e
        }), t
    }

    function su(e) {
        void 0 === e && (e = {});
        var t = e.placement,
            n = void 0 === t ? "bottom" : t,
            r = e.strategy,
            i = void 0 === r ? "absolute" : r,
            a = e.middleware,
            o = void 0 === a ? [] : a,
            u = e.platform,
            l = e.elements,
            s = void 0 === l ? {} : l,
            c = s.reference,
            d = s.floating,
            f = e.transform,
            h = void 0 === f || f,
            p = e.whileElementsMounted,
            m = e.open,
            v = eA(et.useState({
                x: 0,
                y: 0,
                strategy: i,
                placement: n,
                middlewareData: {},
                isPositioned: !1
            }), 2),
            g = v[0],
            E = v[1],
            y = eA(et.useState(o), 2),
            b = y[0],
            x = y[1];
        sr(b, o) || x(o);
        var _ = eA(et.useState(null), 2),
            C = _[0],
            w = _[1],
            A = eA(et.useState(null), 2),
            S = A[0],
            P = A[1],
            T = et.useCallback(function(e) {
                e !== D.current && (D.current = e, w(e))
            }, []),
            R = et.useCallback(function(e) {
                e !== B.current && (B.current = e, P(e))
            }, []),
            N = c || C,
            I = d || S,
            D = et.useRef(null),
            B = et.useRef(null),
            O = et.useRef(g),
            U = null != p,
            M = so(p),
            F = so(u),
            L = so(m),
            k = et.useCallback(function() {
                if (D.current && B.current) {
                    var e = {
                        placement: n,
                        strategy: i,
                        middleware: b
                    };
                    F.current && (e.platform = F.current), st(D.current, B.current, e).then(function(e) {
                        var t = eM(eU({}, e), {
                            isPositioned: !1 !== L.current
                        });
                        H.current && !sr(O.current, t) && (O.current = t, er.flushSync(function() {
                            E(t)
                        }))
                    })
                }
            }, [b, n, i, F, L]);
        sn(function() {
            !1 === m && O.current.isPositioned && (O.current.isPositioned = !1, E(function(e) {
                return eM(eU({}, e), {
                    isPositioned: !1
                })
            }))
        }, [m]);
        var H = et.useRef(!1);
        sn(function() {
            return H.current = !0,
                function() {
                    H.current = !1
                }
        }, []), sn(function() {
            if (N && (D.current = N), I && (B.current = I), N && I) {
                if (M.current) return M.current(N, I, k);
                k()
            }
        }, [N, I, k, M, U]);
        var j = et.useMemo(function() {
                return {
                    reference: D,
                    floating: B,
                    setReference: T,
                    setFloating: R
                }
            }, [T, R]),
            G = et.useMemo(function() {
                return {
                    reference: N,
                    floating: I
                }
            }, [N, I]),
            W = et.useMemo(function() {
                var e = {
                    position: i,
                    left: 0,
                    top: 0
                };
                if (!G.floating) return e;
                var t = sa(G.floating, g.x),
                    n = sa(G.floating, g.y);
                return h ? eU(eM(eU({}, e), {
                    transform: "translate(" + t + "px, " + n + "px)"
                }), si(G.floating) >= 1.5 && {
                    willChange: "transform"
                }) : {
                    position: i,
                    left: t,
                    top: n
                }
            }, [i, h, G.floating, g.x, g.y]);
        return et.useMemo(function() {
            return eM(eU({}, g), {
                update: k,
                refs: j,
                elements: G,
                floatingStyles: W
            })
        }, [g, k, j, G, W])
    }
    var sl = function(e, t) {
            var n;
            return eM(eU({}, (void 0 === (n = e) && (n = 0), {
                name: "offset",
                options: n,
                fn: function(e) {
                    return ec(function() {
                        var t, r, i, a, o, u, l;
                        return ev(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    var c;
                                    return i = e.x, a = e.y, o = e.placement, u = e.middlewareData, [4, (c = n, ec(function() {
                                        var t, n, r, i, a, o, u, l, s, d, f, h, p, m;
                                        return ev(this, function(v) {
                                            switch (v.label) {
                                                case 0:
                                                    return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                case 1:
                                                    return i = v.sent(), a = lr(t), o = li(t), u = "y" === ll(t), l = lx.has(a) ? -1 : 1, s = i && u ? -1 : 1, h = (f = "number" == typeof(d = ln(c, e)) ? {
                                                        mainAxis: d,
                                                        crossAxis: 0,
                                                        alignmentAxis: null
                                                    } : {
                                                        mainAxis: d.mainAxis || 0,
                                                        crossAxis: d.crossAxis || 0,
                                                        alignmentAxis: d.alignmentAxis
                                                    }).mainAxis, p = f.crossAxis, m = f.alignmentAxis, o && "number" == typeof m && (p = "end" === o ? -1 * m : m), [2, u ? {
                                                        x: p * s,
                                                        y: h * l
                                                    } : {
                                                        x: h * l,
                                                        y: p * s
                                                    }]
                                            }
                                        })
                                    })())];
                                case 1:
                                    if (l = s.sent(), o === (null == (t = u.offset) ? void 0 : t.placement) && null != (r = u.arrow) && r.alignmentOffset) return [2, {}];
                                    return [2, {
                                        x: i + l.x,
                                        y: a + l.y,
                                        data: eM(eU({}, l), {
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
        ss = function(e, t) {
            var n;
            return eM(eU({}, (void 0 === (n = e) && (n = {}), {
                name: "shift",
                options: n,
                fn: function(e) {
                    return ec(function() {
                        var t, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R;
                        return ev(this, function(N) {
                            switch (N.label) {
                                case 0:
                                    return t = e.x, r = e.y, i = e.placement, u = void 0 === (o = (a = ln(n, e)).mainAxis) || o, s = void 0 !== (l = a.crossAxis) && l, d = void 0 === (c = a.limiter) ? {
                                        fn: function(e) {
                                            return {
                                                x: e.x,
                                                y: e.y
                                            }
                                        }
                                    } : c, f = nQ(a, ["mainAxis", "crossAxis", "limiter"]), h = {
                                        x: t,
                                        y: r
                                    }, [4, lE(e, f)];
                                case 1:
                                    return p = N.sent(), g = h[v = la(m = ll(lr(i)))], E = h[m], u && (y = "y" === v ? "top" : "left", b = "y" === v ? "bottom" : "right", x = g + p[y], _ = g - p[b], g = u6(x, u4(g, _))), s && (C = "y" === m ? "top" : "left", w = "y" === m ? "bottom" : "right", A = E + p[C], S = E - p[w], E = u6(A, u4(E, S))), T = d.fn(eM(eU({}, e), (em(P = {}, v, g), em(P, m, E), P))), [2, eM(eU({}, T), {
                                        data: {
                                            x: T.x - t,
                                            y: T.y - r,
                                            enabled: (em(R = {}, v, u), em(R, m, s), R)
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
        sc = function(e, t) {
            var n;
            return eM(eU({}, (void 0 === (n = e) && (n = {}), {
                options: n,
                fn: function(e) {
                    var t, r = e.x,
                        i = e.y,
                        a = e.placement,
                        o = e.rects,
                        u = e.middlewareData,
                        l = ln(n, e),
                        s = l.offset,
                        c = l.mainAxis,
                        d = l.crossAxis,
                        f = {
                            x: r,
                            y: i
                        },
                        h = ll(a),
                        p = la(h),
                        m = f[p],
                        v = f[h],
                        g = ln(void 0 === s ? 0 : s, e),
                        E = "number" == typeof g ? {
                            mainAxis: g,
                            crossAxis: 0
                        } : eU({
                            mainAxis: 0,
                            crossAxis: 0
                        }, g);
                    if (void 0 === c || c) {
                        var y = "y" === p ? "height" : "width",
                            b = o.reference[p] - o.floating[y] + E.mainAxis,
                            x = o.reference[p] + o.reference[y] - E.mainAxis;
                        m < b ? m = b : m > x && (m = x)
                    }
                    if (void 0 === d || d) {
                        var _, C, w = "y" === p ? "width" : "height",
                            A = lx.has(lr(a)),
                            S = o.reference[h] - o.floating[w] + (A && (null == (_ = u.offset) ? void 0 : _[h]) || 0) + (A ? 0 : E.crossAxis),
                            P = o.reference[h] + o.reference[w] + (A ? 0 : (null == (C = u.offset) ? void 0 : C[h]) || 0) - (A ? E.crossAxis : 0);
                        v < S ? v = S : v > P && (v = P)
                    }
                    return em(t = {}, p, m), em(t, h, v), t
                }
            })), {
                options: [e, t]
            })
        },
        sd = function(e, t) {
            var n;
            return eM(eU({}, (void 0 === (n = e) && (n = {}), {
                name: "flip",
                options: n,
                fn: function(e) {
                    return ec(function() {
                        var t, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R, N, I, D, B, O, U, M, F, L, k, H, j;
                        return ev(this, function(G) {
                            var W, V, X, z, K, Y, q, Z, Q, J, $, ee, et, en, er;
                            switch (G.label) {
                                case 0:
                                    if (i = e.placement, a = e.middlewareData, o = e.rects, u = e.initialPlacement, l = e.platform, s = e.elements, f = void 0 === (d = (c = ln(n, e)).mainAxis) || d, p = void 0 === (h = c.crossAxis) || h, m = c.fallbackPlacements, g = void 0 === (v = c.fallbackStrategy) ? "bestFit" : v, y = void 0 === (E = c.fallbackAxisSideDirection) ? "none" : E, x = void 0 === (b = c.flipAlignment) || b, _ = nQ(c, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = a.arrow) && t.alignmentOffset) return [2, {}];
                                    return C = lr(i), w = ll(u), A = lr(u) === u, [4, null == l.isRTL ? void 0 : l.isRTL(s.floating)];
                                case 1:
                                    return S = G.sent(), P = m || (A || !x ? [lp(u)] : (V = lp(W = u), [ls(W), V, ls(V)])), T = "none" !== y, !m && T && (R = P).push.apply(R, eP((X = u, z = x, K = y, Y = S, q = li(X), Z = function(e, t, n) {
                                        switch (e) {
                                            case "top":
                                            case "bottom":
                                                if (n) return t ? ld : lc;
                                                return t ? lc : ld;
                                            case "left":
                                            case "right":
                                                return t ? lf : lh;
                                            default:
                                                return []
                                        }
                                    }(lr(X), "start" === K, Y), q && (Z = Z.map(function(e) {
                                        return e + "-" + q
                                    }), z && (Z = Z.concat(Z.map(ls)))), Z))), N = [u].concat(eP(P)), [4, lE(e, _)];
                                case 2:
                                    if (I = G.sent(), D = [], B = (null == (r = a.flip) ? void 0 : r.overflows) || [], f && D.push(I[C]), p && (Q = i, J = o, void 0 === ($ = S) && ($ = !1), ee = li(Q), en = lo(et = la(ll(Q))), er = "x" === et ? ee === ($ ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", J.reference[en] > J.floating[en] && (er = lp(er)), O = [er, lp(er)], D.push(I[O[0]], I[O[1]])), B = eP(B).concat([{
                                            placement: i,
                                            overflows: D
                                        }]), !D.every(function(e) {
                                            return e <= 0
                                        })) {
                                        if ((L = N[F = ((null == (U = a.flip) ? void 0 : U.index) || 0) + 1]) && ("alignment" !== p || w === ll(L) || B.every(function(e) {
                                                return ll(e.placement) !== w || e.overflows[0] > 0
                                            }))) return [2, {
                                            data: {
                                                index: F,
                                                overflows: B
                                            },
                                            reset: {
                                                placement: L
                                            }
                                        }];
                                        if (!(k = null == (M = B.filter(function(e) {
                                                return e.overflows[0] <= 0
                                            }).sort(function(e, t) {
                                                return e.overflows[1] - t.overflows[1]
                                            })[0]) ? void 0 : M.placement)) switch (g) {
                                            case "bestFit":
                                                (j = null == (H = B.filter(function(e) {
                                                    if (T) {
                                                        var t = ll(e.placement);
                                                        return t === w || "y" === t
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
                                                })[0]) ? void 0 : H[0]) && (k = j);
                                                break;
                                            case "initialPlacement":
                                                k = u
                                        }
                                        if (i !== k) return [2, {
                                            reset: {
                                                placement: k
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
        sf = function(e, t) {
            var n;
            return eM(eU({}, (void 0 === (n = e) && (n = {}), {
                name: "size",
                options: n,
                fn: function(e) {
                    return ec(function() {
                        var t, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R, N, I;
                        return ev(this, function(D) {
                            switch (D.label) {
                                case 0:
                                    return i = e.placement, a = e.rects, o = e.platform, u = e.elements, c = void 0 === (s = (l = ln(n, e)).apply) ? function() {} : s, [4, lE(e, nQ(l, ["apply"]))];
                                case 1:
                                    if (d = D.sent(), f = lr(i), h = li(i), p = "y" === ll(i), v = (m = a.floating).width, g = m.height, "top" !== f && "bottom" !== f) return [3, 3];
                                    return E = f, [4, null == o.isRTL ? void 0 : o.isRTL(u.floating)];
                                case 2:
                                    return y = h === (D.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                case 3:
                                    y = f, E = "end" === h ? "top" : "bottom", D.label = 4;
                                case 4:
                                    return b = g - d.top - d.bottom, x = v - d.left - d.right, _ = u4(g - d[E], b), C = u4(v - d[y], x), w = !e.middlewareData.shift, A = _, S = C, null != (t = e.middlewareData.shift) && t.enabled.x && (S = x), null != (r = e.middlewareData.shift) && r.enabled.y && (A = b), w && !h && (P = u6(d.left, 0), T = u6(d.right, 0), R = u6(d.top, 0), N = u6(d.bottom, 0), p ? S = v - 2 * (0 !== P || 0 !== T ? P + T : u6(d.left, d.right)) : A = g - 2 * (0 !== R || 0 !== N ? R + N : u6(d.top, d.bottom))), [4, c(eM(eU({}, e), {
                                        availableWidth: S,
                                        availableHeight: A
                                    }))];
                                case 5:
                                    return D.sent(), [4, o.getDimensions(u.floating)];
                                case 6:
                                    if (I = D.sent(), v !== I.width || g !== I.height) return [2, {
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
        sh = function(e, t) {
            var n;
            return eM(eU({}, (void 0 === (n = e) && (n = {}), {
                name: "hide",
                options: n,
                fn: function(e) {
                    return ec(function() {
                        var t, r, i, a, o, u, l;
                        return ev(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    switch (t = e.rects, a = void 0 === (i = (r = ln(n, e)).strategy) ? "referenceHidden" : i, o = nQ(r, ["strategy"]), a) {
                                        case "referenceHidden":
                                            return [3, 1];
                                        case "escaped":
                                            return [3, 3]
                                    }
                                    return [3, 5];
                                case 1:
                                    return [4, lE(e, eM(eU({}, o), {
                                        elementContext: "reference"
                                    }))];
                                case 2:
                                    return [2, {
                                        data: {
                                            referenceHiddenOffsets: u = ly(s.sent(), t.reference),
                                            referenceHidden: lb(u)
                                        }
                                    }];
                                case 3:
                                    return [4, lE(e, eM(eU({}, o), {
                                        altBoundary: !0
                                    }))];
                                case 4:
                                    return [2, {
                                        data: {
                                            escapedOffsets: l = ly(s.sent(), t.floating),
                                            escaped: lb(l)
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
        sp = function(e, t) {
            return eM(eU({}, {
                name: "arrow",
                options: e,
                fn: function(t) {
                    var n = "function" == typeof e ? e(t) : e,
                        r = n.element,
                        i = n.padding;
                    return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? se({
                        element: r.current,
                        padding: i
                    }).fn(t) : {} : r ? se({
                        element: r,
                        padding: i
                    }).fn(t) : {}
                }
            }), {
                options: [e, t]
            })
        },
        sm = et.forwardRef(function(e, t) {
            var n = e.children,
                r = e.width,
                i = e.height,
                a = nQ(e, ["children", "width", "height"]);
            return (0, nV.jsx)(rm.svg, eM(eU({}, a), {
                ref: t,
                width: void 0 === r ? 10 : r,
                height: void 0 === i ? 5 : i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? n : (0, nV.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            }))
        });
    sm.displayName = "Arrow";
    var sv = "Popper",
        sg = eA(rn(sv), 2),
        sE = sg[0],
        sy = sg[1],
        sb = eA(sE(sv), 2),
        sx = sb[0],
        s_ = sb[1],
        sC = function(e) {
            var t = e.__scopePopper,
                n = e.children,
                r = eA(et.useState(null), 2),
                i = r[0],
                a = r[1];
            return (0, nV.jsx)(sx, {
                scope: t,
                anchor: i,
                onAnchorChange: a,
                children: n
            })
        };
    sC.displayName = sv;
    var sw = "PopperAnchor",
        sA = et.forwardRef(function(e, t) {
            var n = e.__scopePopper,
                r = e.virtualRef,
                i = nQ(e, ["__scopePopper", "virtualRef"]),
                a = s_(sw, n),
                o = et.useRef(null),
                u = rt(t, o);
            return et.useEffect(function() {
                a.onAnchorChange((null == r ? void 0 : r.current) || o.current)
            }), r ? null : (0, nV.jsx)(rm.div, eM(eU({}, i), {
                ref: u
            }))
        });
    sA.displayName = sw;
    var sS = "PopperContent",
        sP = eA(sE(sS), 2),
        sT = sP[0],
        sR = sP[1],
        sN = et.forwardRef(function(e, t) {
            var n, r, i, a, o, u, l, s, c = e.__scopePopper,
                d = e.side,
                f = e.sideOffset,
                h = e.align,
                p = void 0 === h ? "center" : h,
                m = e.alignOffset,
                v = e.arrowPadding,
                g = e.avoidCollisions,
                E = void 0 === g || g,
                y = e.collisionBoundary,
                b = void 0 === y ? [] : y,
                x = e.collisionPadding,
                _ = void 0 === x ? 0 : x,
                C = e.sticky,
                w = e.hideWhenDetached,
                A = e.updatePositionStrategy,
                S = void 0 === A ? "optimized" : A,
                P = e.onPlaced,
                T = nQ(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                R = s_(sS, c),
                N = eA(et.useState(null), 2),
                I = N[0],
                D = N[1],
                B = rt(t, function(e) {
                    return D(e)
                }),
                O = eA(et.useState(null), 2),
                U = O[0],
                M = O[1],
                F = o$(U),
                L = null != (n = null == F ? void 0 : F.width) ? n : 0,
                k = null != (r = null == F ? void 0 : F.height) ? r : 0,
                H = "number" == typeof _ ? _ : eU({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, _),
                j = Array.isArray(b) ? b : [b],
                G = j.length > 0,
                W = {
                    padding: H,
                    boundary: j.filter(sO),
                    altBoundary: G
                },
                V = su({
                    strategy: "fixed",
                    placement: (void 0 === d ? "bottom" : d) + ("center" !== p ? "-" + p : ""),
                    whileElementsMounted: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return l7.apply(void 0, eP(t).concat([{
                            animationFrame: "always" === S
                        }]))
                    },
                    elements: {
                        reference: R.anchor
                    },
                    middleware: [sl({
                        mainAxis: (void 0 === f ? 0 : f) + k,
                        alignmentAxis: void 0 === m ? 0 : m
                    }), E && ss(eU({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === (void 0 === C ? "partial" : C) ? sc() : void 0
                    }, W)), E && sd(eU({}, W)), sf(eM(eU({}, W), {
                        apply: function(e) {
                            var t = e.elements,
                                n = e.rects,
                                r = e.availableWidth,
                                i = e.availableHeight,
                                a = n.reference,
                                o = a.width,
                                u = a.height,
                                l = t.floating.style;
                            l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(i, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(o, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(u, "px"))
                        }
                    })), U && sp({
                        element: U,
                        padding: void 0 === v ? 0 : v
                    }), sU({
                        arrowWidth: L,
                        arrowHeight: k
                    }), void 0 !== w && w && sh(eU({
                        strategy: "referenceHidden"
                    }, W))]
                }),
                X = V.refs,
                z = V.floatingStyles,
                K = V.placement,
                Y = V.isPositioned,
                q = V.middlewareData,
                Z = eA(sM(K), 2),
                Q = Z[0],
                J = Z[1],
                $ = rl(P);
            ri(function() {
                Y && (null == $ || $())
            }, [Y, $]);
            var ee = null == (i = q.arrow) ? void 0 : i.x,
                en = null == (a = q.arrow) ? void 0 : a.y,
                er = (null == (o = q.arrow) ? void 0 : o.centerOffset) !== 0,
                ei = eA(et.useState(), 2),
                ea = ei[0],
                eo = ei[1];
            return ri(function() {
                I && eo(window.getComputedStyle(I).zIndex)
            }, [I]), (0, nV.jsx)("div", {
                ref: X.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: eU(eM(eU({}, z), em({
                    transform: Y ? z.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: ea
                }, "--radix-popper-transform-origin", [null == (u = q.transformOrigin) ? void 0 : u.x, null == (l = q.transformOrigin) ? void 0 : l.y].join(" "))), (null == (s = q.hide) ? void 0 : s.referenceHidden) && {
                    visibility: "hidden",
                    pointerEvents: "none"
                }),
                dir: e.dir,
                children: (0, nV.jsx)(sT, {
                    scope: c,
                    placedSide: Q,
                    onArrowChange: M,
                    arrowX: ee,
                    arrowY: en,
                    shouldHideArrow: er,
                    children: (0, nV.jsx)(rm.div, eM(eU({
                        "data-side": Q,
                        "data-align": J
                    }, T), {
                        ref: B,
                        style: eM(eU({}, T.style), {
                            animation: Y ? void 0 : "none"
                        })
                    }))
                })
            })
        });
    sN.displayName = sS;
    var sI = "PopperArrow",
        sD = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        sB = et.forwardRef(function(e, t) {
            var n, r = e.__scopePopper,
                i = nQ(e, ["__scopePopper"]),
                a = sR(sI, r),
                o = sD[a.placedSide];
            return (0, nV.jsx)("span", {
                ref: a.onArrowChange,
                style: (em(n = {
                    position: "absolute",
                    left: a.arrowX,
                    top: a.arrowY
                }, o, 0), em(n, "transformOrigin", {
                    top: "",
                    right: "0 0",
                    bottom: "center 0",
                    left: "100% 0"
                } [a.placedSide]), em(n, "transform", {
                    top: "translateY(100%)",
                    right: "translateY(50%) rotate(90deg) translateX(-50%)",
                    bottom: "rotate(180deg)",
                    left: "translateY(50%) rotate(-90deg) translateX(50%)"
                } [a.placedSide]), em(n, "visibility", a.shouldHideArrow ? "hidden" : void 0), n),
                children: (0, nV.jsx)(sm, eM(eU({}, i), {
                    ref: t,
                    style: eM(eU({}, i.style), {
                        display: "block"
                    })
                }))
            })
        });

    function sO(e) {
        return null !== e
    }
    sB.displayName = sI;
    var sU = function(e) {
        return {
            name: "transformOrigin",
            options: e,
            fn: function(t) {
                var n, r, i, a, o, u = t.placement,
                    l = t.rects,
                    s = t.middlewareData,
                    c = (null == (i = s.arrow) ? void 0 : i.centerOffset) !== 0,
                    d = c ? 0 : e.arrowWidth,
                    f = c ? 0 : e.arrowHeight,
                    h = eA(sM(u), 2),
                    p = h[0],
                    m = {
                        start: "0%",
                        center: "50%",
                        end: "100%"
                    } [h[1]],
                    v = (null != (n = null == (a = s.arrow) ? void 0 : a.x) ? n : 0) + d / 2,
                    g = (null != (r = null == (o = s.arrow) ? void 0 : o.y) ? r : 0) + f / 2,
                    E = "",
                    y = "";
                return "bottom" === p ? (E = c ? m : "".concat(v, "px"), y = "".concat(-f, "px")) : "top" === p ? (E = c ? m : "".concat(v, "px"), y = "".concat(l.floating.height + f, "px")) : "right" === p ? (E = "".concat(-f, "px"), y = c ? m : "".concat(g, "px")) : "left" === p && (E = "".concat(l.floating.width + f, "px"), y = c ? m : "".concat(g, "px")), {
                    data: {
                        x: E,
                        y: y
                    }
                }
            }
        }
    };

    function sM(e) {
        var t = eA(e.split("-"), 2),
            n = t[0],
            r = t[1];
        return [n, void 0 === r ? "center" : r]
    }
    var sF = "Popover",
        sL = eA(rn(sF, [sy]), 2),
        sk = sL[0];
    sL[1];
    var sH = sy(),
        sj = eA(sk(sF), 2),
        sG = sj[0],
        sW = sj[1],
        sV = function(e) {
            var t = e.__scopePopover,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                a = e.onOpenChange,
                o = e.modal,
                u = sH(t),
                l = et.useRef(null),
                s = eA(et.useState(!1), 2),
                c = s[0],
                d = s[1],
                f = eA(rs({
                    prop: r,
                    defaultProp: i,
                    onChange: a
                }), 2),
                h = f[0],
                p = f[1];
            return (0, nV.jsx)(sC, eM(eU({}, u), {
                children: (0, nV.jsx)(sG, {
                    scope: t,
                    contentId: ru(),
                    triggerRef: l,
                    open: void 0 !== h && h,
                    onOpenChange: p,
                    onOpenToggle: et.useCallback(function() {
                        return p(function(e) {
                            return !e
                        })
                    }, [p]),
                    hasCustomAnchor: c,
                    onCustomAnchorAdd: et.useCallback(function() {
                        return d(!0)
                    }, []),
                    onCustomAnchorRemove: et.useCallback(function() {
                        return d(!1)
                    }, []),
                    modal: void 0 !== o && o,
                    children: n
                })
            }))
        };
    sV.displayName = sF;
    var sX = "PopoverAnchor";
    et.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nQ(e, ["__scopePopover"]),
            i = sW(sX, n),
            a = sH(n),
            o = i.onCustomAnchorAdd,
            u = i.onCustomAnchorRemove;
        return et.useEffect(function() {
            return o(),
                function() {
                    return u()
                }
        }, [o, u]), (0, nV.jsx)(sA, eM(eU({}, a, r), {
            ref: t
        }))
    }).displayName = sX;
    var sz = "PopoverTrigger",
        sK = et.forwardRef(function(e, t) {
            var n = e.__scopePopover,
                r = nQ(e, ["__scopePopover"]),
                i = sW(sz, n),
                a = sH(n),
                o = rt(t, i.triggerRef),
                u = (0, nV.jsx)(rm.button, eM(eU({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": s8(i.open)
                }, r), {
                    ref: o,
                    onClick: n9(e.onClick, i.onOpenToggle)
                }));
            return i.hasCustomAnchor ? u : (0, nV.jsx)(sA, eM(eU({
                asChild: !0
            }, a), {
                children: u
            }))
        });
    sK.displayName = sz;
    var sY = "PopoverPortal",
        sq = eA(sk(sY, {
            forceMount: void 0
        }), 2),
        sZ = sq[0],
        sQ = sq[1],
        sJ = function(e) {
            var t = e.__scopePopover,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                a = sW(sY, t);
            return (0, nV.jsx)(sZ, {
                scope: t,
                forceMount: n,
                children: (0, nV.jsx)(rg, {
                    present: n || a.open,
                    children: (0, nV.jsx)(rv, {
                        asChild: !0,
                        container: i,
                        children: r
                    })
                })
            })
        };
    sJ.displayName = sY;
    var s$ = "PopoverContent",
        s0 = et.forwardRef(function(e, t) {
            var n = sQ(s$, e.__scopePopover),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                a = nQ(e, ["forceMount"]),
                o = sW(s$, e.__scopePopover);
            return (0, nV.jsx)(rg, {
                present: i || o.open,
                children: o.modal ? (0, nV.jsx)(s2, eM(eU({}, a), {
                    ref: t
                })) : (0, nV.jsx)(s3, eM(eU({}, a), {
                    ref: t
                }))
            })
        });
    s0.displayName = s$;
    var s1 = rf("PopoverContent.RemoveScroll"),
        s2 = et.forwardRef(function(e, t) {
            var n = sW(s$, e.__scopePopover),
                r = et.useRef(null),
                i = rt(t, r),
                a = et.useRef(!1);
            return et.useEffect(function() {
                var e = r.current;
                if (e) return it(e)
            }, []), (0, nV.jsx)(r5, {
                as: s1,
                allowPinchZoom: !0,
                children: (0, nV.jsx)(s5, eM(eU({}, e), {
                    ref: i,
                    trapFocus: n.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: n9(e.onCloseAutoFocus, function(e) {
                        var t;
                        e.preventDefault(), a.current || null == (t = n.triggerRef.current) || t.focus()
                    }),
                    onPointerDownOutside: n9(e.onPointerDownOutside, function(e) {
                        var t = e.detail.originalEvent,
                            n = 0 === t.button && !0 === t.ctrlKey;
                        a.current = 2 === t.button || n
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: n9(e.onFocusOutside, function(e) {
                        return e.preventDefault()
                    }, {
                        checkForDefaultPrevented: !1
                    })
                }))
            })
        }),
        s3 = et.forwardRef(function(e, t) {
            var n = sW(s$, e.__scopePopover),
                r = et.useRef(!1),
                i = et.useRef(!1);
            return (0, nV.jsx)(s5, eM(eU({}, e), {
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: function(t) {
                    var a, o;
                    null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, i.current = !1
                },
                onInteractOutside: function(t) {
                    null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    var a, o, u = t.target;
                    (null == (o = n.triggerRef.current) ? void 0 : o.contains(u)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            }))
        }),
        s5 = et.forwardRef(function(e, t) {
            var n = e.__scopePopover,
                r = e.trapFocus,
                i = e.onOpenAutoFocus,
                a = e.onCloseAutoFocus,
                o = e.disableOutsidePointerEvents,
                u = e.onEscapeKeyDown,
                l = e.onPointerDownOutside,
                s = e.onFocusOutside,
                c = e.onInteractOutside,
                d = nQ(e, ["__scopePopover", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus", "disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside"]),
                f = sW(s$, n),
                h = sH(n);
            return (0, ry.useFocusGuards)(), (0, nV.jsx)(rd.FocusScope, {
                asChild: !0,
                loop: !0,
                trapped: r,
                onMountAutoFocus: i,
                onUnmountAutoFocus: a,
                children: (0, nV.jsx)(rc.DismissableLayer, {
                    asChild: !0,
                    disableOutsidePointerEvents: o,
                    onInteractOutside: c,
                    onEscapeKeyDown: u,
                    onPointerDownOutside: l,
                    onFocusOutside: s,
                    onDismiss: function() {
                        return f.onOpenChange(!1)
                    },
                    children: (0, nV.jsx)(sN, eM(eU({
                        "data-state": s8(f.open),
                        role: "dialog",
                        id: f.contentId
                    }, h, d), {
                        ref: t,
                        style: eU({}, d.style, {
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
        s4 = "PopoverClose";
    et.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nQ(e, ["__scopePopover"]),
            i = sW(s4, n);
        return (0, nV.jsx)(rm.button, eM(eU({
            type: "button"
        }, r), {
            ref: t,
            onClick: n9(e.onClick, function() {
                return i.onOpenChange(!1)
            })
        }))
    }).displayName = s4;
    var s6 = et.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nQ(e, ["__scopePopover"]),
            i = sH(n);
        return (0, nV.jsx)(sB, eM(eU({}, i, r), {
            ref: t
        }))
    });

    function s8(e) {
        return e ? "open" : "closed"
    }
    s6.displayName = "PopoverArrow";
    var s9 = function(e) {
        var t, n, r, i, a, o, u = null != (t = null == (r = (i = window).matchMedia) || null == (n = r.call(i, "(pointer: coarse)")) ? void 0 : n.matches) && t,
            l = null == (a = document.activeElement) ? void 0 : a.matches(":focus-visible");
        if (u && !l) return void e.preventDefault();
        var s = null == (o = e.currentTarget) ? void 0 : o.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        s && (e.preventDefault(), s.focus())
    };

    function s7(e) {
        var t = e.open,
            n = e.defaultOpen,
            r = e.onOpenChange,
            i = e.children;
        return et.createElement(sV, {
            open: t,
            defaultOpen: n,
            onOpenChange: r
        }, i)
    }

    function ce(e) {
        var t = e.asChild,
            n = e.disabled,
            r = e.className,
            i = e.children;
        return et.createElement(sK, {
            asChild: t,
            disabled: n,
            className: r
        }, i)
    }

    function ct(e) {
        var t = e.side,
            n = e.align,
            r = e.sideOffset,
            i = e.hasBeak,
            a = void 0 !== i && i,
            o = e.className,
            u = e.children,
            l = e.ariaLabel,
            s = e.onOpenAutoFocus,
            c = nQ(e, ["side", "align", "sideOffset", "hasBeak", "className", "children", "ariaLabel", "onOpenAutoFocus"]),
            d = u3(a);
        return et.createElement(n0.Provider, {
            value: null
        }, et.createElement(sJ, null, et.createElement(s0, eM(eU({
            side: void 0 === t ? "bottom" : t,
            align: void 0 === n ? "center" : n,
            sideOffset: void 0 === r ? 4 : r
        }, d, c), {
            "aria-label": null != l ? l : c["aria-label"],
            onOpenAutoFocus: null != s ? s : s9,
            className: n$("foundation-web-portal-zindex", o)
        }), a && et.createElement(s6, {
            asChild: !0
        }, et.createElement(u1, null)), u)))
    }
    var cn = {
            Large: "size-1200",
            Medium: "size-1000",
            Small: "size-800",
            XSmall: "size-600"
        },
        cr = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-700"
        },
        ci = {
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
        ca = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-alert",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        co = {
            Emphasis: "bg-action-standard",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        cu = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-shift-300",
            OverMedia: "bg-over-media-0"
        },
        cl = {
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
        cs = {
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
        cc = (0, et.forwardRef)(function(e, t) {
            var n, r, i, a, o = nJ([e, t]),
                u = o[0],
                l = o.slice(1),
                s = u.className,
                c = u.icon,
                d = u.ariaLabel,
                f = u.isDisabled,
                h = void 0 !== f && f,
                p = u.isCircular,
                m = u.isSelected,
                v = u.size,
                g = u.variant,
                E = void 0 === g ? "Emphasis" : g,
                y = u.iconColor,
                b = void 0 === y ? "Default" : y,
                x = u.asChild,
                _ = u.children,
                C = nQ(u, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                w = eA(l, 1)[0],
                A = null != (n = null != (r = null == (i = (0, et.useContext)(n0)) ? void 0 : i.size) ? r : v) ? n : "Large";
            a = h ? co[E] : void 0 !== m && m ? cu[E] : ca[E];
            var S = n$("foundation-web-icon-button", h ? i$ : [n1, "cursor-pointer"], "relative grow-0 shrink-0 basis-auto flex items-center justify-center padding-none stroke-none select-none", cn[A], ci[A][void 0 !== p && p ? "circular" : "square"], a, s),
                P = en().createElement(en().Fragment, null, en().createElement(n2, null), en().createElement("span", {
                    className: n$("icon", c, cr[A], h ? cs[b][E] : cl[b][E])
                }));
            if (x) {
                C.as;
                var T = nQ(C, ["as"]),
                    R = en().Children.only(_);
                return en().createElement(i5, eM(eU({
                    ref: w
                }, T), {
                    className: S,
                    "aria-label": d,
                    "aria-disabled": h || void 0
                }), en().cloneElement(R, {}, P))
            }
            if ("a" === C.as) {
                C.as;
                var N = C.href,
                    I = nQ(C, ["as", "href"]);
                return en().createElement("a", eM(eU({
                    ref: w
                }, I), {
                    "aria-label": d,
                    "aria-disabled": h,
                    href: h ? void 0 : N,
                    className: S
                }), P)
            }
            C.as;
            var D = nQ(C, ["as"]);
            return en().createElement("button", eM(eU({
                ref: w,
                type: "button"
            }, D), {
                "aria-label": d,
                disabled: h,
                className: S
            }), P)
        }),
        cd = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600",
            XLarge: "size-700"
        },
        cf = (0, et.forwardRef)(function(e, t) {
            var n = nJ([e, t]),
                r = n[0],
                i = n.slice(1),
                a = r.src,
                o = r.alt,
                u = r.initials,
                l = r.icon,
                s = r.size,
                c = r.className,
                d = nQ(r, ["src", "alt", "initials", "icon", "size", "className"]),
                f = eA(i, 1)[0],
                h = eA((0, et.useState)(), 2),
                p = h[0],
                m = h[1],
                v = !!a && a !== p;
            return en().createElement("span", eM(eU({
                ref: f,
                role: o ? "img" : void 0,
                "aria-label": o || void 0,
                "aria-hidden": !o || void 0
            }, d), {
                className: n$("foundation-web-avatar-icon inline-flex items-center justify-center shrink-0 [overflow:hidden] radius-circle select-none bg-shift-200 content-emphasis", cd[void 0 === s ? "Medium" : s], c)
            }), v ? en().createElement("img", {
                src: a,
                alt: "",
                className: "size-full [object-fit:cover]",
                onError: function() {
                    return m(a)
                }
            }) : en().createElement("span", {
                "aria-hidden": !0,
                className: "inline-flex items-center justify-center size-full"
            }, u ? en().createElement("span", {
                className: "text-caption-small text-no-wrap"
            }, u) : en().createElement(n5, {
                name: void 0 === l ? "icon-filled-person" : l,
                className: "!size-[75%]"
            })))
        });

    function ch(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }

    function cp(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function cm() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return function(e) {
            var n = !1,
                r = t.map(function(t) {
                    var r = cp(t, e);
                    return n || "function" != typeof r || (n = !0), r
                });
            if (n) return function() {
                for (var e = 0; e < r.length; e++) {
                    var n = r[e];
                    "function" == typeof n ? n() : cp(t[e], null)
                }
            }
        }
    }

    function cv() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return et.useCallback(cm.apply(void 0, eP(t)), t)
    }

    function cg(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            n = [],
            r = function() {
                var t = n.map(function(e) {
                    return et.createContext(e)
                });
                return function(n) {
                    var r = (null == n ? void 0 : n[e]) || t;
                    return et.useMemo(function() {
                        return em({}, "__scope".concat(e), eM(eU({}, n), em({}, e, r)))
                    }, [n, r])
                }
            };
        return r.scopeName = e, [function(t, r) {
            var i = et.createContext(r),
                a = n.length;
            n = eP(n).concat([r]);
            var o = function(t) {
                var n, r = t.scope,
                    o = t.children,
                    u = nQ(t, ["scope", "children"]),
                    l = (null == r || null == (n = r[e]) ? void 0 : n[a]) || i,
                    s = et.useMemo(function() {
                        return u
                    }, Object.values(u));
                return (0, nV.jsx)(l.Provider, {
                    value: s,
                    children: o
                })
            };
            return o.displayName = t + "Provider", [o, function(n, o) {
                var u, l = (null == o || null == (u = o[e]) ? void 0 : u[a]) || i,
                    s = et.useContext(l);
                if (s) return s;
                if (void 0 !== r) return r;
                throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
            }]
        }, cE.apply(void 0, [r].concat(eP(t)))]
    }

    function cE() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        var r = t[0];
        if (1 === t.length) return r;
        var i = function() {
            var e = t.map(function(e) {
                return {
                    useScope: e(),
                    scopeName: e.scopeName
                }
            });
            return function(t) {
                var n = e.reduce(function(e, n) {
                    var r = n.useScope,
                        i = n.scopeName;
                    return eU({}, e, r(t)["__scope".concat(i)])
                }, {});
                return et.useMemo(function() {
                    return em({}, "__scope".concat(r.scopeName), n)
                }, [n])
            }
        };
        return i.scopeName = r.scopeName, i
    }
    cf.displayName = "AvatarIcon";
    var cy = (null == (Q = globalThis) ? void 0 : Q.document) ? et.useLayoutEffect : function() {},
        cb = et["useId".toString()] || function() {},
        cx = 0,
        c_ = et.forwardRef(function(e, t) {
            var n = e.children,
                r = nQ(e, ["children"]),
                i = et.Children.toArray(n),
                a = i.find(cA);
            if (a) {
                var o = a.props.children,
                    u = i.map(function(e) {
                        return e !== a ? e : et.Children.count(o) > 1 ? et.Children.only(null) : et.isValidElement(o) ? o.props.children : null
                    });
                return (0, nV.jsx)(cC, eM(eU({}, r), {
                    ref: t,
                    children: et.isValidElement(o) ? et.cloneElement(o, void 0, u) : null
                }))
            }
            return (0, nV.jsx)(cC, eM(eU({}, r), {
                ref: t,
                children: n
            }))
        });
    c_.displayName = "Slot";
    var cC = et.forwardRef(function(e, t) {
        var n = e.children,
            r = nQ(e, ["children"]);
        if (et.isValidElement(n)) {
            var i, a, o, u, l, s = (l = (u = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref;
            return et.cloneElement(n, eM(eU({}, function(e, t) {
                var n = eU({}, t);
                for (var r in t) ! function(r) {
                    var i = e[r],
                        a = t[r];
                    /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        a.apply(void 0, eP(t)), i.apply(void 0, eP(t))
                    } : i && (n[r] = i) : "style" === r ? n[r] = eU({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                }(r);
                return eU({}, e, n)
            }(r, n.props)), {
                ref: t ? cm(t, s) : s
            }))
        }
        return et.Children.count(n) > 1 ? et.Children.only(null) : null
    });
    cC.displayName = "SlotClone";
    var cw = function(e) {
        var t = e.children;
        return (0, nV.jsx)(nV.Fragment, {
            children: t
        })
    };

    function cA(e) {
        return et.isValidElement(e) && e.type === cw
    }
    var cS = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
            var n = et.forwardRef(function(e, n) {
                var r = e.asChild,
                    i = nQ(e, ["asChild"]),
                    a = r ? c_ : t;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nV.jsx)(a, eM(eU({}, i), {
                    ref: n
                }))
            });
            return n.displayName = "Primitive.".concat(t), eM(eU({}, e), em({}, t, n))
        }, {}),
        cP = et.forwardRef(function(e, t) {
            var n = e.children,
                r = e.width,
                i = e.height,
                a = nQ(e, ["children", "width", "height"]);
            return (0, nV.jsx)(cS.svg, eM(eU({}, a), {
                ref: t,
                width: void 0 === r ? 10 : r,
                height: void 0 === i ? 5 : i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? n : (0, nV.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            }))
        });

    function cT(e) {
        var t = et.useRef(e);
        return et.useEffect(function() {
            t.current = e
        }), et.useMemo(function() {
            return function() {
                for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eP(r)))
            }
        }, [])
    }
    cP.displayName = "Arrow";
    var cR = "Popper",
        cN = eA(cg(cR), 2),
        cI = cN[0],
        cD = cN[1],
        cB = eA(cI(cR), 2),
        cO = cB[0],
        cU = cB[1],
        cM = function(e) {
            var t = e.__scopePopper,
                n = e.children,
                r = eA(et.useState(null), 2),
                i = r[0],
                a = r[1];
            return (0, nV.jsx)(cO, {
                scope: t,
                anchor: i,
                onAnchorChange: a,
                children: n
            })
        };
    cM.displayName = cR;
    var cF = "PopperAnchor",
        cL = et.forwardRef(function(e, t) {
            var n = e.__scopePopper,
                r = e.virtualRef,
                i = nQ(e, ["__scopePopper", "virtualRef"]),
                a = cU(cF, n),
                o = et.useRef(null),
                u = cv(t, o);
            return et.useEffect(function() {
                a.onAnchorChange((null == r ? void 0 : r.current) || o.current)
            }), r ? null : (0, nV.jsx)(cS.div, eM(eU({}, i), {
                ref: u
            }))
        });
    cL.displayName = cF;
    var ck = "PopperContent",
        cH = eA(cI(ck), 2),
        cj = cH[0],
        cG = cH[1],
        cW = et.forwardRef(function(e, t) {
            var n, r, i, a, o, u, l, s, c, d, f, h = e.__scopePopper,
                p = e.side,
                m = e.sideOffset,
                v = e.align,
                g = void 0 === v ? "center" : v,
                E = e.alignOffset,
                y = e.arrowPadding,
                b = e.avoidCollisions,
                x = void 0 === b || b,
                _ = e.collisionBoundary,
                C = void 0 === _ ? [] : _,
                w = e.collisionPadding,
                A = void 0 === w ? 0 : w,
                S = e.sticky,
                P = e.hideWhenDetached,
                T = e.updatePositionStrategy,
                R = void 0 === T ? "optimized" : T,
                N = e.onPlaced,
                I = nQ(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                D = cU(ck, h),
                B = eA(et.useState(null), 2),
                O = B[0],
                U = B[1],
                M = cv(t, function(e) {
                    return U(e)
                }),
                F = eA(et.useState(null), 2),
                L = F[0],
                k = F[1],
                H = (r = (n = eA(et.useState(void 0), 2))[0], i = n[1], cy(function() {
                    if (L) {
                        i({
                            width: L.offsetWidth,
                            height: L.offsetHeight
                        });
                        var e = new ResizeObserver(function(e) {
                            if (Array.isArray(e) && e.length) {
                                var t, n, r = e[0];
                                if ("borderBoxSize" in r) {
                                    var a = r.borderBoxSize,
                                        o = Array.isArray(a) ? a[0] : a;
                                    t = o.inlineSize, n = o.blockSize
                                } else t = L.offsetWidth, n = L.offsetHeight;
                                i({
                                    width: t,
                                    height: n
                                })
                            }
                        });
                        return e.observe(L, {
                                box: "border-box"
                            }),
                            function() {
                                return e.unobserve(L)
                            }
                    }
                    i(void 0)
                }, [L]), r),
                j = null != (a = null == H ? void 0 : H.width) ? a : 0,
                G = null != (o = null == H ? void 0 : H.height) ? o : 0,
                W = "number" == typeof A ? A : eU({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, A),
                V = Array.isArray(C) ? C : [C],
                X = V.length > 0,
                z = {
                    padding: W,
                    boundary: V.filter(cK),
                    altBoundary: X
                },
                K = su({
                    strategy: "fixed",
                    placement: (void 0 === p ? "bottom" : p) + ("center" !== g ? "-" + g : ""),
                    whileElementsMounted: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return l7.apply(void 0, eP(t).concat([{
                            animationFrame: "always" === R
                        }]))
                    },
                    elements: {
                        reference: D.anchor
                    },
                    middleware: [sl({
                        mainAxis: (void 0 === m ? 0 : m) + G,
                        alignmentAxis: void 0 === E ? 0 : E
                    }), x && ss(eU({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === (void 0 === S ? "partial" : S) ? sc() : void 0
                    }, z)), x && sd(eU({}, z)), sf(eM(eU({}, z), {
                        apply: function(e) {
                            var t = e.elements,
                                n = e.rects,
                                r = e.availableWidth,
                                i = e.availableHeight,
                                a = n.reference,
                                o = a.width,
                                u = a.height,
                                l = t.floating.style;
                            l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(i, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(o, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(u, "px"))
                        }
                    })), L && sp({
                        element: L,
                        padding: void 0 === y ? 0 : y
                    }), cY({
                        arrowWidth: j,
                        arrowHeight: G
                    }), void 0 !== P && P && sh(eU({
                        strategy: "referenceHidden"
                    }, z))]
                }),
                Y = K.refs,
                q = K.floatingStyles,
                Z = K.placement,
                Q = K.isPositioned,
                J = K.middlewareData,
                $ = eA(cq(Z), 2),
                ee = $[0],
                en = $[1],
                er = cT(N);
            cy(function() {
                Q && (null == er || er())
            }, [Q, er]);
            var ei = null == (u = J.arrow) ? void 0 : u.x,
                ea = null == (l = J.arrow) ? void 0 : l.y,
                eo = (null == (s = J.arrow) ? void 0 : s.centerOffset) !== 0,
                eu = eA(et.useState(), 2),
                el = eu[0],
                es = eu[1];
            return cy(function() {
                O && es(window.getComputedStyle(O).zIndex)
            }, [O]), (0, nV.jsx)("div", {
                ref: Y.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: eU(eM(eU({}, q), em({
                    transform: Q ? q.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: el
                }, "--radix-popper-transform-origin", [null == (c = J.transformOrigin) ? void 0 : c.x, null == (d = J.transformOrigin) ? void 0 : d.y].join(" "))), (null == (f = J.hide) ? void 0 : f.referenceHidden) && {
                    visibility: "hidden",
                    pointerEvents: "none"
                }),
                dir: e.dir,
                children: (0, nV.jsx)(cj, {
                    scope: h,
                    placedSide: ee,
                    onArrowChange: k,
                    arrowX: ei,
                    arrowY: ea,
                    shouldHideArrow: eo,
                    children: (0, nV.jsx)(cS.div, eM(eU({
                        "data-side": ee,
                        "data-align": en
                    }, I), {
                        ref: M,
                        style: eM(eU({}, I.style), {
                            animation: Q ? void 0 : "none"
                        })
                    }))
                })
            })
        });
    cW.displayName = ck;
    var cV = "PopperArrow",
        cX = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        cz = et.forwardRef(function(e, t) {
            var n, r = e.__scopePopper,
                i = nQ(e, ["__scopePopper"]),
                a = cG(cV, r),
                o = cX[a.placedSide];
            return (0, nV.jsx)("span", {
                ref: a.onArrowChange,
                style: (em(n = {
                    position: "absolute",
                    left: a.arrowX,
                    top: a.arrowY
                }, o, 0), em(n, "transformOrigin", {
                    top: "",
                    right: "0 0",
                    bottom: "center 0",
                    left: "100% 0"
                } [a.placedSide]), em(n, "transform", {
                    top: "translateY(100%)",
                    right: "translateY(50%) rotate(90deg) translateX(-50%)",
                    bottom: "rotate(180deg)",
                    left: "translateY(50%) rotate(-90deg) translateX(50%)"
                } [a.placedSide]), em(n, "visibility", a.shouldHideArrow ? "hidden" : void 0), n),
                children: (0, nV.jsx)(cP, eM(eU({}, i), {
                    ref: t,
                    style: eM(eU({}, i.style), {
                        display: "block"
                    })
                }))
            })
        });

    function cK(e) {
        return null !== e
    }
    cz.displayName = cV;
    var cY = function(e) {
        return {
            name: "transformOrigin",
            options: e,
            fn: function(t) {
                var n, r, i, a, o, u = t.placement,
                    l = t.rects,
                    s = t.middlewareData,
                    c = (null == (i = s.arrow) ? void 0 : i.centerOffset) !== 0,
                    d = c ? 0 : e.arrowWidth,
                    f = c ? 0 : e.arrowHeight,
                    h = eA(cq(u), 2),
                    p = h[0],
                    m = {
                        start: "0%",
                        center: "50%",
                        end: "100%"
                    } [h[1]],
                    v = (null != (n = null == (a = s.arrow) ? void 0 : a.x) ? n : 0) + d / 2,
                    g = (null != (r = null == (o = s.arrow) ? void 0 : o.y) ? r : 0) + f / 2,
                    E = "",
                    y = "";
                return "bottom" === p ? (E = c ? m : "".concat(v, "px"), y = "".concat(-f, "px")) : "top" === p ? (E = c ? m : "".concat(v, "px"), y = "".concat(l.floating.height + f, "px")) : "right" === p ? (E = "".concat(-f, "px"), y = c ? m : "".concat(g, "px")) : "left" === p && (E = "".concat(l.floating.width + f, "px"), y = c ? m : "".concat(g, "px")), {
                    data: {
                        x: E,
                        y: y
                    }
                }
            }
        }
    };

    function cq(e) {
        var t = eA(e.split("-"), 2),
            n = t[0],
            r = t[1];
        return [n, void 0 === r ? "center" : r]
    }
    var cZ = et.forwardRef(function(e, t) {
        var n, r, i = e.container,
            a = nQ(e, ["container"]),
            o = eA(et.useState(!1), 2),
            u = o[0],
            l = o[1];
        cy(function() {
            return l(!0)
        }, []);
        var s = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
        return s ? ei().createPortal((0, nV.jsx)(cS.div, eM(eU({}, a), {
            ref: t
        })), s) : null
    });
    cZ.displayName = "Portal";
    var cQ = function(e) {
        var t, n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E = e.present,
            y = e.children,
            b = (t = E, a = (i = eA(et.useState(), 2))[0], o = i[1], u = et.useRef({}), l = et.useRef(t), s = et.useRef("none"), d = (c = eA((n = t ? "mounted" : "unmounted", r = {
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
            }, et.useReducer(function(e, t) {
                var n = r[e][t];
                return null != n ? n : e
            }, n)), 2))[0], f = c[1], et.useEffect(function() {
                var e = cJ(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), cy(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = cJ(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), cy(function() {
                if (a) {
                    var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = cJ(u.current).includes(e.animationName);
                            if (e.target === a && r && (f("ANIMATION_END"), !l.current)) {
                                var i = a.style.animationFillMode;
                                a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === a && (s.current = cJ(u.current))
                        };
                    return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                        function() {
                            n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                        }
                }
                f("ANIMATION_END")
            }, [a, f]), {
                isPresent: ["mounted", "unmountSuspended"].includes(d),
                ref: et.useCallback(function(e) {
                    e && (u.current = getComputedStyle(e)), o(e)
                }, [])
            }),
            x = "function" == typeof y ? y({
                present: b.isPresent
            }) : et.Children.only(y),
            _ = cv(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? et.cloneElement(x, {
            ref: _
        }) : null
    };

    function cJ(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    cQ.displayName = "Presence";
    var c$ = et.forwardRef(function(e, t) {
        return (0, nV.jsx)(cS.span, eM(eU({}, e), {
            ref: t,
            style: eU({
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
    c$.displayName = "VisuallyHidden";
    var c0 = eA(cg("Tooltip", [cD]), 2),
        c1 = c0[0];
    c0[1];
    var c2 = cD(),
        c3 = "TooltipProvider",
        c5 = "tooltip.open",
        c4 = eA(c1(c3), 2),
        c6 = c4[0],
        c8 = c4[1],
        c9 = function(e) {
            var t = e.__scopeTooltip,
                n = e.delayDuration,
                r = e.skipDelayDuration,
                i = void 0 === r ? 300 : r,
                a = e.disableHoverableContent,
                o = e.children,
                u = eA(et.useState(!0), 2),
                l = u[0],
                s = u[1],
                c = et.useRef(!1),
                d = et.useRef(0);
            return et.useEffect(function() {
                var e = d.current;
                return function() {
                    return window.clearTimeout(e)
                }
            }, []), (0, nV.jsx)(c6, {
                scope: t,
                isOpenDelayed: l,
                delayDuration: void 0 === n ? 700 : n,
                onOpen: et.useCallback(function() {
                    window.clearTimeout(d.current), s(!1)
                }, []),
                onClose: et.useCallback(function() {
                    window.clearTimeout(d.current), d.current = window.setTimeout(function() {
                        return s(!0)
                    }, i)
                }, [i]),
                isPointerInTransitRef: c,
                onPointerInTransitChange: et.useCallback(function(e) {
                    c.current = e
                }, []),
                disableHoverableContent: void 0 !== a && a,
                children: o
            })
        };
    c9.displayName = c3;
    var c7 = "Tooltip",
        de = eA(c1(c7), 2),
        dt = de[0],
        dn = de[1],
        dr = function(e) {
            var t, n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x = e.__scopeTooltip,
                _ = e.children,
                C = e.open,
                w = e.defaultOpen,
                A = e.onOpenChange,
                S = e.disableHoverableContent,
                P = e.delayDuration,
                T = c8(c7, e.__scopeTooltip),
                R = c2(x),
                N = eA(et.useState(null), 2),
                I = N[0],
                D = N[1],
                B = (s = (l = eA(et.useState(cb()), 2))[0], c = l[1], cy(function() {
                    c(function(e) {
                        return null != e ? e : String(cx++)
                    })
                }, [void 0]), s ? "radix-".concat(s) : ""),
                O = et.useRef(0),
                U = null != S ? S : T.disableHoverableContent,
                M = null != P ? P : T.delayDuration,
                F = et.useRef(!1),
                L = eA((f = (d = {
                    prop: C,
                    defaultProp: void 0 !== w && w,
                    onChange: function(e) {
                        e ? (T.onOpen(), document.dispatchEvent(new CustomEvent(c5))) : T.onClose(), null == A || A(e)
                    }
                }).prop, v = (m = eA((n = (t = {
                    defaultProp: d.defaultProp,
                    onChange: p = void 0 === (h = d.onChange) ? function() {} : h
                }).defaultProp, r = t.onChange, a = eA(i = et.useState(n), 1)[0], o = et.useRef(a), u = cT(r), et.useEffect(function() {
                    o.current !== a && (u(a), o.current = a)
                }, [a, o, u]), i), 2))[0], g = m[1], y = (E = void 0 !== f) ? f : v, b = cT(p), [y, et.useCallback(function(e) {
                    if (E) {
                        var t = "function" == typeof e ? e(f) : e;
                        t !== f && b(t)
                    } else g(e)
                }, [E, f, g, b])]), 2),
                k = L[0],
                H = void 0 !== k && k,
                j = L[1],
                G = et.useMemo(function() {
                    return H ? F.current ? "delayed-open" : "instant-open" : "closed"
                }, [H]),
                W = et.useCallback(function() {
                    window.clearTimeout(O.current), O.current = 0, F.current = !1, j(!0)
                }, [j]),
                V = et.useCallback(function() {
                    window.clearTimeout(O.current), O.current = 0, j(!1)
                }, [j]),
                X = et.useCallback(function() {
                    window.clearTimeout(O.current), O.current = window.setTimeout(function() {
                        F.current = !0, j(!0), O.current = 0
                    }, M)
                }, [M, j]);
            return et.useEffect(function() {
                return function() {
                    O.current && (window.clearTimeout(O.current), O.current = 0)
                }
            }, []), (0, nV.jsx)(cM, eM(eU({}, R), {
                children: (0, nV.jsx)(dt, {
                    scope: x,
                    contentId: B,
                    open: H,
                    stateAttribute: G,
                    trigger: I,
                    onTriggerChange: D,
                    onTriggerEnter: et.useCallback(function() {
                        T.isOpenDelayed ? X() : W()
                    }, [T.isOpenDelayed, X, W]),
                    onTriggerLeave: et.useCallback(function() {
                        U ? V() : (window.clearTimeout(O.current), O.current = 0)
                    }, [V, U]),
                    onOpen: W,
                    onClose: V,
                    disableHoverableContent: U,
                    children: _
                })
            }))
        };
    dr.displayName = c7;
    var di = "TooltipTrigger",
        da = et.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = nQ(e, ["__scopeTooltip"]),
                i = dn(di, n),
                a = c8(di, n),
                o = c2(n),
                u = cv(t, et.useRef(null), i.onTriggerChange),
                l = et.useRef(!1),
                s = et.useRef(!1),
                c = et.useCallback(function() {
                    return l.current = !1
                }, []);
            return et.useEffect(function() {
                return function() {
                    return document.removeEventListener("pointerup", c)
                }
            }, [c]), (0, nV.jsx)(cL, eM(eU({
                asChild: !0
            }, o), {
                children: (0, nV.jsx)(cS.button, eM(eU({
                    "aria-describedby": i.open ? i.contentId : void 0,
                    "data-state": i.stateAttribute
                }, r), {
                    ref: u,
                    onPointerMove: ch(e.onPointerMove, function(e) {
                        "touch" !== e.pointerType && (s.current || a.isPointerInTransitRef.current || (i.onTriggerEnter(), s.current = !0))
                    }),
                    onPointerLeave: ch(e.onPointerLeave, function() {
                        i.onTriggerLeave(), s.current = !1
                    }),
                    onPointerDown: ch(e.onPointerDown, function() {
                        l.current = !0, document.addEventListener("pointerup", c, {
                            once: !0
                        })
                    }),
                    onFocus: ch(e.onFocus, function() {
                        l.current || i.onOpen()
                    }),
                    onBlur: ch(e.onBlur, i.onClose),
                    onClick: ch(e.onClick, i.onClose)
                }))
            }))
        });
    da.displayName = di;
    var du = "TooltipPortal",
        dl = eA(c1(du, {
            forceMount: void 0
        }), 2),
        ds = dl[0],
        dc = dl[1],
        dd = function(e) {
            var t = e.__scopeTooltip,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                a = dn(du, t);
            return (0, nV.jsx)(ds, {
                scope: t,
                forceMount: n,
                children: (0, nV.jsx)(cQ, {
                    present: n || a.open,
                    children: (0, nV.jsx)(cZ, {
                        asChild: !0,
                        container: i,
                        children: r
                    })
                })
            })
        };
    dd.displayName = du;
    var df = "TooltipContent",
        dh = et.forwardRef(function(e, t) {
            var n = dc(df, e.__scopeTooltip),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                a = e.side,
                o = void 0 === a ? "top" : a,
                u = nQ(e, ["forceMount", "side"]),
                l = dn(df, e.__scopeTooltip);
            return (0, nV.jsx)(cQ, {
                present: i || l.open,
                children: l.disableHoverableContent ? (0, nV.jsx)(dE, eM(eU({
                    side: o
                }, u), {
                    ref: t
                })) : (0, nV.jsx)(dp, eM(eU({
                    side: o
                }, u), {
                    ref: t
                }))
            })
        }),
        dp = et.forwardRef(function(e, t) {
            var n = dn(df, e.__scopeTooltip),
                r = c8(df, e.__scopeTooltip),
                i = et.useRef(null),
                a = cv(t, i),
                o = eA(et.useState(null), 2),
                u = o[0],
                l = o[1],
                s = n.trigger,
                c = n.onClose,
                d = i.current,
                f = r.onPointerInTransitChange,
                h = et.useCallback(function() {
                    l(null), f(!1)
                }, [f]),
                p = et.useCallback(function(e, t) {
                    var n, r, i, a, o, u, s = e.currentTarget,
                        c = {
                            x: e.clientX,
                            y: e.clientY
                        },
                        d = function(e, t) {
                            var n = Math.abs(t.top - e.y),
                                r = Math.abs(t.bottom - e.y),
                                i = Math.abs(t.right - e.x),
                                a = Math.abs(t.left - e.x);
                            switch (Math.min(n, r, i, a)) {
                                case a:
                                    return "left";
                                case i:
                                    return "right";
                                case n:
                                    return "top";
                                case r:
                                    return "bottom";
                                default:
                                    throw Error("unreachable")
                            }
                        }(c, s.getBoundingClientRect()),
                        h = function(e, t) {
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
                        }(c, d),
                        p = (r = (n = t.getBoundingClientRect()).top, i = n.right, a = n.bottom, [{
                            x: o = n.left,
                            y: r
                        }, {
                            x: i,
                            y: r
                        }, {
                            x: i,
                            y: a
                        }, {
                            x: o,
                            y: a
                        }]);
                    l(((u = eP(h).concat(eP(p)).slice()).sort(function(e, t) {
                        return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                    }), function(e) {
                        if (e.length <= 1) return e.slice();
                        for (var t = [], n = 0; n < e.length; n++) {
                            for (var r = e[n]; t.length >= 2;) {
                                var i = t[t.length - 1],
                                    a = t[t.length - 2];
                                if ((i.x - a.x) * (r.y - a.y) >= (i.y - a.y) * (r.x - a.x)) t.pop();
                                else break
                            }
                            t.push(r)
                        }
                        t.pop();
                        for (var o = [], u = e.length - 1; u >= 0; u--) {
                            for (var l = e[u]; o.length >= 2;) {
                                var s = o[o.length - 1],
                                    c = o[o.length - 2];
                                if ((s.x - c.x) * (l.y - c.y) >= (s.y - c.y) * (l.x - c.x)) o.pop();
                                else break
                            }
                            o.push(l)
                        }
                        return (o.pop(), 1 === t.length && 1 === o.length && t[0].x === o[0].x && t[0].y === o[0].y) ? t : t.concat(o)
                    }(u))), f(!0)
                }, [f]);
            return et.useEffect(function() {
                return function() {
                    return h()
                }
            }, [h]), et.useEffect(function() {
                if (s && d) {
                    var e = function(e) {
                            return p(e, d)
                        },
                        t = function(e) {
                            return p(e, s)
                        };
                    return s.addEventListener("pointerleave", e), d.addEventListener("pointerleave", t),
                        function() {
                            s.removeEventListener("pointerleave", e), d.removeEventListener("pointerleave", t)
                        }
                }
            }, [s, d, p, h]), et.useEffect(function() {
                if (u) {
                    var e = function(e) {
                        var t = e.target,
                            n = {
                                x: e.clientX,
                                y: e.clientY
                            },
                            r = (null == s ? void 0 : s.contains(t)) || (null == d ? void 0 : d.contains(t)),
                            i = ! function(e, t) {
                                for (var n = e.x, r = e.y, i = !1, a = 0, o = t.length - 1; a < t.length; o = a++) {
                                    var u = t[a].x,
                                        l = t[a].y,
                                        s = t[o].x,
                                        c = t[o].y;
                                    l > r != c > r && n < (s - u) * (r - l) / (c - l) + u && (i = !i)
                                }
                                return i
                            }(n, u);
                        r ? h() : i && (h(), c())
                    };
                    return document.addEventListener("pointermove", e),
                        function() {
                            return document.removeEventListener("pointermove", e)
                        }
                }
            }, [s, d, u, c, h]), (0, nV.jsx)(dE, eM(eU({}, e), {
                ref: a
            }))
        }),
        dm = eA(c1(c7, {
            isInside: !1
        }), 2),
        dv = dm[0],
        dg = dm[1],
        dE = et.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = e.children,
                i = e["aria-label"],
                a = e.onEscapeKeyDown,
                o = e.onPointerDownOutside,
                u = nQ(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                l = dn(df, n),
                s = c2(n),
                c = l.onClose;
            return et.useEffect(function() {
                return document.addEventListener(c5, c),
                    function() {
                        return document.removeEventListener(c5, c)
                    }
            }, [c]), et.useEffect(function() {
                if (l.trigger) {
                    var e = function(e) {
                        var t = e.target;
                        (null == t ? void 0 : t.contains(l.trigger)) && c()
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
            }, [l.trigger, c]), (0, nV.jsx)(rc.DismissableLayer, {
                asChild: !0,
                disableOutsidePointerEvents: !1,
                onEscapeKeyDown: a,
                onPointerDownOutside: o,
                onFocusOutside: function(e) {
                    return e.preventDefault()
                },
                onDismiss: c,
                children: (0, nV.jsxs)(cW, eM(eU({
                    "data-state": l.stateAttribute
                }, s, u), {
                    ref: t,
                    style: eU({}, u.style, {
                        "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                        "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                        "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                        "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                        "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                    }),
                    children: [(0, nV.jsx)(cw, {
                        children: r
                    }), (0, nV.jsx)(dv, {
                        scope: n,
                        isInside: !0,
                        children: (0, nV.jsx)(c$, {
                            id: l.contentId,
                            role: "tooltip",
                            children: i || r
                        })
                    })]
                }))
            })
        });
    dh.displayName = df;
    var dy = "TooltipArrow",
        db = et.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = nQ(e, ["__scopeTooltip"]),
                i = c2(n);
            return dg(dy, n).isInside ? null : (0, nV.jsx)(cz, eM(eU({}, i, r), {
                ref: t
            }))
        });

    function dx(e) {
        var t = e.position,
            n = e.hasBeak,
            r = void 0 === n || n,
            i = e.title,
            a = e.description,
            o = e.ariaLabel,
            u = e.delayDurationMs,
            l = e.children,
            s = e.open,
            c = e.onOpenChange,
            d = e.contentClassName,
            f = eA(t.split("-"), 2),
            h = f[0],
            p = f[1],
            m = null != o ? o : "string" == typeof i && null == a ? i : void 0,
            v = u3(r);
        return et.createElement(c9, {
            delayDuration: void 0 === u ? 500 : u
        }, et.createElement(dr, {
            open: s,
            onOpenChange: c
        }, l, et.createElement(dd, null, et.createElement(dh, eU({
            side: h,
            align: p,
            "aria-label": m,
            className: n$("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", d),
            sideOffset: 5
        }, v), r && et.createElement(db, {
            asChild: !0
        }, et.createElement(u1, null)), et.createElement("div", {
            className: "flex flex-col text-truncate-split"
        }, et.createElement("div", {
            className: "text-caption-medium content-inverse-default"
        }, i), a && et.createElement("div", {
            className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
        }, a))))))
    }

    function d_(e) {
        var t = e.children,
            n = e.asChild,
            r = e.className;
        return et.createElement(da, {
            asChild: n,
            className: r
        }, t)
    }
    db.displayName = dy;
    var dC = function(e) {
            var t = e.title,
                n = e.description,
                r = e.position;
            return en().createElement(dx, {
                position: void 0 === r ? "top-center" : r,
                title: t,
                description: n
            }, en().createElement(d_, {
                asChild: !0
            }, en().createElement("span", {
                role: "button",
                tabIndex: 0,
                "aria-label": t,
                className: "flex items-center content-muted",
                "data-testid": "label-tooltip-trigger"
            }, en().createElement(n5, {
                name: "icon-regular-circle-i",
                size: "Small"
            }))))
        },
        dw = ["Alt", "Control", "Meta", "Shift"],
        dA = {
            Standard: "bg-none",
            Contrast: "bg-shift-200",
            Utility: "bg-none"
        },
        dS = {
            Standard: "stroke-standard",
            Contrast: "stroke-none",
            Utility: "stroke-none"
        };

    function dP(e, t) {
        var n = eA(t, 2),
            r = n[0];
        return Math.min(n[1], Math.max(r, e))
    }
    var dT = et.createContext(void 0);

    function dR(e) {
        var t = et.useContext(dT);
        return e || t || "ltr"
    }
    var dN = et.forwardRef(function(e, t) {
        return (0, nV.jsx)(rm.span, eM(eU({}, e), {
            ref: t,
            style: eU({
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
    dN.displayName = "VisuallyHidden";
    var dI = [" ", "Enter", "ArrowUp", "ArrowDown"],
        dD = [" ", "Enter"],
        dB = "Select",
        dO = eA((v = (m = eA(rn(p = dB + "CollectionProvider"), 2))[0], g = m[1], y = (E = eA(v(p, {
            collectionRef: {
                current: null
            },
            itemMap: new Map
        }), 2))[0], b = E[1], (x = function(e) {
            var t = e.scope,
                n = e.children,
                r = en().useRef(null),
                i = en().useRef(new Map).current;
            return (0, nV.jsx)(y, {
                scope: t,
                itemMap: i,
                collectionRef: r,
                children: n
            })
        }).displayName = p, C = rf(_ = dB + "CollectionSlot"), (w = en().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = rt(t, b(_, n).collectionRef);
            return (0, nV.jsx)(C, {
                ref: i,
                children: r
            })
        })).displayName = _, S = "data-radix-collection-item", P = rf(A = dB + "CollectionItemSlot"), (T = en().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = nQ(e, ["scope", "children"]),
                a = en().useRef(null),
                o = rt(t, a),
                u = b(A, n);
            return en().useEffect(function() {
                return u.itemMap.set(a, eU({
                        ref: a
                    }, i)),
                    function() {
                        u.itemMap.delete(a)
                    }
            }), (0, nV.jsx)(P, eM(eU({}, em({}, S, "")), {
                ref: o,
                children: r
            }))
        })).displayName = A, [{
            Provider: x,
            Slot: w,
            ItemSlot: T
        }, function(e) {
            var t = b(dB + "CollectionConsumer", e);
            return en().useCallback(function() {
                var e = t.collectionRef.current;
                if (!e) return [];
                var n = Array.from(e.querySelectorAll("[".concat(S, "]")));
                return Array.from(t.itemMap.values()).sort(function(e, t) {
                    return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                })
            }, [t.collectionRef, t.itemMap])
        }, g]), 3),
        dU = dO[0],
        dM = dO[1],
        dF = eA(rn(dB, [dO[2], sy]), 2),
        dL = dF[0];
    dF[1];
    var dk = sy(),
        dH = eA(dL(dB), 2),
        dj = dH[0],
        dG = dH[1],
        dW = eA(dL(dB), 2),
        dV = dW[0],
        dX = dW[1],
        dz = function(e) {
            var t = e.__scopeSelect,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                a = e.onOpenChange,
                o = e.value,
                u = e.defaultValue,
                l = e.onValueChange,
                s = e.dir,
                c = e.name,
                d = e.autoComplete,
                f = e.disabled,
                h = e.required,
                p = e.form,
                m = dk(t),
                v = eA(et.useState(null), 2),
                g = v[0],
                E = v[1],
                y = eA(et.useState(null), 2),
                b = y[0],
                x = y[1],
                _ = eA(et.useState(!1), 2),
                C = _[0],
                w = _[1],
                A = dR(s),
                S = eA(rs({
                    prop: r,
                    defaultProp: i,
                    onChange: a
                }), 2),
                P = S[0],
                T = S[1],
                R = eA(rs({
                    prop: o,
                    defaultProp: u,
                    onChange: l
                }), 2),
                N = R[0],
                I = R[1],
                D = et.useRef(null),
                B = !g || p || !!g.closest("form"),
                O = eA(et.useState(new Set), 2),
                U = O[0],
                M = O[1],
                F = Array.from(U).map(function(e) {
                    return e.props.value
                }).join(";");
            return (0, nV.jsx)(sC, eM(eU({}, m), {
                children: (0, nV.jsxs)(dj, {
                    required: h,
                    scope: t,
                    trigger: g,
                    onTriggerChange: E,
                    valueNode: b,
                    onValueNodeChange: x,
                    valueNodeHasChildren: C,
                    onValueNodeHasChildrenChange: w,
                    contentId: ru(),
                    value: N,
                    onValueChange: I,
                    open: void 0 !== P && P,
                    onOpenChange: T,
                    dir: A,
                    triggerPointerDownPosRef: D,
                    disabled: f,
                    children: [(0, nV.jsx)(dU.Provider, {
                        scope: t,
                        children: (0, nV.jsx)(dV, {
                            scope: e.__scopeSelect,
                            onNativeOptionAdd: et.useCallback(function(e) {
                                M(function(t) {
                                    return new Set(t).add(e)
                                })
                            }, []),
                            onNativeOptionRemove: et.useCallback(function(e) {
                                M(function(t) {
                                    var n = new Set(t);
                                    return n.delete(e), n
                                })
                            }, []),
                            children: n
                        })
                    }), B ? (0, nV.jsxs)(f_, {
                        "aria-hidden": !0,
                        required: h,
                        tabIndex: -1,
                        name: c,
                        autoComplete: d,
                        value: N,
                        onChange: function(e) {
                            return I(e.target.value)
                        },
                        disabled: f,
                        form: p,
                        children: [void 0 === N ? (0, nV.jsx)("option", {
                            value: ""
                        }) : null, Array.from(U)]
                    }, F) : null]
                })
            }))
        };
    dz.displayName = dB;
    var dK = "SelectTrigger",
        dY = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.disabled,
                i = nQ(e, ["__scopeSelect", "disabled"]),
                a = dk(n),
                o = dG(dK, n),
                u = o.disabled || void 0 !== r && r,
                l = rt(t, o.onTriggerChange),
                s = dM(n),
                c = et.useRef("touch"),
                d = eA(fC(function(e) {
                    var t = s().filter(function(e) {
                            return !e.disabled
                        }),
                        n = t.find(function(e) {
                            return e.value === o.value
                        }),
                        r = fw(t, e, n);
                    void 0 !== r && o.onValueChange(r.value)
                }), 3),
                f = d[0],
                h = d[1],
                p = d[2],
                m = function(e) {
                    u || (o.onOpenChange(!0), p()), e && (o.triggerPointerDownPosRef.current = {
                        x: Math.round(e.pageX),
                        y: Math.round(e.pageY)
                    })
                };
            return (0, nV.jsx)(sA, eM(eU({
                asChild: !0
            }, a), {
                children: (0, nV.jsx)(rm.button, eM(eU({
                    type: "button",
                    role: "combobox",
                    "aria-controls": o.contentId,
                    "aria-expanded": o.open,
                    "aria-required": o.required,
                    "aria-autocomplete": "none",
                    dir: o.dir,
                    "data-state": o.open ? "open" : "closed",
                    disabled: u,
                    "data-disabled": u ? "" : void 0,
                    "data-placeholder": fx(o.value) ? "" : void 0
                }, i), {
                    ref: l,
                    onClick: n9(i.onClick, function(e) {
                        e.currentTarget.focus(), "mouse" !== c.current && m(e)
                    }),
                    onPointerDown: n9(i.onPointerDown, function(e) {
                        c.current = e.pointerType;
                        var t = e.target;
                        t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (m(e), e.preventDefault())
                    }),
                    onKeyDown: n9(i.onKeyDown, function(e) {
                        var t = "" !== f.current;
                        e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || h(e.key), (!t || " " !== e.key) && dI.includes(e.key) && (m(), e.preventDefault())
                    })
                }))
            }))
        });
    dY.displayName = dK;
    var dq = "SelectValue",
        dZ = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = (e.className, e.style, e.children),
                i = e.placeholder,
                a = nQ(e, ["__scopeSelect", "className", "style", "children", "placeholder"]),
                o = dG(dq, n),
                u = o.onValueNodeHasChildrenChange,
                l = void 0 !== r,
                s = rt(t, o.onValueNodeChange);
            return ri(function() {
                u(l)
            }, [u, l]), (0, nV.jsx)(rm.span, eM(eU({}, a), {
                ref: s,
                style: {
                    pointerEvents: "none"
                },
                children: fx(o.value) ? (0, nV.jsx)(nV.Fragment, {
                    children: void 0 === i ? "" : i
                }) : r
            }))
        });
    dZ.displayName = dq;
    var dQ = et.forwardRef(function(e, t) {
        e.__scopeSelect;
        var n = e.children,
            r = nQ(e, ["__scopeSelect", "children"]);
        return (0, nV.jsx)(rm.span, eM(eU({
            "aria-hidden": !0
        }, r), {
            ref: t,
            children: n || "▼"
        }))
    });
    dQ.displayName = "SelectIcon";
    var dJ = function(e) {
        return (0, nV.jsx)(rv, eU({
            asChild: !0
        }, e))
    };
    dJ.displayName = "SelectPortal";
    var d$ = "SelectContent",
        d0 = et.forwardRef(function(e, t) {
            var n = dG(d$, e.__scopeSelect),
                r = eA(et.useState(), 2),
                i = r[0],
                a = r[1];
            return (ri(function() {
                a(new DocumentFragment)
            }, []), n.open) ? (0, nV.jsx)(d4, eM(eU({}, e), {
                ref: t
            })) : i ? er.createPortal((0, nV.jsx)(d2, {
                scope: e.__scopeSelect,
                children: (0, nV.jsx)(dU.Slot, {
                    scope: e.__scopeSelect,
                    children: (0, nV.jsx)("div", {
                        children: e.children
                    })
                })
            }), i) : null
        });
    d0.displayName = d$;
    var d1 = eA(dL(d$), 2),
        d2 = d1[0],
        d3 = d1[1],
        d5 = rf("SelectContent.RemoveScroll"),
        d4 = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.position,
                i = void 0 === r ? "item-aligned" : r,
                a = e.onCloseAutoFocus,
                o = e.onEscapeKeyDown,
                u = e.onPointerDownOutside,
                l = e.side,
                s = e.sideOffset,
                c = e.align,
                d = e.alignOffset,
                f = e.arrowPadding,
                h = e.collisionBoundary,
                p = e.collisionPadding,
                m = e.sticky,
                v = e.hideWhenDetached,
                g = e.avoidCollisions,
                E = nQ(e, ["__scopeSelect", "position", "onCloseAutoFocus", "onEscapeKeyDown", "onPointerDownOutside", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "avoidCollisions"]),
                y = dG(d$, n),
                b = eA(et.useState(null), 2),
                x = b[0],
                _ = b[1],
                C = eA(et.useState(null), 2),
                w = C[0],
                A = C[1],
                S = rt(t, function(e) {
                    return _(e)
                }),
                P = eA(et.useState(null), 2),
                T = P[0],
                R = P[1],
                N = eA(et.useState(null), 2),
                I = N[0],
                D = N[1],
                B = dM(n),
                O = eA(et.useState(!1), 2),
                U = O[0],
                M = O[1],
                F = et.useRef(!1);
            et.useEffect(function() {
                if (x) return it(x)
            }, [x]), (0, ry.useFocusGuards)();
            var L = et.useCallback(function(e) {
                    var t = nJ(B().map(function(e) {
                            return e.ref.current
                        })),
                        n = t[0],
                        r = eA(t.slice(1).slice(-1), 1)[0],
                        i = document.activeElement,
                        a = !0,
                        o = !1,
                        u = void 0;
                    try {
                        for (var l, s = e[Symbol.iterator](); !(a = (l = s.next()).done); a = !0) {
                            var c = l.value;
                            if (c === i || (null == c || c.scrollIntoView({
                                    block: "nearest"
                                }), c === n && w && (w.scrollTop = 0), c === r && w && (w.scrollTop = w.scrollHeight), null == c || c.focus(), document.activeElement !== i)) return
                        }
                    } catch (e) {
                        o = !0, u = e
                    } finally {
                        try {
                            a || null == s.return || s.return()
                        } finally {
                            if (o) throw u
                        }
                    }
                }, [B, w]),
                k = et.useCallback(function() {
                    return L([T, x])
                }, [L, T, x]);
            et.useEffect(function() {
                U && k()
            }, [U, k]);
            var H = y.onOpenChange,
                j = y.triggerPointerDownPosRef;
            et.useEffect(function() {
                if (x) {
                    var e = {
                            x: 0,
                            y: 0
                        },
                        t = function(t) {
                            var n, r, i, a;
                            e = {
                                x: Math.abs(Math.round(t.pageX) - (null != (n = null == (i = j.current) ? void 0 : i.x) ? n : 0)),
                                y: Math.abs(Math.round(t.pageY) - (null != (r = null == (a = j.current) ? void 0 : a.y) ? r : 0))
                            }
                        },
                        n = function(n) {
                            e.x <= 10 && e.y <= 10 ? n.preventDefault() : x.contains(n.target) || H(!1), document.removeEventListener("pointermove", t), j.current = null
                        };
                    return null !== j.current && (document.addEventListener("pointermove", t), document.addEventListener("pointerup", n, {
                            capture: !0,
                            once: !0
                        })),
                        function() {
                            document.removeEventListener("pointermove", t), document.removeEventListener("pointerup", n, {
                                capture: !0
                            })
                        }
                }
            }, [x, H, j]), et.useEffect(function() {
                var e = function() {
                    return H(!1)
                };
                return window.addEventListener("blur", e), window.addEventListener("resize", e),
                    function() {
                        window.removeEventListener("blur", e), window.removeEventListener("resize", e)
                    }
            }, [H]);
            var G = eA(fC(function(e) {
                    var t = B().filter(function(e) {
                            return !e.disabled
                        }),
                        n = t.find(function(e) {
                            return e.ref.current === document.activeElement
                        }),
                        r = fw(t, e, n);
                    r && setTimeout(function() {
                        return r.ref.current.focus()
                    })
                }), 2),
                W = G[0],
                V = G[1],
                X = et.useCallback(function(e, t, n) {
                    var r = !F.current && !n;
                    (void 0 !== y.value && y.value === t || r) && (R(e), r && (F.current = !0))
                }, [y.value]),
                z = et.useCallback(function() {
                    return null == x ? void 0 : x.focus()
                }, [x]),
                K = et.useCallback(function(e, t, n) {
                    var r = !F.current && !n;
                    (void 0 !== y.value && y.value === t || r) && D(e)
                }, [y.value]),
                Y = "popper" === i ? d8 : d6,
                q = Y === d8 ? {
                    side: l,
                    sideOffset: s,
                    align: c,
                    alignOffset: d,
                    arrowPadding: f,
                    collisionBoundary: h,
                    collisionPadding: p,
                    sticky: m,
                    hideWhenDetached: v,
                    avoidCollisions: g
                } : {};
            return (0, nV.jsx)(d2, {
                scope: n,
                content: x,
                viewport: w,
                onViewportChange: A,
                itemRefCallback: X,
                selectedItem: T,
                onItemLeave: z,
                itemTextRefCallback: K,
                focusSelectedItem: k,
                selectedItemText: I,
                position: i,
                isPositioned: U,
                searchRef: W,
                children: (0, nV.jsx)(r5, {
                    as: d5,
                    allowPinchZoom: !0,
                    children: (0, nV.jsx)(rd.FocusScope, {
                        asChild: !0,
                        trapped: y.open,
                        onMountAutoFocus: function(e) {
                            e.preventDefault()
                        },
                        onUnmountAutoFocus: n9(a, function(e) {
                            var t;
                            null == (t = y.trigger) || t.focus({
                                preventScroll: !0
                            }), e.preventDefault()
                        }),
                        children: (0, nV.jsx)(rc.DismissableLayer, {
                            asChild: !0,
                            disableOutsidePointerEvents: !0,
                            onEscapeKeyDown: o,
                            onPointerDownOutside: u,
                            onFocusOutside: function(e) {
                                return e.preventDefault()
                            },
                            onDismiss: function() {
                                return y.onOpenChange(!1)
                            },
                            children: (0, nV.jsx)(Y, eM(eU({
                                role: "listbox",
                                id: y.contentId,
                                "data-state": y.open ? "open" : "closed",
                                dir: y.dir,
                                onContextMenu: function(e) {
                                    return e.preventDefault()
                                }
                            }, E, q), {
                                onPlaced: function() {
                                    return M(!0)
                                },
                                ref: S,
                                style: eU({
                                    display: "flex",
                                    flexDirection: "column",
                                    outline: "none"
                                }, E.style),
                                onKeyDown: n9(E.onKeyDown, function(e) {
                                    var t = e.ctrlKey || e.altKey || e.metaKey;
                                    if ("Tab" === e.key && e.preventDefault(), t || 1 !== e.key.length || V(e.key), ["ArrowUp", "ArrowDown", "Home", "End"].includes(e.key)) {
                                        var n = B().filter(function(e) {
                                            return !e.disabled
                                        }).map(function(e) {
                                            return e.ref.current
                                        });
                                        if (["ArrowUp", "End"].includes(e.key) && (n = n.slice().reverse()), ["ArrowUp", "ArrowDown"].includes(e.key)) {
                                            var r = e.target,
                                                i = n.indexOf(r);
                                            n = n.slice(i + 1)
                                        }
                                        setTimeout(function() {
                                            return L(n)
                                        }), e.preventDefault()
                                    }
                                })
                            }))
                        })
                    })
                })
            })
        });
    d4.displayName = "SelectContentImpl";
    var d6 = et.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.onPlaced,
            i = nQ(e, ["__scopeSelect", "onPlaced"]),
            a = dG(d$, n),
            o = d3(d$, n),
            u = eA(et.useState(null), 2),
            l = u[0],
            s = u[1],
            c = eA(et.useState(null), 2),
            d = c[0],
            f = c[1],
            h = rt(t, function(e) {
                return f(e)
            }),
            p = dM(n),
            m = et.useRef(!1),
            v = et.useRef(!0),
            g = o.viewport,
            E = o.selectedItem,
            y = o.selectedItemText,
            b = o.focusSelectedItem,
            x = et.useCallback(function() {
                if (a.trigger && a.valueNode && l && d && g && E && y) {
                    var e = a.trigger.getBoundingClientRect(),
                        t = d.getBoundingClientRect(),
                        n = a.valueNode.getBoundingClientRect(),
                        i = y.getBoundingClientRect();
                    if ("rtl" !== a.dir) {
                        var o = i.left - t.left,
                            u = n.left - o,
                            s = e.left - u,
                            c = e.width + s,
                            f = Math.max(c, t.width),
                            h = dP(u, [10, Math.max(10, window.innerWidth - 10 - f)]);
                        l.style.minWidth = c + "px", l.style.left = h + "px"
                    } else {
                        var v = t.right - i.right,
                            b = window.innerWidth - n.right - v,
                            x = window.innerWidth - e.right - b,
                            _ = e.width + x,
                            C = Math.max(_, t.width),
                            w = dP(b, [10, Math.max(10, window.innerWidth - 10 - C)]);
                        l.style.minWidth = _ + "px", l.style.right = w + "px"
                    }
                    var A = p(),
                        S = window.innerHeight - 20,
                        P = g.scrollHeight,
                        T = window.getComputedStyle(d),
                        R = parseInt(T.borderTopWidth, 10),
                        N = parseInt(T.paddingTop, 10),
                        I = parseInt(T.borderBottomWidth, 10),
                        D = R + N + P + parseInt(T.paddingBottom, 10) + I,
                        B = Math.min(5 * E.offsetHeight, D),
                        O = window.getComputedStyle(g),
                        U = parseInt(O.paddingTop, 10),
                        M = parseInt(O.paddingBottom, 10),
                        F = e.top + e.height / 2 - 10,
                        L = E.offsetHeight / 2,
                        k = R + N + (E.offsetTop + L);
                    if (k <= F) {
                        var H = A.length > 0 && E === A[A.length - 1].ref.current;
                        l.style.bottom = "0px";
                        var j = Math.max(S - F, L + (H ? M : 0) + (d.clientHeight - g.offsetTop - g.offsetHeight) + I);
                        l.style.height = k + j + "px"
                    } else {
                        var G = A.length > 0 && E === A[0].ref.current;
                        l.style.top = "0px";
                        var W = Math.max(F, R + g.offsetTop + (G ? U : 0) + L);
                        l.style.height = W + (D - k) + "px", g.scrollTop = k - F + g.offsetTop
                    }
                    l.style.margin = "".concat(10, "px 0"), l.style.minHeight = B + "px", l.style.maxHeight = S + "px", null == r || r(), requestAnimationFrame(function() {
                        return m.current = !0
                    })
                }
            }, [p, a.trigger, a.valueNode, l, d, g, E, y, a.dir, r]);
        ri(function() {
            return x()
        }, [x]);
        var _ = eA(et.useState(), 2),
            C = _[0],
            w = _[1];
        ri(function() {
            d && w(window.getComputedStyle(d).zIndex)
        }, [d]);
        var A = et.useCallback(function(e) {
            e && !0 === v.current && (x(), null == b || b(), v.current = !1)
        }, [x, b]);
        return (0, nV.jsx)(d7, {
            scope: n,
            contentWrapper: l,
            shouldExpandOnScrollRef: m,
            onScrollButtonChange: A,
            children: (0, nV.jsx)("div", {
                ref: s,
                style: {
                    display: "flex",
                    flexDirection: "column",
                    position: "fixed",
                    zIndex: C
                },
                children: (0, nV.jsx)(rm.div, eM(eU({}, i), {
                    ref: h,
                    style: eU({
                        boxSizing: "border-box",
                        maxHeight: "100%"
                    }, i.style)
                }))
            })
        })
    });
    d6.displayName = "SelectItemAlignedPosition";
    var d8 = et.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.align,
            i = e.collisionPadding,
            a = nQ(e, ["__scopeSelect", "align", "collisionPadding"]),
            o = dk(n);
        return (0, nV.jsx)(sN, eM(eU({}, o, a), {
            ref: t,
            align: void 0 === r ? "start" : r,
            collisionPadding: void 0 === i ? 10 : i,
            style: eU({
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
    d8.displayName = "SelectPopperPosition";
    var d9 = eA(dL(d$, {}), 2),
        d7 = d9[0],
        fe = d9[1],
        ft = "SelectViewport",
        fn = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.nonce,
                i = nQ(e, ["__scopeSelect", "nonce"]),
                a = d3(ft, n),
                o = fe(ft, n),
                u = rt(t, a.onViewportChange),
                l = et.useRef(0);
            return (0, nV.jsxs)(nV.Fragment, {
                children: [(0, nV.jsx)("style", {
                    dangerouslySetInnerHTML: {
                        __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                    },
                    nonce: r
                }), (0, nV.jsx)(dU.Slot, {
                    scope: n,
                    children: (0, nV.jsx)(rm.div, eM(eU({
                        "data-radix-select-viewport": "",
                        role: "presentation"
                    }, i), {
                        ref: u,
                        style: eU({
                            position: "relative",
                            flex: 1,
                            overflow: "hidden auto"
                        }, i.style),
                        onScroll: n9(i.onScroll, function(e) {
                            var t = e.currentTarget,
                                n = o.contentWrapper,
                                r = o.shouldExpandOnScrollRef;
                            if ((null == r ? void 0 : r.current) && n) {
                                var i = Math.abs(l.current - t.scrollTop);
                                if (i > 0) {
                                    var a = window.innerHeight - 20,
                                        u = Math.max(parseFloat(n.style.minHeight), parseFloat(n.style.height));
                                    if (u < a) {
                                        var s = u + i,
                                            c = Math.min(a, s),
                                            d = s - c;
                                        n.style.height = c + "px", "0px" === n.style.bottom && (t.scrollTop = d > 0 ? d : 0, n.style.justifyContent = "flex-end")
                                    }
                                }
                            }
                            l.current = t.scrollTop
                        })
                    }))
                })]
            })
        });
    fn.displayName = ft;
    var fr = "SelectGroup",
        fi = eA(dL(fr), 2),
        fa = fi[0],
        fo = fi[1];
    et.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nQ(e, ["__scopeSelect"]),
            i = ru();
        return (0, nV.jsx)(fa, {
            scope: n,
            id: i,
            children: (0, nV.jsx)(rm.div, eM(eU({
                role: "group",
                "aria-labelledby": i
            }, r), {
                ref: t
            }))
        })
    }).displayName = fr;
    var fu = "SelectLabel";
    et.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nQ(e, ["__scopeSelect"]),
            i = fo(fu, n);
        return (0, nV.jsx)(rm.div, eM(eU({
            id: i.id
        }, r), {
            ref: t
        }))
    }).displayName = fu;
    var fl = "SelectItem",
        fs = eA(dL(fl), 2),
        fc = fs[0],
        fd = fs[1],
        ff = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.value,
                i = e.disabled,
                a = void 0 !== i && i,
                o = e.textValue,
                u = nQ(e, ["__scopeSelect", "value", "disabled", "textValue"]),
                l = dG(fl, n),
                s = d3(fl, n),
                c = l.value === r,
                d = eA(et.useState(null != o ? o : ""), 2),
                f = d[0],
                h = d[1],
                p = eA(et.useState(!1), 2),
                m = p[0],
                v = p[1],
                g = rt(t, function(e) {
                    var t;
                    return null == (t = s.itemRefCallback) ? void 0 : t.call(s, e, r, a)
                }),
                E = ru(),
                y = et.useRef("touch"),
                b = function() {
                    a || (l.onValueChange(r), l.onOpenChange(!1))
                };
            if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
            return (0, nV.jsx)(fc, {
                scope: n,
                value: r,
                disabled: a,
                textId: E,
                isSelected: c,
                onItemTextChange: et.useCallback(function(e) {
                    h(function(t) {
                        var n;
                        return t || (null != (n = null == e ? void 0 : e.textContent) ? n : "").trim()
                    })
                }, []),
                children: (0, nV.jsx)(dU.ItemSlot, {
                    scope: n,
                    value: r,
                    disabled: a,
                    textValue: f,
                    children: (0, nV.jsx)(rm.div, eM(eU({
                        role: "option",
                        "aria-labelledby": E,
                        "data-highlighted": m ? "" : void 0,
                        "aria-selected": c && m,
                        "data-state": c ? "checked" : "unchecked",
                        "aria-disabled": a || void 0,
                        "data-disabled": a ? "" : void 0,
                        tabIndex: a ? void 0 : -1
                    }, u), {
                        ref: g,
                        onFocus: n9(u.onFocus, function() {
                            return v(!0)
                        }),
                        onBlur: n9(u.onBlur, function() {
                            return v(!1)
                        }),
                        onClick: n9(u.onClick, function() {
                            "mouse" !== y.current && b()
                        }),
                        onPointerUp: n9(u.onPointerUp, function() {
                            "mouse" === y.current && b()
                        }),
                        onPointerDown: n9(u.onPointerDown, function(e) {
                            y.current = e.pointerType
                        }),
                        onPointerMove: n9(u.onPointerMove, function(e) {
                            if (y.current = e.pointerType, a) {
                                var t;
                                null == (t = s.onItemLeave) || t.call(s)
                            } else "mouse" === y.current && e.currentTarget.focus({
                                preventScroll: !0
                            })
                        }),
                        onPointerLeave: n9(u.onPointerLeave, function(e) {
                            if (e.currentTarget === document.activeElement) {
                                var t;
                                null == (t = s.onItemLeave) || t.call(s)
                            }
                        }),
                        onKeyDown: n9(u.onKeyDown, function(e) {
                            var t;
                            ((null == (t = s.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (dD.includes(e.key) && b(), " " === e.key && e.preventDefault())
                        })
                    }))
                })
            })
        });
    ff.displayName = fl;
    var fh = "SelectItemText",
        fp = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = (e.className, e.style, nQ(e, ["__scopeSelect", "className", "style"])),
                i = dG(fh, n),
                a = d3(fh, n),
                o = fd(fh, n),
                u = dX(fh, n),
                l = eA(et.useState(null), 2),
                s = l[0],
                c = l[1],
                d = rt(t, function(e) {
                    return c(e)
                }, o.onItemTextChange, function(e) {
                    var t;
                    return null == (t = a.itemTextRefCallback) ? void 0 : t.call(a, e, o.value, o.disabled)
                }),
                f = null == s ? void 0 : s.textContent,
                h = et.useMemo(function() {
                    return (0, nV.jsx)("option", {
                        value: o.value,
                        disabled: o.disabled,
                        children: f
                    }, o.value)
                }, [o.disabled, o.value, f]),
                p = u.onNativeOptionAdd,
                m = u.onNativeOptionRemove;
            return ri(function() {
                return p(h),
                    function() {
                        return m(h)
                    }
            }, [p, m, h]), (0, nV.jsxs)(nV.Fragment, {
                children: [(0, nV.jsx)(rm.span, eM(eU({
                    id: o.textId
                }, r), {
                    ref: d
                })), o.isSelected && i.valueNode && !i.valueNodeHasChildren ? er.createPortal(r.children, i.valueNode) : null]
            })
        });
    fp.displayName = fh;
    var fm = "SelectItemIndicator",
        fv = et.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = nQ(e, ["__scopeSelect"]);
            return fd(fm, n).isSelected ? (0, nV.jsx)(rm.span, eM(eU({
                "aria-hidden": !0
            }, r), {
                ref: t
            })) : null
        });
    fv.displayName = fm;
    var fg = "SelectScrollUpButton";
    et.forwardRef(function(e, t) {
        var n = d3(fg, e.__scopeSelect),
            r = fe(fg, e.__scopeSelect),
            i = eA(et.useState(!1), 2),
            a = i[0],
            o = i[1],
            u = rt(t, r.onScrollButtonChange);
        return ri(function() {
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
        }, [n.viewport, n.isPositioned]), a ? (0, nV.jsx)(fy, eM(eU({}, e), {
            ref: u,
            onAutoScroll: function() {
                var e = n.viewport,
                    t = n.selectedItem;
                e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
            }
        })) : null
    }).displayName = fg;
    var fE = "SelectScrollDownButton";
    et.forwardRef(function(e, t) {
        var n = d3(fE, e.__scopeSelect),
            r = fe(fE, e.__scopeSelect),
            i = eA(et.useState(!1), 2),
            a = i[0],
            o = i[1],
            u = rt(t, r.onScrollButtonChange);
        return ri(function() {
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
        }, [n.viewport, n.isPositioned]), a ? (0, nV.jsx)(fy, eM(eU({}, e), {
            ref: u,
            onAutoScroll: function() {
                var e = n.viewport,
                    t = n.selectedItem;
                e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
            }
        })) : null
    }).displayName = fE;
    var fy = et.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.onAutoScroll,
            i = nQ(e, ["__scopeSelect", "onAutoScroll"]),
            a = d3("SelectScrollButton", n),
            o = et.useRef(null),
            u = dM(n),
            l = et.useCallback(function() {
                null !== o.current && (window.clearInterval(o.current), o.current = null)
            }, []);
        return et.useEffect(function() {
            return function() {
                return l()
            }
        }, [l]), ri(function() {
            var e, t = u().find(function(e) {
                return e.ref.current === document.activeElement
            });
            null == t || null == (e = t.ref.current) || e.scrollIntoView({
                block: "nearest"
            })
        }, [u]), (0, nV.jsx)(rm.div, eM(eU({
            "aria-hidden": !0
        }, i), {
            ref: t,
            style: eU({
                flexShrink: 0
            }, i.style),
            onPointerDown: n9(i.onPointerDown, function() {
                null === o.current && (o.current = window.setInterval(r, 50))
            }),
            onPointerMove: n9(i.onPointerMove, function() {
                var e;
                null == (e = a.onItemLeave) || e.call(a), null === o.current && (o.current = window.setInterval(r, 50))
            }),
            onPointerLeave: n9(i.onPointerLeave, function() {
                l()
            })
        }))
    });
    et.forwardRef(function(e, t) {
        e.__scopeSelect;
        var n = nQ(e, ["__scopeSelect"]);
        return (0, nV.jsx)(rm.div, eM(eU({
            "aria-hidden": !0
        }, n), {
            ref: t
        }))
    }).displayName = "SelectSeparator";
    var fb = "SelectArrow";

    function fx(e) {
        return "" === e || void 0 === e
    }
    et.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nQ(e, ["__scopeSelect"]),
            i = dk(n),
            a = dG(fb, n),
            o = d3(fb, n);
        return a.open && "popper" === o.position ? (0, nV.jsx)(sB, eM(eU({}, i, r), {
            ref: t
        })) : null
    }).displayName = fb;
    var f_ = et.forwardRef(function(e, t) {
        var n = e.value,
            r = nQ(e, ["value"]),
            i = et.useRef(null),
            a = rt(t, i),
            o = oJ(n);
        return et.useEffect(function() {
            var e = i.current,
                t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
            if (o !== n && t) {
                var r = new Event("change", {
                    bubbles: !0
                });
                t.call(e, n), e.dispatchEvent(r)
            }
        }, [o, n]), (0, nV.jsx)(dN, {
            asChild: !0,
            children: (0, nV.jsx)("select", eM(eU({}, r), {
                ref: a,
                defaultValue: n
            }))
        })
    });

    function fC(e) {
        var t = rl(e),
            n = et.useRef(""),
            r = et.useRef(0),
            i = et.useCallback(function(e) {
                var i = n.current + e;
                t(i),
                    function e(t) {
                        n.current = t, window.clearTimeout(r.current), "" !== t && (r.current = window.setTimeout(function() {
                            return e("")
                        }, 1e3))
                    }(i)
            }, [t]),
            a = et.useCallback(function() {
                n.current = "", window.clearTimeout(r.current)
            }, []);
        return et.useEffect(function() {
            return function() {
                return window.clearTimeout(r.current)
            }
        }, []), [n, i, a]
    }

    function fw(e, t, n) {
        var r, i, a = t.length > 1 && Array.from(t).every(function(e) {
                return e === t[0]
            }) ? t[0] : t,
            o = n ? e.indexOf(n) : -1,
            u = (r = e, i = Math.max(o, 0), r.map(function(e, t) {
                return r[(i + t) % r.length]
            }));
        1 === a.length && (u = u.filter(function(e) {
            return e !== n
        }));
        var l = u.find(function(e) {
            return e.textValue.toLowerCase().startsWith(a.toLowerCase())
        });
        return l !== n ? l : void 0
    }
    f_.displayName = "BubbleSelect";
    var fA = (0, et.createContext)(null),
        fS = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        fP = {
            XSmall: "padding-x-medium",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-large"
        },
        fT = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        fR = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        fN = {
            XSmall: "gap-xsmall",
            Small: "gap-small",
            Medium: "gap-small",
            Large: "gap-small"
        },
        fI = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        fD = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        };
    (0, et.forwardRef)(function(e, t) {
        var n = e.label,
            r = e.labelTooltip,
            i = e.ariaLabelledBy,
            a = e.ariaLabel,
            o = e.className,
            u = e.size,
            l = e.variant,
            s = void 0 === l ? "Standard" : l,
            c = e.value,
            d = e.placeholder,
            f = e.isDisabled,
            h = e.hasError,
            p = e.hint,
            m = e.onValueChange,
            v = e.onOpenChange,
            g = e.children,
            E = oK(),
            y = eA((0, et.useState)(!1), 2),
            b = y[0],
            x = y[1],
            _ = eA((0, et.useState)(!1), 2),
            C = _[0],
            w = _[1],
            A = void 0 !== c && "" !== c || b;
        (0, et.useEffect)(function() {
            var e = function(e) {
                    e.metaKey || e.ctrlKey || e.altKey || dw.includes(e.key) || w(!0)
                },
                t = function() {
                    return w(!1)
                };
            return window.addEventListener("keydown", e, !0), window.addEventListener("pointerdown", t, !0),
                function() {
                    window.removeEventListener("keydown", e, !0), window.removeEventListener("pointerdown", t, !0)
                }
        }, []);
        var S = (0, et.useMemo)(function() {
                return {
                    size: u,
                    hasSelection: A,
                    isKeyboardNavigation: C
                }
            }, [u, A, C]),
            P = n ? en().createElement("span", {
                id: E,
                className: n$(fT[u], "content-emphasis")
            }, n) : null;
        return en().createElement(fA.Provider, {
            value: S
        }, en().createElement("div", {
            className: n$("flex flex-col", f && ["opacity-[0.5]", "pointer-events-none"], fN[u], o)
        }, P && (r ? en().createElement("div", {
            className: "flex items-center gap-xsmall"
        }, P, en().createElement(dC, r)) : P), en().createElement(dz, {
            value: c,
            disabled: f,
            onValueChange: function(e) {
                void 0 === c && x(!0), null == m || m(e)
            },
            onOpenChange: v
        }, en().createElement(dY, {
            onPointerDownCapture: function() {
                return w(!1)
            },
            className: n$("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", dA[s], dS[s], fI[u], fD[u], fP[u], fR[u], h ? "stroke-system-alert" : "stroke-contrast-alpha", C && (h ? "focus-visible:stroke-system-alert" : "focus-visible:stroke-system-emphasis"), A ? "content-emphasis" : "content-default"),
            ref: t,
            "aria-labelledby": n ? E : i,
            "aria-label": a
        }, en().createElement(n2, null), en().createElement("div", {
            className: "grow-1 text-truncate-split text-align-x-left"
        }, en().createElement(dZ, {
            placeholder: d
        })), en().createElement(dQ, {
            className: n$(fS[u], "icon icon-regular-chevron-large-down")
        })), en().createElement(dJ, null, en().createElement(d0, {
            position: "popper",
            onPointerMoveCapture: function() {
                return w(!1)
            },
            className: "padding-y-small foundation-web-portal-zindex",
            style: {
                maxHeight: "var(--radix-select-content-available-height)"
            }
        }, g))), p && en().createElement("span", {
            className: n$("text-caption-small", {
                "content-system-alert": h,
                "content-default": !h
            })
        }, p)))
    }).displayName = "Dropdown";
    al(Map);
    var fB = "rovingFocusGroup.onEntryFocus",
        fO = {
            bubbles: !1,
            cancelable: !0
        },
        fU = "RovingFocusGroup",
        fM = eA((I = (N = eA(rn(R = fU + "CollectionProvider"), 2))[0], D = N[1], O = (B = eA(I(R, {
            collectionRef: {
                current: null
            },
            itemMap: new Map
        }), 2))[0], U = B[1], (M = function(e) {
            var t = e.scope,
                n = e.children,
                r = en().useRef(null),
                i = en().useRef(new Map).current;
            return (0, nV.jsx)(O, {
                scope: t,
                itemMap: i,
                collectionRef: r,
                children: n
            })
        }).displayName = R, L = iF(F = fU + "CollectionSlot"), (k = en().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = rt(t, U(F, n).collectionRef);
            return (0, nV.jsx)(L, {
                ref: i,
                children: r
            })
        })).displayName = F, j = "data-radix-collection-item", G = iF(H = fU + "CollectionItemSlot"), (W = en().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = nQ(e, ["scope", "children"]),
                a = en().useRef(null),
                o = rt(t, a),
                u = U(H, n);
            return en().useEffect(function() {
                return u.itemMap.set(a, eU({
                        ref: a
                    }, i)),
                    function() {
                        u.itemMap.delete(a)
                    }
            }), (0, nV.jsx)(G, eM(eU({}, em({}, j, "")), {
                ref: o,
                children: r
            }))
        })).displayName = H, [{
            Provider: M,
            Slot: k,
            ItemSlot: W
        }, function(e) {
            var t = U(fU + "CollectionConsumer", e);
            return en().useCallback(function() {
                var e = t.collectionRef.current;
                if (!e) return [];
                var n = Array.from(e.querySelectorAll("[".concat(j, "]")));
                return Array.from(t.itemMap.values()).sort(function(e, t) {
                    return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                })
            }, [t.collectionRef, t.itemMap])
        }, D]), 3),
        fF = fM[0],
        fL = fM[1],
        fk = eA(rn(fU, [fM[2]]), 2),
        fH = fk[0];
    fk[1];
    var fj = eA(fH(fU), 2),
        fG = fj[0],
        fW = fj[1],
        fV = et.forwardRef(function(e, t) {
            return (0, nV.jsx)(fF.Provider, {
                scope: e.__scopeRovingFocusGroup,
                children: (0, nV.jsx)(fF.Slot, {
                    scope: e.__scopeRovingFocusGroup,
                    children: (0, nV.jsx)(fX, eM(eU({}, e), {
                        ref: t
                    }))
                })
            })
        });
    fV.displayName = fU;
    var fX = et.forwardRef(function(e, t) {
            var n = e.__scopeRovingFocusGroup,
                r = e.orientation,
                i = e.loop,
                a = e.dir,
                o = e.currentTabStopId,
                u = e.defaultCurrentTabStopId,
                l = e.onCurrentTabStopIdChange,
                s = e.onEntryFocus,
                c = e.preventScrollOnEntryFocus,
                d = void 0 !== c && c,
                f = nQ(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                h = et.useRef(null),
                p = rt(t, h),
                m = dR(a),
                v = eA(oQ({
                    prop: o,
                    defaultProp: null != u ? u : null,
                    onChange: l,
                    caller: fU
                }), 2),
                g = v[0],
                E = v[1],
                y = eA(et.useState(!1), 2),
                b = y[0],
                x = y[1],
                _ = rl(s),
                C = fL(n),
                w = et.useRef(!1),
                A = eA(et.useState(0), 2),
                S = A[0],
                P = A[1];
            return et.useEffect(function() {
                var e = h.current;
                if (e) return e.addEventListener(fB, _),
                    function() {
                        return e.removeEventListener(fB, _)
                    }
            }, [_]), (0, nV.jsx)(fG, {
                scope: n,
                orientation: r,
                dir: m,
                loop: void 0 !== i && i,
                currentTabStopId: g,
                onItemFocus: et.useCallback(function(e) {
                    return E(e)
                }, [E]),
                onItemShiftTab: et.useCallback(function() {
                    return x(!0)
                }, []),
                onFocusableItemAdd: et.useCallback(function() {
                    return P(function(e) {
                        return e + 1
                    })
                }, []),
                onFocusableItemRemove: et.useCallback(function() {
                    return P(function(e) {
                        return e - 1
                    })
                }, []),
                children: (0, nV.jsx)(iH.div, eM(eU({
                    tabIndex: b || 0 === S ? -1 : 0,
                    "data-orientation": r
                }, f), {
                    ref: p,
                    style: eU({
                        outline: "none"
                    }, e.style),
                    onMouseDown: oq(e.onMouseDown, function() {
                        w.current = !0
                    }),
                    onFocus: oq(e.onFocus, function(e) {
                        var t = !w.current;
                        if (e.target === e.currentTarget && t && !b) {
                            var n = new CustomEvent(fB, fO);
                            if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                var r = C().filter(function(e) {
                                    return e.focusable
                                });
                                fq([r.find(function(e) {
                                    return e.active
                                }), r.find(function(e) {
                                    return e.id === g
                                })].concat(eP(r)).filter(Boolean).map(function(e) {
                                    return e.ref.current
                                }), d)
                            }
                        }
                        w.current = !1
                    }),
                    onBlur: oq(e.onBlur, function() {
                        return x(!1)
                    })
                }))
            })
        }),
        fz = "RovingFocusGroupItem",
        fK = et.forwardRef(function(e, t) {
            var n = e.__scopeRovingFocusGroup,
                r = e.focusable,
                i = void 0 === r || r,
                a = e.active,
                o = e.tabStopId,
                u = e.children,
                l = nQ(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                s = ru(),
                c = o || s,
                d = fW(fz, n),
                f = d.currentTabStopId === c,
                h = fL(n),
                p = d.onFocusableItemAdd,
                m = d.onFocusableItemRemove,
                v = d.currentTabStopId;
            return et.useEffect(function() {
                if (i) return p(),
                    function() {
                        return m()
                    }
            }, [i, p, m]), (0, nV.jsx)(fF.ItemSlot, {
                scope: n,
                id: c,
                focusable: i,
                active: void 0 !== a && a,
                children: (0, nV.jsx)(iH.span, eM(eU({
                    tabIndex: f ? 0 : -1,
                    "data-orientation": d.orientation
                }, l), {
                    ref: t,
                    onMouseDown: oq(e.onMouseDown, function(e) {
                        i ? d.onItemFocus(c) : e.preventDefault()
                    }),
                    onFocus: oq(e.onFocus, function() {
                        return d.onItemFocus(c)
                    }),
                    onKeyDown: oq(e.onKeyDown, function(e) {
                        if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                        if (e.target === e.currentTarget) {
                            var t = function(e, t, n) {
                                var r, i = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(i)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(i))) return fY[i]
                            }(e, d.orientation, d.dir);
                            if (void 0 !== t) {
                                if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
                                e.preventDefault();
                                var n = h().filter(function(e) {
                                    return e.focusable
                                }).map(function(e) {
                                    return e.ref.current
                                });
                                if ("last" === t) n.reverse();
                                else if ("prev" === t || "next" === t) {
                                    "prev" === t && n.reverse();
                                    var r, i, a = n.indexOf(e.currentTarget);
                                    n = d.loop ? (r = n, i = a + 1, r.map(function(e, t) {
                                        return r[(i + t) % r.length]
                                    })) : n.slice(a + 1)
                                }
                                setTimeout(function() {
                                    return fq(n)
                                })
                            }
                        }
                    }),
                    children: "function" == typeof u ? u({
                        isCurrentTabStop: f,
                        hasTabStop: null != v
                    }) : u
                }))
            })
        });
    fK.displayName = fz;
    var fY = {
        ArrowLeft: "prev",
        ArrowUp: "prev",
        ArrowRight: "next",
        ArrowDown: "next",
        PageUp: "first",
        Home: "first",
        PageDown: "last",
        End: "last"
    };

    function fq(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
            n = document.activeElement,
            r = !0,
            i = !1,
            a = void 0;
        try {
            for (var o, u = e[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                var l = o.value;
                if (l === n || (l.focus({
                        preventScroll: t
                    }), document.activeElement !== n)) return
            }
        } catch (e) {
            i = !0, a = e
        } finally {
            try {
                r || null == u.return || u.return()
            } finally {
                if (i) throw a
            }
        }
    }
    var fZ = {
            XSmall: "radius-medium",
            Small: "radius-large",
            Medium: "radius-large",
            Large: "radius-large"
        },
        fQ = {
            XSmall: "padding-xsmall",
            Small: "padding-small",
            Medium: "padding-small",
            Large: "padding-small"
        },
        fJ = {
            XSmall: "padding-x-small",
            Small: "padding-x-small",
            Medium: "padding-x-[var(--size-250)]",
            Large: "padding-x-[var(--size-350)]"
        },
        f$ = {
            XSmall: "padding-right-small",
            Small: "padding-right-small",
            Medium: "padding-right-[var(--size-250)]",
            Large: "padding-right-[var(--size-350)]"
        },
        f0 = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-small",
            Medium: "padding-y-small",
            Large: "padding-y-medium"
        },
        f1 = {
            XSmall: "gap-x-[var(--size-150)]",
            Small: "gap-x-[var(--size-150)]",
            Medium: "gap-x-[var(--size-150)]",
            Large: "gap-x-small"
        },
        f2 = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-500",
            Large: "size-600"
        },
        f3 = {
            XSmall: "Small",
            Small: "Medium",
            Medium: "Medium",
            Large: "Large"
        },
        f5 = {
            XSmall: "Small",
            Small: "Medium",
            Medium: "Medium",
            Large: "Large"
        },
        f4 = {
            XSmall: "Small",
            Small: "Small",
            Medium: "Medium",
            Large: "Large"
        },
        f6 = {
            XSmall: "min-height-600",
            Small: "min-height-800",
            Medium: "min-height-1000",
            Large: "min-height-1200"
        },
        f8 = {
            XSmall: "gap-y-xxsmall",
            Small: "gap-y-xxsmall",
            Medium: "gap-y-xsmall",
            Large: "gap-y-xsmall"
        },
        f9 = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        f7 = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-small",
            Large: "text-body-medium"
        },
        he = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        ht = {
            XSmall: "width-500",
            Small: "width-600",
            Medium: "width-700",
            Large: "width-800"
        },
        hn = {
            XSmall: "height-400",
            Small: "height-400",
            Medium: "height-500",
            Large: "height-600"
        },
        hr = "height-[1lh]",
        hi = function(e) {
            var t = e.children;
            return en().createElement("span", {
                className: n$("flex items-center shrink-0", hr)
            }, t)
        },
        ha = function(e, t, n) {
            if (null == e || !1 === e) return null;
            var r = en().isValidElement(e) && (e.type === hm || e.type === n5),
                i = en().isValidElement(e) && e.type === n5 ? en().cloneElement(e, {
                    size: f5[t]
                }) : e,
                a = en().createElement("span", {
                    "data-testid": "foundation-web-menu-leading",
                    className: n$("inline-flex shrink-0 items-center justify-center", r && f2[t])
                }, i);
            return n ? en().createElement(hi, null, a) : a
        },
        ho = {
            XSmall: "Small",
            Small: "Small",
            Medium: "Medium",
            Large: "Large"
        },
        hu = en().forwardRef(function(e, t) {
            var n = nJ([e, t]),
                r = n[0],
                i = n.slice(1),
                a = r.size,
                o = r.className,
                u = nQ(r, ["size", "className"]),
                l = eA(i, 1)[0];
            return en().createElement(n5, eU({
                ref: l,
                name: "icon-regular-check",
                size: ho[a],
                className: n$("content-emphasis", o)
            }, u))
        });
    hu.displayName = "CheckIcon";
    var hl = function(e) {
            var t = e.size,
                n = e.mode,
                r = e.checked,
                i = e.hasDescription;
            return en().createElement("span", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-menu-item-check",
                className: n$("flex items-center justify-center shrink-0", n$(ht[t], i ? hr : hn[t]))
            }, "dropdown" === n ? en().createElement(fv, {
                asChild: !0
            }, en().createElement(hu, {
                size: t
            })) : r && en().createElement(hu, {
                size: t
            }))
        },
        hs = (0, et.createContext)(null),
        hc = (0, et.createContext)(null),
        hd = (0, et.createContext)(!1),
        hf = function() {
            var e = (0, et.useContext)(hs);
            if (!e) throw Error("Menu components must be used within a Menu");
            return e
        },
        hh = function(e) {
            var t, n = e.children,
                r = e.className,
                i = e.size,
                a = (0, et.useContext)(fA),
                o = a ? "dropdown" : "standalone",
                u = null != (t = null != i ? i : null == a ? void 0 : a.size) ? t : "Medium",
                l = eA((0, et.useState)(0), 2),
                s = l[0],
                c = l[1],
                d = (0, et.useCallback)(function() {
                    return c(function(e) {
                            return e + 1
                        }),
                        function() {
                            return c(function(e) {
                                return e - 1
                            })
                        }
                }, []),
                f = "standalone" === o && s > 0,
                h = (0, et.useContext)(hd),
                p = (0, et.useMemo)(function() {
                    return {
                        size: u,
                        mode: o,
                        hasCheckedItem: f,
                        registerCheckedItem: d
                    }
                }, [u, o, f, d]),
                m = n$("foundation-web-menu bg-surface-200 stroke-standard stroke-default shadow-transient-high", fZ[u], fQ[u], "[box-sizing:border-box]", r),
                v = "standalone" === o ? en().createElement(fV, {
                    asChild: !0,
                    orientation: "vertical",
                    loop: !0
                }, en().createElement("div", {
                    role: h ? "none" : "menu",
                    tabIndex: -1,
                    className: m
                }, n)) : en().createElement("div", {
                    className: m
                }, n);
            return en().createElement(hs.Provider, {
                value: p
            }, "dropdown" === o ? en().createElement(fn, {
                asChild: !0,
                style: {
                    width: "var(--radix-popper-anchor-width)"
                }
            }, v) : v)
        },
        hp = function(e) {
            var t, n, r, i = e.value,
                a = e.leading,
                o = e.title,
                u = e.description,
                l = e.trailing,
                s = e.isChecked,
                c = void 0 !== s && s,
                d = e.disabled,
                f = e.className,
                h = e.onSelect,
                p = e.asChild,
                m = e.children,
                v = nQ(e, ["value", "leading", "title", "description", "trailing", "isChecked", "disabled", "className", "onSelect", "asChild", "children"]),
                g = hf(),
                E = g.size,
                y = g.mode,
                b = g.hasCheckedItem,
                x = g.registerCheckedItem,
                _ = (0, et.useContext)(fA);
            (0, et.useLayoutEffect)(function() {
                if ("standalone" === y && c) return x()
            }, [y, c, x]);
            var C = "a" !== v.as && void 0 !== v.submenu,
                w = "standalone" === y && C,
                A = (0, et.useContext)(hc),
                S = eA((0, et.useState)(!1), 2),
                P = S[0],
                T = S[1],
                R = (0, et.useCallback)(function() {
                    T(!1), null == A || A()
                }, [A]);
            if ("dropdown" === y && C) throw Error("MenuItem `submenu` is only supported in a standalone Menu.");
            var N = "dropdown" === y && (null == _ ? void 0 : _.hasSelection) === !0 || "standalone" === y && b,
                I = n$(n1, "foundation-web-menu-item flex content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full [box-sizing:border-box]", u ? "items-start" : "items-center", "dropdown" === y && !(null == _ ? void 0 : _.isKeyboardNavigation) && "focus-visible:outline-none", f9[E], f6[E], N ? "padding-left-none" : fJ[E], N && f$[E], f0[E], N ? void 0 : f1[E], he[E], d && "opacity-[0.5]", d && "pointer-events-none", f),
                D = "dropdown" === y ? "group-data-[highlighted]/interactable:bg-[var(--color-state-hover)]" : void 0,
                B = en().createElement("span", {
                    className: "foundation-web-menu-item-title min-width-0 text-no-wrap text-truncate-split content-emphasis"
                }, o);
            switch (y) {
                case "dropdown":
                    B = en().createElement(fp, {
                        asChild: !0
                    }, B);
                    break;
                case "standalone":
                    break;
                default:
                    console.error("Invalid menu mode:", y)
            }
            var O = en().createElement(en().Fragment, null, ha(a, E, !!u), en().createElement("div", {
                    className: n$("grow-1 min-width-0 flex flex-col", f8[E])
                }, B, u && en().createElement("div", {
                    className: n$("foundation-web-menu-item-description content-muted min-width-0", f7[E])
                }, u)), (t = w ? en().createElement(n5, {
                    className: "content-emphasis",
                    "data-testid": "foundation-web-menu-item-chevron",
                    name: "icon-regular-chevron-small-right",
                    size: f4[E]
                }) : l, u && null != t ? en().createElement(hi, null, t) : t)),
                U = function(e) {
                    return en().createElement(en().Fragment, null, !d && en().createElement(n2, {
                        className: D
                    }), N && en().createElement(hl, {
                        size: E,
                        mode: y,
                        checked: c,
                        hasDescription: !!u
                    }), N ? en().createElement("div", {
                        "data-testid": "foundation-web-menu-item-row",
                        className: n$("flex grow-1 min-width-0", u ? "items-start" : "items-center", f1[E])
                    }, e) : e)
                },
                M = U(O);
            "standalone" === y && (n = b ? "menuitemcheckbox" : "menuitem");
            var F = "standalone" === y && b ? c : void 0,
                L = function(e) {
                    if (!d) {
                        if (w) {
                            e.preventDefault(), T(function(e) {
                                return !e
                            });
                            return
                        }
                        null == h || h(e), null == A || A()
                    }
                },
                k = function(e) {
                    var t;
                    null == (t = v.onKeyDown) || t.call(v, e), e.defaultPrevented || d || !w || "ArrowRight" !== e.key || (e.preventDefault(), T(!0))
                };
            if (p) {
                v.as;
                var H = nQ(v, ["as"]),
                    j = en().Children.only(m),
                    G = void 0 === o && j.props.children;
                r = en().createElement(i5, eM(eU({}, H), {
                    role: n,
                    "aria-checked": F,
                    "aria-disabled": d || void 0,
                    "aria-haspopup": w ? "menu" : void 0,
                    className: I,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: d ? void 0 : L,
                    onKeyDown: k
                }), G ? en().cloneElement(j, {}, U(j.props.children)) : en().cloneElement(j, {}, M))
            } else if ("a" === v.as) {
                v.as;
                var W = v.href,
                    V = nQ(v, ["as", "href"]);
                r = en().createElement("a", eM(eU({}, V), {
                    role: n,
                    "aria-checked": F,
                    "aria-disabled": d,
                    href: d ? void 0 : W,
                    className: I,
                    style: {
                        outlineOffset: 0,
                        textDecoration: "none"
                    },
                    onClick: d ? void 0 : L,
                    onKeyDown: k
                }), M)
            } else {
                v.as;
                var X = nQ(v, ["as"]);
                r = en().createElement("button", eM(eU({
                    type: "button"
                }, X), {
                    role: n,
                    "aria-checked": F,
                    "aria-disabled": d,
                    "aria-haspopup": w ? "menu" : void 0,
                    className: I,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: d ? void 0 : L,
                    onKeyDown: k
                }), M)
            }
            if ("dropdown" === y) return en().createElement(ff, {
                value: i,
                disabled: d,
                asChild: !0
            }, r);
            var z = en().createElement(fK, {
                asChild: !0,
                focusable: !d,
                tabStopId: i
            }, r);
            return w && !d ? en().createElement(s7, {
                open: P,
                onOpenChange: T
            }, en().createElement(ce, {
                asChild: !0
            }, z), en().createElement(ct, {
                side: "right",
                align: "start",
                role: "menu",
                "aria-label": null != o ? o : i,
                onKeyDown: function(e) {
                    "ArrowLeft" === e.key && (e.preventDefault(), e.stopPropagation(), T(!1))
                }
            }, en().createElement(hd.Provider, {
                value: !0
            }, en().createElement(hc.Provider, {
                value: R
            }, v.submenu)))) : z
        },
        hm = function(e) {
            var t = e.type,
                n = e.src,
                r = e.alt,
                i = hf().size,
                a = eA((0, et.useState)(), 2),
                o = a[0],
                u = a[1];
            if ("Media" === t) {
                var l = !!n && n !== o;
                return en().createElement("span", {
                    "data-testid": "foundation-web-menu-leading-media",
                    className: n$("inline-flex shrink-0 [overflow:hidden] radius-xsmall bg-shift-200", f2[i])
                }, l ? en().createElement("img", {
                    alt: null != r ? r : "",
                    className: "size-full [object-fit:cover]",
                    src: n,
                    onError: function() {
                        return u(n)
                    }
                }) : null)
            }
            return en().createElement(cf, {
                alt: r,
                size: f3[i],
                src: n
            })
        },
        hv = window.Roblox["core-scripts"].guac,
        hg = null;

    function hE() {
        return hg || (hg = (0, hv.callBehaviour)("app-policy").catch(function() {
            return null
        })), hg
    }
    var hy = [t8, "Product", "Private Server", t7, "Place"],
        hb = function(e) {
            var t = e.translate,
                n = e.assetType,
                r = hy.includes(n),
                i = eA((0, et.useState)(!1), 2),
                a = i[0],
                o = i[1];
            if ((0, et.useEffect)(function() {
                    var e = !1;
                    return ec(function() {
                            var e;
                            return ev(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return [4, hE()];
                                    case 1:
                                        return [2, {
                                            showMarketplace: (null == (e = t.sent()) ? void 0 : e.showInContextPersonalizedRecommendationsMarketplaceBuyRobux) === !0,
                                            showExperienceDetails: (null == e ? void 0 : e.showInContextPersonalizedRecommendationsExperienceDetailsBuyRobux) === !0
                                        }]
                                }
                            })
                        })().then(function(t) {
                            e || o(r ? t.showExperienceDetails : t.showMarketplace)
                        }).catch(function() {}),
                        function() {
                            e = !0
                        }
                }, [r]), !a) return null;
            var u = t("Action.ContentPersonalization") || "Content personalization";
            return (0, nV.jsxs)(s7, {
                children: [(0, nV.jsx)(ce, {
                    asChild: !0,
                    children: (0, nV.jsx)(cc, {
                        className: "bg-none shrink-0",
                        icon: "icon-regular-three-dots-horizontal",
                        ariaLabel: u,
                        variant: "Utility",
                        size: "Small"
                    })
                }), (0, nV.jsx)(ct, {
                    side: "bottom",
                    align: "end",
                    ariaLabel: u,
                    children: (0, nV.jsx)(hh, {
                        size: "Medium",
                        children: (0, nV.jsx)(hp, {
                            value: "personalized-recommendations",
                            as: "a",
                            href: "/my/account#!/personalized-recommendations",
                            title: u,
                            leading: (0, nV.jsx)(n5, {
                                name: "icon-regular-gear"
                            })
                        })
                    })
                })]
            })
        },
        hx = function(e) {
            var t = e.robuxAmount,
                n = e.price;
            return (0, nV.jsx)("div", {
                className: "rounded-xxlarge radius-medium border padding-medium",
                style: {
                    borderColor: "var(--content-action-standard)"
                },
                children: (0, nV.jsxs)("div", {
                    className: "flex flex-row items-center justify-between gap-medium",
                    children: [(0, nV.jsxs)("div", {
                        className: "flex flex-row items-center",
                        children: [(0, nV.jsx)("span", {
                            className: "icon-robux-16x16"
                        }), (0, nV.jsx)("span", {
                            className: "text-heading-small margin-left-xsmall",
                            children: (0, nH.formatNumber)(t)
                        })]
                    }), (0, nV.jsx)("div", {
                        className: "text-label-large",
                        children: n
                    })]
                })
            })
        },
        h_ = function(e, t) {
            (0, et.useEffect)(function() {
                t && oH("".concat("RenderTracking", "-").concat("Purchase", "-").concat(e))
            }, [t])
        },
        hC = function(e) {
            var t, n, r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, C, w, A, S, P, T, R, N, I, D, B, O, U, M, F, L = e.translate,
                k = e.expectedPrice,
                H = e.thumbnail,
                j = e.assetName,
                G = e.assetType,
                W = e.onAction,
                V = e.onCancel,
                X = e.loading,
                z = e.currentRobuxBalance,
                K = e.open,
                Y = void 0 !== K && K,
                q = e.robuxPackageAmount,
                Z = e.robuxPackagePrice,
                Q = e.priceSuffix,
                J = e.title,
                $ = e.discountInformation,
                ee = e.collectibleItemId,
                er = e.rentalOptionDays,
                ei = e.isLimited,
                ea = e.packageLoading,
                eo = void 0 !== ea && ea,
                eu = e.onRefetchPackage,
                el = e.onAcceptOffers,
                es = e.onDirectPurchase,
                ed = (0, et.useCallback)(function(e) {
                    null == eu || eu(null != e ? e : k)
                }, [eu, k]),
                ef = (l = void 0 === (u = (o = {
                    collectibleItemId: void 0 === ee ? null : ee,
                    rentalOptionDays: void 0 === er ? null : er,
                    expectedPrice: k,
                    isLimitedItem: void 0 !== ei && ei,
                    open: Y,
                    onPriceResolved: ed
                }).collectibleItemId) ? null : u, c = void 0 === (s = o.rentalOptionDays) ? null : s, d = o.expectedPrice, f = o.isLimitedItem, p = void 0 !== (h = o.open) && h, m = o.onPriceResolved, v = null != d && d <= 0 || void 0 !== f && f, E = (g = eA((0, et.useState)([]), 2))[0], y = g[1], b = (0, et.useRef)([]), (0, et.useEffect)(function() {
                    b.current = E
                }, [E]), _ = (x = eA((0, et.useState)(), 2))[0], C = x[1], A = (w = eA((0, et.useState)(void 0), 2))[0], S = w[1], T = (P = eA((0, et.useState)(), 2))[0], R = P[1], I = (N = eA((0, et.useState)(!1), 2))[0], D = N[1], B = (0, et.useRef)(0), O = (0, et.useRef)(m), (0, et.useEffect)(function() {
                    O.current = m
                }, [m]), U = (0, et.useCallback)(function(e) {
                    return ec(function() {
                        var t, n, r, i, a, o, u, s, d, f;
                        return ev(this, function(h) {
                            var p, m, g, E;
                            switch (h.label) {
                                case 0:
                                    if (!l || v) return [2];
                                    t = B.current + 1, B.current = t, D(!0), h.label = 1;
                                case 1:
                                    return h.trys.push([1, , 3, 4]), [4, (m = eU({
                                        featureKey: "MARKETPLACE_CART",
                                        items: [null != (p = null == c ? null : c <= 0 ? c : null) && p > 0 ? {
                                            collectibleItemId: l,
                                            rentalDays: p
                                        } : {
                                            collectibleItemId: l,
                                            isPermanent: !0
                                        }]
                                    }, (null == e ? void 0 : e.length) ? {
                                        unselectedOffers: e
                                    } : {}), ec(function() {
                                        var e, t, n;
                                        return ev(this, function(r) {
                                            switch (r.label) {
                                                case 0:
                                                    e = {
                                                        url: "".concat(eG.EnvironmentUrls.apiGatewayUrl, "/marketplace-sales/v1/cart-pricing"),
                                                        withCredentials: !0
                                                    }, r.label = 1;
                                                case 1:
                                                    return r.trys.push([1, 3, , 4]), [4, nP.post(e, m)];
                                                case 2:
                                                    if (200 !== (n = r.sent()).status) return [2, null];
                                                    return [2, null != (t = n.data) ? t : null];
                                                case 3:
                                                    return r.sent(), [2, null];
                                                case 4:
                                                    return [2]
                                            }
                                        })
                                    })())];
                                case 2:
                                    if (d = h.sent(), t !== B.current) return [2];
                                    if (!d) return R(void 0), [2];
                                    return (null == (f = null != (n = null == (a = d.items) ? void 0 : a.find(function(e) {
                                        return e.collectibleItemId === l
                                    })) ? n : null == (o = d.items) ? void 0 : o[0]) ? void 0 : f.priceInRobux) != null && C(f.priceInRobux), S(null != (r = null == f ? void 0 : f.discountInformation) ? r : null), R((null == (u = d.savingsSummary) ? void 0 : u.trim()) || void 0), null == (s = O.current) || s.call(O, null != (i = null == f ? void 0 : f.priceInRobux) ? i : void 0), y(null != (E = null == (g = d.availableOffers) ? void 0 : g.reduce(function(e, t) {
                                        var n = null == (i = t.localizedDescription) ? void 0 : i.trim();
                                        if (t.offerId && n) {
                                            var r, i, a, o, u = (null == (o = t.expirationTimeUtc) ? void 0 : o.trim()) || void 0;
                                            e.push(eU({
                                                offerId: t.offerId,
                                                localizedText: (r = u$(u)) ? function(e, t) {
                                                    if (!(null == t ? void 0 : t.trim())) return e.trim();
                                                    var n, r, i = uJ.exec(e),
                                                        a = null == i ? void 0 : i[1];
                                                    return null !== i && void 0 !== a && (n = a.toLocaleLowerCase(), 0 !== (r = t.toLocaleLowerCase().split(RegExp("[^\\u0041-\\u005A\\u0061-\\u007A\\u00AA\\u00B5\\u00BA\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02C1\\u02C6-\\u02D1\\u02E0-\\u02E4\\u02EC\\u02EE\\u0370-\\u0374\\u0376-\\u0377\\u037A-\\u037D\\u037F\\u0386\\u0388-\\u038A\\u038C\\u038E-\\u03A1\\u03A3-\\u03F5\\u03F7-\\u0481\\u048A-\\u052F\\u0531-\\u0556\\u0559\\u0560-\\u0588\\u05D0-\\u05EA\\u05EF-\\u05F2\\u0620-\\u064A\\u066E-\\u066F\\u0671-\\u06D3\\u06D5\\u06E5-\\u06E6\\u06EE-\\u06EF\\u06FA-\\u06FC\\u06FF\\u0710\\u0712-\\u072F\\u074D-\\u07A5\\u07B1\\u07CA-\\u07EA\\u07F4-\\u07F5\\u07FA\\u0800-\\u0815\\u081A\\u0824\\u0828\\u0840-\\u0858\\u0860-\\u086A\\u0870-\\u0887\\u0889-\\u088F\\u08A0-\\u08C9\\u0904-\\u0939\\u093D\\u0950\\u0958-\\u0961\\u0971-\\u0980\\u0985-\\u098C\\u098F-\\u0990\\u0993-\\u09A8\\u09AA-\\u09B0\\u09B2\\u09B6-\\u09B9\\u09BD\\u09CE\\u09DC-\\u09DD\\u09DF-\\u09E1\\u09F0-\\u09F1\\u09FC\\u0A05-\\u0A0A\\u0A0F-\\u0A10\\u0A13-\\u0A28\\u0A2A-\\u0A30\\u0A32-\\u0A33\\u0A35-\\u0A36\\u0A38-\\u0A39\\u0A59-\\u0A5C\\u0A5E\\u0A72-\\u0A74\\u0A85-\\u0A8D\\u0A8F-\\u0A91\\u0A93-\\u0AA8\\u0AAA-\\u0AB0\\u0AB2-\\u0AB3\\u0AB5-\\u0AB9\\u0ABD\\u0AD0\\u0AE0-\\u0AE1\\u0AF9\\u0B05-\\u0B0C\\u0B0F-\\u0B10\\u0B13-\\u0B28\\u0B2A-\\u0B30\\u0B32-\\u0B33\\u0B35-\\u0B39\\u0B3D\\u0B5C-\\u0B5D\\u0B5F-\\u0B61\\u0B71\\u0B83\\u0B85-\\u0B8A\\u0B8E-\\u0B90\\u0B92-\\u0B95\\u0B99-\\u0B9A\\u0B9C\\u0B9E-\\u0B9F\\u0BA3-\\u0BA4\\u0BA8-\\u0BAA\\u0BAE-\\u0BB9\\u0BD0\\u0C05-\\u0C0C\\u0C0E-\\u0C10\\u0C12-\\u0C28\\u0C2A-\\u0C39\\u0C3D\\u0C58-\\u0C5A\\u0C5C-\\u0C5D\\u0C60-\\u0C61\\u0C80\\u0C85-\\u0C8C\\u0C8E-\\u0C90\\u0C92-\\u0CA8\\u0CAA-\\u0CB3\\u0CB5-\\u0CB9\\u0CBD\\u0CDC-\\u0CDE\\u0CE0-\\u0CE1\\u0CF1-\\u0CF2\\u0D04-\\u0D0C\\u0D0E-\\u0D10\\u0D12-\\u0D3A\\u0D3D\\u0D4E\\u0D54-\\u0D56\\u0D5F-\\u0D61\\u0D7A-\\u0D7F\\u0D85-\\u0D96\\u0D9A-\\u0DB1\\u0DB3-\\u0DBB\\u0DBD\\u0DC0-\\u0DC6\\u0E01-\\u0E30\\u0E32-\\u0E33\\u0E40-\\u0E46\\u0E81-\\u0E82\\u0E84\\u0E86-\\u0E8A\\u0E8C-\\u0EA3\\u0EA5\\u0EA7-\\u0EB0\\u0EB2-\\u0EB3\\u0EBD\\u0EC0-\\u0EC4\\u0EC6\\u0EDC-\\u0EDF\\u0F00\\u0F40-\\u0F47\\u0F49-\\u0F6C\\u0F88-\\u0F8C\\u1000-\\u102A\\u103F\\u1050-\\u1055\\u105A-\\u105D\\u1061\\u1065-\\u1066\\u106E-\\u1070\\u1075-\\u1081\\u108E\\u10A0-\\u10C5\\u10C7\\u10CD\\u10D0-\\u10FA\\u10FC-\\u1248\\u124A-\\u124D\\u1250-\\u1256\\u1258\\u125A-\\u125D\\u1260-\\u1288\\u128A-\\u128D\\u1290-\\u12B0\\u12B2-\\u12B5\\u12B8-\\u12BE\\u12C0\\u12C2-\\u12C5\\u12C8-\\u12D6\\u12D8-\\u1310\\u1312-\\u1315\\u1318-\\u135A\\u1380-\\u138F\\u13A0-\\u13F5\\u13F8-\\u13FD\\u1401-\\u166C\\u166F-\\u167F\\u1681-\\u169A\\u16A0-\\u16EA\\u16F1-\\u16F8\\u1700-\\u1711\\u171F-\\u1731\\u1740-\\u1751\\u1760-\\u176C\\u176E-\\u1770\\u1780-\\u17B3\\u17D7\\u17DC\\u1820-\\u1878\\u1880-\\u1884\\u1887-\\u18A8\\u18AA\\u18B0-\\u18F5\\u1900-\\u191E\\u1950-\\u196D\\u1970-\\u1974\\u1980-\\u19AB\\u19B0-\\u19C9\\u1A00-\\u1A16\\u1A20-\\u1A54\\u1AA7\\u1B05-\\u1B33\\u1B45-\\u1B4C\\u1B83-\\u1BA0\\u1BAE-\\u1BAF\\u1BBA-\\u1BE5\\u1C00-\\u1C23\\u1C4D-\\u1C4F\\u1C5A-\\u1C7D\\u1C80-\\u1C8A\\u1C90-\\u1CBA\\u1CBD-\\u1CBF\\u1CE9-\\u1CEC\\u1CEE-\\u1CF3\\u1CF5-\\u1CF6\\u1CFA\\u1D00-\\u1DBF\\u1E00-\\u1F15\\u1F18-\\u1F1D\\u1F20-\\u1F45\\u1F48-\\u1F4D\\u1F50-\\u1F57\\u1F59\\u1F5B\\u1F5D\\u1F5F-\\u1F7D\\u1F80-\\u1FB4\\u1FB6-\\u1FBC\\u1FBE\\u1FC2-\\u1FC4\\u1FC6-\\u1FCC\\u1FD0-\\u1FD3\\u1FD6-\\u1FDB\\u1FE0-\\u1FEC\\u1FF2-\\u1FF4\\u1FF6-\\u1FFC\\u2071\\u207F\\u2090-\\u209C\\u2102\\u2107\\u210A-\\u2113\\u2115\\u2119-\\u211D\\u2124\\u2126\\u2128\\u212A-\\u212D\\u212F-\\u2139\\u213C-\\u213F\\u2145-\\u2149\\u214E\\u2183-\\u2184\\u2C00-\\u2CE4\\u2CEB-\\u2CEE\\u2CF2-\\u2CF3\\u2D00-\\u2D25\\u2D27\\u2D2D\\u2D30-\\u2D67\\u2D6F\\u2D80-\\u2D96\\u2DA0-\\u2DA6\\u2DA8-\\u2DAE\\u2DB0-\\u2DB6\\u2DB8-\\u2DBE\\u2DC0-\\u2DC6\\u2DC8-\\u2DCE\\u2DD0-\\u2DD6\\u2DD8-\\u2DDE\\u2E2F\\u3005-\\u3006\\u3031-\\u3035\\u303B-\\u303C\\u3041-\\u3096\\u309D-\\u309F\\u30A1-\\u30FA\\u30FC-\\u30FF\\u3105-\\u312F\\u3131-\\u318E\\u31A0-\\u31BF\\u31F0-\\u31FF\\u3400-\\u4DBF\\u4E00-\\uA48C\\uA4D0-\\uA4FD\\uA500-\\uA60C\\uA610-\\uA61F\\uA62A-\\uA62B\\uA640-\\uA66E\\uA67F-\\uA69D\\uA6A0-\\uA6E5\\uA717-\\uA71F\\uA722-\\uA788\\uA78B-\\uA7DC\\uA7F1-\\uA801\\uA803-\\uA805\\uA807-\\uA80A\\uA80C-\\uA822\\uA840-\\uA873\\uA882-\\uA8B3\\uA8F2-\\uA8F7\\uA8FB\\uA8FD-\\uA8FE\\uA90A-\\uA925\\uA930-\\uA946\\uA960-\\uA97C\\uA984-\\uA9B2\\uA9CF\\uA9E0-\\uA9E4\\uA9E6-\\uA9EF\\uA9FA-\\uA9FE\\uAA00-\\uAA28\\uAA40-\\uAA42\\uAA44-\\uAA4B\\uAA60-\\uAA76\\uAA7A\\uAA7E-\\uAAAF\\uAAB1\\uAAB5-\\uAAB6\\uAAB9-\\uAABD\\uAAC0\\uAAC2\\uAADB-\\uAADD\\uAAE0-\\uAAEA\\uAAF2-\\uAAF4\\uAB01-\\uAB06\\uAB09-\\uAB0E\\uAB11-\\uAB16\\uAB20-\\uAB26\\uAB28-\\uAB2E\\uAB30-\\uAB5A\\uAB5C-\\uAB69\\uAB70-\\uABE2\\uAC00-\\uD7A3\\uD7B0-\\uD7C6\\uD7CB-\\uD7FB\\uF900-\\uFA6D\\uFA70-\\uFAD9\\uFB00-\\uFB06\\uFB13-\\uFB17\\uFB1D\\uFB1F-\\uFB28\\uFB2A-\\uFB36\\uFB38-\\uFB3C\\uFB3E\\uFB40-\\uFB41\\uFB43-\\uFB44\\uFB46-\\uFBB1\\uFBD3-\\uFD3D\\uFD50-\\uFD8F\\uFD92-\\uFDC7\\uFDF0-\\uFDFB\\uFE70-\\uFE74\\uFE76-\\uFEFC\\uFF21-\\uFF3A\\uFF41-\\uFF5A\\uFF66-\\uFFBE\\uFFC2-\\uFFC7\\uFFCA-\\uFFCF\\uFFD2-\\uFFD7\\uFFDA-\\uFFDC\\u{10000}-\\u{1000B}\\u{1000D}-\\u{10026}\\u{10028}-\\u{1003A}\\u{1003C}-\\u{1003D}\\u{1003F}-\\u{1004D}\\u{10050}-\\u{1005D}\\u{10080}-\\u{100FA}\\u{10280}-\\u{1029C}\\u{102A0}-\\u{102D0}\\u{10300}-\\u{1031F}\\u{1032D}-\\u{10340}\\u{10342}-\\u{10349}\\u{10350}-\\u{10375}\\u{10380}-\\u{1039D}\\u{103A0}-\\u{103C3}\\u{103C8}-\\u{103CF}\\u{10400}-\\u{1049D}\\u{104B0}-\\u{104D3}\\u{104D8}-\\u{104FB}\\u{10500}-\\u{10527}\\u{10530}-\\u{10563}\\u{10570}-\\u{1057A}\\u{1057C}-\\u{1058A}\\u{1058C}-\\u{10592}\\u{10594}-\\u{10595}\\u{10597}-\\u{105A1}\\u{105A3}-\\u{105B1}\\u{105B3}-\\u{105B9}\\u{105BB}-\\u{105BC}\\u{105C0}-\\u{105F3}\\u{10600}-\\u{10736}\\u{10740}-\\u{10755}\\u{10760}-\\u{10767}\\u{10780}-\\u{10785}\\u{10787}-\\u{107B0}\\u{107B2}-\\u{107BA}\\u{10800}-\\u{10805}\\u{10808}\\u{1080A}-\\u{10835}\\u{10837}-\\u{10838}\\u{1083C}\\u{1083F}-\\u{10855}\\u{10860}-\\u{10876}\\u{10880}-\\u{1089E}\\u{108E0}-\\u{108F2}\\u{108F4}-\\u{108F5}\\u{10900}-\\u{10915}\\u{10920}-\\u{10939}\\u{10940}-\\u{10959}\\u{10980}-\\u{109B7}\\u{109BE}-\\u{109BF}\\u{10A00}\\u{10A10}-\\u{10A13}\\u{10A15}-\\u{10A17}\\u{10A19}-\\u{10A35}\\u{10A60}-\\u{10A7C}\\u{10A80}-\\u{10A9C}\\u{10AC0}-\\u{10AC7}\\u{10AC9}-\\u{10AE4}\\u{10B00}-\\u{10B35}\\u{10B40}-\\u{10B55}\\u{10B60}-\\u{10B72}\\u{10B80}-\\u{10B91}\\u{10C00}-\\u{10C48}\\u{10C80}-\\u{10CB2}\\u{10CC0}-\\u{10CF2}\\u{10D00}-\\u{10D23}\\u{10D4A}-\\u{10D65}\\u{10D6F}-\\u{10D85}\\u{10E80}-\\u{10EA9}\\u{10EB0}-\\u{10EB1}\\u{10EC2}-\\u{10EC7}\\u{10F00}-\\u{10F1C}\\u{10F27}\\u{10F30}-\\u{10F45}\\u{10F70}-\\u{10F81}\\u{10FB0}-\\u{10FC4}\\u{10FE0}-\\u{10FF6}\\u{11003}-\\u{11037}\\u{11071}-\\u{11072}\\u{11075}\\u{11083}-\\u{110AF}\\u{110D0}-\\u{110E8}\\u{11103}-\\u{11126}\\u{11144}\\u{11147}\\u{11150}-\\u{11172}\\u{11176}\\u{11183}-\\u{111B2}\\u{111C1}-\\u{111C4}\\u{111DA}\\u{111DC}\\u{11200}-\\u{11211}\\u{11213}-\\u{1122B}\\u{1123F}-\\u{11240}\\u{11280}-\\u{11286}\\u{11288}\\u{1128A}-\\u{1128D}\\u{1128F}-\\u{1129D}\\u{1129F}-\\u{112A8}\\u{112B0}-\\u{112DE}\\u{11305}-\\u{1130C}\\u{1130F}-\\u{11310}\\u{11313}-\\u{11328}\\u{1132A}-\\u{11330}\\u{11332}-\\u{11333}\\u{11335}-\\u{11339}\\u{1133D}\\u{11350}\\u{1135D}-\\u{11361}\\u{11380}-\\u{11389}\\u{1138B}\\u{1138E}\\u{11390}-\\u{113B5}\\u{113B7}\\u{113D1}\\u{113D3}\\u{11400}-\\u{11434}\\u{11447}-\\u{1144A}\\u{1145F}-\\u{11461}\\u{11480}-\\u{114AF}\\u{114C4}-\\u{114C5}\\u{114C7}\\u{11580}-\\u{115AE}\\u{115D8}-\\u{115DB}\\u{11600}-\\u{1162F}\\u{11644}\\u{11680}-\\u{116AA}\\u{116B8}\\u{11700}-\\u{1171A}\\u{11740}-\\u{11746}\\u{11800}-\\u{1182B}\\u{118A0}-\\u{118DF}\\u{118FF}-\\u{11906}\\u{11909}\\u{1190C}-\\u{11913}\\u{11915}-\\u{11916}\\u{11918}-\\u{1192F}\\u{1193F}\\u{11941}\\u{119A0}-\\u{119A7}\\u{119AA}-\\u{119D0}\\u{119E1}\\u{119E3}\\u{11A00}\\u{11A0B}-\\u{11A32}\\u{11A3A}\\u{11A50}\\u{11A5C}-\\u{11A89}\\u{11A9D}\\u{11AB0}-\\u{11AF8}\\u{11BC0}-\\u{11BE0}\\u{11C00}-\\u{11C08}\\u{11C0A}-\\u{11C2E}\\u{11C40}\\u{11C72}-\\u{11C8F}\\u{11D00}-\\u{11D06}\\u{11D08}-\\u{11D09}\\u{11D0B}-\\u{11D30}\\u{11D46}\\u{11D60}-\\u{11D65}\\u{11D67}-\\u{11D68}\\u{11D6A}-\\u{11D89}\\u{11D98}\\u{11DB0}-\\u{11DDB}\\u{11EE0}-\\u{11EF2}\\u{11F02}\\u{11F04}-\\u{11F10}\\u{11F12}-\\u{11F33}\\u{11FB0}\\u{12000}-\\u{12399}\\u{12480}-\\u{12543}\\u{12F90}-\\u{12FF0}\\u{13000}-\\u{1342F}\\u{13441}-\\u{13446}\\u{13460}-\\u{143FA}\\u{14400}-\\u{14646}\\u{16100}-\\u{1611D}\\u{16800}-\\u{16A38}\\u{16A40}-\\u{16A5E}\\u{16A70}-\\u{16ABE}\\u{16AD0}-\\u{16AED}\\u{16B00}-\\u{16B2F}\\u{16B40}-\\u{16B43}\\u{16B63}-\\u{16B77}\\u{16B7D}-\\u{16B8F}\\u{16D40}-\\u{16D6C}\\u{16E40}-\\u{16E7F}\\u{16EA0}-\\u{16EB8}\\u{16EBB}-\\u{16ED3}\\u{16F00}-\\u{16F4A}\\u{16F50}\\u{16F93}-\\u{16F9F}\\u{16FE0}-\\u{16FE1}\\u{16FE3}\\u{16FF2}-\\u{16FF3}\\u{17000}-\\u{18CD5}\\u{18CFF}-\\u{18D1E}\\u{18D80}-\\u{18DF2}\\u{1AFF0}-\\u{1AFF3}\\u{1AFF5}-\\u{1AFFB}\\u{1AFFD}-\\u{1AFFE}\\u{1B000}-\\u{1B122}\\u{1B132}\\u{1B150}-\\u{1B152}\\u{1B155}\\u{1B164}-\\u{1B167}\\u{1B170}-\\u{1B2FB}\\u{1BC00}-\\u{1BC6A}\\u{1BC70}-\\u{1BC7C}\\u{1BC80}-\\u{1BC88}\\u{1BC90}-\\u{1BC99}\\u{1D400}-\\u{1D454}\\u{1D456}-\\u{1D49C}\\u{1D49E}-\\u{1D49F}\\u{1D4A2}\\u{1D4A5}-\\u{1D4A6}\\u{1D4A9}-\\u{1D4AC}\\u{1D4AE}-\\u{1D4B9}\\u{1D4BB}\\u{1D4BD}-\\u{1D4C3}\\u{1D4C5}-\\u{1D505}\\u{1D507}-\\u{1D50A}\\u{1D50D}-\\u{1D514}\\u{1D516}-\\u{1D51C}\\u{1D51E}-\\u{1D539}\\u{1D53B}-\\u{1D53E}\\u{1D540}-\\u{1D544}\\u{1D546}\\u{1D54A}-\\u{1D550}\\u{1D552}-\\u{1D6A5}\\u{1D6A8}-\\u{1D6C0}\\u{1D6C2}-\\u{1D6DA}\\u{1D6DC}-\\u{1D6FA}\\u{1D6FC}-\\u{1D714}\\u{1D716}-\\u{1D734}\\u{1D736}-\\u{1D74E}\\u{1D750}-\\u{1D76E}\\u{1D770}-\\u{1D788}\\u{1D78A}-\\u{1D7A8}\\u{1D7AA}-\\u{1D7C2}\\u{1D7C4}-\\u{1D7CB}\\u{1DF00}-\\u{1DF1E}\\u{1DF25}-\\u{1DF2A}\\u{1E030}-\\u{1E06D}\\u{1E100}-\\u{1E12C}\\u{1E137}-\\u{1E13D}\\u{1E14E}\\u{1E290}-\\u{1E2AD}\\u{1E2C0}-\\u{1E2EB}\\u{1E4D0}-\\u{1E4EB}\\u{1E5D0}-\\u{1E5ED}\\u{1E5F0}\\u{1E6C0}-\\u{1E6DE}\\u{1E6E0}-\\u{1E6E2}\\u{1E6E4}-\\u{1E6E5}\\u{1E6E7}-\\u{1E6ED}\\u{1E6F0}-\\u{1E6F4}\\u{1E6FE}-\\u{1E6FF}\\u{1E7E0}-\\u{1E7E6}\\u{1E7E8}-\\u{1E7EB}\\u{1E7ED}-\\u{1E7EE}\\u{1E7F0}-\\u{1E7FE}\\u{1E800}-\\u{1E8C4}\\u{1E900}-\\u{1E943}\\u{1E94B}\\u{1EE00}-\\u{1EE03}\\u{1EE05}-\\u{1EE1F}\\u{1EE21}-\\u{1EE22}\\u{1EE24}\\u{1EE27}\\u{1EE29}-\\u{1EE32}\\u{1EE34}-\\u{1EE37}\\u{1EE39}\\u{1EE3B}\\u{1EE42}\\u{1EE47}\\u{1EE49}\\u{1EE4B}\\u{1EE4D}-\\u{1EE4F}\\u{1EE51}-\\u{1EE52}\\u{1EE54}\\u{1EE57}\\u{1EE59}\\u{1EE5B}\\u{1EE5D}\\u{1EE5F}\\u{1EE61}-\\u{1EE62}\\u{1EE64}\\u{1EE67}-\\u{1EE6A}\\u{1EE6C}-\\u{1EE72}\\u{1EE74}-\\u{1EE77}\\u{1EE79}-\\u{1EE7C}\\u{1EE7E}\\u{1EE80}-\\u{1EE89}\\u{1EE8B}-\\u{1EE9B}\\u{1EEA1}-\\u{1EEA3}\\u{1EEA5}-\\u{1EEA9}\\u{1EEAB}-\\u{1EEBB}\\u{20000}-\\u{2A6DF}\\u{2A700}-\\u{2B81D}\\u{2B820}-\\u{2CEAD}\\u{2CEB0}-\\u{2EBE0}\\u{2EBF0}-\\u{2EE5D}\\u{2F800}-\\u{2FA1D}\\u{30000}-\\u{3134A}\\u{31350}-\\u{33479}\\u0030-\\u0039\\u00B2-\\u00B3\\u00B9\\u00BC-\\u00BE\\u0660-\\u0669\\u06F0-\\u06F9\\u07C0-\\u07C9\\u0966-\\u096F\\u09E6-\\u09EF\\u09F4-\\u09F9\\u0A66-\\u0A6F\\u0AE6-\\u0AEF\\u0B66-\\u0B6F\\u0B72-\\u0B77\\u0BE6-\\u0BF2\\u0C66-\\u0C6F\\u0C78-\\u0C7E\\u0CE6-\\u0CEF\\u0D58-\\u0D5E\\u0D66-\\u0D78\\u0DE6-\\u0DEF\\u0E50-\\u0E59\\u0ED0-\\u0ED9\\u0F20-\\u0F33\\u1040-\\u1049\\u1090-\\u1099\\u1369-\\u137C\\u16EE-\\u16F0\\u17E0-\\u17E9\\u17F0-\\u17F9\\u1810-\\u1819\\u1946-\\u194F\\u19D0-\\u19DA\\u1A80-\\u1A89\\u1A90-\\u1A99\\u1B50-\\u1B59\\u1BB0-\\u1BB9\\u1C40-\\u1C49\\u1C50-\\u1C59\\u2070\\u2074-\\u2079\\u2080-\\u2089\\u2150-\\u2182\\u2185-\\u2189\\u2460-\\u249B\\u24EA-\\u24FF\\u2776-\\u2793\\u2CFD\\u3007\\u3021-\\u3029\\u3038-\\u303A\\u3192-\\u3195\\u3220-\\u3229\\u3248-\\u324F\\u3251-\\u325F\\u3280-\\u3289\\u32B1-\\u32BF\\uA620-\\uA629\\uA6E6-\\uA6EF\\uA830-\\uA835\\uA8D0-\\uA8D9\\uA900-\\uA909\\uA9D0-\\uA9D9\\uA9F0-\\uA9F9\\uAA50-\\uAA59\\uABF0-\\uABF9\\uFF10-\\uFF19\\u{10107}-\\u{10133}\\u{10140}-\\u{10178}\\u{1018A}-\\u{1018B}\\u{102E1}-\\u{102FB}\\u{10320}-\\u{10323}\\u{10341}\\u{1034A}\\u{103D1}-\\u{103D5}\\u{104A0}-\\u{104A9}\\u{10858}-\\u{1085F}\\u{10879}-\\u{1087F}\\u{108A7}-\\u{108AF}\\u{108FB}-\\u{108FF}\\u{10916}-\\u{1091B}\\u{109BC}-\\u{109BD}\\u{109C0}-\\u{109CF}\\u{109D2}-\\u{109FF}\\u{10A40}-\\u{10A48}\\u{10A7D}-\\u{10A7E}\\u{10A9D}-\\u{10A9F}\\u{10AEB}-\\u{10AEF}\\u{10B58}-\\u{10B5F}\\u{10B78}-\\u{10B7F}\\u{10BA9}-\\u{10BAF}\\u{10CFA}-\\u{10CFF}\\u{10D30}-\\u{10D39}\\u{10D40}-\\u{10D49}\\u{10E60}-\\u{10E7E}\\u{10F1D}-\\u{10F26}\\u{10F51}-\\u{10F54}\\u{10FC5}-\\u{10FCB}\\u{11052}-\\u{1106F}\\u{110F0}-\\u{110F9}\\u{11136}-\\u{1113F}\\u{111D0}-\\u{111D9}\\u{111E1}-\\u{111F4}\\u{112F0}-\\u{112F9}\\u{11450}-\\u{11459}\\u{114D0}-\\u{114D9}\\u{11650}-\\u{11659}\\u{116C0}-\\u{116C9}\\u{116D0}-\\u{116E3}\\u{11730}-\\u{1173B}\\u{118E0}-\\u{118F2}\\u{11950}-\\u{11959}\\u{11BF0}-\\u{11BF9}\\u{11C50}-\\u{11C6C}\\u{11D50}-\\u{11D59}\\u{11DA0}-\\u{11DA9}\\u{11DE0}-\\u{11DE9}\\u{11F50}-\\u{11F59}\\u{11FC0}-\\u{11FD4}\\u{12400}-\\u{1246E}\\u{16130}-\\u{16139}\\u{16A60}-\\u{16A69}\\u{16AC0}-\\u{16AC9}\\u{16B50}-\\u{16B59}\\u{16B5B}-\\u{16B61}\\u{16D70}-\\u{16D79}\\u{16E80}-\\u{16E96}\\u{16FF4}-\\u{16FF6}\\u{1CCF0}-\\u{1CCF9}\\u{1D2C0}-\\u{1D2D3}\\u{1D2E0}-\\u{1D2F3}\\u{1D360}-\\u{1D378}\\u{1D7CE}-\\u{1D7FF}\\u{1E140}-\\u{1E149}\\u{1E2F0}-\\u{1E2F9}\\u{1E4F0}-\\u{1E4F9}\\u{1E5F1}-\\u{1E5FA}\\u{1E8C7}-\\u{1E8CF}\\u{1E950}-\\u{1E959}\\u{1EC71}-\\u{1ECAB}\\u{1ECAD}-\\u{1ECAF}\\u{1ECB1}-\\u{1ECB4}\\u{1ED01}-\\u{1ED2D}\\u{1ED2F}-\\u{1ED3D}\\u{1F100}-\\u{1F10C}\\u{1FBF0}-\\u{1FBF9}]+", "u")).filter(function(e) {
                                                        return e.length > 0
                                                    })).length && r.every(function(e) {
                                                        return RegExp("^\\d+$", "u").test(e) ? RegExp("(?:^|\\D)".concat(e, "(?:\\D|$)"), "u").test(n) : n.includes(e)
                                                    })) ? e.slice(0, i.index).trim() : e.trim()
                                                }(n, r) : n,
                                                selected: null != (a = t.selected) && a
                                            }, u ? {
                                                expirationTimeUtc: u
                                            } : {}))
                                        }
                                        return e
                                    }, [])) ? E : []), [3, 4];
                                case 3:
                                    return t === B.current && D(!1), [7];
                                case 4:
                                    return [2]
                            }
                        })
                    })()
                }, [l, c, v]), (0, et.useEffect)(function() {
                    if (!p) {
                        B.current += 1, C(void 0), S(void 0), R(void 0), y([]), D(!1);
                        return
                    }
                    l && !v && U().catch(function() {})
                }, [p, l, v, U]), M = (0, et.useCallback)(function(e, t) {
                    var n = b.current.map(function(n) {
                        return n.offerId === e ? eM(eU({}, n), {
                            selected: t
                        }) : n
                    });
                    b.current = n, y(n);
                    var r = n.filter(function(e) {
                        return !e.selected
                    }).map(function(e) {
                        return e.offerId
                    });
                    U(r.length ? r : void 0).catch(function() {})
                }, [U]), F = (0, et.useMemo)(function() {
                    return E.filter(function(e) {
                        return e.selected
                    }).map(function(e) {
                        return e.offerId
                    })
                }, [E]), {
                    offerSelections: E,
                    resolvedPrice: _,
                    resolvedDiscountInformation: A,
                    resolvedSavingsSummary: T,
                    isPricingLoading: I,
                    selectedOfferIds: F,
                    handleOfferCheckedChange: M
                }),
                eh = ef.offerSelections,
                ep = ef.resolvedPrice,
                em = ef.resolvedDiscountInformation,
                eg = ef.resolvedSavingsSummary,
                eE = ef.isPricingLoading,
                ey = ef.selectedOfferIds,
                eb = ef.handleOfferCheckedChange,
                ex = null != ep ? ep : k,
                e_ = void 0 !== em ? em : $,
                eC = (0, et.useMemo)(function() {
                    var e, t, n, r, i, a, o;
                    return e_ ? (a = null != (e = e_.originalPrice) ? e : 0, {
                        savedAmount: o = null != (t = null != (n = e_.totalDiscountAmount) ? n : e_.totalAmountSaved) ? t : 0,
                        originalPrice: a,
                        totalPrice: a - o,
                        discountLines: null != (r = null == (i = e_.discounts) ? void 0 : i.map(function(e, t) {
                            var n, r, i, a, o = null != (n = null != (r = e.discountAmount) ? r : e.robuxDiscountAmount) ? n : 0,
                                u = (null == (a = e.localizedDiscountAttribution) ? void 0 : a.trim()) || void 0,
                                l = u || e.discountCampaign || "Discount ".concat(t + 1);
                            return {
                                discountAmount: o,
                                discountCampaign: e.discountCampaign || e.discountId || "line-".concat(t),
                                discountType: e.discountType,
                                label: l,
                                localizedAttribution: u,
                                discountPercent: null != (i = e.discountPercentage) ? i : e.robuxDiscountPercentage
                            }
                        })) ? r : []
                    }) : null
                }, [e_]),
                ew = null != z && ex <= z;
            h_("UnifiedRobuxUpsellModal", Y);
            var eS = null != J ? J : L(nt),
                eP = L("Action.Buy"),
                eT = (t = L, r = (n = eA((0, et.useState)(!1), 2))[0], i = n[1], (0, et.useEffect)(function() {
                    var e;
                    (e = eG.EnvironmentUrls.apiGatewayUrl, {
                        getDmccaLegalTextFeature: function() {
                            return nP.get({
                                retryable: !0,
                                withCredentials: !0,
                                url: "".concat(e, "/access-management/v1/upsell-feature-access?featureName=").concat("ShouldUseDMCCALegalDisclosure")
                            }).then(function(e) {
                                return "Granted" === e.data.access
                            })
                        }
                    }).getDmccaLegalTextFeature().then(function(e) {
                        e && i(!0)
                    }).catch(function(e) {
                        console.warn("Failed to fetch DMCCA feature", e)
                    })
                }, []), a = (0, nI.getUrlWithLocale)(t1, eD().replace("-", "_").toLowerCase()) + (r ? "#robux-and-premium-membership" : ""), uB(t, "Message.TermsOfUse", [{
                    opening: "aTagStart",
                    closing: "aTagEnd",
                    render: function(e) {
                        return en().createElement("a", {
                            href: a,
                            target: "_blank",
                            rel: "noreferrer",
                            className: "underline"
                        }, e)
                    }
                }])),
                eR = (0, et.useCallback)(function() {
                    var e = {
                        purchasePrice: ex,
                        offerIds: ey
                    };
                    ew && es ? es(e) : el ? el(e) : W()
                }, [ex, ey, ew, es, el, W]);
            return (0, nV.jsx)(iY, {
                open: Y,
                onOpenChange: function(e) {
                    !e && V && V()
                },
                isModal: !0,
                size: "Large",
                type: "Default",
                closeLabel: L("Action.Close") || "Close",
                hasCloseAffordance: !0,
                children: (0, nV.jsxs)(iq, {
                    className: "relative width-full",
                    children: [(0, nV.jsxs)(iZ, {
                        className: "gap-large flex flex-col",
                        children: [(0, nV.jsx)("div", {
                            className: "margin-bottom-xsmall",
                            children: (0, nV.jsx)(uv, {
                                translate: L,
                                titleText: eS,
                                currentRobuxBalance: z
                            })
                        }), (0, nV.jsxs)("div", {
                            className: "flex flex-row items-start gap-small",
                            children: [(0, nV.jsx)("div", {
                                className: "min-w-0 grow-1",
                                children: (0, nV.jsx)(ub, {
                                    translate: L,
                                    thumbnail: H,
                                    assetName: j,
                                    expectedPrice: ex,
                                    priceSuffix: Q,
                                    discountInformation: e_
                                })
                            }), (0, nV.jsx)(hb, {
                                translate: L,
                                assetType: G
                            })]
                        }), eh.map(function(e) {
                            var t = "upsell-offer-label-".concat(e.offerId),
                                n = "upsell-offer-expiration-".concat(e.offerId);
                            return (0, nV.jsxs)("label", {
                                htmlFor: "upsell-offer-checkbox-".concat(e.offerId),
                                className: "flex flex-row items-start gap-x-small self-start cursor-pointer",
                                children: [(0, nV.jsx)(uf, {
                                    id: "upsell-offer-checkbox-".concat(e.offerId),
                                    "aria-labelledby": "".concat(t, " ").concat(n),
                                    placement: "Start",
                                    size: "Small",
                                    isChecked: e.selected,
                                    onCheckedChange: function(t) {
                                        eb(e.offerId, !0 === t)
                                    },
                                    isDisabled: eE || eo,
                                    "data-testid": "upsell-promo-checkbox-".concat(e.offerId)
                                }), (0, nV.jsxs)("span", {
                                    className: "flex flex-row items-center wrap gap-x-small gap-y-xsmall",
                                    children: [(0, nV.jsx)(uF, {
                                        id: t,
                                        text: e.localizedText,
                                        className: "text-body-medium content-default"
                                    }), (0, nV.jsx)(u0, {
                                        id: n,
                                        expirationTimeUtc: e.expirationTimeUtc,
                                        translate: L
                                    })]
                                })]
                            }, e.offerId)
                        }), eC && eC.savedAmount > 0 && (0, nV.jsx)(uk, {
                            translate: L,
                            normalizedDiscount: eC,
                            savingsSummary: eg
                        }), !ew && null != q && null != Z && (0, nV.jsx)(hx, {
                            robuxAmount: q,
                            price: Z
                        })]
                    }), (0, nV.jsx)(iJ, {
                        className: "gap-small flex flex-col mt-[40px]",
                        children: (0, nV.jsxs)("div", {
                            className: "flex flex-col items-center text-center width-full gap-medium",
                            children: [(0, nV.jsx)(at, {
                                variant: "Emphasis",
                                className: "width-full shrink-0",
                                onClick: eR,
                                isDisabled: void 0 !== X && X || eE || eo,
                                "data-testid": "purchase-confirm-button",
                                children: eP
                            }), (0, nV.jsx)("div", {
                                className: "text-body-small",
                                children: eT
                            })]
                        })
                    })]
                })
            })
        },
        hw = function(e) {
            var t = e.translate,
                n = nQ(e, ["translate"]);
            return (0, nV.jsx)(om, {
                translate: t,
                namespaces: oN,
                useTranslate: oI,
                render: function(e) {
                    return (0, nV.jsx)(hC, eM(eU({}, n), {
                        translate: e
                    }))
                }
            })
        },
        hA = function(e) {
            var t = e.translate,
                n = e.expectedPrice,
                r = e.thumbnail,
                i = e.assetName,
                a = e.onAction,
                o = e.onCancel,
                u = e.loading,
                l = e.currentRobuxBalance,
                s = e.open,
                c = void 0 !== s && s;
            return h_("UnifiedRobuxUpsellTooExpensiveModal", c), (0, nV.jsx)(iY, {
                open: c,
                onOpenChange: function(e) {
                    !e && o && o()
                },
                isModal: !0,
                size: "Large",
                type: "Default",
                closeLabel: t("Action.Close") || "Close",
                hasCloseAffordance: !0,
                children: (0, nV.jsxs)(iq, {
                    className: "relative width-full",
                    children: [(0, nV.jsxs)(iZ, {
                        className: "gap-large flex flex-col",
                        children: [(0, nV.jsx)("div", {
                            className: "margin-bottom-xsmall",
                            children: (0, nV.jsx)(uv, {
                                translate: t,
                                titleText: t(na),
                                currentRobuxBalance: l
                            })
                        }), (0, nV.jsx)(ub, {
                            translate: t,
                            thumbnail: r,
                            assetName: i,
                            expectedPrice: n
                        })]
                    }), (0, nV.jsx)(iJ, {
                        className: "gap-small flex flex-col mt-[40px]",
                        children: (0, nV.jsx)("div", {
                            className: "flex flex-row-reverse",
                            children: (0, nV.jsx)(at, {
                                "aria-label": t(na),
                                variant: "Emphasis",
                                className: " fill",
                                onClick: a,
                                isDisabled: void 0 !== u && u,
                                "data-testid": "purchase-confirm-button",
                                children: (0, nV.jsxs)("div", {
                                    className: "fill basis-0 inline-flex items-center gap-medium leading-none",
                                    children: [(0, nV.jsx)(n5, {
                                        name: "icon-filled-arrow-up-right-from-square",
                                        className: "align-middle"
                                    }), t(nn)]
                                })
                            })
                        })
                    })]
                })
            })
        },
        hS = function(e) {
            var t = e.translate,
                n = nQ(e, ["translate"]);
            return (0, nV.jsx)(om, {
                translate: t,
                namespaces: oN,
                useTranslate: oI,
                render: function(e) {
                    return (0, nV.jsx)(hA, eM(eU({}, n), {
                        translate: e
                    }))
                }
            })
        },
        hP = function(e) {
            var t = nq(),
                n = t.remove,
                r = function() {
                    var t;
                    n(), null == (t = e.onCancel) || t.call(e)
                },
                i = function() {
                    var t;
                    !1 !== (null == (t = e.onAccept) ? void 0 : t.call(e)) && r()
                };
            if ("tooExpensive" === e.variant) {
                var a = en().createElement(hS, {
                    expectedPrice: e.expectedPrice,
                    thumbnail: e.thumbnail,
                    assetName: e.assetName,
                    onAction: i,
                    onCancel: r,
                    open: !0,
                    loading: !1,
                    currentRobuxBalance: e.currentRobuxBalance
                });
                return t.render(a), {
                    close: r,
                    updatePackage: function() {},
                    setPackageLoading: function() {}
                }
            }
            var o = e.upsellProduct,
                u = !1,
                l = e.onAcceptOffers ? function(t) {
                    var n;
                    !1 !== (null == (n = e.onAcceptOffers) ? void 0 : n.call(e, t)) && r()
                } : void 0,
                s = e.onDirectPurchase ? function(t) {
                    var r;
                    null == (r = e.onDirectPurchase) || r.call(e, t), n()
                } : void 0,
                c = function() {
                    var n = en().createElement(hw, {
                        expectedPrice: e.expectedPrice,
                        thumbnail: e.thumbnail,
                        assetName: e.assetName,
                        assetType: e.assetType,
                        assetTypeDisplayName: e.assetTypeDisplayName,
                        onAction: i,
                        onCancel: r,
                        open: !0,
                        loading: !1,
                        currentRobuxBalance: e.currentRobuxBalance,
                        robuxPackageAmount: null == o ? void 0 : o.robux_amount,
                        robuxPackagePrice: null == o ? void 0 : o.price,
                        packageLoading: u,
                        priceSuffix: e.priceSuffix,
                        title: e.title,
                        discountInformation: e.discountInformation,
                        collectibleItemId: e.collectibleItemId,
                        rentalOptionDays: e.rentalOptionDays,
                        isLimited: e.isLimited,
                        onRefetchPackage: e.onRefetchPackage,
                        onAcceptOffers: l,
                        onDirectPurchase: s
                    });
                    t.render(n)
                };
            return c(), {
                close: r,
                updatePackage: function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    e && (o = e), u = t, c()
                },
                setPackageLoading: function(e) {
                    u = e, c()
                }
            }
        },
        hT = function() {
            function e() {
                var t = this;
                ef(this, e), em(this, "overlayDiv", null), em(this, "contentDiv", null), em(this, "loadingMessageSpan", null), em(this, "spinnerSpan", null), em(this, "loadingOverlayElementId", "loading-overlay"), em(this, "_loadingMessage", void 0), em(this, "show", function(e) {
                    var n = t.getOrCreateOverlayDiv(),
                        r = t.getOrCreateContentDiv(n);
                    return t.getOrCreateSpinnerSpan(r), t.updateOrCreateMessage(e), t
                }), em(this, "hide", function() {
                    var e, n, r, i, a, o, u, l;
                    null == (n = t.spinnerSpan) || null == (e = n.parentNode) || e.removeChild(t.spinnerSpan), null == (i = t.loadingMessageSpan) || null == (r = i.parentNode) || r.removeChild(t.loadingMessageSpan), null == (o = t.contentDiv) || null == (a = o.parentNode) || a.removeChild(t.contentDiv), null == (l = t.overlayDiv) || null == (u = l.parentNode) || u.removeChild(t.overlayDiv), t.overlayDiv = null, t.contentDiv = null, t.spinnerSpan = null, t.loadingMessageSpan = null
                }), em(this, "updateMessage", function(e) {
                    t._loadingMessage = e, t.updateOrCreateMessage(e)
                }), em(this, "updateOrCreateMessage", function(e) {
                    if (t.overlayDiv) {
                        if (!e) {
                            var n, r;
                            null == (r = t.loadingMessageSpan) || null == (n = r.parentNode) || n.removeChild(t.loadingMessageSpan), t.loadingMessageSpan = null;
                            return
                        }
                        if (t.loadingMessageSpan) t.loadingMessageSpan.innerText = e;
                        else {
                            var i = document.createElement("span");
                            i.innerText = e, i.classList.add("loading-message"), t.getOrCreateContentDiv(t.overlayDiv).appendChild(i), t.loadingMessageSpan = i
                        }
                    }
                }), em(this, "getOrCreateContentDiv", function(e) {
                    if (t.contentDiv) return t.contentDiv;
                    var n = document.createElement("div");
                    return n.classList.add("loading-overlay-content"), t.contentDiv = n, e.appendChild(n), n
                }), em(this, "getOrCreateOverlayDiv", function() {
                    if (t.overlayDiv) return t.overlayDiv;
                    var e = document.getElementById(t.loadingOverlayElementId);
                    if (e) return t.overlayDiv = e, e;
                    var n = document.createElement("div");
                    return t.overlayDiv = n, n.id = t.loadingOverlayElementId, n.classList.add("loading-overlay"), document.body.appendChild(n), n
                }), em(this, "getOrCreateSpinnerSpan", function(e) {
                    if (t.spinnerSpan) return t.spinnerSpan;
                    var n = document.createElement("span");
                    return n.classList.add("spinner", "spinner-default"), e.appendChild(n), t.spinnerSpan = n, n
                })
            }
            return ep(e, [{
                key: "loadingMessage",
                get: function() {
                    return this._loadingMessage
                }
            }]), e
        }(),
        hR = window.Roblox["core-scripts"].eventStream;

    function hN(e) {
        eO.expireUpsellCookie(), window.location.href = (0, nN.getAbsoluteUrl)(e)
    }

    function hI() {
        return ec(function() {
            var e;
            return ev(this, function(t) {
                switch (t.label) {
                    case 0:
                        return e = {
                            url: "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat("/vng-payments/v1/getVngShopUrl"),
                            withCredentials: !0
                        }, [4, nP.get(e)];
                    case 1:
                        return [2, t.sent().data.vngShopRedirectUrl]
                }
            })
        })()
    }

    function hD() {
        var e = (0, ej.getDeviceMeta)();
        (null == e ? void 0 : e.isDesktop) && e.isUniversalApp ? hI().then(function(e) {
            return window.open(e, "_self")
        }).catch(function() {
            return window.open(eG.EnvironmentUrls.vngGamesShopUrl, "_self")
        }) : hI().then(function(e) {
            return window.open(e, "_blank")
        }).catch(function() {
            return window.open(eG.EnvironmentUrls.vngGamesShopUrl, "_blank")
        })
    }

    function hB(e, t, n, r) {
        var i = "<span>".concat(n.get("Message.PurchaseSucceededRobuxBalance", {
                userRobuxBalance: nj(t)
            }), "</span>"),
            a = "<div class='item-content'>\n        <div class='item-card-container item-preview'>\n          <div class='item-card-thumb'>\n            <img alt='item preview' src='".concat(e.itemThumbnailUrl, "'/>\n          </div>\n        </div>\n        <div class='text-center'>\n          ").concat(n.get("Message.PurchaseSucceeded", {
                assetName: e.assetName
            }), "\n          ").concat(i, "\n        </div>\n      </div>"),
            o = e.assetType === t8 || e.assetType === t7,
            u = o ? n.get(nl, {}) : n.get("Action.EquipMyAvatar", {});
        oU({
            titleText: n.get("Heading.PurchaseSucceeded", {}),
            bodyContent: a,
            declineText: n.get("Action.BackToShop", {}),
            acceptText: u,
            onAccept: function() {
                t$.sendUserPurchaseFlowEvent({
                    triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: t$.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: t$.ENUM_VIEW_MESSAGE.OK,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), oG("AutoPurchaseSucceedEquipMyAvatar", e.assetType);
                var t, n = e.itemPath;
                return (nN.supportLocalizedUrls && (n = (0, nN.removeUrlLocale)(n)), o) ? n.startsWith(t3) ? hN("".concat(e.itemPath, "?#!/store")) : hN(e.itemPath) : void 0 !== (t = (0, nN.getAbsoluteUrl)("/my/avatar")) && "" !== t && (eO.expireUpsellCookie(), window.location.href = t), !1
            },
            onDecline: function() {
                return r.show(), t$.sendUserPurchaseFlowEvent({
                    triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: t$.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), oG("AutoPurchaseSucceedBackToShop", e.assetType), hN(e.itemPath), !1
            },
            onCancel: function() {
                return r.show(), t$.sendUserPurchaseFlowEvent({
                    triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: t$.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), oG("AutoPurchaseSucceedClose", e.assetType), hN(e.itemPath), !1
            },
            allowHtmlContentInBody: !0,
            allowHtmlContentInFooter: !1,
            fieldValidationRequired: !0,
            showDecline: !o,
            dismissable: !1,
            xToCancel: !0
        })
    }

    function hO(e, t) {
        oU({
            titleText: t.get("Heading.ErrorOccured", {}),
            bodyContent: t.get("Message.PurchaseErrorOccured", {}),
            imageUrl: e.alertImageUrl,
            acceptText: t.get(nl, {}),
            allowHtmlContentInBody: !0
        })
    }

    function hU(e, t, n) {
        var r, i = (null != (r = null == eu ? void 0 : eu.Roblox) ? r : {}).ItemPurchase;
        i ? i().openErrorView(e) : hO(t, n)
    }

    function hM(e, t, n, r) {
        return ec(function() {
            var i, a, o, u, l, s, c, d, f, h, p, m, v;
            return ev(this, function(g) {
                switch (g.label) {
                    case 0:
                        i = {
                            url: e,
                            withCredentials: !0,
                            retryable: !1,
                            noCache: !0,
                            noPragma: !0
                        }, g.label = 1;
                    case 1:
                        return g.trys.push([1, 3, , 4]), s = eU({
                            expectedCurrency: t.expectedCurrency,
                            expectedPrice: t.expectedPrice,
                            expectedSellerId: t.expectedSellerId,
                            expectedPromoId: t.expectedPromoId,
                            userAssetId: t.userAssetId,
                            collectibleItemId: null == (a = t.itemDetail) ? void 0 : a.collectibleItemId,
                            collectibleProductId: null == (o = t.itemDetail) ? void 0 : o.collectibleProductId,
                            expectedPurchaserId: null == (u = nk()) ? void 0 : u.id,
                            expectedPurchaserType: "User",
                            idempotencyKey: ek()
                        }, (null == (l = t.offerIds) ? void 0 : l.length) ? {
                            offerIds: t.offerIds
                        } : {}, t.assetType === t8 && t.surface ? {
                            purchasePayload: {
                                surface: t.surface
                            }
                        } : {}), [4, nP.post(i, s)];
                    case 2:
                        if (500 === (c = g.sent().data).statusCode) return oG("AutoPurchaseErrorFromPurchaseApi", t.assetType), void 0 === c.showDivID && (c.showDivID = c.showDivId), void 0 === c.AssetID && (c.AssetID = c.assetId), n.hide(), hU(c, t, r), nW(), [2, Promise.resolve()];
                        if (t.isLibrary) {
                            var E, y, b, x;
                            E = c.assetId, b = oF.UrlSearchParams.parse(window.location.search, !1), d = {
                                assetId: E,
                                category: (x = function(e) {
                                    var t;
                                    return null != (t = b.get(e)) ? t : void 0
                                })("Category"),
                                creatorId: x("CreatorId"),
                                genre: x("GenreCsv"),
                                page: x("Page"),
                                position: x("Position"),
                                searchKeyword: x("SearchKeyword"),
                                sortAggregation: x("SortAggregation"),
                                sortType: x("SortType"),
                                userId: null == (y = nk()) ? void 0 : y.id,
                                searchId: x("SearchId")
                            }, (0, hR.sendEventWithTarget)("LibraryAssetAcquired", "Marketplace", d, hR.targetTypes.WWW)
                        }
                        return oG(nw, t.assetType), n.hide(), f = t.userBalance - t.expectedPrice, hB(t, f, r, n), [2, Promise.resolve()];
                    case 3:
                        if (h = g.sent(), n.hide(), oG(nA, t.assetType), p = h, (void 0 === h ? "undefined" : tn(h)) !== "object" || !("responseText" in p.request)) return [2, Promise.reject(p.request)];
                        if ("Bad Request" === (m = p.request).responseText) hO(t, r);
                        else try {
                            v = JSON.parse(m.responseText || ""), hU(v, t, r), nW()
                        } catch (e) {
                            return [2, Promise.reject(e)]
                        }
                        return [2, Promise.reject(h)];
                    case 4:
                        return [2]
                }
            })
        })()
    }

    function hF(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : void 0,
            n = arguments.length > 2 ? arguments[2] : void 0,
            r = arguments.length > 3 ? arguments[3] : void 0;
        return ec(function() {
            var i, a, o, u, l, s, c, d, f;
            return ev(this, function(h) {
                if (null == (i = e.itemContainerElemClassList) ? void 0 : i.contains("btn-disabled-primary")) return [2, Promise.resolve()];
                if (u = "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat("/game-passes/v1/game-passes/{productId}/purchase".replace("{productId}", e.productId)), l = "".concat(eG.EnvironmentUrls.economyApi).concat("/v1/purchases/products/{productId}".replace("{productId}", e.productId)), (null == (a = e.itemDetail) ? void 0 : a.collectibleItemId) && (c = e.itemDetail.collectibleItemInstanceId ? "/marketplace-sales/v1/item/{collectibleItemId}/purchase-resale" : "/marketplace-sales/v1/item/{collectibleItemId}/purchase-item", s = "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat(c.replace("{collectibleItemId}", e.itemDetail.collectibleItemId))), t) return [2, t({
                    productId: e.productId,
                    expectedPrice: e.expectedPrice,
                    expectedCurrency: e.expectedCurrency,
                    expectedPromoId: null == (d = e.expectedPromoId) ? void 0 : d.toString(),
                    expectedSellerId: e.expectedSellerId,
                    userAssetId: null == (f = e.userAssetId) ? void 0 : f.toString()
                })];
                if (oG("AutoPurchaseStarted", e.assetType), null == (o = e.itemDetail) ? void 0 : o.subscriptionTargetKey) {
                    var p;
                    return [2, (p = "".concat(eG.EnvironmentUrls.apiGatewayUrl).concat("/v1/subscriptions/purchase-with-robux/{subscriptionTargetKey}".replace("{subscriptionTargetKey}", encodeURIComponent(e.itemDetail.subscriptionTargetKey))), ec(function() {
                        var t, i, a;
                        return ev(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    t = {
                                        url: p,
                                        withCredentials: !0,
                                        retryable: !1,
                                        noCache: !0,
                                        noPragma: !0
                                    }, o.label = 1;
                                case 1:
                                    return o.trys.push([1, 3, , 4]), [4, nP.post(t, {
                                        priceInRobux: e.expectedPrice,
                                        idempotencyKey: ek()
                                    })];
                                case 2:
                                    return o.sent(), oG(nw, e.assetType), n.hide(), i = e.userBalance - e.expectedPrice, hB(e, i, r, n), [2, Promise.resolve()];
                                case 3:
                                    return a = o.sent(), n.hide(), oG(nA, e.assetType), hO(e, r), [2, Promise.reject(a)];
                                case 4:
                                    return [2]
                            }
                        })
                    })())]
                }
                return e.assetType === t8 ? [2, hM(u, e, n, r)] : s ? [2, hM(s, e, n, r)] : [2, hM(l, e, n, r)]
            })
        })()
    }
    var hL = function(e) {
        var t = e.thumbnailImageUrl;
        return (0, nV.jsxs)("div", {
            className: "item-preview",
            style: {
                overflow: "hidden",
                maxWidth: "100%"
            },
            children: [(0, nV.jsx)("div", {
                className: "item-card-thumb",
                children: (0, nV.jsx)("img", {
                    alt: "item preview",
                    src: null != t ? t : "",
                    style: {
                        width: "150px",
                        height: "150px",
                        objectFit: "cover",
                        borderRadius: "8px"
                    }
                })
            }), (0, nV.jsx)("div", {
                className: "item-info text-name"
            })]
        })
    };

    function hk(e, t, n, r, i) {
        var a = n.buyButtonElementDataset,
            o = function(e, t) {
                var n, r, i, a, o = eO.constants.UPSELL_TARGET_ITEM_URL_REGEX.exec(window.location.pathname);
                if (eO.constants.UPSELL_TARGET_ITEM_URL_REGEX.lastIndex = 0, Array.isArray(o) && o.length > 0 && (a = eA(o, 1)[0]), !a || !e || Object.keys(e).length < 4) return "";
                var u = ek(),
                    l = "".concat(e.expectedCurrency, ",").concat(e.expectedPrice, ",").concat(e.expectedSellerId, ",").concat(null != (n = e.userassetId) ? n : ""),
                    s = e.productId || "";
                s += ",".concat(e.collectibleItemId || ""), s += ",".concat(e.collectibleItemInstanceId || ""), s += ",".concat(e.collectibleProductId || ""), s += ",".concat(e.subscriptionTargetKey || ""), s += ",".concat(encodeURIComponent(e.itemName || ""));
                var c = "".concat(u, ",").concat(a, ",").concat(null != (r = null == (i = nk()) ? void 0 : i.id) ? r : "", ",").concat(l, ",").concat(s),
                    d = new Date;
                d.setHours(d.getHours() + 1);
                var f = [eO.constants.UPSELL_COOKIE_KEY, "=", encodeURIComponent(c), "; expires=".concat(d.toUTCString()), "; path=/", "; domain=.", eG.EnvironmentUrls.domain, ";"];
                document.cookie = f.join("");
                if (u && (null == t ? void 0 : t.length)) try {
                    window.sessionStorage.setItem(nG(u), JSON.stringify(t))
                } catch (e) {}
                return u
            }(a && null != r ? eM(eU({}, a), {
                expectedPrice: String(r)
            }) : a, i),
            u = n.surface;
        if (o && u) try {
            window.sessionStorage.setItem(oX(o), JSON.stringify(u))
        } catch (e) {}
        oG("UpsellContinued", null == a ? void 0 : a.assetType), t$.sendUserPurchaseFlowEvent({
            triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
            purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
            viewMessage: t$.ENUM_VIEW_MESSAGE.GO_TO_ROBUX_PURCHASE_PAGE
        }), window.location.href = (0, nN.getAbsoluteUrl)("".concat("/upgrades/paymentmethods", "?ap=").concat(e.roblox_product_id, "&UpsellUuid=").concat(o))
    }

    function hH(e, t, n, r) {
        var i = Date.now(),
            a = i - t;
        t$.sendUserPurchaseFlowEvent({
            triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
            purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
            viewMessage: e,
            eventMetadata: {
                userBalance: n.userBalanceRobux.toString(),
                itemCost: r.expectedItemPrice.toString(),
                modalImpressionTimeInMs: a.toString(),
                modalStartTimeInMs: t.toString(),
                modalEndTimeInMs: i.toString()
            }
        })
    }
    var hj = window.Roblox["core-scripts"].util.pageName;

    function hG(e, t) {
        try {
            (0, hR.sendEventWithTarget)("ItemPurchaseUpsellEvent", e, t, hR.targetTypes.WWW)
        } catch (e) {}
    }
    var hW = function(e) {
            var t = document.querySelector('.PurchaseButton[data-product-id="'.concat(e.productId, '"]')),
                n = null == t ? void 0 : t.closest(".store-card"),
                r = null == n ? void 0 : n.querySelector(".gear-passes-asset img");
            return r ? r.src : null
        },
        hV = function(e, t) {
            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : window.location.pathname;
            if (n.includes(t3)) {
                if (!t) throw Error("button data not exist");
                if (oG("UpsellFromGamesPage", t.assetType), "Subscription" === t.assetType) return e.imageurl;
                var r = hW(t);
                if (!r) throw oG("UpsellThumbnailProcessFailed", t.assetType), Error("thumbnail image url process failed");
                return r
            }
            return e.imageurl
        },
        hX = function() {
            function e(t) {
                var n, r = this;
                ef(this, e), em(this, "intl", void 0), em(this, "intlProvider", void 0), em(this, "translationResource", void 0), em(this, "loadingOverlay", void 0), em(this, "_state", {
                    purchased: !1,
                    retryRemainTimes: 5,
                    timeoutHandle: null
                }), em(this, "_checkBalanceAndPurchase", function(e, t) {
                    return ec(function() {
                        var n, r, i;
                        return ev(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    if (n = this, this._state.purchased) return [2, Promise.resolve()];
                                    a.label = 1;
                                case 1:
                                    return a.trys.push([1, 5, , 6]), r = this.translationResource.get("Label.WaitingForRobux", {}), this.loadingOverlay.updateMessage(r), [4, ec(function() {
                                        var e, t, n, r;
                                        return ev(this, function(i) {
                                            switch (i.label) {
                                                case 0:
                                                    n = {
                                                        url: "".concat(eG.EnvironmentUrls.economyApi).concat("/v1/users/{userId}/currency".replace("{userId}", null != (e = null == (t = nk()) ? void 0 : t.id) ? e : "")),
                                                        withCredentials: !0,
                                                        retryable: !1,
                                                        noCache: !0
                                                    }, i.label = 1;
                                                case 1:
                                                    return i.trys.push([1, 3, , 4]), [4, nP.get(n)];
                                                case 2:
                                                    if (200 === (r = i.sent()).status) return [2, r.data.robux];
                                                    return [2, Promise.reject()];
                                                case 3:
                                                    return [2, Promise.reject(i.sent())];
                                                case 4:
                                                    return [2]
                                            }
                                        })
                                    })()];
                                case 2:
                                    if (e.userBalance = i = a.sent(), !(i >= e.expectedPrice)) return [3, 4];
                                    return [4, hF(e, t, this.loadingOverlay, this.translationResource)];
                                case 3:
                                    a.sent(), this._stopPeriodicChecking(), this._state.purchased = !0, a.label = 4;
                                case 4:
                                    return this._state.purchased || (this._state.retryRemainTimes > 0 ? (this._state.timeoutHandle = window.setTimeout(function() {
                                        return ec(function() {
                                            return ev(this, function(n) {
                                                switch (n.label) {
                                                    case 0:
                                                        return [4, this._checkBalanceAndPurchase(e, t)];
                                                    case 1:
                                                        return n.sent(), [2]
                                                }
                                            })
                                        }).call(n)
                                    }, 1e3), this._state.retryRemainTimes -= 1) : (oG("AutoPurchaseFailedDueToStillLowBalance", null == e ? void 0 : e.assetType), this._processGenericErrorState(e))), [3, 6];
                                case 5:
                                    return a.sent(), oG(nA, null == e ? void 0 : e.assetType), this._processGenericErrorState(e), [3, 6];
                                case 6:
                                    return [2, Promise.resolve()]
                            }
                        })
                    }).call(r)
                }), em(this, "_stopPeriodicChecking", function() {
                    r._state.timeoutHandle && (clearTimeout(r._state.timeoutHandle), r._state.timeoutHandle = null)
                }), em(this, "_processGenericErrorState", function(e) {
                    r.loadingOverlay.hide(), hO(e, r.translationResource), nW()
                });
                var i = new(eE())(t ? eD() : void 0);
                this.intl = i, this.intlProvider = null != (n = null == t ? void 0 : t.intlProvider) ? n : new ey.TranslationResourceProvider(i), this.translationResource = this.intlProvider.getTranslationResource(t5), this.loadingOverlay = new hT
            }
            return ep(e, [{
                key: "startItemUpsellProcess",
                value: function(e, t, n) {
                    return ec(function(e, t, n) {
                        var r, i, a, o, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x = arguments;
                        return ev(this, function(_) {
                            var C, w, A, S, P, T, R, N, I, D;
                            switch (_.label) {
                                case 0:
                                    if (r = x.length > 3 && void 0 !== x[3] ? x[3] : null == (C = document.getElementById(t2)) ? void 0 : C.dataset, i = x.length > 4 && void 0 !== x[4] && x[4], !(o = r) || t.isLimited || (null == t || null == (a = t.buyButtonElementDataset) ? void 0 : a.assetType) === "Product") return n(e), [2, Promise.reject(e)];
                                    if (u = eO.constants.UPSELL_TARGET_ITEM_URL_REGEX.exec(window.location.pathname), eO.constants.UPSELL_TARGET_ITEM_URL_REGEX.lastIndex = 0, !Array.isArray(u)) return [3, 5];
                                    _.label = 1;
                                case 1:
                                    return _.trys.push([1, 4, , 5]), [4, ec(function() {
                                        return ev(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return e.trys.push([0, 2, , 3]), [4, (0, hv.callBehaviour)("vng-buy-robux")];
                                                case 1:
                                                    return [2, Promise.resolve(e.sent().shouldShowVng)];
                                                case 2:
                                                    return [2, Promise.reject(e.sent())];
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })()];
                                case 2:
                                    if (_.sent()) return t$.startRobuxUpsellFlow({
                                        assetType: null != (l = null == (s = t.buyButtonElementDataset) ? void 0 : s.assetType) ? l : "",
                                        isReseller: !!(null == (c = t.buyButtonElementDataset) ? void 0 : c.userassetId),
                                        itemId: null == (d = t.buyButtonElementDataset) ? void 0 : d.productId
                                    }), o.thumbnailImageUrl = hV(o, t.buyButtonElementDataset), w = o, A = this.translationResource, S = this.intlProvider, R = nj(t.expectedItemPrice), N = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(null != (P = w.thumbnailImageUrl) ? P : "", "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nR.escapeHtml)(t.assetName), "</div>\n          <div class='text-robux item-card-price'>").concat(R, "</div>\n        </div>\n      </div>"), oG(nb, null == (T = t.buyButtonElementDataset) ? void 0 : T.assetType), t$.sendUserPurchaseFlowEvent({
                                        triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                        purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                    }), I = N + (A.get(no, {}) || "<div class='modal-message-block text-center border-top'>Sorry, you don't have enough Robux to buy this item. Would you like to purchase a Robux package?</div>"), D = A.get("Message.InsufficientRobuxRedirectToExternalPartner", {}) || "<div class='text-footer modal-message-block text-center'> You will be taken to our partner’s page to complete the purchase.</div>", oU({
                                        titleText: A.get(ni, {}) || "Insufficient Robux",
                                        bodyContent: I,
                                        declineText: A.get(nr, {}),
                                        acceptText: A.get(nn, {}) || "Buy Robux",
                                        onAccept: function() {
                                            var e;
                                            return t$.sendUserPurchaseFlowEvent({
                                                triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: t$.ENUM_VIEW_MESSAGE.BUY_ROBUX
                                            }), (e = t.buyButtonElementDataset, ec(function() {
                                                return ev(this, function(t) {
                                                    try {
                                                        var n, r, i, a;
                                                        return t$.sendUserPurchaseFlowEvent({
                                                            triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                            isMidPurchaseStep: !0,
                                                            viewName: t$.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                            purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN,
                                                            viewMessage: t$.ENUM_VIEW_MESSAGE.EXTERNAL_LINK_MODAL
                                                        }), oG("ContinueBuyRobuxOnExternalSite", null == e ? void 0 : e.assetType), n = S.getTranslationResource(t6), r = S.getTranslationResource(t4), i = "<br /><br />", a = n.get(no, {
                                                            lineBreak: i,
                                                            linebreak: i
                                                        }) || "This purchase must be completed on our partner’s website. You will be returned to Roblox after the purchase is completed.<br /><br /> Proceed to partner website for payment?", oU({
                                                            titleText: n.get("Heading.InsufficientRobuxLeaveRoblox", {}) || "Leaving Roblox",
                                                            bodyContent: "<div class='modal-message-block text-center'>".concat(a, "</div>"),
                                                            declineText: r.get(ns, {}),
                                                            acceptText: r.get("Action.ContinueToPayment", {}) || "Continue to Payment",
                                                            onAccept: function() {
                                                                t$.sendUserPurchaseFlowEvent({
                                                                    triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: t$.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: t$.ENUM_VIEW_MESSAGE.CONTINUE_TO_VNG
                                                                }), oG("ConfirmLeaveRobloxModal", null == e ? void 0 : e.assetType), hD()
                                                            },
                                                            onDecline: function() {
                                                                t$.sendUserPurchaseFlowEvent({
                                                                    triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: t$.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL
                                                                }), oG(nC, null == e ? void 0 : e.assetType)
                                                            },
                                                            onCancel: function() {
                                                                t$.sendUserPurchaseFlowEvent({
                                                                    triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: t$.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL
                                                                }), oG(nC, null == e ? void 0 : e.assetType)
                                                            },
                                                            allowHtmlContentInBody: !0,
                                                            allowHtmlContentInFooter: !1,
                                                            fieldValidationRequired: !0,
                                                            xToCancel: !0
                                                        }), [2, Promise.resolve()]
                                                    } catch (e) {
                                                        return [2, Promise.reject(e)]
                                                    }
                                                })
                                            })()).catch(function() {
                                                var e;
                                                oG("LeaveRobloxFailedToShown", null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType), hD()
                                            }), !1
                                        },
                                        onDecline: function() {
                                            var e;
                                            t$.sendUserPurchaseFlowEvent({
                                                triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL
                                            }), oG(nx, null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType)
                                        },
                                        onCancel: function() {
                                            var e;
                                            t$.sendUserPurchaseFlowEvent({
                                                triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL
                                            }), oG(nx, null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType)
                                        },
                                        allowHtmlContentInBody: !0,
                                        allowHtmlContentInFooter: !0,
                                        footerText: D,
                                        fieldValidationRequired: !0,
                                        xToCancel: !0
                                    }), [2, Promise.resolve()];
                                    return [4, nT(o, t)];
                                case 3:
                                    if (200 === (f = _.sent()).status && f.data) return t$.startRobuxUpsellFlow({
                                        assetType: null != (h = null == (p = t.buyButtonElementDataset) ? void 0 : p.assetType) ? h : "",
                                        isReseller: !!(null == (m = t.buyButtonElementDataset) ? void 0 : m.userassetId),
                                        itemId: null == (v = t.buyButtonElementDataset) ? void 0 : v.productId
                                    }), o.thumbnailImageUrl = hV(o, t.buyButtonElementDataset), ! function(e, t, n, r, i, a, o) {
                                        var u, l, s = arguments.length > 7 && void 0 !== arguments[7] && arguments[7],
                                            c = nj(t.expectedItemPrice),
                                            d = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(null != (u = n.thumbnailImageUrl) ? u : "", "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nR.escapeHtml)(t.assetName), "</div>\n          <div class='text-robux item-card-price'>").concat(c, "</div>\n        </div>\n      </div>");
                                        oG(nb, null == (l = t.buyButtonElementDataset) ? void 0 : l.assetType), t$.sendUserPurchaseFlowEvent({
                                                triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                            }),
                                            function(e, t, n, r, i, a, o, u) {
                                                var l = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                                                    s = Date.now(),
                                                    c = "<a class='text-link-secondary terms-of-use-link' target='_blank' href='".concat((0, nI.getUrlWithLocale)(t1, a.getRobloxLocale()), "'>"),
                                                    d = nj(t.shortfallPrice, !1),
                                                    f = nj(i.robux_amount),
                                                    h = i.robux_amount_before_bonus ? nj(i.robux_amount_before_bonus, !1, !0) : "",
                                                    p = e + o.get("Message.InsufficientRobuxNew", {
                                                        divTagStart: "<div class='modal-message-block text-center border-top'>",
                                                        divTagEnd: "</div>",
                                                        robuxNeeded: d,
                                                        robuxPackageAmount: f,
                                                        originalRobuxPackageAmount: h,
                                                        sentenceSplit: "<br>",
                                                        lineBreak: "",
                                                        aTagStart: c,
                                                        aTagEnd: "</a>",
                                                        divTagFooterStart: "<div class='modal-message-block text-center border-top modal-legal-footer'>",
                                                        divTagFooterEnd: "</div>"
                                                    }),
                                                    m = o.get(na, {});

                                                function v() {
                                                    var e, t;
                                                    return hH(t$.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n), oV(i, null != (e = null == (t = nk()) ? void 0 : t.isUnder13) && e, function() {
                                                        return hk(i, r, n)
                                                    }, u, n.buyButtonElementDataset).catch(function() {
                                                        var e;
                                                        oG(nS, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType), hk(i, r, n)
                                                    }), !1
                                                }

                                                function g() {
                                                    var e;
                                                    hH(t$.ENUM_VIEW_MESSAGE.CANCEL, s, r, n), oG(nx, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType)
                                                }
                                                if (l) {
                                                    var E, y, b, x, _, C, w, A, S = (null == (x = n.buyButtonElementDataset) ? void 0 : x.assetType) === "Subscription",
                                                        P = S && n.thumbnail ? n.thumbnail : hL({
                                                            thumbnailImageUrl: null != (E = r.thumbnailImageUrl) ? E : ""
                                                        }),
                                                        T = null != (y = null == (_ = n.buyButtonElementDataset) ? void 0 : _.collectibleItemId) ? y : null,
                                                        R = null != (b = null == (C = n.buyButtonElementDataset) ? void 0 : C.rentalOptionDays) ? b : null,
                                                        N = Number(r.userBalanceRobux),
                                                        I = i,
                                                        D = 0;
                                                    A = hP({
                                                        variant: "standard",
                                                        expectedPrice: n.expectedItemPrice,
                                                        upsellProduct: i,
                                                        assetName: n.assetName,
                                                        assetType: (null == (w = n.buyButtonElementDataset) ? void 0 : w.assetType) || "",
                                                        thumbnail: P,
                                                        currentRobuxBalance: N,
                                                        onAccept: v,
                                                        onCancel: g,
                                                        priceSuffix: S ? n.priceSuffix : void 0,
                                                        title: S ? o.get("Action.BuyRobuxAndSubscription", {}) : void 0,
                                                        discountInformation: n.discountInformation,
                                                        collectibleItemId: T,
                                                        rentalOptionDays: R,
                                                        isLimited: n.isLimited,
                                                        onRefetchPackage: function(e) {
                                                            if (!Number.isFinite(N) || !(e <= N)) {
                                                                var t = D += 1;
                                                                null == A || A.setPackageLoading(!0), nT(r, n, e).then(function(e) {
                                                                    t === D && (200 === e.status && e.data ? (I = e.data, null == A || A.updatePackage(e.data, !1)) : null == A || A.setPackageLoading(!1))
                                                                }).catch(function() {
                                                                    t === D && (null == A || A.setPackageLoading(!1))
                                                                })
                                                            }
                                                        },
                                                        onAcceptOffers: function(e) {
                                                            var t, i, a = e.purchasePrice,
                                                                o = e.offerIds;
                                                            hH(t$.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n);
                                                            var l = o.length ? o : void 0;
                                                            return oV(I, null != (t = null == (i = nk()) ? void 0 : i.isUnder13) && t, function() {
                                                                return hk(I, r, n, a, l)
                                                            }, u, n.buyButtonElementDataset).catch(function() {
                                                                var e;
                                                                oG(nS, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType), hk(I, r, n, a, l)
                                                            }), !1
                                                        },
                                                        onDirectPurchase: function(e) {
                                                            var t = e.purchasePrice,
                                                                i = e.offerIds;
                                                            hH(t$.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n), (function(e) {
                                                                return ec(function(e) {
                                                                    var t, n, r, i, a, o, u, l, s, c, d, f, h, p;
                                                                    return ev(this, function(m) {
                                                                        switch (m.label) {
                                                                            case 0:
                                                                                return t = e.itemDetail, n = e.itemPurchaseAjaxData, r = e.purchasePrice, i = e.offerIds, a = e.userBalance, o = e.translationResource, h = {
                                                                                    itemContainerElemClassList: void 0,
                                                                                    assetType: null != (u = null == (f = t.buyButtonElementDataset) ? void 0 : f.assetType) ? u : "",
                                                                                    assetName: (0, nR.escapeHtml)(t.assetName),
                                                                                    productId: null != (l = null == f ? void 0 : f.productId) ? l : "",
                                                                                    expectedPrice: r,
                                                                                    expectedCurrency: Number(null == f ? void 0 : f.expectedCurrency) || 1,
                                                                                    expectedPromoId: void 0,
                                                                                    expectedSellerId: Number(null == f ? void 0 : f.expectedSellerId) || 0,
                                                                                    userAssetId: (null == f ? void 0 : f.userassetId) ? Number(f.userassetId) : void 0,
                                                                                    context: "",
                                                                                    isLibrary: !1,
                                                                                    itemThumbnailUrl: null != (s = null != (c = n.thumbnailImageUrl) ? c : n.imageurl) ? s : "",
                                                                                    itemPath: window.location.pathname,
                                                                                    alertImageUrl: null != (d = n.alerturl) ? d : "",
                                                                                    userBalance: a,
                                                                                    itemPurchaseAjaxData: n,
                                                                                    itemDetail: f,
                                                                                    offerIds: i.length ? i : void 0
                                                                                }, (p = new hT).show(), p.updateMessage(o.get(nu, {})), [4, hF(h, null, p, o)];
                                                                            case 1:
                                                                                return m.sent(), [2]
                                                                        }
                                                                    })
                                                                }).apply(this, arguments)
                                                            })({
                                                                itemDetail: n,
                                                                itemPurchaseAjaxData: r,
                                                                purchasePrice: t,
                                                                offerIds: i,
                                                                userBalance: N,
                                                                translationResource: o
                                                            }).catch(function() {})
                                                        }
                                                    });
                                                    return
                                                }
                                                oU({
                                                    titleText: m,
                                                    bodyContent: p,
                                                    footerText: "",
                                                    declineText: o.get(nr, {}),
                                                    acceptText: o.get(nt, {}),
                                                    onAccept: v,
                                                    onDecline: function() {
                                                        var e;
                                                        hH(t$.ENUM_VIEW_MESSAGE.CANCEL, s, r, n), oG(nx, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType)
                                                    },
                                                    onCancel: g,
                                                    allowHtmlContentInBody: !0,
                                                    allowHtmlContentInFooter: !1,
                                                    fieldValidationRequired: !0,
                                                    xToCancel: !0
                                                })
                                            }(d, e, t, n, r, i, a, o, s)
                                    }(e, t, o, f.data, this.intl, this.intlProvider.getTranslationResource(t5), this.intlProvider, i), [2, Promise.resolve()];
                                    return 204 !== f.status && (200 !== f.status || f.data) ? oG("UpsellFailedDueToFailedPackageRequest", null == (E = t.buyButtonElementDataset) ? void 0 : E.assetType) : oG("UpsellFailedDueToNoAvailablePackage", null == (g = t.buyButtonElementDataset) ? void 0 : g.assetType), [3, 5];
                                case 4:
                                    return y = _.sent(), oG("UpsellFailed", null == (b = t.buyButtonElementDataset) ? void 0 : b.assetType), n(e), [2, Promise.reject(y)];
                                case 5:
                                    return n(e), [2, Promise.reject(e)]
                            }
                        })
                    }).apply(this, arguments)
                }
            }, {
                key: "showExceedLargestInsufficientRobuxModal",
                value: function(e, t, n) {
                    var r, i, a = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : null == (r = document.getElementById(t2)) ? void 0 : r.dataset,
                        o = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
                    if (oG("UpsellExceedLargestEntryPoint", null == t ? void 0 : t.assetType), !(null == a ? void 0 : a.imageurl)) {
                        oG("UpsellExceedLargestNoThumbnailImage", null == t ? void 0 : t.assetType), n();
                        return
                    }
                    try {
                        t$.startRobuxUpsellFlow({
                                assetType: null != (i = null == t ? void 0 : t.assetType) ? i : "",
                                isReseller: !!(null == t ? void 0 : t.userassetId),
                                itemId: null == t ? void 0 : t.productId
                            }),
                            function(e, t, n, r) {
                                var i, a = arguments.length > 4 && void 0 !== arguments[4] && arguments[4],
                                    o = arguments.length > 5 ? arguments[5] : void 0,
                                    u = nj(e),
                                    l = parseInt(n.expectedPrice, 10),
                                    s = nj(l),
                                    c = window.location.pathname;
                                nN.supportLocalizedUrls && (c = (0, nN.removeUrlLocale)(c));
                                var d = t;
                                c.startsWith(t3) && (d = null != (i = hW(n)) ? i : d);
                                var f = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(d, "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nR.escapeHtml)(n.itemName), "</div>\n          <div class='text-robux item-card-price'>").concat(s, "</div>\n        </div>\n      </div>") + r.get("Message.InsufficientRobuxExceedLargestPackage", {
                                    divTagStart: "<div class='modal-message-block text-center border-top'>",
                                    divTagEnd: "</div>",
                                    robuxNeeded: u
                                });

                                function h() {
                                    var e, t, r, i;
                                    return t$.sendUserPurchaseFlowEvent({
                                        triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                        viewMessage: t$.ENUM_VIEW_MESSAGE.GO_TO_ROBUX_STORE
                                    }), oG("UpsellExceedLargestGoToRobuxStoreClicked", null == n ? void 0 : n.assetType), ! function(e, t) {
                                        if (e && t) {
                                            window.location.href = (0, nI.getUrlWithQueries)("/Upgrades/Robux.aspx", {
                                                ctx: ""
                                            });
                                            return
                                        }
                                        window.location.href = (0, nN.getAbsoluteUrl)("/upgrades/robux?ctx=upsell")
                                    }(null != (e = null == (r = (0, ej.getDeviceMeta)()) ? void 0 : r.isTablet) && e, null != (t = null == (i = (0, ej.getDeviceMeta)()) ? void 0 : i.isUniversalApp) && t), !1
                                }

                                function p() {
                                    t$.sendUserPurchaseFlowEvent({
                                        triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                        viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL
                                    }), oG(nx, null == n ? void 0 : n.assetType)
                                }
                                if (t$.sendUserPurchaseFlowEvent({
                                        triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                    }), oG("UpsellExceedLargestShown", n.assetType), a) {
                                    var m = !0 === n.isPrivateServer && o ? o : hL({
                                        thumbnailImageUrl: null != d ? d : ""
                                    });
                                    hP({
                                        variant: "tooExpensive",
                                        expectedPrice: l,
                                        assetName: n.itemName,
                                        thumbnail: m,
                                        onAccept: h,
                                        onCancel: p
                                    });
                                    return
                                }
                                oU({
                                    titleText: r.get(ni, {}),
                                    bodyContent: f,
                                    declineText: r.get(nr, {}),
                                    acceptText: r.get("Action.GoToRobuxStore", {}),
                                    onAccept: h,
                                    onDecline: function() {
                                        t$.sendUserPurchaseFlowEvent({
                                            triggerContext: t$.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                            isMidPurchaseStep: !0,
                                            viewName: t$.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                            purchaseEventType: t$.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                            viewMessage: t$.ENUM_VIEW_MESSAGE.CANCEL
                                        }), oG("UpsellExceedLargestCancelled", null == n ? void 0 : n.assetType)
                                    },
                                    onCancel: p,
                                    allowHtmlContentInBody: !0,
                                    allowHtmlContentInFooter: !1,
                                    fieldValidationRequired: !0,
                                    xToCancel: !0
                                })
                            }(e, a.imageurl, t, this.intlProvider.getTranslationResource(t5), o), oG("UpsellExceedLargestModalExpTrue", null == t ? void 0 : t.assetType)
                    } catch (e) {
                        oG("UpsellExceedLargestModalExpError", null == t ? void 0 : t.assetType), n()
                    }
                }
            }, {
                key: "initiateAutoPurchase",
                value: function(e, t) {
                    return ec(function(e, t) {
                        var n, r, i, a, o, u, l, s, c = arguments;
                        return ev(this, function(d) {
                            switch (d.label) {
                                case 0:
                                    n = c.length > 2 && void 0 !== c[2] ? c[2] : document.getElementById(t2), r = c.length > 3 && void 0 !== c[3] ? c[3] : document.getElementById("item-container"), this._state = {
                                        purchased: !1,
                                        retryRemainTimes: 5,
                                        timeoutHandle: null
                                    }, this.loadingOverlay.show(), oG("AutoPurchaseEntryPoint", ny), d.label = 1;
                                case 1:
                                    var f, h, p;
                                    return d.trys.push([1, 3, , 4]), (!e || !(e.startsWith("/catalog/") || e.startsWith("/bundles/") || e.startsWith("/game-pass/") || e.startsWith(t3)) || e.includes("UpsellUuid=")) && (eO.expireUpsellCookie(), window.location.href = (0, nN.getAbsoluteUrl)("/catalog")), [4, (f = r, h = null == r ? void 0 : r.dataset, p = null == n ? void 0 : n.dataset, ec(function() {
                                        var t, n, r, i, a, o, u, l, s, c, d, m, v;
                                        return ev(this, function(g) {
                                            switch (g.label) {
                                                case 0:
                                                    return [4, ec(function() {
                                                        var t, n, r, i, a, o, u, l, s;
                                                        return ev(this, function(c) {
                                                            var d, f;
                                                            switch (c.label) {
                                                                case 0:
                                                                    if ((t = eO.parseUpsellCookie()) && 0 !== Object.keys(t).length && (!t.targetItemUrl || e.startsWith(t.targetItemUrl)) || (oG("AutoPurchasePotentialHackingActionSpotted2", ny), hG(np, {
                                                                            itemPath: e,
                                                                            upsellCookieData: t
                                                                        }), nW(), hN(e)), (n = p) || (nW(), hN(e)), t.subscriptionTargetKey) return i = {
                                                                        expectedPrice: t.expectedPrice || "0",
                                                                        expectedCurrency: t.expectedCurrency || "1",
                                                                        expectedSellerId: t.expectedSellerId || "",
                                                                        assetType: "Subscription",
                                                                        productId: t.productId || "0",
                                                                        itemName: String(t.itemName || (null == h ? void 0 : h.itemName) || ""),
                                                                        subscriptionTargetKey: String(null != (r = t.subscriptionTargetKey) ? r : "")
                                                                    }, [2, [n, i]];
                                                                    c.label = 1;
                                                                case 1:
                                                                    return c.trys.push([1, 3, , 4]), [4, (o = t.collectibleItemId ? null == h ? void 0 : h.productId : t.productId, ec(function() {
                                                                        var t, n;
                                                                        return ev(this, function(r) {
                                                                            switch (r.label) {
                                                                                case 0:
                                                                                    if (!o) return [2, Promise.reject()];
                                                                                    r.label = 1;
                                                                                case 1:
                                                                                    return r.trys.push([1, 3, , 4]), [4, ec(function() {
                                                                                        var e, t, n, r;
                                                                                        return ev(this, function(i) {
                                                                                            switch (i.label) {
                                                                                                case 0:
                                                                                                    e = "/v1/products/{productId}".replace("{productId}", o), t = {
                                                                                                        url: "".concat(eG.EnvironmentUrls.economyApi).concat(e),
                                                                                                        withCredentials: !0
                                                                                                    }, i.label = 1;
                                                                                                case 1:
                                                                                                    return i.trys.push([1, 3, , 4]), [4, nP.get(t)];
                                                                                                case 2:
                                                                                                    if (200 !== (n = i.sent()).status || "Success" !== n.data.reason) return [2, Promise.reject(null == n || null == (r = n.data) ? void 0 : r.reason)];
                                                                                                    return [2, Promise.resolve(n.data)];
                                                                                                case 3:
                                                                                                    return [2, Promise.reject(i.sent())];
                                                                                                case 4:
                                                                                                    return [2]
                                                                                            }
                                                                                        })
                                                                                    })()];
                                                                                case 2:
                                                                                    if (!(t = r.sent()) || 0 === Object.keys(t).length) return oG("AutoPurchasePotentialHackingActionSpotted3", ny), hG(nv, {
                                                                                        itemPath: e,
                                                                                        productId: o
                                                                                    }), [2, Promise.reject()];
                                                                                    return [2, t];
                                                                                case 3:
                                                                                    return n = r.sent(), oG("AutoPurchasePotentialHackingActionSpotted4", ny), hG(nm, {
                                                                                        itemPath: e,
                                                                                        productId: o,
                                                                                        error: n
                                                                                    }), [2, Promise.reject(n)];
                                                                                case 4:
                                                                                    return [2]
                                                                            }
                                                                        })
                                                                    })())];
                                                                case 2:
                                                                    return a = c.sent(), [3, 4];
                                                                case 3:
                                                                    return u = c.sent(), hG(ng, {
                                                                        itemPath: e,
                                                                        upsellCookieData: t,
                                                                        error: u
                                                                    }), nW(), hN(e), [2, Promise.reject()];
                                                                case 4:
                                                                    return [4, (d = a.assetId, f = a.assetType, ec(function() {
                                                                        var e, t, n, r, i;
                                                                        return ev(this, function(a) {
                                                                            switch (a.label) {
                                                                                case 0:
                                                                                    f === t8 ? (t = "/v1/game-passes", e = {
                                                                                        gamePassIds: d
                                                                                    }) : f === t9 ? (t = "/v1/bundles/thumbnails", e = {
                                                                                        bundleIds: d
                                                                                    }) : (t = "/v1/assets", e = {
                                                                                        assetIds: d
                                                                                    }), e = eU({}, e, ne), n = {
                                                                                        url: "".concat(eG.EnvironmentUrls.thumbnailsApi).concat(t),
                                                                                        withCredentials: !0
                                                                                    }, a.label = 1;
                                                                                case 1:
                                                                                    return a.trys.push([1, 3, , 4]), [4, nP.get(n, e)];
                                                                                case 2:
                                                                                    if (i = eA((r = a.sent()).data.data, 1)[0], 200 !== r.status || !i) return [2, Promise.resolve(null)];
                                                                                    return [2, Promise.resolve(i.imageUrl)];
                                                                                case 3:
                                                                                    return a.sent(), [2, Promise.resolve(null)];
                                                                                case 4:
                                                                                    return [2]
                                                                            }
                                                                        })
                                                                    })())];
                                                                case 5:
                                                                    return l = c.sent(), n.imageurl = l || n.imageurl, s = {
                                                                        expectedPrice: t.expectedPrice || "0",
                                                                        expectedCurrency: t.expectedCurrency || "1",
                                                                        expectedSellerId: t.expectedSellerId || "",
                                                                        itemId: a.assetId || (null == h ? void 0 : h.itemId),
                                                                        itemName: a.assetName || (null == h ? void 0 : h.itemName),
                                                                        assetType: a.assetType || (null == h ? void 0 : h.assetType),
                                                                        assetGranted: null == h ? void 0 : h.assetGranted,
                                                                        assetTypeDisplayName: a.assetTypeDisplayName || (null == h ? void 0 : h.assetTypeDisplayName),
                                                                        assetTypeId: null == h ? void 0 : h.assetTypeId,
                                                                        productId: a.productId || t.productId || (null == h ? void 0 : h.productId),
                                                                        itemType: a.assetType || (null == h ? void 0 : h.itemType),
                                                                        currentTime: null == h ? void 0 : h.currentTime,
                                                                        isPurchaseEnabled: null == h ? void 0 : h.isPurchaseEnabled,
                                                                        placeproductpromotionId: null == h ? void 0 : h.placeproductpromotionId,
                                                                        userassetId: t.userAssetId || (null == h ? void 0 : h.userassetId),
                                                                        collectibleItemId: t.collectibleItemId || (null == h ? void 0 : h.collectibleItemId),
                                                                        collectibleItemInstanceId: t.collectibleItemInstanceId || (null == h ? void 0 : h.collectibleItemInstanceId),
                                                                        collectibleProductId: t.collectibleProductId || (null == h ? void 0 : h.collectibleProductId)
                                                                    }, [2, [n, s]]
                                                            }
                                                        })
                                                    })()];
                                                case 1:
                                                    n = (t = eA.apply(void 0, [g.sent(), 2]))[0], i = (r = t[1]).placeproductpromotionId, a = "LibraryItem" === (hj.PageNameProvider.getInternalPageName() || ""), o = parseInt(n.userBalanceRobux, 10), u = parseInt(r.expectedCurrency, 10), l = parseInt(r.expectedPrice, 10), s = parseInt(r.expectedSellerId, 10), c = {
                                                        itemContainerElemClassList: null == f ? void 0 : f.classList,
                                                        assetType: r.assetType,
                                                        assetName: (0, nR.escapeHtml)(r.itemName),
                                                        expectedSellerId: s,
                                                        expectedCurrency: u,
                                                        expectedPrice: l,
                                                        productId: r.productId,
                                                        isLibrary: a,
                                                        itemThumbnailUrl: n.imageurl,
                                                        itemPath: e,
                                                        alertImageUrl: n.alerturl,
                                                        userBalance: o,
                                                        itemPurchaseAjaxData: n,
                                                        itemDetail: r
                                                    }, i && (c.expectedPromoId = parseInt(i, 10)), r.userassetId && (c.userAssetId = parseInt(r.userassetId, 10)), (m = function(e) {
                                                        if (!e) return [];
                                                        try {
                                                            var t = window.sessionStorage.getItem(nG(e));
                                                            if (!t) return [];
                                                            var n = JSON.parse(t);
                                                            if (Array.isArray(n)) return n.filter(function(e) {
                                                                return "string" == typeof e
                                                            });
                                                            return []
                                                        } catch (e) {
                                                            return []
                                                        }
                                                    }(d = eO.parseUpsellCookie().upsellUuid)).length && (c.offerIds = m);
                                                    if (d) try {
                                                        window.sessionStorage.removeItem(nG(d))
                                                    } catch (e) {}
                                                    return (v = function(e) {
                                                        if (e) try {
                                                            var t = window.sessionStorage.getItem(oX(e));
                                                            return window.sessionStorage.removeItem(oX(e)), t ? JSON.parse(t) : void 0
                                                        } catch (e) {
                                                            return
                                                        }
                                                    }(d)) && (c.surface = v), [2, c]
                                            }
                                        })
                                    })())];
                                case 2:
                                    return i = d.sent(), [3, 4];
                                case 3:
                                    return d.sent(), this.loadingOverlay.hide(), nW(), [2, Promise.resolve()];
                                case 4:
                                    a = this.translationResource.get(nu, {}), o = i.userBalance, u = i.expectedPrice, d.label = 5;
                                case 5:
                                    if (d.trys.push([5, 9, , 10]), e.startsWith(t3) && (null == (l = document.getElementById("tab-store")) || l.click()), !(o > u)) return [3, 7];
                                    return this.loadingOverlay.updateMessage(a), [4, hF(i, t, this.loadingOverlay, this.translationResource)];
                                case 6:
                                    return d.sent(), this._state.purchased = !0, [2, Promise.resolve()];
                                case 7:
                                    return [4, this._checkBalanceAndPurchase(i, t)];
                                case 8:
                                    return d.sent(), [3, 10];
                                case 9:
                                    return s = d.sent(), this.loadingOverlay.hide(), oG(nA, null == i ? void 0 : i.assetType), hG(nE, {
                                        itemPurchaseObj: i,
                                        error: s
                                    }), nW(), [3, 10];
                                case 10:
                                    return [2, Promise.resolve()]
                            }
                        })
                    }).apply(this, arguments)
                }
            }]), e
        }();
    if (void 0 === window.Roblox && (window.Roblox = {}), void 0 === window.Roblox.ItemPurchaseUpsellService) {
        window.Roblox.ItemPurchaseUpsellService = new hX;
        var hz = !1;
        z = function() {
            if (!hz && el) {
                hz = !0;
                var e = el.createElement("div");
                el.body.appendChild(e), (0, er.render)((0, et.createElement)(nZ), e)
            }
        }
    }
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "ItemPurchaseUpsell");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/itemPurchaseUpsell-25d48dd8faded422.js.map