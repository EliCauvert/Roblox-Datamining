! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "01c866ff736dab8894597015885ac7968a214433"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "49b04810-8848-4f91-8992-90d22a7e1396", e._sentryDebugIdIdentifier = "sentry-dbid-49b04810-8848-4f91-8992-90d22a7e1396")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e, t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R, N, I, D, B, O, U, F, M, L, k, H, j, G, W, V, X, z, K, Y, q, Z, Q = {},
        J = {};

    function $(e) {
        var t = J[e];
        if (void 0 !== t) return t.exports;
        var n = J[e] = {
            exports: {}
        };
        return Q[e](n, n.exports, $), n.exports
    }
    $.m = Q, $.n = function(e) {
        var t = e && e.__esModule ? function() {
            return e.default
        } : function() {
            return e
        };
        return $.d(t, {
            a: t
        }), t
    }, $.d = function(e, t) {
        for (var n in t) $.o(t, n) && !$.o(e, n) && Object.defineProperty(e, n, {
            enumerable: !0,
            get: t[n]
        })
    }, $.o = function(e, t) {
        return Object.prototype.hasOwnProperty.call(e, t)
    }, $.r = function(e) {
        "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
            value: "Module"
        }), Object.defineProperty(e, "__esModule", {
            value: !0
        })
    }, $.nc = void 0, $.rv = function() {
        return "1.7.12"
    }, $.ruid = "bundler=rspack@1.7.12";
    var ee = window.React,
        et = $.n(ee),
        en = window.ReactDOM,
        er = $.n(en),
        ei = globalThis.window,
        eo = globalThis.document,
        ea = void 0 === ei ? void 0 : ei,
        eu = void 0 === eo ? void 0 : eo;

    function el(e, t, n, r, i, o, a) {
        try {
            var u = e[o](a),
                l = u.value
        } catch (e) {
            n(e);
            return
        }
        u.done ? t(l) : Promise.resolve(l).then(r, i)
    }

    function es(e) {
        return function() {
            var t = this,
                n = arguments;
            return new Promise(function(r, i) {
                var o = e.apply(t, n);

                function a(e) {
                    el(o, r, i, a, u, "next", e)
                }

                function u(e) {
                    el(o, r, i, a, u, "throw", e)
                }
                a(void 0)
            })
        }
    }

    function ec(e, t) {
        return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
    }

    function ed(e, t) {
        if (!ec(e, t)) throw TypeError("Cannot call a class as a function")
    }

    function ef(e, t) {
        for (var n = 0; n < t.length; n++) {
            var r = t[n];
            r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
        }
    }

    function eh(e, t, n) {
        return t && ef(e.prototype, t), n && ef(e, n), e
    }

    function ep(e, t, n) {
        return t in e ? Object.defineProperty(e, t, {
            value: n,
            enumerable: !0,
            configurable: !0,
            writable: !0
        }) : e[t] = n, e
    }

    function em(e, t) {
        var n, r, i, o = {
                label: 0,
                sent: function() {
                    if (1 & i[0]) throw i[1];
                    return i[1]
                },
                trys: [],
                ops: []
            },
            a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
            u = Object.defineProperty;
        return u(a, "next", {
            value: l(0)
        }), u(a, "throw", {
            value: l(1)
        }), u(a, "return", {
            value: l(2)
        }), "function" == typeof Symbol && u(a, Symbol.iterator, {
            value: function() {
                return this
            }
        }), a;

        function l(u) {
            return function(l) {
                var s = [u, l];
                if (n) throw TypeError("Generator is already executing.");
                for (; a && (a = 0, s[0] && (o = 0)), o;) try {
                    if (n = 1, r && (i = 2 & s[0] ? r.return : s[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, s[1])).done) return i;
                    switch (r = 0, i && (s = [2 & s[0], i.value]), s[0]) {
                        case 0:
                        case 1:
                            i = s;
                            break;
                        case 4:
                            return o.label++, {
                                value: s[1],
                                done: !1
                            };
                        case 5:
                            o.label++, r = s[1], s = [0];
                            continue;
                        case 7:
                            s = o.ops.pop(), o.trys.pop();
                            continue;
                        default:
                            if (!(i = (i = o.trys).length > 0 && i[i.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                o = 0;
                                continue
                            }
                            if (3 === s[0] && (!i || s[1] > i[0] && s[1] < i[3])) {
                                o.label = s[1];
                                break
                            }
                            if (6 === s[0] && o.label < i[1]) {
                                o.label = i[1], i = s;
                                break
                            }
                            if (i && o.label < i[2]) {
                                o.label = i[2], o.ops.push(s);
                                break
                            }
                            i[2] && o.ops.pop(), o.trys.pop();
                            continue
                    }
                    s = t.call(e, o)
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
    var ev = window.Roblox["core-scripts"].intl.intl,
        eg = $.n(ev),
        eE = window.Roblox["core-scripts"].intl.translation,
        ey = window.Roblox["core-lib"].index;

    function eb(e) {
        if (Array.isArray(e)) return e
    }

    function ex() {
        throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
    }

    function e_(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
        return r
    }

    function eA(e, t) {
        if (e) {
            if ("string" == typeof e) return e_(e, t);
            var n = Object.prototype.toString.call(e).slice(8, -1);
            if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
            if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return e_(e, t)
        }
    }

    function eC(e, t) {
        return eb(e) || function(e, t) {
            var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != i) {
                var o = [],
                    a = !0,
                    u = !1;
                try {
                    for (i = i.call(e); !(a = (n = i.next()).done) && (o.push(n.value), !t || o.length !== t); a = !0);
                } catch (e) {
                    u = !0, r = e
                } finally {
                    try {
                        a || null == i.return || i.return()
                    } finally {
                        if (u) throw r
                    }
                }
                return o
            }
        }(e, t) || eA(e, t) || ex()
    }

    function ew(e) {
        if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
    }

    function eS(e) {
        return function(e) {
            if (Array.isArray(e)) return e_(e)
        }(e) || ew(e) || eA(e) || function() {
            throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }
    eS(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(eS(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
    var eP = eS(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(eS(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
        eT = eS(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(eS(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"])),
        eR = function(e) {
            var t = eC(e.split("-"), 2),
                n = t[0],
                r = t[1];
            return "".concat(n, "-").concat(null == r ? void 0 : r.toUpperCase())
        };
    eS(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(eS(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
    var eN = new Map([
        ["zh_cjv", "zh_cn"]
    ]);

    function eI() {
        var e, t;
        return null != (e = null != (t = function() {
            if (!("u" < typeof document)) {
                var e = document.documentElement.lang;
                if (e) return (0, ey.arrayIncludes)(eT, e) ? e.toLowerCase() : void 0
            }
        }()) ? t : function() {
            if ("u" < typeof document) return;
            var e, t = document.querySelector('meta[name="locale-data"]');
            if (ec(t, HTMLMetaElement)) {
                var n = t.dataset.languageCode;
                if (n) {
                    var r = null != (e = eN.get(n)) ? e : n;
                    if ((0, ey.arrayIncludes)(eP, r)) return r.replace("_", "-")
                }
            }
        }()) ? e : "en-us"
    }
    var eD = function(e, t) {
            var n;
            return (n = eI(), {
                dateTime: function(e, t) {
                    try {
                        return new Intl.DateTimeFormat(eR(n), t).format(ec(e, Date) ? e : new Date(e))
                    } catch (e) {
                        return ""
                    }
                },
                number: function(e, t) {
                    try {
                        return new Intl.NumberFormat(eR(n), t).format(e)
                    } catch (t) {
                        return String(e)
                    }
                }
            }).dateTime(e, t)
        },
        eB = window.Roblox["core-scripts"].util.upsell;

    function eO(e) {
        for (var t = 1; t < arguments.length; t++) {
            var n = null != arguments[t] ? arguments[t] : {},
                r = Object.keys(n);
            "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                return Object.getOwnPropertyDescriptor(n, e).enumerable
            }))), r.forEach(function(t) {
                ep(e, t, n[t])
            })
        }
        return e
    }

    function eU(e, t) {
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
        eM = function() {
            var e = new Uint8Array(16);
            crypto.getRandomValues(e);
            var t = Array.from(e, function(e, t) {
                return (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")
            });
            return "".concat(t.slice(0, 4).join(""), "-").concat(t.slice(4, 6).join(""), "-").concat(t.slice(6, 8).join(""), "-") + "".concat(t.slice(8, 10).join(""), "-").concat(t.slice(10, 16).join(""))
        },
        eL = function() {
            return eF ? crypto.randomUUID() : eM()
        },
        ek = window.Roblox["core-scripts"].meta.device,
        eH = window.Roblox["core-scripts"].environmentUrls,
        ej = $.n(eH),
        eG = function e() {
            var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                baseUrl: ""
            };
            ed(this, e), ep(this, "configuration", void 0), ep(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
        },
        eW = function() {
            function e() {
                var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : new eG;
                ed(this, e), ep(this, "configuration", void 0), ep(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
            }
            return eh(e, [{
                key: "sendEvent",
                value: function(e) {
                    var t = e.localTime,
                        n = e.target,
                        r = e.eventType,
                        i = e.context,
                        o = e.additionalProperties,
                        a = e.currentUrl,
                        u = e.guestId,
                        l = e.sessionId,
                        s = t.toISOString(),
                        c = new URL("".concat(this.baseUrl, "/pe"));
                    return c.searchParams.append("t", n), c.searchParams.append("evt", r), c.searchParams.append("ctx", i), c.searchParams.append("lt", s), c.searchParams.append("url", a || window.location.href), void 0 !== u && c.searchParams.append("gid", u), void 0 !== l && c.searchParams.append("sid", l), void 0 !== o && Object.keys(o).forEach(function(e) {
                        var t;
                        c.searchParams.append(e, (null != (t = o[e]) ? t : "").toString())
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
                    return es(function() {
                        var n;
                        return em(this, function(r) {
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
                        o = e.additionalProperties,
                        a = e.currentUrl,
                        u = e.guestId,
                        l = e.sessionId,
                        s = t.toISOString(),
                        c = new URL("".concat(this.baseUrl, "/e.png"));
                    return c.searchParams.append("t", n), c.searchParams.append("evt", r), c.searchParams.append("ctx", i), c.searchParams.append("lt", s), c.searchParams.append("url", a || window.location.href), void 0 !== u && c.searchParams.append("gid", u), void 0 !== l && c.searchParams.append("sid", l), void 0 !== o && Object.keys(o).forEach(function(e) {
                        var t;
                        c.searchParams.append(e, (null != (t = o[e]) ? t : "").toString())
                    }), c
                }
            }]), e
        }(),
        eV = function(e) {
            var t, n = "".concat(e, "="),
                r = null == (t = document.cookie.split("; ").find(function(e) {
                    return e.startsWith(n)
                })) ? void 0 : t.slice(n.length);
            return null == r ? null : {
                name: e,
                value: decodeURIComponent(r)
            }
        },
        eX = function(e, t, n) {
            var r, i = null == n.sameSite ? "" : ";samesite=".concat(n.sameSite),
                o = null == n.domain ? "" : ";domain=".concat(n.domain),
                a = ";path=".concat(null != (r = n.path) ? r : "/"),
                u = null == n.expires ? "" : ";expires=".concat(n.expires.toUTCString()),
                l = null == n.maxAge ? "" : ";max-age=".concat(n.maxAge);
            document.cookie = "".concat(e, "=").concat(encodeURIComponent(t), ";secure").concat(i).concat(o).concat(a).concat(u).concat(l)
        },
        ez = function(e, t, n) {
            eX(e, t, n)
        },
        eK = function(e, t) {
            eX(e, "", {
                domain: t.domain,
                path: t.path,
                expires: new Date(0)
            })
        },
        eY = "RBXPaymentsFlowContext",
        eq = {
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
        eZ = {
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
        eQ = {
            VIEW_SHOWN: "ViewShown",
            USER_INPUT: "UserInput"
        },
        eJ = eU(eO({}, {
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
        e$ = {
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
        e0 = "Game Pass",
        e1 = "Private Server",
        e2 = "Bundle",
        e3 = "Package",
        e5 = "Product",
        e4 = {
            FLOW_CONTINUE: "payment-user-journey:continue",
            FLOW_REFERRER_VALID: "payment-user-journey:referrer-valid"
        },
        e6 = function() {
            return null != ea && null != eu
        },
        e8 = function() {
            return {
                domain: ".".concat(ej().domain),
                maxAge: 600
            }
        },
        e9 = function() {
            function e(t, n) {
                ed(this, e), ep(this, "purchaseFlowUuid", void 0), ep(this, "triggeringContext", void 0), this.purchaseFlowUuid = t, this.triggeringContext = n
            }
            return eh(e, [{
                key: "save",
                value: function() {
                    if (e6()) {
                        var e, t, n = "".concat(null != (e = this.purchaseFlowUuid) ? e : "", ",").concat(null != (t = this.triggeringContext) ? t : ""),
                            r = e8();
                        ez(eY, n, {
                            domain: r.domain,
                            maxAge: r.maxAge
                        })
                    }
                }
            }], [{
                key: "stop",
                value: function() {
                    e6() && eK(eY, {
                        domain: e8().domain
                    })
                }
            }, {
                key: "loadFromCookie",
                value: function() {
                    if (!e6()) return null;
                    var t = eV(eY);
                    if (null == t || "" === t.value) return null;
                    var n = eC(t.value.split(","), 2),
                        r = n[0],
                        i = n[1];
                    return new e("" === r ? void 0 : r, null != i && (0, ey.isStringEnum)(eq, i) ? i : void 0)
                }
            }]), e
        }();

    function e7(e, t) {
        try {
            t()
        } catch (t) {
            try {
                console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
            } catch (e) {}
        }
    }

    function te(e) {
        return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
    }

    function tt() {
        return null != V || (V = "".concat(ej().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), V
    }
    var tn = function() {},
        tr = function(e, t) {
            return e << 3 | t
        },
        ti = tr(1, 2),
        to = tr(2, 2),
        ta = tr(5, 2),
        tu = tr(6, 2),
        tl = tr(8, 2),
        ts = tr(1, 2),
        tc = tr(2, 1),
        td = tr(3, 0),
        tf = tr(5, 2);
    tr(1, 2), tr(2, 1), tr(3, 0), tr(4, 2), tr(5, 2), tr(6, 0), tr(8, 2);
    var th = tr(4, 0),
        tp = tr(6, 2),
        tm = tr(7, 2);
    tr(1, 0), tr(2, 2);
    var tv = tr(1, 2),
        tg = tr(2, 2),
        tE = tr(1, 2);
    tr(1, 2), tr(2, 2), tr(1, 2);
    var ty = new TextEncoder,
        tb = function() {
            function e() {
                ed(this, e), ep(this, "buf", [])
            }
            return eh(e, [{
                key: "writeVarint",
                value: function(e) {
                    var t = (void 0 === e ? "undefined" : te(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                    for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                    this.buf.push(Number(t))
                }
            }, {
                key: "writeString",
                value: function(e) {
                    var t = ty.encode(e);
                    this.writeVarint(t.length);
                    var n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = t[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var u = o.value;
                            this.buf.push(u)
                        }
                    } catch (e) {
                        r = !0, i = e
                    } finally {
                        try {
                            n || null == a.return || a.return()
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
                        for (var i, o = e[Symbol.iterator](); !(t = (i = o.next()).done); t = !0) {
                            var a = i.value;
                            this.buf.push(a)
                        }
                    } catch (e) {
                        n = !0, r = e
                    } finally {
                        try {
                            t || null == o.return || o.return()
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

    function tx(e, t, n) {
        var r = new tb;
        return r.writeVarint(tr(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
    }

    function t_(e) {
        var t = new tb;
        if (t.writeVarint(ts), t.writeString(e.name), t.writeVarint(tc), t.writeDouble(e.value), t.writeVarint(td), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            var n = function(e) {
                var t = new tb,
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                        var e = eC(o.value, 2),
                            n = e[0],
                            r = e[1];
                        if ("string" == typeof r) {
                            var i = tx(n, tr(2, 2), function(e) {
                                e.writeString(r)
                            });
                            t.writeVarint(ta), t.writeBytes(i)
                        } else if ("boolean" == typeof r) {
                            var a = tx(n, tr(2, 0), function(e) {
                                e.writeVarint(+!!r)
                            });
                            t.writeVarint(tu), t.writeBytes(a)
                        } else if ((void 0 === r ? "undefined" : te(r)) === "bigint") {
                            var u = tx(n, tr(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(to), t.writeBytes(u)
                        } else if ("number" == typeof r)
                            if (Number.isFinite(r))
                                if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                    var l = tx(n, tr(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(ti), t.writeBytes(l)
                                } else if (Number.isInteger(r)) {
                            var s = tx(n, tr(2, 0), function(e) {
                                e.writeVarint(BigInt(r))
                            });
                            t.writeVarint(to), t.writeBytes(s)
                        } else {
                            var c = tx(n, tr(2, 1), function(e) {
                                e.writeDouble(r)
                            });
                            t.writeVarint(tl), t.writeBytes(c)
                        } else {
                            var d = tx(n, tr(2, 2), function(e) {
                                e.writeString(String(r))
                            });
                            t.writeVarint(ta), t.writeBytes(d)
                        }
                    }()
                } catch (e) {
                    r = !0, i = e
                } finally {
                    try {
                        n || null == a.return || a.return()
                    } finally {
                        if (r) throw i
                    }
                }
                return t.toBytes()
            }(e.attributes);
            t.writeVarint(tf), t.writeBytes(n)
        }
        return t.toBytes()
    }

    function tA(e, t, n) {
        var r = new tb;
        r.writeVarint(th), r.writeVarint(n);
        var i = !0,
            o = !1,
            a = void 0;
        try {
            for (var u, l = e[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                var s = u.value;
                r.writeVarint(tp), r.writeBytes(s)
            }
        } catch (e) {
            o = !0, a = e
        } finally {
            try {
                i || null == l.return || l.return()
            } finally {
                if (o) throw a
            }
        }
        var c = !0,
            d = !1,
            f = void 0;
        try {
            for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                var m = h.value;
                r.writeVarint(tm), r.writeBytes(m)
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

    function tC(e) {
        var t = new tb;
        t.writeVarint(tv), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(tg), t.writeBytes(e);
        var n = t.toBytes(),
            r = new tb;
        return r.writeVarint(tE), r.writeBytes(n), r.toBytes()
    }
    var tw = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

    function tS(e) {
        return tw.test(e)
    }
    var tP = [],
        tT = !1,
        tR = !1;

    function tN(e, t, n) {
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
                    o = BigInt(Date.now());
                !0 === t || tR || "u" > typeof document && "hidden" === document.visibilityState ? (n = tC(tA(i.map(t_), [], o)).buffer, fetch("".concat(tt()).concat("/v1/events/single"), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: n,
                    credentials: "include",
                    keepalive: !0
                }).catch(tn)) : (r = tC(tA(i.map(t_), [], o)), es(function() {
                    var e, t, n, i, o, a, u, l, s, c, d, f, h;
                    return em(this, function(p) {
                        switch (p.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: r.buffer,
                                    compressed: !1
                                }];
                                return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(tn), t.close().catch(tn), n = [], [4, (i = e.readable.getReader()).read()];
                            case 1:
                                o = p.sent(), p.label = 2;
                            case 2:
                                if (o.done) return [3, 4];
                                return n.push(o.value), [4, i.read()];
                            case 3:
                                return o = p.sent(), [3, 2];
                            case 4:
                                a = new Uint8Array(n.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), u = 0, l = !0, s = !1, c = void 0;
                                try {
                                    for (d = n[Symbol.iterator](); !(l = (f = d.next()).done); l = !0) h = f.value, a.set(h, u), u += h.length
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
                                    body: a.buffer,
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
                    return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(tt()).concat("/v1/events/single"), {
                        method: "POST",
                        headers: r,
                        body: t,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(tn)
            }(e, n)
        } catch (e) {
            t(e)
        }
    }

    function tI() {
        var e = !0,
            t = !1,
            n = void 0;
        try {
            for (var r, i = tP[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                var o = r.value,
                    a = o.items,
                    u = o.onFlushError,
                    l = a.splice(0);
                0 !== l.length && tN(l, u, !0)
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

    function tD(e, t) {
        var n, r, i, o = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
            a = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

        function u(e, n) {
            if (null == t ? void 0 : t.onError) try {
                t.onError(e, n)
            } catch (t) {
                console.error(e, n, t)
            } else console.error(e, n)
        }
        if (!tS(e)) return u('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                name: e
            }),
            function() {};
        if ("function" != typeof BigInt) return function() {};

        function l(t) {
            u("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                name: e
            })
        }
        var s = [];
        return tP.push({
                items: s,
                onFlushError: l
            }), tT || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                "hidden" === document.visibilityState && tI()
            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                tR = !0, tI()
            }), tT = !0),
            function(t, n, r) {
                var c = "".concat(e, "_").concat(t);
                if (! function(e, t) {
                        if (!tS(e)) return !1;
                        if (t) {
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                    var u = o.value;
                                    if (!tS(u)) return !1
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    n || null == a.return || a.return()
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
                    timestampMs: BigInt(Date.now())
                }), s.length >= o ? (void 0 !== i && (clearTimeout(i), i = void 0), tN(s.splice(0, o), l)) : void 0 === i && (i = setTimeout(function() {
                    for (i = void 0; s.length > 0;) tN(s.splice(0, o), l)
                }, a))
            }
    }
    var tB = "PaymentsFlowAnalytics",
        tO = function(e) {
            var t = e.publish,
                n = e.captureException,
                r = e.featureName;

            function i(e, t, i) {
                if (null != i) {
                    var o = ec(i, Error) ? i.name || "Error" : "UnknownError",
                        a = r ? "".concat(r, "_").concat(e) : e;
                    return e7("captureException", function() {
                        null == n || n(i, {
                            error_counter: a
                        })
                    }), eU(eO({}, t), {
                        errorType: o
                    })
                }
                return t
            }
            return {
                trackCounter: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var i = eC(n, 2),
                        o = i[0],
                        a = i[1];
                    e7("publish", function() {
                        t(o, a)
                    })
                },
                trackError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var o = eC(n, 3),
                        a = o[0],
                        u = o[1],
                        l = o[2],
                        s = i(a, eU(eO({}, null != u ? u : {}), {
                            severity: "error"
                        }), l);
                    e7("publish", function() {
                        t(a, s)
                    })
                },
                trackCriticalError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var o = eC(n, 3),
                        a = o[0],
                        u = o[1],
                        l = o[2],
                        s = i(a, eU(eO({}, null != u ? u : {}), {
                            severity: "critical"
                        }), l);
                    e7("publish", function() {
                        t(a, s)
                    })
                }
            }
        }({
            publish: tD(tB),
            captureException: function(e, t) {
                var n;
                null == ea || null == (n = ea.Sentry) || n.captureException(e, t ? {
                    tags: t
                } : void 0)
            },
            featureName: tB
        }),
        tU = tO.trackCounter,
        tF = tO.trackError,
        tM = "__rbxPaymentsFlowListenersAttached",
        tL = function(e) {
            var t = e.currentTarget;
            return null != t && "innerText" in t && "string" == typeof t.innerText ? t.innerText : ""
        },
        tk = function(e) {
            var t;
            null == eu || null == (t = eu.querySelector("#header li a.robux-menu-btn")) || t.addEventListener("click", function(t) {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eq.WEB_ROBUX_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eZ.NAVIGATION_MENU,
                    purchaseEventType: eQ.USER_INPUT,
                    viewMessage: tL(t)
                })
            })
        },
        tH = function(e) {
            var t, n;
            null == eu || null == (t = eu.querySelector("#item-details #upgrade-button")) || t.addEventListener("click", function() {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eq.WEB_PREMIUM_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eZ.PREMIUM_UPSELL,
                    purchaseEventType: eQ.USER_INPUT,
                    viewMessage: eJ.GET_PREMIUM
                })
            }), null == eu || null == (n = eu.querySelector("#item-details .premium-prompt a")) || n.addEventListener("click", function(t) {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eq.WEB_PREMIUM_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eZ.PREMIUM_UPSELL,
                    purchaseEventType: eQ.USER_INPUT,
                    viewMessage: tL(t)
                })
            })
        },
        tj = function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            var r = !0,
                i = !1,
                o = void 0;
            try {
                for (var a, u = t[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                    var l = a.value;
                    if (null != l && "" !== l) return l
                }
            } catch (e) {
                i = !0, o = e
            } finally {
                try {
                    r || null == u.return || u.return()
                } finally {
                    if (i) throw o
                }
            }
            return ""
        },
        tG = "__rbxPaymentsFlowUuid",
        tW = function(e) {
            if (null != e && "type" in e && "string" == typeof e.type) return e.type
        },
        tV = [{
            web: eq.WEB_ROBUX_PURCHASE,
            webview: eq.WEBVIEW_ROBUX_PURCHASE,
            mobileWeb: eq.MOBILE_WEB_ROBUX_PURCHASE
        }, {
            web: eq.WEB_PREMIUM_PURCHASE,
            webview: eq.WEBVIEW_PREMIUM_PURCHASE,
            mobileWeb: eq.MOBILE_WEB_PREMIUM_PURCHASE
        }, {
            web: eq.WEB_ROBLOX_PLUS_PURCHASE,
            webview: eq.WEBVIEW_ROBLOX_PLUS_PURCHASE,
            mobileWeb: eq.MOBILE_WEB_ROBLOX_PLUS_PURCHASE
        }],
        tX = new eW(new eG({
            baseUrl: "https://ecsv2.".concat(ej().domain, "/www")
        })),
        tz = function() {
            return "function" == typeof(null == ea ? void 0 : ea.fetch)
        },
        tK = function() {
            var e = (0, ek.getDeviceMeta)();
            return (null == e ? void 0 : e.isIosApp) ? "iosApp" : (null == e ? void 0 : e.isAndroidApp) ? "androidApp" : [null == e ? void 0 : e.isInApp, null == e ? void 0 : e.isAmazonApp, null == e ? void 0 : e.isUWPApp, null == e ? void 0 : e.isXboxApp, null == e ? void 0 : e.isWin32App, null == e ? void 0 : e.isUniversalApp, null == e ? void 0 : e.isSamsungGalaxyStoreApp, null == e ? void 0 : e.isPcGdkApp, null == e ? void 0 : e.isStudio].some(function(e) {
                return !0 === e
            }) ? "otherApp" : "browser"
        },
        tY = function() {
            var e;
            return null != (e = null == eu ? void 0 : eu.visibilityState) ? e : "unknown"
        },
        tq = function(e, t, n, r, i) {
            var o;
            tU(e, {
                eventName: t,
                viewName: n,
                platform: r,
                visibility: tY(),
                elapsed: (o = Date.now() - i) < 100 ? "lt100ms" : o < 1e3 ? "lt1s" : o < 1e4 ? "lt10s" : "gte10s"
            })
        },
        tZ = function(e, t, n, r) {
            var i = tK(),
                o = null != n ? n : "",
                a = "fetch" === r && tz() ? "fetch" : "img";
            tU("UserPaymentFlowEventSent", {
                transport: a,
                requestedTransport: r,
                eventName: t
            });
            var u = Date.now();
            "img" === a ? tX.sendEventViaImg(e, function(e) {
                e || tq("UserPaymentFlowEventImgFailed", t, o, i, u)
            }) : tX.sendEventViaFetch(e, function(e) {
                e || tq("UserPaymentFlowEventFetchFailed", t, o, i, u)
            }).catch(function(e) {
                tF("UserPaymentFlowSendEventKeepaliveError", null, e)
            })
        },
        tQ = new(function() {
            function e() {
                ed(this, e), ep(this, "purchaseFlowUuid", ""), ep(this, "triggerContext", void 0), ep(this, "ENUM_TRIGGERING_CONTEXT", eq), ep(this, "ENUM_VIEW_NAME", eZ), ep(this, "ENUM_PURCHASE_EVENT_TYPE", eQ), ep(this, "ENUM_VIEW_MESSAGE", eJ), ep(this, "ENUM_PURCHASE_STATUS", e$), ep(this, "ENUM_CUSTOM_EVENT", e4), ep(this, "eventMetadata", {}), ep(this, "webStack", void 0), e6() && this.loadOrStartPaymentFlow()
            }
            return eh(e, [{
                key: "loadOrStartPaymentFlow",
                value: function() {
                    if (null != ea) try {
                        if (this.purchaseFlowUuid || this.tryLoadPreExistingCtx(), this.purchaseFlowUuid || this.adoptSharedFlowUuid(), !this.purchaseFlowUuid) {
                            var t = e.getUrlAnalyticId();
                            this.purchaseFlowUuid = null != t ? t : eL(), this.writePaymentFlowContextIntoCookie()
                        }
                        this.publishSharedFlowUuid()
                    } catch (e) {
                        tF("UserPaymentFlowStartFlowError", null, e)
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
                    e6() && (this.webStack = e)
                }
            }, {
                key: "mergeEventMetadata",
                value: function(e) {
                    e6() && (this.eventMetadata = eO({}, this.eventMetadata, e))
                }
            }, {
                key: "startRobuxUpsellFlow",
                value: function(e) {
                    var t = e.assetType,
                        n = e.isReseller,
                        r = e.itemId;
                    this.eventMetadata.item_type = t, this.eventMetadata.item_id = void 0 === r ? "" : r, t === e0 ? this.triggerContext = eq.WEB_GAME_PASS_ROBUX_UPSELL : t === e5 ? this.triggerContext = eq.WEB_DEVELOPER_PRODUCT_ROBUX_UPSELL : "Place" === t ? this.triggerContext = eq.WEB_PAID_GAME_ROBUX_UPSELL : t === e1 ? this.triggerContext = eq.WEB_PRIVATE_SERVER_ROBUX_UPSELL : t === e2 || t === e3 ? this.triggerContext = eq.WEB_CATALOG_BUNDLE_ITEM_ROBUX_UPSELL : void 0 !== n && n ? this.triggerContext = eq.WEB_CATALOG_COLLECTIVE_ITEM_ROBUX_UPSELL : this.triggerContext = eq.WEB_CATALOG_ROBUX_UPSELL, this.writePaymentFlowContextIntoCookie()
                }
            }, {
                key: "startRobloxPlusUpsellFlow",
                value: function(e) {
                    var t = e.assetType,
                        n = e.isReseller,
                        r = e.itemId;
                    if (this.eventMetadata.item_type = t, this.eventMetadata.item_id = void 0 === r ? "" : r, void 0 !== n && n) this.triggerContext = eq.WEB_CATALOG_RESALE_ITEM_PLUS_UPSELL;
                    else switch (t) {
                        case e0:
                            this.triggerContext = eq.WEB_GAME_PASS_PLUS_UPSELL;
                            break;
                        case e5:
                            this.triggerContext = eq.WEB_DEVELOPER_PRODUCT_PLUS_UPSELL;
                            break;
                        case e1:
                            this.triggerContext = eq.WEB_PRIVATE_SERVER_PLUS_UPSELL;
                            break;
                        case e2:
                        case e3:
                            this.triggerContext = eq.WEB_CATALOG_BUNDLE_ITEM_PLUS_UPSELL;
                            break;
                        case "Subscription":
                            this.triggerContext = eq.WEB_DEVELOPER_SUBSCRIPTION_PLUS_UPSELL;
                            break;
                        default:
                            this.triggerContext = eq.WEB_CATALOG_SINGLE_ITEM_PLUS_UPSELL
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
                        o = t.viewName,
                        a = t.purchaseEventType,
                        u = t.viewMessage,
                        l = t.eventMetadata,
                        s = t.eventOnlyMetadata,
                        c = t.isTerminalView;
                    if (e6()) try {
                        var d = e.reclassifyPlatformTriggeringContext({
                            triggerContext: r
                        });
                        if (this.eventMetadata = eO({}, this.eventMetadata, void 0 === l ? {} : l), !o && !a && !u) return void tF("UserPaymentFlowWrongUsageOfMethod");
                        this.adoptSharedTriggerContext(), !this.triggerContext && (this.triggerContext = d, this.writePaymentFlowContextIntoCookie(), i && tU("UserPaymentFlowMidPurchaseStepTriggeredWithoutCtx")), this.sendEvent({
                            eventName: "UserPurchaseFlow",
                            viewName: o,
                            purchaseEventType: a,
                            viewMessage: u,
                            eventOnlyMetadata: s
                        }, n), void 0 !== c && c && this.handleTerminalPage(n)
                    } catch (e) {
                        tF("UserPaymentFlowSendUserEventError", null, e)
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
                        o = t.viewMessage,
                        a = t.viewName;
                    if (e6()) try {
                        var u = e.reclassifyPlatformTriggeringContext({
                            triggerContext: r
                        });
                        if (!i && !o && !a) return void tF("UserPaymentFlowWrongUsageOfMethod");
                        this.adoptSharedTriggerContext(), this.triggerContext || (this.triggerContext = u, this.writePaymentFlowContextIntoCookie()), this.sendEvent({
                            eventName: "UserPurchaseStatus",
                            viewName: a,
                            viewMessage: o,
                            status: i
                        }, n), e.isTerminalView(a) && this.handleTerminalPage(n)
                    } catch (e) {
                        tF("UserPaymentFlowSendStatusEventError", null, e)
                    }
                }
            }, {
                key: "adoptSharedTriggerContext",
                value: function() {
                    if (!this.triggerContext) {
                        this.adoptSharedFlowUuid();
                        var e = e9.loadFromCookie();
                        (null == e ? void 0 : e.triggeringContext) != null && e.purchaseFlowUuid === this.purchaseFlowUuid && (this.triggerContext = e.triggeringContext)
                    }
                }
            }, {
                key: "adoptSharedFlowUuid",
                value: function() {
                    if (null != ea && tG in ea) {
                        var e = ea[tG];
                        "string" == typeof e && "" !== e && (this.purchaseFlowUuid = e)
                    }
                }
            }, {
                key: "publishSharedFlowUuid",
                value: function() {
                    null != ea && this.purchaseFlowUuid && Object.assign(ea, ep({}, tG, this.purchaseFlowUuid))
                }
            }, {
                key: "writePaymentFlowContextIntoCookie",
                value: function() {
                    this.adoptSharedFlowUuid(), new e9(this.purchaseFlowUuid, this.triggerContext).save()
                }
            }, {
                key: "sendEvent",
                value: function(t, n) {
                    var r = t.eventName,
                        i = t.viewName,
                        o = t.purchaseEventType,
                        a = t.viewMessage,
                        u = t.status,
                        l = t.eventOnlyMetadata;
                    if (this.adoptSharedFlowUuid(), !this.purchaseFlowUuid || !this.triggerContext) return void tF("UserPaymentFlowSendEventWithoutUuidOrCtx");
                    if (null != ea) {
                        var s = e.getReferralUrl(),
                            c = e.extractView(s),
                            d = e.extractView(ea.location.href),
                            f = "fetch" === n && tz() ? "fetch" : "img",
                            h = JSON.stringify(eU(eO({}, this.eventMetadata, l, void 0 === this.webStack ? {} : {
                                webStack: this.webStack
                            }), {
                                eventTransport: f
                            }));
                        tZ({
                            target: "www",
                            localTime: new Date,
                            eventType: r,
                            context: this.triggerContext,
                            additionalProperties: {
                                purchase_flow_uuid: this.purchaseFlowUuid,
                                view_name: i,
                                purchase_event_type: o,
                                view_message: a,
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
                    if (null != eu && null != ea) try {
                        var e = eu.referrer,
                            t = e && new URL(e).hostname.endsWith(ej().domain),
                            n = ea.performance.getEntriesByType("navigation")[0],
                            r = tW(n);
                        if (!t && "back_forward" !== r && "reload" !== r) return;
                        var i = e9.loadFromCookie();
                        i && (i.purchaseFlowUuid && (this.purchaseFlowUuid = i.purchaseFlowUuid), i.triggeringContext && (this.triggerContext = i.triggeringContext))
                    } catch (e) {
                        tF("UserPaymentFlowLoadPreExistingCtxError", null, e)
                    }
                }
            }, {
                key: "handleTerminalPage",
                value: function(e) {
                    if (this.purchaseFlowUuid) {
                        if (!this.triggerContext) return void tF("UserPaymentFlowFlowEndedWithoutTriggerContext");
                        e9.stop(), this.sendStatusEvent({
                            triggerContext: this.triggerContext,
                            status: e$.PAYMENT_FLOW_ENDED
                        }, e), tU("UserPaymentFlowFlowEnded")
                    }
                }
            }], [{
                key: "extractView",
                value: function(e) {
                    if (!e) return "";
                    var t = new URL(e);
                    return t.hostname.endsWith(".".concat(ej().domain)) ? t.pathname : "External"
                }
            }, {
                key: "isTerminalView",
                value: function(e) {
                    return e === eZ.CHECKOUT_SUCCESS
                }
            }, {
                key: "getReferralUrl",
                value: function() {
                    var e;
                    if (null == eu) return "";
                    try {
                        return tj(eu.referrer, null == ea || null == (e = ea.frames.top) ? void 0 : e.document.referrer)
                    } catch (e) {
                        return eu.referrer
                    }
                }
            }, {
                key: "getUrlAnalyticId",
                value: function() {
                    return null == ea ? null : new URLSearchParams(ea.location.search).get("analyticId")
                }
            }, {
                key: "reclassifyPlatformTriggeringContext",
                value: function(e) {
                    var t = e.triggerContext,
                        n = (0, ek.getDeviceMeta)(),
                        r = [null == n ? void 0 : n.isAmazonApp, null == n ? void 0 : n.isUWPApp, null == n ? void 0 : n.isIosApp, null == n ? void 0 : n.isAndroidApp].some(function(e) {
                            return !0 === e
                        }),
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var u, l = tV[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                            var s = u.value,
                                c = s.web,
                                d = s.webview,
                                f = s.mobileWeb;
                            if (t === c || t === d) return r ? d : c;
                            if (t === f) return r ? d : f
                        }
                    } catch (e) {
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    return t
                }
            }]), e
        }());
    if (null != eu && (null == ea || !0 !== Reflect.get(ea, tM) && (Object.assign(ea, ep({}, tM, !0)), 1))) {
        var tJ = function() {
            tk(tQ), (null == eu ? void 0 : eu.getElementById("display-price-container")) == null && tH(tQ)
        };
        "loading" === eu.readyState ? eu.addEventListener("DOMContentLoaded", tJ) : tJ()
    }
    var t$ = "/info/terms",
        t0 = "ItemPurchaseAjaxData",
        t1 = "/games/",
        t2 = "Purchasing.PurchaseDialog",
        t3 = "CommonUI.Controls",
        t5 = "Feature.Premium",
        t4 = "Game Pass",
        t6 = "Bundle",
        t8 = "Subscription",
        t9 = {
            size: "150x150",
            format: "Png",
            isCircular: !1
        },
        t7 = "Action.BuyRobuxAndItem",
        ne = "Action.BuyRobux",
        nt = "Action.Cancel",
        nn = "Heading.InsufficientRobux",
        nr = "Heading.InsufficientRobuxNew",
        ni = "Message.InsufficientRobuxAskToPurchasePackage",
        no = "Label.PurchasingTheItem",
        na = "Action.Ok",
        nu = "Action.Cancel",
        nl = "U13PaymentModal",
        ns = "ParentalConsentWarningPaymentModal13To17",
        nc = "U13MonthlyThreshold1Modal",
        nd = "U13MonthlyThreshold2Modal",
        nf = "COOKIE_PARSE_FAILED",
        nh = "PRODUCT_INFO_REQUEST_FAILED",
        np = "PRODUCT_INFO_EMPTY",
        nm = "PRODUCT_ID_NOT_EXIST",
        nv = "UPSELL_FAILED",
        ng = "NoTypeParsedYet",
        nE = "UpsellShown",
        ny = "UpsellCancelled",
        nb = "UpsellCancelledFromU13Modal",
        nx = "CancelledFromLeaveRobloxModal",
        n_ = "AutoPurchaseSucceed",
        nA = "AutoPurchaseFailed",
        nC = "U13PaymentModalFailedToShow",
        nw = window.Roblox["core-scripts"].http.http;

    function nS(e, t, n) {
        return es(function() {
            var r, i;
            return em(this, function(o) {
                switch (o.label) {
                    case 0:
                        r = {
                            upsell_platform: "WEB",
                            user_robux_balance: parseInt(e.userBalanceRobux, 10),
                            attempt_robux_amount: null != n ? n : t.expectedItemPrice
                        }, i = {
                            url: "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/payments-gateway/v1/products/get-upsell-product"),
                            withCredentials: !0
                        }, o.label = 1;
                    case 1:
                        return o.trys.push([1, 3, , 4]), [4, nw.post(i, r)];
                    case 2:
                        return [2, o.sent()];
                    case 3:
                        return [2, Promise.reject(o.sent())];
                    case 4:
                        return [2]
                }
            })
        })()
    }
    var nP = window.Roblox["core-scripts"].format.string,
        nT = window.Roblox["core-scripts"].endpoints,
        nR = window.Roblox["core-scripts"].util.url,
        nN = function(e) {
            if (!e.trim()) return null;
            try {
                return BigInt(e)
            } catch (e) {
                return null
            }
        },
        nI = function(e) {
            return e > 0 && e <= Number.MAX_SAFE_INTEGER ? e.toString() : null
        },
        nD = function(e) {
            var t = nN(e);
            return null == t ? null : nI(t)
        },
        nB = "blackbird",
        nO = function(e) {
            var t, n, r, i, o = null != (t = e.userid) ? t : e.user,
                a = null == o ? void 0 : null != (n = nD(o)) ? n : void 0;
            if ("string" == typeof a) return {
                isAuthenticated: !0,
                id: a,
                userName: null != (r = e.name) ? r : e.userName,
                displayName: null != (i = e.displayname) ? i : e.userDisplayName,
                isPremiumUser: "true" === e.ispremiumuser || "true" === e.userIsPremium,
                membership: e.membership === nB || e.userMembership === nB ? nB : void 0,
                isVerified: "true" === e.hasverifiedbadge || "true" === e.userHasVerifiedBadge,
                isUnder13: "true" === e.isunder13 || "AgeUnder13" === e.userAgeBracket
            }
        },
        nU = function() {
            if ("u" > typeof document) {
                var e, t;
                return nO(null != (e = null == (t = document.querySelector('meta[name="user-data"]')) ? void 0 : t.dataset) ? e : document.documentElement.dataset)
            }
        },
        nF = window.Roblox["core-scripts"].format.number;

    function nM(e) {
        var t = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
            n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
            r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
            i = (0, nF.formatNumber)(e),
            o = n ? "<s>".concat(i, "</s>") : i;
        return r ? "<span class='icon-robux-16x16 light-theme'></span><span class='text'>".concat(o, "</span>") : t ? "<span class='icon-robux-16x16'></span><span class='text-robux'>".concat(o, "</span>") : "<span class='icon-robux-gray-16x16'></span><span class='text'>".concat(o, "</span>")
    }

    function nL(e) {
        return "".concat("RBXUpsellOfferIds:").concat(e)
    }

    function nk() {
        if (eB.expireUpsellCookie(), window.history) {
            var e = new URL(window.location.href);
            e.searchParams.delete(eB.constants.UPSELL_QUERY_PARAM_KEY);
            var t = e.href;
            window.history.pushState({
                path: t
            }, "", t)
        }
    }
    var nH = window.ReactJSX,
        nj = [],
        nG = 0,
        nW = [],
        nV = function() {
            nW.forEach(function(e) {
                return e(nj)
            })
        };

    function nX() {
        var e = nG;
        nG += 1;
        var t = !1;
        return {
            render: function(n) {
                t || (nj = nj.some(function(t) {
                    return t.key === e
                }) ? nj.map(function(t) {
                    return t.key === e ? {
                        key: e,
                        element: n
                    } : t
                }) : eS(nj).concat([{
                    key: e,
                    element: n
                }]), 0 === nW.length && (null == X || X()), nV())
            },
            remove: function() {
                t = !0, nj.some(function(t) {
                    return t.key === e
                }) && (nj = nj.filter(function(t) {
                    return t.key !== e
                }), nV())
            }
        }
    }

    function nz() {
        var e = eC((0, ee.useState)(nj), 2),
            t = e[0],
            n = e[1],
            r = eC((0, ee.useState)(!1), 2),
            i = r[0],
            o = r[1];
        return ((0, ee.useEffect)(function() {
            var e = function(t) {
                n(t), o(nW[0] === e)
            };
            return nW.push(e), e(nj),
                function() {
                    nW.splice(nW.indexOf(e), 1), nV()
                }
        }, []), i && 0 !== t.length && eu) ? (0, en.createPortal)(t.map(function(e) {
            var t = e.key,
                n = e.element;
            return (0, nH.jsx)("div", {
                children: n
            }, t)
        }), eu.body) : null
    }

    function nK(e, t) {
        if (null == e) return {};
        var n, r, i, o = {};
        if ("u" > typeof Reflect && Reflect.ownKeys) {
            for (i = 0, n = Reflect.ownKeys(Object(e)); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (o[r] = e[r]);
            return o
        }
        if (o = function(e, t) {
                if (null == e) return {};
                var n, r, i = {},
                    o = Object.getOwnPropertyNames(e);
                for (r = 0; r < o.length; r++) n = o[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n]);
                return i
            }(e, t), Object.getOwnPropertySymbols)
            for (i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (o[r] = e[r]);
        return o
    }
    var nY = function() {
            for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                var n, r, i = "";
                if ("string" == typeof t || "number" == typeof t) i += t;
                else if ("object" == (void 0 === t ? "undefined" : te(t)))
                    if (Array.isArray(t)) {
                        var o = t.length;
                        for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                    } else
                        for (r in t) t[r] && (i && (i += " "), i += r);
                return i
            }(e)) && (r && (r += " "), r += t);
            return r
        },
        nq = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
        nZ = function(e) {
            var t = e.className;
            return et().createElement("div", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-state-layer",
                className: nY("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
            })
        };

    function nQ(e) {
        return eb(e) || ew(e) || eA(e) || ex()
    }
    var nJ = {
            XSmall: "size-[var(--icon-size-xsmall)]",
            Small: "size-[var(--icon-size-small)]",
            Medium: "size-[var(--icon-size-medium)]",
            Large: "size-[var(--icon-size-large)]",
            XLarge: "size-[var(--icon-size-xlarge)]",
            XXLarge: "size-[var(--icon-size-xxlarge)]"
        },
        n$ = et().forwardRef(function(e, t) {
            var n = nQ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.name,
                a = r.size,
                u = r.className,
                l = (r.children, nK(r, ["name", "size", "className", "children"])),
                s = eC(i, 1)[0];
            return et().createElement("span", eO({
                ref: s,
                "aria-hidden": !0,
                "data-testid": "foundation-web-icon",
                className: nY("grow-0 shrink-0 basis-auto icon", o, nJ[void 0 === a ? "Medium" : a], u)
            }, l))
        });
    n$.displayName = "Icon";
    var n0 = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        n1 = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        },
        n2 = function(e) {
            var t = e.variant,
                n = e.size,
                r = e.isCircular,
                i = e.className,
                o = nK(e, ["variant", "size", "isCircular", "className"]);
            return et().createElement("button", eO({
                type: "button",
                className: nY("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", nq, n1[t], n0[n], r && "radius-circle", i)
            }, o), et().createElement(nZ, null), et().createElement(n$, {
                name: "icon-regular-x",
                size: n
            }))
        };

    function n3(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }

    function n5(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function n4() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return function(e) {
            var n = !1,
                r = t.map(function(t) {
                    var r = n5(t, e);
                    return n || "function" != typeof r || (n = !0), r
                });
            if (n) return function() {
                for (var e = 0; e < r.length; e++) {
                    var n = r[e];
                    "function" == typeof n ? n() : n5(t[e], null)
                }
            }
        }
    }

    function n6() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return ee.useCallback(n4.apply(void 0, eS(t)), t)
    }

    function n8(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            n = [],
            r = function() {
                var t = n.map(function(e) {
                    return ee.createContext(e)
                });
                return function(n) {
                    var r = (null == n ? void 0 : n[e]) || t;
                    return ee.useMemo(function() {
                        return ep({}, "__scope".concat(e), eU(eO({}, n), ep({}, e, r)))
                    }, [n, r])
                }
            };
        return r.scopeName = e, [function(t, r) {
            var i = ee.createContext(r),
                o = n.length;
            n = eS(n).concat([r]);
            var a = function(t) {
                var n, r = t.scope,
                    a = t.children,
                    u = nK(t, ["scope", "children"]),
                    l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                    s = ee.useMemo(function() {
                        return u
                    }, Object.values(u));
                return (0, nH.jsx)(l.Provider, {
                    value: s,
                    children: a
                })
            };
            return a.displayName = t + "Provider", [a, function(n, a) {
                var u, l = (null == a || null == (u = a[e]) ? void 0 : u[o]) || i,
                    s = ee.useContext(l);
                if (s) return s;
                if (void 0 !== r) return r;
                throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
            }]
        }, n9.apply(void 0, [r].concat(eS(t)))]
    }

    function n9() {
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
                    return eO({}, e, r(t)["__scope".concat(i)])
                }, {});
                return ee.useMemo(function() {
                    return ep({}, "__scope".concat(r.scopeName), n)
                }, [n])
            }
        };
        return i.scopeName = r.scopeName, i
    }
    var n7 = (null == (z = globalThis) ? void 0 : z.document) ? ee.useLayoutEffect : function() {},
        re = ee[" useId ".trim().toString()] || function() {},
        rt = 0;

    function rn(e) {
        var t = eC(ee.useState(re()), 2),
            n = t[0],
            r = t[1];
        return n7(function() {
            e || r(function(e) {
                return null != e ? e : String(rt++)
            })
        }, [e]), e || (n ? "radix-".concat(n) : "")
    }

    function rr(e) {
        var t = ee.useRef(e);
        return ee.useEffect(function() {
            t.current = e
        }), ee.useMemo(function() {
            return function() {
                for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eS(r)))
            }
        }, [])
    }

    function ri(e) {
        var t, n, r, i, o, a, u, l = e.prop,
            s = e.defaultProp,
            c = e.onChange,
            d = void 0 === c ? function() {} : c,
            f = eC((n = (t = {
                defaultProp: s,
                onChange: d
            }).defaultProp, r = t.onChange, o = eC(i = ee.useState(n), 1)[0], a = ee.useRef(o), u = rr(r), ee.useEffect(function() {
                a.current !== o && (u(o), a.current = o)
            }, [o, a, u]), i), 2),
            h = f[0],
            p = f[1],
            m = void 0 !== l,
            v = m ? l : h,
            g = rr(d);
        return [v, ee.useCallback(function(e) {
            if (m) {
                var t = "function" == typeof e ? e(l) : e;
                t !== l && g(t)
            } else p(e)
        }, [m, l, p, g])]
    }
    var ro = window.RadixUI["react-dismissable-layer"],
        ra = window.RadixUI["react-focus-scope"];

    function ru(e) {
        var t, n, r = (t = e, (n = ee.forwardRef(function(e, t) {
                var n = e.children,
                    r = nK(e, ["children"]);
                if (ee.isValidElement(n)) {
                    var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                        c = function(e, t) {
                            var n = eO({}, t);
                            for (var r in t) ! function(r) {
                                var i = e[r],
                                    o = t[r];
                                /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    o.apply(void 0, eS(t)), i.apply(void 0, eS(t))
                                } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                            }(r);
                            return eO({}, e, n)
                        }(r, n.props);
                    return n.type !== ee.Fragment && (c.ref = t ? n4(t, s) : s), ee.cloneElement(n, c)
                }
                return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
            })).displayName = "".concat(t, ".SlotClone"), n),
            i = ee.forwardRef(function(e, t) {
                var n = e.children,
                    i = nK(e, ["children"]),
                    o = ee.Children.toArray(n),
                    a = o.find(rs);
                if (a) {
                    var u = a.props.children,
                        l = o.map(function(e) {
                            return e !== a ? e : ee.Children.count(u) > 1 ? ee.Children.only(null) : ee.isValidElement(u) ? u.props.children : null
                        });
                    return (0, nH.jsx)(r, eU(eO({}, i), {
                        ref: t,
                        children: ee.isValidElement(u) ? ee.cloneElement(u, void 0, l) : null
                    }))
                }
                return (0, nH.jsx)(r, eU(eO({}, i), {
                    ref: t,
                    children: n
                }))
            });
        return i.displayName = "".concat(e, ".Slot"), i
    }
    var rl = Symbol("radix.slottable");

    function rs(e) {
        return ee.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rl
    }
    var rc = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
            var n = ru("Primitive.".concat(t)),
                r = ee.forwardRef(function(e, r) {
                    var i = e.asChild,
                        o = nK(e, ["asChild"]),
                        a = i ? n : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nH.jsx)(a, eU(eO({}, o), {
                        ref: r
                    }))
                });
            return r.displayName = "Primitive.".concat(t), eU(eO({}, e), ep({}, t, r))
        }, {}),
        rd = ee.forwardRef(function(e, t) {
            var n, r, i = e.container,
                o = nK(e, ["container"]),
                a = eC(ee.useState(!1), 2),
                u = a[0],
                l = a[1];
            n7(function() {
                return l(!0)
            }, []);
            var s = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
            return s ? er().createPortal((0, nH.jsx)(rc.div, eU(eO({}, o), {
                ref: t
            })), s) : null
        });
    rd.displayName = "Portal";
    var rf = function(e) {
        var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E = e.present,
            y = e.children,
            b = (t = E, o = (i = eC(ee.useState(), 2))[0], a = i[1], u = ee.useRef({}), l = ee.useRef(t), s = ee.useRef("none"), d = (c = eC((n = t ? "mounted" : "unmounted", r = {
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
            }, ee.useReducer(function(e, t) {
                var n = r[e][t];
                return null != n ? n : e
            }, n)), 2))[0], f = c[1], ee.useEffect(function() {
                var e = rh(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), n7(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = rh(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), n7(function() {
                if (o) {
                    var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = rh(u.current).includes(e.animationName);
                            if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                var i = o.style.animationFillMode;
                                o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === o && (s.current = rh(u.current))
                        };
                    return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                        function() {
                            n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                        }
                }
                f("ANIMATION_END")
            }, [o, f]), {
                isPresent: ["mounted", "unmountSuspended"].includes(d),
                ref: ee.useCallback(function(e) {
                    e && (u.current = getComputedStyle(e)), a(e)
                }, [])
            }),
            x = "function" == typeof y ? y({
                present: b.isPresent
            }) : ee.Children.only(y),
            _ = n6(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? ee.cloneElement(x, {
            ref: _
        }) : null
    };

    function rh(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    rf.displayName = "Presence";
    var rp = window.RadixUI["react-focus-guards"],
        rm = function() {
            return (rm = Object.assign || function(e) {
                for (var t, n = 1, r = arguments.length; n < r; n++)
                    for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                return e
            }).apply(this, arguments)
        };

    function rv(e, t) {
        var n = {};
        for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
        if (null != e && "function" == typeof Object.getOwnPropertySymbols)
            for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
        return n
    }
    var rg = "right-scroll-bar-position",
        rE = "width-before-scroll-bar";

    function ry(e, t) {
        return "function" == typeof e ? e(t) : e && (e.current = t), e
    }
    var rb = "u" > typeof window ? ee.useLayoutEffect : ee.useEffect,
        rx = new WeakMap,
        r_ = (void 0 === t && (t = {}), (void 0 === n && (n = function(e) {
            return e
        }), r = [], i = !1, o = {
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
                var o = function() {
                        var n = t;
                        t = [], n.forEach(e)
                    },
                    a = function() {
                        return Promise.resolve().then(o)
                    };
                a(), r = {
                    push: function(e) {
                        t.push(e), a()
                    },
                    filter: function(e) {
                        return t = t.filter(e), r
                    }
                }
            }
        }).options = rm({
            async: !0,
            ssr: !1
        }, t), o),
        rA = function() {},
        rC = ee.forwardRef(function(e, t) {
            var n, r, i, o, a = ee.useRef(null),
                u = ee.useState({
                    onScrollCapture: rA,
                    onWheelCapture: rA,
                    onTouchMoveCapture: rA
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
                A = rv(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                C = (n = [a, t], r = function(e) {
                    return n.forEach(function(t) {
                        return ry(t, e)
                    })
                }, (i = (0, ee.useState)(function() {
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
                })[0]).callback = r, o = i.facade, rb(function() {
                    var e = rx.get(o);
                    if (e) {
                        var t = new Set(e),
                            r = new Set(n),
                            i = o.current;
                        t.forEach(function(e) {
                            r.has(e) || ry(e, null)
                        }), r.forEach(function(e) {
                            t.has(e) || ry(e, i)
                        })
                    }
                    rx.set(o, n)
                }, [n]), o),
                w = rm(rm({}, A), l);
            return ee.createElement(ee.Fragment, null, p && ee.createElement(v, {
                sideCar: r_,
                removeScrollBar: h,
                shards: m,
                noRelative: g,
                noIsolation: E,
                inert: y,
                setCallbacks: s,
                allowPinchZoom: !!b,
                lockRef: a,
                gapMode: _
            }), c ? ee.cloneElement(ee.Children.only(d), rm(rm({}, w), {
                ref: C
            })) : ee.createElement(void 0 === x ? "div" : x, rm({}, w, {
                className: f,
                ref: C
            }), d))
        });
    rC.defaultProps = {
        enabled: !0,
        removeScrollBar: !0,
        inert: !1
    }, rC.classNames = {
        fullWidth: rE,
        zeroRight: rg
    };
    var rw = function(e) {
        var t = e.sideCar,
            n = rv(e, ["sideCar"]);
        if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
        var r = t.read();
        if (!r) throw Error("Sidecar medium not found");
        return ee.createElement(r, rm({}, n))
    };
    rw.isSideCarExport = !0;
    var rS = function() {
            var e = 0,
                t = null;
            return {
                add: function(n) {
                    if (0 == e && (t = function() {
                            if (!document) return null;
                            var e = document.createElement("style");
                            e.type = "text/css";
                            var t = K || $.nc;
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
        rP = function() {
            var e = rS();
            return function(t, n) {
                ee.useEffect(function() {
                    return e.add(t),
                        function() {
                            e.remove()
                        }
                }, [t && n])
            }
        },
        rT = function() {
            var e = rP();
            return function(t) {
                return e(t.styles, t.dynamic), null
            }
        },
        rR = {
            left: 0,
            top: 0,
            right: 0,
            gap: 0
        },
        rN = function(e) {
            return parseInt(e || "", 10) || 0
        },
        rI = function(e) {
            var t = window.getComputedStyle(document.body),
                n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                r = t["padding" === e ? "paddingTop" : "marginTop"],
                i = t["padding" === e ? "paddingRight" : "marginRight"];
            return [rN(n), rN(r), rN(i)]
        },
        rD = function(e) {
            if (void 0 === e && (e = "margin"), "u" < typeof window) return rR;
            var t = rI(e),
                n = document.documentElement.clientWidth,
                r = window.innerWidth;
            return {
                left: t[0],
                top: t[1],
                right: t[2],
                gap: Math.max(0, r - n + t[2] - t[0])
            }
        },
        rB = rT(),
        rO = "data-scroll-locked",
        rU = function(e, t, n, r) {
            var i = e.left,
                o = e.top,
                a = e.right,
                u = e.gap;
            return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(u, "px ").concat(r, ";\n  }\n  body[").concat(rO, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(u, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(u, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(rg, " {\n    right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rE, " {\n    margin-right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rg, " .").concat(rg, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(rE, " .").concat(rE, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(rO, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(u, "px;\n  }\n")
        },
        rF = function() {
            var e = parseInt(document.body.getAttribute(rO) || "0", 10);
            return isFinite(e) ? e : 0
        },
        rM = function() {
            ee.useEffect(function() {
                return document.body.setAttribute(rO, (rF() + 1).toString()),
                    function() {
                        var e = rF() - 1;
                        e <= 0 ? document.body.removeAttribute(rO) : document.body.setAttribute(rO, e.toString())
                    }
            }, [])
        },
        rL = function(e) {
            var t = e.noRelative,
                n = e.noImportant,
                r = e.gapMode,
                i = void 0 === r ? "margin" : r;
            rM();
            var o = ee.useMemo(function() {
                return rD(i)
            }, [i]);
            return ee.createElement(rB, {
                styles: rU(o, !t, i, n ? "" : "!important")
            })
        },
        rk = !1;
    if ("u" > typeof window) try {
        var rH = Object.defineProperty({}, "passive", {
            get: function() {
                return rk = !0, !0
            }
        });
        window.addEventListener("test", rH, rH), window.removeEventListener("test", rH, rH)
    } catch (e) {
        rk = !1
    }
    var rj = !!rk && {
            passive: !1
        },
        rG = function(e, t) {
            if (!ec(e, Element)) return !1;
            var n = window.getComputedStyle(e);
            return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
        },
        rW = function(e, t) {
            var n = t.ownerDocument,
                r = t;
            do {
                if ("u" > typeof ShadowRoot && ec(r, ShadowRoot) && (r = r.host), rV(e, r)) {
                    var i = rX(e, r);
                    if (i[1] > i[2]) return !0
                }
                r = r.parentNode
            } while (r && r !== n.body);
            return !1
        },
        rV = function(e, t) {
            return "v" === e ? rG(t, "overflowY") : rG(t, "overflowX")
        },
        rX = function(e, t) {
            return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
        },
        rz = function(e, t, n, r, i) {
            var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                u = a * r,
                l = n.target,
                s = t.contains(l),
                c = !1,
                d = u > 0,
                f = 0,
                h = 0;
            do {
                if (!l) break;
                var p = rX(e, l),
                    m = p[0],
                    v = p[1] - p[2] - a * m;
                (m || v) && rV(e, l) && (f += v, h += m);
                var g = l.parentNode;
                l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
            } while (!s && l !== document.body || s && (t.contains(l) || t === l));
            return d && (i && 1 > Math.abs(f) || !i && u > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -u > h) && (c = !0), c
        },
        rK = function(e) {
            return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
        },
        rY = function(e) {
            return [e.deltaX, e.deltaY]
        },
        rq = function(e) {
            return e && "current" in e ? e.current : e
        },
        rZ = 0,
        rQ = [],
        rJ = (a = function(e) {
            var t = ee.useRef([]),
                n = ee.useRef([0, 0]),
                r = ee.useRef(),
                i = ee.useState(rZ++)[0],
                o = ee.useState(rT)[0],
                a = ee.useRef(e);
            ee.useEffect(function() {
                a.current = e
            }, [e]), ee.useEffect(function() {
                if (e.inert) {
                    document.body.classList.add("block-interactivity-".concat(i));
                    var t = (function(e, t, n) {
                        if (n || 2 == arguments.length)
                            for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                        return e.concat(r || Array.prototype.slice.call(t))
                    })([e.lockRef.current], (e.shards || []).map(rq), !0).filter(Boolean);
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
            var u = ee.useCallback(function(e, t) {
                    if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                    var i, o = rK(e),
                        u = n.current,
                        l = "deltaX" in e ? e.deltaX : u[0] - o[0],
                        s = "deltaY" in e ? e.deltaY : u[1] - o[1],
                        c = e.target,
                        d = Math.abs(l) > Math.abs(s) ? "h" : "v";
                    if ("touches" in e && "h" === d && "range" === c.type) return !1;
                    var f = rW(d, c);
                    if (!f) return !0;
                    if (f ? i = d : (i = "v" === d ? "h" : "v", f = rW(d, c)), !f) return !1;
                    if (!r.current && "changedTouches" in e && (l || s) && (r.current = i), !i) return !0;
                    var h = r.current || i;
                    return rz(h, t, e, "h" === h ? l : s, !0)
                }, []),
                l = ee.useCallback(function(e) {
                    if (rQ.length && rQ[rQ.length - 1] === o) {
                        var n = "deltaY" in e ? rY(e) : rK(e),
                            r = t.current.filter(function(t) {
                                var r;
                                return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                            })[0];
                        if (r && r.should) {
                            e.cancelable && e.preventDefault();
                            return
                        }
                        if (!r) {
                            var i = (a.current.shards || []).map(rq).filter(Boolean).filter(function(t) {
                                return t.contains(e.target)
                            });
                            (i.length > 0 ? u(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                        }
                    }
                }, []),
                s = ee.useCallback(function(e, n, r, i) {
                    var o = {
                        name: e,
                        delta: n,
                        target: r,
                        should: i,
                        shadowParent: function(e) {
                            for (var t = null; null !== e;) ec(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                            return t
                        }(r)
                    };
                    t.current.push(o), setTimeout(function() {
                        t.current = t.current.filter(function(e) {
                            return e !== o
                        })
                    }, 1)
                }, []),
                c = ee.useCallback(function(e) {
                    n.current = rK(e), r.current = void 0
                }, []),
                d = ee.useCallback(function(t) {
                    s(t.type, rY(t), t.target, u(t, e.lockRef.current))
                }, []),
                f = ee.useCallback(function(t) {
                    s(t.type, rK(t), t.target, u(t, e.lockRef.current))
                }, []);
            ee.useEffect(function() {
                return rQ.push(o), e.setCallbacks({
                        onScrollCapture: d,
                        onWheelCapture: d,
                        onTouchMoveCapture: f
                    }), document.addEventListener("wheel", l, rj), document.addEventListener("touchmove", l, rj), document.addEventListener("touchstart", c, rj),
                    function() {
                        rQ = rQ.filter(function(e) {
                            return e !== o
                        }), document.removeEventListener("wheel", l, rj), document.removeEventListener("touchmove", l, rj), document.removeEventListener("touchstart", c, rj)
                    }
            }, []);
            var h = e.removeScrollBar,
                p = e.inert;
            return ee.createElement(ee.Fragment, null, p ? ee.createElement(o, {
                styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
            }) : null, h ? ee.createElement(rL, {
                noRelative: e.noRelative,
                gapMode: e.gapMode
            }) : null)
        }, r_.useMedium(a), rw),
        r$ = ee.forwardRef(function(e, t) {
            return ee.createElement(rC, rm({}, e, {
                ref: t,
                sideCar: rJ
            }))
        });
    r$.classNames = rC.classNames;
    var r0 = new WeakMap,
        r1 = new WeakMap,
        r2 = {},
        r3 = 0,
        r5 = function(e) {
            return e && (e.host || r5(e.parentNode))
        },
        r4 = function(e, t, n, r) {
            var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                if (t.contains(e)) return e;
                var n = r5(e);
                return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
            }).filter(function(e) {
                return !!e
            });
            r2[n] || (r2[n] = new WeakMap);
            var o = r2[n],
                a = [],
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
                            l = (r0.get(e) || 0) + 1,
                            s = (o.get(e) || 0) + 1;
                        r0.set(e, l), o.set(e, s), a.push(e), 1 === l && i && r1.set(e, !0), 1 === s && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                    } catch (t) {
                        console.error("aria-hidden: cannot operate on ", e, t)
                    }
                })
            };
            return c(t), u.clear(), r3++,
                function() {
                    a.forEach(function(e) {
                        var t = r0.get(e) - 1,
                            i = o.get(e) - 1;
                        r0.set(e, t), o.set(e, i), t || (r1.has(e) || e.removeAttribute(r), r1.delete(e)), i || e.removeAttribute(n)
                    }), --r3 || (r0 = new WeakMap, r0 = new WeakMap, r1 = new WeakMap, r2 = {})
                }
        },
        r6 = function(e, t, n) {
            void 0 === n && (n = "data-aria-hidden");
            var r = Array.from(Array.isArray(e) ? e : [e]),
                i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
            return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), r4(r, i, n, "aria-hidden")) : function() {
                return null
            }
        },
        r8 = "Dialog",
        r9 = eC(n8(r8), 2),
        r7 = r9[0];
    r9[1];
    var ie = eC(r7(r8), 2),
        it = ie[0],
        ir = ie[1],
        ii = function(e) {
            var t = e.__scopeDialog,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                o = e.onOpenChange,
                a = e.modal,
                u = ee.useRef(null),
                l = ee.useRef(null),
                s = eC(ri({
                    prop: r,
                    defaultProp: i,
                    onChange: o
                }), 2),
                c = s[0],
                d = s[1];
            return (0, nH.jsx)(it, {
                scope: t,
                triggerRef: u,
                contentRef: l,
                contentId: rn(),
                titleId: rn(),
                descriptionId: rn(),
                open: void 0 !== c && c,
                onOpenChange: d,
                onOpenToggle: ee.useCallback(function() {
                    return d(function(e) {
                        return !e
                    })
                }, [d]),
                modal: void 0 === a || a,
                children: n
            })
        };
    ii.displayName = r8;
    var io = "DialogTrigger";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeDialog,
            r = nK(e, ["__scopeDialog"]),
            i = ir(io, n),
            o = n6(t, i.triggerRef);
        return (0, nH.jsx)(rc.button, eU(eO({
            type: "button",
            "aria-haspopup": "dialog",
            "aria-expanded": i.open,
            "aria-controls": i.contentId,
            "data-state": iS(i.open)
        }, r), {
            ref: o,
            onClick: n3(e.onClick, i.onOpenToggle)
        }))
    }).displayName = io;
    var ia = "DialogPortal",
        iu = eC(r7(ia, {
            forceMount: void 0
        }), 2),
        il = iu[0],
        is = iu[1],
        ic = function(e) {
            var t = e.__scopeDialog,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                o = ir(ia, t);
            return (0, nH.jsx)(il, {
                scope: t,
                forceMount: n,
                children: ee.Children.map(r, function(e) {
                    return (0, nH.jsx)(rf, {
                        present: n || o.open,
                        children: (0, nH.jsx)(rd, {
                            asChild: !0,
                            container: i,
                            children: e
                        })
                    })
                })
            })
        };
    ic.displayName = ia;
    var id = "DialogOverlay",
        ih = ee.forwardRef(function(e, t) {
            var n = is(id, e.__scopeDialog),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = nK(e, ["forceMount"]),
                a = ir(id, e.__scopeDialog);
            return a.modal ? (0, nH.jsx)(rf, {
                present: i || a.open,
                children: (0, nH.jsx)(im, eU(eO({}, o), {
                    ref: t
                }))
            }) : null
        });
    ih.displayName = id;
    var ip = ru("DialogOverlay.RemoveScroll"),
        im = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nK(e, ["__scopeDialog"]),
                i = ir(id, n);
            return (0, nH.jsx)(r$, {
                as: ip,
                allowPinchZoom: !0,
                shards: [i.contentRef],
                children: (0, nH.jsx)(rc.div, eU(eO({
                    "data-state": iS(i.open)
                }, r), {
                    ref: t,
                    style: eO({
                        pointerEvents: "auto"
                    }, r.style)
                }))
            })
        }),
        iv = "DialogContent",
        ig = ee.forwardRef(function(e, t) {
            var n = is(iv, e.__scopeDialog),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = nK(e, ["forceMount"]),
                a = ir(iv, e.__scopeDialog);
            return (0, nH.jsx)(rf, {
                present: i || a.open,
                children: a.modal ? (0, nH.jsx)(iE, eU(eO({}, o), {
                    ref: t
                })) : (0, nH.jsx)(iy, eU(eO({}, o), {
                    ref: t
                }))
            })
        });
    ig.displayName = iv;
    var iE = ee.forwardRef(function(e, t) {
            var n = ir(iv, e.__scopeDialog),
                r = ee.useRef(null),
                i = n6(t, n.contentRef, r);
            return ee.useEffect(function() {
                var e = r.current;
                if (e) return r6(e)
            }, []), (0, nH.jsx)(ib, eU(eO({}, e), {
                ref: i,
                trapFocus: n.open,
                disableOutsidePointerEvents: !0,
                onCloseAutoFocus: n3(e.onCloseAutoFocus, function(e) {
                    var t;
                    e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                }),
                onPointerDownOutside: n3(e.onPointerDownOutside, function(e) {
                    var t = e.detail.originalEvent,
                        n = 0 === t.button && !0 === t.ctrlKey;
                    (2 === t.button || n) && e.preventDefault()
                }),
                onFocusOutside: n3(e.onFocusOutside, function(e) {
                    return e.preventDefault()
                })
            }))
        }),
        iy = ee.forwardRef(function(e, t) {
            var n = ir(iv, e.__scopeDialog),
                r = ee.useRef(!1),
                i = ee.useRef(!1);
            return (0, nH.jsx)(ib, eU(eO({}, e), {
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: function(t) {
                    var o, a;
                    null == (o = e.onCloseAutoFocus) || o.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, i.current = !1
                },
                onInteractOutside: function(t) {
                    null == (o = e.onInteractOutside) || o.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    var o, a, u = t.target;
                    (null == (a = n.triggerRef.current) ? void 0 : a.contains(u)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            }))
        }),
        ib = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = e.trapFocus,
                i = e.onOpenAutoFocus,
                o = e.onCloseAutoFocus,
                a = nK(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                u = ir(iv, n),
                l = ee.useRef(null),
                s = n6(t, l);
            return (0, rp.useFocusGuards)(), (0, nH.jsxs)(nH.Fragment, {
                children: [(0, nH.jsx)(ra.FocusScope, {
                    asChild: !0,
                    loop: !0,
                    trapped: r,
                    onMountAutoFocus: i,
                    onUnmountAutoFocus: o,
                    children: (0, nH.jsx)(ro.DismissableLayer, eU(eO({
                        role: "dialog",
                        id: u.contentId,
                        "aria-describedby": u.descriptionId,
                        "aria-labelledby": u.titleId,
                        "data-state": iS(u.open)
                    }, a), {
                        ref: s,
                        onDismiss: function() {
                            return u.onOpenChange(!1)
                        }
                    }))
                }), (0, nH.jsxs)(nH.Fragment, {
                    children: [(0, nH.jsx)(iN, {
                        titleId: u.titleId
                    }), (0, nH.jsx)(iI, {
                        contentRef: l,
                        descriptionId: u.descriptionId
                    })]
                })]
            })
        }),
        ix = "DialogTitle",
        i_ = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nK(e, ["__scopeDialog"]),
                i = ir(ix, n);
            return (0, nH.jsx)(rc.h2, eU(eO({
                id: i.titleId
            }, r), {
                ref: t
            }))
        });
    i_.displayName = ix;
    var iA = "DialogDescription";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeDialog,
            r = nK(e, ["__scopeDialog"]),
            i = ir(iA, n);
        return (0, nH.jsx)(rc.p, eU(eO({
            id: i.descriptionId
        }, r), {
            ref: t
        }))
    }).displayName = iA;
    var iC = "DialogClose",
        iw = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nK(e, ["__scopeDialog"]),
                i = ir(iC, n);
            return (0, nH.jsx)(rc.button, eU(eO({
                type: "button"
            }, r), {
                ref: t,
                onClick: n3(e.onClick, function() {
                    return i.onOpenChange(!1)
                })
            }))
        });

    function iS(e) {
        return e ? "open" : "closed"
    }
    iw.displayName = iC;
    var iP = "DialogTitleWarning",
        iT = eC((u = {
            contentName: iv,
            titleName: ix,
            docsSlug: "dialog"
        }, l = ee.createContext(u), (s = function(e) {
            var t = e.children,
                n = nK(e, ["children"]),
                r = ee.useMemo(function() {
                    return n
                }, Object.values(n));
            return (0, nH.jsx)(l.Provider, {
                value: r,
                children: t
            })
        }).displayName = iP + "Provider", [s, function(e) {
            var t = ee.useContext(l);
            if (t) return t;
            if (void 0 !== u) return u;
            throw Error("`".concat(e, "` must be used within `").concat(iP, "`"))
        }]), 2),
        iR = (iT[0], iT[1]),
        iN = function(e) {
            var t = e.titleId,
                n = iR(iP),
                r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
            return ee.useEffect(function() {
                t && (document.getElementById(t) || console.error(r))
            }, [r, t]), null
        },
        iI = function(e) {
            var t = e.contentRef,
                n = e.descriptionId,
                r = iR("DialogDescriptionWarning"),
                i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
            return ee.useEffect(function() {
                var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                n && r && (document.getElementById(n) || console.warn(i))
            }, [i, t, n]), null
        };

    function iD(e) {
        var t, n, r = (t = e, (n = ee.forwardRef(function(e, t) {
                var n = e.children,
                    r = nK(e, ["children"]);
                if (ee.isValidElement(n)) {
                    var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                        c = function(e, t) {
                            var n = eO({}, t);
                            for (var r in t) ! function(r) {
                                var i = e[r],
                                    o = t[r];
                                /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    var r = o.apply(void 0, eS(t));
                                    return i.apply(void 0, eS(t)), r
                                } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                            }(r);
                            return eO({}, e, n)
                        }(r, n.props);
                    return n.type !== ee.Fragment && (c.ref = t ? n4(t, s) : s), ee.cloneElement(n, c)
                }
                return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
            })).displayName = "".concat(t, ".SlotClone"), n),
            i = ee.forwardRef(function(e, t) {
                var n = e.children,
                    i = nK(e, ["children"]),
                    o = ee.Children.toArray(n),
                    a = o.find(iO);
                if (a) {
                    var u = a.props.children,
                        l = o.map(function(e) {
                            return e !== a ? e : ee.Children.count(u) > 1 ? ee.Children.only(null) : ee.isValidElement(u) ? u.props.children : null
                        });
                    return (0, nH.jsx)(r, eU(eO({}, i), {
                        ref: t,
                        children: ee.isValidElement(u) ? ee.cloneElement(u, void 0, l) : null
                    }))
                }
                return (0, nH.jsx)(r, eU(eO({}, i), {
                    ref: t,
                    children: n
                }))
            });
        return i.displayName = "".concat(e, ".Slot"), i
    }
    var iB = Symbol("radix.slottable");

    function iO(e) {
        return ee.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === iB
    }
    var iU = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
            var n = iD("Primitive.".concat(t)),
                r = ee.forwardRef(function(e, r) {
                    var i = e.asChild,
                        o = nK(e, ["asChild"]),
                        a = i ? n : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nH.jsx)(a, eU(eO({}, o), {
                        ref: r
                    }))
                });
            return r.displayName = "Primitive.".concat(t), eU(eO({}, e), ep({}, t, r))
        }, {}),
        iF = Object.freeze({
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
        iM = ee.forwardRef(function(e, t) {
            return (0, nH.jsx)(iU.span, eU(eO({}, e), {
                ref: t,
                style: eO({}, iF, e.style)
            }))
        });
    iM.displayName = "VisuallyHidden";
    var iL = (0, ee.createContext)({
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            hasMarginTop: !0,
            hasMarginBottom: !0,
            hasDescription: !1,
            type: "Default"
        }),
        ik = function() {
            var e = (0, ee.useContext)(iL);
            if (!e) throw Error("Dialog components must be used within a Dialog");
            return e
        },
        iH = {
            Small: "padding-x-large",
            Medium: "padding-x-xlarge",
            Large: "padding-x-xlarge"
        },
        ij = {
            Small: "padding-top-large",
            Medium: "padding-top-xlarge",
            Large: "padding-top-xlarge"
        },
        iG = {
            Small: "padding-bottom-large",
            Medium: "padding-bottom-xlarge",
            Large: "padding-bottom-xlarge"
        },
        iW = function(e) {
            var t = e.open,
                n = e.onOpenChange,
                r = e.children,
                i = e.size,
                o = e.type,
                a = void 0 === o ? "Default" : o,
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
                E = (0, ee.useMemo)(function() {
                    return {
                        size: i,
                        isModal: u,
                        type: a,
                        hasCloseAffordance: l,
                        closeLabel: s,
                        hasMarginTop: d,
                        hasMarginBottom: h,
                        hasDescription: m
                    }
                }, [i, u, a, l, s, d, h, m]);
            return (0, ee.useEffect)(function() {
                g && setTimeout(function() {
                    Object.assign(document.body.style, {
                        pointerEvents: "unset"
                    })
                }, 0)
            }, [g, t]), et().createElement(iL.Provider, {
                value: E
            }, et().createElement(ii, {
                open: t,
                onOpenChange: n
            }, r))
        };
    iW.displayName = "Dialog";
    var iV = function(e) {
        var t = e.children,
            n = e.className,
            r = e.style,
            i = e.overlayClassName,
            o = e.overlayStyle,
            a = e.onOpenAutoFocus,
            u = nK(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
            l = ik(),
            s = l.size,
            c = l.isModal,
            d = l.hasCloseAffordance,
            f = l.closeLabel,
            h = l.hasDescription,
            p = nY("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
            m = nY("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
        return et().createElement(ic, null, et().createElement(ih, {
            className: p,
            style: o
        }, et().createElement(ig, eO({
            className: m,
            "data-size": s,
            style: r,
            onOpenAutoFocus: a
        }, !h && {
            "aria-describedby": void 0
        }, u), d && et().createElement("div", {
            className: "absolute foundation-web-dialog-close-container"
        }, et().createElement(iw, {
            asChild: !0
        }, et().createElement(n2, {
            variant: "OverMedia",
            size: s,
            isCircular: !0,
            "aria-label": f
        }))), t)))
    };
    iV.displayName = "DialogContent";
    var iX = function(e) {
        var t = e.children,
            n = e.className,
            r = nK(e, ["children", "className"]),
            i = ik(),
            o = i.size,
            a = i.hasMarginTop,
            u = i.hasMarginBottom,
            l = nY(iH[o], a && ij[o], u && iG[o], n);
        return et().createElement("div", eO({
            className: l
        }, r), t)
    };
    iX.displayName = "DialogBody";
    var iz = function(e) {
        var t = e.children,
            n = e.className,
            r = e.hidden,
            i = nK(e, ["children", "className", "hidden"]),
            o = et().createElement(i_, eO({
                className: n
            }, i), t);
        return r ? et().createElement(iM, null, o) : o
    };
    iz.displayName = "DialogTitle";
    var iK = function(e) {
        var t = e.children,
            n = e.className,
            r = nK(e, ["children", "className"]),
            i = ik().size,
            o = nY(iH[i], iG[i], n);
        return et().createElement("div", eO({
            className: o
        }, r), t)
    };
    iK.displayName = "DialogFooter";
    var iY = "opacity-[0.5]",
        iq = function(e) {
            var t = e.width,
                n = e.height;
            return et().createElement("svg", {
                className: "foundation-web-loading-spinner",
                width: t,
                height: n,
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, et().createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                fill: "currentColor",
                d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
            }))
        },
        iZ = Symbol.for("react.lazy"),
        iQ = ee[" use ".trim().toString()];

    function iJ(e) {
        var t;
        return null != e && (void 0 === e ? "undefined" : te(e)) === "object" && "$$typeof" in e && e.$$typeof === iZ && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : te(t)) === "object" && null !== t && "then" in t
    }
    var i$ = ((e = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = nK(e, ["children"]);
            if (iJ(n) && "function" == typeof iQ && (n = iQ(n._payload)), ee.isValidElement(n)) {
                var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                    c = function(e, t) {
                        var n = eO({}, t);
                        for (var r in t) ! function(r) {
                            var i = e[r],
                                o = t[r];
                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                var r = o.apply(void 0, eS(t));
                                return i.apply(void 0, eS(t)), r
                            } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                        }(r);
                        return eO({}, e, n)
                    }(r, n.props);
                return n.type !== ee.Fragment && (c.ref = t ? n4(t, s) : s), ee.cloneElement(n, c)
            }
            return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
        })).displayName = "".concat("Slot", ".SlotClone"), c = e, (d = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = nK(e, ["children"]);
            iJ(n) && "function" == typeof iQ && (n = iQ(n._payload));
            var i = ee.Children.toArray(n),
                o = i.find(i1);
            if (o) {
                var a = o.props.children,
                    u = i.map(function(e) {
                        return e !== o ? e : ee.Children.count(a) > 1 ? ee.Children.only(null) : ee.isValidElement(a) ? a.props.children : null
                    });
                return (0, nH.jsx)(c, eU(eO({}, r), {
                    ref: t,
                    children: ee.isValidElement(a) ? ee.cloneElement(a, void 0, u) : null
                }))
            }
            return (0, nH.jsx)(c, eU(eO({}, r), {
                ref: t,
                children: n
            }))
        })).displayName = "".concat("Slot", ".Slot"), d),
        i0 = Symbol("radix.slottable");

    function i1(e) {
        return ee.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === i0
    }
    var i2 = {
            Large: 24,
            Medium: 20,
            Small: 16,
            XSmall: 12
        },
        i3 = {
            Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
            Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
            Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
            XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
        },
        i5 = {
            Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-alert", "content-action-alert"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        i4 = {
            Emphasis: ["bg-action-standard", "content-action-standard"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-standard", "content-action-standard"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-standard", "content-action-standard"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        i6 = (0, ee.forwardRef)(function(e, t) {
            var n = nQ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.children,
                a = r.className,
                u = r.style,
                l = r.isDisabled,
                s = void 0 !== l && l,
                c = r.isLoading,
                d = void 0 !== c && c,
                f = r.icon,
                h = r.size,
                p = void 0 === h ? "Large" : h,
                m = r.variant,
                v = void 0 === m ? "Emphasis" : m,
                g = r.asChild,
                E = nK(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                y = eC(i, 1)[0],
                b = nY("foundation-web-button", s ? iY : [nq, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", i3[p], s ? i4[v] : i5[v], a),
                x = eO({
                    textDecoration: "none"
                }, u),
                _ = function(e) {
                    return et().createElement(et().Fragment, null, et().createElement(nZ, null), d && et().createElement("div", {
                        "aria-hidden": "true",
                        className: "absolute flex"
                    }, et().createElement(iq, {
                        width: i2[p],
                        height: i2[p]
                    })), et().createElement("span", {
                        className: nY("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", d && "invisible")
                    }, f && et().createElement(n$, {
                        name: f,
                        size: p
                    }), et().createElement("span", {
                        className: "padding-y-xsmall text-truncate-end text-no-wrap"
                    }, e)))
                };
            if (g) {
                E.as;
                var A = nK(E, ["as"]),
                    C = et().Children.only(o);
                return et().createElement(i$, eU(eO({
                    ref: y
                }, A), {
                    className: b,
                    style: x,
                    "aria-disabled": s || void 0
                }), et().cloneElement(C, {}, _(C.props.children)))
            }
            if ("a" === E.as) {
                E.as;
                var w = E.href,
                    S = nK(E, ["as", "href"]);
                return et().createElement("a", eU(eO({
                    ref: y
                }, S), {
                    "aria-disabled": s,
                    href: s ? void 0 : w,
                    className: b,
                    style: x
                }), _(o))
            }
            E.as;
            var P = nK(E, ["as"]);
            return et().createElement("button", eU(eO({
                ref: y,
                type: "button"
            }, P), {
                disabled: s,
                className: b,
                style: x
            }), _(o))
        });

    function i8(e) {
        return (i8 = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
            return e.__proto__ || Object.getPrototypeOf(e)
        })(e)
    }

    function i9() {
        try {
            var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
        } catch (e) {}
        return (i9 = function() {
            return !!e
        })()
    }

    function i7(e, t, n) {
        t = i8(t);
        var r = i9() ? Reflect.construct(t, n || [], i8(e).constructor) : t.apply(e, n);
        if (r && ("object" === te(r) || "function" == typeof r)) return r;
        if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
        return e
    }

    function oe(e, t) {
        return (oe = Object.setPrototypeOf || function(e, t) {
            return e.__proto__ = t, e
        })(e, t)
    }

    function ot(e, t, n) {
        return (ot = i9() ? Reflect.construct : function(e, t, n) {
            var r = [null];
            r.push.apply(r, t);
            var i = new(Function.bind.apply(e, r));
            return n && oe(i, n.prototype), i
        }).apply(null, arguments)
    }

    function on(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
        e.prototype = Object.create(t && t.prototype, {
            constructor: {
                value: e,
                writable: !0,
                configurable: !0
            }
        }), t && oe(e, t)
    }

    function or(e) {
        var t = "function" == typeof Map ? new Map : void 0;
        return (or = function(e) {
            if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
            if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
            if (void 0 !== t) {
                if (t.has(e)) return t.get(e);
                t.set(e, n)
            }

            function n() {
                return ot(e, arguments, i8(this).constructor)
            }
            return n.prototype = Object.create(e.prototype, {
                constructor: {
                    value: n,
                    enumerable: !1,
                    writable: !0,
                    configurable: !0
                }
            }), oe(n, e)
        })(e)
    }

    function oi(e, t) {
        var n = t && t.cache ? t.cache : os,
            r = t && t.serializer ? t.serializer : ou;
        return (t && t.strategy ? t.strategy : function(e, t) {
            var n, r, i = 1 === e.length ? oo : oa;
            return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
        })(e, {
            cache: n,
            serializer: r
        })
    }

    function oo(e, t, n, r) {
        var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
            o = t.get(i);
        return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
    }

    function oa(e, t, n) {
        var r = Array.prototype.slice.call(arguments, 3),
            i = n(r),
            o = t.get(i);
        return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
    }
    var ou = function() {
            return JSON.stringify(arguments)
        },
        ol = function() {
            function e() {
                ed(this, e), this.cache = Object.create(null)
            }
            return eh(e, [{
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
        os = {
            create: function() {
                return new ol
            }
        },
        oc = {
            variadic: function(e, t) {
                var n, r;
                return n = t.cache.create(), r = t.serializer, oa.bind(this, e, n, r)
            },
            monadic: function(e, t) {
                var n, r;
                return n = t.cache.create(), r = t.serializer, oo.bind(this, e, n, r)
            }
        },
        od = function(e) {
            function t(e, n) {
                ed(this, t);
                var r, i = e;
                return n && (i += ": " + n), (r = i7(this, t, [i])).code = e, n && (r.originalMessage = n), r
            }
            return on(t, e), t
        }(or(Error)),
        of = ((f = of || {}).MISSING_MESSAGE = "MISSING_MESSAGE", f.MISSING_FORMAT = "MISSING_FORMAT", f.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", f.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", f.INVALID_MESSAGE = "INVALID_MESSAGE", f.INVALID_KEY = "INVALID_KEY", f.FORMATTING_ERROR = "FORMATTING_ERROR", f);

    function oh(e, t) {
        return oi(e, {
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
            strategy: oc.variadic
        })
    }

    function op(e, t) {
        return oh(function() {
            for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
            return ot(e, eS(n))
        }, t)
    }

    function om() {
        return (om = Object.assign || function(e) {
            for (var t = 1; t < arguments.length; t++) {
                var n = arguments[t];
                for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
            }
            return e
        }).apply(this, arguments)
    }
    var ov = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
        og = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
        oE = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
        oy = /^(@+)?(\+|#+)?[rs]?$/g,
        ob = /(\*)(0+)|(#+)(0+)|(0+)/g,
        ox = /^(0+)$/;

    function o_(e) {
        var t = {};
        return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(oy, function(e, n, r) {
            return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
        }), t
    }

    function oA(e) {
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

    function oC(e) {
        var t = oA(e);
        return t || {}
    }
    var ow = ((h = {})[h.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", h[h.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", h[h.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", h[h.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", h[h.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", h[h.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", h[h.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", h[h.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", h[h.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", h[h.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", h[h.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", h[h.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", h[h.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", h[h.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", h[h.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", h[h.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", h[h.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", h[h.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", h[h.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", h[h.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", h[h.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", h[h.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", h[h.INVALID_TAG = 23] = "INVALID_TAG", h[h.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", h[h.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", h[h.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", h);

    function oS(e) {
        return !!(e && (void 0 === e ? "undefined" : te(e)) === "object" && 0 === e.type)
    }

    function oP(e) {
        return !!(e && (void 0 === e ? "undefined" : te(e)) === "object" && 1 === e.type)
    }
    var oT = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
        oR = {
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
        oN = new RegExp("^".concat(oT.source, "*")),
        oI = new RegExp("".concat(oT.source, "*$"));

    function oD(e, t) {
        return {
            start: e,
            end: t
        }
    }
    var oB = !!Object.fromEntries,
        oO = !!String.prototype.trimStart,
        oU = !!String.prototype.trimEnd,
        oF = oB ? Object.fromEntries : function(e) {
            var t = {},
                n = !0,
                r = !1,
                i = void 0;
            try {
                for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                    var u = eC(o.value, 2),
                        l = u[0],
                        s = u[1];
                    t[l] = s
                }
            } catch (e) {
                r = !0, i = e
            } finally {
                try {
                    n || null == a.return || a.return()
                } finally {
                    if (r) throw i
                }
            }
            return t
        },
        oM = oO ? function(e) {
            return e.trimStart()
        } : function(e) {
            return e.replace(oN, "")
        },
        oL = oU ? function(e) {
            return e.trimEnd()
        } : function(e) {
            return e.replace(oI, "")
        },
        ok = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
        oH = function() {
            function e(t) {
                var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                ed(this, e), this.message = t, this.position = {
                    offset: 0,
                    line: 1,
                    column: 1
                }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
            }
            return eh(e, [{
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
                                        var o = e.charCodeAt(r + 1);
                                        r += o >= 56320 && o <= 57343 ? 2 : 1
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
                                        location: oD(n, this.clonePosition())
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
                            var o = this.parseArgument(e, n);
                            if (o.err) return o;
                            r.push(o.val)
                        } else if (125 === i && e > 0) break;
                        else if (35 === i && ("plural" === t || "selectordinal" === t)) {
                            var a = this.clonePosition();
                            this.bump(), r.push({
                                type: 7,
                                location: oD(a, this.clonePosition())
                            })
                        } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                            if (60 === i && !this.ignoreTag && oj(this.peek() || 0)) {
                                var u = this.parseTag(e, t);
                                if (u.err) return u;
                                r.push(u.val)
                            } else {
                                var l = this.parseLiteral(e, t);
                                if (l.err) return l;
                                r.push(l.val)
                            }
                        else if (!n) return this.error(26, oD(this.clonePosition(), this.clonePosition()));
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
                            location: oD(n, this.clonePosition())
                        },
                        err: null
                    };
                    if (!this.bumpIf(">")) return this.error(23, oD(n, this.clonePosition()));
                    var i = this.parseMessage(e + 1, t, !0);
                    if (i.err) return i;
                    var o = i.val,
                        a = this.clonePosition();
                    if (!this.bumpIf("</")) return this.error(27, oD(n, this.clonePosition()));
                    if (this.isEOF() || !oj(this.char())) return this.error(23, oD(a, this.clonePosition()));
                    var u = this.clonePosition();
                    return r !== this.parseTagName() ? this.error(26, oD(u, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                        val: {
                            type: 8,
                            value: r,
                            children: o,
                            location: oD(n, this.clonePosition())
                        },
                        err: null
                    } : this.error(23, oD(a, this.clonePosition()))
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
                        var o = this.tryParseUnquoted(e, t);
                        if (o) {
                            r += o;
                            continue
                        }
                        var a = this.tryParseLeftAngleBracket();
                        if (a) {
                            r += a;
                            continue
                        }
                        break
                    }
                    return {
                        val: {
                            type: 0,
                            value: r,
                            location: oD(n, this.clonePosition())
                        },
                        err: null
                    }
                }
            }, {
                key: "tryParseLeftAngleBracket",
                value: function() {
                    var e;
                    return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (oj(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                    return (t = String).fromCodePoint.apply(t, eS(n))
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
                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, oD(n, this.clonePosition()));
                    if (125 === this.char()) return this.bump(), this.error(2, oD(n, this.clonePosition()));
                    var r = this.parseIdentifierIfPossible().value;
                    if (!r) return this.error(3, oD(n, this.clonePosition()));
                    if (this.bumpSpace(), this.isEOF()) return this.error(1, oD(n, this.clonePosition()));
                    switch (this.char()) {
                        case 125:
                            return this.bump(), {
                                val: {
                                    type: 1,
                                    value: r,
                                    location: oD(n, this.clonePosition())
                                },
                                err: null
                            };
                        case 44:
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, oD(n, this.clonePosition()));
                            return this.parseArgumentOptions(e, t, r, n);
                        default:
                            return this.error(3, oD(n, this.clonePosition()))
                    }
                }
            }, {
                key: "parseIdentifierIfPossible",
                value: function() {
                    var e, t, n = this.clonePosition(),
                        r = this.offset(),
                        i = (e = this.message, ok.lastIndex = r, null != (t = ok.exec(e)[1]) ? t : ""),
                        o = r + i.length;
                    return this.bumpTo(o), {
                        value: i,
                        location: oD(n, this.clonePosition())
                    }
                }
            }, {
                key: "parseArgumentOptions",
                value: function(e, t, n, r) {
                    var i = this.clonePosition(),
                        o = this.parseIdentifierIfPossible().value,
                        a = this.clonePosition();
                    switch (o) {
                        case "":
                            return this.error(4, oD(i, a));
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
                                var d = oL(c.val);
                                if (0 === d.length) return this.error(6, oD(this.clonePosition(), this.clonePosition()));
                                l = {
                                    style: d,
                                    styleLocation: oD(s, this.clonePosition())
                                }
                            }
                            var f = this.tryParseArgumentClose(r);
                            if (f.err) return f;
                            var h = oD(r, this.clonePosition());
                            if (l && l.style.startsWith("::")) {
                                var p = oM(l.style.slice(2));
                                if ("number" === o) {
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
                                            for (var o = 0; r + 1 < e.length && e.charAt(r + 1) === i;) o++, r++;
                                            var a = 1 + (1 & o),
                                                u = o < 2 ? 1 : 3 + (o >> 1),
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
                                                    return "root" !== r && (t = e.maximize().region), (oR[t || ""] || oR[r || ""] || oR["".concat(r, "-001")] || oR["001"])[0]
                                                }(t);
                                            for (("H" == l || "k" == l) && (u = 0); u-- > 0;) n += "a";
                                            for (; a-- > 0;) n = l + n
                                        } else "J" === i ? n += "H" : n += i
                                    }
                                    return n
                                }(p, this.locale)), {
                                    val: {
                                        type: "date" === o ? 3 : 4,
                                        value: n,
                                        location: h,
                                        style: {
                                            type: 1,
                                            pattern: g,
                                            location: l.styleLocation,
                                            parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(ov, function(e) {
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
                                    type: "number" === o ? 2 : "date" === o ? 3 : 4,
                                    value: n,
                                    location: h,
                                    style: null != (u = null == l ? void 0 : l.style) ? u : null
                                }, err: null
                            };
                        case "plural":
                        case "selectordinal":
                        case "select":
                            var E = this.clonePosition();
                            if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, oD(E, eO({}, E)));
                            this.bumpSpace();
                            var y = this.parseIdentifierIfPossible(),
                                b = 0;
                            if ("select" !== o && "offset" === y.value) {
                                if (!this.bumpIf(":")) return this.error(13, oD(this.clonePosition(), this.clonePosition()));
                                this.bumpSpace();
                                var x = this.tryParseDecimalInteger(13, 14);
                                if (x.err) return x;
                                this.bumpSpace(), y = this.parseIdentifierIfPossible(), b = x.val
                            }
                            var _ = this.tryParsePluralOrSelectOptions(e, o, t, y);
                            if (_.err) return _;
                            var A = this.tryParseArgumentClose(r);
                            if (A.err) return A;
                            var C = oD(r, this.clonePosition());
                            if ("select" === o) return {
                                val: {
                                    type: 5,
                                    value: n,
                                    options: oF(_.val),
                                    location: C
                                },
                                err: null
                            };
                            return {
                                val: {
                                    type: 6,
                                    value: n,
                                    options: oF(_.val),
                                    offset: b,
                                    pluralType: "plural" === o ? "cardinal" : "ordinal",
                                    location: C
                                }, err: null
                            };
                        default:
                            return this.error(5, oD(i, a))
                    }
                }
            }, {
                key: "tryParseArgumentClose",
                value: function(e) {
                    return this.isEOF() || 125 !== this.char() ? this.error(1, oD(e, this.clonePosition())) : (this.bump(), {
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
                            if (!this.bumpUntil("'")) return this.error(11, oD(n, this.clonePosition()));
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
                            var t = e.split(og).filter(function(e) {
                                    return e.length > 0
                                }),
                                n = [],
                                r = !0,
                                i = !1,
                                o = void 0;
                            try {
                                for (var a, u = t[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                                    var l = a.value.split("/");
                                    if (0 === l.length) throw Error("Invalid number skeleton");
                                    var s = nQ(l),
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
                                i = !0, o = e
                            } finally {
                                try {
                                    r || null == u.return || u.return()
                                } finally {
                                    if (i) throw o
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
                                    for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                        var u = o.value;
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
                                                t = eO(eU(eO({}, t), {
                                                    notation: "scientific"
                                                }), u.options.reduce(function(e, t) {
                                                    return eO({}, e, oC(t))
                                                }, {}));
                                                continue;
                                            case "engineering":
                                                t = eO(eU(eO({}, t), {
                                                    notation: "engineering"
                                                }), u.options.reduce(function(e, t) {
                                                    return eO({}, e, oC(t))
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
                                                u.options[0].replace(ob, function(e, n, r, i, o, a) {
                                                    if (n) t.minimumIntegerDigits = r.length;
                                                    else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                    else if (a) throw Error("We currently do not support exact integer digits");
                                                    return ""
                                                });
                                                continue
                                        }
                                        if (ox.test(u.stem)) {
                                            t.minimumIntegerDigits = u.stem.length;
                                            continue
                                        }
                                        if (oE.test(u.stem)) {
                                            if (u.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                            u.stem.replace(oE, function(e, n, r, i, o, a) {
                                                return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                            });
                                            var l = u.options[0];
                                            "w" === l ? t = eU(eO({}, t), {
                                                trailingZeroDisplay: "stripIfInteger"
                                            }) : l && (t = eO({}, t, o_(l)));
                                            continue
                                        }
                                        if (oy.test(u.stem)) {
                                            t = eO({}, t, o_(u.stem));
                                            continue
                                        }
                                        var s = oA(u.stem);
                                        s && (t = eO({}, t, s));
                                        var c = function(e) {
                                            var t;
                                            if ("E" === e[0] && "E" === e[1] ? (t = {
                                                    notation: "engineering"
                                                }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                    notation: "scientific"
                                                }, e = e.slice(1)), t) {
                                                var n = e.slice(0, 2);
                                                if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !ox.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                t.minimumIntegerDigits = e.length
                                            }
                                            return t
                                        }(u.stem);
                                        c && (t = eO({}, t, c))
                                    }
                                } catch (e) {
                                    r = !0, i = e
                                } finally {
                                    try {
                                        n || null == a.return || a.return()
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
                    for (var i = !1, o = [], a = new Set, u = r.value, l = r.location;;) {
                        if (0 === u.length) {
                            var s, c = this.clonePosition();
                            if ("select" !== t && this.bumpIf("=")) {
                                var d = this.tryParseDecimalInteger(16, 19);
                                if (d.err) return d;
                                l = oD(c, this.clonePosition()), u = this.message.slice(c.offset, this.offset())
                            } else break
                        }
                        if (a.has(u)) return this.error("select" === t ? 21 : 20, l);
                        "other" === u && (i = !0), this.bumpSpace();
                        var f = this.clonePosition();
                        if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, oD(this.clonePosition(), this.clonePosition()));
                        var h = this.parseMessage(e + 1, t, n);
                        if (h.err) return h;
                        var p = this.tryParseArgumentClose(f);
                        if (p.err) return p;
                        o.push([u, {
                            value: h.val,
                            location: oD(f, this.clonePosition())
                        }]), a.add(u), this.bumpSpace(), u = (s = this.parseIdentifierIfPossible()).value, l = s.location
                    }
                    return 0 === o.length ? this.error("select" === t ? 15 : 16, oD(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, oD(this.clonePosition(), this.clonePosition())) : {
                        val: o,
                        err: null
                    }
                }
            }, {
                key: "tryParseDecimalInteger",
                value: function(e, t) {
                    var n = 1,
                        r = this.clonePosition();
                    this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                    for (var i = !1, o = 0; !this.isEOF();) {
                        var a = this.char();
                        if (a >= 48 && a <= 57) i = !0, o = 10 * o + (a - 48), this.bump();
                        else break
                    }
                    var u = oD(r, this.clonePosition());
                    return i ? Number.isSafeInteger(o *= n) ? {
                        val: o,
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

    function oj(e) {
        return e >= 97 && e <= 122 || e >= 65 && e <= 90
    }
    var oG = function(e) {
            function t(e, n, r) {
                var i;
                return ed(this, t), (i = i7(this, t, [e])).code = n, i.originalMessage = r, i
            }
            return on(t, e), eh(t, [{
                key: "toString",
                value: function() {
                    return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                }
            }]), t
        }(or(Error)),
        oW = function(e) {
            function t(e, n, r, i) {
                return ed(this, t), i7(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
            }
            return on(t, e), t
        }(oG),
        oV = function(e) {
            function t(e, n, r) {
                return ed(this, t), i7(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
            }
            return on(t, e), t
        }(oG),
        oX = function(e) {
            function t(e, n) {
                return ed(this, t), i7(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
            }
            return on(t, e), t
        }(oG);

    function oz(e) {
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
    var oK = ((Y = function() {
        function e(t) {
            var n, r = this,
                i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                o = arguments.length > 2 ? arguments[2] : void 0,
                a = arguments.length > 3 ? arguments[3] : void 0;
            if (ed(this, e), this.formatterCache = {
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
                    return function e(t, n, r, i, o, a, u) {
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
                                    "number" == typeof a && l.push({
                                        type: 0,
                                        value: r.getNumberFormat(n).format(a)
                                    });
                                    continue
                                }
                                var m = p.value;
                                if (!(o && m in o)) throw new oX(m, u);
                                var v = o[m];
                                if (1 === p.type) {
                                    v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : te(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : te(v)) === "bigint" ? String(v) : ""), l.push({
                                        type: +("string" != typeof v),
                                        value: v
                                    });
                                    continue
                                }
                                if (3 === p.type) {
                                    var g = "string" == typeof p.style ? i.date[p.style] : oP(p.style) ? p.style.parsedOptions : void 0;
                                    l.push({
                                        type: 0,
                                        value: r.getDateTimeFormat(n, g).format(v)
                                    });
                                    continue
                                }
                                if (4 === p.type) {
                                    var E = "string" == typeof p.style ? i.time[p.style] : oP(p.style) ? p.style.parsedOptions : i.time.medium;
                                    l.push({
                                        type: 0,
                                        value: r.getDateTimeFormat(n, E).format(v)
                                    });
                                    continue
                                }
                                if (2 === p.type) {
                                    var y = "string" == typeof p.style ? i.number[p.style] : oS(p.style) ? p.style.parsedOptions : void 0;
                                    if (y && y.scale) {
                                        var b = y.scale || 1;
                                        if ((void 0 === v ? "undefined" : te(v)) === "bigint") {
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
                                        A = o[_];
                                    if ("function" != typeof A) throw new oV(_, "function", u);
                                    var C = A(e(x, n, r, i, o, a).map(function(e) {
                                        return e.value
                                    }));
                                    Array.isArray(C) || (C = [C]), l.push.apply(l, eS(C.map(function(e) {
                                        return {
                                            type: +("string" != typeof e),
                                            value: e
                                        }
                                    })))
                                }
                                if (5 === p.type) {
                                    var w = v,
                                        S = (Object.prototype.hasOwnProperty.call(p.options, w) ? p.options[w] : void 0) || p.options.other;
                                    if (!S) throw new oW(p.value, v, Object.keys(p.options), u);
                                    l.push.apply(l, eS(e(S.value, n, r, i, o)));
                                    continue
                                }
                                if (6 === p.type) {
                                    var P = "=".concat(v),
                                        T = Object.prototype.hasOwnProperty.call(p.options, P) ? p.options[P] : void 0;
                                    if (!T) {
                                        if (!Intl.PluralRules) throw new oG('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", u);
                                        var R = (void 0 === v ? "undefined" : te(v)) === "bigint" ? Number(v) : v,
                                            N = r.getPluralRules(n, {
                                                type: p.pluralType
                                            }).select(R - (p.offset || 0));
                                        T = (Object.prototype.hasOwnProperty.call(p.options, N) ? p.options[N] : void 0) || p.options.other
                                    }
                                    if (!T) throw new oW(p.value, v, Object.keys(p.options), u);
                                    var I = (void 0 === v ? "undefined" : te(v)) === "bigint" ? Number(v) : v;
                                    l.push.apply(l, eS(e(T.value, n, r, i, o, I - (p.offset || 0))));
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
                var u = a || {},
                    l = (function(e) {
                        if (null == e) throw TypeError("Cannot destructure " + e)
                    }(u), om({}, u));
                this.ast = e.__parse(t, eU(eO({}, l), {
                    locale: this.resolvedLocale
                }))
            } else this.ast = t;
            if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
            this.formats = (n = e.formats, o ? Object.keys(n).reduce(function(e, t) {
                var r, i;
                return e[t] = (r = n[t], (i = o[t]) ? eO({}, r, i, Object.keys(r).reduce(function(e, t) {
                    return e[t] = eO({}, r[t], i[t]), e
                }, {})) : r), e
            }, eO({}, n)) : n), this.formatters = a && a.formatters || function() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                    number: {},
                    dateTime: {},
                    pluralRules: {}
                };
                return {
                    getNumberFormat: oi(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return ot(Intl.NumberFormat, eS(t))
                    }, {
                        cache: oz(e.number),
                        strategy: oc.variadic
                    }),
                    getDateTimeFormat: oi(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return ot(Intl.DateTimeFormat, eS(t))
                    }, {
                        cache: oz(e.dateTime),
                        strategy: oc.variadic
                    }),
                    getPluralRules: oi(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return ot(Intl.PluralRules, eS(t))
                    }, {
                        cache: oz(e.pluralRules),
                        strategy: oc.variadic
                    })
                }
            }(this.formatterCache)
        }
        return eh(e, null, [{
            key: "defaultLocale",
            get: function() {
                return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
            }
        }]), e
    }()).memoizedDefaultLocale = null, Y.resolveLocale = function(e) {
        if (void 0 !== Intl.Locale) {
            var t = Intl.NumberFormat.supportedLocalesOf(e);
            return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
        }
    }, Y.__parse = function(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = new oH(e, t = eO({
                shouldParseSkeletons: !0,
                requiresOtherClause: !0
            }, t)).parse();
        if (n.err) {
            var r = SyntaxError(ow[n.err.kind]);
            throw r.location = n.err.location, r.originalMessage = n.err.message, r
        }
        return (null == t ? void 0 : t.captureLocation) || function e(t) {
            t.forEach(function(t) {
                if (delete t.location, 5 === t.type || 6 === t.type)
                    for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                else 2 === t.type && oS(t.style) || (3 === t.type || 4 === t.type) && oP(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
            })
        }(n.val), n.val
    }, Y.formats = {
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
    }, Y);

    function oY() {
        for (var e, t, n, r, i, o = arguments.length, a = Array(o), u = 0; u < o; u++) a[u] = arguments[u];
        var l = eC(a, 4),
            s = (l[0], l[1]),
            c = l[2],
            d = l[3];
        if (Array.isArray(s)) throw new od(of.INVALID_MESSAGE, void 0);
        if ("object" == (void 0 === s ? "undefined" : te(s))) throw new od(of.INSUFFICIENT_PATH, void 0);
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
        m.getMessageFormat || (m.getMessageFormat = oh(function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            return new oK(t[0], t[1], t[2], eO({
                formatters: m
            }, t[3]))
        }, h.message));
        try {
            i = m.getMessageFormat(s, g, (e = oK.formats.date, t = oK.formats.time, n = eO({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                date: eO({}, e, n),
                time: eO({}, t, n),
                number: eO({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
            }, E && ["date", "time"].forEach(function(e) {
                var t = r[e],
                    n = !0,
                    i = !1,
                    o = void 0;
                try {
                    for (var a, u = Object.entries(t)[Symbol.iterator](); !(n = (a = u.next()).done); n = !0) {
                        var l = eC(a.value, 2),
                            s = l[0],
                            c = l[1];
                        t[s] = eO({
                            timeZone: E
                        }, c)
                    }
                } catch (e) {
                    i = !0, o = e
                } finally {
                    try {
                        n || null == u.return || u.return()
                    } finally {
                        if (i) throw o
                    }
                }
            }), r), {
                formatters: eU(eO({}, m), {
                    getDateTimeFormat: function(e, t) {
                        var n;
                        return m.getDateTimeFormat(e, eU(eO({}, t), {
                            timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : E
                        }))
                    }
                })
            })
        } catch (e) {
            throw new od(of.INVALID_MESSAGE, void 0)
        }
        var y = i.format(c);
        return (0, ee.isValidElement)(y) || Array.isArray(y) || "string" == typeof y ? y : String(y)
    }

    function oq() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return t.filter(Boolean).join(".")
    }

    function oZ(e) {
        return oq(e.namespace, e.key)
    }

    function oQ(e) {
        console.error(e)
    }

    function oJ(e, t, n, r) {
        var i = oq(r, n);
        if (!t) throw Error(i);
        var o = t;
        return n.split(".").forEach(function(t) {
            var n = o[t];
            if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
            o = n
        }), o
    }
    oY.raw = !0;
    var o$ = (0, ee.createContext)(void 0);

    function o0(e) {
        var t = e.children,
            n = e.formats,
            r = e.getMessageFallback,
            i = e.locale,
            o = e.messages,
            a = e.now,
            u = e.onError,
            l = e.timeZone,
            s = (0, ee.useContext)(o$),
            c = (0, ee.useMemo)(function() {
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
            d = (0, ee.useMemo)(function() {
                return (null == s ? void 0 : s.formatters) || {
                    getDateTimeFormat: op(Intl.DateTimeFormat, c.dateTime),
                    getNumberFormat: op(Intl.NumberFormat, c.number),
                    getPluralRules: op(Intl.PluralRules, c.pluralRules),
                    getRelativeTimeFormat: op(Intl.RelativeTimeFormat, c.relativeTime),
                    getListFormat: op(Intl.ListFormat, c.list),
                    getDisplayNames: op(Intl.DisplayNames, c.displayNames)
                }
            }, [c, null == s ? void 0 : s.formatters]),
            f = (0, ee.useMemo)(function() {
                var e, t, f, h, p;
                return eU(eO({}, (t = (e = {
                    locale: i,
                    formats: void 0 === n ? null == s ? void 0 : s.formats : n,
                    getMessageFallback: r || (null == s ? void 0 : s.getMessageFallback),
                    messages: void 0 === o ? null == s ? void 0 : s.messages : o,
                    now: a || (null == s ? void 0 : s.now),
                    onError: u || (null == s ? void 0 : s.onError),
                    timeZone: l || (null == s ? void 0 : s.timeZone)
                }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, eU(eO({}, nK(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                    formats: t || void 0,
                    messages: h || void 0,
                    onError: p || oQ,
                    getMessageFallback: f || oZ
                }))), {
                    formatters: d,
                    cache: c
                })
            }, [c, n, d, r, i, o, a, u, s, l]);
        return (0, nH.jsx)(o$.Provider, {
            value: f,
            children: t
        })
    }

    function o1() {
        var e = (0, ee.useContext)(o$);
        if (!e) throw Error(void 0);
        return e
    }
    var o2 = !1,
        o3 = "u" < typeof window,
        o5 = function(e) {
            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                n = Number.parseInt(e, t);
            return Number.isNaN(n) ? null : n
        },
        o4 = function(e) {
            var t = e.charCodeAt(0);
            return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
        },
        o6 = function(e) {
            return e >= "0" && e <= "9"
        },
        o8 = /^[0-9a-f]{4}$/i,
        o9 = ["number", "date", "time"],
        o7 = ["plural", "selectordinal"],
        ae = function() {
            function e(t) {
                ed(this, e), ep(this, "source", void 0), ep(this, "position", void 0), this.source = t, this.position = 0
            }
            return eh(e, [{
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
                            r = o8.test(n) ? o5(n, 16) : null;
                        return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                    }
                    return o4(e) ? (this.position += 1, e) : null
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
                        for (; o6(this.peek());) this.position += 1;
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
                        var o = this.pattern();
                        if (this.whitespace(), null == o || !this.consume("}")) return null;
                        e.push({
                            selector: r,
                            elements: o
                        })
                    }
                }
            }, {
                key: "format",
                value: function(e) {
                    var t, n = this,
                        r = o9.find(function(e) {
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
                    var o = o7.find(function(e) {
                            return n.consume(e)
                        }),
                        a = null != o ? o : this.consume("select") ? "select" : null;
                    if (null == a || (this.whitespace(), !this.consume(","))) return null;
                    if (this.whitespace(), "select" !== a && this.consume("offset:")) {
                        this.whitespace();
                        var u = this.number();
                        if (null == u) return null;
                        t = u
                    }
                    var l = this.options();
                    return null == l ? null : {
                        type: "argument",
                        id: e,
                        format: a,
                        offset: t,
                        options: l
                    }
                }
            }, {
                key: "argument",
                value: function() {
                    if (this.consume("{"), this.whitespace(), o6(this.peek())) t = this.number();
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
                                o = this.chars();
                            if ("" === o) {
                                this.position = r;
                                break
                            }
                            n += i + o + this.whitespace()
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
        at = function(e, t) {
            var n = "",
                r = !1,
                i = !0,
                o = !1,
                a = void 0;
            try {
                for (var u, l = e[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                    var s = u.value;
                    "'" === s ? n += "''" : (("{}<".includes(s) || t && "#" === s) && (r || (n += "'", r = !0)), n += s)
                }
            } catch (e) {
                o = !0, a = e
            } finally {
                try {
                    i || null == l.return || l.return()
                } finally {
                    if (o) throw a
                }
            }
            return r ? "".concat(n, "'") : n
        },
        an = function(e, t) {
            return (t ? e.flatMap(function(e) {
                if ("text" !== e.type) return [e];
                for (var t = [], n = "", r = -2, i = 0; i < e.value.length; i += 1) {
                    var o = e.value.charAt(i);
                    "#" === o && (0 === i || "\\" !== e.value[i - 1] && r !== i - 1) ? (r = i, "" !== n && t.push({
                        type: "text",
                        value: n
                    }), t.push({
                        type: "pound"
                    }), n = "") : n += o
                }
                return "" !== n && t.push({
                    type: "text",
                    value: n
                }), t
            }) : e).map(function(e) {
                if ("text" === e.type) return at(e.value.replaceAll("\\#", "#"), t);
                if ("pound" === e.type) return "#";
                if (null == e.format) return "{".concat(e.id, "}");
                if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                var n = "select" !== e.format,
                    r = Array.from(new Map(e.options.map(function(e) {
                        return [e.selector, e.elements]
                    })), function(e) {
                        var t = eC(e, 2),
                            r = t[0],
                            i = t[1];
                        return "".concat(r, " {").concat(an(i, n), "}")
                    }).join(" "),
                    i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
            }).join("")
        },
        ar = function(e) {
            var t = new ae(e).parse();
            return null == t || t.every(function(e) {
                return "text" === e.type
            }) ? at(e, !1) : an(t, !1)
        },
        ai = function(e) {
            return e.replaceAll(".", ":")
        },
        ao = function() {
            if ("u" < typeof window) return {};
            var e = window.Roblox;
            return null != e ? e : {}
        },
        aa = function(e) {
            return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                var t = eC(e, 2),
                    n = t[0],
                    r = t[1];
                return null == r ? [] : [
                    [ai(n), ar(r)]
                ]
            }))
        },
        au = function(e) {
            var t = ao(),
                n = t.Lang,
                r = t.LangDynamic,
                i = t.LangDynamicDefault;
            return Object.fromEntries(e.map(function(e) {
                return [ai(e), eO({}, aa(null == i ? void 0 : i[e]), aa(null == n ? void 0 : n[e]), aa(null == r ? void 0 : r[e]))]
            }))
        },
        al = function(e) {
            var t = e.namespaces,
                n = e.locale,
                r = e.children,
                i = t.join(","),
                o = (0, ee.useMemo)(function() {
                    return au(t)
                }, [i]);
            return (0, nH.jsx)(o0, {
                locale: null != n ? n : eI(),
                messages: o,
                children: r
            })
        },
        as = (0, ee.createContext)(void 0),
        ac = function(e) {
            var t = e.useTranslate;
            return (0, e.render)(t())
        },
        ad = function(e) {
            var t = e.translate,
                n = e.namespaces,
                r = e.useTranslate,
                i = e.render,
                o = null != t ? t : (0, ee.useContext)(as);
            return o ? (0, nH.jsx)(as.Provider, {
                value: o,
                children: i(o)
            }) : (0, nH.jsx)(al, {
                namespaces: n,
                children: (0, nH.jsx)(ac, {
                    useTranslate: r,
                    render: i
                })
            })
        },
        af = "__FN_nvfToKPAOuiV__",
        ah = "__FN_END_nvfToKPAOuiV__",
        ap = new RegExp("".concat(af, "(\\d+)\\|")),
        am = new RegExp("".concat(ah, "(\\d+)\\|")),
        av = function(e, t, n) {
            var r = eO({}, n),
                i = {};
            t.forEach(function(e, t) {
                var n = t.toString(),
                    o = "".concat(af).concat(n, "|"),
                    a = "".concat(ah).concat(n, "|");
                r[e.opening] = o, r[e.closing] = a, i[n] = {
                    start: o,
                    end: a,
                    render: e.render
                }
            });
            var o = function(e) {
                    var t = [],
                        n = ap.exec(e),
                        r = am.exec(e);
                    if (r && (!n || r.index < n.index)) return null;
                    if (!n) return [e];
                    n.index > 0 && t.push(e.slice(0, n.index));
                    var a = null == n[1] ? void 0 : i[n[1]];
                    if (null == a) return null;
                    var u = e.indexOf(a.end);
                    if (u < n.index + n[0].length) return null;
                    var l = o(e.slice(n.index + n[0].length, u));
                    if (null == l) return null;
                    t.push(a.render(l));
                    var s = e.slice(u + a.end.length);
                    if (s.length > 0) {
                        var c = o(s);
                        if (null == c) return null;
                        t.push.apply(t, eS(c))
                    }
                    return t
                },
                a = o(e(r));
            return null == a ? null : a.filter(function(e) {
                return "" !== e
            }).map(function(e, t) {
                return (0, nH.jsx)(ee.Fragment, {
                    children: e
                }, t)
            })
        };

    function ag(e, t) {
        try {
            t()
        } catch (t) {
            try {
                console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
            } catch (e) {}
        }
    }
    var aE = "WwwCommon",
        ay = function(e) {
            var t = e.publish,
                n = e.captureException,
                r = e.featureName;

            function i(e, t, i) {
                if (null != i) {
                    var o = ec(i, Error) ? i.name || "Error" : "UnknownError",
                        a = r ? "".concat(r, "_").concat(e) : e;
                    return ag("captureException", function() {
                        null == n || n(i, {
                            error_counter: a
                        })
                    }), eU(eO({}, t), {
                        errorType: o
                    })
                }
                return t
            }
            return {
                trackCounter: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var i = eC(n, 2),
                        o = i[0],
                        a = i[1];
                    ag("publish", function() {
                        t(o, a)
                    })
                },
                trackError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var o = eC(n, 3),
                        a = o[0],
                        u = o[1],
                        l = o[2],
                        s = i(a, eU(eO({}, null != u ? u : {}), {
                            severity: "error"
                        }), l);
                    ag("publish", function() {
                        t(a, s)
                    })
                },
                trackCriticalError: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var o = eC(n, 3),
                        a = o[0],
                        u = o[1],
                        l = o[2],
                        s = i(a, eU(eO({}, null != u ? u : {}), {
                            severity: "critical"
                        }), l);
                    ag("publish", function() {
                        t(a, s)
                    })
                }
            }
        }({
            publish: tD(aE)
        });
    ay.trackCounter;
    var ab = ay.trackError;
    ay.trackCriticalError;
    var ax = function() {
            if ("u" > typeof document) {
                var e = document.querySelector('meta[name="page-meta"]');
                return null == e ? void 0 : e.dataset.internalPageName
            }
        },
        a_ = function(e) {
            return "string" == typeof e && e.length > 0
        },
        aA = function(e, t, n) {
            var r;
            "u" > typeof window && ab(e, {
                key: n,
                namespace: t,
                internalPageName: null != (r = ax()) ? r : "unknown"
            })
        },
        aC = function(e) {
            var t, n, r, i, o, a, u, l, s, c, d, f, h, p = (t = ai(e), n = {
                "!": o1().messages
            }, r = t ? "!.".concat(t) : "!", o = (i = o1()).cache, a = i.formats, u = i.formatters, l = i.getMessageFallback, s = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || o2 || !o3 || (o2 = !0, c(new od(of.ENVIRONMENT_FALLBACK, void 0))), (0, ee.useMemo)(function() {
                var e, t;
                return t = function(e, t, n) {
                        try {
                            if (!t) throw Error(void 0);
                            var r = n ? oJ(e, t, n) : t;
                            if (!r) throw Error(n);
                            return r
                        } catch (e) {
                            return new od(of.MISSING_MESSAGE, e.message)
                        }
                    }((e = {
                        cache: o,
                        formatters: u,
                        getMessageFallback: l,
                        messages: f,
                        namespace: h,
                        onError: c,
                        formats: a,
                        locale: s,
                        timeZone: d
                    }).locale, e.messages, e.namespace),
                    function(e) {
                        var t = e.cache,
                            n = e.formats,
                            r = e.formatters,
                            i = e.getMessageFallback,
                            o = void 0 === i ? oZ : i,
                            a = e.locale,
                            u = e.messagesOrError,
                            l = e.namespace,
                            s = e.onError,
                            c = e.timeZone,
                            d = ec(u, od);

                        function f(e, t, n, r) {
                            var i = new od(t, n);
                            return s(i), null != r ? r : o({
                                error: i,
                                key: e,
                                namespace: l
                            })
                        }

                        function h(e, i, h, p) {
                            var m, v, g;
                            if (d) {
                                if (!p) return s(u), o({
                                    error: u,
                                    key: e,
                                    namespace: l
                                });
                                m = p
                            } else try {
                                m = oJ(a, u, e, l)
                            } catch (t) {
                                if (!p) return f(e, of.MISSING_MESSAGE, t.message, p);
                                m = p
                            }
                            try {
                                var E, y = oq(l, e);
                                return oY(y, m, i ? (E = {}, Object.keys(i).forEach(function(e) {
                                    var t, n = 0,
                                        r = i[e];
                                    t = "function" == typeof r ? function(t) {
                                        var i = r(t);
                                        return (0, ee.isValidElement)(i) ? (0, ee.cloneElement)(i, {
                                            key: e + n++
                                        }) : i
                                    } : r, E[e] = t
                                }), E) : i, {
                                    cache: t,
                                    formatters: r,
                                    globalFormats: n,
                                    formats: h,
                                    locale: a,
                                    timeZone: c
                                })
                            } catch (t) {
                                return ec(t, od) ? (v = t.code, g = t.originalMessage) : (v = of.FORMATTING_ERROR, g = t.message), f(e, v, g, p)
                            }
                        }

                        function p(e, t, n, r) {
                            var i = h(e, t, n, r);
                            return "string" != typeof i ? f(e, of.INVALID_MESSAGE, void 0) : i
                        }
                        return p.rich = h, p.markup = function(e, t, n, r) {
                            return h(e, t, n, r)
                        }, p.raw = function(e) {
                            if (d) return s(u), o({
                                error: u,
                                key: e,
                                namespace: l
                            });
                            try {
                                return oJ(a, u, e, l)
                            } catch (t) {
                                return f(e, of.MISSING_MESSAGE, t.message)
                            }
                        }, p.has = function(e) {
                            if (d) return !1;
                            try {
                                return oJ(a, u, e, l), !0
                            } catch (e) {
                                return !1
                            }
                        }, p
                    }(eU(eO({}, e), {
                        messagesOrError: t
                    }))
            }, [o, u, l, f, h, c, a, s, d]));
            return (0, ee.useMemo)(function() {
                return Object.assign(function(t, n, r) {
                    var i = ai(t);
                    return void 0 === r || p.has(i) ? p(i, n) : (aA("TranslationKeyNotFound", e, i), r)
                }, {
                    rich: function(e, t) {
                        return p.rich(ai(e), t)
                    },
                    has: function(e) {
                        return a_(e) && p.has(ai(e))
                    },
                    dynamic: function(t, n) {
                        var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                        if (!a_(t)) return aA("TranslationKeyNotFound", e, String(t)), r;
                        var i = ai(t),
                            o = p.has(i);
                        return o || aA("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                    },
                    html: function(t, n, r) {
                        if (!a_(t)) return aA("TranslationKeyNotFound", e, String(t)), null;
                        var i = ai(t);
                        if (!p.has(i)) return aA("TranslationKeyNotFound", e, i), null;
                        var o = av(function(e) {
                            return p(i, e)
                        }, n, r);
                        return null == o && aA("TranslationMalformed", e, i), o
                    }
                })
            }, [p, e])
        },
        aw = function(e) {
            return e
        },
        aS = ["Purchasing.PurchaseDialog", "Authentication.TwoStepVerification", "Feature.RobloxSubscription", "Feature.NotApproved", "IAPExperience.PurchaseError", "Feature.Catalog", "Feature.BuyRobux"].map(aw);
    ["Feature.Item", "CommonUI.Messages"].map(aw), ["Feature.ItemModel"].map(aw);
    var aP = function() {
            var e;
            return e = [aC(aw("Purchasing.PurchaseDialog")), aC(aw("Authentication.TwoStepVerification")), aC(aw("Feature.RobloxSubscription")), aC(aw("Feature.NotApproved")), aC(aw("IAPExperience.PurchaseError")), aC(aw("Feature.Catalog")), aC(aw("Feature.BuyRobux"))],
                function(t, n) {
                    var r = e.find(function(e) {
                        return e.has(t)
                    });
                    return r ? r(t, n) : ""
                }
        },
        aT = function(e, t) {
            return t ? (0, nH.jsx)("div", {
                dangerouslySetInnerHTML: {
                    __html: e
                }
            }) : (0, nH.jsx)("div", {
                children: e
            })
        },
        aR = function(e) {
            var t = e.titleText,
                n = e.bodyContent,
                r = e.footerText,
                i = e.imageUrl,
                o = e.acceptText,
                a = e.declineText,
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
            return (0, nH.jsx)(iW, {
                open: !0,
                onOpenChange: function(e) {
                    e || v()
                },
                isModal: !0,
                size: "Medium",
                hasCloseAffordance: s,
                closeLabel: g("Action.Close") || "Close",
                children: (0, nH.jsxs)(iV, eU(eO({
                    className: "relative width-full"
                }, {
                    onEscapeKeyDown: E,
                    onPointerDownOutside: E
                }), {
                    children: [(0, nH.jsxs)(iX, {
                        className: "purchase-dialog-body gap-large flex flex-col",
                        children: [(0, nH.jsx)(iz, {
                            className: s ? "purchase-dialog-title-with-close text-heading-medium" : "text-heading-medium",
                            children: t
                        }), i && (0, nH.jsx)("div", {
                            className: "flex justify-center",
                            children: (0, nH.jsx)("img", {
                                className: "modal-thumb",
                                src: i,
                                alt: ""
                            })
                        }), n && aT(n, f)]
                    }), (0, nH.jsxs)(iK, {
                        className: "gap-small flex flex-col",
                        children: [(0, nH.jsxs)("div", {
                            className: "gap-small flex flex-row-reverse",
                            children: [(0, nH.jsx)(i6, {
                                variant: "Emphasis",
                                className: "fill basis-0",
                                onClick: p,
                                children: o
                            }), (void 0 === u || u) && a && (0, nH.jsx)(i6, {
                                variant: "Standard",
                                className: "fill basis-0",
                                onClick: m,
                                children: a
                            })]
                        }), (null == r ? void 0 : r.trim()) && (0, nH.jsx)("div", {
                            className: "text-footer text-center",
                            children: aT(r, h)
                        })]
                    })]
                }))
            })
        },
        aN = function(e) {
            var t = e.translate,
                n = nK(e, ["translate"]);
            return (0, nH.jsx)(ad, {
                translate: t,
                namespaces: aS,
                useTranslate: aP,
                render: function(e) {
                    return (0, nH.jsx)(aR, eU(eO({}, n), {
                        translate: e
                    }))
                }
            })
        };

    function aI(e) {
        null == q || q();
        var t = nX(),
            n = function() {
                q === n && (q = void 0, t.remove())
            };
        q = n, t.render(et().createElement(aN, {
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
    var aD = window.Roblox["core-lib"].http.index,
        aB = window.Roblox["core-lib"].url.index,
        aO = function() {
            return aB.Url.parse(ej().metricsApi).getOrThrow().withPath("/v1/games/report-event")
        },
        aU = function(e, t, n) {
            try {
                aD.postUntyped(e().withSearchParams(eO({
                    name: t
                }, n)), "", {
                    credentials: "include",
                    keepalive: !0,
                    signal: "u" > typeof AbortSignal && "function" == typeof AbortSignal.timeout ? AbortSignal.timeout(3e4) : void 0
                })
            } catch (e) {}
        },
        aF = function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            t.forEach(function(e) {
                aU(aO, e)
            })
        };

    function aM(e) {
        aF("WebCatalog" + e)
    }

    function aL(e, t) {
        t === t6 || "Package" === t ? aF("WebBundle" + e) : t === t4 ? aF("WebGamePass" + e) : t ? aM(e) : aM("UnknownErrorNoAsset")
    }

    function ak(e) {
        tQ.sendUserPurchaseFlowEvent({
            triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: tQ.ENUM_VIEW_NAME.PURCHASE_WARNING,
            purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN,
            viewMessage: e
        })
    }

    function aH(e, t, n, r, i) {
        return es(function() {
            var o;
            return em(this, function(a) {
                var u, l, s, c, d;
                switch (a.label) {
                    case 0:
                        if (!t) return n(), [2, Promise.resolve()];
                        a.label = 1;
                    case 1:
                        return a.trys.push([1, 3, , 4]), [4, (u = e.roblox_product_id, es(function() {
                            var e, t, n, r;
                            return em(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        t = {
                                            productId: u,
                                            is13To17ScaryModalEnabled: !(null == (e = nU()) ? void 0 : e.isPremiumUser)
                                        }, n = {
                                            url: "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/purchase-warning/v1/purchase-warnings"),
                                            withCredentials: !0,
                                            timeout: 5e3
                                        }, i.label = 1;
                                    case 1:
                                        return i.trys.push([1, 3, , 4]), [4, nw.get(n, t)];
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
                        return (o = a.sent()) === nl || o === ns || o === nc || o === nd ? (o === nl ? (ak(tQ.ENUM_VIEW_MESSAGE.U13_PAYMENT_MODAL), aL("ShowU13PaymentModal", null == i ? void 0 : i.assetType)) : o === nc ? (ak(tQ.ENUM_VIEW_MESSAGE.U13_MONTHLY_THRESHOLD_1_MODAL), aL("ShowU13MonthlyThreshold1Modal", null == i ? void 0 : i.assetType)) : o === nd ? (ak(tQ.ENUM_VIEW_MESSAGE.U13_MONTHLY_THRESHOLD_2_MODAL), aL("ShowU13MonthlyThreshold2Modal", null == i ? void 0 : i.assetType)) : (ak(tQ.ENUM_VIEW_MESSAGE.PAYMENT_MODAL_13_TO_17), aL("ShowParentalConsentWarningPaymentModal13To17Modal", null == i ? void 0 : i.assetType)), l = r.getTranslationResource(t5), s = r.getTranslationResource(t3), c = {
                            lineBreak: "<br /><br />",
                            linebreak: "<br /><br />"
                        }, d = "", o === nl ? d = l.get("Description.ScaryModalBodyNew", c) : o === ns ? d = l.get("Description.ScaryModalBody13To17", {}) : o === nc ? d = l.get("Description.ScaryModalThreshold1Body", c) : o === nd && (d = l.get("Description.ScaryModalThreshold2Body", c)), aI({
                            titleText: l.get("Heading.ScaryModalTitle", {}),
                            bodyContent: '<div><span class="text-description">'.concat(d, "</span></div>").concat('<div class="text-center"><div class="icon-warning"></div></div>'),
                            declineText: s.get(nu, {}),
                            acceptText: s.get("Action.OK", {}),
                            onAccept: function() {
                                return es(function() {
                                    var e, t;
                                    return em(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                e = {
                                                    acknowledgement: "Confirmed".concat(o)
                                                }, t = {
                                                    url: "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/purchase-warning/v1/purchase-warnings/acknowledge"),
                                                    withCredentials: !0,
                                                    timeout: 5e3
                                                }, r.label = 1;
                                            case 1:
                                                return r.trys.push([1, 3, , 4]), [4, nw.post(t, e)];
                                            case 2:
                                                return r.sent(), n(), [2, Promise.resolve()];
                                            case 3:
                                                return [2, Promise.reject(r.sent())];
                                            case 4:
                                                return [2]
                                        }
                                    })
                                })().then(function() {
                                    o === nl ? aL("ConfirmU13PaymentModal", null == i ? void 0 : i.assetType) : o === nc ? aL("ConfirmU13MonthlyThreshold1Modal", null == i ? void 0 : i.assetType) : o === nd ? aL("ConfirmU13MonthlyThreshold2Modal", null == i ? void 0 : i.assetType) : aL("ConfirmParentalConsentWarningPaymentModal13To17Modal", null == i ? void 0 : i.assetType)
                                }).catch(function() {
                                    n()
                                }), !1
                            },
                            onDecline: function() {
                                return aL(nb, null == i ? void 0 : i.assetType), nk(), !1
                            },
                            onCancel: function() {
                                return aL(nb, null == i ? void 0 : i.assetType), nk(), !1
                            },
                            allowHtmlContentInBody: !0,
                            allowHtmlContentInFooter: !1,
                            fieldValidationRequired: !0,
                            xToCancel: !0
                        })) : (aL("U13PaymentModalNoAction", null == i ? void 0 : i.assetType), n()), [2, Promise.resolve()];
                    case 3:
                        return [2, Promise.reject(a.sent())];
                    case 4:
                        return [2]
                }
            })
        })()
    }
    var aj = 0,
        aG = function() {
            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                t = (0, ee.useRef)();
            return t.current || (aj += 1, t.current = "".concat(e).concat(aj)), t.current
        },
        aW = (0, ee.createContext)(null);

    function aV(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }(0, ee.createContext)(null), (0, ee.createContext)(null), "u" > typeof window && window.document && window.document.createElement;
    var aX = ee[" useInsertionEffect ".trim().toString()] || n7;

    function az(e) {
        var t, n, r, i, o, a, u, l, s = e.prop,
            c = e.defaultProp,
            d = e.onChange,
            f = e.caller,
            h = eC((n = (t = {
                defaultProp: c,
                onChange: void 0 === d ? function() {} : d
            }).defaultProp, r = t.onChange, o = (i = eC(ee.useState(n), 2))[0], a = i[1], u = ee.useRef(o), l = ee.useRef(r), aX(function() {
                l.current = r
            }, [r]), ee.useEffect(function() {
                if (u.current !== o) {
                    var e;
                    null == (e = l.current) || e.call(l, o), u.current = o
                }
            }, [o, u]), [o, a, l]), 3),
            p = h[0],
            m = h[1],
            v = h[2],
            g = void 0 !== s,
            E = g ? s : p,
            y = ee.useRef(void 0 !== s);
        return ee.useEffect(function() {
            var e = y.current;
            if (e !== g) {
                var t = g ? "controlled" : "uncontrolled";
                console.warn("".concat(f, " is changing from ").concat(e ? "controlled" : "uncontrolled", " to ").concat(t, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
            }
            y.current = g
        }, [g, f]), [E, ee.useCallback(function(e) {
            if (g) {
                var t, n = "function" == typeof e ? e(s) : e;
                n !== s && (null == (t = v.current) || t.call(v, n))
            } else m(e)
        }, [g, s, m, v])]
    }

    function aK(e) {
        var t = ee.useRef({
            value: e,
            previous: e
        });
        return ee.useMemo(function() {
            return t.current.value !== e && (t.current.previous = t.current.value, t.current.value = e), t.current.previous
        }, [e])
    }

    function aY(e) {
        var t = eC(ee.useState(void 0), 2),
            n = t[0],
            r = t[1];
        return n7(function() {
            if (e) {
                r({
                    width: e.offsetWidth,
                    height: e.offsetHeight
                });
                var t = new ResizeObserver(function(t) {
                    if (Array.isArray(t) && t.length) {
                        var n, i, o = t[0];
                        if ("borderBoxSize" in o) {
                            var a = o.borderBoxSize,
                                u = Array.isArray(a) ? a[0] : a;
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
    var aq = function(e) {
        var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E = e.present,
            y = e.children,
            b = (t = E, o = (i = eC(ee.useState(), 2))[0], a = i[1], u = ee.useRef(null), l = ee.useRef(t), s = ee.useRef("none"), d = (c = eC((n = t ? "mounted" : "unmounted", r = {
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
            }, ee.useReducer(function(e, t) {
                var n = r[e][t];
                return null != n ? n : e
            }, n)), 2))[0], f = c[1], ee.useEffect(function() {
                var e = aZ(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), n7(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = aZ(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), n7(function() {
                if (o) {
                    var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = aZ(u.current).includes(CSS.escape(e.animationName));
                            if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                var i = o.style.animationFillMode;
                                o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === o && (s.current = aZ(u.current))
                        };
                    return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                        function() {
                            n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                        }
                }
                f("ANIMATION_END")
            }, [o, f]), {
                isPresent: ["mounted", "unmountSuspended"].includes(d),
                ref: ee.useCallback(function(e) {
                    u.current = e ? getComputedStyle(e) : null, a(e)
                }, [])
            }),
            x = "function" == typeof y ? y({
                present: b.isPresent
            }) : ee.Children.only(y),
            _ = n6(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? ee.cloneElement(x, {
            ref: _
        }) : null
    };

    function aZ(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    aq.displayName = "Presence";
    var aQ = "Checkbox",
        aJ = eC(n8(aQ), 2),
        a$ = aJ[0];
    aJ[1];
    var a0 = eC(a$(aQ), 2),
        a1 = a0[0],
        a2 = a0[1];

    function a3(e) {
        var t = e.__scopeCheckbox,
            n = e.checked,
            r = e.children,
            i = e.defaultChecked,
            o = e.disabled,
            a = e.form,
            u = e.name,
            l = e.onCheckedChange,
            s = e.required,
            c = e.value,
            d = e.internal_do_not_use_render,
            f = eC(az({
                prop: n,
                defaultProp: null != i && i,
                onChange: l,
                caller: aQ
            }), 2),
            h = f[0],
            p = f[1],
            m = eC(ee.useState(null), 2),
            v = m[0],
            g = m[1],
            E = eC(ee.useState(null), 2),
            y = E[0],
            b = E[1],
            x = ee.useRef(!1),
            _ = !v || !!a || !!v.closest("form"),
            A = {
                checked: h,
                disabled: o,
                setChecked: p,
                control: v,
                setControl: g,
                name: u,
                form: a,
                value: void 0 === c ? "on" : c,
                hasConsumerStoppedPropagationRef: x,
                required: s,
                defaultChecked: !ut(i) && i,
                isFormControl: _,
                bubbleInput: y,
                setBubbleInput: b
            };
        return (0, nH.jsx)(a1, eU(eO({
            scope: t
        }, A), {
            children: "function" == typeof d ? d(A) : r
        }))
    }
    var a5 = "CheckboxTrigger",
        a4 = ee.forwardRef(function(e, t) {
            var n = nQ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.__scopeCheckbox,
                a = r.onKeyDown,
                u = r.onClick,
                l = nK(r, ["__scopeCheckbox", "onKeyDown", "onClick"]),
                s = eC(i, 1)[0],
                c = a2(a5, o),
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
                x = n6(s, v),
                _ = ee.useRef(p);
            return ee.useEffect(function() {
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
            }, [d, g]), (0, nH.jsx)(iU.button, eU(eO({
                type: "button",
                role: "checkbox",
                "aria-checked": ut(p) ? "mixed" : p,
                "aria-required": m,
                "data-state": un(p),
                "data-disabled": h ? "" : void 0,
                disabled: h,
                value: f
            }, l), {
                ref: x,
                onKeyDown: aV(a, function(e) {
                    "Enter" === e.key && e.preventDefault()
                }),
                onClick: aV(u, function(e) {
                    g(function(e) {
                        return !!ut(e) || !e
                    }), b && y && (E.current = e.isPropagationStopped(), E.current || e.stopPropagation())
                })
            }))
        });
    a4.displayName = a5;
    var a6 = ee.forwardRef(function(e, t) {
        var n = e.__scopeCheckbox,
            r = e.name,
            i = e.checked,
            o = e.defaultChecked,
            a = e.required,
            u = e.disabled,
            l = e.value,
            s = e.onCheckedChange,
            c = e.form,
            d = nK(e, ["__scopeCheckbox", "name", "checked", "defaultChecked", "required", "disabled", "value", "onCheckedChange", "form"]);
        return (0, nH.jsx)(a3, {
            __scopeCheckbox: n,
            checked: i,
            defaultChecked: o,
            disabled: u,
            required: a,
            onCheckedChange: s,
            name: r,
            form: c,
            value: l,
            internal_do_not_use_render: function(e) {
                var r = e.isFormControl;
                return (0, nH.jsxs)(nH.Fragment, {
                    children: [(0, nH.jsx)(a4, eU(eO({}, d), {
                        ref: t,
                        __scopeCheckbox: n
                    })), r && (0, nH.jsx)(ue, {
                        __scopeCheckbox: n
                    })]
                })
            }
        })
    });
    a6.displayName = aQ;
    var a8 = "CheckboxIndicator",
        a9 = ee.forwardRef(function(e, t) {
            var n = e.__scopeCheckbox,
                r = e.forceMount,
                i = nK(e, ["__scopeCheckbox", "forceMount"]),
                o = a2(a8, n);
            return (0, nH.jsx)(aq, {
                present: r || ut(o.checked) || !0 === o.checked,
                children: (0, nH.jsx)(iU.span, eU(eO({
                    "data-state": un(o.checked),
                    "data-disabled": o.disabled ? "" : void 0
                }, i), {
                    ref: t,
                    style: eO({
                        pointerEvents: "none"
                    }, e.style)
                }))
            })
        });
    a9.displayName = a8;
    var a7 = "CheckboxBubbleInput",
        ue = ee.forwardRef(function(e, t) {
            var n = nQ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.__scopeCheckbox,
                a = nK(r, ["__scopeCheckbox"]),
                u = eC(i, 1)[0],
                l = a2(a7, o),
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
                y = n6(u, l.setBubbleInput),
                b = aK(d),
                x = aY(s);
            ee.useEffect(function() {
                if (E) {
                    var e = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                        t = !c.current;
                    if (b !== d && e) {
                        var n = new Event("click", {
                            bubbles: t
                        });
                        E.indeterminate = ut(d), e.call(E, !ut(d) && d), E.dispatchEvent(n)
                    }
                }
            }, [E, b, d, c]);
            var _ = ee.useRef(!ut(d) && d);
            return (0, nH.jsx)(iU.input, eU(eO({
                type: "checkbox",
                "aria-hidden": !0,
                defaultChecked: null != f ? f : _.current,
                required: h,
                disabled: p,
                name: m,
                value: v,
                form: g
            }, a), {
                tabIndex: -1,
                ref: y,
                style: eU(eO({}, a.style, x), {
                    position: "absolute",
                    pointerEvents: "none",
                    opacity: 0,
                    margin: 0,
                    transform: "translateX(-100%)"
                })
            }))
        });

    function ut(e) {
        return "indeterminate" === e
    }

    function un(e) {
        return ut(e) ? "indeterminate" : e ? "checked" : "unchecked"
    }
    ue.displayName = a7;
    var ur = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-600"
        },
        ui = {
            XSmall: "",
            Small: "",
            Medium: "",
            Large: "padding-y-xxsmall"
        },
        uo = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        ua = {
            XSmall: "",
            Small: "padding-top-xxsmall",
            Medium: "padding-top-xxsmall",
            Large: "padding-top-xxsmall"
        },
        uu = function(e) {
            var t, n, r, i, o = e.label,
                a = e.className,
                u = e.isChecked,
                l = e.isDisabled,
                s = e.size,
                c = e.hint,
                d = e.placement,
                f = e.onCheckedChange,
                h = e.id,
                p = e["aria-describedby"],
                m = nK(e, ["label", "className", "isChecked", "isDisabled", "size", "hint", "placement", "onCheckedChange", "id", "aria-describedby"]),
                v = (0, ee.useContext)(aW),
                g = null != (t = null != (n = null == v ? void 0 : v.size) ? n : s) ? t : "Medium",
                E = null != (r = null != (i = null == v ? void 0 : v.placement) ? i : d) ? r : "Start",
                y = l || (null == v ? void 0 : v.isDisabled),
                b = aG(),
                x = h || b,
                _ = v && o && c ? "".concat(x, "Hint") : void 0,
                A = o && et().createElement("label", {
                    htmlFor: x,
                    className: nY("flex flex-col grow-1 gap-xsmall", !y && "cursor-pointer")
                }, et().createElement("span", {
                    className: nY(uo[g], ua[g], "content-emphasis")
                }, o), c && et().createElement("span", {
                    id: _,
                    className: nY(v ? uo[g] : "text-body-medium", "content-default")
                }, c));
            return et().createElement("div", {
                className: nY("foundation-web-checkbox flex gap-medium", y && "opacity-[0.5]", !y && "cursor-pointer", a)
            }, "End" === E && A, et().createElement("div", {
                className: nY(ui[g])
            }, et().createElement(a6, eO({
                "data-slot": "checkbox",
                className: nY(ur[g], nq, !y && "cursor-pointer", "flex items-center justify-center radius-small padding-none content-default", "data-[state=unchecked]:bg-none data-[state=unchecked]:stroke-standard data-[state=unchecked]:stroke-contrast-alpha", "data-[state=indeterminate]:bg-system-contrast data-[state=indeterminate]:stroke-none", "data-[state=checked]:bg-system-contrast data-[state=checked]:stroke-none"),
                id: x,
                checked: u,
                disabled: y,
                onCheckedChange: f,
                "aria-label": o,
                "aria-describedby": [p, _].filter(Boolean).join(" ") || void 0
            }, m), et().createElement(nZ, null), et().createElement(a9, {
                "data-slot": "checkbox-indicator",
                className: nY(ur[g], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
            }))), "Start" === E && A)
        },
        ul = "Label.Free",
        us = "Label.TimedOptionDaysTimerStartsWhenYouBuy",
        uc = function(e) {
            var t = e.translate,
                n = e.price,
                r = e.color,
                i = void 0 === r ? "" : r,
                o = e.useFreeText;
            return 0 === n && (void 0 === o || o) ? (0, nH.jsx)("span", {
                className: "text-robux text-free",
                children: t(ul)
            }) : (0, nH.jsxs)(et().Fragment, {
                children: [(0, nH.jsx)("span", {
                    className: "icon-robux".concat(i ? "-".concat(i) : "", "-16x16")
                }), (0, nH.jsx)("span", {
                    className: "text-robux text-body-medium",
                    style: {
                        marginLeft: "0.25rem"
                    },
                    children: (0, nF.formatNumber)(n)
                })]
            })
        },
        ud = function(e) {
            var t = e.translate,
                n = e.titleText,
                r = e.currentRobuxBalance;
            return (0, nH.jsxs)("div", {
                id: "rbx-unified-purchase-heading",
                className: "flex flex-row items-center justify-between",
                style: {
                    paddingRight: 42
                },
                children: [(0, nH.jsx)("span", {
                    className: "text-heading-medium",
                    children: n
                }), "number" == typeof r && (0, nH.jsx)("div", {
                    className: "flex flex-row items-center",
                    children: (0, nH.jsx)(uc, {
                        translate: t,
                        price: r,
                        color: "",
                        useFreeText: !1
                    })
                })]
            })
        },
        uf = function(e) {
            var t = e.name;
            return (0, nH.jsx)("span", {
                className: "font-bold",
                children: t
            })
        };

    function uh(e) {
        var t = e.translate,
            n = e.price,
            r = e.color,
            i = e.useFreeText;
        return 0 === n && (void 0 === i || i) ? (0, nH.jsx)("span", {
            children: t(ul)
        }) : (0, nH.jsxs)("span", {
            className: "text-no-wrap",
            children: [(0, nH.jsx)(n$, {
                name: "icon-regular-robux",
                size: "Small",
                className: "text-align-y-center margin-right-[2px]".concat("gray" === (void 0 === r ? "" : r) ? " content-muted" : "")
            }), (0, nH.jsx)("span", {
                children: (0, nF.formatNumber)(n)
            })]
        })
    }

    function up(e) {
        var t = e.translate,
            n = nK(e, ["translate"]);
        return (0, nH.jsx)(ad, {
            translate: t,
            namespaces: aS,
            useTranslate: aP,
            render: function(e) {
                return (0, nH.jsx)(uh, eU(eO({}, n), {
                    translate: e
                }))
            }
        })
    }
    var um = function(e) {
            var t = e.translate,
                n = e.thumbnail,
                r = e.assetName,
                i = e.expectedPrice,
                o = e.displayPrice,
                a = e.priceSuffix,
                u = (e.thumbnailSizePx, e.rentalOptionDays),
                l = void 0 === u ? null : u,
                s = e.discountInformation,
                c = (null == s ? void 0 : s.originalPrice) != null && s.originalPrice > i;
            return (0, nH.jsxs)("div", {
                className: "flex flex-row items-center gap-large",
                children: [(0, nH.jsxs)("div", {
                    className: "relative shrink-0 unified-modal-thumbnail-container",
                    style: {
                        maxWidth: "40vw",
                        maxHeight: "40vw"
                    },
                    children: [(0, nH.jsx)("div", {
                        className: "rounded",
                        style: {
                            width: "100%",
                            height: "100%",
                            backgroundColor: "rgba(255,255,255,0.06)"
                        }
                    }), (0, nH.jsx)("div", {
                        className: "absolute unified-modal-thumbnail",
                        style: {
                            inset: 0,
                            display: "flex",
                            alignItems: "center",
                            justifyContent: "center"
                        },
                        children: n
                    })]
                }), (0, nH.jsxs)("div", {
                    className: "min-w-0 flex flex-col gap-small",
                    children: [(0, nH.jsx)("span", {
                        className: "text-body-large break-words",
                        children: (0, nH.jsx)(uf, {
                            name: r
                        })
                    }), null != l && l > 0 && (0, nH.jsxs)("div", {
                        className: "flex flex-row items-center gap-small",
                        children: [(0, nH.jsx)(n$, {
                            name: "icon-regular-clock"
                        }), (0, nH.jsx)("span", {
                            children: t(us, {
                                days: l
                            }) || "".concat(l, " days (Timer starts when you buy)")
                        })]
                    }), function() {
                        if (c) {
                            var e;
                            return (0, nH.jsxs)("div", {
                                className: "flex flex-row items-center flex-wrap gap-x-small",
                                children: [(0, nH.jsxs)("span", {
                                    className: "flex flex-row items-center",
                                    children: [(0, nH.jsx)(up, {
                                        translate: t,
                                        price: i,
                                        color: "",
                                        useFreeText: !1
                                    }), a && (0, nH.jsx)("span", {
                                        className: "text-robux",
                                        children: a
                                    })]
                                }), (0, nH.jsxs)("span", {
                                    className: "flex flex-row items-center",
                                    style: {
                                        textDecoration: "line-through",
                                        opacity: .6
                                    },
                                    children: [(0, nH.jsx)(up, {
                                        translate: t,
                                        price: null != (e = s.originalPrice) ? e : 0,
                                        color: "",
                                        useFreeText: !1
                                    }), a && (0, nH.jsx)("span", {
                                        className: "text-robux",
                                        children: a
                                    })]
                                })]
                            })
                        }
                        return o ? (0, nH.jsx)("div", {
                            className: "flex flex-row items-center",
                            children: (0, nH.jsxs)("span", {
                                className: "text-robux",
                                children: [o, a]
                            })
                        }) : (0, nH.jsxs)("div", {
                            className: "flex flex-row items-center",
                            children: [(0, nH.jsx)(up, {
                                translate: t,
                                price: i,
                                color: "",
                                useFreeText: !1
                            }), a && (0, nH.jsx)("span", {
                                className: "text-robux",
                                children: a
                            })]
                        })
                    }()]
                })]
            })
        },
        uv = (0, ee.createContext)(null),
        ug = (0, ee.createContext)(null),
        uE = {
            XSmall: "min-height-600",
            Small: "min-height-800",
            Medium: "min-height-1000",
            Large: "min-height-1200"
        },
        uy = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-xsmall",
            Medium: "padding-y-small",
            Large: "padding-y-small"
        },
        ub = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        ux = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        u_ = (0, ee.forwardRef)(function(e, t) {
            var n = e.children,
                r = e.className,
                i = e.size,
                o = void 0 === i ? "Medium" : i,
                a = e.hasDivider,
                u = void 0 !== a && a,
                l = e.isContained,
                s = void 0 !== l && l,
                c = e.isDisabled,
                d = void 0 !== c && c,
                f = (0, ee.useMemo)(function() {
                    return {
                        size: o,
                        hasDivider: u,
                        isContained: s,
                        isDisabled: d
                    }
                }, [o, u, s, d]);
            return et().createElement(uv.Provider, {
                value: f
            }, et().createElement("div", {
                ref: t,
                className: nY("foundation-web-accordion", "flex flex-col items-start width-full", u && "[&>*:not(:last-child)]:[border-bottom:1px_solid_var(--color-stroke-default)]", r)
            }, n))
        }),
        uA = (0, ee.forwardRef)(function(e, t) {
            var n = e.children,
                r = e.className,
                i = e.isDisabled,
                o = void 0 !== i && i,
                a = e.defaultOpen,
                u = e.isOpen,
                l = e.onOpenChange,
                s = (0, ee.useContext)(uv),
                c = eC((0, ee.useState)(void 0 !== a && a), 2),
                d = c[0],
                f = c[1],
                h = null != u ? u : d,
                p = aG("fui-a-");
            if (!s) throw Error("AccordionItem must be used within Accordion");
            var m = s.isContained,
                v = s.isDisabled,
                g = (0, ee.useCallback)(function(e) {
                    o || v || (void 0 === u && f(e), null == l || l(e))
                }, [o, v, u, l]),
                E = (0, ee.useMemo)(function() {
                    return {
                        isOpen: h,
                        setOpen: g,
                        isDisabled: o,
                        triggerId: "".concat(p, "-trigger"),
                        contentId: "".concat(p, "-content")
                    }
                }, [h, g, o, p]);
            return et().createElement(ug.Provider, {
                value: E
            }, et().createElement("div", {
                ref: t,
                "data-contained": m,
                "data-state": h ? "open" : "closed",
                className: nY("foundation-web-accordion-item", "width-full", r)
            }, n))
        }),
        uC = function(e) {
            var t = e.children,
                n = e.className,
                r = (0, ee.useContext)(uv),
                i = (0, ee.useContext)(ug);
            if (!r) throw Error("AccordionItemTrigger must be used within Accordion");
            if (!i) throw Error("AccordionItemTrigger must be used within AccordionItem");
            var o = r.size,
                a = r.isContained,
                u = r.isDisabled,
                l = i.isOpen,
                s = i.setOpen,
                c = i.isDisabled,
                d = u || c;
            return et().createElement("button", {
                id: i.triggerId,
                type: "button",
                className: nY(nq, "relative flex items-center justify-between gap-small cursor-pointer content-default bg-none stroke-none width-full", uE[o], uy[o], a ? "padding-x-medium" : "padding-x-none", d && ["opacity-[0.5]", "pointer-events-none"], n),
                "aria-expanded": l,
                "aria-controls": i.contentId,
                onClick: function(e) {
                    e.preventDefault(), d || s(!l)
                }
            }, et().createElement(nZ, null), et().createElement("div", {
                className: "flex items-center min-width-0 grow-1"
            }, et().createElement("span", {
                className: nY("text-align-x-left", ub[o])
            }, t)), et().createElement("span", {
                className: nY("foundation-web-accordion-chevron shrink-0", ux[o], "icon icon-regular-chevron-large-down", "motion-safe:transition-transform duration-200"),
                style: {
                    transform: l ? "rotate(180deg)" : "rotate(0deg)"
                }
            }))
        },
        uw = function(e) {
            var t = e.children,
                n = e.className,
                r = (0, ee.useContext)(uv),
                i = (0, ee.useContext)(ug);
            if (!r) throw Error("AccordionItemContent must be used within Accordion");
            if (!i) throw Error("AccordionItemContent must be used within AccordionItem");
            var o = r.size,
                a = i.isOpen ? {} : {
                    inert: "inert"
                };
            return et().createElement("div", eU(eO({
                id: i.contentId,
                role: "region",
                "aria-labelledby": i.triggerId,
                "aria-hidden": !i.isOpen,
                "data-state": i.isOpen ? "open" : "closed",
                "data-size": o.toLowerCase()
            }, a), {
                className: nY("foundation-web-accordion-content grid clip width-full motion-safe:transition-all duration-200 ease-standard-out")
            }), et().createElement("div", {
                className: nY("foundation-web-accordion-content-inner width-full min-height-0 clip padding-top-none padding-bottom-none motion-safe:transition-transform duration-200", !i.isOpen && "pointer-events-none", n)
            }, t))
        },
        uS = "__FN_nvfToKPAOuiV__",
        uP = new RegExp("".concat(uS, "(\\d+)\\|")),
        uT = function(e, t, n, r) {
            var i = eO({}, r),
                o = {};
            null == n || n.forEach(function(e, t) {
                var n = t.toString(),
                    r = "".concat(uS).concat(n, "|"),
                    a = "".concat("__FN_END_nvfToKPAOuiV__").concat(n, "|");
                i[e.opening] = r, i[e.closing] = a, o[n] = {
                    start: r,
                    end: a,
                    render: e.render,
                    used: !1
                }
            });
            var a = e(t, i),
                u = function(e) {
                    var n = [],
                        r = uP.exec(e);
                    if (!r) return [e];
                    r.index > 0 && n.push(e.slice(0, r.index));
                    var i = r[1] && o[r[1]];
                    if (!i) return console.warn("Unexpected malformed segment", t), [];
                    i.used = !0;
                    var a = e.indexOf(i.end);
                    if (-1 === a) return console.warn("Unexpected malformed segment", t), [];
                    var l = e.slice(r.index + r[0].length, a),
                        s = i.render(u(l));
                    Array.isArray(s) ? n.push.apply(n, eS(s)) : n.push(s);
                    var c = e.slice(a + i.end.length);
                    return c.length > 0 && n.push.apply(n, eS(u(c))), n
                },
                l = u(a).filter(function(e) {
                    return "" !== e
                });
            return Object.values(o).some(function(e) {
                return !e.used
            }) ? (console.warn("Unused segments found", t), []) : l.map(function(e, t) {
                return (0, nH.jsx)(ee.Fragment, {
                    children: e
                }, t)
            })
        };

    function uR(e) {
        return !!(null == e ? void 0 : e.some(function(e) {
            return "ROBLOX_PLUS" === e.discountType || "BlackbirdSubscription" === e.discountCampaign || "RobloxPlusSubscription" === e.discountCampaign || "RobloxSubscription" === e.discountCampaign
        }))
    }
    var uN = String.fromCodePoint(57346),
        uI = RegExp("".concat(uN, "|\\\\u\\{E002\\}|\\\\uE002"), "gi"),
        uD = function(e) {
            var t = e.text,
                n = e.className,
                r = e.id;
            return (0, nH.jsx)("span", {
                id: r,
                className: nY("inline", n),
                children: function(e) {
                    if (uI.lastIndex = 0, !uI.test(e)) return [e];
                    for (var t = [], n = 0, r = RegExp(uI.source, "gi"), i = r.exec(e); i;) {
                        var o = i.index;
                        o > n && t.push(e.slice(n, o)), t.push((0, nH.jsx)("span", {
                            className: "icon-robux-16x16 inline-block align-text-bottom",
                            "aria-hidden": !0
                        }, "robux-icon-".concat(o))), n = o + i[0].length, i = r.exec(e)
                    }
                    return n < e.length && t.push(e.slice(n)), t
                }(t)
            })
        },
        uB = function(e) {
            var t = e.amount,
                n = Math.abs(t);
            return (0, nH.jsxs)(et().Fragment, {
                children: [t < 0 && (0, nH.jsx)("span", {
                    className: "text-robux",
                    children: "-"
                }), (0, nH.jsx)("span", {
                    className: "icon-robux-16x16"
                }), (0, nH.jsx)("span", {
                    className: "text-robux",
                    children: (0, nF.formatNumber)(n)
                })]
            })
        },
        uO = function(e) {
            var t = e.translate,
                n = e.normalizedDiscount,
                r = e.savingsSummary,
                i = n.savedAmount,
                o = n.originalPrice,
                a = n.totalPrice,
                u = n.discountLines,
                l = eC((0, ee.useState)(!1), 2),
                s = l[0],
                c = l[1],
                d = uR(u),
                f = null == r ? void 0 : r.trim(),
                h = [{
                    opening: "amountStart",
                    closing: "amountEnd",
                    render: function() {
                        return (0, nH.jsx)(uB, {
                            amount: i
                        })
                    }
                }],
                p = function(e) {
                    var n;
                    return uR([e]) ? e.localizedAttribution ? (0, nH.jsx)(uD, {
                        text: e.localizedAttribution
                    }) : t("Label.PlusBenefitDiscount", {
                        discountPercent: String(null != (n = e.discountPercent) ? n : 0)
                    }) : (0, nH.jsx)(uD, {
                        text: e.label
                    })
                };
            return (0, nH.jsx)(u_, {
                className: "text-body-medium padding-none stroke-default stroke-thick radius-medium",
                children: (0, nH.jsxs)(uA, {
                    isOpen: s,
                    onOpenChange: c,
                    children: [(0, nH.jsx)(uC, {
                        className: nY("!padding-medium bg-shift-100 width-full flex flex-row items-center justify-between", s && "[border-bottom-left-radius:0] [border-bottom-right-radius:0]"),
                        children: (0, nH.jsxs)("div", {
                            className: "flex flex-row items-center gap-x-small content-emphasis",
                            children: [d && !f && (0, nH.jsx)(n$, {
                                name: "icon-regular-roblox-plus",
                                size: "Medium"
                            }), (0, nH.jsx)("span", {
                                children: f ? (0, nH.jsx)(uD, {
                                    text: f
                                }) : d ? uT(t, "Description.SavingWithPlus", h, {
                                    robuxAmount: (0, nF.formatNumber)(i)
                                }) : t("Description.SavingRobux", {
                                    robuxAmount: (0, nF.formatNumber)(i)
                                })
                            })]
                        })
                    }), (0, nH.jsxs)(uw, {
                        className: "!padding-none",
                        children: [(0, nH.jsxs)("div", {
                            className: "padding-medium padding-bottom-small flex flex-col gap-y-small bg-shift-100 stroke-default stroke-thick",
                            style: {
                                borderTop: "0px",
                                borderLeft: "0px",
                                borderRight: "0px"
                            },
                            children: [(0, nH.jsxs)("div", {
                                className: "flex flex-row items-center justify-between content-default",
                                children: [(0, nH.jsx)("span", {
                                    children: t("Label.Subtotal")
                                }), (0, nH.jsx)("span", {
                                    className: "flex flex-row items-center",
                                    children: (0, nH.jsx)(uB, {
                                        amount: o
                                    })
                                })]
                            }), u.map(function(e, t) {
                                var n;
                                return (0, nH.jsxs)("div", {
                                    className: "flex flex-row items-center justify-between content-default",
                                    children: [(0, nH.jsx)("span", {
                                        children: p(e)
                                    }), (0, nH.jsx)("span", {
                                        className: "flex flex-row items-center",
                                        children: (0, nH.jsx)(uB, {
                                            amount: -e.discountAmount
                                        })
                                    })]
                                }, "".concat(null != (n = e.discountCampaign) ? n : "discount", "-").concat(t))
                            })]
                        }), (0, nH.jsxs)("div", {
                            className: "padding-medium flex flex-row items-center justify-between text-heading-small content-default bg-shift-100",
                            children: [(0, nH.jsx)("span", {
                                children: t("Label.Total")
                            }), (0, nH.jsx)("span", {
                                className: "flex flex-row items-center",
                                children: (0, nH.jsx)(uB, {
                                    amount: a
                                })
                            })]
                        })]
                    })]
                })
            })
        },
        uU = {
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
        uF = {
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
        uM = {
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
        uL = {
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
        uk = {
            Small: "height-600",
            XSmall: "height-400"
        },
        uH = {
            Small: "padding-x-small",
            XSmall: "padding-x-xsmall"
        },
        uj = {
            Small: "width-600",
            XSmall: "width-400"
        },
        uG = {
            Small: "text-label-small",
            XSmall: "text-caption-small"
        },
        uW = {
            Small: "padding-y-xsmall",
            XSmall: "padding-y-none"
        },
        uV = {
            Small: "XSmall",
            XSmall: "XSmall"
        },
        uX = {
            Pill: "radius-circle",
            Box: "radius-small"
        },
        uz = et().forwardRef(function(e, t) {
            var n = nQ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.className,
                a = r.label,
                u = r.variant,
                l = void 0 === u ? "Standard" : u,
                s = r.icon,
                c = r.iconPosition,
                d = void 0 === c ? "Leading" : c,
                f = r.size,
                h = void 0 === f ? "Small" : f,
                p = r.shape,
                m = nK(r, ["className", "label", "variant", "icon", "iconPosition", "size", "shape"]),
                v = eC(i, 1)[0],
                g = s && !a,
                E = "padding-x-xxsmall";
            s && (E = "Leading" === d ? "padding-right-xxsmall" : "padding-left-xxsmall");
            var y = s && et().createElement(n$, {
                name: s,
                size: uV[h],
                className: uM[l]
            });
            return et().createElement("div", eU(eO({
                ref: v
            }, m), {
                className: nY("foundation-web-badge flex items-center select-none gap-[var(--size-150)]", uX[void 0 === p ? "Pill" : p], uk[h], g ? [uj[h], "justify-center"] : ["width-[fit-content]", uH[h]], uU[l], uF[l], uL[l], o)
            }), "Leading" === d && y, a && et().createElement("span", {
                className: nY("text-no-wrap text-truncate-split", uG[h], uW[h], E, uF[l])
            }, a), "Trailing" === d && y)
        });
    uz.displayName = "Badge";
    var uK = RegExp("\\s*[(\\uFF08]([^)\\uFF09]*)[)\\uFF09]\\s*$", "u");

    function uY(e) {
        if (!(null == e ? void 0 : e.trim())) return null;
        var t = new Date(e);
        if (Number.isNaN(t.getTime()) || t.getTime() <= Date.now()) return null;
        var n = eD(new Date(t.getTime() - 1), {
            month: "short",
            day: "numeric",
            timeZone: "America/Los_Angeles"
        });
        return n.trim() ? n : null
    }
    var uq = function(e) {
            var t, n, r = e.expirationTimeUtc,
                i = e.translate,
                o = e.id,
                a = (t = function(e) {
                    return i("Label.EndsDate", {
                        date: e
                    }) || "Ends ".concat(e)
                }, (n = uY(r)) ? t(n) : null);
            return a ? (0, nH.jsx)(uz, {
                id: o,
                variant: "Neutral",
                size: "Small",
                icon: "icon-regular-clock",
                className: "bg-surface-0 shrink-0",
                label: a,
                "data-testid": "offer-expiration-badge"
            }) : null
        },
        uZ = ["top", "right", "bottom", "left"],
        uQ = Math.min,
        uJ = Math.max,
        u$ = Math.round,
        u0 = Math.floor,
        u1 = function(e) {
            return {
                x: e,
                y: e
            }
        },
        u2 = {
            left: "right",
            right: "left",
            bottom: "top",
            top: "bottom"
        },
        u3 = {
            start: "end",
            end: "start"
        };

    function u5(e, t) {
        return "function" == typeof e ? e(t) : e
    }

    function u4(e) {
        return e.split("-")[0]
    }

    function u6(e) {
        return e.split("-")[1]
    }

    function u8(e) {
        return "x" === e ? "y" : "x"
    }

    function u9(e) {
        return "y" === e ? "height" : "width"
    }
    var u7 = new Set(["top", "bottom"]);

    function le(e) {
        return u7.has(u4(e)) ? "y" : "x"
    }

    function lt(e) {
        return e.replace(/start|end/g, function(e) {
            return u3[e]
        })
    }
    var ln = ["left", "right"],
        lr = ["right", "left"],
        li = ["top", "bottom"],
        lo = ["bottom", "top"];

    function la(e) {
        return e.replace(/left|right|bottom|top/g, function(e) {
            return u2[e]
        })
    }

    function lu(e) {
        return "number" != typeof e ? eO({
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

    function ll(e) {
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

    function ls(e, t, n) {
        var r, i = e.reference,
            o = e.floating,
            a = le(t),
            u = u8(le(t)),
            l = u9(u),
            s = u4(t),
            c = "y" === a,
            d = i.x + i.width / 2 - o.width / 2,
            f = i.y + i.height / 2 - o.height / 2,
            h = i[l] / 2 - o[l] / 2;
        switch (s) {
            case "top":
                r = {
                    x: d,
                    y: i.y - o.height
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
                    x: i.x - o.width,
                    y: f
                };
                break;
            default:
                r = {
                    x: i.x,
                    y: i.y
                }
        }
        switch (u6(t)) {
            case "start":
                r[u] -= h * (n && c ? -1 : 1);
                break;
            case "end":
                r[u] += h * (n && c ? -1 : 1)
        }
        return r
    }

    function lc(e, t) {
        return es(function() {
            var n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R, N, I, D;
            return em(this, function(B) {
                switch (B.label) {
                    case 0:
                        return void 0 === t && (t = {}), r = e.x, i = e.y, o = e.platform, a = e.rects, u = e.elements, l = e.strategy, d = void 0 === (c = (s = u5(t, e)).boundary) ? "clippingAncestors" : c, h = void 0 === (f = s.rootBoundary) ? "viewport" : f, m = void 0 === (p = s.elementContext) ? "floating" : p, g = void 0 !== (v = s.altBoundary) && v, y = lu(void 0 === (E = s.padding) ? 0 : E), b = "floating" === m ? "reference" : "floating", x = u[g ? b : m], A = o.getClippingRect, C = {}, [4, null == o.isElement ? void 0 : o.isElement(x)];
                    case 1:
                        if (!(null == (n = B.sent()) || n)) return [3, 2];
                        return w = x, [3, 5];
                    case 2:
                        if (S = x.contextElement) return [3, 4];
                        return [4, null == o.getDocumentElement ? void 0 : o.getDocumentElement(u.floating)];
                    case 3:
                        S = B.sent(), B.label = 4;
                    case 4:
                        w = S, B.label = 5;
                    case 5:
                        return [4, A.apply(o, [(C.element = w, C.boundary = d, C.rootBoundary = h, C.strategy = l, C)])];
                    case 6:
                        return _ = ll.apply(void 0, [B.sent()]), P = "floating" === m ? {
                            x: r,
                            y: i,
                            width: a.floating.width,
                            height: a.floating.height
                        } : a.reference, [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(u.floating)];
                    case 7:
                        return T = B.sent(), [4, null == o.isElement ? void 0 : o.isElement(T)];
                    case 8:
                        if (!B.sent()) return [3, 10];
                        return [4, null == o.getScale ? void 0 : o.getScale(T)];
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
                        if (R = N, !o.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                        return [4, o.convertOffsetParentRelativeRectToViewportRelativeRect({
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
                        return I = ll.apply(void 0, [D]), [2, {
                            top: (_.top - I.top + y.top) / R.y,
                            bottom: (I.bottom - _.bottom + y.bottom) / R.y,
                            left: (_.left - I.left + y.left) / R.x,
                            right: (I.right - _.right + y.right) / R.x
                        }]
                }
            })
        })()
    }

    function ld(e, t) {
        return {
            top: e.top - t.height,
            right: e.right - t.width,
            bottom: e.bottom - t.height,
            left: e.left - t.width
        }
    }

    function lf(e) {
        return uZ.some(function(t) {
            return e[t] >= 0
        })
    }
    var lh = new Set(["left", "top"]);

    function lp() {
        return "u" > typeof window
    }

    function lm(e) {
        return lE(e) ? (e.nodeName || "").toLowerCase() : "#document"
    }

    function lv(e) {
        var t;
        return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
    }

    function lg(e) {
        var t;
        return null == (t = (lE(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
    }

    function lE(e) {
        return !!lp() && (ec(e, Node) || ec(e, lv(e).Node))
    }

    function ly(e) {
        return !!lp() && (ec(e, Element) || ec(e, lv(e).Element))
    }

    function lb(e) {
        return !!lp() && (ec(e, HTMLElement) || ec(e, lv(e).HTMLElement))
    }

    function lx(e) {
        return !(!lp() || "u" < typeof ShadowRoot) && (ec(e, ShadowRoot) || ec(e, lv(e).ShadowRoot))
    }
    var l_ = new Set(["inline", "contents"]);

    function lA(e) {
        var t = lO(e),
            n = t.overflow,
            r = t.overflowX,
            i = t.overflowY,
            o = t.display;
        return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !l_.has(o)
    }
    var lC = new Set(["table", "td", "th"]),
        lw = [":popover-open", ":modal"];

    function lS(e) {
        return lw.some(function(t) {
            try {
                return e.matches(t)
            } catch (e) {
                return !1
            }
        })
    }
    var lP = ["transform", "translate", "scale", "rotate", "perspective"],
        lT = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
        lR = ["paint", "layout", "strict", "content"];

    function lN(e) {
        var t = lI(),
            n = ly(e) ? lO(e) : e;
        return lP.some(function(e) {
            return !!n[e] && "none" !== n[e]
        }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || lT.some(function(e) {
            return (n.willChange || "").includes(e)
        }) || lR.some(function(e) {
            return (n.contain || "").includes(e)
        })
    }

    function lI() {
        return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
    }
    var lD = new Set(["html", "body", "#document"]);

    function lB(e) {
        return lD.has(lm(e))
    }

    function lO(e) {
        return lv(e).getComputedStyle(e)
    }

    function lU(e) {
        return ly(e) ? {
            scrollLeft: e.scrollLeft,
            scrollTop: e.scrollTop
        } : {
            scrollLeft: e.scrollX,
            scrollTop: e.scrollY
        }
    }

    function lF(e) {
        if ("html" === lm(e)) return e;
        var t = e.assignedSlot || e.parentNode || lx(e) && e.host || lg(e);
        return lx(t) ? t.host : t
    }

    function lM(e, t, n) {
        void 0 === t && (t = []), void 0 === n && (n = !0);
        var r, i = function e(t) {
                var n = lF(t);
                return lB(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : lb(n) && lA(n) ? n : e(n)
            }(e),
            o = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
            a = lv(i);
        if (o) {
            var u = lL(a);
            return t.concat(a, a.visualViewport || [], lA(i) ? i : [], u && n ? lM(u) : [])
        }
        return t.concat(i, lM(i, [], n))
    }

    function lL(e) {
        return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
    }

    function lk(e) {
        var t = lO(e),
            n = parseFloat(t.width) || 0,
            r = parseFloat(t.height) || 0,
            i = lb(e),
            o = i ? e.offsetWidth : n,
            a = i ? e.offsetHeight : r,
            u = u$(n) !== o || u$(r) !== a;
        return u && (n = o, r = a), {
            width: n,
            height: r,
            $: u
        }
    }

    function lH(e) {
        return ly(e) ? e : e.contextElement
    }

    function lj(e) {
        var t = lH(e);
        if (!lb(t)) return u1(1);
        var n = t.getBoundingClientRect(),
            r = lk(t),
            i = r.width,
            o = r.height,
            a = r.$,
            u = (a ? u$(n.width) : n.width) / i,
            l = (a ? u$(n.height) : n.height) / o;
        return u && Number.isFinite(u) || (u = 1), l && Number.isFinite(l) || (l = 1), {
            x: u,
            y: l
        }
    }
    var lG = u1(0);

    function lW(e) {
        var t = lv(e);
        return lI() && t.visualViewport ? {
            x: t.visualViewport.offsetLeft,
            y: t.visualViewport.offsetTop
        } : lG
    }

    function lV(e, t, n, r) {
        void 0 === t && (t = !1), void 0 === n && (n = !1);
        var i, o = e.getBoundingClientRect(),
            a = lH(e),
            u = u1(1);
        t && (r ? ly(r) && (u = lj(r)) : u = lj(e));
        var l = (void 0 === (i = n) && (i = !1), r && (!i || r === lv(a)) && i) ? lW(a) : u1(0),
            s = (o.left + l.x) / u.x,
            c = (o.top + l.y) / u.y,
            d = o.width / u.x,
            f = o.height / u.y;
        if (a)
            for (var h = lv(a), p = r && ly(r) ? lv(r) : r, m = h, v = lL(m); v && r && p !== m;) {
                var g = lj(v),
                    E = v.getBoundingClientRect(),
                    y = lO(v),
                    b = E.left + (v.clientLeft + parseFloat(y.paddingLeft)) * g.x,
                    x = E.top + (v.clientTop + parseFloat(y.paddingTop)) * g.y;
                s *= g.x, c *= g.y, d *= g.x, f *= g.y, s += b, c += x, v = lL(m = lv(v))
            }
        return ll({
            width: d,
            height: f,
            x: s,
            y: c
        })
    }

    function lX(e, t) {
        var n = lU(e).scrollLeft;
        return t ? t.left + n : lV(lg(e)).left + n
    }

    function lz(e, t) {
        var n = e.getBoundingClientRect();
        return {
            x: n.left + t.scrollLeft - lX(e, n),
            y: n.top + t.scrollTop
        }
    }
    var lK = new Set(["absolute", "fixed"]);

    function lY(e, t, n) {
        if ("viewport" === t) r = function(e, t) {
            var n = lv(e),
                r = lg(e),
                i = n.visualViewport,
                o = r.clientWidth,
                a = r.clientHeight,
                u = 0,
                l = 0;
            if (i) {
                o = i.width, a = i.height;
                var s = lI();
                (!s || s && "fixed" === t) && (u = i.offsetLeft, l = i.offsetTop)
            }
            var c = lX(r);
            if (c <= 0) {
                var d = r.ownerDocument,
                    f = d.body,
                    h = getComputedStyle(f),
                    p = "CSS1Compat" === d.compatMode && parseFloat(h.marginLeft) + parseFloat(h.marginRight) || 0,
                    m = Math.abs(r.clientWidth - f.clientWidth - p);
                m <= 25 && (o -= m)
            } else c <= 25 && (o += c);
            return {
                width: o,
                height: a,
                x: u,
                y: l
            }
        }(e, n);
        else if ("document" === t) i = lg(e), o = lg(i), a = lU(i), u = i.ownerDocument.body, l = uJ(o.scrollWidth, o.clientWidth, u.scrollWidth, u.clientWidth), s = uJ(o.scrollHeight, o.clientHeight, u.scrollHeight, u.clientHeight), c = -a.scrollLeft + lX(i), d = -a.scrollTop, "rtl" === lO(u).direction && (c += uJ(o.clientWidth, u.clientWidth) - l), r = {
            width: l,
            height: s,
            x: c,
            y: d
        };
        else if (ly(t)) h = (f = lV(t, !0, "fixed" === n)).top + t.clientTop, p = f.left + t.clientLeft, m = lb(t) ? lj(t) : u1(1), r = {
            width: t.clientWidth * m.x,
            height: t.clientHeight * m.y,
            x: p * m.x,
            y: h * m.y
        };
        else {
            var r, i, o, a, u, l, s, c, d, f, h, p, m, v = lW(e);
            r = {
                x: t.x - v.x,
                y: t.y - v.y,
                width: t.width,
                height: t.height
            }
        }
        return ll(r)
    }

    function lq(e, t, n) {
        var r = lb(t),
            i = lg(t),
            o = "fixed" === n,
            a = lV(e, !0, o, t),
            u = {
                scrollLeft: 0,
                scrollTop: 0
            },
            l = u1(0);
        if (r || !r && !o)
            if (("body" !== lm(t) || lA(i)) && (u = lU(t)), r) {
                var s = lV(t, !0, o, t);
                l.x = s.x + t.clientLeft, l.y = s.y + t.clientTop
            } else i && (l.x = lX(i));
        o && !r && i && (l.x = lX(i));
        var c = !i || r || o ? u1(0) : lz(i, u);
        return {
            x: a.left + u.scrollLeft - l.x - c.x,
            y: a.top + u.scrollTop - l.y - c.y,
            width: a.width,
            height: a.height
        }
    }

    function lZ(e) {
        return "static" === lO(e).position
    }

    function lQ(e, t) {
        if (!lb(e) || "fixed" === lO(e).position) return null;
        if (t) return t(e);
        var n = e.offsetParent;
        return lg(e) === n && (n = n.ownerDocument.body), n
    }

    function lJ(e, t) {
        var n, r = lv(e);
        if (lS(e)) return r;
        if (!lb(e)) {
            for (var i = lF(e); i && !lB(i);) {
                if (ly(i) && !lZ(i)) return i;
                i = lF(i)
            }
            return r
        }
        for (var o = lQ(e, t); o && (n = o, lC.has(lm(n))) && lZ(o);) o = lQ(o, t);
        return o && lB(o) && lZ(o) && !lN(o) ? r : o || function(e) {
            for (var t = lF(e); lb(t) && !lB(t);) {
                if (lN(t)) return t;
                if (lS(t)) break;
                t = lF(t)
            }
            return null
        }(e) || r
    }
    var l$ = {
        convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
            var t = e.elements,
                n = e.rect,
                r = e.offsetParent,
                i = "fixed" === e.strategy,
                o = lg(r),
                a = !!t && lS(t.floating);
            if (r === o || a && i) return n;
            var u = {
                    scrollLeft: 0,
                    scrollTop: 0
                },
                l = u1(1),
                s = u1(0),
                c = lb(r);
            if ((c || !c && !i) && (("body" !== lm(r) || lA(o)) && (u = lU(r)), lb(r))) {
                var d = lV(r);
                l = lj(r), s.x = d.x + r.clientLeft, s.y = d.y + r.clientTop
            }
            var f = !o || c || i ? u1(0) : lz(o, u);
            return {
                width: n.width * l.x,
                height: n.height * l.y,
                x: n.x * l.x - u.scrollLeft * l.x + s.x + f.x,
                y: n.y * l.y - u.scrollTop * l.y + s.y + f.y
            }
        },
        getDocumentElement: lg,
        getClippingRect: function(e) {
            var t = e.element,
                n = e.boundary,
                r = e.rootBoundary,
                i = e.strategy,
                o = eS("clippingAncestors" === n ? lS(t) ? [] : function(e, t) {
                    var n = t.get(e);
                    if (n) return n;
                    for (var r = lM(e, [], !1).filter(function(e) {
                            return ly(e) && "body" !== lm(e)
                        }), i = null, o = "fixed" === lO(e).position, a = o ? lF(e) : e; ly(a) && !lB(a);) {
                        var u = lO(a),
                            l = lN(a);
                        l || "fixed" !== u.position || (i = null), (o ? !l && !i : !l && "static" === u.position && !!i && lK.has(i.position) || lA(a) && !l && function e(t, n) {
                            var r = lF(t);
                            return !(r === n || !ly(r) || lB(r)) && ("fixed" === lO(r).position || e(r, n))
                        }(e, a)) ? r = r.filter(function(e) {
                            return e !== a
                        }) : i = u, a = lF(a)
                    }
                    return t.set(e, r), r
                }(t, this._c) : [].concat(n)).concat([r]),
                a = o[0],
                u = o.reduce(function(e, n) {
                    var r = lY(t, n, i);
                    return e.top = uJ(r.top, e.top), e.right = uQ(r.right, e.right), e.bottom = uQ(r.bottom, e.bottom), e.left = uJ(r.left, e.left), e
                }, lY(t, a, i));
            return {
                width: u.right - u.left,
                height: u.bottom - u.top,
                x: u.left,
                y: u.top
            }
        },
        getOffsetParent: lJ,
        getElementRects: function(e) {
            return es(function() {
                var t, n, r, i;
                return em(this, function(o) {
                    switch (o.label) {
                        case 0:
                            return t = this.getOffsetParent || lJ, [4, (0, this.getDimensions)(e.floating)];
                        case 1:
                            return n = o.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                        case 2:
                            return [2, (r.reference = lq.apply(void 0, i.concat([o.sent(), e.strategy])), r.floating = {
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
            var t = lk(e);
            return {
                width: t.width,
                height: t.height
            }
        },
        getScale: lj,
        isElement: ly,
        isRTL: function(e) {
            return "rtl" === lO(e).direction
        }
    };

    function l0(e, t) {
        return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
    }

    function l1(e, t, n, r) {
        void 0 === r && (r = {});
        var i, o = r.ancestorScroll,
            a = void 0 === o || o,
            u = r.ancestorResize,
            l = void 0 === u || u,
            s = r.elementResize,
            c = void 0 === s ? "function" == typeof ResizeObserver : s,
            d = r.layoutShift,
            f = void 0 === d ? "function" == typeof IntersectionObserver : d,
            h = r.animationFrame,
            p = void 0 !== h && h,
            m = lH(e),
            v = a || l ? eS(m ? lM(m) : []).concat(eS(lM(t))) : [];
        v.forEach(function(e) {
            a && e.addEventListener("scroll", n, {
                passive: !0
            }), l && e.addEventListener("resize", n)
        });
        var g = m && f ? function(e, t) {
                var n, r = null,
                    i = lg(e);

                function o() {
                    var e;
                    clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                }
                return ! function a(u, l) {
                    void 0 === u && (u = !1), void 0 === l && (l = 1), o();
                    var s = e.getBoundingClientRect(),
                        c = s.left,
                        d = s.top,
                        f = s.width,
                        h = s.height;
                    if (u || t(), f && h) {
                        var p = {
                                rootMargin: -u0(d) + "px " + -u0(i.clientWidth - (c + f)) + "px " + -u0(i.clientHeight - (d + h)) + "px " + -u0(c) + "px",
                                threshold: uJ(0, uQ(1, l)) || 1
                            },
                            m = !0;
                        try {
                            r = new IntersectionObserver(v, eU(eO({}, p), {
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
                            if (!m) return a();
                            r ? a(!1, r) : n = setTimeout(function() {
                                a(!1, 1e-7)
                            }, 1e3)
                        }
                        1 !== r || l0(s, e.getBoundingClientRect()) || a(), m = !1
                    }
                }(!0), o
            }(m, n) : null,
            E = -1,
            y = null;
        c && (y = new ResizeObserver(function(e) {
            var r = eC(e, 1)[0];
            r && r.target === m && y && (y.unobserve(t), cancelAnimationFrame(E), E = requestAnimationFrame(function() {
                var e;
                null == (e = y) || e.observe(t)
            })), n()
        }), m && !p && y.observe(m), y.observe(t));
        var b = p ? lV(e) : null;
        return p && function t() {
                var r = lV(e);
                b && !l0(b, r) && n(), b = r, i = requestAnimationFrame(t)
            }(), n(),
            function() {
                var e;
                v.forEach(function(e) {
                    a && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                }), null == g || g(), null == (e = y) || e.disconnect(), y = null, p && cancelAnimationFrame(i)
            }
    }
    var l2 = function(e) {
            return {
                name: "arrow",
                options: e,
                fn: function(t) {
                    return es(function() {
                        var n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R, N, I, D, B, O, U, F, M, L;
                        return em(this, function(k) {
                            switch (k.label) {
                                case 0:
                                    if (n = t.x, r = t.y, i = t.placement, o = t.rects, a = t.platform, u = t.elements, l = t.middlewareData, c = (s = u5(e, t) || {}).element, f = void 0 === (d = s.padding) ? 0 : d, null == c) return [2, {}];
                                    return h = lu(f), p = {
                                        x: n,
                                        y: r
                                    }, v = u9(m = u8(le(i))), [4, a.getDimensions(c)];
                                case 1:
                                    return g = k.sent(), y = (E = "y" === m) ? "top" : "left", b = E ? "bottom" : "right", x = E ? "clientHeight" : "clientWidth", _ = o.reference[v] + o.reference[m] - p[m] - o.floating[v], A = p[m] - o.reference[m], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(c)];
                                case 2:
                                    if (S = !(w = (C = k.sent()) ? C[x] : 0)) return [3, 4];
                                    return [4, null == a.isElement ? void 0 : a.isElement(C)];
                                case 3:
                                    S = !k.sent(), k.label = 4;
                                case 4:
                                    return S && (w = u.floating[x] || o.floating[v]), P = _ / 2 - A / 2, T = w / 2 - g[v] / 2 - 1, R = uQ(h[y], T), N = uQ(h[b], T), I = R, D = w - g[v] - N, O = uJ(I, uQ(B = w / 2 - g[v] / 2 + P, D)), F = (U = !l.arrow && null != u6(i) && B !== O && o.reference[v] / 2 - (B < I ? R : N) - g[v] / 2 < 0) ? B < I ? B - I : B - D : 0, [2, (ep(L = {}, m, p[m] + F), ep(L, "data", eO((ep(M = {}, m, O), ep(M, "centerOffset", B - O - F), M), U && {
                                        alignmentOffset: F
                                    })), ep(L, "reset", U), L)]
                            }
                        })
                    })()
                }
            }
        },
        l3 = function(e, t, n) {
            var r, i = new Map,
                o = eO({
                    platform: l$
                }, n),
                a = eU(eO({}, o.platform), {
                    _c: i
                });
            return r = eU(eO({}, o), {
                platform: a
            }), es(function() {
                var n, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T;
                return em(this, function(R) {
                    switch (R.label) {
                        case 0:
                            return i = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (o = r.strategy) ? "absolute" : o, l = void 0 === (u = r.middleware) ? [] : u, s = r.platform, c = l.filter(Boolean), [4, null == s.isRTL ? void 0 : s.isRTL(t)];
                        case 1:
                            return d = R.sent(), [4, s.getElementRects({
                                reference: e,
                                floating: t,
                                strategy: a
                            })];
                        case 2:
                            p = (h = ls(f = R.sent(), i, d)).x, m = h.y, v = i, g = {}, E = 0, y = 0, R.label = 3;
                        case 3:
                            if (!(y < c.length)) return [3, 11];
                            return x = (b = c[y]).name, [4, (0, b.fn)({
                                x: p,
                                y: m,
                                initialPlacement: i,
                                placement: v,
                                strategy: a,
                                middlewareData: g,
                                rects: f,
                                platform: s,
                                elements: {
                                    reference: e,
                                    floating: t
                                }
                            })];
                        case 4:
                            if (A = (_ = R.sent()).x, C = _.y, w = _.data, S = _.reset, p = null != A ? A : p, m = null != C ? C : m, g = eU(eO({}, g), ep({}, x, eO({}, g[x], w))), !(S && E <= 50)) return [3, 10];
                            if (E++, (void 0 === S ? "undefined" : te(S)) !== "object") return [3, 9];
                            if (S.placement && (v = S.placement), !S.rects) return [3, 8];
                            if (!0 !== S.rects) return [3, 6];
                            return [4, s.getElementRects({
                                reference: e,
                                floating: t,
                                strategy: a
                            })];
                        case 5:
                            return P = R.sent(), [3, 7];
                        case 6:
                            P = S.rects, R.label = 7;
                        case 7:
                            f = P, R.label = 8;
                        case 8:
                            p = (T = ls(f, v, d)).x, m = T.y, R.label = 9;
                        case 9:
                            y = -1, R.label = 10;
                        case 10:
                            return y++, [3, 3];
                        case 11:
                            return [2, {
                                x: p,
                                y: m,
                                placement: v,
                                strategy: a,
                                middlewareData: g
                            }]
                    }
                })
            })()
        },
        l5 = "u" > typeof document ? ee.useLayoutEffect : function() {};

    function l4(e, t) {
        if (e === t) return !0;
        if ((void 0 === e ? "undefined" : te(e)) !== (void 0 === t ? "undefined" : te(t))) return !1;
        if ("function" == typeof e && e.toString() === t.toString()) return !0;
        if (e && t && (void 0 === e ? "undefined" : te(e)) === "object") {
            if (Array.isArray(e)) {
                if ((n = e.length) !== t.length) return !1;
                for (r = n; 0 != r--;)
                    if (!l4(e[r], t[r])) return !1;
                return !0
            }
            if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
            for (r = n; 0 != r--;)
                if (!({}).hasOwnProperty.call(t, i[r])) return !1;
            for (r = n; 0 != r--;) {
                var n, r, i, o = i[r];
                if (("_owner" !== o || !e.$$typeof) && !l4(e[o], t[o])) return !1
            }
            return !0
        }
        return e != e && t != t
    }

    function l6(e) {
        return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
    }

    function l8(e, t) {
        var n = l6(e);
        return Math.round(t * n) / n
    }

    function l9(e) {
        var t = ee.useRef(e);
        return l5(function() {
            t.current = e
        }), t
    }

    function l7(e) {
        void 0 === e && (e = {});
        var t = e.placement,
            n = void 0 === t ? "bottom" : t,
            r = e.strategy,
            i = void 0 === r ? "absolute" : r,
            o = e.middleware,
            a = void 0 === o ? [] : o,
            u = e.platform,
            l = e.elements,
            s = void 0 === l ? {} : l,
            c = s.reference,
            d = s.floating,
            f = e.transform,
            h = void 0 === f || f,
            p = e.whileElementsMounted,
            m = e.open,
            v = eC(ee.useState({
                x: 0,
                y: 0,
                strategy: i,
                placement: n,
                middlewareData: {},
                isPositioned: !1
            }), 2),
            g = v[0],
            E = v[1],
            y = eC(ee.useState(a), 2),
            b = y[0],
            x = y[1];
        l4(b, a) || x(a);
        var _ = eC(ee.useState(null), 2),
            A = _[0],
            C = _[1],
            w = eC(ee.useState(null), 2),
            S = w[0],
            P = w[1],
            T = ee.useCallback(function(e) {
                e !== D.current && (D.current = e, C(e))
            }, []),
            R = ee.useCallback(function(e) {
                e !== B.current && (B.current = e, P(e))
            }, []),
            N = c || A,
            I = d || S,
            D = ee.useRef(null),
            B = ee.useRef(null),
            O = ee.useRef(g),
            U = null != p,
            F = l9(p),
            M = l9(u),
            L = l9(m),
            k = ee.useCallback(function() {
                if (D.current && B.current) {
                    var e = {
                        placement: n,
                        strategy: i,
                        middleware: b
                    };
                    M.current && (e.platform = M.current), l3(D.current, B.current, e).then(function(e) {
                        var t = eU(eO({}, e), {
                            isPositioned: !1 !== L.current
                        });
                        H.current && !l4(O.current, t) && (O.current = t, en.flushSync(function() {
                            E(t)
                        }))
                    })
                }
            }, [b, n, i, M, L]);
        l5(function() {
            !1 === m && O.current.isPositioned && (O.current.isPositioned = !1, E(function(e) {
                return eU(eO({}, e), {
                    isPositioned: !1
                })
            }))
        }, [m]);
        var H = ee.useRef(!1);
        l5(function() {
            return H.current = !0,
                function() {
                    H.current = !1
                }
        }, []), l5(function() {
            if (N && (D.current = N), I && (B.current = I), N && I) {
                if (F.current) return F.current(N, I, k);
                k()
            }
        }, [N, I, k, F, U]);
        var j = ee.useMemo(function() {
                return {
                    reference: D,
                    floating: B,
                    setReference: T,
                    setFloating: R
                }
            }, [T, R]),
            G = ee.useMemo(function() {
                return {
                    reference: N,
                    floating: I
                }
            }, [N, I]),
            W = ee.useMemo(function() {
                var e = {
                    position: i,
                    left: 0,
                    top: 0
                };
                if (!G.floating) return e;
                var t = l8(G.floating, g.x),
                    n = l8(G.floating, g.y);
                return h ? eO(eU(eO({}, e), {
                    transform: "translate(" + t + "px, " + n + "px)"
                }), l6(G.floating) >= 1.5 && {
                    willChange: "transform"
                }) : {
                    position: i,
                    left: t,
                    top: n
                }
            }, [i, h, G.floating, g.x, g.y]);
        return ee.useMemo(function() {
            return eU(eO({}, g), {
                update: k,
                refs: j,
                elements: G,
                floatingStyles: W
            })
        }, [g, k, j, G, W])
    }
    var se = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = 0), {
                name: "offset",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l;
                        return em(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    var c;
                                    return i = e.x, o = e.y, a = e.placement, u = e.middlewareData, [4, (c = n, es(function() {
                                        var t, n, r, i, o, a, u, l, s, d, f, h, p, m;
                                        return em(this, function(v) {
                                            switch (v.label) {
                                                case 0:
                                                    return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                case 1:
                                                    return i = v.sent(), o = u4(t), a = u6(t), u = "y" === le(t), l = lh.has(o) ? -1 : 1, s = i && u ? -1 : 1, h = (f = "number" == typeof(d = u5(c, e)) ? {
                                                        mainAxis: d,
                                                        crossAxis: 0,
                                                        alignmentAxis: null
                                                    } : {
                                                        mainAxis: d.mainAxis || 0,
                                                        crossAxis: d.crossAxis || 0,
                                                        alignmentAxis: d.alignmentAxis
                                                    }).mainAxis, p = f.crossAxis, m = f.alignmentAxis, a && "number" == typeof m && (p = "end" === a ? -1 * m : m), [2, u ? {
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
                                    if (l = s.sent(), a === (null == (t = u.offset) ? void 0 : t.placement) && null != (r = u.arrow) && r.alignmentOffset) return [2, {}];
                                    return [2, {
                                        x: i + l.x,
                                        y: o + l.y,
                                        data: eU(eO({}, l), {
                                            placement: a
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
        st = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "shift",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R;
                        return em(this, function(N) {
                            switch (N.label) {
                                case 0:
                                    return t = e.x, r = e.y, i = e.placement, u = void 0 === (a = (o = u5(n, e)).mainAxis) || a, s = void 0 !== (l = o.crossAxis) && l, d = void 0 === (c = o.limiter) ? {
                                        fn: function(e) {
                                            return {
                                                x: e.x,
                                                y: e.y
                                            }
                                        }
                                    } : c, f = nK(o, ["mainAxis", "crossAxis", "limiter"]), h = {
                                        x: t,
                                        y: r
                                    }, [4, lc(e, f)];
                                case 1:
                                    return p = N.sent(), g = h[v = u8(m = le(u4(i)))], E = h[m], u && (y = "y" === v ? "top" : "left", b = "y" === v ? "bottom" : "right", x = g + p[y], _ = g - p[b], g = uJ(x, uQ(g, _))), s && (A = "y" === m ? "top" : "left", C = "y" === m ? "bottom" : "right", w = E + p[A], S = E - p[C], E = uJ(w, uQ(E, S))), T = d.fn(eU(eO({}, e), (ep(P = {}, v, g), ep(P, m, E), P))), [2, eU(eO({}, T), {
                                        data: {
                                            x: T.x - t,
                                            y: T.y - r,
                                            enabled: (ep(R = {}, v, u), ep(R, m, s), R)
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
        sn = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                options: n,
                fn: function(e) {
                    var t, r = e.x,
                        i = e.y,
                        o = e.placement,
                        a = e.rects,
                        u = e.middlewareData,
                        l = u5(n, e),
                        s = l.offset,
                        c = l.mainAxis,
                        d = l.crossAxis,
                        f = {
                            x: r,
                            y: i
                        },
                        h = le(o),
                        p = u8(h),
                        m = f[p],
                        v = f[h],
                        g = u5(void 0 === s ? 0 : s, e),
                        E = "number" == typeof g ? {
                            mainAxis: g,
                            crossAxis: 0
                        } : eO({
                            mainAxis: 0,
                            crossAxis: 0
                        }, g);
                    if (void 0 === c || c) {
                        var y = "y" === p ? "height" : "width",
                            b = a.reference[p] - a.floating[y] + E.mainAxis,
                            x = a.reference[p] + a.reference[y] - E.mainAxis;
                        m < b ? m = b : m > x && (m = x)
                    }
                    if (void 0 === d || d) {
                        var _, A, C = "y" === p ? "width" : "height",
                            w = lh.has(u4(o)),
                            S = a.reference[h] - a.floating[C] + (w && (null == (_ = u.offset) ? void 0 : _[h]) || 0) + (w ? 0 : E.crossAxis),
                            P = a.reference[h] + a.reference[C] + (w ? 0 : (null == (A = u.offset) ? void 0 : A[h]) || 0) - (w ? E.crossAxis : 0);
                        v < S ? v = S : v > P && (v = P)
                    }
                    return ep(t = {}, p, m), ep(t, h, v), t
                }
            })), {
                options: [e, t]
            })
        },
        sr = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "flip",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R, N, I, D, B, O, U, F, M, L, k, H, j;
                        return em(this, function(G) {
                            var W, V, X, z, K, Y, q, Z, Q, J, $, ee, et, en, er;
                            switch (G.label) {
                                case 0:
                                    if (i = e.placement, o = e.middlewareData, a = e.rects, u = e.initialPlacement, l = e.platform, s = e.elements, f = void 0 === (d = (c = u5(n, e)).mainAxis) || d, p = void 0 === (h = c.crossAxis) || h, m = c.fallbackPlacements, g = void 0 === (v = c.fallbackStrategy) ? "bestFit" : v, y = void 0 === (E = c.fallbackAxisSideDirection) ? "none" : E, x = void 0 === (b = c.flipAlignment) || b, _ = nK(c, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = o.arrow) && t.alignmentOffset) return [2, {}];
                                    return A = u4(i), C = le(u), w = u4(u) === u, [4, null == l.isRTL ? void 0 : l.isRTL(s.floating)];
                                case 1:
                                    return S = G.sent(), P = m || (w || !x ? [la(u)] : (V = la(W = u), [lt(W), V, lt(V)])), T = "none" !== y, !m && T && (R = P).push.apply(R, eS((X = u, z = x, K = y, Y = S, q = u6(X), Z = function(e, t, n) {
                                        switch (e) {
                                            case "top":
                                            case "bottom":
                                                if (n) return t ? lr : ln;
                                                return t ? ln : lr;
                                            case "left":
                                            case "right":
                                                return t ? li : lo;
                                            default:
                                                return []
                                        }
                                    }(u4(X), "start" === K, Y), q && (Z = Z.map(function(e) {
                                        return e + "-" + q
                                    }), z && (Z = Z.concat(Z.map(lt)))), Z))), N = [u].concat(eS(P)), [4, lc(e, _)];
                                case 2:
                                    if (I = G.sent(), D = [], B = (null == (r = o.flip) ? void 0 : r.overflows) || [], f && D.push(I[A]), p && (Q = i, J = a, void 0 === ($ = S) && ($ = !1), ee = u6(Q), en = u9(et = u8(le(Q))), er = "x" === et ? ee === ($ ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", J.reference[en] > J.floating[en] && (er = la(er)), O = [er, la(er)], D.push(I[O[0]], I[O[1]])), B = eS(B).concat([{
                                            placement: i,
                                            overflows: D
                                        }]), !D.every(function(e) {
                                            return e <= 0
                                        })) {
                                        if ((L = N[M = ((null == (U = o.flip) ? void 0 : U.index) || 0) + 1]) && ("alignment" !== p || C === le(L) || B.every(function(e) {
                                                return le(e.placement) !== C || e.overflows[0] > 0
                                            }))) return [2, {
                                            data: {
                                                index: M,
                                                overflows: B
                                            },
                                            reset: {
                                                placement: L
                                            }
                                        }];
                                        if (!(k = null == (F = B.filter(function(e) {
                                                return e.overflows[0] <= 0
                                            }).sort(function(e, t) {
                                                return e.overflows[1] - t.overflows[1]
                                            })[0]) ? void 0 : F.placement)) switch (g) {
                                            case "bestFit":
                                                (j = null == (H = B.filter(function(e) {
                                                    if (T) {
                                                        var t = le(e.placement);
                                                        return t === C || "y" === t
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
        si = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "size",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R, N, I;
                        return em(this, function(D) {
                            switch (D.label) {
                                case 0:
                                    return i = e.placement, o = e.rects, a = e.platform, u = e.elements, c = void 0 === (s = (l = u5(n, e)).apply) ? function() {} : s, [4, lc(e, nK(l, ["apply"]))];
                                case 1:
                                    if (d = D.sent(), f = u4(i), h = u6(i), p = "y" === le(i), v = (m = o.floating).width, g = m.height, "top" !== f && "bottom" !== f) return [3, 3];
                                    return E = f, [4, null == a.isRTL ? void 0 : a.isRTL(u.floating)];
                                case 2:
                                    return y = h === (D.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                case 3:
                                    y = f, E = "end" === h ? "top" : "bottom", D.label = 4;
                                case 4:
                                    return b = g - d.top - d.bottom, x = v - d.left - d.right, _ = uQ(g - d[E], b), A = uQ(v - d[y], x), C = !e.middlewareData.shift, w = _, S = A, null != (t = e.middlewareData.shift) && t.enabled.x && (S = x), null != (r = e.middlewareData.shift) && r.enabled.y && (w = b), C && !h && (P = uJ(d.left, 0), T = uJ(d.right, 0), R = uJ(d.top, 0), N = uJ(d.bottom, 0), p ? S = v - 2 * (0 !== P || 0 !== T ? P + T : uJ(d.left, d.right)) : w = g - 2 * (0 !== R || 0 !== N ? R + N : uJ(d.top, d.bottom))), [4, c(eU(eO({}, e), {
                                        availableWidth: S,
                                        availableHeight: w
                                    }))];
                                case 5:
                                    return D.sent(), [4, a.getDimensions(u.floating)];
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
        so = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "hide",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l;
                        return em(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    switch (t = e.rects, o = void 0 === (i = (r = u5(n, e)).strategy) ? "referenceHidden" : i, a = nK(r, ["strategy"]), o) {
                                        case "referenceHidden":
                                            return [3, 1];
                                        case "escaped":
                                            return [3, 3]
                                    }
                                    return [3, 5];
                                case 1:
                                    return [4, lc(e, eU(eO({}, a), {
                                        elementContext: "reference"
                                    }))];
                                case 2:
                                    return [2, {
                                        data: {
                                            referenceHiddenOffsets: u = ld(s.sent(), t.reference),
                                            referenceHidden: lf(u)
                                        }
                                    }];
                                case 3:
                                    return [4, lc(e, eU(eO({}, a), {
                                        altBoundary: !0
                                    }))];
                                case 4:
                                    return [2, {
                                        data: {
                                            escapedOffsets: l = ld(s.sent(), t.floating),
                                            escaped: lf(l)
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
        sa = function(e, t) {
            return eU(eO({}, {
                name: "arrow",
                options: e,
                fn: function(t) {
                    var n = "function" == typeof e ? e(t) : e,
                        r = n.element,
                        i = n.padding;
                    return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? l2({
                        element: r.current,
                        padding: i
                    }).fn(t) : {} : r ? l2({
                        element: r,
                        padding: i
                    }).fn(t) : {}
                }
            }), {
                options: [e, t]
            })
        },
        su = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = e.width,
                i = e.height,
                o = nK(e, ["children", "width", "height"]);
            return (0, nH.jsx)(rc.svg, eU(eO({}, o), {
                ref: t,
                width: void 0 === r ? 10 : r,
                height: void 0 === i ? 5 : i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? n : (0, nH.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            }))
        });
    su.displayName = "Arrow";
    var sl = "Popper",
        ss = eC(n8(sl), 2),
        sc = ss[0],
        sd = ss[1],
        sf = eC(sc(sl), 2),
        sh = sf[0],
        sp = sf[1],
        sm = function(e) {
            var t = e.__scopePopper,
                n = e.children,
                r = eC(ee.useState(null), 2),
                i = r[0],
                o = r[1];
            return (0, nH.jsx)(sh, {
                scope: t,
                anchor: i,
                onAnchorChange: o,
                children: n
            })
        };
    sm.displayName = sl;
    var sv = "PopperAnchor",
        sg = ee.forwardRef(function(e, t) {
            var n = e.__scopePopper,
                r = e.virtualRef,
                i = nK(e, ["__scopePopper", "virtualRef"]),
                o = sp(sv, n),
                a = ee.useRef(null),
                u = n6(t, a);
            return ee.useEffect(function() {
                o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
            }), r ? null : (0, nH.jsx)(rc.div, eU(eO({}, i), {
                ref: u
            }))
        });
    sg.displayName = sv;
    var sE = "PopperContent",
        sy = eC(sc(sE), 2),
        sb = sy[0],
        sx = sy[1],
        s_ = ee.forwardRef(function(e, t) {
            var n, r, i, o, a, u, l, s, c = e.__scopePopper,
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
                A = e.sticky,
                C = e.hideWhenDetached,
                w = e.updatePositionStrategy,
                S = void 0 === w ? "optimized" : w,
                P = e.onPlaced,
                T = nK(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                R = sp(sE, c),
                N = eC(ee.useState(null), 2),
                I = N[0],
                D = N[1],
                B = n6(t, function(e) {
                    return D(e)
                }),
                O = eC(ee.useState(null), 2),
                U = O[0],
                F = O[1],
                M = aY(U),
                L = null != (n = null == M ? void 0 : M.width) ? n : 0,
                k = null != (r = null == M ? void 0 : M.height) ? r : 0,
                H = "number" == typeof _ ? _ : eO({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, _),
                j = Array.isArray(b) ? b : [b],
                G = j.length > 0,
                W = {
                    padding: H,
                    boundary: j.filter(sS),
                    altBoundary: G
                },
                V = l7({
                    strategy: "fixed",
                    placement: (void 0 === d ? "bottom" : d) + ("center" !== p ? "-" + p : ""),
                    whileElementsMounted: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return l1.apply(void 0, eS(t).concat([{
                            animationFrame: "always" === S
                        }]))
                    },
                    elements: {
                        reference: R.anchor
                    },
                    middleware: [se({
                        mainAxis: (void 0 === f ? 0 : f) + k,
                        alignmentAxis: void 0 === m ? 0 : m
                    }), E && st(eO({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === (void 0 === A ? "partial" : A) ? sn() : void 0
                    }, W)), E && sr(eO({}, W)), si(eU(eO({}, W), {
                        apply: function(e) {
                            var t = e.elements,
                                n = e.rects,
                                r = e.availableWidth,
                                i = e.availableHeight,
                                o = n.reference,
                                a = o.width,
                                u = o.height,
                                l = t.floating.style;
                            l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(i, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(a, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(u, "px"))
                        }
                    })), U && sa({
                        element: U,
                        padding: void 0 === v ? 0 : v
                    }), sP({
                        arrowWidth: L,
                        arrowHeight: k
                    }), void 0 !== C && C && so(eO({
                        strategy: "referenceHidden"
                    }, W))]
                }),
                X = V.refs,
                z = V.floatingStyles,
                K = V.placement,
                Y = V.isPositioned,
                q = V.middlewareData,
                Z = eC(sT(K), 2),
                Q = Z[0],
                J = Z[1],
                $ = rr(P);
            n7(function() {
                Y && (null == $ || $())
            }, [Y, $]);
            var et = null == (i = q.arrow) ? void 0 : i.x,
                en = null == (o = q.arrow) ? void 0 : o.y,
                er = (null == (a = q.arrow) ? void 0 : a.centerOffset) !== 0,
                ei = eC(ee.useState(), 2),
                eo = ei[0],
                ea = ei[1];
            return n7(function() {
                I && ea(window.getComputedStyle(I).zIndex)
            }, [I]), (0, nH.jsx)("div", {
                ref: X.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: eO(eU(eO({}, z), ep({
                    transform: Y ? z.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: eo
                }, "--radix-popper-transform-origin", [null == (u = q.transformOrigin) ? void 0 : u.x, null == (l = q.transformOrigin) ? void 0 : l.y].join(" "))), (null == (s = q.hide) ? void 0 : s.referenceHidden) && {
                    visibility: "hidden",
                    pointerEvents: "none"
                }),
                dir: e.dir,
                children: (0, nH.jsx)(sb, {
                    scope: c,
                    placedSide: Q,
                    onArrowChange: F,
                    arrowX: et,
                    arrowY: en,
                    shouldHideArrow: er,
                    children: (0, nH.jsx)(rc.div, eU(eO({
                        "data-side": Q,
                        "data-align": J
                    }, T), {
                        ref: B,
                        style: eU(eO({}, T.style), {
                            animation: Y ? void 0 : "none"
                        })
                    }))
                })
            })
        });
    s_.displayName = sE;
    var sA = "PopperArrow",
        sC = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        sw = ee.forwardRef(function(e, t) {
            var n, r = e.__scopePopper,
                i = nK(e, ["__scopePopper"]),
                o = sx(sA, r),
                a = sC[o.placedSide];
            return (0, nH.jsx)("span", {
                ref: o.onArrowChange,
                style: (ep(n = {
                    position: "absolute",
                    left: o.arrowX,
                    top: o.arrowY
                }, a, 0), ep(n, "transformOrigin", {
                    top: "",
                    right: "0 0",
                    bottom: "center 0",
                    left: "100% 0"
                } [o.placedSide]), ep(n, "transform", {
                    top: "translateY(100%)",
                    right: "translateY(50%) rotate(90deg) translateX(-50%)",
                    bottom: "rotate(180deg)",
                    left: "translateY(50%) rotate(-90deg) translateX(50%)"
                } [o.placedSide]), ep(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                children: (0, nH.jsx)(su, eU(eO({}, i), {
                    ref: t,
                    style: eU(eO({}, i.style), {
                        display: "block"
                    })
                }))
            })
        });

    function sS(e) {
        return null !== e
    }
    sw.displayName = sA;
    var sP = function(e) {
        return {
            name: "transformOrigin",
            options: e,
            fn: function(t) {
                var n, r, i, o, a, u = t.placement,
                    l = t.rects,
                    s = t.middlewareData,
                    c = (null == (i = s.arrow) ? void 0 : i.centerOffset) !== 0,
                    d = c ? 0 : e.arrowWidth,
                    f = c ? 0 : e.arrowHeight,
                    h = eC(sT(u), 2),
                    p = h[0],
                    m = {
                        start: "0%",
                        center: "50%",
                        end: "100%"
                    } [h[1]],
                    v = (null != (n = null == (o = s.arrow) ? void 0 : o.x) ? n : 0) + d / 2,
                    g = (null != (r = null == (a = s.arrow) ? void 0 : a.y) ? r : 0) + f / 2,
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

    function sT(e) {
        var t = eC(e.split("-"), 2),
            n = t[0],
            r = t[1];
        return [n, void 0 === r ? "center" : r]
    }
    var sR = "Popover",
        sN = eC(n8(sR, [sd]), 2),
        sI = sN[0];
    sN[1];
    var sD = sd(),
        sB = eC(sI(sR), 2),
        sO = sB[0],
        sU = sB[1],
        sF = function(e) {
            var t = e.__scopePopover,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                o = e.onOpenChange,
                a = e.modal,
                u = sD(t),
                l = ee.useRef(null),
                s = eC(ee.useState(!1), 2),
                c = s[0],
                d = s[1],
                f = eC(ri({
                    prop: r,
                    defaultProp: i,
                    onChange: o
                }), 2),
                h = f[0],
                p = f[1];
            return (0, nH.jsx)(sm, eU(eO({}, u), {
                children: (0, nH.jsx)(sO, {
                    scope: t,
                    contentId: rn(),
                    triggerRef: l,
                    open: void 0 !== h && h,
                    onOpenChange: p,
                    onOpenToggle: ee.useCallback(function() {
                        return p(function(e) {
                            return !e
                        })
                    }, [p]),
                    hasCustomAnchor: c,
                    onCustomAnchorAdd: ee.useCallback(function() {
                        return d(!0)
                    }, []),
                    onCustomAnchorRemove: ee.useCallback(function() {
                        return d(!1)
                    }, []),
                    modal: void 0 !== a && a,
                    children: n
                })
            }))
        };
    sF.displayName = sR;
    var sM = "PopoverAnchor";
    ee.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nK(e, ["__scopePopover"]),
            i = sU(sM, n),
            o = sD(n),
            a = i.onCustomAnchorAdd,
            u = i.onCustomAnchorRemove;
        return ee.useEffect(function() {
            return a(),
                function() {
                    return u()
                }
        }, [a, u]), (0, nH.jsx)(sg, eU(eO({}, o, r), {
            ref: t
        }))
    }).displayName = sM;
    var sL = "PopoverTrigger",
        sk = ee.forwardRef(function(e, t) {
            var n = e.__scopePopover,
                r = nK(e, ["__scopePopover"]),
                i = sU(sL, n),
                o = sD(n),
                a = n6(t, i.triggerRef),
                u = (0, nH.jsx)(rc.button, eU(eO({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": sJ(i.open)
                }, r), {
                    ref: a,
                    onClick: n3(e.onClick, i.onOpenToggle)
                }));
            return i.hasCustomAnchor ? u : (0, nH.jsx)(sg, eU(eO({
                asChild: !0
            }, o), {
                children: u
            }))
        });
    sk.displayName = sL;
    var sH = "PopoverPortal",
        sj = eC(sI(sH, {
            forceMount: void 0
        }), 2),
        sG = sj[0],
        sW = sj[1],
        sV = function(e) {
            var t = e.__scopePopover,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                o = sU(sH, t);
            return (0, nH.jsx)(sG, {
                scope: t,
                forceMount: n,
                children: (0, nH.jsx)(rf, {
                    present: n || o.open,
                    children: (0, nH.jsx)(rd, {
                        asChild: !0,
                        container: i,
                        children: r
                    })
                })
            })
        };
    sV.displayName = sH;
    var sX = "PopoverContent",
        sz = ee.forwardRef(function(e, t) {
            var n = sW(sX, e.__scopePopover),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = nK(e, ["forceMount"]),
                a = sU(sX, e.__scopePopover);
            return (0, nH.jsx)(rf, {
                present: i || a.open,
                children: a.modal ? (0, nH.jsx)(sY, eU(eO({}, o), {
                    ref: t
                })) : (0, nH.jsx)(sq, eU(eO({}, o), {
                    ref: t
                }))
            })
        });
    sz.displayName = sX;
    var sK = ru("PopoverContent.RemoveScroll"),
        sY = ee.forwardRef(function(e, t) {
            var n = sU(sX, e.__scopePopover),
                r = ee.useRef(null),
                i = n6(t, r),
                o = ee.useRef(!1);
            return ee.useEffect(function() {
                var e = r.current;
                if (e) return r6(e)
            }, []), (0, nH.jsx)(r$, {
                as: sK,
                allowPinchZoom: !0,
                children: (0, nH.jsx)(sZ, eU(eO({}, e), {
                    ref: i,
                    trapFocus: n.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: n3(e.onCloseAutoFocus, function(e) {
                        var t;
                        e.preventDefault(), o.current || null == (t = n.triggerRef.current) || t.focus()
                    }),
                    onPointerDownOutside: n3(e.onPointerDownOutside, function(e) {
                        var t = e.detail.originalEvent,
                            n = 0 === t.button && !0 === t.ctrlKey;
                        o.current = 2 === t.button || n
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: n3(e.onFocusOutside, function(e) {
                        return e.preventDefault()
                    }, {
                        checkForDefaultPrevented: !1
                    })
                }))
            })
        }),
        sq = ee.forwardRef(function(e, t) {
            var n = sU(sX, e.__scopePopover),
                r = ee.useRef(!1),
                i = ee.useRef(!1);
            return (0, nH.jsx)(sZ, eU(eO({}, e), {
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: function(t) {
                    var o, a;
                    null == (o = e.onCloseAutoFocus) || o.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, i.current = !1
                },
                onInteractOutside: function(t) {
                    null == (o = e.onInteractOutside) || o.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    var o, a, u = t.target;
                    (null == (a = n.triggerRef.current) ? void 0 : a.contains(u)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            }))
        }),
        sZ = ee.forwardRef(function(e, t) {
            var n = e.__scopePopover,
                r = e.trapFocus,
                i = e.onOpenAutoFocus,
                o = e.onCloseAutoFocus,
                a = e.disableOutsidePointerEvents,
                u = e.onEscapeKeyDown,
                l = e.onPointerDownOutside,
                s = e.onFocusOutside,
                c = e.onInteractOutside,
                d = nK(e, ["__scopePopover", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus", "disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside"]),
                f = sU(sX, n),
                h = sD(n);
            return (0, rp.useFocusGuards)(), (0, nH.jsx)(ra.FocusScope, {
                asChild: !0,
                loop: !0,
                trapped: r,
                onMountAutoFocus: i,
                onUnmountAutoFocus: o,
                children: (0, nH.jsx)(ro.DismissableLayer, {
                    asChild: !0,
                    disableOutsidePointerEvents: a,
                    onInteractOutside: c,
                    onEscapeKeyDown: u,
                    onPointerDownOutside: l,
                    onFocusOutside: s,
                    onDismiss: function() {
                        return f.onOpenChange(!1)
                    },
                    children: (0, nH.jsx)(s_, eU(eO({
                        "data-state": sJ(f.open),
                        role: "dialog",
                        id: f.contentId
                    }, h, d), {
                        ref: t,
                        style: eO({}, d.style, {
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
        sQ = "PopoverClose";

    function sJ(e) {
        return e ? "open" : "closed"
    }
    ee.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nK(e, ["__scopePopover"]),
            i = sU(sQ, n);
        return (0, nH.jsx)(rc.button, eU(eO({
            type: "button"
        }, r), {
            ref: t,
            onClick: n3(e.onClick, function() {
                return i.onOpenChange(!1)
            })
        }))
    }).displayName = sQ, ee.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nK(e, ["__scopePopover"]),
            i = sD(n);
        return (0, nH.jsx)(sw, eU(eO({}, i, r), {
            ref: t
        }))
    }).displayName = "PopoverArrow";
    var s$ = function(e) {
        var t, n, r, i, o, a, u = null != (t = null == (r = (i = window).matchMedia) || null == (n = r.call(i, "(pointer: coarse)")) ? void 0 : n.matches) && t,
            l = null == (o = document.activeElement) ? void 0 : o.matches(":focus-visible");
        if (u && !l) return void e.preventDefault();
        var s = null == (a = e.currentTarget) ? void 0 : a.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        s && (e.preventDefault(), s.focus())
    };

    function s0(e) {
        var t = e.open,
            n = e.defaultOpen,
            r = e.onOpenChange,
            i = e.children;
        return ee.createElement(sF, {
            open: t,
            defaultOpen: n,
            onOpenChange: r
        }, i)
    }

    function s1(e) {
        var t = e.asChild,
            n = e.disabled,
            r = e.className,
            i = e.children;
        return ee.createElement(sk, {
            asChild: t,
            disabled: n,
            className: r
        }, i)
    }

    function s2(e) {
        var t = e.side,
            n = e.align,
            r = e.sideOffset,
            i = e.className,
            o = e.children,
            a = e.ariaLabel,
            u = e.onOpenAutoFocus,
            l = nK(e, ["side", "align", "sideOffset", "className", "children", "ariaLabel", "onOpenAutoFocus"]);
        return ee.createElement(sV, null, ee.createElement(sz, eU(eO({
            side: void 0 === t ? "bottom" : t,
            align: void 0 === n ? "center" : n,
            sideOffset: void 0 === r ? 4 : r
        }, l), {
            "aria-label": null != a ? a : l["aria-label"],
            onOpenAutoFocus: null != u ? u : s$,
            className: nY("foundation-web-portal-zindex", i)
        }), o))
    }
    var s3 = {
            Large: "size-1200",
            Medium: "size-1000",
            Small: "size-800",
            XSmall: "size-600"
        },
        s5 = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-700"
        },
        s4 = {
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
        s6 = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-alert",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        s8 = {
            Emphasis: "bg-action-standard",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        s9 = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-shift-300",
            OverMedia: "bg-over-media-0"
        },
        s7 = {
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
        ce = {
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
        ct = (0, ee.forwardRef)(function(e, t) {
            var n, r = nQ([e, t]),
                i = r[0],
                o = r.slice(1),
                a = i.className,
                u = i.icon,
                l = i.ariaLabel,
                s = i.isDisabled,
                c = void 0 !== s && s,
                d = i.isCircular,
                f = i.isSelected,
                h = i.size,
                p = void 0 === h ? "Large" : h,
                m = i.variant,
                v = void 0 === m ? "Emphasis" : m,
                g = i.iconColor,
                E = void 0 === g ? "Default" : g,
                y = i.asChild,
                b = i.children,
                x = nK(i, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                _ = eC(o, 1)[0];
            n = c ? s8[v] : void 0 !== f && f ? s9[v] : s6[v];
            var A = nY("foundation-web-icon-button", c ? iY : [nq, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", s3[p], s4[p][void 0 !== d && d ? "circular" : "square"], n, a),
                C = et().createElement(et().Fragment, null, et().createElement(nZ, null), et().createElement("span", {
                    className: nY("icon", u, s5[p], c ? ce[E][v] : s7[E][v])
                }));
            if (y) {
                x.as;
                var w = nK(x, ["as"]),
                    S = et().Children.only(b);
                return et().createElement(i$, eU(eO({
                    ref: _
                }, w), {
                    className: A,
                    "aria-label": l,
                    "aria-disabled": c || void 0
                }), et().cloneElement(S, {}, C))
            }
            if ("a" === x.as) {
                x.as;
                var P = x.href,
                    T = nK(x, ["as", "href"]);
                return et().createElement("a", eU(eO({
                    ref: _
                }, T), {
                    "aria-label": l,
                    "aria-disabled": c,
                    href: c ? void 0 : P,
                    className: A
                }), C)
            }
            x.as;
            var R = nK(x, ["as"]);
            return et().createElement("button", eU(eO({
                ref: _,
                type: "button"
            }, R), {
                "aria-label": l,
                disabled: c,
                className: A
            }), C)
        });

    function cn(e) {
        var t = e.className;
        return et().createElement("svg", {
            xmlns: "http://www.w3.org/2000/svg",
            width: "13",
            height: "6",
            viewBox: "0 0 13 6",
            fill: "none",
            className: nY("block", t),
            style: {
                marginTop: -1
            }
        }, et().createElement("path", {
            d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
            fill: "currentColor"
        }))
    }

    function cr(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }

    function ci(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function co() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return function(e) {
            var n = !1,
                r = t.map(function(t) {
                    var r = ci(t, e);
                    return n || "function" != typeof r || (n = !0), r
                });
            if (n) return function() {
                for (var e = 0; e < r.length; e++) {
                    var n = r[e];
                    "function" == typeof n ? n() : ci(t[e], null)
                }
            }
        }
    }

    function ca() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return ee.useCallback(co.apply(void 0, eS(t)), t)
    }

    function cu(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            n = [],
            r = function() {
                var t = n.map(function(e) {
                    return ee.createContext(e)
                });
                return function(n) {
                    var r = (null == n ? void 0 : n[e]) || t;
                    return ee.useMemo(function() {
                        return ep({}, "__scope".concat(e), eU(eO({}, n), ep({}, e, r)))
                    }, [n, r])
                }
            };
        return r.scopeName = e, [function(t, r) {
            var i = ee.createContext(r),
                o = n.length;
            n = eS(n).concat([r]);
            var a = function(t) {
                var n, r = t.scope,
                    a = t.children,
                    u = nK(t, ["scope", "children"]),
                    l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                    s = ee.useMemo(function() {
                        return u
                    }, Object.values(u));
                return (0, nH.jsx)(l.Provider, {
                    value: s,
                    children: a
                })
            };
            return a.displayName = t + "Provider", [a, function(n, a) {
                var u, l = (null == a || null == (u = a[e]) ? void 0 : u[o]) || i,
                    s = ee.useContext(l);
                if (s) return s;
                if (void 0 !== r) return r;
                throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
            }]
        }, cl.apply(void 0, [r].concat(eS(t)))]
    }

    function cl() {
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
                    return eO({}, e, r(t)["__scope".concat(i)])
                }, {});
                return ee.useMemo(function() {
                    return ep({}, "__scope".concat(r.scopeName), n)
                }, [n])
            }
        };
        return i.scopeName = r.scopeName, i
    }
    var cs = (null == (Z = globalThis) ? void 0 : Z.document) ? ee.useLayoutEffect : function() {},
        cc = ee["useId".toString()] || function() {},
        cd = 0,
        cf = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = nK(e, ["children"]),
                i = ee.Children.toArray(n),
                o = i.find(cm);
            if (o) {
                var a = o.props.children,
                    u = i.map(function(e) {
                        return e !== o ? e : ee.Children.count(a) > 1 ? ee.Children.only(null) : ee.isValidElement(a) ? a.props.children : null
                    });
                return (0, nH.jsx)(ch, eU(eO({}, r), {
                    ref: t,
                    children: ee.isValidElement(a) ? ee.cloneElement(a, void 0, u) : null
                }))
            }
            return (0, nH.jsx)(ch, eU(eO({}, r), {
                ref: t,
                children: n
            }))
        });
    cf.displayName = "Slot";
    var ch = ee.forwardRef(function(e, t) {
        var n = e.children,
            r = nK(e, ["children"]);
        if (ee.isValidElement(n)) {
            var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref;
            return ee.cloneElement(n, eU(eO({}, function(e, t) {
                var n = eO({}, t);
                for (var r in t) ! function(r) {
                    var i = e[r],
                        o = t[r];
                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        o.apply(void 0, eS(t)), i.apply(void 0, eS(t))
                    } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                }(r);
                return eO({}, e, n)
            }(r, n.props)), {
                ref: t ? co(t, s) : s
            }))
        }
        return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
    });
    ch.displayName = "SlotClone";
    var cp = function(e) {
        var t = e.children;
        return (0, nH.jsx)(nH.Fragment, {
            children: t
        })
    };

    function cm(e) {
        return ee.isValidElement(e) && e.type === cp
    }
    var cv = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
            var n = ee.forwardRef(function(e, n) {
                var r = e.asChild,
                    i = nK(e, ["asChild"]),
                    o = r ? cf : t;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nH.jsx)(o, eU(eO({}, i), {
                    ref: n
                }))
            });
            return n.displayName = "Primitive.".concat(t), eU(eO({}, e), ep({}, t, n))
        }, {}),
        cg = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = e.width,
                i = e.height,
                o = nK(e, ["children", "width", "height"]);
            return (0, nH.jsx)(cv.svg, eU(eO({}, o), {
                ref: t,
                width: void 0 === r ? 10 : r,
                height: void 0 === i ? 5 : i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? n : (0, nH.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            }))
        });

    function cE(e) {
        var t = ee.useRef(e);
        return ee.useEffect(function() {
            t.current = e
        }), ee.useMemo(function() {
            return function() {
                for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eS(r)))
            }
        }, [])
    }
    cg.displayName = "Arrow";
    var cy = "Popper",
        cb = eC(cu(cy), 2),
        cx = cb[0],
        c_ = cb[1],
        cA = eC(cx(cy), 2),
        cC = cA[0],
        cw = cA[1],
        cS = function(e) {
            var t = e.__scopePopper,
                n = e.children,
                r = eC(ee.useState(null), 2),
                i = r[0],
                o = r[1];
            return (0, nH.jsx)(cC, {
                scope: t,
                anchor: i,
                onAnchorChange: o,
                children: n
            })
        };
    cS.displayName = cy;
    var cP = "PopperAnchor",
        cT = ee.forwardRef(function(e, t) {
            var n = e.__scopePopper,
                r = e.virtualRef,
                i = nK(e, ["__scopePopper", "virtualRef"]),
                o = cw(cP, n),
                a = ee.useRef(null),
                u = ca(t, a);
            return ee.useEffect(function() {
                o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
            }), r ? null : (0, nH.jsx)(cv.div, eU(eO({}, i), {
                ref: u
            }))
        });
    cT.displayName = cP;
    var cR = "PopperContent",
        cN = eC(cx(cR), 2),
        cI = cN[0],
        cD = cN[1],
        cB = ee.forwardRef(function(e, t) {
            var n, r, i, o, a, u, l, s, c, d, f, h = e.__scopePopper,
                p = e.side,
                m = e.sideOffset,
                v = e.align,
                g = void 0 === v ? "center" : v,
                E = e.alignOffset,
                y = e.arrowPadding,
                b = e.avoidCollisions,
                x = void 0 === b || b,
                _ = e.collisionBoundary,
                A = void 0 === _ ? [] : _,
                C = e.collisionPadding,
                w = void 0 === C ? 0 : C,
                S = e.sticky,
                P = e.hideWhenDetached,
                T = e.updatePositionStrategy,
                R = void 0 === T ? "optimized" : T,
                N = e.onPlaced,
                I = nK(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                D = cw(cR, h),
                B = eC(ee.useState(null), 2),
                O = B[0],
                U = B[1],
                F = ca(t, function(e) {
                    return U(e)
                }),
                M = eC(ee.useState(null), 2),
                L = M[0],
                k = M[1],
                H = (r = (n = eC(ee.useState(void 0), 2))[0], i = n[1], cs(function() {
                    if (L) {
                        i({
                            width: L.offsetWidth,
                            height: L.offsetHeight
                        });
                        var e = new ResizeObserver(function(e) {
                            if (Array.isArray(e) && e.length) {
                                var t, n, r = e[0];
                                if ("borderBoxSize" in r) {
                                    var o = r.borderBoxSize,
                                        a = Array.isArray(o) ? o[0] : o;
                                    t = a.inlineSize, n = a.blockSize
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
                j = null != (o = null == H ? void 0 : H.width) ? o : 0,
                G = null != (a = null == H ? void 0 : H.height) ? a : 0,
                W = "number" == typeof w ? w : eO({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, w),
                V = Array.isArray(A) ? A : [A],
                X = V.length > 0,
                z = {
                    padding: W,
                    boundary: V.filter(cM),
                    altBoundary: X
                },
                K = l7({
                    strategy: "fixed",
                    placement: (void 0 === p ? "bottom" : p) + ("center" !== g ? "-" + g : ""),
                    whileElementsMounted: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return l1.apply(void 0, eS(t).concat([{
                            animationFrame: "always" === R
                        }]))
                    },
                    elements: {
                        reference: D.anchor
                    },
                    middleware: [se({
                        mainAxis: (void 0 === m ? 0 : m) + G,
                        alignmentAxis: void 0 === E ? 0 : E
                    }), x && st(eO({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === (void 0 === S ? "partial" : S) ? sn() : void 0
                    }, z)), x && sr(eO({}, z)), si(eU(eO({}, z), {
                        apply: function(e) {
                            var t = e.elements,
                                n = e.rects,
                                r = e.availableWidth,
                                i = e.availableHeight,
                                o = n.reference,
                                a = o.width,
                                u = o.height,
                                l = t.floating.style;
                            l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(i, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(a, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(u, "px"))
                        }
                    })), L && sa({
                        element: L,
                        padding: void 0 === y ? 0 : y
                    }), cL({
                        arrowWidth: j,
                        arrowHeight: G
                    }), void 0 !== P && P && so(eO({
                        strategy: "referenceHidden"
                    }, z))]
                }),
                Y = K.refs,
                q = K.floatingStyles,
                Z = K.placement,
                Q = K.isPositioned,
                J = K.middlewareData,
                $ = eC(ck(Z), 2),
                et = $[0],
                en = $[1],
                er = cE(N);
            cs(function() {
                Q && (null == er || er())
            }, [Q, er]);
            var ei = null == (u = J.arrow) ? void 0 : u.x,
                eo = null == (l = J.arrow) ? void 0 : l.y,
                ea = (null == (s = J.arrow) ? void 0 : s.centerOffset) !== 0,
                eu = eC(ee.useState(), 2),
                el = eu[0],
                es = eu[1];
            return cs(function() {
                O && es(window.getComputedStyle(O).zIndex)
            }, [O]), (0, nH.jsx)("div", {
                ref: Y.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: eO(eU(eO({}, q), ep({
                    transform: Q ? q.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: el
                }, "--radix-popper-transform-origin", [null == (c = J.transformOrigin) ? void 0 : c.x, null == (d = J.transformOrigin) ? void 0 : d.y].join(" "))), (null == (f = J.hide) ? void 0 : f.referenceHidden) && {
                    visibility: "hidden",
                    pointerEvents: "none"
                }),
                dir: e.dir,
                children: (0, nH.jsx)(cI, {
                    scope: h,
                    placedSide: et,
                    onArrowChange: k,
                    arrowX: ei,
                    arrowY: eo,
                    shouldHideArrow: ea,
                    children: (0, nH.jsx)(cv.div, eU(eO({
                        "data-side": et,
                        "data-align": en
                    }, I), {
                        ref: F,
                        style: eU(eO({}, I.style), {
                            animation: Q ? void 0 : "none"
                        })
                    }))
                })
            })
        });
    cB.displayName = cR;
    var cO = "PopperArrow",
        cU = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        cF = ee.forwardRef(function(e, t) {
            var n, r = e.__scopePopper,
                i = nK(e, ["__scopePopper"]),
                o = cD(cO, r),
                a = cU[o.placedSide];
            return (0, nH.jsx)("span", {
                ref: o.onArrowChange,
                style: (ep(n = {
                    position: "absolute",
                    left: o.arrowX,
                    top: o.arrowY
                }, a, 0), ep(n, "transformOrigin", {
                    top: "",
                    right: "0 0",
                    bottom: "center 0",
                    left: "100% 0"
                } [o.placedSide]), ep(n, "transform", {
                    top: "translateY(100%)",
                    right: "translateY(50%) rotate(90deg) translateX(-50%)",
                    bottom: "rotate(180deg)",
                    left: "translateY(50%) rotate(-90deg) translateX(50%)"
                } [o.placedSide]), ep(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                children: (0, nH.jsx)(cg, eU(eO({}, i), {
                    ref: t,
                    style: eU(eO({}, i.style), {
                        display: "block"
                    })
                }))
            })
        });

    function cM(e) {
        return null !== e
    }
    cF.displayName = cO;
    var cL = function(e) {
        return {
            name: "transformOrigin",
            options: e,
            fn: function(t) {
                var n, r, i, o, a, u = t.placement,
                    l = t.rects,
                    s = t.middlewareData,
                    c = (null == (i = s.arrow) ? void 0 : i.centerOffset) !== 0,
                    d = c ? 0 : e.arrowWidth,
                    f = c ? 0 : e.arrowHeight,
                    h = eC(ck(u), 2),
                    p = h[0],
                    m = {
                        start: "0%",
                        center: "50%",
                        end: "100%"
                    } [h[1]],
                    v = (null != (n = null == (o = s.arrow) ? void 0 : o.x) ? n : 0) + d / 2,
                    g = (null != (r = null == (a = s.arrow) ? void 0 : a.y) ? r : 0) + f / 2,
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

    function ck(e) {
        var t = eC(e.split("-"), 2),
            n = t[0],
            r = t[1];
        return [n, void 0 === r ? "center" : r]
    }
    var cH = ee.forwardRef(function(e, t) {
        var n, r, i = e.container,
            o = nK(e, ["container"]),
            a = eC(ee.useState(!1), 2),
            u = a[0],
            l = a[1];
        cs(function() {
            return l(!0)
        }, []);
        var s = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
        return s ? er().createPortal((0, nH.jsx)(cv.div, eU(eO({}, o), {
            ref: t
        })), s) : null
    });
    cH.displayName = "Portal";
    var cj = function(e) {
        var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E = e.present,
            y = e.children,
            b = (t = E, o = (i = eC(ee.useState(), 2))[0], a = i[1], u = ee.useRef({}), l = ee.useRef(t), s = ee.useRef("none"), d = (c = eC((n = t ? "mounted" : "unmounted", r = {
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
            }, ee.useReducer(function(e, t) {
                var n = r[e][t];
                return null != n ? n : e
            }, n)), 2))[0], f = c[1], ee.useEffect(function() {
                var e = cG(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), cs(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = cG(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), cs(function() {
                if (o) {
                    var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = cG(u.current).includes(e.animationName);
                            if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                var i = o.style.animationFillMode;
                                o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === o && (s.current = cG(u.current))
                        };
                    return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                        function() {
                            n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                        }
                }
                f("ANIMATION_END")
            }, [o, f]), {
                isPresent: ["mounted", "unmountSuspended"].includes(d),
                ref: ee.useCallback(function(e) {
                    e && (u.current = getComputedStyle(e)), a(e)
                }, [])
            }),
            x = "function" == typeof y ? y({
                present: b.isPresent
            }) : ee.Children.only(y),
            _ = ca(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? ee.cloneElement(x, {
            ref: _
        }) : null
    };

    function cG(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    cj.displayName = "Presence";
    var cW = ee.forwardRef(function(e, t) {
        return (0, nH.jsx)(cv.span, eU(eO({}, e), {
            ref: t,
            style: eO({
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
    cW.displayName = "VisuallyHidden";
    var cV = eC(cu("Tooltip", [c_]), 2),
        cX = cV[0];
    cV[1];
    var cz = c_(),
        cK = "TooltipProvider",
        cY = "tooltip.open",
        cq = eC(cX(cK), 2),
        cZ = cq[0],
        cQ = cq[1],
        cJ = function(e) {
            var t = e.__scopeTooltip,
                n = e.delayDuration,
                r = e.skipDelayDuration,
                i = void 0 === r ? 300 : r,
                o = e.disableHoverableContent,
                a = e.children,
                u = eC(ee.useState(!0), 2),
                l = u[0],
                s = u[1],
                c = ee.useRef(!1),
                d = ee.useRef(0);
            return ee.useEffect(function() {
                var e = d.current;
                return function() {
                    return window.clearTimeout(e)
                }
            }, []), (0, nH.jsx)(cZ, {
                scope: t,
                isOpenDelayed: l,
                delayDuration: void 0 === n ? 700 : n,
                onOpen: ee.useCallback(function() {
                    window.clearTimeout(d.current), s(!1)
                }, []),
                onClose: ee.useCallback(function() {
                    window.clearTimeout(d.current), d.current = window.setTimeout(function() {
                        return s(!0)
                    }, i)
                }, [i]),
                isPointerInTransitRef: c,
                onPointerInTransitChange: ee.useCallback(function(e) {
                    c.current = e
                }, []),
                disableHoverableContent: void 0 !== o && o,
                children: a
            })
        };
    cJ.displayName = cK;
    var c$ = "Tooltip",
        c0 = eC(cX(c$), 2),
        c1 = c0[0],
        c2 = c0[1],
        c3 = function(e) {
            var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x = e.__scopeTooltip,
                _ = e.children,
                A = e.open,
                C = e.defaultOpen,
                w = e.onOpenChange,
                S = e.disableHoverableContent,
                P = e.delayDuration,
                T = cQ(c$, e.__scopeTooltip),
                R = cz(x),
                N = eC(ee.useState(null), 2),
                I = N[0],
                D = N[1],
                B = (s = (l = eC(ee.useState(cc()), 2))[0], c = l[1], cs(function() {
                    c(function(e) {
                        return null != e ? e : String(cd++)
                    })
                }, [void 0]), s ? "radix-".concat(s) : ""),
                O = ee.useRef(0),
                U = null != S ? S : T.disableHoverableContent,
                F = null != P ? P : T.delayDuration,
                M = ee.useRef(!1),
                L = eC((f = (d = {
                    prop: A,
                    defaultProp: void 0 !== C && C,
                    onChange: function(e) {
                        e ? (T.onOpen(), document.dispatchEvent(new CustomEvent(cY))) : T.onClose(), null == w || w(e)
                    }
                }).prop, v = (m = eC((n = (t = {
                    defaultProp: d.defaultProp,
                    onChange: p = void 0 === (h = d.onChange) ? function() {} : h
                }).defaultProp, r = t.onChange, o = eC(i = ee.useState(n), 1)[0], a = ee.useRef(o), u = cE(r), ee.useEffect(function() {
                    a.current !== o && (u(o), a.current = o)
                }, [o, a, u]), i), 2))[0], g = m[1], y = (E = void 0 !== f) ? f : v, b = cE(p), [y, ee.useCallback(function(e) {
                    if (E) {
                        var t = "function" == typeof e ? e(f) : e;
                        t !== f && b(t)
                    } else g(e)
                }, [E, f, g, b])]), 2),
                k = L[0],
                H = void 0 !== k && k,
                j = L[1],
                G = ee.useMemo(function() {
                    return H ? M.current ? "delayed-open" : "instant-open" : "closed"
                }, [H]),
                W = ee.useCallback(function() {
                    window.clearTimeout(O.current), O.current = 0, M.current = !1, j(!0)
                }, [j]),
                V = ee.useCallback(function() {
                    window.clearTimeout(O.current), O.current = 0, j(!1)
                }, [j]),
                X = ee.useCallback(function() {
                    window.clearTimeout(O.current), O.current = window.setTimeout(function() {
                        M.current = !0, j(!0), O.current = 0
                    }, F)
                }, [F, j]);
            return ee.useEffect(function() {
                return function() {
                    O.current && (window.clearTimeout(O.current), O.current = 0)
                }
            }, []), (0, nH.jsx)(cS, eU(eO({}, R), {
                children: (0, nH.jsx)(c1, {
                    scope: x,
                    contentId: B,
                    open: H,
                    stateAttribute: G,
                    trigger: I,
                    onTriggerChange: D,
                    onTriggerEnter: ee.useCallback(function() {
                        T.isOpenDelayed ? X() : W()
                    }, [T.isOpenDelayed, X, W]),
                    onTriggerLeave: ee.useCallback(function() {
                        U ? V() : (window.clearTimeout(O.current), O.current = 0)
                    }, [V, U]),
                    onOpen: W,
                    onClose: V,
                    disableHoverableContent: U,
                    children: _
                })
            }))
        };
    c3.displayName = c$;
    var c5 = "TooltipTrigger",
        c4 = ee.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = nK(e, ["__scopeTooltip"]),
                i = c2(c5, n),
                o = cQ(c5, n),
                a = cz(n),
                u = ca(t, ee.useRef(null), i.onTriggerChange),
                l = ee.useRef(!1),
                s = ee.useRef(!1),
                c = ee.useCallback(function() {
                    return l.current = !1
                }, []);
            return ee.useEffect(function() {
                return function() {
                    return document.removeEventListener("pointerup", c)
                }
            }, [c]), (0, nH.jsx)(cT, eU(eO({
                asChild: !0
            }, a), {
                children: (0, nH.jsx)(cv.button, eU(eO({
                    "aria-describedby": i.open ? i.contentId : void 0,
                    "data-state": i.stateAttribute
                }, r), {
                    ref: u,
                    onPointerMove: cr(e.onPointerMove, function(e) {
                        "touch" !== e.pointerType && (s.current || o.isPointerInTransitRef.current || (i.onTriggerEnter(), s.current = !0))
                    }),
                    onPointerLeave: cr(e.onPointerLeave, function() {
                        i.onTriggerLeave(), s.current = !1
                    }),
                    onPointerDown: cr(e.onPointerDown, function() {
                        l.current = !0, document.addEventListener("pointerup", c, {
                            once: !0
                        })
                    }),
                    onFocus: cr(e.onFocus, function() {
                        l.current || i.onOpen()
                    }),
                    onBlur: cr(e.onBlur, i.onClose),
                    onClick: cr(e.onClick, i.onClose)
                }))
            }))
        });
    c4.displayName = c5;
    var c6 = "TooltipPortal",
        c8 = eC(cX(c6, {
            forceMount: void 0
        }), 2),
        c9 = c8[0],
        c7 = c8[1],
        de = function(e) {
            var t = e.__scopeTooltip,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                o = c2(c6, t);
            return (0, nH.jsx)(c9, {
                scope: t,
                forceMount: n,
                children: (0, nH.jsx)(cj, {
                    present: n || o.open,
                    children: (0, nH.jsx)(cH, {
                        asChild: !0,
                        container: i,
                        children: r
                    })
                })
            })
        };
    de.displayName = c6;
    var dt = "TooltipContent",
        dn = ee.forwardRef(function(e, t) {
            var n = c7(dt, e.__scopeTooltip),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = e.side,
                a = void 0 === o ? "top" : o,
                u = nK(e, ["forceMount", "side"]),
                l = c2(dt, e.__scopeTooltip);
            return (0, nH.jsx)(cj, {
                present: i || l.open,
                children: l.disableHoverableContent ? (0, nH.jsx)(dl, eU(eO({
                    side: a
                }, u), {
                    ref: t
                })) : (0, nH.jsx)(dr, eU(eO({
                    side: a
                }, u), {
                    ref: t
                }))
            })
        }),
        dr = ee.forwardRef(function(e, t) {
            var n = c2(dt, e.__scopeTooltip),
                r = cQ(dt, e.__scopeTooltip),
                i = ee.useRef(null),
                o = ca(t, i),
                a = eC(ee.useState(null), 2),
                u = a[0],
                l = a[1],
                s = n.trigger,
                c = n.onClose,
                d = i.current,
                f = r.onPointerInTransitChange,
                h = ee.useCallback(function() {
                    l(null), f(!1)
                }, [f]),
                p = ee.useCallback(function(e, t) {
                    var n, r, i, o, a, u, s = e.currentTarget,
                        c = {
                            x: e.clientX,
                            y: e.clientY
                        },
                        d = function(e, t) {
                            var n = Math.abs(t.top - e.y),
                                r = Math.abs(t.bottom - e.y),
                                i = Math.abs(t.right - e.x),
                                o = Math.abs(t.left - e.x);
                            switch (Math.min(n, r, i, o)) {
                                case o:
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
                        p = (r = (n = t.getBoundingClientRect()).top, i = n.right, o = n.bottom, [{
                            x: a = n.left,
                            y: r
                        }, {
                            x: i,
                            y: r
                        }, {
                            x: i,
                            y: o
                        }, {
                            x: a,
                            y: o
                        }]);
                    l(((u = eS(h).concat(eS(p)).slice()).sort(function(e, t) {
                        return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                    }), function(e) {
                        if (e.length <= 1) return e.slice();
                        for (var t = [], n = 0; n < e.length; n++) {
                            for (var r = e[n]; t.length >= 2;) {
                                var i = t[t.length - 1],
                                    o = t[t.length - 2];
                                if ((i.x - o.x) * (r.y - o.y) >= (i.y - o.y) * (r.x - o.x)) t.pop();
                                else break
                            }
                            t.push(r)
                        }
                        t.pop();
                        for (var a = [], u = e.length - 1; u >= 0; u--) {
                            for (var l = e[u]; a.length >= 2;) {
                                var s = a[a.length - 1],
                                    c = a[a.length - 2];
                                if ((s.x - c.x) * (l.y - c.y) >= (s.y - c.y) * (l.x - c.x)) a.pop();
                                else break
                            }
                            a.push(l)
                        }
                        return (a.pop(), 1 === t.length && 1 === a.length && t[0].x === a[0].x && t[0].y === a[0].y) ? t : t.concat(a)
                    }(u))), f(!0)
                }, [f]);
            return ee.useEffect(function() {
                return function() {
                    return h()
                }
            }, [h]), ee.useEffect(function() {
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
            }, [s, d, p, h]), ee.useEffect(function() {
                if (u) {
                    var e = function(e) {
                        var t = e.target,
                            n = {
                                x: e.clientX,
                                y: e.clientY
                            },
                            r = (null == s ? void 0 : s.contains(t)) || (null == d ? void 0 : d.contains(t)),
                            i = ! function(e, t) {
                                for (var n = e.x, r = e.y, i = !1, o = 0, a = t.length - 1; o < t.length; a = o++) {
                                    var u = t[o].x,
                                        l = t[o].y,
                                        s = t[a].x,
                                        c = t[a].y;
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
            }, [s, d, u, c, h]), (0, nH.jsx)(dl, eU(eO({}, e), {
                ref: o
            }))
        }),
        di = eC(cX(c$, {
            isInside: !1
        }), 2),
        da = di[0],
        du = di[1],
        dl = ee.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = e.children,
                i = e["aria-label"],
                o = e.onEscapeKeyDown,
                a = e.onPointerDownOutside,
                u = nK(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                l = c2(dt, n),
                s = cz(n),
                c = l.onClose;
            return ee.useEffect(function() {
                return document.addEventListener(cY, c),
                    function() {
                        return document.removeEventListener(cY, c)
                    }
            }, [c]), ee.useEffect(function() {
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
            }, [l.trigger, c]), (0, nH.jsx)(ro.DismissableLayer, {
                asChild: !0,
                disableOutsidePointerEvents: !1,
                onEscapeKeyDown: o,
                onPointerDownOutside: a,
                onFocusOutside: function(e) {
                    return e.preventDefault()
                },
                onDismiss: c,
                children: (0, nH.jsxs)(cB, eU(eO({
                    "data-state": l.stateAttribute
                }, s, u), {
                    ref: t,
                    style: eO({}, u.style, {
                        "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                        "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                        "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                        "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                        "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                    }),
                    children: [(0, nH.jsx)(cp, {
                        children: r
                    }), (0, nH.jsx)(da, {
                        scope: n,
                        isInside: !0,
                        children: (0, nH.jsx)(cW, {
                            id: l.contentId,
                            role: "tooltip",
                            children: i || r
                        })
                    })]
                }))
            })
        });
    dn.displayName = dt;
    var ds = "TooltipArrow",
        dc = ee.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = nK(e, ["__scopeTooltip"]),
                i = cz(n);
            return du(ds, n).isInside ? null : (0, nH.jsx)(cF, eU(eO({}, i, r), {
                ref: t
            }))
        });

    function dd(e) {
        var t = e.position,
            n = e.hasBeak,
            r = e.title,
            i = e.description,
            o = e.ariaLabel,
            a = e.delayDurationMs,
            u = e.children,
            l = e.open,
            s = e.onOpenChange,
            c = e.contentClassName,
            d = eC(t.split("-"), 2),
            f = d[0],
            h = d[1],
            p = null != o ? o : "string" == typeof r && null == i ? r : void 0;
        return ee.createElement(cJ, {
            delayDuration: void 0 === a ? 500 : a
        }, ee.createElement(c3, {
            open: l,
            onOpenChange: s
        }, u, ee.createElement(de, null, ee.createElement(dn, {
            side: f,
            align: h,
            "aria-label": p,
            className: nY("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", c),
            sideOffset: 5
        }, (void 0 === n || n) && ee.createElement(dc, {
            asChild: !0
        }, ee.createElement(cn, {
            className: "content-[var(--inverse-surface-0)]"
        })), ee.createElement("div", {
            className: "flex flex-col text-truncate-split"
        }, ee.createElement("div", {
            className: "text-caption-medium content-inverse-default"
        }, r), i && ee.createElement("div", {
            className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
        }, i))))))
    }

    function df(e) {
        var t = e.children,
            n = e.asChild,
            r = e.className;
        return ee.createElement(c4, {
            asChild: n,
            className: r
        }, t)
    }
    dc.displayName = ds;
    var dh = function(e) {
            var t = e.title,
                n = e.description,
                r = e.position;
            return et().createElement(dd, {
                position: void 0 === r ? "top-center" : r,
                title: t,
                description: n
            }, et().createElement(df, {
                asChild: !0
            }, et().createElement("span", {
                role: "button",
                tabIndex: 0,
                "aria-label": t,
                className: "flex items-center content-muted",
                "data-testid": "label-tooltip-trigger"
            }, et().createElement(n$, {
                name: "icon-regular-circle-i",
                size: "Small"
            }))))
        },
        dp = {
            Standard: "bg-none",
            Contrast: "bg-shift-200",
            Utility: "bg-none"
        },
        dm = {
            Standard: "stroke-standard",
            Contrast: "stroke-none",
            Utility: "stroke-none"
        };

    function dv(e, t) {
        var n = eC(t, 2),
            r = n[0];
        return Math.min(n[1], Math.max(r, e))
    }
    var dg = ee.createContext(void 0);

    function dE(e) {
        var t = ee.useContext(dg);
        return e || t || "ltr"
    }
    var dy = ee.forwardRef(function(e, t) {
        return (0, nH.jsx)(rc.span, eU(eO({}, e), {
            ref: t,
            style: eO({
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
    dy.displayName = "VisuallyHidden";
    var db = [" ", "Enter", "ArrowUp", "ArrowDown"],
        dx = [" ", "Enter"],
        d_ = "Select",
        dA = eC((v = (m = eC(n8(p = d_ + "CollectionProvider"), 2))[0], g = m[1], y = (E = eC(v(p, {
            collectionRef: {
                current: null
            },
            itemMap: new Map
        }), 2))[0], b = E[1], (x = function(e) {
            var t = e.scope,
                n = e.children,
                r = et().useRef(null),
                i = et().useRef(new Map).current;
            return (0, nH.jsx)(y, {
                scope: t,
                itemMap: i,
                collectionRef: r,
                children: n
            })
        }).displayName = p, A = ru(_ = d_ + "CollectionSlot"), (C = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = n6(t, b(_, n).collectionRef);
            return (0, nH.jsx)(A, {
                ref: i,
                children: r
            })
        })).displayName = _, S = "data-radix-collection-item", P = ru(w = d_ + "CollectionItemSlot"), (T = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = nK(e, ["scope", "children"]),
                o = et().useRef(null),
                a = n6(t, o),
                u = b(w, n);
            return et().useEffect(function() {
                return u.itemMap.set(o, eO({
                        ref: o
                    }, i)),
                    function() {
                        u.itemMap.delete(o)
                    }
            }), (0, nH.jsx)(P, eU(eO({}, ep({}, S, "")), {
                ref: a,
                children: r
            }))
        })).displayName = w, [{
            Provider: x,
            Slot: C,
            ItemSlot: T
        }, function(e) {
            var t = b(d_ + "CollectionConsumer", e);
            return et().useCallback(function() {
                var e = t.collectionRef.current;
                if (!e) return [];
                var n = Array.from(e.querySelectorAll("[".concat(S, "]")));
                return Array.from(t.itemMap.values()).sort(function(e, t) {
                    return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                })
            }, [t.collectionRef, t.itemMap])
        }, g]), 3),
        dC = dA[0],
        dw = dA[1],
        dS = eC(n8(d_, [dA[2], sd]), 2),
        dP = dS[0];
    dS[1];
    var dT = sd(),
        dR = eC(dP(d_), 2),
        dN = dR[0],
        dI = dR[1],
        dD = eC(dP(d_), 2),
        dB = dD[0],
        dO = dD[1],
        dU = function(e) {
            var t = e.__scopeSelect,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                o = e.onOpenChange,
                a = e.value,
                u = e.defaultValue,
                l = e.onValueChange,
                s = e.dir,
                c = e.name,
                d = e.autoComplete,
                f = e.disabled,
                h = e.required,
                p = e.form,
                m = dT(t),
                v = eC(ee.useState(null), 2),
                g = v[0],
                E = v[1],
                y = eC(ee.useState(null), 2),
                b = y[0],
                x = y[1],
                _ = eC(ee.useState(!1), 2),
                A = _[0],
                C = _[1],
                w = dE(s),
                S = eC(ri({
                    prop: r,
                    defaultProp: i,
                    onChange: o
                }), 2),
                P = S[0],
                T = S[1],
                R = eC(ri({
                    prop: a,
                    defaultProp: u,
                    onChange: l
                }), 2),
                N = R[0],
                I = R[1],
                D = ee.useRef(null),
                B = !g || p || !!g.closest("form"),
                O = eC(ee.useState(new Set), 2),
                U = O[0],
                F = O[1],
                M = Array.from(U).map(function(e) {
                    return e.props.value
                }).join(";");
            return (0, nH.jsx)(sm, eU(eO({}, m), {
                children: (0, nH.jsxs)(dN, {
                    required: h,
                    scope: t,
                    trigger: g,
                    onTriggerChange: E,
                    valueNode: b,
                    onValueNodeChange: x,
                    valueNodeHasChildren: A,
                    onValueNodeHasChildrenChange: C,
                    contentId: rn(),
                    value: N,
                    onValueChange: I,
                    open: void 0 !== P && P,
                    onOpenChange: T,
                    dir: w,
                    triggerPointerDownPosRef: D,
                    disabled: f,
                    children: [(0, nH.jsx)(dC.Provider, {
                        scope: t,
                        children: (0, nH.jsx)(dB, {
                            scope: e.__scopeSelect,
                            onNativeOptionAdd: ee.useCallback(function(e) {
                                F(function(t) {
                                    return new Set(t).add(e)
                                })
                            }, []),
                            onNativeOptionRemove: ee.useCallback(function(e) {
                                F(function(t) {
                                    var n = new Set(t);
                                    return n.delete(e), n
                                })
                            }, []),
                            children: n
                        })
                    }), B ? (0, nH.jsxs)(fc, {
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
                        children: [void 0 === N ? (0, nH.jsx)("option", {
                            value: ""
                        }) : null, Array.from(U)]
                    }, M) : null]
                })
            }))
        };
    dU.displayName = d_;
    var dF = "SelectTrigger",
        dM = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.disabled,
                i = nK(e, ["__scopeSelect", "disabled"]),
                o = dT(n),
                a = dI(dF, n),
                u = a.disabled || void 0 !== r && r,
                l = n6(t, a.onTriggerChange),
                s = dw(n),
                c = ee.useRef("touch"),
                d = eC(fd(function(e) {
                    var t = s().filter(function(e) {
                            return !e.disabled
                        }),
                        n = t.find(function(e) {
                            return e.value === a.value
                        }),
                        r = ff(t, e, n);
                    void 0 !== r && a.onValueChange(r.value)
                }), 3),
                f = d[0],
                h = d[1],
                p = d[2],
                m = function(e) {
                    u || (a.onOpenChange(!0), p()), e && (a.triggerPointerDownPosRef.current = {
                        x: Math.round(e.pageX),
                        y: Math.round(e.pageY)
                    })
                };
            return (0, nH.jsx)(sg, eU(eO({
                asChild: !0
            }, o), {
                children: (0, nH.jsx)(rc.button, eU(eO({
                    type: "button",
                    role: "combobox",
                    "aria-controls": a.contentId,
                    "aria-expanded": a.open,
                    "aria-required": a.required,
                    "aria-autocomplete": "none",
                    dir: a.dir,
                    "data-state": a.open ? "open" : "closed",
                    disabled: u,
                    "data-disabled": u ? "" : void 0,
                    "data-placeholder": fs(a.value) ? "" : void 0
                }, i), {
                    ref: l,
                    onClick: n3(i.onClick, function(e) {
                        e.currentTarget.focus(), "mouse" !== c.current && m(e)
                    }),
                    onPointerDown: n3(i.onPointerDown, function(e) {
                        c.current = e.pointerType;
                        var t = e.target;
                        t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (m(e), e.preventDefault())
                    }),
                    onKeyDown: n3(i.onKeyDown, function(e) {
                        var t = "" !== f.current;
                        e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || h(e.key), (!t || " " !== e.key) && db.includes(e.key) && (m(), e.preventDefault())
                    })
                }))
            }))
        });
    dM.displayName = dF;
    var dL = "SelectValue",
        dk = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = (e.className, e.style, e.children),
                i = e.placeholder,
                o = nK(e, ["__scopeSelect", "className", "style", "children", "placeholder"]),
                a = dI(dL, n),
                u = a.onValueNodeHasChildrenChange,
                l = void 0 !== r,
                s = n6(t, a.onValueNodeChange);
            return n7(function() {
                u(l)
            }, [u, l]), (0, nH.jsx)(rc.span, eU(eO({}, o), {
                ref: s,
                style: {
                    pointerEvents: "none"
                },
                children: fs(a.value) ? (0, nH.jsx)(nH.Fragment, {
                    children: void 0 === i ? "" : i
                }) : r
            }))
        });
    dk.displayName = dL;
    var dH = ee.forwardRef(function(e, t) {
        e.__scopeSelect;
        var n = e.children,
            r = nK(e, ["__scopeSelect", "children"]);
        return (0, nH.jsx)(rc.span, eU(eO({
            "aria-hidden": !0
        }, r), {
            ref: t,
            children: n || "▼"
        }))
    });
    dH.displayName = "SelectIcon";
    var dj = function(e) {
        return (0, nH.jsx)(rd, eO({
            asChild: !0
        }, e))
    };
    dj.displayName = "SelectPortal";
    var dG = "SelectContent",
        dW = ee.forwardRef(function(e, t) {
            var n = dI(dG, e.__scopeSelect),
                r = eC(ee.useState(), 2),
                i = r[0],
                o = r[1];
            return (n7(function() {
                o(new DocumentFragment)
            }, []), n.open) ? (0, nH.jsx)(dY, eU(eO({}, e), {
                ref: t
            })) : i ? en.createPortal((0, nH.jsx)(dX, {
                scope: e.__scopeSelect,
                children: (0, nH.jsx)(dC.Slot, {
                    scope: e.__scopeSelect,
                    children: (0, nH.jsx)("div", {
                        children: e.children
                    })
                })
            }), i) : null
        });
    dW.displayName = dG;
    var dV = eC(dP(dG), 2),
        dX = dV[0],
        dz = dV[1],
        dK = ru("SelectContent.RemoveScroll"),
        dY = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.position,
                i = void 0 === r ? "item-aligned" : r,
                o = e.onCloseAutoFocus,
                a = e.onEscapeKeyDown,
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
                E = nK(e, ["__scopeSelect", "position", "onCloseAutoFocus", "onEscapeKeyDown", "onPointerDownOutside", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "avoidCollisions"]),
                y = dI(dG, n),
                b = eC(ee.useState(null), 2),
                x = b[0],
                _ = b[1],
                A = eC(ee.useState(null), 2),
                C = A[0],
                w = A[1],
                S = n6(t, function(e) {
                    return _(e)
                }),
                P = eC(ee.useState(null), 2),
                T = P[0],
                R = P[1],
                N = eC(ee.useState(null), 2),
                I = N[0],
                D = N[1],
                B = dw(n),
                O = eC(ee.useState(!1), 2),
                U = O[0],
                F = O[1],
                M = ee.useRef(!1);
            ee.useEffect(function() {
                if (x) return r6(x)
            }, [x]), (0, rp.useFocusGuards)();
            var L = ee.useCallback(function(e) {
                    var t = nQ(B().map(function(e) {
                            return e.ref.current
                        })),
                        n = t[0],
                        r = eC(t.slice(1).slice(-1), 1)[0],
                        i = document.activeElement,
                        o = !0,
                        a = !1,
                        u = void 0;
                    try {
                        for (var l, s = e[Symbol.iterator](); !(o = (l = s.next()).done); o = !0) {
                            var c = l.value;
                            if (c === i || (null == c || c.scrollIntoView({
                                    block: "nearest"
                                }), c === n && C && (C.scrollTop = 0), c === r && C && (C.scrollTop = C.scrollHeight), null == c || c.focus(), document.activeElement !== i)) return
                        }
                    } catch (e) {
                        a = !0, u = e
                    } finally {
                        try {
                            o || null == s.return || s.return()
                        } finally {
                            if (a) throw u
                        }
                    }
                }, [B, C]),
                k = ee.useCallback(function() {
                    return L([T, x])
                }, [L, T, x]);
            ee.useEffect(function() {
                U && k()
            }, [U, k]);
            var H = y.onOpenChange,
                j = y.triggerPointerDownPosRef;
            ee.useEffect(function() {
                if (x) {
                    var e = {
                            x: 0,
                            y: 0
                        },
                        t = function(t) {
                            var n, r, i, o;
                            e = {
                                x: Math.abs(Math.round(t.pageX) - (null != (n = null == (i = j.current) ? void 0 : i.x) ? n : 0)),
                                y: Math.abs(Math.round(t.pageY) - (null != (r = null == (o = j.current) ? void 0 : o.y) ? r : 0))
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
            }, [x, H, j]), ee.useEffect(function() {
                var e = function() {
                    return H(!1)
                };
                return window.addEventListener("blur", e), window.addEventListener("resize", e),
                    function() {
                        window.removeEventListener("blur", e), window.removeEventListener("resize", e)
                    }
            }, [H]);
            var G = eC(fd(function(e) {
                    var t = B().filter(function(e) {
                            return !e.disabled
                        }),
                        n = t.find(function(e) {
                            return e.ref.current === document.activeElement
                        }),
                        r = ff(t, e, n);
                    r && setTimeout(function() {
                        return r.ref.current.focus()
                    })
                }), 2),
                W = G[0],
                V = G[1],
                X = ee.useCallback(function(e, t, n) {
                    var r = !M.current && !n;
                    (void 0 !== y.value && y.value === t || r) && (R(e), r && (M.current = !0))
                }, [y.value]),
                z = ee.useCallback(function() {
                    return null == x ? void 0 : x.focus()
                }, [x]),
                K = ee.useCallback(function(e, t, n) {
                    var r = !M.current && !n;
                    (void 0 !== y.value && y.value === t || r) && D(e)
                }, [y.value]),
                Y = "popper" === i ? dZ : dq,
                q = Y === dZ ? {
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
            return (0, nH.jsx)(dX, {
                scope: n,
                content: x,
                viewport: C,
                onViewportChange: w,
                itemRefCallback: X,
                selectedItem: T,
                onItemLeave: z,
                itemTextRefCallback: K,
                focusSelectedItem: k,
                selectedItemText: I,
                position: i,
                isPositioned: U,
                searchRef: W,
                children: (0, nH.jsx)(r$, {
                    as: dK,
                    allowPinchZoom: !0,
                    children: (0, nH.jsx)(ra.FocusScope, {
                        asChild: !0,
                        trapped: y.open,
                        onMountAutoFocus: function(e) {
                            e.preventDefault()
                        },
                        onUnmountAutoFocus: n3(o, function(e) {
                            var t;
                            null == (t = y.trigger) || t.focus({
                                preventScroll: !0
                            }), e.preventDefault()
                        }),
                        children: (0, nH.jsx)(ro.DismissableLayer, {
                            asChild: !0,
                            disableOutsidePointerEvents: !0,
                            onEscapeKeyDown: a,
                            onPointerDownOutside: u,
                            onFocusOutside: function(e) {
                                return e.preventDefault()
                            },
                            onDismiss: function() {
                                return y.onOpenChange(!1)
                            },
                            children: (0, nH.jsx)(Y, eU(eO({
                                role: "listbox",
                                id: y.contentId,
                                "data-state": y.open ? "open" : "closed",
                                dir: y.dir,
                                onContextMenu: function(e) {
                                    return e.preventDefault()
                                }
                            }, E, q), {
                                onPlaced: function() {
                                    return F(!0)
                                },
                                ref: S,
                                style: eO({
                                    display: "flex",
                                    flexDirection: "column",
                                    outline: "none"
                                }, E.style),
                                onKeyDown: n3(E.onKeyDown, function(e) {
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
    dY.displayName = "SelectContentImpl";
    var dq = ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.onPlaced,
            i = nK(e, ["__scopeSelect", "onPlaced"]),
            o = dI(dG, n),
            a = dz(dG, n),
            u = eC(ee.useState(null), 2),
            l = u[0],
            s = u[1],
            c = eC(ee.useState(null), 2),
            d = c[0],
            f = c[1],
            h = n6(t, function(e) {
                return f(e)
            }),
            p = dw(n),
            m = ee.useRef(!1),
            v = ee.useRef(!0),
            g = a.viewport,
            E = a.selectedItem,
            y = a.selectedItemText,
            b = a.focusSelectedItem,
            x = ee.useCallback(function() {
                if (o.trigger && o.valueNode && l && d && g && E && y) {
                    var e = o.trigger.getBoundingClientRect(),
                        t = d.getBoundingClientRect(),
                        n = o.valueNode.getBoundingClientRect(),
                        i = y.getBoundingClientRect();
                    if ("rtl" !== o.dir) {
                        var a = i.left - t.left,
                            u = n.left - a,
                            s = e.left - u,
                            c = e.width + s,
                            f = Math.max(c, t.width),
                            h = dv(u, [10, Math.max(10, window.innerWidth - 10 - f)]);
                        l.style.minWidth = c + "px", l.style.left = h + "px"
                    } else {
                        var v = t.right - i.right,
                            b = window.innerWidth - n.right - v,
                            x = window.innerWidth - e.right - b,
                            _ = e.width + x,
                            A = Math.max(_, t.width),
                            C = dv(b, [10, Math.max(10, window.innerWidth - 10 - A)]);
                        l.style.minWidth = _ + "px", l.style.right = C + "px"
                    }
                    var w = p(),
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
                        F = parseInt(O.paddingBottom, 10),
                        M = e.top + e.height / 2 - 10,
                        L = E.offsetHeight / 2,
                        k = R + N + (E.offsetTop + L);
                    if (k <= M) {
                        var H = w.length > 0 && E === w[w.length - 1].ref.current;
                        l.style.bottom = "0px";
                        var j = Math.max(S - M, L + (H ? F : 0) + (d.clientHeight - g.offsetTop - g.offsetHeight) + I);
                        l.style.height = k + j + "px"
                    } else {
                        var G = w.length > 0 && E === w[0].ref.current;
                        l.style.top = "0px";
                        var W = Math.max(M, R + g.offsetTop + (G ? U : 0) + L);
                        l.style.height = W + (D - k) + "px", g.scrollTop = k - M + g.offsetTop
                    }
                    l.style.margin = "".concat(10, "px 0"), l.style.minHeight = B + "px", l.style.maxHeight = S + "px", null == r || r(), requestAnimationFrame(function() {
                        return m.current = !0
                    })
                }
            }, [p, o.trigger, o.valueNode, l, d, g, E, y, o.dir, r]);
        n7(function() {
            return x()
        }, [x]);
        var _ = eC(ee.useState(), 2),
            A = _[0],
            C = _[1];
        n7(function() {
            d && C(window.getComputedStyle(d).zIndex)
        }, [d]);
        var w = ee.useCallback(function(e) {
            e && !0 === v.current && (x(), null == b || b(), v.current = !1)
        }, [x, b]);
        return (0, nH.jsx)(dJ, {
            scope: n,
            contentWrapper: l,
            shouldExpandOnScrollRef: m,
            onScrollButtonChange: w,
            children: (0, nH.jsx)("div", {
                ref: s,
                style: {
                    display: "flex",
                    flexDirection: "column",
                    position: "fixed",
                    zIndex: A
                },
                children: (0, nH.jsx)(rc.div, eU(eO({}, i), {
                    ref: h,
                    style: eO({
                        boxSizing: "border-box",
                        maxHeight: "100%"
                    }, i.style)
                }))
            })
        })
    });
    dq.displayName = "SelectItemAlignedPosition";
    var dZ = ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.align,
            i = e.collisionPadding,
            o = nK(e, ["__scopeSelect", "align", "collisionPadding"]),
            a = dT(n);
        return (0, nH.jsx)(s_, eU(eO({}, a, o), {
            ref: t,
            align: void 0 === r ? "start" : r,
            collisionPadding: void 0 === i ? 10 : i,
            style: eO({
                boxSizing: "border-box"
            }, o.style, {
                "--radix-select-content-transform-origin": "var(--radix-popper-transform-origin)",
                "--radix-select-content-available-width": "var(--radix-popper-available-width)",
                "--radix-select-content-available-height": "var(--radix-popper-available-height)",
                "--radix-select-trigger-width": "var(--radix-popper-anchor-width)",
                "--radix-select-trigger-height": "var(--radix-popper-anchor-height)"
            })
        }))
    });
    dZ.displayName = "SelectPopperPosition";
    var dQ = eC(dP(dG, {}), 2),
        dJ = dQ[0],
        d$ = dQ[1],
        d0 = "SelectViewport",
        d1 = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.nonce,
                i = nK(e, ["__scopeSelect", "nonce"]),
                o = dz(d0, n),
                a = d$(d0, n),
                u = n6(t, o.onViewportChange),
                l = ee.useRef(0);
            return (0, nH.jsxs)(nH.Fragment, {
                children: [(0, nH.jsx)("style", {
                    dangerouslySetInnerHTML: {
                        __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                    },
                    nonce: r
                }), (0, nH.jsx)(dC.Slot, {
                    scope: n,
                    children: (0, nH.jsx)(rc.div, eU(eO({
                        "data-radix-select-viewport": "",
                        role: "presentation"
                    }, i), {
                        ref: u,
                        style: eO({
                            position: "relative",
                            flex: 1,
                            overflow: "hidden auto"
                        }, i.style),
                        onScroll: n3(i.onScroll, function(e) {
                            var t = e.currentTarget,
                                n = a.contentWrapper,
                                r = a.shouldExpandOnScrollRef;
                            if ((null == r ? void 0 : r.current) && n) {
                                var i = Math.abs(l.current - t.scrollTop);
                                if (i > 0) {
                                    var o = window.innerHeight - 20,
                                        u = Math.max(parseFloat(n.style.minHeight), parseFloat(n.style.height));
                                    if (u < o) {
                                        var s = u + i,
                                            c = Math.min(o, s),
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
    d1.displayName = d0;
    var d2 = "SelectGroup",
        d3 = eC(dP(d2), 2),
        d5 = d3[0],
        d4 = d3[1];
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nK(e, ["__scopeSelect"]),
            i = rn();
        return (0, nH.jsx)(d5, {
            scope: n,
            id: i,
            children: (0, nH.jsx)(rc.div, eU(eO({
                role: "group",
                "aria-labelledby": i
            }, r), {
                ref: t
            }))
        })
    }).displayName = d2;
    var d6 = "SelectLabel";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nK(e, ["__scopeSelect"]),
            i = d4(d6, n);
        return (0, nH.jsx)(rc.div, eU(eO({
            id: i.id
        }, r), {
            ref: t
        }))
    }).displayName = d6;
    var d8 = "SelectItem",
        d9 = eC(dP(d8), 2),
        d7 = d9[0],
        fe = d9[1],
        ft = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.value,
                i = e.disabled,
                o = void 0 !== i && i,
                a = e.textValue,
                u = nK(e, ["__scopeSelect", "value", "disabled", "textValue"]),
                l = dI(d8, n),
                s = dz(d8, n),
                c = l.value === r,
                d = eC(ee.useState(null != a ? a : ""), 2),
                f = d[0],
                h = d[1],
                p = eC(ee.useState(!1), 2),
                m = p[0],
                v = p[1],
                g = n6(t, function(e) {
                    var t;
                    return null == (t = s.itemRefCallback) ? void 0 : t.call(s, e, r, o)
                }),
                E = rn(),
                y = ee.useRef("touch"),
                b = function() {
                    o || (l.onValueChange(r), l.onOpenChange(!1))
                };
            if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
            return (0, nH.jsx)(d7, {
                scope: n,
                value: r,
                disabled: o,
                textId: E,
                isSelected: c,
                onItemTextChange: ee.useCallback(function(e) {
                    h(function(t) {
                        var n;
                        return t || (null != (n = null == e ? void 0 : e.textContent) ? n : "").trim()
                    })
                }, []),
                children: (0, nH.jsx)(dC.ItemSlot, {
                    scope: n,
                    value: r,
                    disabled: o,
                    textValue: f,
                    children: (0, nH.jsx)(rc.div, eU(eO({
                        role: "option",
                        "aria-labelledby": E,
                        "data-highlighted": m ? "" : void 0,
                        "aria-selected": c && m,
                        "data-state": c ? "checked" : "unchecked",
                        "aria-disabled": o || void 0,
                        "data-disabled": o ? "" : void 0,
                        tabIndex: o ? void 0 : -1
                    }, u), {
                        ref: g,
                        onFocus: n3(u.onFocus, function() {
                            return v(!0)
                        }),
                        onBlur: n3(u.onBlur, function() {
                            return v(!1)
                        }),
                        onClick: n3(u.onClick, function() {
                            "mouse" !== y.current && b()
                        }),
                        onPointerUp: n3(u.onPointerUp, function() {
                            "mouse" === y.current && b()
                        }),
                        onPointerDown: n3(u.onPointerDown, function(e) {
                            y.current = e.pointerType
                        }),
                        onPointerMove: n3(u.onPointerMove, function(e) {
                            if (y.current = e.pointerType, o) {
                                var t;
                                null == (t = s.onItemLeave) || t.call(s)
                            } else "mouse" === y.current && e.currentTarget.focus({
                                preventScroll: !0
                            })
                        }),
                        onPointerLeave: n3(u.onPointerLeave, function(e) {
                            if (e.currentTarget === document.activeElement) {
                                var t;
                                null == (t = s.onItemLeave) || t.call(s)
                            }
                        }),
                        onKeyDown: n3(u.onKeyDown, function(e) {
                            var t;
                            ((null == (t = s.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (dx.includes(e.key) && b(), " " === e.key && e.preventDefault())
                        })
                    }))
                })
            })
        });
    ft.displayName = d8;
    var fn = "SelectItemText",
        fr = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = (e.className, e.style, nK(e, ["__scopeSelect", "className", "style"])),
                i = dI(fn, n),
                o = dz(fn, n),
                a = fe(fn, n),
                u = dO(fn, n),
                l = eC(ee.useState(null), 2),
                s = l[0],
                c = l[1],
                d = n6(t, function(e) {
                    return c(e)
                }, a.onItemTextChange, function(e) {
                    var t;
                    return null == (t = o.itemTextRefCallback) ? void 0 : t.call(o, e, a.value, a.disabled)
                }),
                f = null == s ? void 0 : s.textContent,
                h = ee.useMemo(function() {
                    return (0, nH.jsx)("option", {
                        value: a.value,
                        disabled: a.disabled,
                        children: f
                    }, a.value)
                }, [a.disabled, a.value, f]),
                p = u.onNativeOptionAdd,
                m = u.onNativeOptionRemove;
            return n7(function() {
                return p(h),
                    function() {
                        return m(h)
                    }
            }, [p, m, h]), (0, nH.jsxs)(nH.Fragment, {
                children: [(0, nH.jsx)(rc.span, eU(eO({
                    id: a.textId
                }, r), {
                    ref: d
                })), a.isSelected && i.valueNode && !i.valueNodeHasChildren ? en.createPortal(r.children, i.valueNode) : null]
            })
        });
    fr.displayName = fn;
    var fi = "SelectItemIndicator";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nK(e, ["__scopeSelect"]);
        return fe(fi, n).isSelected ? (0, nH.jsx)(rc.span, eU(eO({
            "aria-hidden": !0
        }, r), {
            ref: t
        })) : null
    }).displayName = fi;
    var fo = "SelectScrollUpButton";
    ee.forwardRef(function(e, t) {
        var n = dz(fo, e.__scopeSelect),
            r = d$(fo, e.__scopeSelect),
            i = eC(ee.useState(!1), 2),
            o = i[0],
            a = i[1],
            u = n6(t, r.onScrollButtonChange);
        return n7(function() {
            if (n.viewport && n.isPositioned) {
                var e = function() {
                        a(t.scrollTop > 0)
                    },
                    t = n.viewport;
                return e(), t.addEventListener("scroll", e),
                    function() {
                        return t.removeEventListener("scroll", e)
                    }
            }
        }, [n.viewport, n.isPositioned]), o ? (0, nH.jsx)(fu, eU(eO({}, e), {
            ref: u,
            onAutoScroll: function() {
                var e = n.viewport,
                    t = n.selectedItem;
                e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
            }
        })) : null
    }).displayName = fo;
    var fa = "SelectScrollDownButton";
    ee.forwardRef(function(e, t) {
        var n = dz(fa, e.__scopeSelect),
            r = d$(fa, e.__scopeSelect),
            i = eC(ee.useState(!1), 2),
            o = i[0],
            a = i[1],
            u = n6(t, r.onScrollButtonChange);
        return n7(function() {
            if (n.viewport && n.isPositioned) {
                var e = function() {
                        var e = t.scrollHeight - t.clientHeight;
                        a(Math.ceil(t.scrollTop) < e)
                    },
                    t = n.viewport;
                return e(), t.addEventListener("scroll", e),
                    function() {
                        return t.removeEventListener("scroll", e)
                    }
            }
        }, [n.viewport, n.isPositioned]), o ? (0, nH.jsx)(fu, eU(eO({}, e), {
            ref: u,
            onAutoScroll: function() {
                var e = n.viewport,
                    t = n.selectedItem;
                e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
            }
        })) : null
    }).displayName = fa;
    var fu = ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.onAutoScroll,
            i = nK(e, ["__scopeSelect", "onAutoScroll"]),
            o = dz("SelectScrollButton", n),
            a = ee.useRef(null),
            u = dw(n),
            l = ee.useCallback(function() {
                null !== a.current && (window.clearInterval(a.current), a.current = null)
            }, []);
        return ee.useEffect(function() {
            return function() {
                return l()
            }
        }, [l]), n7(function() {
            var e, t = u().find(function(e) {
                return e.ref.current === document.activeElement
            });
            null == t || null == (e = t.ref.current) || e.scrollIntoView({
                block: "nearest"
            })
        }, [u]), (0, nH.jsx)(rc.div, eU(eO({
            "aria-hidden": !0
        }, i), {
            ref: t,
            style: eO({
                flexShrink: 0
            }, i.style),
            onPointerDown: n3(i.onPointerDown, function() {
                null === a.current && (a.current = window.setInterval(r, 50))
            }),
            onPointerMove: n3(i.onPointerMove, function() {
                var e;
                null == (e = o.onItemLeave) || e.call(o), null === a.current && (a.current = window.setInterval(r, 50))
            }),
            onPointerLeave: n3(i.onPointerLeave, function() {
                l()
            })
        }))
    });
    ee.forwardRef(function(e, t) {
        e.__scopeSelect;
        var n = nK(e, ["__scopeSelect"]);
        return (0, nH.jsx)(rc.div, eU(eO({
            "aria-hidden": !0
        }, n), {
            ref: t
        }))
    }).displayName = "SelectSeparator";
    var fl = "SelectArrow";

    function fs(e) {
        return "" === e || void 0 === e
    }
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nK(e, ["__scopeSelect"]),
            i = dT(n),
            o = dI(fl, n),
            a = dz(fl, n);
        return o.open && "popper" === a.position ? (0, nH.jsx)(sw, eU(eO({}, i, r), {
            ref: t
        })) : null
    }).displayName = fl;
    var fc = ee.forwardRef(function(e, t) {
        var n = e.value,
            r = nK(e, ["value"]),
            i = ee.useRef(null),
            o = n6(t, i),
            a = aK(n);
        return ee.useEffect(function() {
            var e = i.current,
                t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
            if (a !== n && t) {
                var r = new Event("change", {
                    bubbles: !0
                });
                t.call(e, n), e.dispatchEvent(r)
            }
        }, [a, n]), (0, nH.jsx)(dy, {
            asChild: !0,
            children: (0, nH.jsx)("select", eU(eO({}, r), {
                ref: o,
                defaultValue: n
            }))
        })
    });

    function fd(e) {
        var t = rr(e),
            n = ee.useRef(""),
            r = ee.useRef(0),
            i = ee.useCallback(function(e) {
                var i = n.current + e;
                t(i),
                    function e(t) {
                        n.current = t, window.clearTimeout(r.current), "" !== t && (r.current = window.setTimeout(function() {
                            return e("")
                        }, 1e3))
                    }(i)
            }, [t]),
            o = ee.useCallback(function() {
                n.current = "", window.clearTimeout(r.current)
            }, []);
        return ee.useEffect(function() {
            return function() {
                return window.clearTimeout(r.current)
            }
        }, []), [n, i, o]
    }

    function ff(e, t, n) {
        var r, i, o = t.length > 1 && Array.from(t).every(function(e) {
                return e === t[0]
            }) ? t[0] : t,
            a = n ? e.indexOf(n) : -1,
            u = (r = e, i = Math.max(a, 0), r.map(function(e, t) {
                return r[(i + t) % r.length]
            }));
        1 === o.length && (u = u.filter(function(e) {
            return e !== n
        }));
        var l = u.find(function(e) {
            return e.textValue.toLowerCase().startsWith(o.toLowerCase())
        });
        return l !== n ? l : void 0
    }
    fc.displayName = "BubbleSelect";
    var fh = (0, ee.createContext)(null),
        fp = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        fm = {
            XSmall: "padding-x-medium",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-large"
        },
        fv = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        fg = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        fE = {
            XSmall: "gap-xsmall",
            Small: "gap-small",
            Medium: "gap-small",
            Large: "gap-small"
        },
        fy = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        fb = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        };
    (0, ee.forwardRef)(function(e, t) {
        var n = e.label,
            r = e.labelTooltip,
            i = e.ariaLabelledBy,
            o = e.ariaLabel,
            a = e.className,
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
            E = aG(),
            y = (0, ee.useMemo)(function() {
                return {
                    size: u
                }
            }, [u]),
            b = n ? et().createElement("span", {
                id: E,
                className: nY(fv[u], "content-emphasis")
            }, n) : null;
        return et().createElement(fh.Provider, {
            value: y
        }, et().createElement("div", {
            className: nY("flex flex-col", f && ["opacity-[0.5]", "pointer-events-none"], fE[u], a)
        }, b && (r ? et().createElement("div", {
            className: "flex items-center gap-xsmall"
        }, b, et().createElement(dh, r)) : b), et().createElement(dU, {
            value: c,
            disabled: f,
            onValueChange: m,
            onOpenChange: v
        }, et().createElement(dM, {
            className: nY("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", dp[s], dm[s], fy[u], fb[u], fm[u], fg[u], h ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", void 0 === c ? "content-muted" : "content-default"),
            ref: t,
            "aria-labelledby": n ? E : i,
            "aria-label": o
        }, et().createElement(nZ, null), et().createElement("div", {
            className: "grow-1 text-truncate-split text-align-x-left"
        }, et().createElement(dk, {
            placeholder: d
        })), et().createElement(dH, {
            className: nY(fp[u], "icon icon-regular-chevron-large-down content-default")
        })), et().createElement(dj, null, et().createElement(dW, {
            position: "popper",
            className: "padding-y-small foundation-web-portal-zindex",
            style: {
                maxHeight: "var(--radix-select-content-available-height)"
            }
        }, g))), p && et().createElement("span", {
            className: nY("text-caption-small", {
                "content-system-alert": h,
                "content-default": !h
            })
        }, p)))
    }).displayName = "Dropdown";
    or(Map);
    var fx = "rovingFocusGroup.onEntryFocus",
        f_ = {
            bubbles: !1,
            cancelable: !0
        },
        fA = "RovingFocusGroup",
        fC = eC((I = (N = eC(n8(R = fA + "CollectionProvider"), 2))[0], D = N[1], O = (B = eC(I(R, {
            collectionRef: {
                current: null
            },
            itemMap: new Map
        }), 2))[0], U = B[1], (F = function(e) {
            var t = e.scope,
                n = e.children,
                r = et().useRef(null),
                i = et().useRef(new Map).current;
            return (0, nH.jsx)(O, {
                scope: t,
                itemMap: i,
                collectionRef: r,
                children: n
            })
        }).displayName = R, L = iD(M = fA + "CollectionSlot"), (k = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = n6(t, U(M, n).collectionRef);
            return (0, nH.jsx)(L, {
                ref: i,
                children: r
            })
        })).displayName = M, j = "data-radix-collection-item", G = iD(H = fA + "CollectionItemSlot"), (W = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = nK(e, ["scope", "children"]),
                o = et().useRef(null),
                a = n6(t, o),
                u = U(H, n);
            return et().useEffect(function() {
                return u.itemMap.set(o, eO({
                        ref: o
                    }, i)),
                    function() {
                        u.itemMap.delete(o)
                    }
            }), (0, nH.jsx)(G, eU(eO({}, ep({}, j, "")), {
                ref: a,
                children: r
            }))
        })).displayName = H, [{
            Provider: F,
            Slot: k,
            ItemSlot: W
        }, function(e) {
            var t = U(fA + "CollectionConsumer", e);
            return et().useCallback(function() {
                var e = t.collectionRef.current;
                if (!e) return [];
                var n = Array.from(e.querySelectorAll("[".concat(j, "]")));
                return Array.from(t.itemMap.values()).sort(function(e, t) {
                    return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                })
            }, [t.collectionRef, t.itemMap])
        }, D]), 3),
        fw = fC[0],
        fS = fC[1],
        fP = eC(n8(fA, [fC[2]]), 2),
        fT = fP[0];
    fP[1];
    var fR = eC(fT(fA), 2),
        fN = fR[0],
        fI = fR[1],
        fD = ee.forwardRef(function(e, t) {
            return (0, nH.jsx)(fw.Provider, {
                scope: e.__scopeRovingFocusGroup,
                children: (0, nH.jsx)(fw.Slot, {
                    scope: e.__scopeRovingFocusGroup,
                    children: (0, nH.jsx)(fB, eU(eO({}, e), {
                        ref: t
                    }))
                })
            })
        });
    fD.displayName = fA;
    var fB = ee.forwardRef(function(e, t) {
            var n = e.__scopeRovingFocusGroup,
                r = e.orientation,
                i = e.loop,
                o = e.dir,
                a = e.currentTabStopId,
                u = e.defaultCurrentTabStopId,
                l = e.onCurrentTabStopIdChange,
                s = e.onEntryFocus,
                c = e.preventScrollOnEntryFocus,
                d = void 0 !== c && c,
                f = nK(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                h = ee.useRef(null),
                p = n6(t, h),
                m = dE(o),
                v = eC(az({
                    prop: a,
                    defaultProp: null != u ? u : null,
                    onChange: l,
                    caller: fA
                }), 2),
                g = v[0],
                E = v[1],
                y = eC(ee.useState(!1), 2),
                b = y[0],
                x = y[1],
                _ = rr(s),
                A = fS(n),
                C = ee.useRef(!1),
                w = eC(ee.useState(0), 2),
                S = w[0],
                P = w[1];
            return ee.useEffect(function() {
                var e = h.current;
                if (e) return e.addEventListener(fx, _),
                    function() {
                        return e.removeEventListener(fx, _)
                    }
            }, [_]), (0, nH.jsx)(fN, {
                scope: n,
                orientation: r,
                dir: m,
                loop: void 0 !== i && i,
                currentTabStopId: g,
                onItemFocus: ee.useCallback(function(e) {
                    return E(e)
                }, [E]),
                onItemShiftTab: ee.useCallback(function() {
                    return x(!0)
                }, []),
                onFocusableItemAdd: ee.useCallback(function() {
                    return P(function(e) {
                        return e + 1
                    })
                }, []),
                onFocusableItemRemove: ee.useCallback(function() {
                    return P(function(e) {
                        return e - 1
                    })
                }, []),
                children: (0, nH.jsx)(iU.div, eU(eO({
                    tabIndex: b || 0 === S ? -1 : 0,
                    "data-orientation": r
                }, f), {
                    ref: p,
                    style: eO({
                        outline: "none"
                    }, e.style),
                    onMouseDown: aV(e.onMouseDown, function() {
                        C.current = !0
                    }),
                    onFocus: aV(e.onFocus, function(e) {
                        var t = !C.current;
                        if (e.target === e.currentTarget && t && !b) {
                            var n = new CustomEvent(fx, f_);
                            if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                var r = A().filter(function(e) {
                                    return e.focusable
                                });
                                fM([r.find(function(e) {
                                    return e.active
                                }), r.find(function(e) {
                                    return e.id === g
                                })].concat(eS(r)).filter(Boolean).map(function(e) {
                                    return e.ref.current
                                }), d)
                            }
                        }
                        C.current = !1
                    }),
                    onBlur: aV(e.onBlur, function() {
                        return x(!1)
                    })
                }))
            })
        }),
        fO = "RovingFocusGroupItem",
        fU = ee.forwardRef(function(e, t) {
            var n = e.__scopeRovingFocusGroup,
                r = e.focusable,
                i = void 0 === r || r,
                o = e.active,
                a = e.tabStopId,
                u = e.children,
                l = nK(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                s = rn(),
                c = a || s,
                d = fI(fO, n),
                f = d.currentTabStopId === c,
                h = fS(n),
                p = d.onFocusableItemAdd,
                m = d.onFocusableItemRemove,
                v = d.currentTabStopId;
            return ee.useEffect(function() {
                if (i) return p(),
                    function() {
                        return m()
                    }
            }, [i, p, m]), (0, nH.jsx)(fw.ItemSlot, {
                scope: n,
                id: c,
                focusable: i,
                active: void 0 !== o && o,
                children: (0, nH.jsx)(iU.span, eU(eO({
                    tabIndex: f ? 0 : -1,
                    "data-orientation": d.orientation
                }, l), {
                    ref: t,
                    onMouseDown: aV(e.onMouseDown, function(e) {
                        i ? d.onItemFocus(c) : e.preventDefault()
                    }),
                    onFocus: aV(e.onFocus, function() {
                        return d.onItemFocus(c)
                    }),
                    onKeyDown: aV(e.onKeyDown, function(e) {
                        if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                        if (e.target === e.currentTarget) {
                            var t = function(e, t, n) {
                                var r, i = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(i)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(i))) return fF[i]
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
                                    var r, i, o = n.indexOf(e.currentTarget);
                                    n = d.loop ? (r = n, i = o + 1, r.map(function(e, t) {
                                        return r[(i + t) % r.length]
                                    })) : n.slice(o + 1)
                                }
                                setTimeout(function() {
                                    return fM(n)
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
    fU.displayName = fO;
    var fF = {
        ArrowLeft: "prev",
        ArrowUp: "prev",
        ArrowRight: "next",
        ArrowDown: "next",
        PageUp: "first",
        Home: "first",
        PageDown: "last",
        End: "last"
    };

    function fM(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
            n = document.activeElement,
            r = !0,
            i = !1,
            o = void 0;
        try {
            for (var a, u = e[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                var l = a.value;
                if (l === n || (l.focus({
                        preventScroll: t
                    }), document.activeElement !== n)) return
            }
        } catch (e) {
            i = !0, o = e
        } finally {
            try {
                r || null == u.return || u.return()
            } finally {
                if (i) throw o
            }
        }
    }
    var fL = {
            XSmall: "radius-medium",
            Small: "radius-large",
            Medium: "radius-large",
            Large: "radius-large"
        },
        fk = {
            XSmall: "padding-x-medium",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-large"
        },
        fH = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-small",
            Medium: "padding-y-small",
            Large: "padding-y-medium"
        },
        fj = {
            XSmall: "gap-x-medium",
            Small: "gap-x-medium",
            Medium: "gap-x-medium",
            Large: "gap-x-large"
        },
        fG = {
            XSmall: "gap-y-xxsmall",
            Small: "gap-y-xxsmall",
            Medium: "gap-y-xsmall",
            Large: "gap-y-xsmall"
        },
        fW = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        fV = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        fX = (0, ee.createContext)(null),
        fz = function() {
            var e = (0, ee.useContext)(fX);
            if (!e) throw Error("Menu components must be used within a Menu");
            return e
        },
        fK = function(e) {
            var t, n = e.children,
                r = e.className,
                i = e.size,
                o = (0, ee.useContext)(fh),
                a = o ? "dropdown" : "standalone",
                u = null != (t = null != i ? i : null == o ? void 0 : o.size) ? t : "Medium",
                l = (0, ee.useMemo)(function() {
                    return {
                        size: u,
                        mode: a
                    }
                }, [u, a]),
                s = nY("foundation-web-menu bg-surface-100 stroke-standard stroke-default shadow-transient-high", fL[u], r),
                c = "standalone" === a ? et().createElement(fD, {
                    asChild: !0,
                    orientation: "vertical",
                    loop: !0
                }, et().createElement("div", {
                    role: "menu",
                    tabIndex: -1,
                    className: s
                }, n)) : et().createElement("div", {
                    className: s
                }, n);
            return et().createElement(fX.Provider, {
                value: l
            }, "dropdown" === a ? et().createElement(d1, {
                asChild: !0,
                style: {
                    width: "var(--radix-popper-anchor-width)"
                }
            }, c) : c)
        },
        fY = function(e) {
            var t, n = e.value,
                r = e.leading,
                i = e.title,
                o = e.description,
                a = e.trailing,
                u = e.disabled,
                l = e.className,
                s = e.onSelect,
                c = e.asChild,
                d = e.children,
                f = nK(e, ["value", "leading", "title", "description", "trailing", "disabled", "className", "onSelect", "asChild", "children"]),
                h = fz(),
                p = h.size,
                m = h.mode,
                v = nY(nq, "foundation-web-menu-item flex items-center content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full", fW[p], fk[p], fH[p], fj[p], fV[p], u && "opacity-[0.5]", u && "pointer-events-none", l),
                g = et().createElement("span", {
                    className: "foundation-web-menu-item-title text-no-wrap text-truncate-split content-emphasis"
                }, i);
            switch (m) {
                case "dropdown":
                    g = et().createElement(fr, {
                        asChild: !0
                    }, g);
                    break;
                case "standalone":
                    break;
                default:
                    console.error("Invalid menu mode:", m)
            }
            var E = et().createElement(et().Fragment, null, !u && et().createElement(nZ, null), r, et().createElement("div", {
                className: nY("grow-1 text-truncate-split flex flex-col", fG[p])
            }, g, o && et().createElement("div", {
                className: "foundation-web-menu-item-description content-muted"
            }, o)), a);
            if (c) {
                f.as;
                var y = nK(f, ["as"]),
                    b = et().Children.only(d),
                    x = void 0 === i && b.props.children;
                t = et().createElement(i$, eU(eO({}, y), {
                    role: "standalone" === m ? "menuitem" : void 0,
                    "aria-disabled": u || void 0,
                    className: v,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: u ? void 0 : s
                }), x ? et().cloneElement(b, {}, et().createElement(et().Fragment, null, !u && et().createElement(nZ, null), b.props.children)) : et().cloneElement(b, {}, E))
            } else if ("a" === f.as) {
                f.as;
                var _ = f.href,
                    A = nK(f, ["as", "href"]);
                t = et().createElement("a", eU(eO({}, A), {
                    role: "standalone" === m ? "menuitem" : void 0,
                    "aria-disabled": u,
                    href: u ? void 0 : _,
                    className: v,
                    style: {
                        outlineOffset: 0,
                        textDecoration: "none"
                    },
                    onClick: u ? void 0 : s
                }), E)
            } else {
                f.as;
                var C = nK(f, ["as"]);
                t = et().createElement("button", eU(eO({
                    type: "button"
                }, C), {
                    role: "standalone" === m ? "menuitem" : void 0,
                    "aria-disabled": u,
                    className: v,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: u ? void 0 : s
                }), E)
            }
            return "dropdown" === m ? et().createElement(ft, {
                value: n,
                disabled: u,
                asChild: !0
            }, t) : et().createElement(fU, {
                asChild: !0,
                focusable: !0,
                tabStopId: n
            }, t)
        },
        fq = window.Roblox["core-scripts"].guac,
        fZ = null;

    function fQ() {
        return fZ || (fZ = (0, fq.callBehaviour)("app-policy").catch(function() {
            return null
        })), fZ
    }
    var fJ = [t4, "Product", "Private Server", t8, "Place"],
        f$ = function(e) {
            var t = e.translate,
                n = e.assetType,
                r = fJ.includes(n),
                i = eC((0, ee.useState)(!1), 2),
                o = i[0],
                a = i[1];
            if ((0, ee.useEffect)(function() {
                    var e = !1;
                    return es(function() {
                            var e;
                            return em(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return [4, fQ()];
                                    case 1:
                                        return [2, {
                                            showMarketplace: (null == (e = t.sent()) ? void 0 : e.showInContextPersonalizedRecommendationsMarketplaceBuyRobux) === !0,
                                            showExperienceDetails: (null == e ? void 0 : e.showInContextPersonalizedRecommendationsExperienceDetailsBuyRobux) === !0
                                        }]
                                }
                            })
                        })().then(function(t) {
                            e || a(r ? t.showExperienceDetails : t.showMarketplace)
                        }).catch(function() {}),
                        function() {
                            e = !0
                        }
                }, [r]), !o) return null;
            var u = t("Action.ContentPersonalization") || "Content personalization";
            return (0, nH.jsxs)(s0, {
                children: [(0, nH.jsx)(s1, {
                    asChild: !0,
                    children: (0, nH.jsx)(ct, {
                        className: "bg-none shrink-0",
                        icon: "icon-regular-three-dots-horizontal",
                        ariaLabel: u,
                        variant: "Utility",
                        size: "Small"
                    })
                }), (0, nH.jsx)(s2, {
                    side: "bottom",
                    align: "end",
                    ariaLabel: u,
                    children: (0, nH.jsx)(fK, {
                        size: "Medium",
                        children: (0, nH.jsx)(fY, {
                            value: "personalized-recommendations",
                            as: "a",
                            href: "/my/account#!/personalized-recommendations",
                            title: u,
                            leading: (0, nH.jsx)(n$, {
                                name: "icon-regular-gear"
                            })
                        })
                    })
                })]
            })
        },
        f0 = function(e) {
            var t = e.robuxAmount,
                n = e.price;
            return (0, nH.jsx)("div", {
                className: "rounded-xxlarge radius-medium border padding-medium",
                style: {
                    borderColor: "var(--content-action-standard)"
                },
                children: (0, nH.jsxs)("div", {
                    className: "flex flex-row items-center justify-between gap-medium",
                    children: [(0, nH.jsxs)("div", {
                        className: "flex flex-row items-center",
                        children: [(0, nH.jsx)("span", {
                            className: "icon-robux-16x16"
                        }), (0, nH.jsx)("span", {
                            className: "text-heading-small margin-left-xsmall",
                            children: (0, nF.formatNumber)(t)
                        })]
                    }), (0, nH.jsx)("div", {
                        className: "text-label-large",
                        children: n
                    })]
                })
            })
        },
        f1 = function(e, t) {
            (0, ee.useEffect)(function() {
                t && aF("".concat("RenderTracking", "-").concat("Purchase", "-").concat(e))
            }, [t])
        },
        f2 = function(e) {
            var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, S, P, T, R, N, I, D, B, O, U, F, M, L = e.translate,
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
                en = e.collectibleItemId,
                er = e.rentalOptionDays,
                ei = e.isLimited,
                eo = e.packageLoading,
                ea = void 0 !== eo && eo,
                eu = e.onRefetchPackage,
                el = e.onAcceptOffers,
                ec = e.onDirectPurchase,
                ed = (0, ee.useCallback)(function(e) {
                    null == eu || eu(null != e ? e : k)
                }, [eu, k]),
                ef = (l = void 0 === (u = (a = {
                    collectibleItemId: void 0 === en ? null : en,
                    rentalOptionDays: void 0 === er ? null : er,
                    expectedPrice: k,
                    isLimitedItem: void 0 !== ei && ei,
                    open: Y,
                    onPriceResolved: ed
                }).collectibleItemId) ? null : u, c = void 0 === (s = a.rentalOptionDays) ? null : s, d = a.expectedPrice, f = a.isLimitedItem, p = void 0 !== (h = a.open) && h, m = a.onPriceResolved, v = null != d && d <= 0 || void 0 !== f && f, E = (g = eC((0, ee.useState)([]), 2))[0], y = g[1], b = (0, ee.useRef)([]), (0, ee.useEffect)(function() {
                    b.current = E
                }, [E]), _ = (x = eC((0, ee.useState)(), 2))[0], A = x[1], w = (C = eC((0, ee.useState)(void 0), 2))[0], S = C[1], T = (P = eC((0, ee.useState)(), 2))[0], R = P[1], I = (N = eC((0, ee.useState)(!1), 2))[0], D = N[1], B = (0, ee.useRef)(0), O = (0, ee.useRef)(m), (0, ee.useEffect)(function() {
                    O.current = m
                }, [m]), U = (0, ee.useCallback)(function(e) {
                    return es(function() {
                        var t, n, r, i, o, a, u, s, d, f;
                        return em(this, function(h) {
                            var p, m, g, E;
                            switch (h.label) {
                                case 0:
                                    if (!l || v) return [2];
                                    t = B.current + 1, B.current = t, D(!0), h.label = 1;
                                case 1:
                                    return h.trys.push([1, , 3, 4]), [4, (m = eO({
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
                                    } : {}), es(function() {
                                        var e, t, n;
                                        return em(this, function(r) {
                                            switch (r.label) {
                                                case 0:
                                                    e = {
                                                        url: "".concat(eH.EnvironmentUrls.apiGatewayUrl, "/marketplace-sales/v1/cart-pricing"),
                                                        withCredentials: !0
                                                    }, r.label = 1;
                                                case 1:
                                                    return r.trys.push([1, 3, , 4]), [4, nw.post(e, m)];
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
                                    return (null == (f = null != (n = null == (o = d.items) ? void 0 : o.find(function(e) {
                                        return e.collectibleItemId === l
                                    })) ? n : null == (a = d.items) ? void 0 : a[0]) ? void 0 : f.priceInRobux) != null && A(f.priceInRobux), S(null != (r = null == f ? void 0 : f.discountInformation) ? r : null), R((null == (u = d.savingsSummary) ? void 0 : u.trim()) || void 0), null == (s = O.current) || s.call(O, null != (i = null == f ? void 0 : f.priceInRobux) ? i : void 0), y(null != (E = null == (g = d.availableOffers) ? void 0 : g.reduce(function(e, t) {
                                        var n = null == (i = t.localizedDescription) ? void 0 : i.trim();
                                        if (t.offerId && n) {
                                            var r, i, o, a, u = (null == (a = t.expirationTimeUtc) ? void 0 : a.trim()) || void 0;
                                            e.push(eO({
                                                offerId: t.offerId,
                                                localizedText: (r = uY(u)) ? function(e, t) {
                                                    if (!(null == t ? void 0 : t.trim())) return e.trim();
                                                    var n, r, i = uK.exec(e),
                                                        o = null == i ? void 0 : i[1];
                                                    return null !== i && void 0 !== o && (n = o.toLocaleLowerCase(), 0 !== (r = t.toLocaleLowerCase().split(RegExp("[^\\u0041-\\u005A\\u0061-\\u007A\\u00AA\\u00B5\\u00BA\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02C1\\u02C6-\\u02D1\\u02E0-\\u02E4\\u02EC\\u02EE\\u0370-\\u0374\\u0376-\\u0377\\u037A-\\u037D\\u037F\\u0386\\u0388-\\u038A\\u038C\\u038E-\\u03A1\\u03A3-\\u03F5\\u03F7-\\u0481\\u048A-\\u052F\\u0531-\\u0556\\u0559\\u0560-\\u0588\\u05D0-\\u05EA\\u05EF-\\u05F2\\u0620-\\u064A\\u066E-\\u066F\\u0671-\\u06D3\\u06D5\\u06E5-\\u06E6\\u06EE-\\u06EF\\u06FA-\\u06FC\\u06FF\\u0710\\u0712-\\u072F\\u074D-\\u07A5\\u07B1\\u07CA-\\u07EA\\u07F4-\\u07F5\\u07FA\\u0800-\\u0815\\u081A\\u0824\\u0828\\u0840-\\u0858\\u0860-\\u086A\\u0870-\\u0887\\u0889-\\u088F\\u08A0-\\u08C9\\u0904-\\u0939\\u093D\\u0950\\u0958-\\u0961\\u0971-\\u0980\\u0985-\\u098C\\u098F-\\u0990\\u0993-\\u09A8\\u09AA-\\u09B0\\u09B2\\u09B6-\\u09B9\\u09BD\\u09CE\\u09DC-\\u09DD\\u09DF-\\u09E1\\u09F0-\\u09F1\\u09FC\\u0A05-\\u0A0A\\u0A0F-\\u0A10\\u0A13-\\u0A28\\u0A2A-\\u0A30\\u0A32-\\u0A33\\u0A35-\\u0A36\\u0A38-\\u0A39\\u0A59-\\u0A5C\\u0A5E\\u0A72-\\u0A74\\u0A85-\\u0A8D\\u0A8F-\\u0A91\\u0A93-\\u0AA8\\u0AAA-\\u0AB0\\u0AB2-\\u0AB3\\u0AB5-\\u0AB9\\u0ABD\\u0AD0\\u0AE0-\\u0AE1\\u0AF9\\u0B05-\\u0B0C\\u0B0F-\\u0B10\\u0B13-\\u0B28\\u0B2A-\\u0B30\\u0B32-\\u0B33\\u0B35-\\u0B39\\u0B3D\\u0B5C-\\u0B5D\\u0B5F-\\u0B61\\u0B71\\u0B83\\u0B85-\\u0B8A\\u0B8E-\\u0B90\\u0B92-\\u0B95\\u0B99-\\u0B9A\\u0B9C\\u0B9E-\\u0B9F\\u0BA3-\\u0BA4\\u0BA8-\\u0BAA\\u0BAE-\\u0BB9\\u0BD0\\u0C05-\\u0C0C\\u0C0E-\\u0C10\\u0C12-\\u0C28\\u0C2A-\\u0C39\\u0C3D\\u0C58-\\u0C5A\\u0C5C-\\u0C5D\\u0C60-\\u0C61\\u0C80\\u0C85-\\u0C8C\\u0C8E-\\u0C90\\u0C92-\\u0CA8\\u0CAA-\\u0CB3\\u0CB5-\\u0CB9\\u0CBD\\u0CDC-\\u0CDE\\u0CE0-\\u0CE1\\u0CF1-\\u0CF2\\u0D04-\\u0D0C\\u0D0E-\\u0D10\\u0D12-\\u0D3A\\u0D3D\\u0D4E\\u0D54-\\u0D56\\u0D5F-\\u0D61\\u0D7A-\\u0D7F\\u0D85-\\u0D96\\u0D9A-\\u0DB1\\u0DB3-\\u0DBB\\u0DBD\\u0DC0-\\u0DC6\\u0E01-\\u0E30\\u0E32-\\u0E33\\u0E40-\\u0E46\\u0E81-\\u0E82\\u0E84\\u0E86-\\u0E8A\\u0E8C-\\u0EA3\\u0EA5\\u0EA7-\\u0EB0\\u0EB2-\\u0EB3\\u0EBD\\u0EC0-\\u0EC4\\u0EC6\\u0EDC-\\u0EDF\\u0F00\\u0F40-\\u0F47\\u0F49-\\u0F6C\\u0F88-\\u0F8C\\u1000-\\u102A\\u103F\\u1050-\\u1055\\u105A-\\u105D\\u1061\\u1065-\\u1066\\u106E-\\u1070\\u1075-\\u1081\\u108E\\u10A0-\\u10C5\\u10C7\\u10CD\\u10D0-\\u10FA\\u10FC-\\u1248\\u124A-\\u124D\\u1250-\\u1256\\u1258\\u125A-\\u125D\\u1260-\\u1288\\u128A-\\u128D\\u1290-\\u12B0\\u12B2-\\u12B5\\u12B8-\\u12BE\\u12C0\\u12C2-\\u12C5\\u12C8-\\u12D6\\u12D8-\\u1310\\u1312-\\u1315\\u1318-\\u135A\\u1380-\\u138F\\u13A0-\\u13F5\\u13F8-\\u13FD\\u1401-\\u166C\\u166F-\\u167F\\u1681-\\u169A\\u16A0-\\u16EA\\u16F1-\\u16F8\\u1700-\\u1711\\u171F-\\u1731\\u1740-\\u1751\\u1760-\\u176C\\u176E-\\u1770\\u1780-\\u17B3\\u17D7\\u17DC\\u1820-\\u1878\\u1880-\\u1884\\u1887-\\u18A8\\u18AA\\u18B0-\\u18F5\\u1900-\\u191E\\u1950-\\u196D\\u1970-\\u1974\\u1980-\\u19AB\\u19B0-\\u19C9\\u1A00-\\u1A16\\u1A20-\\u1A54\\u1AA7\\u1B05-\\u1B33\\u1B45-\\u1B4C\\u1B83-\\u1BA0\\u1BAE-\\u1BAF\\u1BBA-\\u1BE5\\u1C00-\\u1C23\\u1C4D-\\u1C4F\\u1C5A-\\u1C7D\\u1C80-\\u1C8A\\u1C90-\\u1CBA\\u1CBD-\\u1CBF\\u1CE9-\\u1CEC\\u1CEE-\\u1CF3\\u1CF5-\\u1CF6\\u1CFA\\u1D00-\\u1DBF\\u1E00-\\u1F15\\u1F18-\\u1F1D\\u1F20-\\u1F45\\u1F48-\\u1F4D\\u1F50-\\u1F57\\u1F59\\u1F5B\\u1F5D\\u1F5F-\\u1F7D\\u1F80-\\u1FB4\\u1FB6-\\u1FBC\\u1FBE\\u1FC2-\\u1FC4\\u1FC6-\\u1FCC\\u1FD0-\\u1FD3\\u1FD6-\\u1FDB\\u1FE0-\\u1FEC\\u1FF2-\\u1FF4\\u1FF6-\\u1FFC\\u2071\\u207F\\u2090-\\u209C\\u2102\\u2107\\u210A-\\u2113\\u2115\\u2119-\\u211D\\u2124\\u2126\\u2128\\u212A-\\u212D\\u212F-\\u2139\\u213C-\\u213F\\u2145-\\u2149\\u214E\\u2183-\\u2184\\u2C00-\\u2CE4\\u2CEB-\\u2CEE\\u2CF2-\\u2CF3\\u2D00-\\u2D25\\u2D27\\u2D2D\\u2D30-\\u2D67\\u2D6F\\u2D80-\\u2D96\\u2DA0-\\u2DA6\\u2DA8-\\u2DAE\\u2DB0-\\u2DB6\\u2DB8-\\u2DBE\\u2DC0-\\u2DC6\\u2DC8-\\u2DCE\\u2DD0-\\u2DD6\\u2DD8-\\u2DDE\\u2E2F\\u3005-\\u3006\\u3031-\\u3035\\u303B-\\u303C\\u3041-\\u3096\\u309D-\\u309F\\u30A1-\\u30FA\\u30FC-\\u30FF\\u3105-\\u312F\\u3131-\\u318E\\u31A0-\\u31BF\\u31F0-\\u31FF\\u3400-\\u4DBF\\u4E00-\\uA48C\\uA4D0-\\uA4FD\\uA500-\\uA60C\\uA610-\\uA61F\\uA62A-\\uA62B\\uA640-\\uA66E\\uA67F-\\uA69D\\uA6A0-\\uA6E5\\uA717-\\uA71F\\uA722-\\uA788\\uA78B-\\uA7DC\\uA7F1-\\uA801\\uA803-\\uA805\\uA807-\\uA80A\\uA80C-\\uA822\\uA840-\\uA873\\uA882-\\uA8B3\\uA8F2-\\uA8F7\\uA8FB\\uA8FD-\\uA8FE\\uA90A-\\uA925\\uA930-\\uA946\\uA960-\\uA97C\\uA984-\\uA9B2\\uA9CF\\uA9E0-\\uA9E4\\uA9E6-\\uA9EF\\uA9FA-\\uA9FE\\uAA00-\\uAA28\\uAA40-\\uAA42\\uAA44-\\uAA4B\\uAA60-\\uAA76\\uAA7A\\uAA7E-\\uAAAF\\uAAB1\\uAAB5-\\uAAB6\\uAAB9-\\uAABD\\uAAC0\\uAAC2\\uAADB-\\uAADD\\uAAE0-\\uAAEA\\uAAF2-\\uAAF4\\uAB01-\\uAB06\\uAB09-\\uAB0E\\uAB11-\\uAB16\\uAB20-\\uAB26\\uAB28-\\uAB2E\\uAB30-\\uAB5A\\uAB5C-\\uAB69\\uAB70-\\uABE2\\uAC00-\\uD7A3\\uD7B0-\\uD7C6\\uD7CB-\\uD7FB\\uF900-\\uFA6D\\uFA70-\\uFAD9\\uFB00-\\uFB06\\uFB13-\\uFB17\\uFB1D\\uFB1F-\\uFB28\\uFB2A-\\uFB36\\uFB38-\\uFB3C\\uFB3E\\uFB40-\\uFB41\\uFB43-\\uFB44\\uFB46-\\uFBB1\\uFBD3-\\uFD3D\\uFD50-\\uFD8F\\uFD92-\\uFDC7\\uFDF0-\\uFDFB\\uFE70-\\uFE74\\uFE76-\\uFEFC\\uFF21-\\uFF3A\\uFF41-\\uFF5A\\uFF66-\\uFFBE\\uFFC2-\\uFFC7\\uFFCA-\\uFFCF\\uFFD2-\\uFFD7\\uFFDA-\\uFFDC\\u{10000}-\\u{1000B}\\u{1000D}-\\u{10026}\\u{10028}-\\u{1003A}\\u{1003C}-\\u{1003D}\\u{1003F}-\\u{1004D}\\u{10050}-\\u{1005D}\\u{10080}-\\u{100FA}\\u{10280}-\\u{1029C}\\u{102A0}-\\u{102D0}\\u{10300}-\\u{1031F}\\u{1032D}-\\u{10340}\\u{10342}-\\u{10349}\\u{10350}-\\u{10375}\\u{10380}-\\u{1039D}\\u{103A0}-\\u{103C3}\\u{103C8}-\\u{103CF}\\u{10400}-\\u{1049D}\\u{104B0}-\\u{104D3}\\u{104D8}-\\u{104FB}\\u{10500}-\\u{10527}\\u{10530}-\\u{10563}\\u{10570}-\\u{1057A}\\u{1057C}-\\u{1058A}\\u{1058C}-\\u{10592}\\u{10594}-\\u{10595}\\u{10597}-\\u{105A1}\\u{105A3}-\\u{105B1}\\u{105B3}-\\u{105B9}\\u{105BB}-\\u{105BC}\\u{105C0}-\\u{105F3}\\u{10600}-\\u{10736}\\u{10740}-\\u{10755}\\u{10760}-\\u{10767}\\u{10780}-\\u{10785}\\u{10787}-\\u{107B0}\\u{107B2}-\\u{107BA}\\u{10800}-\\u{10805}\\u{10808}\\u{1080A}-\\u{10835}\\u{10837}-\\u{10838}\\u{1083C}\\u{1083F}-\\u{10855}\\u{10860}-\\u{10876}\\u{10880}-\\u{1089E}\\u{108E0}-\\u{108F2}\\u{108F4}-\\u{108F5}\\u{10900}-\\u{10915}\\u{10920}-\\u{10939}\\u{10940}-\\u{10959}\\u{10980}-\\u{109B7}\\u{109BE}-\\u{109BF}\\u{10A00}\\u{10A10}-\\u{10A13}\\u{10A15}-\\u{10A17}\\u{10A19}-\\u{10A35}\\u{10A60}-\\u{10A7C}\\u{10A80}-\\u{10A9C}\\u{10AC0}-\\u{10AC7}\\u{10AC9}-\\u{10AE4}\\u{10B00}-\\u{10B35}\\u{10B40}-\\u{10B55}\\u{10B60}-\\u{10B72}\\u{10B80}-\\u{10B91}\\u{10C00}-\\u{10C48}\\u{10C80}-\\u{10CB2}\\u{10CC0}-\\u{10CF2}\\u{10D00}-\\u{10D23}\\u{10D4A}-\\u{10D65}\\u{10D6F}-\\u{10D85}\\u{10E80}-\\u{10EA9}\\u{10EB0}-\\u{10EB1}\\u{10EC2}-\\u{10EC7}\\u{10F00}-\\u{10F1C}\\u{10F27}\\u{10F30}-\\u{10F45}\\u{10F70}-\\u{10F81}\\u{10FB0}-\\u{10FC4}\\u{10FE0}-\\u{10FF6}\\u{11003}-\\u{11037}\\u{11071}-\\u{11072}\\u{11075}\\u{11083}-\\u{110AF}\\u{110D0}-\\u{110E8}\\u{11103}-\\u{11126}\\u{11144}\\u{11147}\\u{11150}-\\u{11172}\\u{11176}\\u{11183}-\\u{111B2}\\u{111C1}-\\u{111C4}\\u{111DA}\\u{111DC}\\u{11200}-\\u{11211}\\u{11213}-\\u{1122B}\\u{1123F}-\\u{11240}\\u{11280}-\\u{11286}\\u{11288}\\u{1128A}-\\u{1128D}\\u{1128F}-\\u{1129D}\\u{1129F}-\\u{112A8}\\u{112B0}-\\u{112DE}\\u{11305}-\\u{1130C}\\u{1130F}-\\u{11310}\\u{11313}-\\u{11328}\\u{1132A}-\\u{11330}\\u{11332}-\\u{11333}\\u{11335}-\\u{11339}\\u{1133D}\\u{11350}\\u{1135D}-\\u{11361}\\u{11380}-\\u{11389}\\u{1138B}\\u{1138E}\\u{11390}-\\u{113B5}\\u{113B7}\\u{113D1}\\u{113D3}\\u{11400}-\\u{11434}\\u{11447}-\\u{1144A}\\u{1145F}-\\u{11461}\\u{11480}-\\u{114AF}\\u{114C4}-\\u{114C5}\\u{114C7}\\u{11580}-\\u{115AE}\\u{115D8}-\\u{115DB}\\u{11600}-\\u{1162F}\\u{11644}\\u{11680}-\\u{116AA}\\u{116B8}\\u{11700}-\\u{1171A}\\u{11740}-\\u{11746}\\u{11800}-\\u{1182B}\\u{118A0}-\\u{118DF}\\u{118FF}-\\u{11906}\\u{11909}\\u{1190C}-\\u{11913}\\u{11915}-\\u{11916}\\u{11918}-\\u{1192F}\\u{1193F}\\u{11941}\\u{119A0}-\\u{119A7}\\u{119AA}-\\u{119D0}\\u{119E1}\\u{119E3}\\u{11A00}\\u{11A0B}-\\u{11A32}\\u{11A3A}\\u{11A50}\\u{11A5C}-\\u{11A89}\\u{11A9D}\\u{11AB0}-\\u{11AF8}\\u{11BC0}-\\u{11BE0}\\u{11C00}-\\u{11C08}\\u{11C0A}-\\u{11C2E}\\u{11C40}\\u{11C72}-\\u{11C8F}\\u{11D00}-\\u{11D06}\\u{11D08}-\\u{11D09}\\u{11D0B}-\\u{11D30}\\u{11D46}\\u{11D60}-\\u{11D65}\\u{11D67}-\\u{11D68}\\u{11D6A}-\\u{11D89}\\u{11D98}\\u{11DB0}-\\u{11DDB}\\u{11EE0}-\\u{11EF2}\\u{11F02}\\u{11F04}-\\u{11F10}\\u{11F12}-\\u{11F33}\\u{11FB0}\\u{12000}-\\u{12399}\\u{12480}-\\u{12543}\\u{12F90}-\\u{12FF0}\\u{13000}-\\u{1342F}\\u{13441}-\\u{13446}\\u{13460}-\\u{143FA}\\u{14400}-\\u{14646}\\u{16100}-\\u{1611D}\\u{16800}-\\u{16A38}\\u{16A40}-\\u{16A5E}\\u{16A70}-\\u{16ABE}\\u{16AD0}-\\u{16AED}\\u{16B00}-\\u{16B2F}\\u{16B40}-\\u{16B43}\\u{16B63}-\\u{16B77}\\u{16B7D}-\\u{16B8F}\\u{16D40}-\\u{16D6C}\\u{16E40}-\\u{16E7F}\\u{16EA0}-\\u{16EB8}\\u{16EBB}-\\u{16ED3}\\u{16F00}-\\u{16F4A}\\u{16F50}\\u{16F93}-\\u{16F9F}\\u{16FE0}-\\u{16FE1}\\u{16FE3}\\u{16FF2}-\\u{16FF3}\\u{17000}-\\u{18CD5}\\u{18CFF}-\\u{18D1E}\\u{18D80}-\\u{18DF2}\\u{1AFF0}-\\u{1AFF3}\\u{1AFF5}-\\u{1AFFB}\\u{1AFFD}-\\u{1AFFE}\\u{1B000}-\\u{1B122}\\u{1B132}\\u{1B150}-\\u{1B152}\\u{1B155}\\u{1B164}-\\u{1B167}\\u{1B170}-\\u{1B2FB}\\u{1BC00}-\\u{1BC6A}\\u{1BC70}-\\u{1BC7C}\\u{1BC80}-\\u{1BC88}\\u{1BC90}-\\u{1BC99}\\u{1D400}-\\u{1D454}\\u{1D456}-\\u{1D49C}\\u{1D49E}-\\u{1D49F}\\u{1D4A2}\\u{1D4A5}-\\u{1D4A6}\\u{1D4A9}-\\u{1D4AC}\\u{1D4AE}-\\u{1D4B9}\\u{1D4BB}\\u{1D4BD}-\\u{1D4C3}\\u{1D4C5}-\\u{1D505}\\u{1D507}-\\u{1D50A}\\u{1D50D}-\\u{1D514}\\u{1D516}-\\u{1D51C}\\u{1D51E}-\\u{1D539}\\u{1D53B}-\\u{1D53E}\\u{1D540}-\\u{1D544}\\u{1D546}\\u{1D54A}-\\u{1D550}\\u{1D552}-\\u{1D6A5}\\u{1D6A8}-\\u{1D6C0}\\u{1D6C2}-\\u{1D6DA}\\u{1D6DC}-\\u{1D6FA}\\u{1D6FC}-\\u{1D714}\\u{1D716}-\\u{1D734}\\u{1D736}-\\u{1D74E}\\u{1D750}-\\u{1D76E}\\u{1D770}-\\u{1D788}\\u{1D78A}-\\u{1D7A8}\\u{1D7AA}-\\u{1D7C2}\\u{1D7C4}-\\u{1D7CB}\\u{1DF00}-\\u{1DF1E}\\u{1DF25}-\\u{1DF2A}\\u{1E030}-\\u{1E06D}\\u{1E100}-\\u{1E12C}\\u{1E137}-\\u{1E13D}\\u{1E14E}\\u{1E290}-\\u{1E2AD}\\u{1E2C0}-\\u{1E2EB}\\u{1E4D0}-\\u{1E4EB}\\u{1E5D0}-\\u{1E5ED}\\u{1E5F0}\\u{1E6C0}-\\u{1E6DE}\\u{1E6E0}-\\u{1E6E2}\\u{1E6E4}-\\u{1E6E5}\\u{1E6E7}-\\u{1E6ED}\\u{1E6F0}-\\u{1E6F4}\\u{1E6FE}-\\u{1E6FF}\\u{1E7E0}-\\u{1E7E6}\\u{1E7E8}-\\u{1E7EB}\\u{1E7ED}-\\u{1E7EE}\\u{1E7F0}-\\u{1E7FE}\\u{1E800}-\\u{1E8C4}\\u{1E900}-\\u{1E943}\\u{1E94B}\\u{1EE00}-\\u{1EE03}\\u{1EE05}-\\u{1EE1F}\\u{1EE21}-\\u{1EE22}\\u{1EE24}\\u{1EE27}\\u{1EE29}-\\u{1EE32}\\u{1EE34}-\\u{1EE37}\\u{1EE39}\\u{1EE3B}\\u{1EE42}\\u{1EE47}\\u{1EE49}\\u{1EE4B}\\u{1EE4D}-\\u{1EE4F}\\u{1EE51}-\\u{1EE52}\\u{1EE54}\\u{1EE57}\\u{1EE59}\\u{1EE5B}\\u{1EE5D}\\u{1EE5F}\\u{1EE61}-\\u{1EE62}\\u{1EE64}\\u{1EE67}-\\u{1EE6A}\\u{1EE6C}-\\u{1EE72}\\u{1EE74}-\\u{1EE77}\\u{1EE79}-\\u{1EE7C}\\u{1EE7E}\\u{1EE80}-\\u{1EE89}\\u{1EE8B}-\\u{1EE9B}\\u{1EEA1}-\\u{1EEA3}\\u{1EEA5}-\\u{1EEA9}\\u{1EEAB}-\\u{1EEBB}\\u{20000}-\\u{2A6DF}\\u{2A700}-\\u{2B81D}\\u{2B820}-\\u{2CEAD}\\u{2CEB0}-\\u{2EBE0}\\u{2EBF0}-\\u{2EE5D}\\u{2F800}-\\u{2FA1D}\\u{30000}-\\u{3134A}\\u{31350}-\\u{33479}\\u0030-\\u0039\\u00B2-\\u00B3\\u00B9\\u00BC-\\u00BE\\u0660-\\u0669\\u06F0-\\u06F9\\u07C0-\\u07C9\\u0966-\\u096F\\u09E6-\\u09EF\\u09F4-\\u09F9\\u0A66-\\u0A6F\\u0AE6-\\u0AEF\\u0B66-\\u0B6F\\u0B72-\\u0B77\\u0BE6-\\u0BF2\\u0C66-\\u0C6F\\u0C78-\\u0C7E\\u0CE6-\\u0CEF\\u0D58-\\u0D5E\\u0D66-\\u0D78\\u0DE6-\\u0DEF\\u0E50-\\u0E59\\u0ED0-\\u0ED9\\u0F20-\\u0F33\\u1040-\\u1049\\u1090-\\u1099\\u1369-\\u137C\\u16EE-\\u16F0\\u17E0-\\u17E9\\u17F0-\\u17F9\\u1810-\\u1819\\u1946-\\u194F\\u19D0-\\u19DA\\u1A80-\\u1A89\\u1A90-\\u1A99\\u1B50-\\u1B59\\u1BB0-\\u1BB9\\u1C40-\\u1C49\\u1C50-\\u1C59\\u2070\\u2074-\\u2079\\u2080-\\u2089\\u2150-\\u2182\\u2185-\\u2189\\u2460-\\u249B\\u24EA-\\u24FF\\u2776-\\u2793\\u2CFD\\u3007\\u3021-\\u3029\\u3038-\\u303A\\u3192-\\u3195\\u3220-\\u3229\\u3248-\\u324F\\u3251-\\u325F\\u3280-\\u3289\\u32B1-\\u32BF\\uA620-\\uA629\\uA6E6-\\uA6EF\\uA830-\\uA835\\uA8D0-\\uA8D9\\uA900-\\uA909\\uA9D0-\\uA9D9\\uA9F0-\\uA9F9\\uAA50-\\uAA59\\uABF0-\\uABF9\\uFF10-\\uFF19\\u{10107}-\\u{10133}\\u{10140}-\\u{10178}\\u{1018A}-\\u{1018B}\\u{102E1}-\\u{102FB}\\u{10320}-\\u{10323}\\u{10341}\\u{1034A}\\u{103D1}-\\u{103D5}\\u{104A0}-\\u{104A9}\\u{10858}-\\u{1085F}\\u{10879}-\\u{1087F}\\u{108A7}-\\u{108AF}\\u{108FB}-\\u{108FF}\\u{10916}-\\u{1091B}\\u{109BC}-\\u{109BD}\\u{109C0}-\\u{109CF}\\u{109D2}-\\u{109FF}\\u{10A40}-\\u{10A48}\\u{10A7D}-\\u{10A7E}\\u{10A9D}-\\u{10A9F}\\u{10AEB}-\\u{10AEF}\\u{10B58}-\\u{10B5F}\\u{10B78}-\\u{10B7F}\\u{10BA9}-\\u{10BAF}\\u{10CFA}-\\u{10CFF}\\u{10D30}-\\u{10D39}\\u{10D40}-\\u{10D49}\\u{10E60}-\\u{10E7E}\\u{10F1D}-\\u{10F26}\\u{10F51}-\\u{10F54}\\u{10FC5}-\\u{10FCB}\\u{11052}-\\u{1106F}\\u{110F0}-\\u{110F9}\\u{11136}-\\u{1113F}\\u{111D0}-\\u{111D9}\\u{111E1}-\\u{111F4}\\u{112F0}-\\u{112F9}\\u{11450}-\\u{11459}\\u{114D0}-\\u{114D9}\\u{11650}-\\u{11659}\\u{116C0}-\\u{116C9}\\u{116D0}-\\u{116E3}\\u{11730}-\\u{1173B}\\u{118E0}-\\u{118F2}\\u{11950}-\\u{11959}\\u{11BF0}-\\u{11BF9}\\u{11C50}-\\u{11C6C}\\u{11D50}-\\u{11D59}\\u{11DA0}-\\u{11DA9}\\u{11DE0}-\\u{11DE9}\\u{11F50}-\\u{11F59}\\u{11FC0}-\\u{11FD4}\\u{12400}-\\u{1246E}\\u{16130}-\\u{16139}\\u{16A60}-\\u{16A69}\\u{16AC0}-\\u{16AC9}\\u{16B50}-\\u{16B59}\\u{16B5B}-\\u{16B61}\\u{16D70}-\\u{16D79}\\u{16E80}-\\u{16E96}\\u{16FF4}-\\u{16FF6}\\u{1CCF0}-\\u{1CCF9}\\u{1D2C0}-\\u{1D2D3}\\u{1D2E0}-\\u{1D2F3}\\u{1D360}-\\u{1D378}\\u{1D7CE}-\\u{1D7FF}\\u{1E140}-\\u{1E149}\\u{1E2F0}-\\u{1E2F9}\\u{1E4F0}-\\u{1E4F9}\\u{1E5F1}-\\u{1E5FA}\\u{1E8C7}-\\u{1E8CF}\\u{1E950}-\\u{1E959}\\u{1EC71}-\\u{1ECAB}\\u{1ECAD}-\\u{1ECAF}\\u{1ECB1}-\\u{1ECB4}\\u{1ED01}-\\u{1ED2D}\\u{1ED2F}-\\u{1ED3D}\\u{1F100}-\\u{1F10C}\\u{1FBF0}-\\u{1FBF9}]+", "u")).filter(function(e) {
                                                        return e.length > 0
                                                    })).length && r.every(function(e) {
                                                        return RegExp("^\\d+$", "u").test(e) ? RegExp("(?:^|\\D)".concat(e, "(?:\\D|$)"), "u").test(n) : n.includes(e)
                                                    })) ? e.slice(0, i.index).trim() : e.trim()
                                                }(n, r) : n,
                                                selected: null != (o = t.selected) && o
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
                }, [l, c, v]), (0, ee.useEffect)(function() {
                    if (!p) {
                        B.current += 1, A(void 0), S(void 0), R(void 0), y([]), D(!1);
                        return
                    }
                    l && !v && U().catch(function() {})
                }, [p, l, v, U]), F = (0, ee.useCallback)(function(e, t) {
                    var n = b.current.map(function(n) {
                        return n.offerId === e ? eU(eO({}, n), {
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
                }, [U]), M = (0, ee.useMemo)(function() {
                    return E.filter(function(e) {
                        return e.selected
                    }).map(function(e) {
                        return e.offerId
                    })
                }, [E]), {
                    offerSelections: E,
                    resolvedPrice: _,
                    resolvedDiscountInformation: w,
                    resolvedSavingsSummary: T,
                    isPricingLoading: I,
                    selectedOfferIds: M,
                    handleOfferCheckedChange: F
                }),
                eh = ef.offerSelections,
                ep = ef.resolvedPrice,
                ev = ef.resolvedDiscountInformation,
                eg = ef.resolvedSavingsSummary,
                eE = ef.isPricingLoading,
                ey = ef.selectedOfferIds,
                eb = ef.handleOfferCheckedChange,
                ex = null != ep ? ep : k,
                e_ = void 0 !== ev ? ev : $,
                eA = (0, ee.useMemo)(function() {
                    var e, t, n, r, i, o, a;
                    return e_ ? (o = null != (e = e_.originalPrice) ? e : 0, {
                        savedAmount: a = null != (t = null != (n = e_.totalDiscountAmount) ? n : e_.totalAmountSaved) ? t : 0,
                        originalPrice: o,
                        totalPrice: o - a,
                        discountLines: null != (r = null == (i = e_.discounts) ? void 0 : i.map(function(e, t) {
                            var n, r, i, o, a = null != (n = null != (r = e.discountAmount) ? r : e.robuxDiscountAmount) ? n : 0,
                                u = (null == (o = e.localizedDiscountAttribution) ? void 0 : o.trim()) || void 0,
                                l = u || e.discountCampaign || "Discount ".concat(t + 1);
                            return {
                                discountAmount: a,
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
            f1("UnifiedRobuxUpsellModal", Y);
            var eS = null != J ? J : L(t7),
                eP = L("Action.Buy"),
                eT = (t = L, r = (n = eC((0, ee.useState)(!1), 2))[0], i = n[1], (0, ee.useEffect)(function() {
                    var e;
                    (e = eH.EnvironmentUrls.apiGatewayUrl, {
                        getDmccaLegalTextFeature: function() {
                            return nw.get({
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
                }, []), o = (0, nR.getUrlWithLocale)(t$, eI().replace("-", "_").toLowerCase()) + (r ? "#robux-and-premium-membership" : ""), uT(t, "Message.TermsOfUse", [{
                    opening: "aTagStart",
                    closing: "aTagEnd",
                    render: function(e) {
                        return et().createElement("a", {
                            href: o,
                            target: "_blank",
                            rel: "noreferrer",
                            className: "underline"
                        }, e)
                    }
                }])),
                eR = (0, ee.useCallback)(function() {
                    var e = {
                        purchasePrice: ex,
                        offerIds: ey
                    };
                    ew && ec ? ec(e) : el ? el(e) : W()
                }, [ex, ey, ew, ec, el, W]);
            return (0, nH.jsx)(iW, {
                open: Y,
                onOpenChange: function(e) {
                    !e && V && V()
                },
                isModal: !0,
                size: "Large",
                type: "Default",
                closeLabel: L("Action.Close") || "Close",
                hasCloseAffordance: !0,
                children: (0, nH.jsxs)(iV, {
                    className: "relative width-full",
                    children: [(0, nH.jsxs)(iX, {
                        className: "gap-large flex flex-col",
                        children: [(0, nH.jsx)("div", {
                            className: "margin-bottom-xsmall",
                            children: (0, nH.jsx)(ud, {
                                translate: L,
                                titleText: eS,
                                currentRobuxBalance: z
                            })
                        }), (0, nH.jsxs)("div", {
                            className: "flex flex-row items-start gap-small",
                            children: [(0, nH.jsx)("div", {
                                className: "min-w-0 grow-1",
                                children: (0, nH.jsx)(um, {
                                    translate: L,
                                    thumbnail: H,
                                    assetName: j,
                                    expectedPrice: ex,
                                    priceSuffix: Q,
                                    discountInformation: e_
                                })
                            }), (0, nH.jsx)(f$, {
                                translate: L,
                                assetType: G
                            })]
                        }), eh.map(function(e) {
                            var t = "upsell-offer-label-".concat(e.offerId),
                                n = "upsell-offer-expiration-".concat(e.offerId);
                            return (0, nH.jsxs)("label", {
                                htmlFor: "upsell-offer-checkbox-".concat(e.offerId),
                                className: "flex flex-row items-start gap-x-small self-start cursor-pointer",
                                children: [(0, nH.jsx)(uu, {
                                    id: "upsell-offer-checkbox-".concat(e.offerId),
                                    "aria-labelledby": "".concat(t, " ").concat(n),
                                    placement: "Start",
                                    size: "Small",
                                    isChecked: e.selected,
                                    onCheckedChange: function(t) {
                                        eb(e.offerId, !0 === t)
                                    },
                                    isDisabled: eE || ea,
                                    "data-testid": "upsell-promo-checkbox-".concat(e.offerId)
                                }), (0, nH.jsxs)("span", {
                                    className: "flex flex-row items-center wrap gap-x-small gap-y-xsmall",
                                    children: [(0, nH.jsx)(uD, {
                                        id: t,
                                        text: e.localizedText,
                                        className: "text-body-medium content-default"
                                    }), (0, nH.jsx)(uq, {
                                        id: n,
                                        expirationTimeUtc: e.expirationTimeUtc,
                                        translate: L
                                    })]
                                })]
                            }, e.offerId)
                        }), eA && eA.savedAmount > 0 && (0, nH.jsx)(uO, {
                            translate: L,
                            normalizedDiscount: eA,
                            savingsSummary: eg
                        }), !ew && null != q && null != Z && (0, nH.jsx)(f0, {
                            robuxAmount: q,
                            price: Z
                        })]
                    }), (0, nH.jsx)(iK, {
                        className: "gap-small flex flex-col mt-[40px]",
                        children: (0, nH.jsxs)("div", {
                            className: "flex flex-col items-center text-center width-full gap-medium",
                            children: [(0, nH.jsx)(i6, {
                                variant: "Emphasis",
                                className: "width-full shrink-0",
                                onClick: eR,
                                isDisabled: void 0 !== X && X || eE || ea,
                                "data-testid": "purchase-confirm-button",
                                children: eP
                            }), (0, nH.jsx)("div", {
                                className: "text-body-small",
                                children: eT
                            })]
                        })
                    })]
                })
            })
        },
        f3 = function(e) {
            var t = e.translate,
                n = nK(e, ["translate"]);
            return (0, nH.jsx)(ad, {
                translate: t,
                namespaces: aS,
                useTranslate: aP,
                render: function(e) {
                    return (0, nH.jsx)(f2, eU(eO({}, n), {
                        translate: e
                    }))
                }
            })
        },
        f5 = function(e) {
            var t = e.translate,
                n = e.expectedPrice,
                r = e.thumbnail,
                i = e.assetName,
                o = e.onAction,
                a = e.onCancel,
                u = e.loading,
                l = e.currentRobuxBalance,
                s = e.open,
                c = void 0 !== s && s;
            return f1("UnifiedRobuxUpsellTooExpensiveModal", c), (0, nH.jsx)(iW, {
                open: c,
                onOpenChange: function(e) {
                    !e && a && a()
                },
                isModal: !0,
                size: "Large",
                type: "Default",
                closeLabel: t("Action.Close") || "Close",
                hasCloseAffordance: !0,
                children: (0, nH.jsxs)(iV, {
                    className: "relative width-full",
                    children: [(0, nH.jsxs)(iX, {
                        className: "gap-large flex flex-col",
                        children: [(0, nH.jsx)("div", {
                            className: "margin-bottom-xsmall",
                            children: (0, nH.jsx)(ud, {
                                translate: t,
                                titleText: t(nr),
                                currentRobuxBalance: l
                            })
                        }), (0, nH.jsx)(um, {
                            translate: t,
                            thumbnail: r,
                            assetName: i,
                            expectedPrice: n
                        })]
                    }), (0, nH.jsx)(iK, {
                        className: "gap-small flex flex-col mt-[40px]",
                        children: (0, nH.jsx)("div", {
                            className: "flex flex-row-reverse",
                            children: (0, nH.jsx)(i6, {
                                "aria-label": t(nr),
                                variant: "Emphasis",
                                className: " fill",
                                onClick: o,
                                isDisabled: void 0 !== u && u,
                                "data-testid": "purchase-confirm-button",
                                children: (0, nH.jsxs)("div", {
                                    className: "fill basis-0 inline-flex items-center gap-medium leading-none",
                                    children: [(0, nH.jsx)(n$, {
                                        name: "icon-filled-arrow-up-right-from-square",
                                        className: "align-middle"
                                    }), t(ne)]
                                })
                            })
                        })
                    })]
                })
            })
        },
        f4 = function(e) {
            var t = e.translate,
                n = nK(e, ["translate"]);
            return (0, nH.jsx)(ad, {
                translate: t,
                namespaces: aS,
                useTranslate: aP,
                render: function(e) {
                    return (0, nH.jsx)(f5, eU(eO({}, n), {
                        translate: e
                    }))
                }
            })
        },
        f6 = function(e) {
            var t = nX(),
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
                var o = et().createElement(f4, {
                    expectedPrice: e.expectedPrice,
                    thumbnail: e.thumbnail,
                    assetName: e.assetName,
                    onAction: i,
                    onCancel: r,
                    open: !0,
                    loading: !1,
                    currentRobuxBalance: e.currentRobuxBalance
                });
                return t.render(o), {
                    close: r,
                    updatePackage: function() {},
                    setPackageLoading: function() {}
                }
            }
            var a = e.upsellProduct,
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
                    var n = et().createElement(f3, {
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
                        robuxPackageAmount: null == a ? void 0 : a.robux_amount,
                        robuxPackagePrice: null == a ? void 0 : a.price,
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
                    e && (a = e), u = t, c()
                },
                setPackageLoading: function(e) {
                    u = e, c()
                }
            }
        },
        f8 = function() {
            function e() {
                var t = this;
                ed(this, e), ep(this, "overlayDiv", null), ep(this, "contentDiv", null), ep(this, "loadingMessageSpan", null), ep(this, "spinnerSpan", null), ep(this, "loadingOverlayElementId", "loading-overlay"), ep(this, "_loadingMessage", void 0), ep(this, "show", function(e) {
                    var n = t.getOrCreateOverlayDiv(),
                        r = t.getOrCreateContentDiv(n);
                    return t.getOrCreateSpinnerSpan(r), t.updateOrCreateMessage(e), t
                }), ep(this, "hide", function() {
                    var e, n, r, i, o, a, u, l;
                    null == (n = t.spinnerSpan) || null == (e = n.parentNode) || e.removeChild(t.spinnerSpan), null == (i = t.loadingMessageSpan) || null == (r = i.parentNode) || r.removeChild(t.loadingMessageSpan), null == (a = t.contentDiv) || null == (o = a.parentNode) || o.removeChild(t.contentDiv), null == (l = t.overlayDiv) || null == (u = l.parentNode) || u.removeChild(t.overlayDiv), t.overlayDiv = null, t.contentDiv = null, t.spinnerSpan = null, t.loadingMessageSpan = null
                }), ep(this, "updateMessage", function(e) {
                    t._loadingMessage = e, t.updateOrCreateMessage(e)
                }), ep(this, "updateOrCreateMessage", function(e) {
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
                }), ep(this, "getOrCreateContentDiv", function(e) {
                    if (t.contentDiv) return t.contentDiv;
                    var n = document.createElement("div");
                    return n.classList.add("loading-overlay-content"), t.contentDiv = n, e.appendChild(n), n
                }), ep(this, "getOrCreateOverlayDiv", function() {
                    if (t.overlayDiv) return t.overlayDiv;
                    var e = document.getElementById(t.loadingOverlayElementId);
                    if (e) return t.overlayDiv = e, e;
                    var n = document.createElement("div");
                    return t.overlayDiv = n, n.id = t.loadingOverlayElementId, n.classList.add("loading-overlay"), document.body.appendChild(n), n
                }), ep(this, "getOrCreateSpinnerSpan", function(e) {
                    if (t.spinnerSpan) return t.spinnerSpan;
                    var n = document.createElement("span");
                    return n.classList.add("spinner", "spinner-default"), e.appendChild(n), t.spinnerSpan = n, n
                })
            }
            return eh(e, [{
                key: "loadingMessage",
                get: function() {
                    return this._loadingMessage
                }
            }]), e
        }(),
        f9 = window.Roblox["core-scripts"].eventStream;

    function f7(e) {
        eB.expireUpsellCookie(), window.location.href = (0, nT.getAbsoluteUrl)(e)
    }

    function he() {
        return es(function() {
            var e;
            return em(this, function(t) {
                switch (t.label) {
                    case 0:
                        return e = {
                            url: "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/vng-payments/v1/getVngShopUrl"),
                            withCredentials: !0
                        }, [4, nw.get(e)];
                    case 1:
                        return [2, t.sent().data.vngShopRedirectUrl]
                }
            })
        })()
    }

    function ht() {
        var e = (0, ek.getDeviceMeta)();
        (null == e ? void 0 : e.isDesktop) && e.isUniversalApp ? he().then(function(e) {
            return window.open(e, "_self")
        }).catch(function() {
            return window.open(eH.EnvironmentUrls.vngGamesShopUrl, "_self")
        }) : he().then(function(e) {
            return window.open(e, "_blank")
        }).catch(function() {
            return window.open(eH.EnvironmentUrls.vngGamesShopUrl, "_blank")
        })
    }

    function hn(e, t, n, r) {
        var i = "<span>".concat(n.get("Message.PurchaseSucceededRobuxBalance", {
                userRobuxBalance: nM(t)
            }), "</span>"),
            o = "<div class='item-content'>\n        <div class='item-card-container item-preview'>\n          <div class='item-card-thumb'>\n            <img alt='item preview' src='".concat(e.itemThumbnailUrl, "'/>\n          </div>\n        </div>\n        <div class='text-center'>\n          ").concat(n.get("Message.PurchaseSucceeded", {
                assetName: e.assetName
            }), "\n          ").concat(i, "\n        </div>\n      </div>"),
            a = e.assetType === t4 || e.assetType === t8,
            u = a ? n.get(na, {}) : n.get("Action.EquipMyAvatar", {});
        aI({
            titleText: n.get("Heading.PurchaseSucceeded", {}),
            bodyContent: o,
            declineText: n.get("Action.BackToShop", {}),
            acceptText: u,
            onAccept: function() {
                tQ.sendUserPurchaseFlowEvent({
                    triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: tQ.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: tQ.ENUM_VIEW_MESSAGE.OK,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), aL("AutoPurchaseSucceedEquipMyAvatar", e.assetType);
                var t, n = e.itemPath;
                return (nT.supportLocalizedUrls && (n = (0, nT.removeUrlLocale)(n)), a) ? n.startsWith(t1) ? f7("".concat(e.itemPath, "?#!/store")) : f7(e.itemPath) : void 0 !== (t = (0, nT.getAbsoluteUrl)("/my/avatar")) && "" !== t && (eB.expireUpsellCookie(), window.location.href = t), !1
            },
            onDecline: function() {
                return r.show(), tQ.sendUserPurchaseFlowEvent({
                    triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: tQ.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), aL("AutoPurchaseSucceedBackToShop", e.assetType), f7(e.itemPath), !1
            },
            onCancel: function() {
                return r.show(), tQ.sendUserPurchaseFlowEvent({
                    triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: tQ.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), aL("AutoPurchaseSucceedClose", e.assetType), f7(e.itemPath), !1
            },
            allowHtmlContentInBody: !0,
            allowHtmlContentInFooter: !1,
            fieldValidationRequired: !0,
            showDecline: !a,
            dismissable: !1,
            xToCancel: !0
        })
    }

    function hr(e, t) {
        aI({
            titleText: t.get("Heading.ErrorOccured", {}),
            bodyContent: t.get("Message.PurchaseErrorOccured", {}),
            imageUrl: e.alertImageUrl,
            acceptText: t.get(na, {}),
            allowHtmlContentInBody: !0
        })
    }

    function hi(e, t, n) {
        var r, i = (null != (r = null == ea ? void 0 : ea.Roblox) ? r : {}).ItemPurchase;
        i ? i().openErrorView(e) : hr(t, n)
    }

    function ho(e, t, n, r) {
        return es(function() {
            var i, o, a, u, l, s, c, d, f, h, p, m, v;
            return em(this, function(g) {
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
                        return g.trys.push([1, 3, , 4]), s = eO({
                            expectedCurrency: t.expectedCurrency,
                            expectedPrice: t.expectedPrice,
                            expectedSellerId: t.expectedSellerId,
                            expectedPromoId: t.expectedPromoId,
                            userAssetId: t.userAssetId,
                            collectibleItemId: null == (o = t.itemDetail) ? void 0 : o.collectibleItemId,
                            collectibleProductId: null == (a = t.itemDetail) ? void 0 : a.collectibleProductId,
                            expectedPurchaserId: null == (u = nU()) ? void 0 : u.id,
                            expectedPurchaserType: "User",
                            idempotencyKey: eL()
                        }, (null == (l = t.offerIds) ? void 0 : l.length) ? {
                            offerIds: t.offerIds
                        } : {}), [4, nw.post(i, s)];
                    case 2:
                        if (500 === (c = g.sent().data).statusCode) return aL("AutoPurchaseErrorFromPurchaseApi", t.assetType), void 0 === c.showDivID && (c.showDivID = c.showDivId), void 0 === c.AssetID && (c.AssetID = c.assetId), n.hide(), hi(c, t, r), nk(), [2, Promise.resolve()];
                        if (t.isLibrary) {
                            var E, y, b, x;
                            E = c.assetId, b = aB.UrlSearchParams.parse(window.location.search, !1), d = {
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
                                userId: null == (y = nU()) ? void 0 : y.id,
                                searchId: x("SearchId")
                            }, (0, f9.sendEventWithTarget)("LibraryAssetAcquired", "Marketplace", d, f9.targetTypes.WWW)
                        }
                        return aL(n_, t.assetType), n.hide(), f = t.userBalance - t.expectedPrice, hn(t, f, r, n), [2, Promise.resolve()];
                    case 3:
                        if (h = g.sent(), n.hide(), aL(nA, t.assetType), p = h, (void 0 === h ? "undefined" : te(h)) !== "object" || !("responseText" in p.request)) return [2, Promise.reject(p.request)];
                        if ("Bad Request" === (m = p.request).responseText) hr(t, r);
                        else try {
                            v = JSON.parse(m.responseText || ""), hi(v, t, r), nk()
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

    function ha(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : void 0,
            n = arguments.length > 2 ? arguments[2] : void 0,
            r = arguments.length > 3 ? arguments[3] : void 0;
        return es(function() {
            var i, o, a, u, l, s, c, d, f;
            return em(this, function(h) {
                if (null == (i = e.itemContainerElemClassList) ? void 0 : i.contains("btn-disabled-primary")) return [2, Promise.resolve()];
                if (u = "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/game-passes/v1/game-passes/{productId}/purchase".replace("{productId}", e.productId)), l = "".concat(eH.EnvironmentUrls.economyApi).concat("/v1/purchases/products/{productId}".replace("{productId}", e.productId)), (null == (o = e.itemDetail) ? void 0 : o.collectibleItemId) && (c = e.itemDetail.collectibleItemInstanceId ? "/marketplace-sales/v1/item/{collectibleItemId}/purchase-resale" : "/marketplace-sales/v1/item/{collectibleItemId}/purchase-item", s = "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat(c.replace("{collectibleItemId}", e.itemDetail.collectibleItemId))), t) return [2, t({
                    productId: e.productId,
                    expectedPrice: e.expectedPrice,
                    expectedCurrency: e.expectedCurrency,
                    expectedPromoId: null == (d = e.expectedPromoId) ? void 0 : d.toString(),
                    expectedSellerId: e.expectedSellerId,
                    userAssetId: null == (f = e.userAssetId) ? void 0 : f.toString()
                })];
                if (aL("AutoPurchaseStarted", e.assetType), null == (a = e.itemDetail) ? void 0 : a.subscriptionTargetKey) {
                    var p;
                    return [2, (p = "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/v1/subscriptions/purchase-with-robux/{subscriptionTargetKey}".replace("{subscriptionTargetKey}", e.itemDetail.subscriptionTargetKey)), es(function() {
                        var t, i, o;
                        return em(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    t = {
                                        url: p,
                                        withCredentials: !0,
                                        retryable: !1,
                                        noCache: !0,
                                        noPragma: !0
                                    }, a.label = 1;
                                case 1:
                                    return a.trys.push([1, 3, , 4]), [4, nw.post(t, {
                                        priceInRobux: e.expectedPrice,
                                        idempotencyKey: eL()
                                    })];
                                case 2:
                                    return a.sent(), aL(n_, e.assetType), n.hide(), i = e.userBalance - e.expectedPrice, hn(e, i, r, n), [2, Promise.resolve()];
                                case 3:
                                    return o = a.sent(), n.hide(), aL(nA, e.assetType), hr(e, r), [2, Promise.reject(o)];
                                case 4:
                                    return [2]
                            }
                        })
                    })())]
                }
                return e.assetType === t4 ? [2, ho(u, e, n, r)] : s ? [2, ho(s, e, n, r)] : [2, ho(l, e, n, r)]
            })
        })()
    }
    var hu = function(e) {
        var t = e.thumbnailImageUrl;
        return (0, nH.jsxs)("div", {
            className: "item-preview",
            style: {
                overflow: "hidden",
                maxWidth: "100%"
            },
            children: [(0, nH.jsx)("div", {
                className: "item-card-thumb",
                children: (0, nH.jsx)("img", {
                    alt: "item preview",
                    src: null != t ? t : "",
                    style: {
                        width: "150px",
                        height: "150px",
                        objectFit: "cover",
                        borderRadius: "8px"
                    }
                })
            }), (0, nH.jsx)("div", {
                className: "item-info text-name"
            })]
        })
    };

    function hl(e, t, n, r, i) {
        var o = function(e, t) {
            var n, r, i, o, a = eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.exec(window.location.pathname);
            if (eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.lastIndex = 0, Array.isArray(a) && a.length > 0 && (o = eC(a, 1)[0]), !o || !e || Object.keys(e).length < 4) return "";
            var u = eL(),
                l = "".concat(e.expectedCurrency, ",").concat(e.expectedPrice, ",").concat(e.expectedSellerId, ",").concat(null != (n = e.userassetId) ? n : ""),
                s = e.productId || "";
            s += ",".concat(e.collectibleItemId || ""), s += ",".concat(e.collectibleItemInstanceId || ""), s += ",".concat(e.collectibleProductId || ""), s += ",".concat(e.subscriptionTargetKey || ""), s += ",".concat(encodeURIComponent(e.itemName || ""));
            var c = "".concat(u, ",").concat(o, ",").concat(null != (r = null == (i = nU()) ? void 0 : i.id) ? r : "", ",").concat(l, ",").concat(s),
                d = new Date;
            d.setHours(d.getHours() + 1);
            var f = [eB.constants.UPSELL_COOKIE_KEY, "=", encodeURIComponent(c), "; expires=".concat(d.toUTCString()), "; path=/", "; domain=.", eH.EnvironmentUrls.domain, ";"];
            document.cookie = f.join("");
            if (u && (null == t ? void 0 : t.length)) try {
                window.sessionStorage.setItem(nL(u), JSON.stringify(t))
            } catch (e) {}
            return u
        }(n && null != r ? eU(eO({}, n), {
            expectedPrice: String(r)
        }) : n, i);
        aL("UpsellContinued", null == n ? void 0 : n.assetType), tQ.sendUserPurchaseFlowEvent({
            triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
            purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
            viewMessage: tQ.ENUM_VIEW_MESSAGE.GO_TO_ROBUX_PURCHASE_PAGE
        }), window.location.href = (0, nT.getAbsoluteUrl)("".concat("/upgrades/paymentmethods", "?ap=").concat(e.roblox_product_id, "&UpsellUuid=").concat(o))
    }

    function hs(e, t, n, r) {
        var i = Date.now(),
            o = i - t;
        tQ.sendUserPurchaseFlowEvent({
            triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
            purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
            viewMessage: e,
            eventMetadata: {
                userBalance: n.userBalanceRobux.toString(),
                itemCost: r.expectedItemPrice.toString(),
                modalImpressionTimeInMs: o.toString(),
                modalStartTimeInMs: t.toString(),
                modalEndTimeInMs: i.toString()
            }
        })
    }
    var hc = window.Roblox["core-scripts"].util.pageName;

    function hd(e, t) {
        try {
            (0, f9.sendEventWithTarget)("ItemPurchaseUpsellEvent", e, t, f9.targetTypes.WWW)
        } catch (e) {}
    }
    var hf = function(e) {
            var t = document.querySelector('.PurchaseButton[data-product-id="'.concat(e.productId, '"]')),
                n = null == t ? void 0 : t.closest(".store-card"),
                r = null == n ? void 0 : n.querySelector(".gear-passes-asset img");
            return r ? r.src : null
        },
        hh = function(e, t) {
            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : window.location.pathname;
            if (n.includes(t1)) {
                if (!t) throw Error("button data not exist");
                if (aL("UpsellFromGamesPage", t.assetType), "Subscription" === t.assetType) return e.imageurl;
                var r = hf(t);
                if (!r) throw aL("UpsellThumbnailProcessFailed", t.assetType), Error("thumbnail image url process failed");
                return r
            }
            return e.imageurl
        },
        hp = function() {
            function e(t) {
                var n, r = this;
                ed(this, e), ep(this, "intl", void 0), ep(this, "intlProvider", void 0), ep(this, "translationResource", void 0), ep(this, "loadingOverlay", void 0), ep(this, "_state", {
                    purchased: !1,
                    retryRemainTimes: 5,
                    timeoutHandle: null
                }), ep(this, "_checkBalanceAndPurchase", function(e, t) {
                    return es(function() {
                        var n, r, i;
                        return em(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    if (n = this, this._state.purchased) return [2, Promise.resolve()];
                                    o.label = 1;
                                case 1:
                                    return o.trys.push([1, 5, , 6]), r = this.translationResource.get("Label.WaitingForRobux", {}), this.loadingOverlay.updateMessage(r), [4, es(function() {
                                        var e, t, n, r;
                                        return em(this, function(i) {
                                            switch (i.label) {
                                                case 0:
                                                    n = {
                                                        url: "".concat(eH.EnvironmentUrls.economyApi).concat("/v1/users/{userId}/currency".replace("{userId}", null != (e = null == (t = nU()) ? void 0 : t.id) ? e : "")),
                                                        withCredentials: !0,
                                                        retryable: !1,
                                                        noCache: !0
                                                    }, i.label = 1;
                                                case 1:
                                                    return i.trys.push([1, 3, , 4]), [4, nw.get(n)];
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
                                    if (e.userBalance = i = o.sent(), !(i >= e.expectedPrice)) return [3, 4];
                                    return [4, ha(e, t, this.loadingOverlay, this.translationResource)];
                                case 3:
                                    o.sent(), this._stopPeriodicChecking(), this._state.purchased = !0, o.label = 4;
                                case 4:
                                    return this._state.purchased || (this._state.retryRemainTimes > 0 ? (this._state.timeoutHandle = window.setTimeout(function() {
                                        return es(function() {
                                            return em(this, function(n) {
                                                switch (n.label) {
                                                    case 0:
                                                        return [4, this._checkBalanceAndPurchase(e, t)];
                                                    case 1:
                                                        return n.sent(), [2]
                                                }
                                            })
                                        }).call(n)
                                    }, 1e3), this._state.retryRemainTimes -= 1) : (aL("AutoPurchaseFailedDueToStillLowBalance", null == e ? void 0 : e.assetType), this._processGenericErrorState(e))), [3, 6];
                                case 5:
                                    return o.sent(), aL(nA, null == e ? void 0 : e.assetType), this._processGenericErrorState(e), [3, 6];
                                case 6:
                                    return [2, Promise.resolve()]
                            }
                        })
                    }).call(r)
                }), ep(this, "_stopPeriodicChecking", function() {
                    r._state.timeoutHandle && (clearTimeout(r._state.timeoutHandle), r._state.timeoutHandle = null)
                }), ep(this, "_processGenericErrorState", function(e) {
                    r.loadingOverlay.hide(), hr(e, r.translationResource), nk()
                });
                var i = new(eg())(t ? eI() : void 0);
                this.intl = i, this.intlProvider = null != (n = null == t ? void 0 : t.intlProvider) ? n : new eE.TranslationResourceProvider(i), this.translationResource = this.intlProvider.getTranslationResource(t2), this.loadingOverlay = new f8
            }
            return eh(e, [{
                key: "startItemUpsellProcess",
                value: function(e, t, n) {
                    return es(function(e, t, n) {
                        var r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x = arguments;
                        return em(this, function(_) {
                            var A, C, w, S, P, T, R, N, I, D;
                            switch (_.label) {
                                case 0:
                                    if (r = x.length > 3 && void 0 !== x[3] ? x[3] : null == (A = document.getElementById(t0)) ? void 0 : A.dataset, i = x.length > 4 && void 0 !== x[4] && x[4], !(a = r) || t.isLimited || (null == t || null == (o = t.buyButtonElementDataset) ? void 0 : o.assetType) === "Product") return n(e), [2, Promise.reject(e)];
                                    if (u = eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.exec(window.location.pathname), eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.lastIndex = 0, !Array.isArray(u)) return [3, 5];
                                    _.label = 1;
                                case 1:
                                    return _.trys.push([1, 4, , 5]), [4, es(function() {
                                        return em(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return e.trys.push([0, 2, , 3]), [4, (0, fq.callBehaviour)("vng-buy-robux")];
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
                                    if (_.sent()) return tQ.startRobuxUpsellFlow({
                                        assetType: null != (l = null == (s = t.buyButtonElementDataset) ? void 0 : s.assetType) ? l : "",
                                        isReseller: !!(null == (c = t.buyButtonElementDataset) ? void 0 : c.userassetId),
                                        itemId: null == (d = t.buyButtonElementDataset) ? void 0 : d.productId
                                    }), a.thumbnailImageUrl = hh(a, t.buyButtonElementDataset), C = a, w = this.translationResource, S = this.intlProvider, R = nM(t.expectedItemPrice), N = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(null != (P = C.thumbnailImageUrl) ? P : "", "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nP.escapeHtml)(t.assetName), "</div>\n          <div class='text-robux item-card-price'>").concat(R, "</div>\n        </div>\n      </div>"), aL(nE, null == (T = t.buyButtonElementDataset) ? void 0 : T.assetType), tQ.sendUserPurchaseFlowEvent({
                                        triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                        purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                    }), I = N + (w.get(ni, {}) || "<div class='modal-message-block text-center border-top'>Sorry, you don't have enough Robux to buy this item. Would you like to purchase a Robux package?</div>"), D = w.get("Message.InsufficientRobuxRedirectToExternalPartner", {}) || "<div class='text-footer modal-message-block text-center'> You will be taken to our partner’s page to complete the purchase.</div>", aI({
                                        titleText: w.get(nn, {}) || "Insufficient Robux",
                                        bodyContent: I,
                                        declineText: w.get(nt, {}),
                                        acceptText: w.get(ne, {}) || "Buy Robux",
                                        onAccept: function() {
                                            var e;
                                            return tQ.sendUserPurchaseFlowEvent({
                                                triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: tQ.ENUM_VIEW_MESSAGE.BUY_ROBUX
                                            }), (e = t.buyButtonElementDataset, es(function() {
                                                return em(this, function(t) {
                                                    try {
                                                        var n, r, i, o;
                                                        return tQ.sendUserPurchaseFlowEvent({
                                                            triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                            isMidPurchaseStep: !0,
                                                            viewName: tQ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                            purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN,
                                                            viewMessage: tQ.ENUM_VIEW_MESSAGE.EXTERNAL_LINK_MODAL
                                                        }), aL("ContinueBuyRobuxOnExternalSite", null == e ? void 0 : e.assetType), n = S.getTranslationResource(t5), r = S.getTranslationResource(t3), i = "<br /><br />", o = n.get(ni, {
                                                            lineBreak: i,
                                                            linebreak: i
                                                        }) || "This purchase must be completed on our partner’s website. You will be returned to Roblox after the purchase is completed.<br /><br /> Proceed to partner website for payment?", aI({
                                                            titleText: n.get("Heading.InsufficientRobuxLeaveRoblox", {}) || "Leaving Roblox",
                                                            bodyContent: "<div class='modal-message-block text-center'>".concat(o, "</div>"),
                                                            declineText: r.get(nu, {}),
                                                            acceptText: r.get("Action.ContinueToPayment", {}) || "Continue to Payment",
                                                            onAccept: function() {
                                                                tQ.sendUserPurchaseFlowEvent({
                                                                    triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: tQ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: tQ.ENUM_VIEW_MESSAGE.CONTINUE_TO_VNG
                                                                }), aL("ConfirmLeaveRobloxModal", null == e ? void 0 : e.assetType), ht()
                                                            },
                                                            onDecline: function() {
                                                                tQ.sendUserPurchaseFlowEvent({
                                                                    triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: tQ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL
                                                                }), aL(nx, null == e ? void 0 : e.assetType)
                                                            },
                                                            onCancel: function() {
                                                                tQ.sendUserPurchaseFlowEvent({
                                                                    triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: tQ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL
                                                                }), aL(nx, null == e ? void 0 : e.assetType)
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
                                                aL("LeaveRobloxFailedToShown", null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType), ht()
                                            }), !1
                                        },
                                        onDecline: function() {
                                            var e;
                                            tQ.sendUserPurchaseFlowEvent({
                                                triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL
                                            }), aL(ny, null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType)
                                        },
                                        onCancel: function() {
                                            var e;
                                            tQ.sendUserPurchaseFlowEvent({
                                                triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL
                                            }), aL(ny, null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType)
                                        },
                                        allowHtmlContentInBody: !0,
                                        allowHtmlContentInFooter: !0,
                                        footerText: D,
                                        fieldValidationRequired: !0,
                                        xToCancel: !0
                                    }), [2, Promise.resolve()];
                                    return [4, nS(a, t)];
                                case 3:
                                    if (200 === (f = _.sent()).status) return tQ.startRobuxUpsellFlow({
                                        assetType: null != (h = null == (p = t.buyButtonElementDataset) ? void 0 : p.assetType) ? h : "",
                                        isReseller: !!(null == (m = t.buyButtonElementDataset) ? void 0 : m.userassetId),
                                        itemId: null == (v = t.buyButtonElementDataset) ? void 0 : v.productId
                                    }), a.thumbnailImageUrl = hh(a, t.buyButtonElementDataset), ! function(e, t, n, r, i, o, a) {
                                        var u, l, s = arguments.length > 7 && void 0 !== arguments[7] && arguments[7],
                                            c = nM(t.expectedItemPrice),
                                            d = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(null != (u = n.thumbnailImageUrl) ? u : "", "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nP.escapeHtml)(t.assetName), "</div>\n          <div class='text-robux item-card-price'>").concat(c, "</div>\n        </div>\n      </div>");
                                        aL(nE, null == (l = t.buyButtonElementDataset) ? void 0 : l.assetType), tQ.sendUserPurchaseFlowEvent({
                                                triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                            }),
                                            function(e, t, n, r, i, o, a, u) {
                                                var l = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                                                    s = Date.now(),
                                                    c = "<a class='text-link-secondary terms-of-use-link' target='_blank' href='".concat((0, nR.getUrlWithLocale)(t$, o.getRobloxLocale()), "'>"),
                                                    d = nM(t.shortfallPrice, !1),
                                                    f = nM(i.robux_amount),
                                                    h = i.robux_amount_before_bonus ? nM(i.robux_amount_before_bonus, !1, !0) : "",
                                                    p = e + a.get("Message.InsufficientRobuxNew", {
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
                                                    m = a.get(nr, {});

                                                function v() {
                                                    var e, t;
                                                    return hs(tQ.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n), aH(i, null != (e = null == (t = nU()) ? void 0 : t.isUnder13) && e, function() {
                                                        return hl(i, r, n.buyButtonElementDataset)
                                                    }, u, n.buyButtonElementDataset).catch(function() {
                                                        var e;
                                                        aL(nC, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType), hl(i, r, n.buyButtonElementDataset)
                                                    }), !1
                                                }

                                                function g() {
                                                    var e;
                                                    hs(tQ.ENUM_VIEW_MESSAGE.CANCEL, s, r, n), aL(ny, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType)
                                                }
                                                if (l) {
                                                    var E, y, b, x, _, A, C, w, S = (null == (x = n.buyButtonElementDataset) ? void 0 : x.assetType) === "Subscription",
                                                        P = S && n.thumbnail ? n.thumbnail : hu({
                                                            thumbnailImageUrl: null != (E = r.thumbnailImageUrl) ? E : ""
                                                        }),
                                                        T = null != (y = null == (_ = n.buyButtonElementDataset) ? void 0 : _.collectibleItemId) ? y : null,
                                                        R = null != (b = null == (A = n.buyButtonElementDataset) ? void 0 : A.rentalOptionDays) ? b : null,
                                                        N = Number(r.userBalanceRobux),
                                                        I = i,
                                                        D = 0;
                                                    w = f6({
                                                        variant: "standard",
                                                        expectedPrice: n.expectedItemPrice,
                                                        upsellProduct: i,
                                                        assetName: n.assetName,
                                                        assetType: (null == (C = n.buyButtonElementDataset) ? void 0 : C.assetType) || "",
                                                        thumbnail: P,
                                                        currentRobuxBalance: N,
                                                        onAccept: v,
                                                        onCancel: g,
                                                        priceSuffix: S ? n.priceSuffix : void 0,
                                                        title: S ? a.get("Action.BuyRobuxAndSubscription", {}) : void 0,
                                                        discountInformation: n.discountInformation,
                                                        collectibleItemId: T,
                                                        rentalOptionDays: R,
                                                        isLimited: n.isLimited,
                                                        onRefetchPackage: function(e) {
                                                            if (!Number.isFinite(N) || !(e <= N)) {
                                                                var t = D += 1;
                                                                null == w || w.setPackageLoading(!0), nS(r, n, e).then(function(e) {
                                                                    t === D && (200 === e.status && e.data ? (I = e.data, null == w || w.updatePackage(e.data, !1)) : null == w || w.setPackageLoading(!1))
                                                                }).catch(function() {
                                                                    t === D && (null == w || w.setPackageLoading(!1))
                                                                })
                                                            }
                                                        },
                                                        onAcceptOffers: function(e) {
                                                            var t, i, o = e.purchasePrice,
                                                                a = e.offerIds;
                                                            hs(tQ.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n);
                                                            var l = a.length ? a : void 0;
                                                            return aH(I, null != (t = null == (i = nU()) ? void 0 : i.isUnder13) && t, function() {
                                                                return hl(I, r, n.buyButtonElementDataset, o, l)
                                                            }, u, n.buyButtonElementDataset).catch(function() {
                                                                var e;
                                                                aL(nC, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType), hl(I, r, n.buyButtonElementDataset, o, l)
                                                            }), !1
                                                        },
                                                        onDirectPurchase: function(e) {
                                                            var t = e.purchasePrice,
                                                                i = e.offerIds;
                                                            hs(tQ.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n), (function(e) {
                                                                return es(function(e) {
                                                                    var t, n, r, i, o, a, u, l, s, c, d, f, h, p;
                                                                    return em(this, function(m) {
                                                                        switch (m.label) {
                                                                            case 0:
                                                                                return t = e.itemDetail, n = e.itemPurchaseAjaxData, r = e.purchasePrice, i = e.offerIds, o = e.userBalance, a = e.translationResource, h = {
                                                                                    itemContainerElemClassList: void 0,
                                                                                    assetType: null != (u = null == (f = t.buyButtonElementDataset) ? void 0 : f.assetType) ? u : "",
                                                                                    assetName: (0, nP.escapeHtml)(t.assetName),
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
                                                                                    userBalance: o,
                                                                                    itemPurchaseAjaxData: n,
                                                                                    itemDetail: f,
                                                                                    offerIds: i.length ? i : void 0
                                                                                }, (p = new f8).show(), p.updateMessage(a.get(no, {})), [4, ha(h, null, p, a)];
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
                                                                translationResource: a
                                                            }).catch(function() {})
                                                        }
                                                    });
                                                    return
                                                }
                                                aI({
                                                    titleText: m,
                                                    bodyContent: p,
                                                    footerText: "",
                                                    declineText: a.get(nt, {}),
                                                    acceptText: a.get(t7, {}),
                                                    onAccept: v,
                                                    onDecline: function() {
                                                        var e;
                                                        hs(tQ.ENUM_VIEW_MESSAGE.CANCEL, s, r, n), aL(ny, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType)
                                                    },
                                                    onCancel: g,
                                                    allowHtmlContentInBody: !0,
                                                    allowHtmlContentInFooter: !1,
                                                    fieldValidationRequired: !0,
                                                    xToCancel: !0
                                                })
                                            }(d, e, t, n, r, i, o, a, s)
                                    }(e, t, a, f.data, this.intl, this.intlProvider.getTranslationResource(t2), this.intlProvider, i), [2, Promise.resolve()];
                                    return 204 === f.status ? aL("UpsellFailedDueToNoAvailablePackage", null == (g = t.buyButtonElementDataset) ? void 0 : g.assetType) : aL("UpsellFailedDueToFailedPackageRequest", null == (E = t.buyButtonElementDataset) ? void 0 : E.assetType), [3, 5];
                                case 4:
                                    return y = _.sent(), aL("UpsellFailed", null == (b = t.buyButtonElementDataset) ? void 0 : b.assetType), n(e), [2, Promise.reject(y)];
                                case 5:
                                    return n(e), [2, Promise.reject(e)]
                            }
                        })
                    }).apply(this, arguments)
                }
            }, {
                key: "showExceedLargestInsufficientRobuxModal",
                value: function(e, t, n) {
                    var r, i, o = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : null == (r = document.getElementById(t0)) ? void 0 : r.dataset,
                        a = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
                    if (aL("UpsellExceedLargestEntryPoint", null == t ? void 0 : t.assetType), !(null == o ? void 0 : o.imageurl)) {
                        aL("UpsellExceedLargestNoThumbnailImage", null == t ? void 0 : t.assetType), n();
                        return
                    }
                    try {
                        tQ.startRobuxUpsellFlow({
                                assetType: null != (i = null == t ? void 0 : t.assetType) ? i : "",
                                isReseller: !!(null == t ? void 0 : t.userassetId),
                                itemId: null == t ? void 0 : t.productId
                            }),
                            function(e, t, n, r) {
                                var i, o = arguments.length > 4 && void 0 !== arguments[4] && arguments[4],
                                    a = arguments.length > 5 ? arguments[5] : void 0,
                                    u = nM(e),
                                    l = parseInt(n.expectedPrice, 10),
                                    s = nM(l),
                                    c = window.location.pathname;
                                nT.supportLocalizedUrls && (c = (0, nT.removeUrlLocale)(c));
                                var d = t;
                                c.startsWith(t1) && (d = null != (i = hf(n)) ? i : d);
                                var f = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(d, "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nP.escapeHtml)(n.itemName), "</div>\n          <div class='text-robux item-card-price'>").concat(s, "</div>\n        </div>\n      </div>") + r.get("Message.InsufficientRobuxExceedLargestPackage", {
                                    divTagStart: "<div class='modal-message-block text-center border-top'>",
                                    divTagEnd: "</div>",
                                    robuxNeeded: u
                                });

                                function h() {
                                    var e, t, r, i;
                                    return tQ.sendUserPurchaseFlowEvent({
                                        triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                        viewMessage: tQ.ENUM_VIEW_MESSAGE.GO_TO_ROBUX_STORE
                                    }), aL("UpsellExceedLargestGoToRobuxStoreClicked", null == n ? void 0 : n.assetType), ! function(e, t) {
                                        if (e && t) {
                                            window.location.href = (0, nR.getUrlWithQueries)("/Upgrades/Robux.aspx", {
                                                ctx: ""
                                            });
                                            return
                                        }
                                        window.location.href = (0, nT.getAbsoluteUrl)("/upgrades/robux?ctx=upsell")
                                    }(null != (e = null == (r = (0, ek.getDeviceMeta)()) ? void 0 : r.isTablet) && e, null != (t = null == (i = (0, ek.getDeviceMeta)()) ? void 0 : i.isUniversalApp) && t), !1
                                }

                                function p() {
                                    tQ.sendUserPurchaseFlowEvent({
                                        triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                        viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL
                                    }), aL(ny, null == n ? void 0 : n.assetType)
                                }
                                if (tQ.sendUserPurchaseFlowEvent({
                                        triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                    }), aL("UpsellExceedLargestShown", n.assetType), o) {
                                    var m = !0 === n.isPrivateServer && a ? a : hu({
                                        thumbnailImageUrl: null != d ? d : ""
                                    });
                                    f6({
                                        variant: "tooExpensive",
                                        expectedPrice: l,
                                        assetName: n.itemName,
                                        thumbnail: m,
                                        onAccept: h,
                                        onCancel: p
                                    });
                                    return
                                }
                                aI({
                                    titleText: r.get(nn, {}),
                                    bodyContent: f,
                                    declineText: r.get(nt, {}),
                                    acceptText: r.get("Action.GoToRobuxStore", {}),
                                    onAccept: h,
                                    onDecline: function() {
                                        tQ.sendUserPurchaseFlowEvent({
                                            triggerContext: tQ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                            isMidPurchaseStep: !0,
                                            viewName: tQ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                            purchaseEventType: tQ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                            viewMessage: tQ.ENUM_VIEW_MESSAGE.CANCEL
                                        }), aL("UpsellExceedLargestCancelled", null == n ? void 0 : n.assetType)
                                    },
                                    onCancel: p,
                                    allowHtmlContentInBody: !0,
                                    allowHtmlContentInFooter: !1,
                                    fieldValidationRequired: !0,
                                    xToCancel: !0
                                })
                            }(e, o.imageurl, t, this.intlProvider.getTranslationResource(t2), a), aL("UpsellExceedLargestModalExpTrue", null == t ? void 0 : t.assetType)
                    } catch (e) {
                        aL("UpsellExceedLargestModalExpError", null == t ? void 0 : t.assetType), n()
                    }
                }
            }, {
                key: "initiateAutoPurchase",
                value: function(e, t) {
                    return es(function(e, t) {
                        var n, r, i, o, a, u, l, s, c = arguments;
                        return em(this, function(d) {
                            switch (d.label) {
                                case 0:
                                    n = c.length > 2 && void 0 !== c[2] ? c[2] : document.getElementById(t0), r = c.length > 3 && void 0 !== c[3] ? c[3] : document.getElementById("item-container"), this._state = {
                                        purchased: !1,
                                        retryRemainTimes: 5,
                                        timeoutHandle: null
                                    }, this.loadingOverlay.show(), aL("AutoPurchaseEntryPoint", ng), d.label = 1;
                                case 1:
                                    var f, h, p;
                                    return d.trys.push([1, 3, , 4]), (!e || !(e.startsWith("/catalog/") || e.startsWith("/bundles/") || e.startsWith("/game-pass/") || e.startsWith(t1)) || e.includes("UpsellUuid=")) && (eB.expireUpsellCookie(), window.location.href = (0, nT.getAbsoluteUrl)("/catalog")), [4, (f = r, h = null == r ? void 0 : r.dataset, p = null == n ? void 0 : n.dataset, es(function() {
                                        var t, n, r, i, o, a, u, l, s, c, d, m;
                                        return em(this, function(v) {
                                            switch (v.label) {
                                                case 0:
                                                    return [4, es(function() {
                                                        var t, n, r, i, o, a, u, l, s;
                                                        return em(this, function(c) {
                                                            var d, f;
                                                            switch (c.label) {
                                                                case 0:
                                                                    if ((t = eB.parseUpsellCookie()) && 0 !== Object.keys(t).length && (!t.targetItemUrl || e.startsWith(t.targetItemUrl)) || (aL("AutoPurchasePotentialHackingActionSpotted2", ng), hd(nf, {
                                                                            itemPath: e,
                                                                            upsellCookieData: t
                                                                        }), nk(), f7(e)), (n = p) || (nk(), f7(e)), t.subscriptionTargetKey) return i = {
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
                                                                    return c.trys.push([1, 3, , 4]), [4, (a = t.collectibleItemId ? null == h ? void 0 : h.productId : t.productId, es(function() {
                                                                        var t, n;
                                                                        return em(this, function(r) {
                                                                            switch (r.label) {
                                                                                case 0:
                                                                                    if (!a) return [2, Promise.reject()];
                                                                                    r.label = 1;
                                                                                case 1:
                                                                                    return r.trys.push([1, 3, , 4]), [4, es(function() {
                                                                                        var e, t, n, r;
                                                                                        return em(this, function(i) {
                                                                                            switch (i.label) {
                                                                                                case 0:
                                                                                                    e = "/v1/products/{productId}".replace("{productId}", a), t = {
                                                                                                        url: "".concat(eH.EnvironmentUrls.economyApi).concat(e),
                                                                                                        withCredentials: !0
                                                                                                    }, i.label = 1;
                                                                                                case 1:
                                                                                                    return i.trys.push([1, 3, , 4]), [4, nw.get(t)];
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
                                                                                    if (!(t = r.sent()) || 0 === Object.keys(t).length) return aL("AutoPurchasePotentialHackingActionSpotted3", ng), hd(np, {
                                                                                        itemPath: e,
                                                                                        productId: a
                                                                                    }), [2, Promise.reject()];
                                                                                    return [2, t];
                                                                                case 3:
                                                                                    return n = r.sent(), aL("AutoPurchasePotentialHackingActionSpotted4", ng), hd(nh, {
                                                                                        itemPath: e,
                                                                                        productId: a,
                                                                                        error: n
                                                                                    }), [2, Promise.reject(n)];
                                                                                case 4:
                                                                                    return [2]
                                                                            }
                                                                        })
                                                                    })())];
                                                                case 2:
                                                                    return o = c.sent(), [3, 4];
                                                                case 3:
                                                                    return u = c.sent(), hd(nm, {
                                                                        itemPath: e,
                                                                        upsellCookieData: t,
                                                                        error: u
                                                                    }), nk(), f7(e), [2, Promise.reject()];
                                                                case 4:
                                                                    return [4, (d = o.assetId, f = o.assetType, es(function() {
                                                                        var e, t, n, r, i;
                                                                        return em(this, function(o) {
                                                                            switch (o.label) {
                                                                                case 0:
                                                                                    f === t4 ? (t = "/v1/game-passes", e = {
                                                                                        gamePassIds: d
                                                                                    }) : f === t6 ? (t = "/v1/bundles/thumbnails", e = {
                                                                                        bundleIds: d
                                                                                    }) : (t = "/v1/assets", e = {
                                                                                        assetIds: d
                                                                                    }), e = eO({}, e, t9), n = {
                                                                                        url: "".concat(eH.EnvironmentUrls.thumbnailsApi).concat(t),
                                                                                        withCredentials: !0
                                                                                    }, o.label = 1;
                                                                                case 1:
                                                                                    return o.trys.push([1, 3, , 4]), [4, nw.get(n, e)];
                                                                                case 2:
                                                                                    if (i = eC((r = o.sent()).data.data, 1)[0], 200 !== r.status || !i) return [2, Promise.resolve(null)];
                                                                                    return [2, Promise.resolve(i.imageUrl)];
                                                                                case 3:
                                                                                    return o.sent(), [2, Promise.resolve(null)];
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
                                                                        itemId: o.assetId || (null == h ? void 0 : h.itemId),
                                                                        itemName: o.assetName || (null == h ? void 0 : h.itemName),
                                                                        assetType: o.assetType || (null == h ? void 0 : h.assetType),
                                                                        assetGranted: null == h ? void 0 : h.assetGranted,
                                                                        assetTypeDisplayName: o.assetTypeDisplayName || (null == h ? void 0 : h.assetTypeDisplayName),
                                                                        assetTypeId: null == h ? void 0 : h.assetTypeId,
                                                                        productId: o.productId || t.productId || (null == h ? void 0 : h.productId),
                                                                        itemType: o.assetType || (null == h ? void 0 : h.itemType),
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
                                                    n = (t = eC.apply(void 0, [v.sent(), 2]))[0], i = (r = t[1]).placeproductpromotionId, o = "LibraryItem" === (hc.PageNameProvider.getInternalPageName() || ""), a = parseInt(n.userBalanceRobux, 10), u = parseInt(r.expectedCurrency, 10), l = parseInt(r.expectedPrice, 10), s = parseInt(r.expectedSellerId, 10), c = {
                                                        itemContainerElemClassList: null == f ? void 0 : f.classList,
                                                        assetType: r.assetType,
                                                        assetName: (0, nP.escapeHtml)(r.itemName),
                                                        expectedSellerId: s,
                                                        expectedCurrency: u,
                                                        expectedPrice: l,
                                                        productId: r.productId,
                                                        isLibrary: o,
                                                        itemThumbnailUrl: n.imageurl,
                                                        itemPath: e,
                                                        alertImageUrl: n.alerturl,
                                                        userBalance: a,
                                                        itemPurchaseAjaxData: n,
                                                        itemDetail: r
                                                    }, i && (c.expectedPromoId = parseInt(i, 10)), r.userassetId && (c.userAssetId = parseInt(r.userassetId, 10)), (m = function(e) {
                                                        if (!e) return [];
                                                        try {
                                                            var t = window.sessionStorage.getItem(nL(e));
                                                            if (!t) return [];
                                                            var n = JSON.parse(t);
                                                            if (Array.isArray(n)) return n.filter(function(e) {
                                                                return "string" == typeof e
                                                            });
                                                            return []
                                                        } catch (e) {
                                                            return []
                                                        }
                                                    }(d = eB.parseUpsellCookie().upsellUuid)).length && (c.offerIds = m);
                                                    if (d) try {
                                                        window.sessionStorage.removeItem(nL(d))
                                                    } catch (e) {}
                                                    return [2, c]
                                            }
                                        })
                                    })())];
                                case 2:
                                    return i = d.sent(), [3, 4];
                                case 3:
                                    return d.sent(), this.loadingOverlay.hide(), nk(), [2, Promise.resolve()];
                                case 4:
                                    o = this.translationResource.get(no, {}), a = i.userBalance, u = i.expectedPrice, d.label = 5;
                                case 5:
                                    if (d.trys.push([5, 9, , 10]), e.startsWith(t1) && (null == (l = document.getElementById("tab-store")) || l.click()), !(a > u)) return [3, 7];
                                    return this.loadingOverlay.updateMessage(o), [4, ha(i, t, this.loadingOverlay, this.translationResource)];
                                case 6:
                                    return d.sent(), this._state.purchased = !0, [2, Promise.resolve()];
                                case 7:
                                    return [4, this._checkBalanceAndPurchase(i, t)];
                                case 8:
                                    return d.sent(), [3, 10];
                                case 9:
                                    return s = d.sent(), this.loadingOverlay.hide(), aL(nA, null == i ? void 0 : i.assetType), hd(nv, {
                                        itemPurchaseObj: i,
                                        error: s
                                    }), nk(), [3, 10];
                                case 10:
                                    return [2, Promise.resolve()]
                            }
                        })
                    }).apply(this, arguments)
                }
            }]), e
        }();
    if (void 0 === window.Roblox && (window.Roblox = {}), void 0 === window.Roblox.ItemPurchaseUpsellService) {
        window.Roblox.ItemPurchaseUpsellService = new hp;
        var hm = !1;
        X = function() {
            if (!hm && eu) {
                hm = !0;
                var e = eu.createElement("div");
                eu.body.appendChild(e), (0, en.render)((0, ee.createElement)(nz), e)
            }
        }
    }
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "ItemPurchaseUpsell");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/itemPurchaseUpsell-cd64d6ebf94b4b19.js.map