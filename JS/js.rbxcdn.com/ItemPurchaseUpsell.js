! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "95c33a5fa9f148e3f1b3d0b222e2acdecec62de9"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "b0a5abff-4ad2-4940-9678-d3172e8ea009", e._sentryDebugIdIdentifier = "sentry-dbid-b0a5abff-4ad2-4940-9678-d3172e8ea009")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e, t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R, N, I, D, B, O, U, F, M, L, k, H, j, G, W, V, X, z, K, Y, q, Z, Q = {},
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

    function eP(e) {
        return function(e) {
            if (Array.isArray(e)) return e_(e)
        }(e) || ew(e) || eA(e) || function() {
            throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }
    eP(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(eP(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
    var eS = eP(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(eP(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
        eT = eP(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(eP(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"])),
        eR = function(e) {
            var t = eC(e.split("-"), 2),
                n = t[0],
                r = t[1];
            return "".concat(n, "-").concat(null == r ? void 0 : r.toUpperCase())
        };
    eP(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(eP(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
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
                    if ((0, ey.arrayIncludes)(eS, r)) return r.replace("_", "-")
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
            BUY_ROBUX_HYDRATION: "BuyRobuxHydration"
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

    function e7(e) {
        return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
    }

    function te() {
        return null != V || (V = "".concat(ej().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), V
    }
    var tt = function() {},
        tn = function(e, t) {
            return e << 3 | t
        },
        tr = tn(1, 2),
        ti = tn(2, 2),
        to = tn(5, 2),
        ta = tn(6, 2),
        tu = tn(8, 2),
        tl = tn(1, 2),
        ts = tn(2, 1),
        tc = tn(3, 0),
        td = tn(5, 2);
    tn(1, 2), tn(2, 1), tn(3, 0), tn(4, 2), tn(5, 2), tn(6, 0), tn(8, 2);
    var tf = tn(4, 0),
        th = tn(6, 2),
        tp = tn(7, 2);
    tn(1, 0), tn(2, 2);
    var tm = tn(1, 2),
        tv = tn(2, 2),
        tg = tn(1, 2);
    tn(1, 2), tn(2, 2), tn(1, 2);
    var tE = new TextEncoder,
        ty = function() {
            function e() {
                ed(this, e), ep(this, "buf", [])
            }
            return eh(e, [{
                key: "writeVarint",
                value: function(e) {
                    var t = (void 0 === e ? "undefined" : e7(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                    for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                    this.buf.push(Number(t))
                }
            }, {
                key: "writeString",
                value: function(e) {
                    var t = tE.encode(e);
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

    function tb(e, t, n) {
        var r = new ty;
        return r.writeVarint(tn(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
    }

    function tx(e) {
        var t = new ty;
        if (t.writeVarint(tl), t.writeString(e.name), t.writeVarint(ts), t.writeDouble(e.value), t.writeVarint(tc), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            var n = function(e) {
                var t = new ty,
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                        var e = eC(o.value, 2),
                            n = e[0],
                            r = e[1];
                        if ("string" == typeof r) {
                            var i = tb(n, tn(2, 2), function(e) {
                                e.writeString(r)
                            });
                            t.writeVarint(to), t.writeBytes(i)
                        } else if ("boolean" == typeof r) {
                            var a = tb(n, tn(2, 0), function(e) {
                                e.writeVarint(+!!r)
                            });
                            t.writeVarint(ta), t.writeBytes(a)
                        } else if ((void 0 === r ? "undefined" : e7(r)) === "bigint") {
                            var u = tb(n, tn(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(ti), t.writeBytes(u)
                        } else if ("number" == typeof r)
                            if (Number.isFinite(r))
                                if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                    var l = tb(n, tn(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(tr), t.writeBytes(l)
                                } else if (Number.isInteger(r)) {
                            var s = tb(n, tn(2, 0), function(e) {
                                e.writeVarint(BigInt(r))
                            });
                            t.writeVarint(ti), t.writeBytes(s)
                        } else {
                            var c = tb(n, tn(2, 1), function(e) {
                                e.writeDouble(r)
                            });
                            t.writeVarint(tu), t.writeBytes(c)
                        } else {
                            var d = tb(n, tn(2, 2), function(e) {
                                e.writeString(String(r))
                            });
                            t.writeVarint(to), t.writeBytes(d)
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
            t.writeVarint(td), t.writeBytes(n)
        }
        return t.toBytes()
    }

    function t_(e, t, n) {
        var r = new ty;
        r.writeVarint(tf), r.writeVarint(n);
        var i = !0,
            o = !1,
            a = void 0;
        try {
            for (var u, l = e[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
                var s = u.value;
                r.writeVarint(th), r.writeBytes(s)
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
                r.writeVarint(tp), r.writeBytes(m)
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

    function tA(e) {
        var t = new ty;
        t.writeVarint(tm), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(tv), t.writeBytes(e);
        var n = t.toBytes(),
            r = new ty;
        return r.writeVarint(tg), r.writeBytes(n), r.toBytes()
    }
    var tC = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

    function tw(e) {
        return tC.test(e)
    }
    var tP = [],
        tS = !1,
        tT = !1;

    function tR(e, t) {
        var n, r, i = e.map(function(e) {
                return {
                    name: e.name,
                    value: e.value,
                    timestampMs: e.timestampMs,
                    attributes: e.attributes
                }
            }),
            o = BigInt(Date.now());
        !0 === t || tT || "u" > typeof document && "hidden" === document.visibilityState ? (n = tA(t_(i.map(tx), [], o)).buffer, fetch("".concat(te()).concat("/v1/events/single"), {
            method: "POST",
            headers: {
                "Content-Type": "application/x-protobuf"
            },
            body: n,
            credentials: "include",
            keepalive: !0
        }).catch(tt)) : (r = tA(t_(i.map(tx), [], o)), es(function() {
            var e, t, n, i, o, a, u, l, s, c, d, f, h;
            return em(this, function(p) {
                switch (p.label) {
                    case 0:
                        if ("u" < typeof CompressionStream) return [2, {
                            body: r.buffer,
                            compressed: !1
                        }];
                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(tt), t.close().catch(tt), n = [], [4, (i = e.readable.getReader()).read()];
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
            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(te()).concat("/v1/events/single"), {
                method: "POST",
                headers: r,
                body: t,
                credentials: "include",
                keepalive: !0
            })
        }).catch(tt)
    }

    function tN() {
        var e = !0,
            t = !1,
            n = void 0;
        try {
            for (var r, i = tP[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                var o = r.value.splice(0);
                0 !== o.length && tR(o, !0)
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

    function tI(e, t) {
        var n, r, i, o = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
            a = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

        function u(e, n) {
            (null == t ? void 0 : t.onError) ? t.onError(e, n): console.error(e, n)
        }
        if (!tw(e)) return u('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                name: e
            }),
            function() {};
        var l = [];
        return tP.push(l), tS || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                "hidden" === document.visibilityState && tN()
            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                tT = !0, tN()
            }), tS = !0),
            function(t, n, r) {
                var s = "".concat(e, "_").concat(t);
                if (! function(e, t) {
                        if (!tw(e)) return !1;
                        if (t) {
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                    var u = o.value;
                                    if (!tw(u)) return !1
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
                    }(s, n)) return void u("@rbx/web-telemetry: invalid event name or attribute key", {
                    name: t,
                    attributes: n
                });
                var c = null != r ? r : 1;
                if (!Number.isFinite(c)) return void u("@rbx/web-telemetry: value must be a finite number", {
                    name: t,
                    attributes: n
                });
                var d = n && Object.keys(n).length > 0 ? n : void 0;
                l.push({
                    name: s,
                    attributes: d,
                    value: c,
                    timestampMs: BigInt(Date.now())
                }), l.length >= o ? (void 0 !== i && (clearTimeout(i), i = void 0), tR(l.splice(0, o))) : void 0 === i && (i = setTimeout(function() {
                    for (i = void 0; l.length > 0;) tR(l.splice(0, o))
                }, a))
            }
    }
    var tD = "PaymentsFlowAnalytics",
        tB = function(e) {
            var t = e.publish,
                n = e.captureException,
                r = e.featureName;

            function i(e, t, i) {
                if (null != i) {
                    var o = ec(i, Error) ? i.name || "Error" : "UnknownError",
                        a = r ? "".concat(r, "_").concat(e) : e;
                    return null == n || n(i, {
                        error_counter: a
                    }), eU(eO({}, t), {
                        errorType: o
                    })
                }
                return t
            }
            return {
                trackCounter: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var i = eC(n, 2);
                    t(i[0], i[1])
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
                    t(a, s)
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
                    t(a, s)
                }
            }
        }({
            publish: tI(tD),
            captureException: function(e, t) {
                var n;
                null == ea || null == (n = ea.Sentry) || n.captureException(e, t ? {
                    tags: t
                } : void 0)
            },
            featureName: tD
        }),
        tO = tB.trackCounter,
        tU = tB.trackError,
        tF = "__rbxPaymentsFlowListenersAttached",
        tM = function(e) {
            var t = e.currentTarget;
            return null != t && "innerText" in t && "string" == typeof t.innerText ? t.innerText : ""
        },
        tL = function(e) {
            var t;
            null == eu || null == (t = eu.querySelector("#header li a.robux-menu-btn")) || t.addEventListener("click", function(t) {
                e.sendUserPurchaseFlowEvent({
                    triggerContext: eq.WEB_ROBUX_PURCHASE,
                    isMidPurchaseStep: !1,
                    viewName: eZ.NAVIGATION_MENU,
                    purchaseEventType: eQ.USER_INPUT,
                    viewMessage: tM(t)
                })
            })
        },
        tk = function(e) {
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
                    viewMessage: tM(t)
                })
            })
        },
        tH = function() {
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
        tj = "__rbxPaymentsFlowUuid",
        tG = function(e) {
            if (null != e && "type" in e && "string" == typeof e.type) return e.type
        },
        tW = [{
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
        tV = new eW(new eG({
            baseUrl: "https://ecsv2.".concat(ej().domain, "/www")
        })),
        tX = function() {
            return "function" == typeof(null == ea ? void 0 : ea.fetch)
        },
        tz = function() {
            var e = (0, ek.getDeviceMeta)();
            return (null == e ? void 0 : e.isIosApp) ? "iosApp" : (null == e ? void 0 : e.isAndroidApp) ? "androidApp" : [null == e ? void 0 : e.isInApp, null == e ? void 0 : e.isAmazonApp, null == e ? void 0 : e.isUWPApp, null == e ? void 0 : e.isXboxApp, null == e ? void 0 : e.isWin32App, null == e ? void 0 : e.isUniversalApp, null == e ? void 0 : e.isSamsungGalaxyStoreApp, null == e ? void 0 : e.isPcGdkApp, null == e ? void 0 : e.isStudio].some(function(e) {
                return !0 === e
            }) ? "otherApp" : "browser"
        },
        tK = function() {
            var e;
            return null != (e = null == eu ? void 0 : eu.visibilityState) ? e : "unknown"
        },
        tY = function(e, t, n, r, i) {
            var o;
            tO(e, {
                eventName: t,
                viewName: n,
                platform: r,
                visibility: tK(),
                elapsed: (o = Date.now() - i) < 100 ? "lt100ms" : o < 1e3 ? "lt1s" : o < 1e4 ? "lt10s" : "gte10s"
            })
        },
        tq = function(e, t, n, r) {
            var i = tz(),
                o = null != n ? n : "",
                a = "fetch" === r && tX() ? "fetch" : "img";
            tO("UserPaymentFlowEventSent", {
                transport: a,
                requestedTransport: r,
                eventName: t
            });
            var u = Date.now();
            "img" === a ? tV.sendEventViaImg(e, function(e) {
                e || tY("UserPaymentFlowEventImgFailed", t, o, i, u)
            }) : tV.sendEventViaFetch(e, function(e) {
                e || tY("UserPaymentFlowEventFetchFailed", t, o, i, u)
            }).catch(function(e) {
                tU("UserPaymentFlowSendEventKeepaliveError", null, e)
            })
        },
        tZ = new(function() {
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
                        tU("UserPaymentFlowStartFlowError", null, e)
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
                        s = t.isTerminalView;
                    if (e6()) try {
                        var c = e.reclassifyPlatformTriggeringContext({
                            triggerContext: r
                        });
                        if (this.eventMetadata = eO({}, this.eventMetadata, void 0 === l ? {} : l), !o && !a && !u) return void tU("UserPaymentFlowWrongUsageOfMethod");
                        this.adoptSharedTriggerContext(), !this.triggerContext && (this.triggerContext = c, this.writePaymentFlowContextIntoCookie(), i && tO("UserPaymentFlowMidPurchaseStepTriggeredWithoutCtx")), this.sendEvent({
                            eventName: "UserPurchaseFlow",
                            viewName: o,
                            purchaseEventType: a,
                            viewMessage: u
                        }, n), void 0 !== s && s && this.handleTerminalPage(n)
                    } catch (e) {
                        tU("UserPaymentFlowSendUserEventError", null, e)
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
                        if (!i && !o && !a) return void tU("UserPaymentFlowWrongUsageOfMethod");
                        this.adoptSharedTriggerContext(), this.triggerContext || (this.triggerContext = u, this.writePaymentFlowContextIntoCookie()), this.sendEvent({
                            eventName: "UserPurchaseStatus",
                            viewName: a,
                            viewMessage: o,
                            status: i
                        }, n), e.isTerminalView(a) && this.handleTerminalPage(n)
                    } catch (e) {
                        tU("UserPaymentFlowSendStatusEventError", null, e)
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
                    if (null != ea && tj in ea) {
                        var e = ea[tj];
                        "string" == typeof e && "" !== e && (this.purchaseFlowUuid = e)
                    }
                }
            }, {
                key: "publishSharedFlowUuid",
                value: function() {
                    null != ea && this.purchaseFlowUuid && Object.assign(ea, ep({}, tj, this.purchaseFlowUuid))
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
                        u = t.status;
                    if (this.adoptSharedFlowUuid(), !this.purchaseFlowUuid || !this.triggerContext) return void tU("UserPaymentFlowSendEventWithoutUuidOrCtx");
                    if (null != ea) {
                        var l = e.getReferralUrl(),
                            s = e.extractView(l),
                            c = e.extractView(ea.location.href),
                            d = "fetch" === n && tX() ? "fetch" : "img",
                            f = JSON.stringify(eU(eO({}, this.eventMetadata, void 0 === this.webStack ? {} : {
                                webStack: this.webStack
                            }), {
                                eventTransport: d
                            }));
                        tq({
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
                                refurl: l.substring(0, 200),
                                prev_view_path: s,
                                current_view_path: c,
                                event_metadata: f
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
                            r = tG(n);
                        if (!t && "back_forward" !== r && "reload" !== r) return;
                        var i = e9.loadFromCookie();
                        i && (i.purchaseFlowUuid && (this.purchaseFlowUuid = i.purchaseFlowUuid), i.triggeringContext && (this.triggerContext = i.triggeringContext))
                    } catch (e) {
                        tU("UserPaymentFlowLoadPreExistingCtxError", null, e)
                    }
                }
            }, {
                key: "handleTerminalPage",
                value: function(e) {
                    if (this.purchaseFlowUuid) {
                        if (!this.triggerContext) return void tU("UserPaymentFlowFlowEndedWithoutTriggerContext");
                        e9.stop(), this.sendStatusEvent({
                            triggerContext: this.triggerContext,
                            status: e$.PAYMENT_FLOW_ENDED
                        }, e), tO("UserPaymentFlowFlowEnded")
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
                        return tH(eu.referrer, null == ea || null == (e = ea.frames.top) ? void 0 : e.document.referrer)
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
                        for (var u, l = tW[Symbol.iterator](); !(i = (u = l.next()).done); i = !0) {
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
    if (null != eu && (null == ea || !0 !== Reflect.get(ea, tF) && (Object.assign(ea, ep({}, tF, !0)), 1))) {
        var tQ = function() {
            tL(tZ), (null == eu ? void 0 : eu.getElementById("display-price-container")) == null && tk(tZ)
        };
        "loading" === eu.readyState ? eu.addEventListener("DOMContentLoaded", tQ) : tQ()
    }
    var tJ = "/info/terms",
        t$ = "ItemPurchaseAjaxData",
        t0 = "/games/",
        t1 = "Purchasing.PurchaseDialog",
        t2 = "CommonUI.Controls",
        t3 = "Feature.Premium",
        t5 = "Game Pass",
        t4 = "Bundle",
        t6 = "Subscription",
        t8 = {
            size: "150x150",
            format: "Png",
            isCircular: !1
        },
        t9 = "Action.BuyRobuxAndItem",
        t7 = "Action.BuyRobux",
        ne = "Action.Cancel",
        nt = "Heading.InsufficientRobux",
        nn = "Heading.InsufficientRobuxNew",
        nr = "Message.InsufficientRobuxAskToPurchasePackage",
        ni = "Label.PurchasingTheItem",
        no = "Action.Ok",
        na = "Action.Cancel",
        nu = "U13PaymentModal",
        nl = "ParentalConsentWarningPaymentModal13To17",
        ns = "U13MonthlyThreshold1Modal",
        nc = "U13MonthlyThreshold2Modal",
        nd = "COOKIE_PARSE_FAILED",
        nf = "PRODUCT_INFO_REQUEST_FAILED",
        nh = "PRODUCT_INFO_EMPTY",
        np = "PRODUCT_ID_NOT_EXIST",
        nm = "UPSELL_FAILED",
        nv = "NoTypeParsedYet",
        ng = "UpsellShown",
        nE = "UpsellCancelled",
        ny = "UpsellCancelledFromU13Modal",
        nb = "CancelledFromLeaveRobloxModal",
        nx = "AutoPurchaseSucceed",
        n_ = "AutoPurchaseFailed",
        nA = "U13PaymentModalFailedToShow",
        nC = window.Roblox["core-scripts"].http.http;

    function nw(e, t, n) {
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
                        return o.trys.push([1, 3, , 4]), [4, nC.post(i, r)];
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
        nS = window.Roblox["core-scripts"].endpoints,
        nT = window.Roblox["core-scripts"].util.url,
        nR = function(e) {
            if (!e.trim()) return null;
            try {
                return BigInt(e)
            } catch (e) {
                return null
            }
        },
        nN = function(e) {
            return e > 0 && e <= Number.MAX_SAFE_INTEGER ? e.toString() : null
        },
        nI = function(e) {
            var t = nR(e);
            return null == t ? null : nN(t)
        },
        nD = "blackbird",
        nB = function(e) {
            var t, n, r, i, o = null != (t = e.userid) ? t : e.user,
                a = null == o ? void 0 : null != (n = nI(o)) ? n : void 0;
            if ("string" == typeof a) return {
                isAuthenticated: !0,
                id: a,
                userName: null != (r = e.name) ? r : e.userName,
                displayName: null != (i = e.displayname) ? i : e.userDisplayName,
                isPremiumUser: "true" === e.ispremiumuser || "true" === e.userIsPremium,
                membership: e.membership === nD || e.userMembership === nD ? nD : void 0,
                isVerified: "true" === e.hasverifiedbadge || "true" === e.userHasVerifiedBadge,
                isUnder13: "true" === e.isunder13 || "AgeUnder13" === e.userAgeBracket
            }
        },
        nO = function() {
            if ("u" > typeof document) {
                var e, t;
                return nB(null != (e = null == (t = document.querySelector('meta[name="user-data"]')) ? void 0 : t.dataset) ? e : document.documentElement.dataset)
            }
        },
        nU = window.Roblox["core-scripts"].format.number;

    function nF(e) {
        var t = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
            n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
            r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
            i = (0, nU.formatNumber)(e),
            o = n ? "<s>".concat(i, "</s>") : i;
        return r ? "<span class='icon-robux-16x16 light-theme'></span><span class='text'>".concat(o, "</span>") : t ? "<span class='icon-robux-16x16'></span><span class='text-robux'>".concat(o, "</span>") : "<span class='icon-robux-gray-16x16'></span><span class='text'>".concat(o, "</span>")
    }

    function nM(e) {
        return "".concat("RBXUpsellOfferIds:").concat(e)
    }

    function nL() {
        if (eB.expireUpsellCookie(), window.history) {
            var e = new URL(window.location.href);
            e.searchParams.delete(eB.constants.UPSELL_QUERY_PARAM_KEY);
            var t = e.href;
            window.history.pushState({
                path: t
            }, "", t)
        }
    }
    var nk = window.ReactJSX,
        nH = [],
        nj = 0,
        nG = [],
        nW = function() {
            nG.forEach(function(e) {
                return e(nH)
            })
        };

    function nV() {
        var e = nj;
        nj += 1;
        var t = !1;
        return {
            render: function(n) {
                t || (nH = nH.some(function(t) {
                    return t.key === e
                }) ? nH.map(function(t) {
                    return t.key === e ? {
                        key: e,
                        element: n
                    } : t
                }) : eP(nH).concat([{
                    key: e,
                    element: n
                }]), 0 === nG.length && (null == X || X()), nW())
            },
            remove: function() {
                t = !0, nH.some(function(t) {
                    return t.key === e
                }) && (nH = nH.filter(function(t) {
                    return t.key !== e
                }), nW())
            }
        }
    }

    function nX() {
        var e = eC((0, ee.useState)(nH), 2),
            t = e[0],
            n = e[1],
            r = eC((0, ee.useState)(!1), 2),
            i = r[0],
            o = r[1];
        return ((0, ee.useEffect)(function() {
            var e = function(t) {
                n(t), o(nG[0] === e)
            };
            return nG.push(e), e(nH),
                function() {
                    nG.splice(nG.indexOf(e), 1), nW()
                }
        }, []), i && 0 !== t.length && eu) ? (0, en.createPortal)(t.map(function(e) {
            var t = e.key,
                n = e.element;
            return (0, nk.jsx)("div", {
                children: n
            }, t)
        }), eu.body) : null
    }

    function nz(e, t) {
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
    var nK = function() {
            for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                var n, r, i = "";
                if ("string" == typeof t || "number" == typeof t) i += t;
                else if ("object" == (void 0 === t ? "undefined" : e7(t)))
                    if (Array.isArray(t)) {
                        var o = t.length;
                        for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                    } else
                        for (r in t) t[r] && (i && (i += " "), i += r);
                return i
            }(e)) && (r && (r += " "), r += t);
            return r
        },
        nY = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
        nq = function(e) {
            var t = e.className;
            return et().createElement("div", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-state-layer",
                className: nK("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
            })
        };

    function nZ(e) {
        return eb(e) || ew(e) || eA(e) || ex()
    }
    var nQ = {
            XSmall: "size-[var(--icon-size-xsmall)]",
            Small: "size-[var(--icon-size-small)]",
            Medium: "size-[var(--icon-size-medium)]",
            Large: "size-[var(--icon-size-large)]",
            XLarge: "size-[var(--icon-size-xlarge)]",
            XXLarge: "size-[var(--icon-size-xxlarge)]"
        },
        nJ = et().forwardRef(function(e, t) {
            var n = nZ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.name,
                a = r.size,
                u = r.className,
                l = (r.children, nz(r, ["name", "size", "className", "children"])),
                s = eC(i, 1)[0];
            return et().createElement("span", eO({
                ref: s,
                "aria-hidden": !0,
                "data-testid": "foundation-web-icon",
                className: nK("grow-0 shrink-0 basis-auto icon", o, nQ[void 0 === a ? "Medium" : a], u)
            }, l))
        });
    nJ.displayName = "Icon";
    var n$ = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        n0 = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        },
        n1 = function(e) {
            var t = e.variant,
                n = e.size,
                r = e.isCircular,
                i = e.className,
                o = nz(e, ["variant", "size", "isCircular", "className"]);
            return et().createElement("button", eO({
                type: "button",
                className: nK("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", nY, n0[t], n$[n], r && "radius-circle", i)
            }, o), et().createElement(nq, null), et().createElement(nJ, {
                name: "icon-regular-x",
                size: n
            }))
        };

    function n2(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }

    function n3(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function n5() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return function(e) {
            var n = !1,
                r = t.map(function(t) {
                    var r = n3(t, e);
                    return n || "function" != typeof r || (n = !0), r
                });
            if (n) return function() {
                for (var e = 0; e < r.length; e++) {
                    var n = r[e];
                    "function" == typeof n ? n() : n3(t[e], null)
                }
            }
        }
    }

    function n4() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return ee.useCallback(n5.apply(void 0, eP(t)), t)
    }

    function n6(e) {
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
            n = eP(n).concat([r]);
            var a = function(t) {
                var n, r = t.scope,
                    a = t.children,
                    u = nz(t, ["scope", "children"]),
                    l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                    s = ee.useMemo(function() {
                        return u
                    }, Object.values(u));
                return (0, nk.jsx)(l.Provider, {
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
        }, n8.apply(void 0, [r].concat(eP(t)))]
    }

    function n8() {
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
    var n9 = (null == (z = globalThis) ? void 0 : z.document) ? ee.useLayoutEffect : function() {},
        n7 = ee[" useId ".trim().toString()] || function() {},
        re = 0;

    function rt(e) {
        var t = eC(ee.useState(n7()), 2),
            n = t[0],
            r = t[1];
        return n9(function() {
            e || r(function(e) {
                return null != e ? e : String(re++)
            })
        }, [e]), e || (n ? "radix-".concat(n) : "")
    }

    function rn(e) {
        var t = ee.useRef(e);
        return ee.useEffect(function() {
            t.current = e
        }), ee.useMemo(function() {
            return function() {
                for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eP(r)))
            }
        }, [])
    }

    function rr(e) {
        var t, n, r, i, o, a, u, l = e.prop,
            s = e.defaultProp,
            c = e.onChange,
            d = void 0 === c ? function() {} : c,
            f = eC((n = (t = {
                defaultProp: s,
                onChange: d
            }).defaultProp, r = t.onChange, o = eC(i = ee.useState(n), 1)[0], a = ee.useRef(o), u = rn(r), ee.useEffect(function() {
                a.current !== o && (u(o), a.current = o)
            }, [o, a, u]), i), 2),
            h = f[0],
            p = f[1],
            m = void 0 !== l,
            v = m ? l : h,
            g = rn(d);
        return [v, ee.useCallback(function(e) {
            if (m) {
                var t = "function" == typeof e ? e(l) : e;
                t !== l && g(t)
            } else p(e)
        }, [m, l, p, g])]
    }
    var ri = window.RadixUI["react-dismissable-layer"],
        ro = window.RadixUI["react-focus-scope"];

    function ra(e) {
        var t, n, r = (t = e, (n = ee.forwardRef(function(e, t) {
                var n = e.children,
                    r = nz(e, ["children"]);
                if (ee.isValidElement(n)) {
                    var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                        c = function(e, t) {
                            var n = eO({}, t);
                            for (var r in t) ! function(r) {
                                var i = e[r],
                                    o = t[r];
                                /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    o.apply(void 0, eP(t)), i.apply(void 0, eP(t))
                                } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                            }(r);
                            return eO({}, e, n)
                        }(r, n.props);
                    return n.type !== ee.Fragment && (c.ref = t ? n5(t, s) : s), ee.cloneElement(n, c)
                }
                return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
            })).displayName = "".concat(t, ".SlotClone"), n),
            i = ee.forwardRef(function(e, t) {
                var n = e.children,
                    i = nz(e, ["children"]),
                    o = ee.Children.toArray(n),
                    a = o.find(rl);
                if (a) {
                    var u = a.props.children,
                        l = o.map(function(e) {
                            return e !== a ? e : ee.Children.count(u) > 1 ? ee.Children.only(null) : ee.isValidElement(u) ? u.props.children : null
                        });
                    return (0, nk.jsx)(r, eU(eO({}, i), {
                        ref: t,
                        children: ee.isValidElement(u) ? ee.cloneElement(u, void 0, l) : null
                    }))
                }
                return (0, nk.jsx)(r, eU(eO({}, i), {
                    ref: t,
                    children: n
                }))
            });
        return i.displayName = "".concat(e, ".Slot"), i
    }
    var ru = Symbol("radix.slottable");

    function rl(e) {
        return ee.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ru
    }
    var rs = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
            var n = ra("Primitive.".concat(t)),
                r = ee.forwardRef(function(e, r) {
                    var i = e.asChild,
                        o = nz(e, ["asChild"]),
                        a = i ? n : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nk.jsx)(a, eU(eO({}, o), {
                        ref: r
                    }))
                });
            return r.displayName = "Primitive.".concat(t), eU(eO({}, e), ep({}, t, r))
        }, {}),
        rc = ee.forwardRef(function(e, t) {
            var n, r, i = e.container,
                o = nz(e, ["container"]),
                a = eC(ee.useState(!1), 2),
                u = a[0],
                l = a[1];
            n9(function() {
                return l(!0)
            }, []);
            var s = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
            return s ? er().createPortal((0, nk.jsx)(rs.div, eU(eO({}, o), {
                ref: t
            })), s) : null
        });
    rc.displayName = "Portal";
    var rd = function(e) {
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
                var e = rf(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), n9(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = rf(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), n9(function() {
                if (o) {
                    var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = rf(u.current).includes(e.animationName);
                            if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                var i = o.style.animationFillMode;
                                o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === o && (s.current = rf(u.current))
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
            _ = n4(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? ee.cloneElement(x, {
            ref: _
        }) : null
    };

    function rf(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    rd.displayName = "Presence";
    var rh = window.RadixUI["react-focus-guards"],
        rp = function() {
            return (rp = Object.assign || function(e) {
                for (var t, n = 1, r = arguments.length; n < r; n++)
                    for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                return e
            }).apply(this, arguments)
        };

    function rm(e, t) {
        var n = {};
        for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
        if (null != e && "function" == typeof Object.getOwnPropertySymbols)
            for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
        return n
    }
    var rv = "right-scroll-bar-position",
        rg = "width-before-scroll-bar";

    function rE(e, t) {
        return "function" == typeof e ? e(t) : e && (e.current = t), e
    }
    var ry = "u" > typeof window ? ee.useLayoutEffect : ee.useEffect,
        rb = new WeakMap,
        rx = (void 0 === t && (t = {}), (void 0 === n && (n = function(e) {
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
        }).options = rp({
            async: !0,
            ssr: !1
        }, t), o),
        r_ = function() {},
        rA = ee.forwardRef(function(e, t) {
            var n, r, i, o, a = ee.useRef(null),
                u = ee.useState({
                    onScrollCapture: r_,
                    onWheelCapture: r_,
                    onTouchMoveCapture: r_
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
                A = rm(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                C = (n = [a, t], r = function(e) {
                    return n.forEach(function(t) {
                        return rE(t, e)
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
                })[0]).callback = r, o = i.facade, ry(function() {
                    var e = rb.get(o);
                    if (e) {
                        var t = new Set(e),
                            r = new Set(n),
                            i = o.current;
                        t.forEach(function(e) {
                            r.has(e) || rE(e, null)
                        }), r.forEach(function(e) {
                            t.has(e) || rE(e, i)
                        })
                    }
                    rb.set(o, n)
                }, [n]), o),
                w = rp(rp({}, A), l);
            return ee.createElement(ee.Fragment, null, p && ee.createElement(v, {
                sideCar: rx,
                removeScrollBar: h,
                shards: m,
                noRelative: g,
                noIsolation: E,
                inert: y,
                setCallbacks: s,
                allowPinchZoom: !!b,
                lockRef: a,
                gapMode: _
            }), c ? ee.cloneElement(ee.Children.only(d), rp(rp({}, w), {
                ref: C
            })) : ee.createElement(void 0 === x ? "div" : x, rp({}, w, {
                className: f,
                ref: C
            }), d))
        });
    rA.defaultProps = {
        enabled: !0,
        removeScrollBar: !0,
        inert: !1
    }, rA.classNames = {
        fullWidth: rg,
        zeroRight: rv
    };
    var rC = function(e) {
        var t = e.sideCar,
            n = rm(e, ["sideCar"]);
        if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
        var r = t.read();
        if (!r) throw Error("Sidecar medium not found");
        return ee.createElement(r, rp({}, n))
    };
    rC.isSideCarExport = !0;
    var rw = function() {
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
            var e = rw();
            return function(t, n) {
                ee.useEffect(function() {
                    return e.add(t),
                        function() {
                            e.remove()
                        }
                }, [t && n])
            }
        },
        rS = function() {
            var e = rP();
            return function(t) {
                return e(t.styles, t.dynamic), null
            }
        },
        rT = {
            left: 0,
            top: 0,
            right: 0,
            gap: 0
        },
        rR = function(e) {
            return parseInt(e || "", 10) || 0
        },
        rN = function(e) {
            var t = window.getComputedStyle(document.body),
                n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                r = t["padding" === e ? "paddingTop" : "marginTop"],
                i = t["padding" === e ? "paddingRight" : "marginRight"];
            return [rR(n), rR(r), rR(i)]
        },
        rI = function(e) {
            if (void 0 === e && (e = "margin"), "u" < typeof window) return rT;
            var t = rN(e),
                n = document.documentElement.clientWidth,
                r = window.innerWidth;
            return {
                left: t[0],
                top: t[1],
                right: t[2],
                gap: Math.max(0, r - n + t[2] - t[0])
            }
        },
        rD = rS(),
        rB = "data-scroll-locked",
        rO = function(e, t, n, r) {
            var i = e.left,
                o = e.top,
                a = e.right,
                u = e.gap;
            return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(u, "px ").concat(r, ";\n  }\n  body[").concat(rB, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(u, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(u, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(rv, " {\n    right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rg, " {\n    margin-right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rv, " .").concat(rv, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(rg, " .").concat(rg, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(rB, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(u, "px;\n  }\n")
        },
        rU = function() {
            var e = parseInt(document.body.getAttribute(rB) || "0", 10);
            return isFinite(e) ? e : 0
        },
        rF = function() {
            ee.useEffect(function() {
                return document.body.setAttribute(rB, (rU() + 1).toString()),
                    function() {
                        var e = rU() - 1;
                        e <= 0 ? document.body.removeAttribute(rB) : document.body.setAttribute(rB, e.toString())
                    }
            }, [])
        },
        rM = function(e) {
            var t = e.noRelative,
                n = e.noImportant,
                r = e.gapMode,
                i = void 0 === r ? "margin" : r;
            rF();
            var o = ee.useMemo(function() {
                return rI(i)
            }, [i]);
            return ee.createElement(rD, {
                styles: rO(o, !t, i, n ? "" : "!important")
            })
        },
        rL = !1;
    if ("u" > typeof window) try {
        var rk = Object.defineProperty({}, "passive", {
            get: function() {
                return rL = !0, !0
            }
        });
        window.addEventListener("test", rk, rk), window.removeEventListener("test", rk, rk)
    } catch (e) {
        rL = !1
    }
    var rH = !!rL && {
            passive: !1
        },
        rj = function(e, t) {
            if (!ec(e, Element)) return !1;
            var n = window.getComputedStyle(e);
            return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
        },
        rG = function(e, t) {
            var n = t.ownerDocument,
                r = t;
            do {
                if ("u" > typeof ShadowRoot && ec(r, ShadowRoot) && (r = r.host), rW(e, r)) {
                    var i = rV(e, r);
                    if (i[1] > i[2]) return !0
                }
                r = r.parentNode
            } while (r && r !== n.body);
            return !1
        },
        rW = function(e, t) {
            return "v" === e ? rj(t, "overflowY") : rj(t, "overflowX")
        },
        rV = function(e, t) {
            return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
        },
        rX = function(e, t, n, r, i) {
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
                var p = rV(e, l),
                    m = p[0],
                    v = p[1] - p[2] - a * m;
                (m || v) && rW(e, l) && (f += v, h += m);
                var g = l.parentNode;
                l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
            } while (!s && l !== document.body || s && (t.contains(l) || t === l));
            return d && (i && 1 > Math.abs(f) || !i && u > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -u > h) && (c = !0), c
        },
        rz = function(e) {
            return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
        },
        rK = function(e) {
            return [e.deltaX, e.deltaY]
        },
        rY = function(e) {
            return e && "current" in e ? e.current : e
        },
        rq = 0,
        rZ = [],
        rQ = (a = function(e) {
            var t = ee.useRef([]),
                n = ee.useRef([0, 0]),
                r = ee.useRef(),
                i = ee.useState(rq++)[0],
                o = ee.useState(rS)[0],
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
                    })([e.lockRef.current], (e.shards || []).map(rY), !0).filter(Boolean);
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
                    var i, o = rz(e),
                        u = n.current,
                        l = "deltaX" in e ? e.deltaX : u[0] - o[0],
                        s = "deltaY" in e ? e.deltaY : u[1] - o[1],
                        c = e.target,
                        d = Math.abs(l) > Math.abs(s) ? "h" : "v";
                    if ("touches" in e && "h" === d && "range" === c.type) return !1;
                    var f = rG(d, c);
                    if (!f) return !0;
                    if (f ? i = d : (i = "v" === d ? "h" : "v", f = rG(d, c)), !f) return !1;
                    if (!r.current && "changedTouches" in e && (l || s) && (r.current = i), !i) return !0;
                    var h = r.current || i;
                    return rX(h, t, e, "h" === h ? l : s, !0)
                }, []),
                l = ee.useCallback(function(e) {
                    if (rZ.length && rZ[rZ.length - 1] === o) {
                        var n = "deltaY" in e ? rK(e) : rz(e),
                            r = t.current.filter(function(t) {
                                var r;
                                return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                            })[0];
                        if (r && r.should) {
                            e.cancelable && e.preventDefault();
                            return
                        }
                        if (!r) {
                            var i = (a.current.shards || []).map(rY).filter(Boolean).filter(function(t) {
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
                    n.current = rz(e), r.current = void 0
                }, []),
                d = ee.useCallback(function(t) {
                    s(t.type, rK(t), t.target, u(t, e.lockRef.current))
                }, []),
                f = ee.useCallback(function(t) {
                    s(t.type, rz(t), t.target, u(t, e.lockRef.current))
                }, []);
            ee.useEffect(function() {
                return rZ.push(o), e.setCallbacks({
                        onScrollCapture: d,
                        onWheelCapture: d,
                        onTouchMoveCapture: f
                    }), document.addEventListener("wheel", l, rH), document.addEventListener("touchmove", l, rH), document.addEventListener("touchstart", c, rH),
                    function() {
                        rZ = rZ.filter(function(e) {
                            return e !== o
                        }), document.removeEventListener("wheel", l, rH), document.removeEventListener("touchmove", l, rH), document.removeEventListener("touchstart", c, rH)
                    }
            }, []);
            var h = e.removeScrollBar,
                p = e.inert;
            return ee.createElement(ee.Fragment, null, p ? ee.createElement(o, {
                styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
            }) : null, h ? ee.createElement(rM, {
                noRelative: e.noRelative,
                gapMode: e.gapMode
            }) : null)
        }, rx.useMedium(a), rC),
        rJ = ee.forwardRef(function(e, t) {
            return ee.createElement(rA, rp({}, e, {
                ref: t,
                sideCar: rQ
            }))
        });
    rJ.classNames = rA.classNames;
    var r$ = new WeakMap,
        r0 = new WeakMap,
        r1 = {},
        r2 = 0,
        r3 = function(e) {
            return e && (e.host || r3(e.parentNode))
        },
        r5 = function(e, t, n, r) {
            var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                if (t.contains(e)) return e;
                var n = r3(e);
                return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
            }).filter(function(e) {
                return !!e
            });
            r1[n] || (r1[n] = new WeakMap);
            var o = r1[n],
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
                            l = (r$.get(e) || 0) + 1,
                            s = (o.get(e) || 0) + 1;
                        r$.set(e, l), o.set(e, s), a.push(e), 1 === l && i && r0.set(e, !0), 1 === s && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                    } catch (t) {
                        console.error("aria-hidden: cannot operate on ", e, t)
                    }
                })
            };
            return c(t), u.clear(), r2++,
                function() {
                    a.forEach(function(e) {
                        var t = r$.get(e) - 1,
                            i = o.get(e) - 1;
                        r$.set(e, t), o.set(e, i), t || (r0.has(e) || e.removeAttribute(r), r0.delete(e)), i || e.removeAttribute(n)
                    }), --r2 || (r$ = new WeakMap, r$ = new WeakMap, r0 = new WeakMap, r1 = {})
                }
        },
        r4 = function(e, t, n) {
            void 0 === n && (n = "data-aria-hidden");
            var r = Array.from(Array.isArray(e) ? e : [e]),
                i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
            return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), r5(r, i, n, "aria-hidden")) : function() {
                return null
            }
        },
        r6 = "Dialog",
        r8 = eC(n6(r6), 2),
        r9 = r8[0];
    r8[1];
    var r7 = eC(r9(r6), 2),
        ie = r7[0],
        it = r7[1],
        ir = function(e) {
            var t = e.__scopeDialog,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                o = e.onOpenChange,
                a = e.modal,
                u = ee.useRef(null),
                l = ee.useRef(null),
                s = eC(rr({
                    prop: r,
                    defaultProp: i,
                    onChange: o
                }), 2),
                c = s[0],
                d = s[1];
            return (0, nk.jsx)(ie, {
                scope: t,
                triggerRef: u,
                contentRef: l,
                contentId: rt(),
                titleId: rt(),
                descriptionId: rt(),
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
    ir.displayName = r6;
    var ii = "DialogTrigger";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeDialog,
            r = nz(e, ["__scopeDialog"]),
            i = it(ii, n),
            o = n4(t, i.triggerRef);
        return (0, nk.jsx)(rs.button, eU(eO({
            type: "button",
            "aria-haspopup": "dialog",
            "aria-expanded": i.open,
            "aria-controls": i.contentId,
            "data-state": iw(i.open)
        }, r), {
            ref: o,
            onClick: n2(e.onClick, i.onOpenToggle)
        }))
    }).displayName = ii;
    var io = "DialogPortal",
        ia = eC(r9(io, {
            forceMount: void 0
        }), 2),
        iu = ia[0],
        il = ia[1],
        is = function(e) {
            var t = e.__scopeDialog,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                o = it(io, t);
            return (0, nk.jsx)(iu, {
                scope: t,
                forceMount: n,
                children: ee.Children.map(r, function(e) {
                    return (0, nk.jsx)(rd, {
                        present: n || o.open,
                        children: (0, nk.jsx)(rc, {
                            asChild: !0,
                            container: i,
                            children: e
                        })
                    })
                })
            })
        };
    is.displayName = io;
    var ic = "DialogOverlay",
        id = ee.forwardRef(function(e, t) {
            var n = il(ic, e.__scopeDialog),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = nz(e, ["forceMount"]),
                a = it(ic, e.__scopeDialog);
            return a.modal ? (0, nk.jsx)(rd, {
                present: i || a.open,
                children: (0, nk.jsx)(ip, eU(eO({}, o), {
                    ref: t
                }))
            }) : null
        });
    id.displayName = ic;
    var ih = ra("DialogOverlay.RemoveScroll"),
        ip = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nz(e, ["__scopeDialog"]),
                i = it(ic, n);
            return (0, nk.jsx)(rJ, {
                as: ih,
                allowPinchZoom: !0,
                shards: [i.contentRef],
                children: (0, nk.jsx)(rs.div, eU(eO({
                    "data-state": iw(i.open)
                }, r), {
                    ref: t,
                    style: eO({
                        pointerEvents: "auto"
                    }, r.style)
                }))
            })
        }),
        im = "DialogContent",
        iv = ee.forwardRef(function(e, t) {
            var n = il(im, e.__scopeDialog),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = nz(e, ["forceMount"]),
                a = it(im, e.__scopeDialog);
            return (0, nk.jsx)(rd, {
                present: i || a.open,
                children: a.modal ? (0, nk.jsx)(ig, eU(eO({}, o), {
                    ref: t
                })) : (0, nk.jsx)(iE, eU(eO({}, o), {
                    ref: t
                }))
            })
        });
    iv.displayName = im;
    var ig = ee.forwardRef(function(e, t) {
            var n = it(im, e.__scopeDialog),
                r = ee.useRef(null),
                i = n4(t, n.contentRef, r);
            return ee.useEffect(function() {
                var e = r.current;
                if (e) return r4(e)
            }, []), (0, nk.jsx)(iy, eU(eO({}, e), {
                ref: i,
                trapFocus: n.open,
                disableOutsidePointerEvents: !0,
                onCloseAutoFocus: n2(e.onCloseAutoFocus, function(e) {
                    var t;
                    e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                }),
                onPointerDownOutside: n2(e.onPointerDownOutside, function(e) {
                    var t = e.detail.originalEvent,
                        n = 0 === t.button && !0 === t.ctrlKey;
                    (2 === t.button || n) && e.preventDefault()
                }),
                onFocusOutside: n2(e.onFocusOutside, function(e) {
                    return e.preventDefault()
                })
            }))
        }),
        iE = ee.forwardRef(function(e, t) {
            var n = it(im, e.__scopeDialog),
                r = ee.useRef(!1),
                i = ee.useRef(!1);
            return (0, nk.jsx)(iy, eU(eO({}, e), {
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
        iy = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = e.trapFocus,
                i = e.onOpenAutoFocus,
                o = e.onCloseAutoFocus,
                a = nz(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                u = it(im, n),
                l = ee.useRef(null),
                s = n4(t, l);
            return (0, rh.useFocusGuards)(), (0, nk.jsxs)(nk.Fragment, {
                children: [(0, nk.jsx)(ro.FocusScope, {
                    asChild: !0,
                    loop: !0,
                    trapped: r,
                    onMountAutoFocus: i,
                    onUnmountAutoFocus: o,
                    children: (0, nk.jsx)(ri.DismissableLayer, eU(eO({
                        role: "dialog",
                        id: u.contentId,
                        "aria-describedby": u.descriptionId,
                        "aria-labelledby": u.titleId,
                        "data-state": iw(u.open)
                    }, a), {
                        ref: s,
                        onDismiss: function() {
                            return u.onOpenChange(!1)
                        }
                    }))
                }), (0, nk.jsxs)(nk.Fragment, {
                    children: [(0, nk.jsx)(iR, {
                        titleId: u.titleId
                    }), (0, nk.jsx)(iN, {
                        contentRef: l,
                        descriptionId: u.descriptionId
                    })]
                })]
            })
        }),
        ib = "DialogTitle",
        ix = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nz(e, ["__scopeDialog"]),
                i = it(ib, n);
            return (0, nk.jsx)(rs.h2, eU(eO({
                id: i.titleId
            }, r), {
                ref: t
            }))
        });
    ix.displayName = ib;
    var i_ = "DialogDescription";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeDialog,
            r = nz(e, ["__scopeDialog"]),
            i = it(i_, n);
        return (0, nk.jsx)(rs.p, eU(eO({
            id: i.descriptionId
        }, r), {
            ref: t
        }))
    }).displayName = i_;
    var iA = "DialogClose",
        iC = ee.forwardRef(function(e, t) {
            var n = e.__scopeDialog,
                r = nz(e, ["__scopeDialog"]),
                i = it(iA, n);
            return (0, nk.jsx)(rs.button, eU(eO({
                type: "button"
            }, r), {
                ref: t,
                onClick: n2(e.onClick, function() {
                    return i.onOpenChange(!1)
                })
            }))
        });

    function iw(e) {
        return e ? "open" : "closed"
    }
    iC.displayName = iA;
    var iP = "DialogTitleWarning",
        iS = eC((u = {
            contentName: im,
            titleName: ib,
            docsSlug: "dialog"
        }, l = ee.createContext(u), (s = function(e) {
            var t = e.children,
                n = nz(e, ["children"]),
                r = ee.useMemo(function() {
                    return n
                }, Object.values(n));
            return (0, nk.jsx)(l.Provider, {
                value: r,
                children: t
            })
        }).displayName = iP + "Provider", [s, function(e) {
            var t = ee.useContext(l);
            if (t) return t;
            if (void 0 !== u) return u;
            throw Error("`".concat(e, "` must be used within `").concat(iP, "`"))
        }]), 2),
        iT = (iS[0], iS[1]),
        iR = function(e) {
            var t = e.titleId,
                n = iT(iP),
                r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
            return ee.useEffect(function() {
                t && (document.getElementById(t) || console.error(r))
            }, [r, t]), null
        },
        iN = function(e) {
            var t = e.contentRef,
                n = e.descriptionId,
                r = iT("DialogDescriptionWarning"),
                i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
            return ee.useEffect(function() {
                var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                n && r && (document.getElementById(n) || console.warn(i))
            }, [i, t, n]), null
        };

    function iI(e) {
        var t, n, r = (t = e, (n = ee.forwardRef(function(e, t) {
                var n = e.children,
                    r = nz(e, ["children"]);
                if (ee.isValidElement(n)) {
                    var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                        c = function(e, t) {
                            var n = eO({}, t);
                            for (var r in t) ! function(r) {
                                var i = e[r],
                                    o = t[r];
                                /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    var r = o.apply(void 0, eP(t));
                                    return i.apply(void 0, eP(t)), r
                                } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                            }(r);
                            return eO({}, e, n)
                        }(r, n.props);
                    return n.type !== ee.Fragment && (c.ref = t ? n5(t, s) : s), ee.cloneElement(n, c)
                }
                return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
            })).displayName = "".concat(t, ".SlotClone"), n),
            i = ee.forwardRef(function(e, t) {
                var n = e.children,
                    i = nz(e, ["children"]),
                    o = ee.Children.toArray(n),
                    a = o.find(iB);
                if (a) {
                    var u = a.props.children,
                        l = o.map(function(e) {
                            return e !== a ? e : ee.Children.count(u) > 1 ? ee.Children.only(null) : ee.isValidElement(u) ? u.props.children : null
                        });
                    return (0, nk.jsx)(r, eU(eO({}, i), {
                        ref: t,
                        children: ee.isValidElement(u) ? ee.cloneElement(u, void 0, l) : null
                    }))
                }
                return (0, nk.jsx)(r, eU(eO({}, i), {
                    ref: t,
                    children: n
                }))
            });
        return i.displayName = "".concat(e, ".Slot"), i
    }
    var iD = Symbol("radix.slottable");

    function iB(e) {
        return ee.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === iD
    }
    var iO = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
            var n = iI("Primitive.".concat(t)),
                r = ee.forwardRef(function(e, r) {
                    var i = e.asChild,
                        o = nz(e, ["asChild"]),
                        a = i ? n : t;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nk.jsx)(a, eU(eO({}, o), {
                        ref: r
                    }))
                });
            return r.displayName = "Primitive.".concat(t), eU(eO({}, e), ep({}, t, r))
        }, {}),
        iU = Object.freeze({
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
        iF = ee.forwardRef(function(e, t) {
            return (0, nk.jsx)(iO.span, eU(eO({}, e), {
                ref: t,
                style: eO({}, iU, e.style)
            }))
        });
    iF.displayName = "VisuallyHidden";
    var iM = (0, ee.createContext)({
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            hasMarginTop: !0,
            hasMarginBottom: !0,
            hasDescription: !1,
            type: "Default"
        }),
        iL = function() {
            var e = (0, ee.useContext)(iM);
            if (!e) throw Error("Dialog components must be used within a Dialog");
            return e
        },
        ik = {
            Small: "padding-x-large",
            Medium: "padding-x-xlarge",
            Large: "padding-x-xlarge"
        },
        iH = {
            Small: "padding-top-large",
            Medium: "padding-top-xlarge",
            Large: "padding-top-xlarge"
        },
        ij = {
            Small: "padding-bottom-large",
            Medium: "padding-bottom-xlarge",
            Large: "padding-bottom-xlarge"
        },
        iG = function(e) {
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
            }, [g, t]), et().createElement(iM.Provider, {
                value: E
            }, et().createElement(ir, {
                open: t,
                onOpenChange: n
            }, r))
        };
    iG.displayName = "Dialog";
    var iW = function(e) {
        var t = e.children,
            n = e.className,
            r = e.style,
            i = e.overlayClassName,
            o = e.overlayStyle,
            a = e.onOpenAutoFocus,
            u = nz(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
            l = iL(),
            s = l.size,
            c = l.isModal,
            d = l.hasCloseAffordance,
            f = l.closeLabel,
            h = l.hasDescription,
            p = nK("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
            m = nK("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
        return et().createElement(is, null, et().createElement(id, {
            className: p,
            style: o
        }, et().createElement(iv, eO({
            className: m,
            "data-size": s,
            style: r,
            onOpenAutoFocus: a
        }, !h && {
            "aria-describedby": void 0
        }, u), d && et().createElement("div", {
            className: "absolute foundation-web-dialog-close-container"
        }, et().createElement(iC, {
            asChild: !0
        }, et().createElement(n1, {
            variant: "OverMedia",
            size: s,
            isCircular: !0,
            "aria-label": f
        }))), t)))
    };
    iW.displayName = "DialogContent";
    var iV = function(e) {
        var t = e.children,
            n = e.className,
            r = nz(e, ["children", "className"]),
            i = iL(),
            o = i.size,
            a = i.hasMarginTop,
            u = i.hasMarginBottom,
            l = nK(ik[o], a && iH[o], u && ij[o], n);
        return et().createElement("div", eO({
            className: l
        }, r), t)
    };
    iV.displayName = "DialogBody";
    var iX = function(e) {
        var t = e.children,
            n = e.className,
            r = e.hidden,
            i = nz(e, ["children", "className", "hidden"]),
            o = et().createElement(ix, eO({
                className: n
            }, i), t);
        return r ? et().createElement(iF, null, o) : o
    };
    iX.displayName = "DialogTitle";
    var iz = function(e) {
        var t = e.children,
            n = e.className,
            r = nz(e, ["children", "className"]),
            i = iL().size,
            o = nK(ik[i], ij[i], n);
        return et().createElement("div", eO({
            className: o
        }, r), t)
    };
    iz.displayName = "DialogFooter";
    var iK = "opacity-[0.5]",
        iY = function(e) {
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
        iq = Symbol.for("react.lazy"),
        iZ = ee[" use ".trim().toString()];

    function iQ(e) {
        var t;
        return null != e && (void 0 === e ? "undefined" : e7(e)) === "object" && "$$typeof" in e && e.$$typeof === iq && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : e7(t)) === "object" && null !== t && "then" in t
    }
    var iJ = ((e = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = nz(e, ["children"]);
            if (iQ(n) && "function" == typeof iZ && (n = iZ(n._payload)), ee.isValidElement(n)) {
                var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                    c = function(e, t) {
                        var n = eO({}, t);
                        for (var r in t) ! function(r) {
                            var i = e[r],
                                o = t[r];
                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                var r = o.apply(void 0, eP(t));
                                return i.apply(void 0, eP(t)), r
                            } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                        }(r);
                        return eO({}, e, n)
                    }(r, n.props);
                return n.type !== ee.Fragment && (c.ref = t ? n5(t, s) : s), ee.cloneElement(n, c)
            }
            return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
        })).displayName = "".concat("Slot", ".SlotClone"), c = e, (d = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = nz(e, ["children"]);
            iQ(n) && "function" == typeof iZ && (n = iZ(n._payload));
            var i = ee.Children.toArray(n),
                o = i.find(i0);
            if (o) {
                var a = o.props.children,
                    u = i.map(function(e) {
                        return e !== o ? e : ee.Children.count(a) > 1 ? ee.Children.only(null) : ee.isValidElement(a) ? a.props.children : null
                    });
                return (0, nk.jsx)(c, eU(eO({}, r), {
                    ref: t,
                    children: ee.isValidElement(a) ? ee.cloneElement(a, void 0, u) : null
                }))
            }
            return (0, nk.jsx)(c, eU(eO({}, r), {
                ref: t,
                children: n
            }))
        })).displayName = "".concat("Slot", ".Slot"), d),
        i$ = Symbol("radix.slottable");

    function i0(e) {
        return ee.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === i$
    }
    var i1 = {
            Large: 24,
            Medium: 20,
            Small: 16,
            XSmall: 12
        },
        i2 = {
            Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
            Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
            Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
            XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
        },
        i3 = {
            Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-alert", "content-action-alert"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        i5 = {
            Emphasis: ["bg-action-standard", "content-action-standard"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-standard", "content-action-standard"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-standard", "content-action-standard"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        i4 = (0, ee.forwardRef)(function(e, t) {
            var n = nZ([e, t]),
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
                E = nz(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                y = eC(i, 1)[0],
                b = nK("foundation-web-button", s ? iK : [nY, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", i2[p], s ? i5[v] : i3[v], a),
                x = eO({
                    textDecoration: "none"
                }, u),
                _ = function(e) {
                    return et().createElement(et().Fragment, null, et().createElement(nq, null), d && et().createElement("div", {
                        "aria-hidden": "true",
                        className: "absolute flex"
                    }, et().createElement(iY, {
                        width: i1[p],
                        height: i1[p]
                    })), et().createElement("span", {
                        className: nK("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", d && "invisible")
                    }, f && et().createElement(nJ, {
                        name: f,
                        size: p
                    }), et().createElement("span", {
                        className: "padding-y-xsmall text-truncate-end text-no-wrap"
                    }, e)))
                };
            if (g) {
                E.as;
                var A = nz(E, ["as"]),
                    C = et().Children.only(o);
                return et().createElement(iJ, eU(eO({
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
                    P = nz(E, ["as", "href"]);
                return et().createElement("a", eU(eO({
                    ref: y
                }, P), {
                    "aria-disabled": s,
                    href: s ? void 0 : w,
                    className: b,
                    style: x
                }), _(o))
            }
            E.as;
            var S = nz(E, ["as"]);
            return et().createElement("button", eU(eO({
                ref: y,
                type: "button"
            }, S), {
                disabled: s,
                className: b,
                style: x
            }), _(o))
        });

    function i6(e) {
        return (i6 = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
            return e.__proto__ || Object.getPrototypeOf(e)
        })(e)
    }

    function i8() {
        try {
            var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
        } catch (e) {}
        return (i8 = function() {
            return !!e
        })()
    }

    function i9(e, t, n) {
        t = i6(t);
        var r = i8() ? Reflect.construct(t, n || [], i6(e).constructor) : t.apply(e, n);
        if (r && ("object" === e7(r) || "function" == typeof r)) return r;
        if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
        return e
    }

    function i7(e, t) {
        return (i7 = Object.setPrototypeOf || function(e, t) {
            return e.__proto__ = t, e
        })(e, t)
    }

    function oe(e, t, n) {
        return (oe = i8() ? Reflect.construct : function(e, t, n) {
            var r = [null];
            r.push.apply(r, t);
            var i = new(Function.bind.apply(e, r));
            return n && i7(i, n.prototype), i
        }).apply(null, arguments)
    }

    function ot(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
        e.prototype = Object.create(t && t.prototype, {
            constructor: {
                value: e,
                writable: !0,
                configurable: !0
            }
        }), t && i7(e, t)
    }

    function on(e) {
        var t = "function" == typeof Map ? new Map : void 0;
        return (on = function(e) {
            if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
            if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
            if (void 0 !== t) {
                if (t.has(e)) return t.get(e);
                t.set(e, n)
            }

            function n() {
                return oe(e, arguments, i6(this).constructor)
            }
            return n.prototype = Object.create(e.prototype, {
                constructor: {
                    value: n,
                    enumerable: !1,
                    writable: !0,
                    configurable: !0
                }
            }), i7(n, e)
        })(e)
    }

    function or(e, t) {
        var n = t && t.cache ? t.cache : ol,
            r = t && t.serializer ? t.serializer : oa;
        return (t && t.strategy ? t.strategy : function(e, t) {
            var n, r, i = 1 === e.length ? oi : oo;
            return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
        })(e, {
            cache: n,
            serializer: r
        })
    }

    function oi(e, t, n, r) {
        var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
            o = t.get(i);
        return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
    }

    function oo(e, t, n) {
        var r = Array.prototype.slice.call(arguments, 3),
            i = n(r),
            o = t.get(i);
        return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
    }
    var oa = function() {
            return JSON.stringify(arguments)
        },
        ou = function() {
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
        ol = {
            create: function() {
                return new ou
            }
        },
        os = {
            variadic: function(e, t) {
                var n, r;
                return n = t.cache.create(), r = t.serializer, oo.bind(this, e, n, r)
            },
            monadic: function(e, t) {
                var n, r;
                return n = t.cache.create(), r = t.serializer, oi.bind(this, e, n, r)
            }
        },
        oc = function(e) {
            function t(e, n) {
                ed(this, t);
                var r, i = e;
                return n && (i += ": " + n), (r = i9(this, t, [i])).code = e, n && (r.originalMessage = n), r
            }
            return ot(t, e), t
        }(on(Error)),
        od = ((f = od || {}).MISSING_MESSAGE = "MISSING_MESSAGE", f.MISSING_FORMAT = "MISSING_FORMAT", f.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", f.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", f.INVALID_MESSAGE = "INVALID_MESSAGE", f.INVALID_KEY = "INVALID_KEY", f.FORMATTING_ERROR = "FORMATTING_ERROR", f);

    function of(e, t) {
        return or(e, {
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
            strategy: os.variadic
        })
    }

    function oh(e, t) {
        return of(function() {
            for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
            return oe(e, eP(n))
        }, t)
    }

    function op() {
        return (op = Object.assign || function(e) {
            for (var t = 1; t < arguments.length; t++) {
                var n = arguments[t];
                for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
            }
            return e
        }).apply(this, arguments)
    }
    var om = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
        ov = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
        og = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
        oE = /^(@+)?(\+|#+)?[rs]?$/g,
        oy = /(\*)(0+)|(#+)(0+)|(0+)/g,
        ob = /^(0+)$/;

    function ox(e) {
        var t = {};
        return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(oE, function(e, n, r) {
            return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
        }), t
    }

    function o_(e) {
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

    function oA(e) {
        var t = o_(e);
        return t || {}
    }
    var oC = ((h = {})[h.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", h[h.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", h[h.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", h[h.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", h[h.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", h[h.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", h[h.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", h[h.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", h[h.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", h[h.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", h[h.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", h[h.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", h[h.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", h[h.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", h[h.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", h[h.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", h[h.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", h[h.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", h[h.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", h[h.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", h[h.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", h[h.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", h[h.INVALID_TAG = 23] = "INVALID_TAG", h[h.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", h[h.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", h[h.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", h);

    function ow(e) {
        return !!(e && (void 0 === e ? "undefined" : e7(e)) === "object" && 0 === e.type)
    }

    function oP(e) {
        return !!(e && (void 0 === e ? "undefined" : e7(e)) === "object" && 1 === e.type)
    }
    var oS = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
        oT = {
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
        oR = new RegExp("^".concat(oS.source, "*")),
        oN = new RegExp("".concat(oS.source, "*$"));

    function oI(e, t) {
        return {
            start: e,
            end: t
        }
    }
    var oD = !!Object.fromEntries,
        oB = !!String.prototype.trimStart,
        oO = !!String.prototype.trimEnd,
        oU = oD ? Object.fromEntries : function(e) {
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
        oF = oB ? function(e) {
            return e.trimStart()
        } : function(e) {
            return e.replace(oR, "")
        },
        oM = oO ? function(e) {
            return e.trimEnd()
        } : function(e) {
            return e.replace(oN, "")
        },
        oL = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
        ok = function() {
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
                                        location: oI(n, this.clonePosition())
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
                                location: oI(a, this.clonePosition())
                            })
                        } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                            if (60 === i && !this.ignoreTag && oH(this.peek() || 0)) {
                                var u = this.parseTag(e, t);
                                if (u.err) return u;
                                r.push(u.val)
                            } else {
                                var l = this.parseLiteral(e, t);
                                if (l.err) return l;
                                r.push(l.val)
                            }
                        else if (!n) return this.error(26, oI(this.clonePosition(), this.clonePosition()));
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
                            location: oI(n, this.clonePosition())
                        },
                        err: null
                    };
                    if (!this.bumpIf(">")) return this.error(23, oI(n, this.clonePosition()));
                    var i = this.parseMessage(e + 1, t, !0);
                    if (i.err) return i;
                    var o = i.val,
                        a = this.clonePosition();
                    if (!this.bumpIf("</")) return this.error(27, oI(n, this.clonePosition()));
                    if (this.isEOF() || !oH(this.char())) return this.error(23, oI(a, this.clonePosition()));
                    var u = this.clonePosition();
                    return r !== this.parseTagName() ? this.error(26, oI(u, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                        val: {
                            type: 8,
                            value: r,
                            children: o,
                            location: oI(n, this.clonePosition())
                        },
                        err: null
                    } : this.error(23, oI(a, this.clonePosition()))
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
                            location: oI(n, this.clonePosition())
                        },
                        err: null
                    }
                }
            }, {
                key: "tryParseLeftAngleBracket",
                value: function() {
                    var e;
                    return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (oH(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, oI(n, this.clonePosition()));
                    if (125 === this.char()) return this.bump(), this.error(2, oI(n, this.clonePosition()));
                    var r = this.parseIdentifierIfPossible().value;
                    if (!r) return this.error(3, oI(n, this.clonePosition()));
                    if (this.bumpSpace(), this.isEOF()) return this.error(1, oI(n, this.clonePosition()));
                    switch (this.char()) {
                        case 125:
                            return this.bump(), {
                                val: {
                                    type: 1,
                                    value: r,
                                    location: oI(n, this.clonePosition())
                                },
                                err: null
                            };
                        case 44:
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, oI(n, this.clonePosition()));
                            return this.parseArgumentOptions(e, t, r, n);
                        default:
                            return this.error(3, oI(n, this.clonePosition()))
                    }
                }
            }, {
                key: "parseIdentifierIfPossible",
                value: function() {
                    var e, t, n = this.clonePosition(),
                        r = this.offset(),
                        i = (e = this.message, oL.lastIndex = r, null != (t = oL.exec(e)[1]) ? t : ""),
                        o = r + i.length;
                    return this.bumpTo(o), {
                        value: i,
                        location: oI(n, this.clonePosition())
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
                            return this.error(4, oI(i, a));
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
                                var d = oM(c.val);
                                if (0 === d.length) return this.error(6, oI(this.clonePosition(), this.clonePosition()));
                                l = {
                                    style: d,
                                    styleLocation: oI(s, this.clonePosition())
                                }
                            }
                            var f = this.tryParseArgumentClose(r);
                            if (f.err) return f;
                            var h = oI(r, this.clonePosition());
                            if (l && l.style.startsWith("::")) {
                                var p = oF(l.style.slice(2));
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
                                                    return "root" !== r && (t = e.maximize().region), (oT[t || ""] || oT[r || ""] || oT["".concat(r, "-001")] || oT["001"])[0]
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
                                            parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(om, function(e) {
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
                            if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, oI(E, eO({}, E)));
                            this.bumpSpace();
                            var y = this.parseIdentifierIfPossible(),
                                b = 0;
                            if ("select" !== o && "offset" === y.value) {
                                if (!this.bumpIf(":")) return this.error(13, oI(this.clonePosition(), this.clonePosition()));
                                this.bumpSpace();
                                var x = this.tryParseDecimalInteger(13, 14);
                                if (x.err) return x;
                                this.bumpSpace(), y = this.parseIdentifierIfPossible(), b = x.val
                            }
                            var _ = this.tryParsePluralOrSelectOptions(e, o, t, y);
                            if (_.err) return _;
                            var A = this.tryParseArgumentClose(r);
                            if (A.err) return A;
                            var C = oI(r, this.clonePosition());
                            if ("select" === o) return {
                                val: {
                                    type: 5,
                                    value: n,
                                    options: oU(_.val),
                                    location: C
                                },
                                err: null
                            };
                            return {
                                val: {
                                    type: 6,
                                    value: n,
                                    options: oU(_.val),
                                    offset: b,
                                    pluralType: "plural" === o ? "cardinal" : "ordinal",
                                    location: C
                                }, err: null
                            };
                        default:
                            return this.error(5, oI(i, a))
                    }
                }
            }, {
                key: "tryParseArgumentClose",
                value: function(e) {
                    return this.isEOF() || 125 !== this.char() ? this.error(1, oI(e, this.clonePosition())) : (this.bump(), {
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
                            if (!this.bumpUntil("'")) return this.error(11, oI(n, this.clonePosition()));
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
                            var t = e.split(ov).filter(function(e) {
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
                                    var s = nZ(l),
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
                                                    return eO({}, e, oA(t))
                                                }, {}));
                                                continue;
                                            case "engineering":
                                                t = eO(eU(eO({}, t), {
                                                    notation: "engineering"
                                                }), u.options.reduce(function(e, t) {
                                                    return eO({}, e, oA(t))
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
                                                u.options[0].replace(oy, function(e, n, r, i, o, a) {
                                                    if (n) t.minimumIntegerDigits = r.length;
                                                    else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                    else if (a) throw Error("We currently do not support exact integer digits");
                                                    return ""
                                                });
                                                continue
                                        }
                                        if (ob.test(u.stem)) {
                                            t.minimumIntegerDigits = u.stem.length;
                                            continue
                                        }
                                        if (og.test(u.stem)) {
                                            if (u.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                            u.stem.replace(og, function(e, n, r, i, o, a) {
                                                return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                            });
                                            var l = u.options[0];
                                            "w" === l ? t = eU(eO({}, t), {
                                                trailingZeroDisplay: "stripIfInteger"
                                            }) : l && (t = eO({}, t, ox(l)));
                                            continue
                                        }
                                        if (oE.test(u.stem)) {
                                            t = eO({}, t, ox(u.stem));
                                            continue
                                        }
                                        var s = o_(u.stem);
                                        s && (t = eO({}, t, s));
                                        var c = function(e) {
                                            var t;
                                            if ("E" === e[0] && "E" === e[1] ? (t = {
                                                    notation: "engineering"
                                                }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                    notation: "scientific"
                                                }, e = e.slice(1)), t) {
                                                var n = e.slice(0, 2);
                                                if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !ob.test(e)) throw Error("Malformed concise eng/scientific notation");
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
                                l = oI(c, this.clonePosition()), u = this.message.slice(c.offset, this.offset())
                            } else break
                        }
                        if (a.has(u)) return this.error("select" === t ? 21 : 20, l);
                        "other" === u && (i = !0), this.bumpSpace();
                        var f = this.clonePosition();
                        if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, oI(this.clonePosition(), this.clonePosition()));
                        var h = this.parseMessage(e + 1, t, n);
                        if (h.err) return h;
                        var p = this.tryParseArgumentClose(f);
                        if (p.err) return p;
                        o.push([u, {
                            value: h.val,
                            location: oI(f, this.clonePosition())
                        }]), a.add(u), this.bumpSpace(), u = (s = this.parseIdentifierIfPossible()).value, l = s.location
                    }
                    return 0 === o.length ? this.error("select" === t ? 15 : 16, oI(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, oI(this.clonePosition(), this.clonePosition())) : {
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
                    var u = oI(r, this.clonePosition());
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

    function oH(e) {
        return e >= 97 && e <= 122 || e >= 65 && e <= 90
    }
    var oj = function(e) {
            function t(e, n, r) {
                var i;
                return ed(this, t), (i = i9(this, t, [e])).code = n, i.originalMessage = r, i
            }
            return ot(t, e), eh(t, [{
                key: "toString",
                value: function() {
                    return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                }
            }]), t
        }(on(Error)),
        oG = function(e) {
            function t(e, n, r, i) {
                return ed(this, t), i9(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
            }
            return ot(t, e), t
        }(oj),
        oW = function(e) {
            function t(e, n, r) {
                return ed(this, t), i9(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
            }
            return ot(t, e), t
        }(oj),
        oV = function(e) {
            function t(e, n) {
                return ed(this, t), i9(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
            }
            return ot(t, e), t
        }(oj);

    function oX(e) {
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
    var oz = ((Y = function() {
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
                                if (!(o && m in o)) throw new oV(m, u);
                                var v = o[m];
                                if (1 === p.type) {
                                    v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : e7(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : e7(v)) === "bigint" ? String(v) : ""), l.push({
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
                                    var y = "string" == typeof p.style ? i.number[p.style] : ow(p.style) ? p.style.parsedOptions : void 0;
                                    if (y && y.scale) {
                                        var b = y.scale || 1;
                                        if ((void 0 === v ? "undefined" : e7(v)) === "bigint") {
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
                                    if ("function" != typeof A) throw new oW(_, "function", u);
                                    var C = A(e(x, n, r, i, o, a).map(function(e) {
                                        return e.value
                                    }));
                                    Array.isArray(C) || (C = [C]), l.push.apply(l, eP(C.map(function(e) {
                                        return {
                                            type: +("string" != typeof e),
                                            value: e
                                        }
                                    })))
                                }
                                if (5 === p.type) {
                                    var w = v,
                                        P = (Object.prototype.hasOwnProperty.call(p.options, w) ? p.options[w] : void 0) || p.options.other;
                                    if (!P) throw new oG(p.value, v, Object.keys(p.options), u);
                                    l.push.apply(l, eP(e(P.value, n, r, i, o)));
                                    continue
                                }
                                if (6 === p.type) {
                                    var S = "=".concat(v),
                                        T = Object.prototype.hasOwnProperty.call(p.options, S) ? p.options[S] : void 0;
                                    if (!T) {
                                        if (!Intl.PluralRules) throw new oj('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", u);
                                        var R = (void 0 === v ? "undefined" : e7(v)) === "bigint" ? Number(v) : v,
                                            N = r.getPluralRules(n, {
                                                type: p.pluralType
                                            }).select(R - (p.offset || 0));
                                        T = (Object.prototype.hasOwnProperty.call(p.options, N) ? p.options[N] : void 0) || p.options.other
                                    }
                                    if (!T) throw new oG(p.value, v, Object.keys(p.options), u);
                                    var I = (void 0 === v ? "undefined" : e7(v)) === "bigint" ? Number(v) : v;
                                    l.push.apply(l, eP(e(T.value, n, r, i, o, I - (p.offset || 0))));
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
                    }(u), op({}, u));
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
                    getNumberFormat: or(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return oe(Intl.NumberFormat, eP(t))
                    }, {
                        cache: oX(e.number),
                        strategy: os.variadic
                    }),
                    getDateTimeFormat: or(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return oe(Intl.DateTimeFormat, eP(t))
                    }, {
                        cache: oX(e.dateTime),
                        strategy: os.variadic
                    }),
                    getPluralRules: or(function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return oe(Intl.PluralRules, eP(t))
                    }, {
                        cache: oX(e.pluralRules),
                        strategy: os.variadic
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
            n = new ok(e, t = eO({
                shouldParseSkeletons: !0,
                requiresOtherClause: !0
            }, t)).parse();
        if (n.err) {
            var r = SyntaxError(oC[n.err.kind]);
            throw r.location = n.err.location, r.originalMessage = n.err.message, r
        }
        return (null == t ? void 0 : t.captureLocation) || function e(t) {
            t.forEach(function(t) {
                if (delete t.location, 5 === t.type || 6 === t.type)
                    for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                else 2 === t.type && ow(t.style) || (3 === t.type || 4 === t.type) && oP(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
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

    function oK() {
        for (var e, t, n, r, i, o = arguments.length, a = Array(o), u = 0; u < o; u++) a[u] = arguments[u];
        var l = eC(a, 4),
            s = (l[0], l[1]),
            c = l[2],
            d = l[3];
        if (Array.isArray(s)) throw new oc(od.INVALID_MESSAGE, void 0);
        if ("object" == (void 0 === s ? "undefined" : e7(s))) throw new oc(od.INSUFFICIENT_PATH, void 0);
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
        m.getMessageFormat || (m.getMessageFormat = of(function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            return new oz(t[0], t[1], t[2], eO({
                formatters: m
            }, t[3]))
        }, h.message));
        try {
            i = m.getMessageFormat(s, g, (e = oz.formats.date, t = oz.formats.time, n = eO({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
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
            throw new oc(od.INVALID_MESSAGE, void 0)
        }
        var y = i.format(c);
        return (0, ee.isValidElement)(y) || Array.isArray(y) || "string" == typeof y ? y : String(y)
    }

    function oY() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return t.filter(Boolean).join(".")
    }

    function oq(e) {
        return oY(e.namespace, e.key)
    }

    function oZ(e) {
        console.error(e)
    }

    function oQ(e, t, n, r) {
        var i = oY(r, n);
        if (!t) throw Error(i);
        var o = t;
        return n.split(".").forEach(function(t) {
            var n = o[t];
            if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
            o = n
        }), o
    }
    oK.raw = !0;
    var oJ = (0, ee.createContext)(void 0);

    function o$(e) {
        var t = e.children,
            n = e.formats,
            r = e.getMessageFallback,
            i = e.locale,
            o = e.messages,
            a = e.now,
            u = e.onError,
            l = e.timeZone,
            s = (0, ee.useContext)(oJ),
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
                    getDateTimeFormat: oh(Intl.DateTimeFormat, c.dateTime),
                    getNumberFormat: oh(Intl.NumberFormat, c.number),
                    getPluralRules: oh(Intl.PluralRules, c.pluralRules),
                    getRelativeTimeFormat: oh(Intl.RelativeTimeFormat, c.relativeTime),
                    getListFormat: oh(Intl.ListFormat, c.list),
                    getDisplayNames: oh(Intl.DisplayNames, c.displayNames)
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
                }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, eU(eO({}, nz(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                    formats: t || void 0,
                    messages: h || void 0,
                    onError: p || oZ,
                    getMessageFallback: f || oq
                }))), {
                    formatters: d,
                    cache: c
                })
            }, [c, n, d, r, i, o, a, u, s, l]);
        return (0, nk.jsx)(oJ.Provider, {
            value: f,
            children: t
        })
    }

    function o0() {
        var e = (0, ee.useContext)(oJ);
        if (!e) throw Error(void 0);
        return e
    }
    var o1 = !1,
        o2 = "u" < typeof window,
        o3 = function(e) {
            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                n = Number.parseInt(e, t);
            return Number.isNaN(n) ? null : n
        },
        o5 = function(e) {
            var t = e.charCodeAt(0);
            return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
        },
        o4 = function(e) {
            return e >= "0" && e <= "9"
        },
        o6 = /^[0-9a-f]{4}$/i,
        o8 = ["number", "date", "time"],
        o9 = ["plural", "selectordinal"],
        o7 = function() {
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
                            r = o6.test(n) ? o3(n, 16) : null;
                        return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                    }
                    return o5(e) ? (this.position += 1, e) : null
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
                        for (; o4(this.peek());) this.position += 1;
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
                        r = o8.find(function(e) {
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
                    var o = o9.find(function(e) {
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
                    if (this.consume("{"), this.whitespace(), o4(this.peek())) t = this.number();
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
        ae = function(e, t) {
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
        at = function(e, t) {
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
                if ("text" === e.type) return ae(e.value.replaceAll("\\#", "#"), t);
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
                        return "".concat(r, " {").concat(at(i, n), "}")
                    }).join(" "),
                    i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
            }).join("")
        },
        an = function(e) {
            var t = new o7(e).parse();
            return null == t || t.every(function(e) {
                return "text" === e.type
            }) ? ae(e, !1) : at(t, !1)
        },
        ar = function(e) {
            return e.replaceAll(".", ":")
        },
        ai = function() {
            if ("u" < typeof window) return {};
            var e = window.Roblox;
            return null != e ? e : {}
        },
        ao = function(e) {
            return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                var t = eC(e, 2),
                    n = t[0],
                    r = t[1];
                return null == r ? [] : [
                    [ar(n), an(r)]
                ]
            }))
        },
        aa = function(e) {
            var t = ai(),
                n = t.Lang,
                r = t.LangDynamic,
                i = t.LangDynamicDefault;
            return Object.fromEntries(e.map(function(e) {
                return [ar(e), eO({}, ao(null == i ? void 0 : i[e]), ao(null == n ? void 0 : n[e]), ao(null == r ? void 0 : r[e]))]
            }))
        },
        au = function(e) {
            var t = e.namespaces,
                n = e.locale,
                r = e.children,
                i = t.join(","),
                o = (0, ee.useMemo)(function() {
                    return aa(t)
                }, [i]);
            return (0, nk.jsx)(o$, {
                locale: null != n ? n : eI(),
                messages: o,
                children: r
            })
        },
        al = (0, ee.createContext)(void 0),
        as = function(e) {
            var t = e.useTranslate;
            return (0, e.render)(t())
        },
        ac = function(e) {
            var t = e.translate,
                n = e.namespaces,
                r = e.useTranslate,
                i = e.render,
                o = null != t ? t : (0, ee.useContext)(al);
            return o ? (0, nk.jsx)(al.Provider, {
                value: o,
                children: i(o)
            }) : (0, nk.jsx)(au, {
                namespaces: n,
                children: (0, nk.jsx)(as, {
                    useTranslate: r,
                    render: i
                })
            })
        },
        ad = "__FN_nvfToKPAOuiV__",
        af = "__FN_END_nvfToKPAOuiV__",
        ah = new RegExp("".concat(ad, "(\\d+)\\|")),
        ap = new RegExp("".concat(af, "(\\d+)\\|")),
        am = function(e, t, n) {
            var r = eO({}, n),
                i = {};
            t.forEach(function(e, t) {
                var n = t.toString(),
                    o = "".concat(ad).concat(n, "|"),
                    a = "".concat(af).concat(n, "|");
                r[e.opening] = o, r[e.closing] = a, i[n] = {
                    start: o,
                    end: a,
                    render: e.render
                }
            });
            var o = function(e) {
                    var t = [],
                        n = ah.exec(e),
                        r = ap.exec(e);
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
                        t.push.apply(t, eP(c))
                    }
                    return t
                },
                a = o(e(r));
            return null == a ? null : a.filter(function(e) {
                return "" !== e
            }).map(function(e, t) {
                return (0, nk.jsx)(ee.Fragment, {
                    children: e
                }, t)
            })
        },
        av = "WwwCommon",
        ag = function(e) {
            var t = e.publish,
                n = e.captureException,
                r = e.featureName;

            function i(e, t, i) {
                if (null != i) {
                    var o = ec(i, Error) ? i.name || "Error" : "UnknownError",
                        a = r ? "".concat(r, "_").concat(e) : e;
                    return null == n || n(i, {
                        error_counter: a
                    }), eU(eO({}, t), {
                        errorType: o
                    })
                }
                return t
            }
            return {
                trackCounter: function() {
                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                    var i = eC(n, 2);
                    t(i[0], i[1])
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
                    t(a, s)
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
                    t(a, s)
                }
            }
        }({
            publish: tI(av)
        });
    ag.trackCounter;
    var aE = ag.trackError;
    ag.trackCriticalError;
    var ay = function() {
            if ("u" > typeof document) {
                var e = document.querySelector('meta[name="page-meta"]');
                return null == e ? void 0 : e.dataset.internalPageName
            }
        },
        ab = function(e) {
            return "string" == typeof e && e.length > 0
        },
        ax = function(e, t, n) {
            var r;
            "u" > typeof window && aE(e, {
                key: n,
                namespace: t,
                internalPageName: null != (r = ay()) ? r : "unknown"
            })
        },
        a_ = function(e) {
            var t, n, r, i, o, a, u, l, s, c, d, f, h, p = (t = ar(e), n = {
                "!": o0().messages
            }, r = t ? "!.".concat(t) : "!", o = (i = o0()).cache, a = i.formats, u = i.formatters, l = i.getMessageFallback, s = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || o1 || !o2 || (o1 = !0, c(new oc(od.ENVIRONMENT_FALLBACK, void 0))), (0, ee.useMemo)(function() {
                var e, t;
                return t = function(e, t, n) {
                        try {
                            if (!t) throw Error(void 0);
                            var r = n ? oQ(e, t, n) : t;
                            if (!r) throw Error(n);
                            return r
                        } catch (e) {
                            return new oc(od.MISSING_MESSAGE, e.message)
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
                            o = void 0 === i ? oq : i,
                            a = e.locale,
                            u = e.messagesOrError,
                            l = e.namespace,
                            s = e.onError,
                            c = e.timeZone,
                            d = ec(u, oc);

                        function f(e, t, n, r) {
                            var i = new oc(t, n);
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
                                m = oQ(a, u, e, l)
                            } catch (t) {
                                if (!p) return f(e, od.MISSING_MESSAGE, t.message, p);
                                m = p
                            }
                            try {
                                var E, y = oY(l, e);
                                return oK(y, m, i ? (E = {}, Object.keys(i).forEach(function(e) {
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
                                return ec(t, oc) ? (v = t.code, g = t.originalMessage) : (v = od.FORMATTING_ERROR, g = t.message), f(e, v, g, p)
                            }
                        }

                        function p(e, t, n, r) {
                            var i = h(e, t, n, r);
                            return "string" != typeof i ? f(e, od.INVALID_MESSAGE, void 0) : i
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
                                return oQ(a, u, e, l)
                            } catch (t) {
                                return f(e, od.MISSING_MESSAGE, t.message)
                            }
                        }, p.has = function(e) {
                            if (d) return !1;
                            try {
                                return oQ(a, u, e, l), !0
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
                    var i = ar(t);
                    return void 0 === r || p.has(i) ? p(i, n) : (ax("TranslationKeyNotFound", e, i), r)
                }, {
                    rich: function(e, t) {
                        return p.rich(ar(e), t)
                    },
                    has: function(e) {
                        return ab(e) && p.has(ar(e))
                    },
                    dynamic: function(t, n) {
                        var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                        if (!ab(t)) return ax("TranslationKeyNotFound", e, String(t)), r;
                        var i = ar(t),
                            o = p.has(i);
                        return o || ax("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                    },
                    html: function(t, n, r) {
                        if (!ab(t)) return ax("TranslationKeyNotFound", e, String(t)), null;
                        var i = ar(t);
                        if (!p.has(i)) return ax("TranslationKeyNotFound", e, i), null;
                        var o = am(function(e) {
                            return p(i, e)
                        }, n, r);
                        return null == o && ax("TranslationMalformed", e, i), o
                    }
                })
            }, [p, e])
        },
        aA = function(e) {
            return e
        },
        aC = ["Purchasing.PurchaseDialog", "Authentication.TwoStepVerification", "Feature.RobloxSubscription", "Feature.NotApproved", "IAPExperience.PurchaseError", "Feature.Catalog", "Feature.BuyRobux"].map(aA);
    ["Feature.Item", "CommonUI.Messages"].map(aA), ["Feature.ItemModel"].map(aA);
    var aw = function() {
            var e;
            return e = [a_(aA("Purchasing.PurchaseDialog")), a_(aA("Authentication.TwoStepVerification")), a_(aA("Feature.RobloxSubscription")), a_(aA("Feature.NotApproved")), a_(aA("IAPExperience.PurchaseError")), a_(aA("Feature.Catalog")), a_(aA("Feature.BuyRobux"))],
                function(t, n) {
                    var r = e.find(function(e) {
                        return e.has(t)
                    });
                    return r ? r(t, n) : ""
                }
        },
        aP = function(e, t) {
            return t ? (0, nk.jsx)("div", {
                dangerouslySetInnerHTML: {
                    __html: e
                }
            }) : (0, nk.jsx)("div", {
                children: e
            })
        },
        aS = function(e) {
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
            return (0, nk.jsx)(iG, {
                open: !0,
                onOpenChange: function(e) {
                    e || v()
                },
                isModal: !0,
                size: "Medium",
                hasCloseAffordance: s,
                closeLabel: g("Action.Close") || "Close",
                children: (0, nk.jsxs)(iW, eU(eO({
                    className: "relative width-full"
                }, {
                    onEscapeKeyDown: E,
                    onPointerDownOutside: E
                }), {
                    children: [(0, nk.jsxs)(iV, {
                        className: "purchase-dialog-body gap-large flex flex-col",
                        children: [(0, nk.jsx)(iX, {
                            className: s ? "purchase-dialog-title-with-close text-heading-medium" : "text-heading-medium",
                            children: t
                        }), i && (0, nk.jsx)("div", {
                            className: "flex justify-center",
                            children: (0, nk.jsx)("img", {
                                className: "modal-thumb",
                                src: i,
                                alt: ""
                            })
                        }), n && aP(n, f)]
                    }), (0, nk.jsxs)(iz, {
                        className: "gap-small flex flex-col",
                        children: [(0, nk.jsxs)("div", {
                            className: "gap-small flex flex-row-reverse",
                            children: [(0, nk.jsx)(i4, {
                                variant: "Emphasis",
                                className: "fill basis-0",
                                onClick: p,
                                children: o
                            }), (void 0 === u || u) && a && (0, nk.jsx)(i4, {
                                variant: "Standard",
                                className: "fill basis-0",
                                onClick: m,
                                children: a
                            })]
                        }), (null == r ? void 0 : r.trim()) && (0, nk.jsx)("div", {
                            className: "text-footer text-center",
                            children: aP(r, h)
                        })]
                    })]
                }))
            })
        },
        aT = function(e) {
            var t = e.translate,
                n = nz(e, ["translate"]);
            return (0, nk.jsx)(ac, {
                translate: t,
                namespaces: aC,
                useTranslate: aw,
                render: function(e) {
                    return (0, nk.jsx)(aS, eU(eO({}, n), {
                        translate: e
                    }))
                }
            })
        };

    function aR(e) {
        null == q || q();
        var t = nV(),
            n = function() {
                q === n && (q = void 0, t.remove())
            };
        q = n, t.render(et().createElement(aT, {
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
    var aN = window.Roblox["core-lib"].http.index,
        aI = window.Roblox["core-lib"].url.index,
        aD = function() {
            return aI.Url.parse(ej().metricsApi).getOrThrow().withPath("/v1/games/report-event")
        },
        aB = function(e, t, n) {
            try {
                aN.postUntyped(e().withSearchParams(eO({
                    name: t
                }, n)), "", {
                    credentials: "include",
                    keepalive: !0,
                    signal: AbortSignal.timeout(3e4)
                })
            } catch (e) {}
        },
        aO = function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            t.forEach(function(e) {
                aB(aD, e)
            })
        };

    function aU(e) {
        aO("WebCatalog" + e)
    }

    function aF(e, t) {
        t === t4 || "Package" === t ? aO("WebBundle" + e) : t === t5 ? aO("WebGamePass" + e) : t ? aU(e) : aU("UnknownErrorNoAsset")
    }

    function aM(e) {
        tZ.sendUserPurchaseFlowEvent({
            triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: tZ.ENUM_VIEW_NAME.PURCHASE_WARNING,
            purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN,
            viewMessage: e
        })
    }

    function aL(e, t, n, r, i) {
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
                                            is13To17ScaryModalEnabled: !(null == (e = nO()) ? void 0 : e.isPremiumUser)
                                        }, n = {
                                            url: "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/purchase-warning/v1/purchase-warnings"),
                                            withCredentials: !0,
                                            timeout: 5e3
                                        }, i.label = 1;
                                    case 1:
                                        return i.trys.push([1, 3, , 4]), [4, nC.get(n, t)];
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
                        return (o = a.sent()) === nu || o === nl || o === ns || o === nc ? (o === nu ? (aM(tZ.ENUM_VIEW_MESSAGE.U13_PAYMENT_MODAL), aF("ShowU13PaymentModal", null == i ? void 0 : i.assetType)) : o === ns ? (aM(tZ.ENUM_VIEW_MESSAGE.U13_MONTHLY_THRESHOLD_1_MODAL), aF("ShowU13MonthlyThreshold1Modal", null == i ? void 0 : i.assetType)) : o === nc ? (aM(tZ.ENUM_VIEW_MESSAGE.U13_MONTHLY_THRESHOLD_2_MODAL), aF("ShowU13MonthlyThreshold2Modal", null == i ? void 0 : i.assetType)) : (aM(tZ.ENUM_VIEW_MESSAGE.PAYMENT_MODAL_13_TO_17), aF("ShowParentalConsentWarningPaymentModal13To17Modal", null == i ? void 0 : i.assetType)), l = r.getTranslationResource(t3), s = r.getTranslationResource(t2), c = {
                            lineBreak: "<br /><br />",
                            linebreak: "<br /><br />"
                        }, d = "", o === nu ? d = l.get("Description.ScaryModalBodyNew", c) : o === nl ? d = l.get("Description.ScaryModalBody13To17", {}) : o === ns ? d = l.get("Description.ScaryModalThreshold1Body", c) : o === nc && (d = l.get("Description.ScaryModalThreshold2Body", c)), aR({
                            titleText: l.get("Heading.ScaryModalTitle", {}),
                            bodyContent: '<div><span class="text-description">'.concat(d, "</span></div>").concat('<div class="text-center"><div class="icon-warning"></div></div>'),
                            declineText: s.get(na, {}),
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
                                                return r.trys.push([1, 3, , 4]), [4, nC.post(t, e)];
                                            case 2:
                                                return r.sent(), n(), [2, Promise.resolve()];
                                            case 3:
                                                return [2, Promise.reject(r.sent())];
                                            case 4:
                                                return [2]
                                        }
                                    })
                                })().then(function() {
                                    o === nu ? aF("ConfirmU13PaymentModal", null == i ? void 0 : i.assetType) : o === ns ? aF("ConfirmU13MonthlyThreshold1Modal", null == i ? void 0 : i.assetType) : o === nc ? aF("ConfirmU13MonthlyThreshold2Modal", null == i ? void 0 : i.assetType) : aF("ConfirmParentalConsentWarningPaymentModal13To17Modal", null == i ? void 0 : i.assetType)
                                }).catch(function() {
                                    n()
                                }), !1
                            },
                            onDecline: function() {
                                return aF(ny, null == i ? void 0 : i.assetType), nL(), !1
                            },
                            onCancel: function() {
                                return aF(ny, null == i ? void 0 : i.assetType), nL(), !1
                            },
                            allowHtmlContentInBody: !0,
                            allowHtmlContentInFooter: !1,
                            fieldValidationRequired: !0,
                            xToCancel: !0
                        })) : (aF("U13PaymentModalNoAction", null == i ? void 0 : i.assetType), n()), [2, Promise.resolve()];
                    case 3:
                        return [2, Promise.reject(a.sent())];
                    case 4:
                        return [2]
                }
            })
        })()
    }
    var ak = 0,
        aH = function() {
            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                t = (0, ee.useRef)();
            return t.current || (ak += 1, t.current = "".concat(e).concat(ak)), t.current
        },
        aj = (0, ee.createContext)(null);

    function aG(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }(0, ee.createContext)(null), (0, ee.createContext)(null), "u" > typeof window && window.document && window.document.createElement;
    var aW = ee[" useInsertionEffect ".trim().toString()] || n9;

    function aV(e) {
        var t, n, r, i, o, a, u, l, s = e.prop,
            c = e.defaultProp,
            d = e.onChange,
            f = e.caller,
            h = eC((n = (t = {
                defaultProp: c,
                onChange: void 0 === d ? function() {} : d
            }).defaultProp, r = t.onChange, o = (i = eC(ee.useState(n), 2))[0], a = i[1], u = ee.useRef(o), l = ee.useRef(r), aW(function() {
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

    function aX(e) {
        var t = ee.useRef({
            value: e,
            previous: e
        });
        return ee.useMemo(function() {
            return t.current.value !== e && (t.current.previous = t.current.value, t.current.value = e), t.current.previous
        }, [e])
    }

    function az(e) {
        var t = eC(ee.useState(void 0), 2),
            n = t[0],
            r = t[1];
        return n9(function() {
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
    var aK = function(e) {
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
                var e = aY(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), n9(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = aY(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), n9(function() {
                if (o) {
                    var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = aY(u.current).includes(CSS.escape(e.animationName));
                            if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                var i = o.style.animationFillMode;
                                o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === o && (s.current = aY(u.current))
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
            _ = n4(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? ee.cloneElement(x, {
            ref: _
        }) : null
    };

    function aY(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    aK.displayName = "Presence";
    var aq = "Checkbox",
        aZ = eC(n6(aq), 2),
        aQ = aZ[0];
    aZ[1];
    var aJ = eC(aQ(aq), 2),
        a$ = aJ[0],
        a0 = aJ[1];

    function a1(e) {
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
            f = eC(aV({
                prop: n,
                defaultProp: null != i && i,
                onChange: l,
                caller: aq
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
                defaultChecked: !a7(i) && i,
                isFormControl: _,
                bubbleInput: y,
                setBubbleInput: b
            };
        return (0, nk.jsx)(a$, eU(eO({
            scope: t
        }, A), {
            children: "function" == typeof d ? d(A) : r
        }))
    }
    var a2 = "CheckboxTrigger",
        a3 = ee.forwardRef(function(e, t) {
            var n = nZ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.__scopeCheckbox,
                a = r.onKeyDown,
                u = r.onClick,
                l = nz(r, ["__scopeCheckbox", "onKeyDown", "onClick"]),
                s = eC(i, 1)[0],
                c = a0(a2, o),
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
                x = n4(s, v),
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
            }, [d, g]), (0, nk.jsx)(iO.button, eU(eO({
                type: "button",
                role: "checkbox",
                "aria-checked": a7(p) ? "mixed" : p,
                "aria-required": m,
                "data-state": ue(p),
                "data-disabled": h ? "" : void 0,
                disabled: h,
                value: f
            }, l), {
                ref: x,
                onKeyDown: aG(a, function(e) {
                    "Enter" === e.key && e.preventDefault()
                }),
                onClick: aG(u, function(e) {
                    g(function(e) {
                        return !!a7(e) || !e
                    }), b && y && (E.current = e.isPropagationStopped(), E.current || e.stopPropagation())
                })
            }))
        });
    a3.displayName = a2;
    var a5 = ee.forwardRef(function(e, t) {
        var n = e.__scopeCheckbox,
            r = e.name,
            i = e.checked,
            o = e.defaultChecked,
            a = e.required,
            u = e.disabled,
            l = e.value,
            s = e.onCheckedChange,
            c = e.form,
            d = nz(e, ["__scopeCheckbox", "name", "checked", "defaultChecked", "required", "disabled", "value", "onCheckedChange", "form"]);
        return (0, nk.jsx)(a1, {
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
                return (0, nk.jsxs)(nk.Fragment, {
                    children: [(0, nk.jsx)(a3, eU(eO({}, d), {
                        ref: t,
                        __scopeCheckbox: n
                    })), r && (0, nk.jsx)(a9, {
                        __scopeCheckbox: n
                    })]
                })
            }
        })
    });
    a5.displayName = aq;
    var a4 = "CheckboxIndicator",
        a6 = ee.forwardRef(function(e, t) {
            var n = e.__scopeCheckbox,
                r = e.forceMount,
                i = nz(e, ["__scopeCheckbox", "forceMount"]),
                o = a0(a4, n);
            return (0, nk.jsx)(aK, {
                present: r || a7(o.checked) || !0 === o.checked,
                children: (0, nk.jsx)(iO.span, eU(eO({
                    "data-state": ue(o.checked),
                    "data-disabled": o.disabled ? "" : void 0
                }, i), {
                    ref: t,
                    style: eO({
                        pointerEvents: "none"
                    }, e.style)
                }))
            })
        });
    a6.displayName = a4;
    var a8 = "CheckboxBubbleInput",
        a9 = ee.forwardRef(function(e, t) {
            var n = nZ([e, t]),
                r = n[0],
                i = n.slice(1),
                o = r.__scopeCheckbox,
                a = nz(r, ["__scopeCheckbox"]),
                u = eC(i, 1)[0],
                l = a0(a8, o),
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
                y = n4(u, l.setBubbleInput),
                b = aX(d),
                x = az(s);
            ee.useEffect(function() {
                if (E) {
                    var e = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                        t = !c.current;
                    if (b !== d && e) {
                        var n = new Event("click", {
                            bubbles: t
                        });
                        E.indeterminate = a7(d), e.call(E, !a7(d) && d), E.dispatchEvent(n)
                    }
                }
            }, [E, b, d, c]);
            var _ = ee.useRef(!a7(d) && d);
            return (0, nk.jsx)(iO.input, eU(eO({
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

    function a7(e) {
        return "indeterminate" === e
    }

    function ue(e) {
        return a7(e) ? "indeterminate" : e ? "checked" : "unchecked"
    }
    a9.displayName = a8;
    var ut = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-600"
        },
        un = {
            XSmall: "",
            Small: "",
            Medium: "",
            Large: "padding-y-xxsmall"
        },
        ur = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        ui = {
            XSmall: "",
            Small: "padding-top-xxsmall",
            Medium: "padding-top-xxsmall",
            Large: "padding-top-xxsmall"
        },
        uo = function(e) {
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
                m = nz(e, ["label", "className", "isChecked", "isDisabled", "size", "hint", "placement", "onCheckedChange", "id", "aria-describedby"]),
                v = (0, ee.useContext)(aj),
                g = null != (t = null != (n = null == v ? void 0 : v.size) ? n : s) ? t : "Medium",
                E = null != (r = null != (i = null == v ? void 0 : v.placement) ? i : d) ? r : "Start",
                y = l || (null == v ? void 0 : v.isDisabled),
                b = aH(),
                x = h || b,
                _ = v && o && c ? "".concat(x, "Hint") : void 0,
                A = o && et().createElement("label", {
                    htmlFor: x,
                    className: nK("flex flex-col grow-1 gap-xsmall", !y && "cursor-pointer")
                }, et().createElement("span", {
                    className: nK(ur[g], ui[g], "content-emphasis")
                }, o), c && et().createElement("span", {
                    id: _,
                    className: nK(v ? ur[g] : "text-body-medium", "content-default")
                }, c));
            return et().createElement("div", {
                className: nK("foundation-web-checkbox flex gap-medium", y && "opacity-[0.5]", !y && "cursor-pointer", a)
            }, "End" === E && A, et().createElement("div", {
                className: nK(un[g])
            }, et().createElement(a5, eO({
                "data-slot": "checkbox",
                className: nK(ut[g], nY, !y && "cursor-pointer", "flex items-center justify-center radius-small padding-none content-default", "data-[state=unchecked]:bg-none data-[state=unchecked]:stroke-standard data-[state=unchecked]:stroke-contrast-alpha", "data-[state=indeterminate]:bg-system-contrast data-[state=indeterminate]:stroke-none", "data-[state=checked]:bg-system-contrast data-[state=checked]:stroke-none"),
                id: x,
                checked: u,
                disabled: y,
                onCheckedChange: f,
                "aria-label": o,
                "aria-describedby": [p, _].filter(Boolean).join(" ") || void 0
            }, m), et().createElement(nq, null), et().createElement(a6, {
                "data-slot": "checkbox-indicator",
                className: nK(ut[g], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
            }))), "Start" === E && A)
        },
        ua = "Label.Free",
        uu = "Label.TimedOptionDaysTimerStartsWhenYouBuy",
        ul = function(e) {
            var t = e.translate,
                n = e.price,
                r = e.color,
                i = void 0 === r ? "" : r,
                o = e.useFreeText;
            return 0 === n && (void 0 === o || o) ? (0, nk.jsx)("span", {
                className: "text-robux text-free",
                children: t(ua)
            }) : (0, nk.jsxs)(et().Fragment, {
                children: [(0, nk.jsx)("span", {
                    className: "icon-robux".concat(i ? "-".concat(i) : "", "-16x16")
                }), (0, nk.jsx)("span", {
                    className: "text-robux text-body-medium",
                    style: {
                        marginLeft: "0.25rem"
                    },
                    children: (0, nU.formatNumber)(n)
                })]
            })
        },
        us = function(e) {
            var t = e.translate,
                n = e.titleText,
                r = e.currentRobuxBalance;
            return (0, nk.jsxs)("div", {
                id: "rbx-unified-purchase-heading",
                className: "flex flex-row items-center justify-between",
                style: {
                    paddingRight: 42
                },
                children: [(0, nk.jsx)("span", {
                    className: "text-heading-medium",
                    children: n
                }), "number" == typeof r && (0, nk.jsx)("div", {
                    className: "flex flex-row items-center",
                    children: (0, nk.jsx)(ul, {
                        translate: t,
                        price: r,
                        color: "",
                        useFreeText: !1
                    })
                })]
            })
        },
        uc = function(e) {
            var t = e.name;
            return (0, nk.jsx)("span", {
                className: "font-bold",
                children: t
            })
        };

    function ud(e) {
        var t = e.translate,
            n = e.price,
            r = e.color,
            i = e.useFreeText;
        return 0 === n && (void 0 === i || i) ? (0, nk.jsx)("span", {
            children: t(ua)
        }) : (0, nk.jsxs)("span", {
            className: "text-no-wrap",
            children: [(0, nk.jsx)(nJ, {
                name: "icon-regular-robux",
                size: "Small",
                className: "text-align-y-center margin-right-[2px]".concat("gray" === (void 0 === r ? "" : r) ? " content-muted" : "")
            }), (0, nk.jsx)("span", {
                children: (0, nU.formatNumber)(n)
            })]
        })
    }

    function uf(e) {
        var t = e.translate,
            n = nz(e, ["translate"]);
        return (0, nk.jsx)(ac, {
            translate: t,
            namespaces: aC,
            useTranslate: aw,
            render: function(e) {
                return (0, nk.jsx)(ud, eU(eO({}, n), {
                    translate: e
                }))
            }
        })
    }
    var uh = function(e) {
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
            return (0, nk.jsxs)("div", {
                className: "flex flex-row items-center gap-large",
                children: [(0, nk.jsxs)("div", {
                    className: "relative shrink-0 unified-modal-thumbnail-container",
                    style: {
                        maxWidth: "40vw",
                        maxHeight: "40vw"
                    },
                    children: [(0, nk.jsx)("div", {
                        className: "rounded",
                        style: {
                            width: "100%",
                            height: "100%",
                            backgroundColor: "rgba(255,255,255,0.06)"
                        }
                    }), (0, nk.jsx)("div", {
                        className: "absolute unified-modal-thumbnail",
                        style: {
                            inset: 0,
                            display: "flex",
                            alignItems: "center",
                            justifyContent: "center"
                        },
                        children: n
                    })]
                }), (0, nk.jsxs)("div", {
                    className: "min-w-0 flex flex-col gap-small",
                    children: [(0, nk.jsx)("span", {
                        className: "text-body-large break-words",
                        children: (0, nk.jsx)(uc, {
                            name: r
                        })
                    }), null != l && l > 0 && (0, nk.jsxs)("div", {
                        className: "flex flex-row items-center gap-small",
                        children: [(0, nk.jsx)(nJ, {
                            name: "icon-regular-clock"
                        }), (0, nk.jsx)("span", {
                            children: t(uu, {
                                days: l
                            }) || "".concat(l, " days (Timer starts when you buy)")
                        })]
                    }), function() {
                        if (c) {
                            var e;
                            return (0, nk.jsxs)("div", {
                                className: "flex flex-row items-center flex-wrap gap-x-small",
                                children: [(0, nk.jsxs)("span", {
                                    className: "flex flex-row items-center",
                                    children: [(0, nk.jsx)(uf, {
                                        translate: t,
                                        price: i,
                                        color: "",
                                        useFreeText: !1
                                    }), a && (0, nk.jsx)("span", {
                                        className: "text-robux",
                                        children: a
                                    })]
                                }), (0, nk.jsxs)("span", {
                                    className: "flex flex-row items-center",
                                    style: {
                                        textDecoration: "line-through",
                                        opacity: .6
                                    },
                                    children: [(0, nk.jsx)(uf, {
                                        translate: t,
                                        price: null != (e = s.originalPrice) ? e : 0,
                                        color: "",
                                        useFreeText: !1
                                    }), a && (0, nk.jsx)("span", {
                                        className: "text-robux",
                                        children: a
                                    })]
                                })]
                            })
                        }
                        return o ? (0, nk.jsx)("div", {
                            className: "flex flex-row items-center",
                            children: (0, nk.jsxs)("span", {
                                className: "text-robux",
                                children: [o, a]
                            })
                        }) : (0, nk.jsxs)("div", {
                            className: "flex flex-row items-center",
                            children: [(0, nk.jsx)(uf, {
                                translate: t,
                                price: i,
                                color: "",
                                useFreeText: !1
                            }), a && (0, nk.jsx)("span", {
                                className: "text-robux",
                                children: a
                            })]
                        })
                    }()]
                })]
            })
        },
        up = (0, ee.createContext)(null),
        um = (0, ee.createContext)(null),
        uv = {
            XSmall: "min-height-600",
            Small: "min-height-800",
            Medium: "min-height-1000",
            Large: "min-height-1200"
        },
        ug = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-xsmall",
            Medium: "padding-y-small",
            Large: "padding-y-small"
        },
        uE = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        uy = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        ub = (0, ee.forwardRef)(function(e, t) {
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
            return et().createElement(up.Provider, {
                value: f
            }, et().createElement("div", {
                ref: t,
                className: nK("foundation-web-accordion", "flex flex-col items-start width-full", u && "[&>*:not(:last-child)]:[border-bottom:1px_solid_var(--color-stroke-default)]", r)
            }, n))
        }),
        ux = (0, ee.forwardRef)(function(e, t) {
            var n = e.children,
                r = e.className,
                i = e.isDisabled,
                o = void 0 !== i && i,
                a = e.defaultOpen,
                u = e.isOpen,
                l = e.onOpenChange,
                s = (0, ee.useContext)(up),
                c = eC((0, ee.useState)(void 0 !== a && a), 2),
                d = c[0],
                f = c[1],
                h = null != u ? u : d,
                p = aH("fui-a-");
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
            return et().createElement(um.Provider, {
                value: E
            }, et().createElement("div", {
                ref: t,
                "data-contained": m,
                "data-state": h ? "open" : "closed",
                className: nK("foundation-web-accordion-item", "width-full", r)
            }, n))
        }),
        u_ = function(e) {
            var t = e.children,
                n = e.className,
                r = (0, ee.useContext)(up),
                i = (0, ee.useContext)(um);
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
                className: nK(nY, "relative flex items-center justify-between gap-small cursor-pointer content-default bg-none stroke-none width-full", uv[o], ug[o], a ? "padding-x-medium" : "padding-x-none", d && ["opacity-[0.5]", "pointer-events-none"], n),
                "aria-expanded": l,
                "aria-controls": i.contentId,
                onClick: function(e) {
                    e.preventDefault(), d || s(!l)
                }
            }, et().createElement(nq, null), et().createElement("div", {
                className: "flex items-center min-width-0 grow-1"
            }, et().createElement("span", {
                className: nK("text-align-x-left", uE[o])
            }, t)), et().createElement("span", {
                className: nK("foundation-web-accordion-chevron shrink-0", uy[o], "icon icon-regular-chevron-large-down", "motion-safe:transition-transform duration-200"),
                style: {
                    transform: l ? "rotate(180deg)" : "rotate(0deg)"
                }
            }))
        },
        uA = function(e) {
            var t = e.children,
                n = e.className,
                r = (0, ee.useContext)(up),
                i = (0, ee.useContext)(um);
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
                className: nK("foundation-web-accordion-content grid clip width-full motion-safe:transition-all duration-200 ease-standard-out")
            }), et().createElement("div", {
                className: nK("foundation-web-accordion-content-inner width-full min-height-0 clip padding-top-none padding-bottom-none motion-safe:transition-transform duration-200", !i.isOpen && "pointer-events-none", n)
            }, t))
        },
        uC = "__FN_nvfToKPAOuiV__",
        uw = new RegExp("".concat(uC, "(\\d+)\\|")),
        uP = function(e, t, n, r) {
            var i = eO({}, r),
                o = {};
            null == n || n.forEach(function(e, t) {
                var n = t.toString(),
                    r = "".concat(uC).concat(n, "|"),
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
                        r = uw.exec(e);
                    if (!r) return [e];
                    r.index > 0 && n.push(e.slice(0, r.index));
                    var i = r[1] && o[r[1]];
                    if (!i) return console.warn("Unexpected malformed segment", t), [];
                    i.used = !0;
                    var a = e.indexOf(i.end);
                    if (-1 === a) return console.warn("Unexpected malformed segment", t), [];
                    var l = e.slice(r.index + r[0].length, a),
                        s = i.render(u(l));
                    Array.isArray(s) ? n.push.apply(n, eP(s)) : n.push(s);
                    var c = e.slice(a + i.end.length);
                    return c.length > 0 && n.push.apply(n, eP(u(c))), n
                },
                l = u(a).filter(function(e) {
                    return "" !== e
                });
            return Object.values(o).some(function(e) {
                return !e.used
            }) ? (console.warn("Unused segments found", t), []) : l.map(function(e, t) {
                return (0, nk.jsx)(ee.Fragment, {
                    children: e
                }, t)
            })
        };

    function uS(e) {
        return !!(null == e ? void 0 : e.some(function(e) {
            return "ROBLOX_PLUS" === e.discountType || "BlackbirdSubscription" === e.discountCampaign || "RobloxPlusSubscription" === e.discountCampaign || "RobloxSubscription" === e.discountCampaign
        }))
    }
    var uT = String.fromCodePoint(57346),
        uR = RegExp("".concat(uT, "|\\\\u\\{E002\\}|\\\\uE002"), "gi"),
        uN = function(e) {
            var t = e.text,
                n = e.className,
                r = e.id;
            return (0, nk.jsx)("span", {
                id: r,
                className: nK("inline", n),
                children: function(e) {
                    if (uR.lastIndex = 0, !uR.test(e)) return [e];
                    for (var t = [], n = 0, r = RegExp(uR.source, "gi"), i = r.exec(e); i;) {
                        var o = i.index;
                        o > n && t.push(e.slice(n, o)), t.push((0, nk.jsx)("span", {
                            className: "icon-robux-16x16 inline-block align-text-bottom",
                            "aria-hidden": !0
                        }, "robux-icon-".concat(o))), n = o + i[0].length, i = r.exec(e)
                    }
                    return n < e.length && t.push(e.slice(n)), t
                }(t)
            })
        },
        uI = function(e) {
            var t = e.amount,
                n = Math.abs(t);
            return (0, nk.jsxs)(et().Fragment, {
                children: [t < 0 && (0, nk.jsx)("span", {
                    className: "text-robux",
                    children: "-"
                }), (0, nk.jsx)("span", {
                    className: "icon-robux-16x16"
                }), (0, nk.jsx)("span", {
                    className: "text-robux",
                    children: (0, nU.formatNumber)(n)
                })]
            })
        },
        uD = function(e) {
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
                d = uS(u),
                f = null == r ? void 0 : r.trim(),
                h = [{
                    opening: "amountStart",
                    closing: "amountEnd",
                    render: function() {
                        return (0, nk.jsx)(uI, {
                            amount: i
                        })
                    }
                }],
                p = function(e) {
                    var n;
                    return uS([e]) ? e.localizedAttribution ? (0, nk.jsx)(uN, {
                        text: e.localizedAttribution
                    }) : t("Label.PlusBenefitDiscount", {
                        discountPercent: String(null != (n = e.discountPercent) ? n : 0)
                    }) : (0, nk.jsx)(uN, {
                        text: e.label
                    })
                };
            return (0, nk.jsx)(ub, {
                className: "text-body-medium padding-none stroke-default stroke-thick radius-medium",
                children: (0, nk.jsxs)(ux, {
                    isOpen: s,
                    onOpenChange: c,
                    children: [(0, nk.jsx)(u_, {
                        className: nK("!padding-medium bg-shift-100 width-full flex flex-row items-center justify-between", s && "[border-bottom-left-radius:0] [border-bottom-right-radius:0]"),
                        children: (0, nk.jsxs)("div", {
                            className: "flex flex-row items-center gap-x-small content-emphasis",
                            children: [d && !f && (0, nk.jsx)(nJ, {
                                name: "icon-regular-roblox-plus",
                                size: "Medium"
                            }), (0, nk.jsx)("span", {
                                children: f ? (0, nk.jsx)(uN, {
                                    text: f
                                }) : d ? uP(t, "Description.SavingWithPlus", h, {
                                    robuxAmount: (0, nU.formatNumber)(i)
                                }) : t("Description.SavingRobux", {
                                    robuxAmount: (0, nU.formatNumber)(i)
                                })
                            })]
                        })
                    }), (0, nk.jsxs)(uA, {
                        className: "!padding-none",
                        children: [(0, nk.jsxs)("div", {
                            className: "padding-medium padding-bottom-small flex flex-col gap-y-small bg-shift-100 stroke-default stroke-thick",
                            style: {
                                borderTop: "0px",
                                borderLeft: "0px",
                                borderRight: "0px"
                            },
                            children: [(0, nk.jsxs)("div", {
                                className: "flex flex-row items-center justify-between content-default",
                                children: [(0, nk.jsx)("span", {
                                    children: t("Label.Subtotal")
                                }), (0, nk.jsx)("span", {
                                    className: "flex flex-row items-center",
                                    children: (0, nk.jsx)(uI, {
                                        amount: o
                                    })
                                })]
                            }), u.map(function(e, t) {
                                var n;
                                return (0, nk.jsxs)("div", {
                                    className: "flex flex-row items-center justify-between content-default",
                                    children: [(0, nk.jsx)("span", {
                                        children: p(e)
                                    }), (0, nk.jsx)("span", {
                                        className: "flex flex-row items-center",
                                        children: (0, nk.jsx)(uI, {
                                            amount: -e.discountAmount
                                        })
                                    })]
                                }, "".concat(null != (n = e.discountCampaign) ? n : "discount", "-").concat(t))
                            })]
                        }), (0, nk.jsxs)("div", {
                            className: "padding-medium flex flex-row items-center justify-between text-heading-small content-default bg-shift-100",
                            children: [(0, nk.jsx)("span", {
                                children: t("Label.Total")
                            }), (0, nk.jsx)("span", {
                                className: "flex flex-row items-center",
                                children: (0, nk.jsx)(uI, {
                                    amount: a
                                })
                            })]
                        })]
                    })]
                })
            })
        },
        uB = {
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
        uO = {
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
        uU = {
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
        uF = {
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
        uM = {
            Small: "height-600",
            XSmall: "height-400"
        },
        uL = {
            Small: "padding-x-small",
            XSmall: "padding-x-xsmall"
        },
        uk = {
            Small: "width-600",
            XSmall: "width-400"
        },
        uH = {
            Small: "text-label-small",
            XSmall: "text-caption-small"
        },
        uj = {
            Small: "padding-y-xsmall",
            XSmall: "padding-y-none"
        },
        uG = {
            Small: "XSmall",
            XSmall: "XSmall"
        },
        uW = {
            Pill: "radius-circle",
            Box: "radius-small"
        },
        uV = et().forwardRef(function(e, t) {
            var n = nZ([e, t]),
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
                m = nz(r, ["className", "label", "variant", "icon", "iconPosition", "size", "shape"]),
                v = eC(i, 1)[0],
                g = s && !a,
                E = "padding-x-xxsmall";
            s && (E = "Leading" === d ? "padding-right-xxsmall" : "padding-left-xxsmall");
            var y = s && et().createElement(nJ, {
                name: s,
                size: uG[h],
                className: uU[l]
            });
            return et().createElement("div", eU(eO({
                ref: v
            }, m), {
                className: nK("foundation-web-badge flex items-center select-none gap-[var(--size-150)]", uW[void 0 === p ? "Pill" : p], uM[h], g ? [uk[h], "justify-center"] : ["width-[fit-content]", uL[h]], uB[l], uO[l], uF[l], o)
            }), "Leading" === d && y, a && et().createElement("span", {
                className: nK("text-no-wrap text-truncate-split", uH[h], uj[h], E, uO[l])
            }, a), "Trailing" === d && y)
        });
    uV.displayName = "Badge";
    var uX = RegExp("\\s*[(\\uFF08]([^)\\uFF09]*)[)\\uFF09]\\s*$", "u");

    function uz(e) {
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
    var uK = function(e) {
            var t, n, r = e.expirationTimeUtc,
                i = e.translate,
                o = e.id,
                a = (t = function(e) {
                    return i("Label.EndsDate", {
                        date: e
                    }) || "Ends ".concat(e)
                }, (n = uz(r)) ? t(n) : null);
            return a ? (0, nk.jsx)(uV, {
                id: o,
                variant: "Neutral",
                size: "Small",
                icon: "icon-regular-clock",
                className: "bg-surface-0 shrink-0",
                label: a,
                "data-testid": "offer-expiration-badge"
            }) : null
        },
        uY = ["top", "right", "bottom", "left"],
        uq = Math.min,
        uZ = Math.max,
        uQ = Math.round,
        uJ = Math.floor,
        u$ = function(e) {
            return {
                x: e,
                y: e
            }
        },
        u0 = {
            left: "right",
            right: "left",
            bottom: "top",
            top: "bottom"
        },
        u1 = {
            start: "end",
            end: "start"
        };

    function u2(e, t) {
        return "function" == typeof e ? e(t) : e
    }

    function u3(e) {
        return e.split("-")[0]
    }

    function u5(e) {
        return e.split("-")[1]
    }

    function u4(e) {
        return "x" === e ? "y" : "x"
    }

    function u6(e) {
        return "y" === e ? "height" : "width"
    }
    var u8 = new Set(["top", "bottom"]);

    function u9(e) {
        return u8.has(u3(e)) ? "y" : "x"
    }

    function u7(e) {
        return e.replace(/start|end/g, function(e) {
            return u1[e]
        })
    }
    var le = ["left", "right"],
        lt = ["right", "left"],
        ln = ["top", "bottom"],
        lr = ["bottom", "top"];

    function li(e) {
        return e.replace(/left|right|bottom|top/g, function(e) {
            return u0[e]
        })
    }

    function lo(e) {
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

    function la(e) {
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

    function lu(e, t, n) {
        var r, i = e.reference,
            o = e.floating,
            a = u9(t),
            u = u4(u9(t)),
            l = u6(u),
            s = u3(t),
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
        switch (u5(t)) {
            case "start":
                r[u] -= h * (n && c ? -1 : 1);
                break;
            case "end":
                r[u] += h * (n && c ? -1 : 1)
        }
        return r
    }

    function ll(e, t) {
        return es(function() {
            var n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R, N, I, D;
            return em(this, function(B) {
                switch (B.label) {
                    case 0:
                        return void 0 === t && (t = {}), r = e.x, i = e.y, o = e.platform, a = e.rects, u = e.elements, l = e.strategy, d = void 0 === (c = (s = u2(t, e)).boundary) ? "clippingAncestors" : c, h = void 0 === (f = s.rootBoundary) ? "viewport" : f, m = void 0 === (p = s.elementContext) ? "floating" : p, g = void 0 !== (v = s.altBoundary) && v, y = lo(void 0 === (E = s.padding) ? 0 : E), b = "floating" === m ? "reference" : "floating", x = u[g ? b : m], A = o.getClippingRect, C = {}, [4, null == o.isElement ? void 0 : o.isElement(x)];
                    case 1:
                        if (!(null == (n = B.sent()) || n)) return [3, 2];
                        return w = x, [3, 5];
                    case 2:
                        if (P = x.contextElement) return [3, 4];
                        return [4, null == o.getDocumentElement ? void 0 : o.getDocumentElement(u.floating)];
                    case 3:
                        P = B.sent(), B.label = 4;
                    case 4:
                        w = P, B.label = 5;
                    case 5:
                        return [4, A.apply(o, [(C.element = w, C.boundary = d, C.rootBoundary = h, C.strategy = l, C)])];
                    case 6:
                        return _ = la.apply(void 0, [B.sent()]), S = "floating" === m ? {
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
                            rect: S,
                            offsetParent: T,
                            strategy: l
                        })];
                    case 12:
                        return D = B.sent(), [3, 14];
                    case 13:
                        D = S, B.label = 14;
                    case 14:
                        return I = la.apply(void 0, [D]), [2, {
                            top: (_.top - I.top + y.top) / R.y,
                            bottom: (I.bottom - _.bottom + y.bottom) / R.y,
                            left: (_.left - I.left + y.left) / R.x,
                            right: (I.right - _.right + y.right) / R.x
                        }]
                }
            })
        })()
    }

    function ls(e, t) {
        return {
            top: e.top - t.height,
            right: e.right - t.width,
            bottom: e.bottom - t.height,
            left: e.left - t.width
        }
    }

    function lc(e) {
        return uY.some(function(t) {
            return e[t] >= 0
        })
    }
    var ld = new Set(["left", "top"]);

    function lf() {
        return "u" > typeof window
    }

    function lh(e) {
        return lv(e) ? (e.nodeName || "").toLowerCase() : "#document"
    }

    function lp(e) {
        var t;
        return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
    }

    function lm(e) {
        var t;
        return null == (t = (lv(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
    }

    function lv(e) {
        return !!lf() && (ec(e, Node) || ec(e, lp(e).Node))
    }

    function lg(e) {
        return !!lf() && (ec(e, Element) || ec(e, lp(e).Element))
    }

    function lE(e) {
        return !!lf() && (ec(e, HTMLElement) || ec(e, lp(e).HTMLElement))
    }

    function ly(e) {
        return !(!lf() || "u" < typeof ShadowRoot) && (ec(e, ShadowRoot) || ec(e, lp(e).ShadowRoot))
    }
    var lb = new Set(["inline", "contents"]);

    function lx(e) {
        var t = lD(e),
            n = t.overflow,
            r = t.overflowX,
            i = t.overflowY,
            o = t.display;
        return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !lb.has(o)
    }
    var l_ = new Set(["table", "td", "th"]),
        lA = [":popover-open", ":modal"];

    function lC(e) {
        return lA.some(function(t) {
            try {
                return e.matches(t)
            } catch (e) {
                return !1
            }
        })
    }
    var lw = ["transform", "translate", "scale", "rotate", "perspective"],
        lP = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
        lS = ["paint", "layout", "strict", "content"];

    function lT(e) {
        var t = lR(),
            n = lg(e) ? lD(e) : e;
        return lw.some(function(e) {
            return !!n[e] && "none" !== n[e]
        }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || lP.some(function(e) {
            return (n.willChange || "").includes(e)
        }) || lS.some(function(e) {
            return (n.contain || "").includes(e)
        })
    }

    function lR() {
        return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
    }
    var lN = new Set(["html", "body", "#document"]);

    function lI(e) {
        return lN.has(lh(e))
    }

    function lD(e) {
        return lp(e).getComputedStyle(e)
    }

    function lB(e) {
        return lg(e) ? {
            scrollLeft: e.scrollLeft,
            scrollTop: e.scrollTop
        } : {
            scrollLeft: e.scrollX,
            scrollTop: e.scrollY
        }
    }

    function lO(e) {
        if ("html" === lh(e)) return e;
        var t = e.assignedSlot || e.parentNode || ly(e) && e.host || lm(e);
        return ly(t) ? t.host : t
    }

    function lU(e, t, n) {
        void 0 === t && (t = []), void 0 === n && (n = !0);
        var r, i = function e(t) {
                var n = lO(t);
                return lI(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : lE(n) && lx(n) ? n : e(n)
            }(e),
            o = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
            a = lp(i);
        if (o) {
            var u = lF(a);
            return t.concat(a, a.visualViewport || [], lx(i) ? i : [], u && n ? lU(u) : [])
        }
        return t.concat(i, lU(i, [], n))
    }

    function lF(e) {
        return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
    }

    function lM(e) {
        var t = lD(e),
            n = parseFloat(t.width) || 0,
            r = parseFloat(t.height) || 0,
            i = lE(e),
            o = i ? e.offsetWidth : n,
            a = i ? e.offsetHeight : r,
            u = uQ(n) !== o || uQ(r) !== a;
        return u && (n = o, r = a), {
            width: n,
            height: r,
            $: u
        }
    }

    function lL(e) {
        return lg(e) ? e : e.contextElement
    }

    function lk(e) {
        var t = lL(e);
        if (!lE(t)) return u$(1);
        var n = t.getBoundingClientRect(),
            r = lM(t),
            i = r.width,
            o = r.height,
            a = r.$,
            u = (a ? uQ(n.width) : n.width) / i,
            l = (a ? uQ(n.height) : n.height) / o;
        return u && Number.isFinite(u) || (u = 1), l && Number.isFinite(l) || (l = 1), {
            x: u,
            y: l
        }
    }
    var lH = u$(0);

    function lj(e) {
        var t = lp(e);
        return lR() && t.visualViewport ? {
            x: t.visualViewport.offsetLeft,
            y: t.visualViewport.offsetTop
        } : lH
    }

    function lG(e, t, n, r) {
        void 0 === t && (t = !1), void 0 === n && (n = !1);
        var i, o = e.getBoundingClientRect(),
            a = lL(e),
            u = u$(1);
        t && (r ? lg(r) && (u = lk(r)) : u = lk(e));
        var l = (void 0 === (i = n) && (i = !1), r && (!i || r === lp(a)) && i) ? lj(a) : u$(0),
            s = (o.left + l.x) / u.x,
            c = (o.top + l.y) / u.y,
            d = o.width / u.x,
            f = o.height / u.y;
        if (a)
            for (var h = lp(a), p = r && lg(r) ? lp(r) : r, m = h, v = lF(m); v && r && p !== m;) {
                var g = lk(v),
                    E = v.getBoundingClientRect(),
                    y = lD(v),
                    b = E.left + (v.clientLeft + parseFloat(y.paddingLeft)) * g.x,
                    x = E.top + (v.clientTop + parseFloat(y.paddingTop)) * g.y;
                s *= g.x, c *= g.y, d *= g.x, f *= g.y, s += b, c += x, v = lF(m = lp(v))
            }
        return la({
            width: d,
            height: f,
            x: s,
            y: c
        })
    }

    function lW(e, t) {
        var n = lB(e).scrollLeft;
        return t ? t.left + n : lG(lm(e)).left + n
    }

    function lV(e, t) {
        var n = e.getBoundingClientRect();
        return {
            x: n.left + t.scrollLeft - lW(e, n),
            y: n.top + t.scrollTop
        }
    }
    var lX = new Set(["absolute", "fixed"]);

    function lz(e, t, n) {
        if ("viewport" === t) r = function(e, t) {
            var n = lp(e),
                r = lm(e),
                i = n.visualViewport,
                o = r.clientWidth,
                a = r.clientHeight,
                u = 0,
                l = 0;
            if (i) {
                o = i.width, a = i.height;
                var s = lR();
                (!s || s && "fixed" === t) && (u = i.offsetLeft, l = i.offsetTop)
            }
            var c = lW(r);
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
        else if ("document" === t) i = lm(e), o = lm(i), a = lB(i), u = i.ownerDocument.body, l = uZ(o.scrollWidth, o.clientWidth, u.scrollWidth, u.clientWidth), s = uZ(o.scrollHeight, o.clientHeight, u.scrollHeight, u.clientHeight), c = -a.scrollLeft + lW(i), d = -a.scrollTop, "rtl" === lD(u).direction && (c += uZ(o.clientWidth, u.clientWidth) - l), r = {
            width: l,
            height: s,
            x: c,
            y: d
        };
        else if (lg(t)) h = (f = lG(t, !0, "fixed" === n)).top + t.clientTop, p = f.left + t.clientLeft, m = lE(t) ? lk(t) : u$(1), r = {
            width: t.clientWidth * m.x,
            height: t.clientHeight * m.y,
            x: p * m.x,
            y: h * m.y
        };
        else {
            var r, i, o, a, u, l, s, c, d, f, h, p, m, v = lj(e);
            r = {
                x: t.x - v.x,
                y: t.y - v.y,
                width: t.width,
                height: t.height
            }
        }
        return la(r)
    }

    function lK(e, t, n) {
        var r = lE(t),
            i = lm(t),
            o = "fixed" === n,
            a = lG(e, !0, o, t),
            u = {
                scrollLeft: 0,
                scrollTop: 0
            },
            l = u$(0);
        if (r || !r && !o)
            if (("body" !== lh(t) || lx(i)) && (u = lB(t)), r) {
                var s = lG(t, !0, o, t);
                l.x = s.x + t.clientLeft, l.y = s.y + t.clientTop
            } else i && (l.x = lW(i));
        o && !r && i && (l.x = lW(i));
        var c = !i || r || o ? u$(0) : lV(i, u);
        return {
            x: a.left + u.scrollLeft - l.x - c.x,
            y: a.top + u.scrollTop - l.y - c.y,
            width: a.width,
            height: a.height
        }
    }

    function lY(e) {
        return "static" === lD(e).position
    }

    function lq(e, t) {
        if (!lE(e) || "fixed" === lD(e).position) return null;
        if (t) return t(e);
        var n = e.offsetParent;
        return lm(e) === n && (n = n.ownerDocument.body), n
    }

    function lZ(e, t) {
        var n, r = lp(e);
        if (lC(e)) return r;
        if (!lE(e)) {
            for (var i = lO(e); i && !lI(i);) {
                if (lg(i) && !lY(i)) return i;
                i = lO(i)
            }
            return r
        }
        for (var o = lq(e, t); o && (n = o, l_.has(lh(n))) && lY(o);) o = lq(o, t);
        return o && lI(o) && lY(o) && !lT(o) ? r : o || function(e) {
            for (var t = lO(e); lE(t) && !lI(t);) {
                if (lT(t)) return t;
                if (lC(t)) break;
                t = lO(t)
            }
            return null
        }(e) || r
    }
    var lQ = {
        convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
            var t = e.elements,
                n = e.rect,
                r = e.offsetParent,
                i = "fixed" === e.strategy,
                o = lm(r),
                a = !!t && lC(t.floating);
            if (r === o || a && i) return n;
            var u = {
                    scrollLeft: 0,
                    scrollTop: 0
                },
                l = u$(1),
                s = u$(0),
                c = lE(r);
            if ((c || !c && !i) && (("body" !== lh(r) || lx(o)) && (u = lB(r)), lE(r))) {
                var d = lG(r);
                l = lk(r), s.x = d.x + r.clientLeft, s.y = d.y + r.clientTop
            }
            var f = !o || c || i ? u$(0) : lV(o, u);
            return {
                width: n.width * l.x,
                height: n.height * l.y,
                x: n.x * l.x - u.scrollLeft * l.x + s.x + f.x,
                y: n.y * l.y - u.scrollTop * l.y + s.y + f.y
            }
        },
        getDocumentElement: lm,
        getClippingRect: function(e) {
            var t = e.element,
                n = e.boundary,
                r = e.rootBoundary,
                i = e.strategy,
                o = eP("clippingAncestors" === n ? lC(t) ? [] : function(e, t) {
                    var n = t.get(e);
                    if (n) return n;
                    for (var r = lU(e, [], !1).filter(function(e) {
                            return lg(e) && "body" !== lh(e)
                        }), i = null, o = "fixed" === lD(e).position, a = o ? lO(e) : e; lg(a) && !lI(a);) {
                        var u = lD(a),
                            l = lT(a);
                        l || "fixed" !== u.position || (i = null), (o ? !l && !i : !l && "static" === u.position && !!i && lX.has(i.position) || lx(a) && !l && function e(t, n) {
                            var r = lO(t);
                            return !(r === n || !lg(r) || lI(r)) && ("fixed" === lD(r).position || e(r, n))
                        }(e, a)) ? r = r.filter(function(e) {
                            return e !== a
                        }) : i = u, a = lO(a)
                    }
                    return t.set(e, r), r
                }(t, this._c) : [].concat(n)).concat([r]),
                a = o[0],
                u = o.reduce(function(e, n) {
                    var r = lz(t, n, i);
                    return e.top = uZ(r.top, e.top), e.right = uq(r.right, e.right), e.bottom = uq(r.bottom, e.bottom), e.left = uZ(r.left, e.left), e
                }, lz(t, a, i));
            return {
                width: u.right - u.left,
                height: u.bottom - u.top,
                x: u.left,
                y: u.top
            }
        },
        getOffsetParent: lZ,
        getElementRects: function(e) {
            return es(function() {
                var t, n, r, i;
                return em(this, function(o) {
                    switch (o.label) {
                        case 0:
                            return t = this.getOffsetParent || lZ, [4, (0, this.getDimensions)(e.floating)];
                        case 1:
                            return n = o.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                        case 2:
                            return [2, (r.reference = lK.apply(void 0, i.concat([o.sent(), e.strategy])), r.floating = {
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
            var t = lM(e);
            return {
                width: t.width,
                height: t.height
            }
        },
        getScale: lk,
        isElement: lg,
        isRTL: function(e) {
            return "rtl" === lD(e).direction
        }
    };

    function lJ(e, t) {
        return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
    }

    function l$(e, t, n, r) {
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
            m = lL(e),
            v = a || l ? eP(m ? lU(m) : []).concat(eP(lU(t))) : [];
        v.forEach(function(e) {
            a && e.addEventListener("scroll", n, {
                passive: !0
            }), l && e.addEventListener("resize", n)
        });
        var g = m && f ? function(e, t) {
                var n, r = null,
                    i = lm(e);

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
                                rootMargin: -uJ(d) + "px " + -uJ(i.clientWidth - (c + f)) + "px " + -uJ(i.clientHeight - (d + h)) + "px " + -uJ(c) + "px",
                                threshold: uZ(0, uq(1, l)) || 1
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
                        1 !== r || lJ(s, e.getBoundingClientRect()) || a(), m = !1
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
        var b = p ? lG(e) : null;
        return p && function t() {
                var r = lG(e);
                b && !lJ(b, r) && n(), b = r, i = requestAnimationFrame(t)
            }(), n(),
            function() {
                var e;
                v.forEach(function(e) {
                    a && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                }), null == g || g(), null == (e = y) || e.disconnect(), y = null, p && cancelAnimationFrame(i)
            }
    }
    var l0 = function(e) {
            return {
                name: "arrow",
                options: e,
                fn: function(t) {
                    return es(function() {
                        var n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R, N, I, D, B, O, U, F, M, L;
                        return em(this, function(k) {
                            switch (k.label) {
                                case 0:
                                    if (n = t.x, r = t.y, i = t.placement, o = t.rects, a = t.platform, u = t.elements, l = t.middlewareData, c = (s = u2(e, t) || {}).element, f = void 0 === (d = s.padding) ? 0 : d, null == c) return [2, {}];
                                    return h = lo(f), p = {
                                        x: n,
                                        y: r
                                    }, v = u6(m = u4(u9(i))), [4, a.getDimensions(c)];
                                case 1:
                                    return g = k.sent(), y = (E = "y" === m) ? "top" : "left", b = E ? "bottom" : "right", x = E ? "clientHeight" : "clientWidth", _ = o.reference[v] + o.reference[m] - p[m] - o.floating[v], A = p[m] - o.reference[m], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(c)];
                                case 2:
                                    if (P = !(w = (C = k.sent()) ? C[x] : 0)) return [3, 4];
                                    return [4, null == a.isElement ? void 0 : a.isElement(C)];
                                case 3:
                                    P = !k.sent(), k.label = 4;
                                case 4:
                                    return P && (w = u.floating[x] || o.floating[v]), S = _ / 2 - A / 2, T = w / 2 - g[v] / 2 - 1, R = uq(h[y], T), N = uq(h[b], T), I = R, D = w - g[v] - N, O = uZ(I, uq(B = w / 2 - g[v] / 2 + S, D)), F = (U = !l.arrow && null != u5(i) && B !== O && o.reference[v] / 2 - (B < I ? R : N) - g[v] / 2 < 0) ? B < I ? B - I : B - D : 0, [2, (ep(L = {}, m, p[m] + F), ep(L, "data", eO((ep(M = {}, m, O), ep(M, "centerOffset", B - O - F), M), U && {
                                        alignmentOffset: F
                                    })), ep(L, "reset", U), L)]
                            }
                        })
                    })()
                }
            }
        },
        l1 = function(e, t, n) {
            var r, i = new Map,
                o = eO({
                    platform: lQ
                }, n),
                a = eU(eO({}, o.platform), {
                    _c: i
                });
            return r = eU(eO({}, o), {
                platform: a
            }), es(function() {
                var n, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T;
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
                            p = (h = lu(f = R.sent(), i, d)).x, m = h.y, v = i, g = {}, E = 0, y = 0, R.label = 3;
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
                            if (A = (_ = R.sent()).x, C = _.y, w = _.data, P = _.reset, p = null != A ? A : p, m = null != C ? C : m, g = eU(eO({}, g), ep({}, x, eO({}, g[x], w))), !(P && E <= 50)) return [3, 10];
                            if (E++, (void 0 === P ? "undefined" : e7(P)) !== "object") return [3, 9];
                            if (P.placement && (v = P.placement), !P.rects) return [3, 8];
                            if (!0 !== P.rects) return [3, 6];
                            return [4, s.getElementRects({
                                reference: e,
                                floating: t,
                                strategy: a
                            })];
                        case 5:
                            return S = R.sent(), [3, 7];
                        case 6:
                            S = P.rects, R.label = 7;
                        case 7:
                            f = S, R.label = 8;
                        case 8:
                            p = (T = lu(f, v, d)).x, m = T.y, R.label = 9;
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
        l2 = "u" > typeof document ? ee.useLayoutEffect : function() {};

    function l3(e, t) {
        if (e === t) return !0;
        if ((void 0 === e ? "undefined" : e7(e)) !== (void 0 === t ? "undefined" : e7(t))) return !1;
        if ("function" == typeof e && e.toString() === t.toString()) return !0;
        if (e && t && (void 0 === e ? "undefined" : e7(e)) === "object") {
            if (Array.isArray(e)) {
                if ((n = e.length) !== t.length) return !1;
                for (r = n; 0 != r--;)
                    if (!l3(e[r], t[r])) return !1;
                return !0
            }
            if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
            for (r = n; 0 != r--;)
                if (!({}).hasOwnProperty.call(t, i[r])) return !1;
            for (r = n; 0 != r--;) {
                var n, r, i, o = i[r];
                if (("_owner" !== o || !e.$$typeof) && !l3(e[o], t[o])) return !1
            }
            return !0
        }
        return e != e && t != t
    }

    function l5(e) {
        return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
    }

    function l4(e, t) {
        var n = l5(e);
        return Math.round(t * n) / n
    }

    function l6(e) {
        var t = ee.useRef(e);
        return l2(function() {
            t.current = e
        }), t
    }

    function l8(e) {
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
        l3(b, a) || x(a);
        var _ = eC(ee.useState(null), 2),
            A = _[0],
            C = _[1],
            w = eC(ee.useState(null), 2),
            P = w[0],
            S = w[1],
            T = ee.useCallback(function(e) {
                e !== D.current && (D.current = e, C(e))
            }, []),
            R = ee.useCallback(function(e) {
                e !== B.current && (B.current = e, S(e))
            }, []),
            N = c || A,
            I = d || P,
            D = ee.useRef(null),
            B = ee.useRef(null),
            O = ee.useRef(g),
            U = null != p,
            F = l6(p),
            M = l6(u),
            L = l6(m),
            k = ee.useCallback(function() {
                if (D.current && B.current) {
                    var e = {
                        placement: n,
                        strategy: i,
                        middleware: b
                    };
                    M.current && (e.platform = M.current), l1(D.current, B.current, e).then(function(e) {
                        var t = eU(eO({}, e), {
                            isPositioned: !1 !== L.current
                        });
                        H.current && !l3(O.current, t) && (O.current = t, en.flushSync(function() {
                            E(t)
                        }))
                    })
                }
            }, [b, n, i, M, L]);
        l2(function() {
            !1 === m && O.current.isPositioned && (O.current.isPositioned = !1, E(function(e) {
                return eU(eO({}, e), {
                    isPositioned: !1
                })
            }))
        }, [m]);
        var H = ee.useRef(!1);
        l2(function() {
            return H.current = !0,
                function() {
                    H.current = !1
                }
        }, []), l2(function() {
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
                var t = l4(G.floating, g.x),
                    n = l4(G.floating, g.y);
                return h ? eO(eU(eO({}, e), {
                    transform: "translate(" + t + "px, " + n + "px)"
                }), l5(G.floating) >= 1.5 && {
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
    var l9 = function(e, t) {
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
                                                    return i = v.sent(), o = u3(t), a = u5(t), u = "y" === u9(t), l = ld.has(o) ? -1 : 1, s = i && u ? -1 : 1, h = (f = "number" == typeof(d = u2(c, e)) ? {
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
        l7 = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "shift",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R;
                        return em(this, function(N) {
                            switch (N.label) {
                                case 0:
                                    return t = e.x, r = e.y, i = e.placement, u = void 0 === (a = (o = u2(n, e)).mainAxis) || a, s = void 0 !== (l = o.crossAxis) && l, d = void 0 === (c = o.limiter) ? {
                                        fn: function(e) {
                                            return {
                                                x: e.x,
                                                y: e.y
                                            }
                                        }
                                    } : c, f = nz(o, ["mainAxis", "crossAxis", "limiter"]), h = {
                                        x: t,
                                        y: r
                                    }, [4, ll(e, f)];
                                case 1:
                                    return p = N.sent(), g = h[v = u4(m = u9(u3(i)))], E = h[m], u && (y = "y" === v ? "top" : "left", b = "y" === v ? "bottom" : "right", x = g + p[y], _ = g - p[b], g = uZ(x, uq(g, _))), s && (A = "y" === m ? "top" : "left", C = "y" === m ? "bottom" : "right", w = E + p[A], P = E - p[C], E = uZ(w, uq(E, P))), T = d.fn(eU(eO({}, e), (ep(S = {}, v, g), ep(S, m, E), S))), [2, eU(eO({}, T), {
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
        se = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                options: n,
                fn: function(e) {
                    var t, r = e.x,
                        i = e.y,
                        o = e.placement,
                        a = e.rects,
                        u = e.middlewareData,
                        l = u2(n, e),
                        s = l.offset,
                        c = l.mainAxis,
                        d = l.crossAxis,
                        f = {
                            x: r,
                            y: i
                        },
                        h = u9(o),
                        p = u4(h),
                        m = f[p],
                        v = f[h],
                        g = u2(void 0 === s ? 0 : s, e),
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
                            w = ld.has(u3(o)),
                            P = a.reference[h] - a.floating[C] + (w && (null == (_ = u.offset) ? void 0 : _[h]) || 0) + (w ? 0 : E.crossAxis),
                            S = a.reference[h] + a.reference[C] + (w ? 0 : (null == (A = u.offset) ? void 0 : A[h]) || 0) - (w ? E.crossAxis : 0);
                        v < P ? v = P : v > S && (v = S)
                    }
                    return ep(t = {}, p, m), ep(t, h, v), t
                }
            })), {
                options: [e, t]
            })
        },
        st = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "flip",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R, N, I, D, B, O, U, F, M, L, k, H, j;
                        return em(this, function(G) {
                            var W, V, X, z, K, Y, q, Z, Q, J, $, ee, et, en, er;
                            switch (G.label) {
                                case 0:
                                    if (i = e.placement, o = e.middlewareData, a = e.rects, u = e.initialPlacement, l = e.platform, s = e.elements, f = void 0 === (d = (c = u2(n, e)).mainAxis) || d, p = void 0 === (h = c.crossAxis) || h, m = c.fallbackPlacements, g = void 0 === (v = c.fallbackStrategy) ? "bestFit" : v, y = void 0 === (E = c.fallbackAxisSideDirection) ? "none" : E, x = void 0 === (b = c.flipAlignment) || b, _ = nz(c, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = o.arrow) && t.alignmentOffset) return [2, {}];
                                    return A = u3(i), C = u9(u), w = u3(u) === u, [4, null == l.isRTL ? void 0 : l.isRTL(s.floating)];
                                case 1:
                                    return P = G.sent(), S = m || (w || !x ? [li(u)] : (V = li(W = u), [u7(W), V, u7(V)])), T = "none" !== y, !m && T && (R = S).push.apply(R, eP((X = u, z = x, K = y, Y = P, q = u5(X), Z = function(e, t, n) {
                                        switch (e) {
                                            case "top":
                                            case "bottom":
                                                if (n) return t ? lt : le;
                                                return t ? le : lt;
                                            case "left":
                                            case "right":
                                                return t ? ln : lr;
                                            default:
                                                return []
                                        }
                                    }(u3(X), "start" === K, Y), q && (Z = Z.map(function(e) {
                                        return e + "-" + q
                                    }), z && (Z = Z.concat(Z.map(u7)))), Z))), N = [u].concat(eP(S)), [4, ll(e, _)];
                                case 2:
                                    if (I = G.sent(), D = [], B = (null == (r = o.flip) ? void 0 : r.overflows) || [], f && D.push(I[A]), p && (Q = i, J = a, void 0 === ($ = P) && ($ = !1), ee = u5(Q), en = u6(et = u4(u9(Q))), er = "x" === et ? ee === ($ ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", J.reference[en] > J.floating[en] && (er = li(er)), O = [er, li(er)], D.push(I[O[0]], I[O[1]])), B = eP(B).concat([{
                                            placement: i,
                                            overflows: D
                                        }]), !D.every(function(e) {
                                            return e <= 0
                                        })) {
                                        if ((L = N[M = ((null == (U = o.flip) ? void 0 : U.index) || 0) + 1]) && ("alignment" !== p || C === u9(L) || B.every(function(e) {
                                                return u9(e.placement) !== C || e.overflows[0] > 0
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
                                                        var t = u9(e.placement);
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
        sn = function(e, t) {
            var n;
            return eU(eO({}, (void 0 === (n = e) && (n = {}), {
                name: "size",
                options: n,
                fn: function(e) {
                    return es(function() {
                        var t, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R, N, I;
                        return em(this, function(D) {
                            switch (D.label) {
                                case 0:
                                    return i = e.placement, o = e.rects, a = e.platform, u = e.elements, c = void 0 === (s = (l = u2(n, e)).apply) ? function() {} : s, [4, ll(e, nz(l, ["apply"]))];
                                case 1:
                                    if (d = D.sent(), f = u3(i), h = u5(i), p = "y" === u9(i), v = (m = o.floating).width, g = m.height, "top" !== f && "bottom" !== f) return [3, 3];
                                    return E = f, [4, null == a.isRTL ? void 0 : a.isRTL(u.floating)];
                                case 2:
                                    return y = h === (D.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                case 3:
                                    y = f, E = "end" === h ? "top" : "bottom", D.label = 4;
                                case 4:
                                    return b = g - d.top - d.bottom, x = v - d.left - d.right, _ = uq(g - d[E], b), A = uq(v - d[y], x), C = !e.middlewareData.shift, w = _, P = A, null != (t = e.middlewareData.shift) && t.enabled.x && (P = x), null != (r = e.middlewareData.shift) && r.enabled.y && (w = b), C && !h && (S = uZ(d.left, 0), T = uZ(d.right, 0), R = uZ(d.top, 0), N = uZ(d.bottom, 0), p ? P = v - 2 * (0 !== S || 0 !== T ? S + T : uZ(d.left, d.right)) : w = g - 2 * (0 !== R || 0 !== N ? R + N : uZ(d.top, d.bottom))), [4, c(eU(eO({}, e), {
                                        availableWidth: P,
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
        sr = function(e, t) {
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
                                    switch (t = e.rects, o = void 0 === (i = (r = u2(n, e)).strategy) ? "referenceHidden" : i, a = nz(r, ["strategy"]), o) {
                                        case "referenceHidden":
                                            return [3, 1];
                                        case "escaped":
                                            return [3, 3]
                                    }
                                    return [3, 5];
                                case 1:
                                    return [4, ll(e, eU(eO({}, a), {
                                        elementContext: "reference"
                                    }))];
                                case 2:
                                    return [2, {
                                        data: {
                                            referenceHiddenOffsets: u = ls(s.sent(), t.reference),
                                            referenceHidden: lc(u)
                                        }
                                    }];
                                case 3:
                                    return [4, ll(e, eU(eO({}, a), {
                                        altBoundary: !0
                                    }))];
                                case 4:
                                    return [2, {
                                        data: {
                                            escapedOffsets: l = ls(s.sent(), t.floating),
                                            escaped: lc(l)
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
        si = function(e, t) {
            return eU(eO({}, {
                name: "arrow",
                options: e,
                fn: function(t) {
                    var n = "function" == typeof e ? e(t) : e,
                        r = n.element,
                        i = n.padding;
                    return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? l0({
                        element: r.current,
                        padding: i
                    }).fn(t) : {} : r ? l0({
                        element: r,
                        padding: i
                    }).fn(t) : {}
                }
            }), {
                options: [e, t]
            })
        },
        so = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = e.width,
                i = e.height,
                o = nz(e, ["children", "width", "height"]);
            return (0, nk.jsx)(rs.svg, eU(eO({}, o), {
                ref: t,
                width: void 0 === r ? 10 : r,
                height: void 0 === i ? 5 : i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? n : (0, nk.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            }))
        });
    so.displayName = "Arrow";
    var sa = "Popper",
        su = eC(n6(sa), 2),
        sl = su[0],
        ss = su[1],
        sc = eC(sl(sa), 2),
        sd = sc[0],
        sf = sc[1],
        sh = function(e) {
            var t = e.__scopePopper,
                n = e.children,
                r = eC(ee.useState(null), 2),
                i = r[0],
                o = r[1];
            return (0, nk.jsx)(sd, {
                scope: t,
                anchor: i,
                onAnchorChange: o,
                children: n
            })
        };
    sh.displayName = sa;
    var sp = "PopperAnchor",
        sm = ee.forwardRef(function(e, t) {
            var n = e.__scopePopper,
                r = e.virtualRef,
                i = nz(e, ["__scopePopper", "virtualRef"]),
                o = sf(sp, n),
                a = ee.useRef(null),
                u = n4(t, a);
            return ee.useEffect(function() {
                o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
            }), r ? null : (0, nk.jsx)(rs.div, eU(eO({}, i), {
                ref: u
            }))
        });
    sm.displayName = sp;
    var sv = "PopperContent",
        sg = eC(sl(sv), 2),
        sE = sg[0],
        sy = sg[1],
        sb = ee.forwardRef(function(e, t) {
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
                P = void 0 === w ? "optimized" : w,
                S = e.onPlaced,
                T = nz(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                R = sf(sv, c),
                N = eC(ee.useState(null), 2),
                I = N[0],
                D = N[1],
                B = n4(t, function(e) {
                    return D(e)
                }),
                O = eC(ee.useState(null), 2),
                U = O[0],
                F = O[1],
                M = az(U),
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
                    boundary: j.filter(sC),
                    altBoundary: G
                },
                V = l8({
                    strategy: "fixed",
                    placement: (void 0 === d ? "bottom" : d) + ("center" !== p ? "-" + p : ""),
                    whileElementsMounted: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return l$.apply(void 0, eP(t).concat([{
                            animationFrame: "always" === P
                        }]))
                    },
                    elements: {
                        reference: R.anchor
                    },
                    middleware: [l9({
                        mainAxis: (void 0 === f ? 0 : f) + k,
                        alignmentAxis: void 0 === m ? 0 : m
                    }), E && l7(eO({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === (void 0 === A ? "partial" : A) ? se() : void 0
                    }, W)), E && st(eO({}, W)), sn(eU(eO({}, W), {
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
                    })), U && si({
                        element: U,
                        padding: void 0 === v ? 0 : v
                    }), sw({
                        arrowWidth: L,
                        arrowHeight: k
                    }), void 0 !== C && C && sr(eO({
                        strategy: "referenceHidden"
                    }, W))]
                }),
                X = V.refs,
                z = V.floatingStyles,
                K = V.placement,
                Y = V.isPositioned,
                q = V.middlewareData,
                Z = eC(sP(K), 2),
                Q = Z[0],
                J = Z[1],
                $ = rn(S);
            n9(function() {
                Y && (null == $ || $())
            }, [Y, $]);
            var et = null == (i = q.arrow) ? void 0 : i.x,
                en = null == (o = q.arrow) ? void 0 : o.y,
                er = (null == (a = q.arrow) ? void 0 : a.centerOffset) !== 0,
                ei = eC(ee.useState(), 2),
                eo = ei[0],
                ea = ei[1];
            return n9(function() {
                I && ea(window.getComputedStyle(I).zIndex)
            }, [I]), (0, nk.jsx)("div", {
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
                children: (0, nk.jsx)(sE, {
                    scope: c,
                    placedSide: Q,
                    onArrowChange: F,
                    arrowX: et,
                    arrowY: en,
                    shouldHideArrow: er,
                    children: (0, nk.jsx)(rs.div, eU(eO({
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
    sb.displayName = sv;
    var sx = "PopperArrow",
        s_ = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        sA = ee.forwardRef(function(e, t) {
            var n, r = e.__scopePopper,
                i = nz(e, ["__scopePopper"]),
                o = sy(sx, r),
                a = s_[o.placedSide];
            return (0, nk.jsx)("span", {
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
                children: (0, nk.jsx)(so, eU(eO({}, i), {
                    ref: t,
                    style: eU(eO({}, i.style), {
                        display: "block"
                    })
                }))
            })
        });

    function sC(e) {
        return null !== e
    }
    sA.displayName = sx;
    var sw = function(e) {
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
                    h = eC(sP(u), 2),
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

    function sP(e) {
        var t = eC(e.split("-"), 2),
            n = t[0],
            r = t[1];
        return [n, void 0 === r ? "center" : r]
    }
    var sS = "Popover",
        sT = eC(n6(sS, [ss]), 2),
        sR = sT[0];
    sT[1];
    var sN = ss(),
        sI = eC(sR(sS), 2),
        sD = sI[0],
        sB = sI[1],
        sO = function(e) {
            var t = e.__scopePopover,
                n = e.children,
                r = e.open,
                i = e.defaultOpen,
                o = e.onOpenChange,
                a = e.modal,
                u = sN(t),
                l = ee.useRef(null),
                s = eC(ee.useState(!1), 2),
                c = s[0],
                d = s[1],
                f = eC(rr({
                    prop: r,
                    defaultProp: i,
                    onChange: o
                }), 2),
                h = f[0],
                p = f[1];
            return (0, nk.jsx)(sh, eU(eO({}, u), {
                children: (0, nk.jsx)(sD, {
                    scope: t,
                    contentId: rt(),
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
    sO.displayName = sS;
    var sU = "PopoverAnchor";
    ee.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nz(e, ["__scopePopover"]),
            i = sB(sU, n),
            o = sN(n),
            a = i.onCustomAnchorAdd,
            u = i.onCustomAnchorRemove;
        return ee.useEffect(function() {
            return a(),
                function() {
                    return u()
                }
        }, [a, u]), (0, nk.jsx)(sm, eU(eO({}, o, r), {
            ref: t
        }))
    }).displayName = sU;
    var sF = "PopoverTrigger",
        sM = ee.forwardRef(function(e, t) {
            var n = e.__scopePopover,
                r = nz(e, ["__scopePopover"]),
                i = sB(sF, n),
                o = sN(n),
                a = n4(t, i.triggerRef),
                u = (0, nk.jsx)(rs.button, eU(eO({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": sZ(i.open)
                }, r), {
                    ref: a,
                    onClick: n2(e.onClick, i.onOpenToggle)
                }));
            return i.hasCustomAnchor ? u : (0, nk.jsx)(sm, eU(eO({
                asChild: !0
            }, o), {
                children: u
            }))
        });
    sM.displayName = sF;
    var sL = "PopoverPortal",
        sk = eC(sR(sL, {
            forceMount: void 0
        }), 2),
        sH = sk[0],
        sj = sk[1],
        sG = function(e) {
            var t = e.__scopePopover,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                o = sB(sL, t);
            return (0, nk.jsx)(sH, {
                scope: t,
                forceMount: n,
                children: (0, nk.jsx)(rd, {
                    present: n || o.open,
                    children: (0, nk.jsx)(rc, {
                        asChild: !0,
                        container: i,
                        children: r
                    })
                })
            })
        };
    sG.displayName = sL;
    var sW = "PopoverContent",
        sV = ee.forwardRef(function(e, t) {
            var n = sj(sW, e.__scopePopover),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = nz(e, ["forceMount"]),
                a = sB(sW, e.__scopePopover);
            return (0, nk.jsx)(rd, {
                present: i || a.open,
                children: a.modal ? (0, nk.jsx)(sz, eU(eO({}, o), {
                    ref: t
                })) : (0, nk.jsx)(sK, eU(eO({}, o), {
                    ref: t
                }))
            })
        });
    sV.displayName = sW;
    var sX = ra("PopoverContent.RemoveScroll"),
        sz = ee.forwardRef(function(e, t) {
            var n = sB(sW, e.__scopePopover),
                r = ee.useRef(null),
                i = n4(t, r),
                o = ee.useRef(!1);
            return ee.useEffect(function() {
                var e = r.current;
                if (e) return r4(e)
            }, []), (0, nk.jsx)(rJ, {
                as: sX,
                allowPinchZoom: !0,
                children: (0, nk.jsx)(sY, eU(eO({}, e), {
                    ref: i,
                    trapFocus: n.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: n2(e.onCloseAutoFocus, function(e) {
                        var t;
                        e.preventDefault(), o.current || null == (t = n.triggerRef.current) || t.focus()
                    }),
                    onPointerDownOutside: n2(e.onPointerDownOutside, function(e) {
                        var t = e.detail.originalEvent,
                            n = 0 === t.button && !0 === t.ctrlKey;
                        o.current = 2 === t.button || n
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: n2(e.onFocusOutside, function(e) {
                        return e.preventDefault()
                    }, {
                        checkForDefaultPrevented: !1
                    })
                }))
            })
        }),
        sK = ee.forwardRef(function(e, t) {
            var n = sB(sW, e.__scopePopover),
                r = ee.useRef(!1),
                i = ee.useRef(!1);
            return (0, nk.jsx)(sY, eU(eO({}, e), {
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
        sY = ee.forwardRef(function(e, t) {
            var n = e.__scopePopover,
                r = e.trapFocus,
                i = e.onOpenAutoFocus,
                o = e.onCloseAutoFocus,
                a = e.disableOutsidePointerEvents,
                u = e.onEscapeKeyDown,
                l = e.onPointerDownOutside,
                s = e.onFocusOutside,
                c = e.onInteractOutside,
                d = nz(e, ["__scopePopover", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus", "disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside"]),
                f = sB(sW, n),
                h = sN(n);
            return (0, rh.useFocusGuards)(), (0, nk.jsx)(ro.FocusScope, {
                asChild: !0,
                loop: !0,
                trapped: r,
                onMountAutoFocus: i,
                onUnmountAutoFocus: o,
                children: (0, nk.jsx)(ri.DismissableLayer, {
                    asChild: !0,
                    disableOutsidePointerEvents: a,
                    onInteractOutside: c,
                    onEscapeKeyDown: u,
                    onPointerDownOutside: l,
                    onFocusOutside: s,
                    onDismiss: function() {
                        return f.onOpenChange(!1)
                    },
                    children: (0, nk.jsx)(sb, eU(eO({
                        "data-state": sZ(f.open),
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
        sq = "PopoverClose";

    function sZ(e) {
        return e ? "open" : "closed"
    }
    ee.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nz(e, ["__scopePopover"]),
            i = sB(sq, n);
        return (0, nk.jsx)(rs.button, eU(eO({
            type: "button"
        }, r), {
            ref: t,
            onClick: n2(e.onClick, function() {
                return i.onOpenChange(!1)
            })
        }))
    }).displayName = sq, ee.forwardRef(function(e, t) {
        var n = e.__scopePopover,
            r = nz(e, ["__scopePopover"]),
            i = sN(n);
        return (0, nk.jsx)(sA, eU(eO({}, i, r), {
            ref: t
        }))
    }).displayName = "PopoverArrow";
    var sQ = function(e) {
        var t, n, r, i, o, a, u = null != (t = null == (r = (i = window).matchMedia) || null == (n = r.call(i, "(pointer: coarse)")) ? void 0 : n.matches) && t,
            l = null == (o = document.activeElement) ? void 0 : o.matches(":focus-visible");
        if (u && !l) return void e.preventDefault();
        var s = null == (a = e.currentTarget) ? void 0 : a.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        s && (e.preventDefault(), s.focus())
    };

    function sJ(e) {
        var t = e.open,
            n = e.defaultOpen,
            r = e.onOpenChange,
            i = e.children;
        return ee.createElement(sO, {
            open: t,
            defaultOpen: n,
            onOpenChange: r
        }, i)
    }

    function s$(e) {
        var t = e.asChild,
            n = e.disabled,
            r = e.className,
            i = e.children;
        return ee.createElement(sM, {
            asChild: t,
            disabled: n,
            className: r
        }, i)
    }

    function s0(e) {
        var t = e.side,
            n = e.align,
            r = e.sideOffset,
            i = e.className,
            o = e.children,
            a = e.ariaLabel,
            u = e.onOpenAutoFocus,
            l = nz(e, ["side", "align", "sideOffset", "className", "children", "ariaLabel", "onOpenAutoFocus"]);
        return ee.createElement(sG, null, ee.createElement(sV, eU(eO({
            side: void 0 === t ? "bottom" : t,
            align: void 0 === n ? "center" : n,
            sideOffset: void 0 === r ? 4 : r
        }, l), {
            "aria-label": null != a ? a : l["aria-label"],
            onOpenAutoFocus: null != u ? u : sQ,
            className: nK("foundation-web-portal-zindex", i)
        }), o))
    }
    var s1 = {
            Large: "size-1200",
            Medium: "size-1000",
            Small: "size-800",
            XSmall: "size-600"
        },
        s2 = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-700"
        },
        s3 = {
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
        s5 = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-alert",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        s4 = {
            Emphasis: "bg-action-standard",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        s6 = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-shift-300",
            OverMedia: "bg-over-media-0"
        },
        s8 = {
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
        s9 = {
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
        s7 = (0, ee.forwardRef)(function(e, t) {
            var n, r = nZ([e, t]),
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
                x = nz(i, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                _ = eC(o, 1)[0];
            n = c ? s4[v] : void 0 !== f && f ? s6[v] : s5[v];
            var A = nK("foundation-web-icon-button", c ? iK : [nY, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", s1[p], s3[p][void 0 !== d && d ? "circular" : "square"], n, a),
                C = et().createElement(et().Fragment, null, et().createElement(nq, null), et().createElement("span", {
                    className: nK("icon", u, s2[p], c ? s9[E][v] : s8[E][v])
                }));
            if (y) {
                x.as;
                var w = nz(x, ["as"]),
                    P = et().Children.only(b);
                return et().createElement(iJ, eU(eO({
                    ref: _
                }, w), {
                    className: A,
                    "aria-label": l,
                    "aria-disabled": c || void 0
                }), et().cloneElement(P, {}, C))
            }
            if ("a" === x.as) {
                x.as;
                var S = x.href,
                    T = nz(x, ["as", "href"]);
                return et().createElement("a", eU(eO({
                    ref: _
                }, T), {
                    "aria-label": l,
                    "aria-disabled": c,
                    href: c ? void 0 : S,
                    className: A
                }), C)
            }
            x.as;
            var R = nz(x, ["as"]);
            return et().createElement("button", eU(eO({
                ref: _,
                type: "button"
            }, R), {
                "aria-label": l,
                disabled: c,
                className: A
            }), C)
        });

    function ce(e) {
        var t = e.className;
        return et().createElement("svg", {
            xmlns: "http://www.w3.org/2000/svg",
            width: "13",
            height: "6",
            viewBox: "0 0 13 6",
            fill: "none",
            className: nK("block", t),
            style: {
                marginTop: -1
            }
        }, et().createElement("path", {
            d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
            fill: "currentColor"
        }))
    }

    function ct(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            r = n.checkForDefaultPrevented,
            i = void 0 === r || r;
        return function(n) {
            if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
        }
    }

    function cn(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function cr() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return function(e) {
            var n = !1,
                r = t.map(function(t) {
                    var r = cn(t, e);
                    return n || "function" != typeof r || (n = !0), r
                });
            if (n) return function() {
                for (var e = 0; e < r.length; e++) {
                    var n = r[e];
                    "function" == typeof n ? n() : cn(t[e], null)
                }
            }
        }
    }

    function ci() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return ee.useCallback(cr.apply(void 0, eP(t)), t)
    }

    function co(e) {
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
            n = eP(n).concat([r]);
            var a = function(t) {
                var n, r = t.scope,
                    a = t.children,
                    u = nz(t, ["scope", "children"]),
                    l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                    s = ee.useMemo(function() {
                        return u
                    }, Object.values(u));
                return (0, nk.jsx)(l.Provider, {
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
        }, ca.apply(void 0, [r].concat(eP(t)))]
    }

    function ca() {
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
    var cu = (null == (Z = globalThis) ? void 0 : Z.document) ? ee.useLayoutEffect : function() {},
        cl = ee["useId".toString()] || function() {},
        cs = 0,
        cc = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = nz(e, ["children"]),
                i = ee.Children.toArray(n),
                o = i.find(ch);
            if (o) {
                var a = o.props.children,
                    u = i.map(function(e) {
                        return e !== o ? e : ee.Children.count(a) > 1 ? ee.Children.only(null) : ee.isValidElement(a) ? a.props.children : null
                    });
                return (0, nk.jsx)(cd, eU(eO({}, r), {
                    ref: t,
                    children: ee.isValidElement(a) ? ee.cloneElement(a, void 0, u) : null
                }))
            }
            return (0, nk.jsx)(cd, eU(eO({}, r), {
                ref: t,
                children: n
            }))
        });
    cc.displayName = "Slot";
    var cd = ee.forwardRef(function(e, t) {
        var n = e.children,
            r = nz(e, ["children"]);
        if (ee.isValidElement(n)) {
            var i, o, a, u, l, s = (l = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (l = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref;
            return ee.cloneElement(n, eU(eO({}, function(e, t) {
                var n = eO({}, t);
                for (var r in t) ! function(r) {
                    var i = e[r],
                        o = t[r];
                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        o.apply(void 0, eP(t)), i.apply(void 0, eP(t))
                    } : i && (n[r] = i) : "style" === r ? n[r] = eO({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                }(r);
                return eO({}, e, n)
            }(r, n.props)), {
                ref: t ? cr(t, s) : s
            }))
        }
        return ee.Children.count(n) > 1 ? ee.Children.only(null) : null
    });
    cd.displayName = "SlotClone";
    var cf = function(e) {
        var t = e.children;
        return (0, nk.jsx)(nk.Fragment, {
            children: t
        })
    };

    function ch(e) {
        return ee.isValidElement(e) && e.type === cf
    }
    var cp = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
            var n = ee.forwardRef(function(e, n) {
                var r = e.asChild,
                    i = nz(e, ["asChild"]),
                    o = r ? cc : t;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, nk.jsx)(o, eU(eO({}, i), {
                    ref: n
                }))
            });
            return n.displayName = "Primitive.".concat(t), eU(eO({}, e), ep({}, t, n))
        }, {}),
        cm = ee.forwardRef(function(e, t) {
            var n = e.children,
                r = e.width,
                i = e.height,
                o = nz(e, ["children", "width", "height"]);
            return (0, nk.jsx)(cp.svg, eU(eO({}, o), {
                ref: t,
                width: void 0 === r ? 10 : r,
                height: void 0 === i ? 5 : i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? n : (0, nk.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            }))
        });

    function cv(e) {
        var t = ee.useRef(e);
        return ee.useEffect(function() {
            t.current = e
        }), ee.useMemo(function() {
            return function() {
                for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eP(r)))
            }
        }, [])
    }
    cm.displayName = "Arrow";
    var cg = "Popper",
        cE = eC(co(cg), 2),
        cy = cE[0],
        cb = cE[1],
        cx = eC(cy(cg), 2),
        c_ = cx[0],
        cA = cx[1],
        cC = function(e) {
            var t = e.__scopePopper,
                n = e.children,
                r = eC(ee.useState(null), 2),
                i = r[0],
                o = r[1];
            return (0, nk.jsx)(c_, {
                scope: t,
                anchor: i,
                onAnchorChange: o,
                children: n
            })
        };
    cC.displayName = cg;
    var cw = "PopperAnchor",
        cP = ee.forwardRef(function(e, t) {
            var n = e.__scopePopper,
                r = e.virtualRef,
                i = nz(e, ["__scopePopper", "virtualRef"]),
                o = cA(cw, n),
                a = ee.useRef(null),
                u = ci(t, a);
            return ee.useEffect(function() {
                o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
            }), r ? null : (0, nk.jsx)(cp.div, eU(eO({}, i), {
                ref: u
            }))
        });
    cP.displayName = cw;
    var cS = "PopperContent",
        cT = eC(cy(cS), 2),
        cR = cT[0],
        cN = cT[1],
        cI = ee.forwardRef(function(e, t) {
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
                P = e.sticky,
                S = e.hideWhenDetached,
                T = e.updatePositionStrategy,
                R = void 0 === T ? "optimized" : T,
                N = e.onPlaced,
                I = nz(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                D = cA(cS, h),
                B = eC(ee.useState(null), 2),
                O = B[0],
                U = B[1],
                F = ci(t, function(e) {
                    return U(e)
                }),
                M = eC(ee.useState(null), 2),
                L = M[0],
                k = M[1],
                H = (r = (n = eC(ee.useState(void 0), 2))[0], i = n[1], cu(function() {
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
                    boundary: V.filter(cU),
                    altBoundary: X
                },
                K = l8({
                    strategy: "fixed",
                    placement: (void 0 === p ? "bottom" : p) + ("center" !== g ? "-" + g : ""),
                    whileElementsMounted: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        return l$.apply(void 0, eP(t).concat([{
                            animationFrame: "always" === R
                        }]))
                    },
                    elements: {
                        reference: D.anchor
                    },
                    middleware: [l9({
                        mainAxis: (void 0 === m ? 0 : m) + G,
                        alignmentAxis: void 0 === E ? 0 : E
                    }), x && l7(eO({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === (void 0 === P ? "partial" : P) ? se() : void 0
                    }, z)), x && st(eO({}, z)), sn(eU(eO({}, z), {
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
                    })), L && si({
                        element: L,
                        padding: void 0 === y ? 0 : y
                    }), cF({
                        arrowWidth: j,
                        arrowHeight: G
                    }), void 0 !== S && S && sr(eO({
                        strategy: "referenceHidden"
                    }, z))]
                }),
                Y = K.refs,
                q = K.floatingStyles,
                Z = K.placement,
                Q = K.isPositioned,
                J = K.middlewareData,
                $ = eC(cM(Z), 2),
                et = $[0],
                en = $[1],
                er = cv(N);
            cu(function() {
                Q && (null == er || er())
            }, [Q, er]);
            var ei = null == (u = J.arrow) ? void 0 : u.x,
                eo = null == (l = J.arrow) ? void 0 : l.y,
                ea = (null == (s = J.arrow) ? void 0 : s.centerOffset) !== 0,
                eu = eC(ee.useState(), 2),
                el = eu[0],
                es = eu[1];
            return cu(function() {
                O && es(window.getComputedStyle(O).zIndex)
            }, [O]), (0, nk.jsx)("div", {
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
                children: (0, nk.jsx)(cR, {
                    scope: h,
                    placedSide: et,
                    onArrowChange: k,
                    arrowX: ei,
                    arrowY: eo,
                    shouldHideArrow: ea,
                    children: (0, nk.jsx)(cp.div, eU(eO({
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
    cI.displayName = cS;
    var cD = "PopperArrow",
        cB = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        cO = ee.forwardRef(function(e, t) {
            var n, r = e.__scopePopper,
                i = nz(e, ["__scopePopper"]),
                o = cN(cD, r),
                a = cB[o.placedSide];
            return (0, nk.jsx)("span", {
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
                children: (0, nk.jsx)(cm, eU(eO({}, i), {
                    ref: t,
                    style: eU(eO({}, i.style), {
                        display: "block"
                    })
                }))
            })
        });

    function cU(e) {
        return null !== e
    }
    cO.displayName = cD;
    var cF = function(e) {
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
                    h = eC(cM(u), 2),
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

    function cM(e) {
        var t = eC(e.split("-"), 2),
            n = t[0],
            r = t[1];
        return [n, void 0 === r ? "center" : r]
    }
    var cL = ee.forwardRef(function(e, t) {
        var n, r, i = e.container,
            o = nz(e, ["container"]),
            a = eC(ee.useState(!1), 2),
            u = a[0],
            l = a[1];
        cu(function() {
            return l(!0)
        }, []);
        var s = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
        return s ? er().createPortal((0, nk.jsx)(cp.div, eU(eO({}, o), {
            ref: t
        })), s) : null
    });
    cL.displayName = "Portal";
    var ck = function(e) {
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
                var e = cH(u.current);
                s.current = "mounted" === d ? e : "none"
            }, [d]), cu(function() {
                var e = u.current,
                    n = l.current;
                if (n !== t) {
                    var r = s.current,
                        i = cH(e);
                    t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                }
            }, [t, f]), cu(function() {
                if (o) {
                    var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                        r = function(e) {
                            var r = cH(u.current).includes(e.animationName);
                            if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                var i = o.style.animationFillMode;
                                o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                    "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                })
                            }
                        },
                        i = function(e) {
                            e.target === o && (s.current = cH(u.current))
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
            _ = ci(b.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
        return "function" == typeof y || b.isPresent ? ee.cloneElement(x, {
            ref: _
        }) : null
    };

    function cH(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    ck.displayName = "Presence";
    var cj = ee.forwardRef(function(e, t) {
        return (0, nk.jsx)(cp.span, eU(eO({}, e), {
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
    cj.displayName = "VisuallyHidden";
    var cG = eC(co("Tooltip", [cb]), 2),
        cW = cG[0];
    cG[1];
    var cV = cb(),
        cX = "TooltipProvider",
        cz = "tooltip.open",
        cK = eC(cW(cX), 2),
        cY = cK[0],
        cq = cK[1],
        cZ = function(e) {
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
            }, []), (0, nk.jsx)(cY, {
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
    cZ.displayName = cX;
    var cQ = "Tooltip",
        cJ = eC(cW(cQ), 2),
        c$ = cJ[0],
        c0 = cJ[1],
        c1 = function(e) {
            var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x = e.__scopeTooltip,
                _ = e.children,
                A = e.open,
                C = e.defaultOpen,
                w = e.onOpenChange,
                P = e.disableHoverableContent,
                S = e.delayDuration,
                T = cq(cQ, e.__scopeTooltip),
                R = cV(x),
                N = eC(ee.useState(null), 2),
                I = N[0],
                D = N[1],
                B = (s = (l = eC(ee.useState(cl()), 2))[0], c = l[1], cu(function() {
                    c(function(e) {
                        return null != e ? e : String(cs++)
                    })
                }, [void 0]), s ? "radix-".concat(s) : ""),
                O = ee.useRef(0),
                U = null != P ? P : T.disableHoverableContent,
                F = null != S ? S : T.delayDuration,
                M = ee.useRef(!1),
                L = eC((f = (d = {
                    prop: A,
                    defaultProp: void 0 !== C && C,
                    onChange: function(e) {
                        e ? (T.onOpen(), document.dispatchEvent(new CustomEvent(cz))) : T.onClose(), null == w || w(e)
                    }
                }).prop, v = (m = eC((n = (t = {
                    defaultProp: d.defaultProp,
                    onChange: p = void 0 === (h = d.onChange) ? function() {} : h
                }).defaultProp, r = t.onChange, o = eC(i = ee.useState(n), 1)[0], a = ee.useRef(o), u = cv(r), ee.useEffect(function() {
                    a.current !== o && (u(o), a.current = o)
                }, [o, a, u]), i), 2))[0], g = m[1], y = (E = void 0 !== f) ? f : v, b = cv(p), [y, ee.useCallback(function(e) {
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
            }, []), (0, nk.jsx)(cC, eU(eO({}, R), {
                children: (0, nk.jsx)(c$, {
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
    c1.displayName = cQ;
    var c2 = "TooltipTrigger",
        c3 = ee.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = nz(e, ["__scopeTooltip"]),
                i = c0(c2, n),
                o = cq(c2, n),
                a = cV(n),
                u = ci(t, ee.useRef(null), i.onTriggerChange),
                l = ee.useRef(!1),
                s = ee.useRef(!1),
                c = ee.useCallback(function() {
                    return l.current = !1
                }, []);
            return ee.useEffect(function() {
                return function() {
                    return document.removeEventListener("pointerup", c)
                }
            }, [c]), (0, nk.jsx)(cP, eU(eO({
                asChild: !0
            }, a), {
                children: (0, nk.jsx)(cp.button, eU(eO({
                    "aria-describedby": i.open ? i.contentId : void 0,
                    "data-state": i.stateAttribute
                }, r), {
                    ref: u,
                    onPointerMove: ct(e.onPointerMove, function(e) {
                        "touch" !== e.pointerType && (s.current || o.isPointerInTransitRef.current || (i.onTriggerEnter(), s.current = !0))
                    }),
                    onPointerLeave: ct(e.onPointerLeave, function() {
                        i.onTriggerLeave(), s.current = !1
                    }),
                    onPointerDown: ct(e.onPointerDown, function() {
                        l.current = !0, document.addEventListener("pointerup", c, {
                            once: !0
                        })
                    }),
                    onFocus: ct(e.onFocus, function() {
                        l.current || i.onOpen()
                    }),
                    onBlur: ct(e.onBlur, i.onClose),
                    onClick: ct(e.onClick, i.onClose)
                }))
            }))
        });
    c3.displayName = c2;
    var c5 = "TooltipPortal",
        c4 = eC(cW(c5, {
            forceMount: void 0
        }), 2),
        c6 = c4[0],
        c8 = c4[1],
        c9 = function(e) {
            var t = e.__scopeTooltip,
                n = e.forceMount,
                r = e.children,
                i = e.container,
                o = c0(c5, t);
            return (0, nk.jsx)(c6, {
                scope: t,
                forceMount: n,
                children: (0, nk.jsx)(ck, {
                    present: n || o.open,
                    children: (0, nk.jsx)(cL, {
                        asChild: !0,
                        container: i,
                        children: r
                    })
                })
            })
        };
    c9.displayName = c5;
    var c7 = "TooltipContent",
        de = ee.forwardRef(function(e, t) {
            var n = c8(c7, e.__scopeTooltip),
                r = e.forceMount,
                i = void 0 === r ? n.forceMount : r,
                o = e.side,
                a = void 0 === o ? "top" : o,
                u = nz(e, ["forceMount", "side"]),
                l = c0(c7, e.__scopeTooltip);
            return (0, nk.jsx)(ck, {
                present: i || l.open,
                children: l.disableHoverableContent ? (0, nk.jsx)(da, eU(eO({
                    side: a
                }, u), {
                    ref: t
                })) : (0, nk.jsx)(dt, eU(eO({
                    side: a
                }, u), {
                    ref: t
                }))
            })
        }),
        dt = ee.forwardRef(function(e, t) {
            var n = c0(c7, e.__scopeTooltip),
                r = cq(c7, e.__scopeTooltip),
                i = ee.useRef(null),
                o = ci(t, i),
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
                    l(((u = eP(h).concat(eP(p)).slice()).sort(function(e, t) {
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
            }, [s, d, u, c, h]), (0, nk.jsx)(da, eU(eO({}, e), {
                ref: o
            }))
        }),
        dn = eC(cW(cQ, {
            isInside: !1
        }), 2),
        dr = dn[0],
        di = dn[1],
        da = ee.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = e.children,
                i = e["aria-label"],
                o = e.onEscapeKeyDown,
                a = e.onPointerDownOutside,
                u = nz(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                l = c0(c7, n),
                s = cV(n),
                c = l.onClose;
            return ee.useEffect(function() {
                return document.addEventListener(cz, c),
                    function() {
                        return document.removeEventListener(cz, c)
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
            }, [l.trigger, c]), (0, nk.jsx)(ri.DismissableLayer, {
                asChild: !0,
                disableOutsidePointerEvents: !1,
                onEscapeKeyDown: o,
                onPointerDownOutside: a,
                onFocusOutside: function(e) {
                    return e.preventDefault()
                },
                onDismiss: c,
                children: (0, nk.jsxs)(cI, eU(eO({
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
                    children: [(0, nk.jsx)(cf, {
                        children: r
                    }), (0, nk.jsx)(dr, {
                        scope: n,
                        isInside: !0,
                        children: (0, nk.jsx)(cj, {
                            id: l.contentId,
                            role: "tooltip",
                            children: i || r
                        })
                    })]
                }))
            })
        });
    de.displayName = c7;
    var du = "TooltipArrow",
        dl = ee.forwardRef(function(e, t) {
            var n = e.__scopeTooltip,
                r = nz(e, ["__scopeTooltip"]),
                i = cV(n);
            return di(du, n).isInside ? null : (0, nk.jsx)(cO, eU(eO({}, i, r), {
                ref: t
            }))
        });

    function ds(e) {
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
        return ee.createElement(cZ, {
            delayDuration: void 0 === a ? 500 : a
        }, ee.createElement(c1, {
            open: l,
            onOpenChange: s
        }, u, ee.createElement(c9, null, ee.createElement(de, {
            side: f,
            align: h,
            "aria-label": p,
            className: nK("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", c),
            sideOffset: 5
        }, (void 0 === n || n) && ee.createElement(dl, {
            asChild: !0
        }, ee.createElement(ce, {
            className: "content-[var(--inverse-surface-0)]"
        })), ee.createElement("div", {
            className: "flex flex-col text-truncate-split"
        }, ee.createElement("div", {
            className: "text-caption-medium content-inverse-default"
        }, r), i && ee.createElement("div", {
            className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
        }, i))))))
    }

    function dc(e) {
        var t = e.children,
            n = e.asChild,
            r = e.className;
        return ee.createElement(c3, {
            asChild: n,
            className: r
        }, t)
    }
    dl.displayName = du;
    var dd = function(e) {
            var t = e.title,
                n = e.description,
                r = e.position;
            return et().createElement(ds, {
                position: void 0 === r ? "top-center" : r,
                title: t,
                description: n
            }, et().createElement(dc, {
                asChild: !0
            }, et().createElement("span", {
                role: "button",
                tabIndex: 0,
                "aria-label": t,
                className: "flex items-center content-muted",
                "data-testid": "label-tooltip-trigger"
            }, et().createElement(nJ, {
                name: "icon-regular-circle-i",
                size: "Small"
            }))))
        },
        df = {
            Standard: "bg-none",
            Contrast: "bg-shift-200",
            Utility: "bg-none"
        },
        dh = {
            Standard: "stroke-standard",
            Contrast: "stroke-none",
            Utility: "stroke-none"
        };

    function dp(e, t) {
        var n = eC(t, 2),
            r = n[0];
        return Math.min(n[1], Math.max(r, e))
    }
    var dm = ee.createContext(void 0);

    function dv(e) {
        var t = ee.useContext(dm);
        return e || t || "ltr"
    }
    var dg = ee.forwardRef(function(e, t) {
        return (0, nk.jsx)(rs.span, eU(eO({}, e), {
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
    dg.displayName = "VisuallyHidden";
    var dE = [" ", "Enter", "ArrowUp", "ArrowDown"],
        dy = [" ", "Enter"],
        db = "Select",
        dx = eC((v = (m = eC(n6(p = db + "CollectionProvider"), 2))[0], g = m[1], y = (E = eC(v(p, {
            collectionRef: {
                current: null
            },
            itemMap: new Map
        }), 2))[0], b = E[1], (x = function(e) {
            var t = e.scope,
                n = e.children,
                r = et().useRef(null),
                i = et().useRef(new Map).current;
            return (0, nk.jsx)(y, {
                scope: t,
                itemMap: i,
                collectionRef: r,
                children: n
            })
        }).displayName = p, A = ra(_ = db + "CollectionSlot"), (C = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = n4(t, b(_, n).collectionRef);
            return (0, nk.jsx)(A, {
                ref: i,
                children: r
            })
        })).displayName = _, P = "data-radix-collection-item", S = ra(w = db + "CollectionItemSlot"), (T = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = nz(e, ["scope", "children"]),
                o = et().useRef(null),
                a = n4(t, o),
                u = b(w, n);
            return et().useEffect(function() {
                return u.itemMap.set(o, eO({
                        ref: o
                    }, i)),
                    function() {
                        u.itemMap.delete(o)
                    }
            }), (0, nk.jsx)(S, eU(eO({}, ep({}, P, "")), {
                ref: a,
                children: r
            }))
        })).displayName = w, [{
            Provider: x,
            Slot: C,
            ItemSlot: T
        }, function(e) {
            var t = b(db + "CollectionConsumer", e);
            return et().useCallback(function() {
                var e = t.collectionRef.current;
                if (!e) return [];
                var n = Array.from(e.querySelectorAll("[".concat(P, "]")));
                return Array.from(t.itemMap.values()).sort(function(e, t) {
                    return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                })
            }, [t.collectionRef, t.itemMap])
        }, g]), 3),
        d_ = dx[0],
        dA = dx[1],
        dC = eC(n6(db, [dx[2], ss]), 2),
        dw = dC[0];
    dC[1];
    var dP = ss(),
        dS = eC(dw(db), 2),
        dT = dS[0],
        dR = dS[1],
        dN = eC(dw(db), 2),
        dI = dN[0],
        dD = dN[1],
        dB = function(e) {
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
                m = dP(t),
                v = eC(ee.useState(null), 2),
                g = v[0],
                E = v[1],
                y = eC(ee.useState(null), 2),
                b = y[0],
                x = y[1],
                _ = eC(ee.useState(!1), 2),
                A = _[0],
                C = _[1],
                w = dv(s),
                P = eC(rr({
                    prop: r,
                    defaultProp: i,
                    onChange: o
                }), 2),
                S = P[0],
                T = P[1],
                R = eC(rr({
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
            return (0, nk.jsx)(sh, eU(eO({}, m), {
                children: (0, nk.jsxs)(dT, {
                    required: h,
                    scope: t,
                    trigger: g,
                    onTriggerChange: E,
                    valueNode: b,
                    onValueNodeChange: x,
                    valueNodeHasChildren: A,
                    onValueNodeHasChildrenChange: C,
                    contentId: rt(),
                    value: N,
                    onValueChange: I,
                    open: void 0 !== S && S,
                    onOpenChange: T,
                    dir: w,
                    triggerPointerDownPosRef: D,
                    disabled: f,
                    children: [(0, nk.jsx)(d_.Provider, {
                        scope: t,
                        children: (0, nk.jsx)(dI, {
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
                    }), B ? (0, nk.jsxs)(fl, {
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
                        children: [void 0 === N ? (0, nk.jsx)("option", {
                            value: ""
                        }) : null, Array.from(U)]
                    }, M) : null]
                })
            }))
        };
    dB.displayName = db;
    var dO = "SelectTrigger",
        dU = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.disabled,
                i = nz(e, ["__scopeSelect", "disabled"]),
                o = dP(n),
                a = dR(dO, n),
                u = a.disabled || void 0 !== r && r,
                l = n4(t, a.onTriggerChange),
                s = dA(n),
                c = ee.useRef("touch"),
                d = eC(fs(function(e) {
                    var t = s().filter(function(e) {
                            return !e.disabled
                        }),
                        n = t.find(function(e) {
                            return e.value === a.value
                        }),
                        r = fc(t, e, n);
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
            return (0, nk.jsx)(sm, eU(eO({
                asChild: !0
            }, o), {
                children: (0, nk.jsx)(rs.button, eU(eO({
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
                    "data-placeholder": fu(a.value) ? "" : void 0
                }, i), {
                    ref: l,
                    onClick: n2(i.onClick, function(e) {
                        e.currentTarget.focus(), "mouse" !== c.current && m(e)
                    }),
                    onPointerDown: n2(i.onPointerDown, function(e) {
                        c.current = e.pointerType;
                        var t = e.target;
                        t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (m(e), e.preventDefault())
                    }),
                    onKeyDown: n2(i.onKeyDown, function(e) {
                        var t = "" !== f.current;
                        e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || h(e.key), (!t || " " !== e.key) && dE.includes(e.key) && (m(), e.preventDefault())
                    })
                }))
            }))
        });
    dU.displayName = dO;
    var dF = "SelectValue",
        dM = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = (e.className, e.style, e.children),
                i = e.placeholder,
                o = nz(e, ["__scopeSelect", "className", "style", "children", "placeholder"]),
                a = dR(dF, n),
                u = a.onValueNodeHasChildrenChange,
                l = void 0 !== r,
                s = n4(t, a.onValueNodeChange);
            return n9(function() {
                u(l)
            }, [u, l]), (0, nk.jsx)(rs.span, eU(eO({}, o), {
                ref: s,
                style: {
                    pointerEvents: "none"
                },
                children: fu(a.value) ? (0, nk.jsx)(nk.Fragment, {
                    children: void 0 === i ? "" : i
                }) : r
            }))
        });
    dM.displayName = dF;
    var dL = ee.forwardRef(function(e, t) {
        e.__scopeSelect;
        var n = e.children,
            r = nz(e, ["__scopeSelect", "children"]);
        return (0, nk.jsx)(rs.span, eU(eO({
            "aria-hidden": !0
        }, r), {
            ref: t,
            children: n || "▼"
        }))
    });
    dL.displayName = "SelectIcon";
    var dk = function(e) {
        return (0, nk.jsx)(rc, eO({
            asChild: !0
        }, e))
    };
    dk.displayName = "SelectPortal";
    var dH = "SelectContent",
        dj = ee.forwardRef(function(e, t) {
            var n = dR(dH, e.__scopeSelect),
                r = eC(ee.useState(), 2),
                i = r[0],
                o = r[1];
            return (n9(function() {
                o(new DocumentFragment)
            }, []), n.open) ? (0, nk.jsx)(dz, eU(eO({}, e), {
                ref: t
            })) : i ? en.createPortal((0, nk.jsx)(dW, {
                scope: e.__scopeSelect,
                children: (0, nk.jsx)(d_.Slot, {
                    scope: e.__scopeSelect,
                    children: (0, nk.jsx)("div", {
                        children: e.children
                    })
                })
            }), i) : null
        });
    dj.displayName = dH;
    var dG = eC(dw(dH), 2),
        dW = dG[0],
        dV = dG[1],
        dX = ra("SelectContent.RemoveScroll"),
        dz = ee.forwardRef(function(e, t) {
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
                E = nz(e, ["__scopeSelect", "position", "onCloseAutoFocus", "onEscapeKeyDown", "onPointerDownOutside", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "avoidCollisions"]),
                y = dR(dH, n),
                b = eC(ee.useState(null), 2),
                x = b[0],
                _ = b[1],
                A = eC(ee.useState(null), 2),
                C = A[0],
                w = A[1],
                P = n4(t, function(e) {
                    return _(e)
                }),
                S = eC(ee.useState(null), 2),
                T = S[0],
                R = S[1],
                N = eC(ee.useState(null), 2),
                I = N[0],
                D = N[1],
                B = dA(n),
                O = eC(ee.useState(!1), 2),
                U = O[0],
                F = O[1],
                M = ee.useRef(!1);
            ee.useEffect(function() {
                if (x) return r4(x)
            }, [x]), (0, rh.useFocusGuards)();
            var L = ee.useCallback(function(e) {
                    var t = nZ(B().map(function(e) {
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
            var G = eC(fs(function(e) {
                    var t = B().filter(function(e) {
                            return !e.disabled
                        }),
                        n = t.find(function(e) {
                            return e.ref.current === document.activeElement
                        }),
                        r = fc(t, e, n);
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
                Y = "popper" === i ? dY : dK,
                q = Y === dY ? {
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
            return (0, nk.jsx)(dW, {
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
                children: (0, nk.jsx)(rJ, {
                    as: dX,
                    allowPinchZoom: !0,
                    children: (0, nk.jsx)(ro.FocusScope, {
                        asChild: !0,
                        trapped: y.open,
                        onMountAutoFocus: function(e) {
                            e.preventDefault()
                        },
                        onUnmountAutoFocus: n2(o, function(e) {
                            var t;
                            null == (t = y.trigger) || t.focus({
                                preventScroll: !0
                            }), e.preventDefault()
                        }),
                        children: (0, nk.jsx)(ri.DismissableLayer, {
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
                            children: (0, nk.jsx)(Y, eU(eO({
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
                                ref: P,
                                style: eO({
                                    display: "flex",
                                    flexDirection: "column",
                                    outline: "none"
                                }, E.style),
                                onKeyDown: n2(E.onKeyDown, function(e) {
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
    dz.displayName = "SelectContentImpl";
    var dK = ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.onPlaced,
            i = nz(e, ["__scopeSelect", "onPlaced"]),
            o = dR(dH, n),
            a = dV(dH, n),
            u = eC(ee.useState(null), 2),
            l = u[0],
            s = u[1],
            c = eC(ee.useState(null), 2),
            d = c[0],
            f = c[1],
            h = n4(t, function(e) {
                return f(e)
            }),
            p = dA(n),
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
                            h = dp(u, [10, Math.max(10, window.innerWidth - 10 - f)]);
                        l.style.minWidth = c + "px", l.style.left = h + "px"
                    } else {
                        var v = t.right - i.right,
                            b = window.innerWidth - n.right - v,
                            x = window.innerWidth - e.right - b,
                            _ = e.width + x,
                            A = Math.max(_, t.width),
                            C = dp(b, [10, Math.max(10, window.innerWidth - 10 - A)]);
                        l.style.minWidth = _ + "px", l.style.right = C + "px"
                    }
                    var w = p(),
                        P = window.innerHeight - 20,
                        S = g.scrollHeight,
                        T = window.getComputedStyle(d),
                        R = parseInt(T.borderTopWidth, 10),
                        N = parseInt(T.paddingTop, 10),
                        I = parseInt(T.borderBottomWidth, 10),
                        D = R + N + S + parseInt(T.paddingBottom, 10) + I,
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
                        var j = Math.max(P - M, L + (H ? F : 0) + (d.clientHeight - g.offsetTop - g.offsetHeight) + I);
                        l.style.height = k + j + "px"
                    } else {
                        var G = w.length > 0 && E === w[0].ref.current;
                        l.style.top = "0px";
                        var W = Math.max(M, R + g.offsetTop + (G ? U : 0) + L);
                        l.style.height = W + (D - k) + "px", g.scrollTop = k - M + g.offsetTop
                    }
                    l.style.margin = "".concat(10, "px 0"), l.style.minHeight = B + "px", l.style.maxHeight = P + "px", null == r || r(), requestAnimationFrame(function() {
                        return m.current = !0
                    })
                }
            }, [p, o.trigger, o.valueNode, l, d, g, E, y, o.dir, r]);
        n9(function() {
            return x()
        }, [x]);
        var _ = eC(ee.useState(), 2),
            A = _[0],
            C = _[1];
        n9(function() {
            d && C(window.getComputedStyle(d).zIndex)
        }, [d]);
        var w = ee.useCallback(function(e) {
            e && !0 === v.current && (x(), null == b || b(), v.current = !1)
        }, [x, b]);
        return (0, nk.jsx)(dZ, {
            scope: n,
            contentWrapper: l,
            shouldExpandOnScrollRef: m,
            onScrollButtonChange: w,
            children: (0, nk.jsx)("div", {
                ref: s,
                style: {
                    display: "flex",
                    flexDirection: "column",
                    position: "fixed",
                    zIndex: A
                },
                children: (0, nk.jsx)(rs.div, eU(eO({}, i), {
                    ref: h,
                    style: eO({
                        boxSizing: "border-box",
                        maxHeight: "100%"
                    }, i.style)
                }))
            })
        })
    });
    dK.displayName = "SelectItemAlignedPosition";
    var dY = ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.align,
            i = e.collisionPadding,
            o = nz(e, ["__scopeSelect", "align", "collisionPadding"]),
            a = dP(n);
        return (0, nk.jsx)(sb, eU(eO({}, a, o), {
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
    dY.displayName = "SelectPopperPosition";
    var dq = eC(dw(dH, {}), 2),
        dZ = dq[0],
        dQ = dq[1],
        dJ = "SelectViewport",
        d$ = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.nonce,
                i = nz(e, ["__scopeSelect", "nonce"]),
                o = dV(dJ, n),
                a = dQ(dJ, n),
                u = n4(t, o.onViewportChange),
                l = ee.useRef(0);
            return (0, nk.jsxs)(nk.Fragment, {
                children: [(0, nk.jsx)("style", {
                    dangerouslySetInnerHTML: {
                        __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                    },
                    nonce: r
                }), (0, nk.jsx)(d_.Slot, {
                    scope: n,
                    children: (0, nk.jsx)(rs.div, eU(eO({
                        "data-radix-select-viewport": "",
                        role: "presentation"
                    }, i), {
                        ref: u,
                        style: eO({
                            position: "relative",
                            flex: 1,
                            overflow: "hidden auto"
                        }, i.style),
                        onScroll: n2(i.onScroll, function(e) {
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
    d$.displayName = dJ;
    var d0 = "SelectGroup",
        d1 = eC(dw(d0), 2),
        d2 = d1[0],
        d3 = d1[1];
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nz(e, ["__scopeSelect"]),
            i = rt();
        return (0, nk.jsx)(d2, {
            scope: n,
            id: i,
            children: (0, nk.jsx)(rs.div, eU(eO({
                role: "group",
                "aria-labelledby": i
            }, r), {
                ref: t
            }))
        })
    }).displayName = d0;
    var d5 = "SelectLabel";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nz(e, ["__scopeSelect"]),
            i = d3(d5, n);
        return (0, nk.jsx)(rs.div, eU(eO({
            id: i.id
        }, r), {
            ref: t
        }))
    }).displayName = d5;
    var d4 = "SelectItem",
        d6 = eC(dw(d4), 2),
        d8 = d6[0],
        d9 = d6[1],
        d7 = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = e.value,
                i = e.disabled,
                o = void 0 !== i && i,
                a = e.textValue,
                u = nz(e, ["__scopeSelect", "value", "disabled", "textValue"]),
                l = dR(d4, n),
                s = dV(d4, n),
                c = l.value === r,
                d = eC(ee.useState(null != a ? a : ""), 2),
                f = d[0],
                h = d[1],
                p = eC(ee.useState(!1), 2),
                m = p[0],
                v = p[1],
                g = n4(t, function(e) {
                    var t;
                    return null == (t = s.itemRefCallback) ? void 0 : t.call(s, e, r, o)
                }),
                E = rt(),
                y = ee.useRef("touch"),
                b = function() {
                    o || (l.onValueChange(r), l.onOpenChange(!1))
                };
            if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
            return (0, nk.jsx)(d8, {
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
                children: (0, nk.jsx)(d_.ItemSlot, {
                    scope: n,
                    value: r,
                    disabled: o,
                    textValue: f,
                    children: (0, nk.jsx)(rs.div, eU(eO({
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
                        onFocus: n2(u.onFocus, function() {
                            return v(!0)
                        }),
                        onBlur: n2(u.onBlur, function() {
                            return v(!1)
                        }),
                        onClick: n2(u.onClick, function() {
                            "mouse" !== y.current && b()
                        }),
                        onPointerUp: n2(u.onPointerUp, function() {
                            "mouse" === y.current && b()
                        }),
                        onPointerDown: n2(u.onPointerDown, function(e) {
                            y.current = e.pointerType
                        }),
                        onPointerMove: n2(u.onPointerMove, function(e) {
                            if (y.current = e.pointerType, o) {
                                var t;
                                null == (t = s.onItemLeave) || t.call(s)
                            } else "mouse" === y.current && e.currentTarget.focus({
                                preventScroll: !0
                            })
                        }),
                        onPointerLeave: n2(u.onPointerLeave, function(e) {
                            if (e.currentTarget === document.activeElement) {
                                var t;
                                null == (t = s.onItemLeave) || t.call(s)
                            }
                        }),
                        onKeyDown: n2(u.onKeyDown, function(e) {
                            var t;
                            ((null == (t = s.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (dy.includes(e.key) && b(), " " === e.key && e.preventDefault())
                        })
                    }))
                })
            })
        });
    d7.displayName = d4;
    var fe = "SelectItemText",
        ft = ee.forwardRef(function(e, t) {
            var n = e.__scopeSelect,
                r = (e.className, e.style, nz(e, ["__scopeSelect", "className", "style"])),
                i = dR(fe, n),
                o = dV(fe, n),
                a = d9(fe, n),
                u = dD(fe, n),
                l = eC(ee.useState(null), 2),
                s = l[0],
                c = l[1],
                d = n4(t, function(e) {
                    return c(e)
                }, a.onItemTextChange, function(e) {
                    var t;
                    return null == (t = o.itemTextRefCallback) ? void 0 : t.call(o, e, a.value, a.disabled)
                }),
                f = null == s ? void 0 : s.textContent,
                h = ee.useMemo(function() {
                    return (0, nk.jsx)("option", {
                        value: a.value,
                        disabled: a.disabled,
                        children: f
                    }, a.value)
                }, [a.disabled, a.value, f]),
                p = u.onNativeOptionAdd,
                m = u.onNativeOptionRemove;
            return n9(function() {
                return p(h),
                    function() {
                        return m(h)
                    }
            }, [p, m, h]), (0, nk.jsxs)(nk.Fragment, {
                children: [(0, nk.jsx)(rs.span, eU(eO({
                    id: a.textId
                }, r), {
                    ref: d
                })), a.isSelected && i.valueNode && !i.valueNodeHasChildren ? en.createPortal(r.children, i.valueNode) : null]
            })
        });
    ft.displayName = fe;
    var fn = "SelectItemIndicator";
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nz(e, ["__scopeSelect"]);
        return d9(fn, n).isSelected ? (0, nk.jsx)(rs.span, eU(eO({
            "aria-hidden": !0
        }, r), {
            ref: t
        })) : null
    }).displayName = fn;
    var fr = "SelectScrollUpButton";
    ee.forwardRef(function(e, t) {
        var n = dV(fr, e.__scopeSelect),
            r = dQ(fr, e.__scopeSelect),
            i = eC(ee.useState(!1), 2),
            o = i[0],
            a = i[1],
            u = n4(t, r.onScrollButtonChange);
        return n9(function() {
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
        }, [n.viewport, n.isPositioned]), o ? (0, nk.jsx)(fo, eU(eO({}, e), {
            ref: u,
            onAutoScroll: function() {
                var e = n.viewport,
                    t = n.selectedItem;
                e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
            }
        })) : null
    }).displayName = fr;
    var fi = "SelectScrollDownButton";
    ee.forwardRef(function(e, t) {
        var n = dV(fi, e.__scopeSelect),
            r = dQ(fi, e.__scopeSelect),
            i = eC(ee.useState(!1), 2),
            o = i[0],
            a = i[1],
            u = n4(t, r.onScrollButtonChange);
        return n9(function() {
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
        }, [n.viewport, n.isPositioned]), o ? (0, nk.jsx)(fo, eU(eO({}, e), {
            ref: u,
            onAutoScroll: function() {
                var e = n.viewport,
                    t = n.selectedItem;
                e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
            }
        })) : null
    }).displayName = fi;
    var fo = ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = e.onAutoScroll,
            i = nz(e, ["__scopeSelect", "onAutoScroll"]),
            o = dV("SelectScrollButton", n),
            a = ee.useRef(null),
            u = dA(n),
            l = ee.useCallback(function() {
                null !== a.current && (window.clearInterval(a.current), a.current = null)
            }, []);
        return ee.useEffect(function() {
            return function() {
                return l()
            }
        }, [l]), n9(function() {
            var e, t = u().find(function(e) {
                return e.ref.current === document.activeElement
            });
            null == t || null == (e = t.ref.current) || e.scrollIntoView({
                block: "nearest"
            })
        }, [u]), (0, nk.jsx)(rs.div, eU(eO({
            "aria-hidden": !0
        }, i), {
            ref: t,
            style: eO({
                flexShrink: 0
            }, i.style),
            onPointerDown: n2(i.onPointerDown, function() {
                null === a.current && (a.current = window.setInterval(r, 50))
            }),
            onPointerMove: n2(i.onPointerMove, function() {
                var e;
                null == (e = o.onItemLeave) || e.call(o), null === a.current && (a.current = window.setInterval(r, 50))
            }),
            onPointerLeave: n2(i.onPointerLeave, function() {
                l()
            })
        }))
    });
    ee.forwardRef(function(e, t) {
        e.__scopeSelect;
        var n = nz(e, ["__scopeSelect"]);
        return (0, nk.jsx)(rs.div, eU(eO({
            "aria-hidden": !0
        }, n), {
            ref: t
        }))
    }).displayName = "SelectSeparator";
    var fa = "SelectArrow";

    function fu(e) {
        return "" === e || void 0 === e
    }
    ee.forwardRef(function(e, t) {
        var n = e.__scopeSelect,
            r = nz(e, ["__scopeSelect"]),
            i = dP(n),
            o = dR(fa, n),
            a = dV(fa, n);
        return o.open && "popper" === a.position ? (0, nk.jsx)(sA, eU(eO({}, i, r), {
            ref: t
        })) : null
    }).displayName = fa;
    var fl = ee.forwardRef(function(e, t) {
        var n = e.value,
            r = nz(e, ["value"]),
            i = ee.useRef(null),
            o = n4(t, i),
            a = aX(n);
        return ee.useEffect(function() {
            var e = i.current,
                t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
            if (a !== n && t) {
                var r = new Event("change", {
                    bubbles: !0
                });
                t.call(e, n), e.dispatchEvent(r)
            }
        }, [a, n]), (0, nk.jsx)(dg, {
            asChild: !0,
            children: (0, nk.jsx)("select", eU(eO({}, r), {
                ref: o,
                defaultValue: n
            }))
        })
    });

    function fs(e) {
        var t = rn(e),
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

    function fc(e, t, n) {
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
    fl.displayName = "BubbleSelect";
    var fd = (0, ee.createContext)(null),
        ff = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        fh = {
            XSmall: "padding-x-medium",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-large"
        },
        fp = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        fm = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        fv = {
            XSmall: "gap-xsmall",
            Small: "gap-small",
            Medium: "gap-small",
            Large: "gap-small"
        },
        fg = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        fE = {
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
            E = aH(),
            y = (0, ee.useMemo)(function() {
                return {
                    size: u
                }
            }, [u]),
            b = n ? et().createElement("span", {
                id: E,
                className: nK(fp[u], "content-emphasis")
            }, n) : null;
        return et().createElement(fd.Provider, {
            value: y
        }, et().createElement("div", {
            className: nK("flex flex-col", f && ["opacity-[0.5]", "pointer-events-none"], fv[u], a)
        }, b && (r ? et().createElement("div", {
            className: "flex items-center gap-xsmall"
        }, b, et().createElement(dd, r)) : b), et().createElement(dB, {
            value: c,
            disabled: f,
            onValueChange: m,
            onOpenChange: v
        }, et().createElement(dU, {
            className: nK("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", df[s], dh[s], fg[u], fE[u], fh[u], fm[u], h ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", void 0 === c ? "content-muted" : "content-default"),
            ref: t,
            "aria-labelledby": n ? E : i,
            "aria-label": o
        }, et().createElement(nq, null), et().createElement("div", {
            className: "grow-1 text-truncate-split text-align-x-left"
        }, et().createElement(dM, {
            placeholder: d
        })), et().createElement(dL, {
            className: nK(ff[u], "icon icon-regular-chevron-large-down content-default")
        })), et().createElement(dk, null, et().createElement(dj, {
            position: "popper",
            className: "padding-y-small foundation-web-portal-zindex",
            style: {
                maxHeight: "var(--radix-select-content-available-height)"
            }
        }, g))), p && et().createElement("span", {
            className: nK("text-caption-small", {
                "content-system-alert": h,
                "content-default": !h
            })
        }, p)))
    }).displayName = "Dropdown";
    on(Map);
    var fy = "rovingFocusGroup.onEntryFocus",
        fb = {
            bubbles: !1,
            cancelable: !0
        },
        fx = "RovingFocusGroup",
        f_ = eC((I = (N = eC(n6(R = fx + "CollectionProvider"), 2))[0], D = N[1], O = (B = eC(I(R, {
            collectionRef: {
                current: null
            },
            itemMap: new Map
        }), 2))[0], U = B[1], (F = function(e) {
            var t = e.scope,
                n = e.children,
                r = et().useRef(null),
                i = et().useRef(new Map).current;
            return (0, nk.jsx)(O, {
                scope: t,
                itemMap: i,
                collectionRef: r,
                children: n
            })
        }).displayName = R, L = iI(M = fx + "CollectionSlot"), (k = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = n4(t, U(M, n).collectionRef);
            return (0, nk.jsx)(L, {
                ref: i,
                children: r
            })
        })).displayName = M, j = "data-radix-collection-item", G = iI(H = fx + "CollectionItemSlot"), (W = et().forwardRef(function(e, t) {
            var n = e.scope,
                r = e.children,
                i = nz(e, ["scope", "children"]),
                o = et().useRef(null),
                a = n4(t, o),
                u = U(H, n);
            return et().useEffect(function() {
                return u.itemMap.set(o, eO({
                        ref: o
                    }, i)),
                    function() {
                        u.itemMap.delete(o)
                    }
            }), (0, nk.jsx)(G, eU(eO({}, ep({}, j, "")), {
                ref: a,
                children: r
            }))
        })).displayName = H, [{
            Provider: F,
            Slot: k,
            ItemSlot: W
        }, function(e) {
            var t = U(fx + "CollectionConsumer", e);
            return et().useCallback(function() {
                var e = t.collectionRef.current;
                if (!e) return [];
                var n = Array.from(e.querySelectorAll("[".concat(j, "]")));
                return Array.from(t.itemMap.values()).sort(function(e, t) {
                    return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                })
            }, [t.collectionRef, t.itemMap])
        }, D]), 3),
        fA = f_[0],
        fC = f_[1],
        fw = eC(n6(fx, [f_[2]]), 2),
        fP = fw[0];
    fw[1];
    var fS = eC(fP(fx), 2),
        fT = fS[0],
        fR = fS[1],
        fN = ee.forwardRef(function(e, t) {
            return (0, nk.jsx)(fA.Provider, {
                scope: e.__scopeRovingFocusGroup,
                children: (0, nk.jsx)(fA.Slot, {
                    scope: e.__scopeRovingFocusGroup,
                    children: (0, nk.jsx)(fI, eU(eO({}, e), {
                        ref: t
                    }))
                })
            })
        });
    fN.displayName = fx;
    var fI = ee.forwardRef(function(e, t) {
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
                f = nz(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                h = ee.useRef(null),
                p = n4(t, h),
                m = dv(o),
                v = eC(aV({
                    prop: a,
                    defaultProp: null != u ? u : null,
                    onChange: l,
                    caller: fx
                }), 2),
                g = v[0],
                E = v[1],
                y = eC(ee.useState(!1), 2),
                b = y[0],
                x = y[1],
                _ = rn(s),
                A = fC(n),
                C = ee.useRef(!1),
                w = eC(ee.useState(0), 2),
                P = w[0],
                S = w[1];
            return ee.useEffect(function() {
                var e = h.current;
                if (e) return e.addEventListener(fy, _),
                    function() {
                        return e.removeEventListener(fy, _)
                    }
            }, [_]), (0, nk.jsx)(fT, {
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
                    return S(function(e) {
                        return e + 1
                    })
                }, []),
                onFocusableItemRemove: ee.useCallback(function() {
                    return S(function(e) {
                        return e - 1
                    })
                }, []),
                children: (0, nk.jsx)(iO.div, eU(eO({
                    tabIndex: b || 0 === P ? -1 : 0,
                    "data-orientation": r
                }, f), {
                    ref: p,
                    style: eO({
                        outline: "none"
                    }, e.style),
                    onMouseDown: aG(e.onMouseDown, function() {
                        C.current = !0
                    }),
                    onFocus: aG(e.onFocus, function(e) {
                        var t = !C.current;
                        if (e.target === e.currentTarget && t && !b) {
                            var n = new CustomEvent(fy, fb);
                            if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                var r = A().filter(function(e) {
                                    return e.focusable
                                });
                                fU([r.find(function(e) {
                                    return e.active
                                }), r.find(function(e) {
                                    return e.id === g
                                })].concat(eP(r)).filter(Boolean).map(function(e) {
                                    return e.ref.current
                                }), d)
                            }
                        }
                        C.current = !1
                    }),
                    onBlur: aG(e.onBlur, function() {
                        return x(!1)
                    })
                }))
            })
        }),
        fD = "RovingFocusGroupItem",
        fB = ee.forwardRef(function(e, t) {
            var n = e.__scopeRovingFocusGroup,
                r = e.focusable,
                i = void 0 === r || r,
                o = e.active,
                a = e.tabStopId,
                u = e.children,
                l = nz(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                s = rt(),
                c = a || s,
                d = fR(fD, n),
                f = d.currentTabStopId === c,
                h = fC(n),
                p = d.onFocusableItemAdd,
                m = d.onFocusableItemRemove,
                v = d.currentTabStopId;
            return ee.useEffect(function() {
                if (i) return p(),
                    function() {
                        return m()
                    }
            }, [i, p, m]), (0, nk.jsx)(fA.ItemSlot, {
                scope: n,
                id: c,
                focusable: i,
                active: void 0 !== o && o,
                children: (0, nk.jsx)(iO.span, eU(eO({
                    tabIndex: f ? 0 : -1,
                    "data-orientation": d.orientation
                }, l), {
                    ref: t,
                    onMouseDown: aG(e.onMouseDown, function(e) {
                        i ? d.onItemFocus(c) : e.preventDefault()
                    }),
                    onFocus: aG(e.onFocus, function() {
                        return d.onItemFocus(c)
                    }),
                    onKeyDown: aG(e.onKeyDown, function(e) {
                        if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                        if (e.target === e.currentTarget) {
                            var t = function(e, t, n) {
                                var r, i = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(i)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(i))) return fO[i]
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
                                    return fU(n)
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
    fB.displayName = fD;
    var fO = {
        ArrowLeft: "prev",
        ArrowUp: "prev",
        ArrowRight: "next",
        ArrowDown: "next",
        PageUp: "first",
        Home: "first",
        PageDown: "last",
        End: "last"
    };

    function fU(e) {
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
    var fF = {
            XSmall: "radius-medium",
            Small: "radius-large",
            Medium: "radius-large",
            Large: "radius-large"
        },
        fM = {
            XSmall: "padding-x-medium",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-large"
        },
        fL = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-small",
            Medium: "padding-y-small",
            Large: "padding-y-medium"
        },
        fk = {
            XSmall: "gap-x-medium",
            Small: "gap-x-medium",
            Medium: "gap-x-medium",
            Large: "gap-x-large"
        },
        fH = {
            XSmall: "gap-y-xxsmall",
            Small: "gap-y-xxsmall",
            Medium: "gap-y-xsmall",
            Large: "gap-y-xsmall"
        },
        fj = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        fG = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        fW = (0, ee.createContext)(null),
        fV = function() {
            var e = (0, ee.useContext)(fW);
            if (!e) throw Error("Menu components must be used within a Menu");
            return e
        },
        fX = function(e) {
            var t, n = e.children,
                r = e.className,
                i = e.size,
                o = (0, ee.useContext)(fd),
                a = o ? "dropdown" : "standalone",
                u = null != (t = null != i ? i : null == o ? void 0 : o.size) ? t : "Medium",
                l = (0, ee.useMemo)(function() {
                    return {
                        size: u,
                        mode: a
                    }
                }, [u, a]),
                s = nK("foundation-web-menu bg-surface-100 stroke-standard stroke-default shadow-transient-high", fF[u], r),
                c = "standalone" === a ? et().createElement(fN, {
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
            return et().createElement(fW.Provider, {
                value: l
            }, "dropdown" === a ? et().createElement(d$, {
                asChild: !0,
                style: {
                    width: "var(--radix-popper-anchor-width)"
                }
            }, c) : c)
        },
        fz = function(e) {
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
                f = nz(e, ["value", "leading", "title", "description", "trailing", "disabled", "className", "onSelect", "asChild", "children"]),
                h = fV(),
                p = h.size,
                m = h.mode,
                v = nK(nY, "foundation-web-menu-item flex items-center content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full", fj[p], fM[p], fL[p], fk[p], fG[p], u && "opacity-[0.5]", u && "pointer-events-none", l),
                g = et().createElement("span", {
                    className: "foundation-web-menu-item-title text-no-wrap text-truncate-split content-emphasis"
                }, i);
            switch (m) {
                case "dropdown":
                    g = et().createElement(ft, {
                        asChild: !0
                    }, g);
                    break;
                case "standalone":
                    break;
                default:
                    console.error("Invalid menu mode:", m)
            }
            var E = et().createElement(et().Fragment, null, !u && et().createElement(nq, null), r, et().createElement("div", {
                className: nK("grow-1 text-truncate-split flex flex-col", fH[p])
            }, g, o && et().createElement("div", {
                className: "foundation-web-menu-item-description content-muted"
            }, o)), a);
            if (c) {
                f.as;
                var y = nz(f, ["as"]),
                    b = et().Children.only(d),
                    x = void 0 === i && b.props.children;
                t = et().createElement(iJ, eU(eO({}, y), {
                    role: "standalone" === m ? "menuitem" : void 0,
                    "aria-disabled": u || void 0,
                    className: v,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: u ? void 0 : s
                }), x ? et().cloneElement(b, {}, et().createElement(et().Fragment, null, !u && et().createElement(nq, null), b.props.children)) : et().cloneElement(b, {}, E))
            } else if ("a" === f.as) {
                f.as;
                var _ = f.href,
                    A = nz(f, ["as", "href"]);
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
                var C = nz(f, ["as"]);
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
            return "dropdown" === m ? et().createElement(d7, {
                value: n,
                disabled: u,
                asChild: !0
            }, t) : et().createElement(fB, {
                asChild: !0,
                focusable: !0,
                tabStopId: n
            }, t)
        },
        fK = window.Roblox["core-scripts"].guac,
        fY = null;

    function fq() {
        return fY || (fY = (0, fK.callBehaviour)("app-policy").catch(function() {
            return null
        })), fY
    }
    var fZ = [t5, "Product", "Private Server", t6, "Place"],
        fQ = function(e) {
            var t = e.translate,
                n = e.assetType,
                r = fZ.includes(n),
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
                                        return [4, fq()];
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
            return (0, nk.jsxs)(sJ, {
                children: [(0, nk.jsx)(s$, {
                    asChild: !0,
                    children: (0, nk.jsx)(s7, {
                        className: "bg-none shrink-0",
                        icon: "icon-regular-three-dots-horizontal",
                        ariaLabel: u,
                        variant: "Utility",
                        size: "Small"
                    })
                }), (0, nk.jsx)(s0, {
                    side: "bottom",
                    align: "end",
                    ariaLabel: u,
                    children: (0, nk.jsx)(fX, {
                        size: "Medium",
                        children: (0, nk.jsx)(fz, {
                            value: "personalized-recommendations",
                            as: "a",
                            href: "/my/account#!/personalized-recommendations",
                            title: u,
                            leading: (0, nk.jsx)(nJ, {
                                name: "icon-regular-gear"
                            })
                        })
                    })
                })]
            })
        },
        fJ = function(e) {
            var t = e.robuxAmount,
                n = e.price;
            return (0, nk.jsx)("div", {
                className: "rounded-xxlarge radius-medium border padding-medium",
                style: {
                    borderColor: "var(--content-action-standard)"
                },
                children: (0, nk.jsxs)("div", {
                    className: "flex flex-row items-center justify-between gap-medium",
                    children: [(0, nk.jsxs)("div", {
                        className: "flex flex-row items-center",
                        children: [(0, nk.jsx)("span", {
                            className: "icon-robux-16x16"
                        }), (0, nk.jsx)("span", {
                            className: "text-heading-small margin-left-xsmall",
                            children: (0, nU.formatNumber)(t)
                        })]
                    }), (0, nk.jsx)("div", {
                        className: "text-label-large",
                        children: n
                    })]
                })
            })
        },
        f$ = function(e, t) {
            (0, ee.useEffect)(function() {
                t && aO("".concat("RenderTracking", "-").concat("Purchase", "-").concat(e))
            }, [t])
        },
        f0 = function(e) {
            var t, n, r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x, _, A, C, w, P, S, T, R, N, I, D, B, O, U, F, M, L = e.translate,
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
                }, [E]), _ = (x = eC((0, ee.useState)(), 2))[0], A = x[1], w = (C = eC((0, ee.useState)(void 0), 2))[0], P = C[1], T = (S = eC((0, ee.useState)(), 2))[0], R = S[1], I = (N = eC((0, ee.useState)(!1), 2))[0], D = N[1], B = (0, ee.useRef)(0), O = (0, ee.useRef)(m), (0, ee.useEffect)(function() {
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
                                                    return r.trys.push([1, 3, , 4]), [4, nC.post(e, m)];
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
                                    })) ? n : null == (a = d.items) ? void 0 : a[0]) ? void 0 : f.priceInRobux) != null && A(f.priceInRobux), P(null != (r = null == f ? void 0 : f.discountInformation) ? r : null), R((null == (u = d.savingsSummary) ? void 0 : u.trim()) || void 0), null == (s = O.current) || s.call(O, null != (i = null == f ? void 0 : f.priceInRobux) ? i : void 0), y(null != (E = null == (g = d.availableOffers) ? void 0 : g.reduce(function(e, t) {
                                        var n = null == (i = t.localizedDescription) ? void 0 : i.trim();
                                        if (t.offerId && n) {
                                            var r, i, o, a, u = (null == (a = t.expirationTimeUtc) ? void 0 : a.trim()) || void 0;
                                            e.push(eO({
                                                offerId: t.offerId,
                                                localizedText: (r = uz(u)) ? function(e, t) {
                                                    if (!(null == t ? void 0 : t.trim())) return e.trim();
                                                    var n, r, i = uX.exec(e),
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
                        B.current += 1, A(void 0), P(void 0), R(void 0), y([]), D(!1);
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
            f$("UnifiedRobuxUpsellModal", Y);
            var eP = null != J ? J : L(t9),
                eS = L("Action.Buy"),
                eT = (t = L, r = (n = eC((0, ee.useState)(!1), 2))[0], i = n[1], (0, ee.useEffect)(function() {
                    var e;
                    (e = eH.EnvironmentUrls.apiGatewayUrl, {
                        getDmccaLegalTextFeature: function() {
                            return nC.get({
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
                }, []), o = (0, nT.getUrlWithLocale)(tJ, eI().replace("-", "_").toLowerCase()) + (r ? "#robux-and-premium-membership" : ""), uP(t, "Message.TermsOfUse", [{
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
            return (0, nk.jsx)(iG, {
                open: Y,
                onOpenChange: function(e) {
                    !e && V && V()
                },
                isModal: !0,
                size: "Large",
                type: "Default",
                closeLabel: L("Action.Close") || "Close",
                hasCloseAffordance: !0,
                children: (0, nk.jsxs)(iW, {
                    className: "relative width-full",
                    children: [(0, nk.jsxs)(iV, {
                        className: "gap-large flex flex-col",
                        children: [(0, nk.jsx)("div", {
                            className: "margin-bottom-xsmall",
                            children: (0, nk.jsx)(us, {
                                translate: L,
                                titleText: eP,
                                currentRobuxBalance: z
                            })
                        }), (0, nk.jsxs)("div", {
                            className: "flex flex-row items-start gap-small",
                            children: [(0, nk.jsx)("div", {
                                className: "min-w-0 grow-1",
                                children: (0, nk.jsx)(uh, {
                                    translate: L,
                                    thumbnail: H,
                                    assetName: j,
                                    expectedPrice: ex,
                                    priceSuffix: Q,
                                    discountInformation: e_
                                })
                            }), (0, nk.jsx)(fQ, {
                                translate: L,
                                assetType: G
                            })]
                        }), eh.map(function(e) {
                            var t = "upsell-offer-label-".concat(e.offerId),
                                n = "upsell-offer-expiration-".concat(e.offerId);
                            return (0, nk.jsxs)("label", {
                                htmlFor: "upsell-offer-checkbox-".concat(e.offerId),
                                className: "flex flex-row items-start gap-x-small self-start cursor-pointer",
                                children: [(0, nk.jsx)(uo, {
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
                                }), (0, nk.jsxs)("span", {
                                    className: "flex flex-row items-center wrap gap-x-small gap-y-xsmall",
                                    children: [(0, nk.jsx)(uN, {
                                        id: t,
                                        text: e.localizedText,
                                        className: "text-body-medium content-default"
                                    }), (0, nk.jsx)(uK, {
                                        id: n,
                                        expirationTimeUtc: e.expirationTimeUtc,
                                        translate: L
                                    })]
                                })]
                            }, e.offerId)
                        }), eA && eA.savedAmount > 0 && (0, nk.jsx)(uD, {
                            translate: L,
                            normalizedDiscount: eA,
                            savingsSummary: eg
                        }), !ew && null != q && null != Z && (0, nk.jsx)(fJ, {
                            robuxAmount: q,
                            price: Z
                        })]
                    }), (0, nk.jsx)(iz, {
                        className: "gap-small flex flex-col mt-[40px]",
                        children: (0, nk.jsxs)("div", {
                            className: "flex flex-col items-center text-center width-full gap-medium",
                            children: [(0, nk.jsx)(i4, {
                                variant: "Emphasis",
                                className: "width-full shrink-0",
                                onClick: eR,
                                isDisabled: void 0 !== X && X || eE || ea,
                                "data-testid": "purchase-confirm-button",
                                children: eS
                            }), (0, nk.jsx)("div", {
                                className: "text-body-small",
                                children: eT
                            })]
                        })
                    })]
                })
            })
        },
        f1 = function(e) {
            var t = e.translate,
                n = nz(e, ["translate"]);
            return (0, nk.jsx)(ac, {
                translate: t,
                namespaces: aC,
                useTranslate: aw,
                render: function(e) {
                    return (0, nk.jsx)(f0, eU(eO({}, n), {
                        translate: e
                    }))
                }
            })
        },
        f2 = function(e) {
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
            return f$("UnifiedRobuxUpsellTooExpensiveModal", c), (0, nk.jsx)(iG, {
                open: c,
                onOpenChange: function(e) {
                    !e && a && a()
                },
                isModal: !0,
                size: "Large",
                type: "Default",
                closeLabel: t("Action.Close") || "Close",
                hasCloseAffordance: !0,
                children: (0, nk.jsxs)(iW, {
                    className: "relative width-full",
                    children: [(0, nk.jsxs)(iV, {
                        className: "gap-large flex flex-col",
                        children: [(0, nk.jsx)("div", {
                            className: "margin-bottom-xsmall",
                            children: (0, nk.jsx)(us, {
                                translate: t,
                                titleText: t(nn),
                                currentRobuxBalance: l
                            })
                        }), (0, nk.jsx)(uh, {
                            translate: t,
                            thumbnail: r,
                            assetName: i,
                            expectedPrice: n
                        })]
                    }), (0, nk.jsx)(iz, {
                        className: "gap-small flex flex-col mt-[40px]",
                        children: (0, nk.jsx)("div", {
                            className: "flex flex-row-reverse",
                            children: (0, nk.jsx)(i4, {
                                "aria-label": t(nn),
                                variant: "Emphasis",
                                className: " fill",
                                onClick: o,
                                isDisabled: void 0 !== u && u,
                                "data-testid": "purchase-confirm-button",
                                children: (0, nk.jsxs)("div", {
                                    className: "fill basis-0 inline-flex items-center gap-medium leading-none",
                                    children: [(0, nk.jsx)(nJ, {
                                        name: "icon-filled-arrow-up-right-from-square",
                                        className: "align-middle"
                                    }), t(t7)]
                                })
                            })
                        })
                    })]
                })
            })
        },
        f3 = function(e) {
            var t = e.translate,
                n = nz(e, ["translate"]);
            return (0, nk.jsx)(ac, {
                translate: t,
                namespaces: aC,
                useTranslate: aw,
                render: function(e) {
                    return (0, nk.jsx)(f2, eU(eO({}, n), {
                        translate: e
                    }))
                }
            })
        },
        f5 = function(e) {
            var t = nV(),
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
                var o = et().createElement(f3, {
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
                    var n = et().createElement(f1, {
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
        f4 = function() {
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
        f6 = window.Roblox["core-scripts"].eventStream;

    function f8(e) {
        eB.expireUpsellCookie(), window.location.href = (0, nS.getAbsoluteUrl)(e)
    }

    function f9() {
        return es(function() {
            var e;
            return em(this, function(t) {
                switch (t.label) {
                    case 0:
                        return e = {
                            url: "".concat(eH.EnvironmentUrls.apiGatewayUrl).concat("/vng-payments/v1/getVngShopUrl"),
                            withCredentials: !0
                        }, [4, nC.get(e)];
                    case 1:
                        return [2, t.sent().data.vngShopRedirectUrl]
                }
            })
        })()
    }

    function f7() {
        var e = (0, ek.getDeviceMeta)();
        (null == e ? void 0 : e.isDesktop) && e.isUniversalApp ? f9().then(function(e) {
            return window.open(e, "_self")
        }).catch(function() {
            return window.open(eH.EnvironmentUrls.vngGamesShopUrl, "_self")
        }) : f9().then(function(e) {
            return window.open(e, "_blank")
        }).catch(function() {
            return window.open(eH.EnvironmentUrls.vngGamesShopUrl, "_blank")
        })
    }

    function he(e, t, n, r) {
        var i = "<span>".concat(n.get("Message.PurchaseSucceededRobuxBalance", {
                userRobuxBalance: nF(t)
            }), "</span>"),
            o = "<div class='item-content'>\n        <div class='item-card-container item-preview'>\n          <div class='item-card-thumb'>\n            <img alt='item preview' src='".concat(e.itemThumbnailUrl, "'/>\n          </div>\n        </div>\n        <div class='text-center'>\n          ").concat(n.get("Message.PurchaseSucceeded", {
                assetName: e.assetName
            }), "\n          ").concat(i, "\n        </div>\n      </div>"),
            a = e.assetType === t5 || e.assetType === t6,
            u = a ? n.get(no, {}) : n.get("Action.EquipMyAvatar", {});
        aR({
            titleText: n.get("Heading.PurchaseSucceeded", {}),
            bodyContent: o,
            declineText: n.get("Action.BackToShop", {}),
            acceptText: u,
            onAccept: function() {
                tZ.sendUserPurchaseFlowEvent({
                    triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: tZ.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: tZ.ENUM_VIEW_MESSAGE.OK,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), aF("AutoPurchaseSucceedEquipMyAvatar", e.assetType);
                var t, n = e.itemPath;
                return (nS.supportLocalizedUrls && (n = (0, nS.removeUrlLocale)(n)), a) ? n.startsWith(t0) ? f8("".concat(e.itemPath, "?#!/store")) : f8(e.itemPath) : void 0 !== (t = (0, nS.getAbsoluteUrl)("/my/avatar")) && "" !== t && (eB.expireUpsellCookie(), window.location.href = t), !1
            },
            onDecline: function() {
                return r.show(), tZ.sendUserPurchaseFlowEvent({
                    triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: tZ.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), aF("AutoPurchaseSucceedBackToShop", e.assetType), f8(e.itemPath), !1
            },
            onCancel: function() {
                return r.show(), tZ.sendUserPurchaseFlowEvent({
                    triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                    isMidPurchaseStep: !0,
                    viewName: tZ.ENUM_VIEW_NAME.SUCCESS,
                    purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                    viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL,
                    eventMetadata: {
                        item_type: e.assetType,
                        item_id: e.productId
                    },
                    isTerminalView: !0
                }), aF("AutoPurchaseSucceedClose", e.assetType), f8(e.itemPath), !1
            },
            allowHtmlContentInBody: !0,
            allowHtmlContentInFooter: !1,
            fieldValidationRequired: !0,
            showDecline: !a,
            dismissable: !1,
            xToCancel: !0
        })
    }

    function ht(e, t) {
        aR({
            titleText: t.get("Heading.ErrorOccured", {}),
            bodyContent: t.get("Message.PurchaseErrorOccured", {}),
            imageUrl: e.alertImageUrl,
            acceptText: t.get(no, {}),
            allowHtmlContentInBody: !0
        })
    }

    function hn(e, t, n) {
        var r, i = (null != (r = null == ea ? void 0 : ea.Roblox) ? r : {}).ItemPurchase;
        i ? i().openErrorView(e) : ht(t, n)
    }

    function hr(e, t, n, r) {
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
                            expectedPurchaserId: null == (u = nO()) ? void 0 : u.id,
                            expectedPurchaserType: "User",
                            idempotencyKey: eL()
                        }, (null == (l = t.offerIds) ? void 0 : l.length) ? {
                            offerIds: t.offerIds
                        } : {}), [4, nC.post(i, s)];
                    case 2:
                        if (500 === (c = g.sent().data).statusCode) return aF("AutoPurchaseErrorFromPurchaseApi", t.assetType), void 0 === c.showDivID && (c.showDivID = c.showDivId), void 0 === c.AssetID && (c.AssetID = c.assetId), n.hide(), hn(c, t, r), nL(), [2, Promise.resolve()];
                        if (t.isLibrary) {
                            var E, y, b, x;
                            E = c.assetId, b = aI.UrlSearchParams.parse(window.location.search, !1), d = {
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
                                userId: null == (y = nO()) ? void 0 : y.id,
                                searchId: x("SearchId")
                            }, (0, f6.sendEventWithTarget)("LibraryAssetAcquired", "Marketplace", d, f6.targetTypes.WWW)
                        }
                        return aF(nx, t.assetType), n.hide(), f = t.userBalance - t.expectedPrice, he(t, f, r, n), [2, Promise.resolve()];
                    case 3:
                        if (h = g.sent(), n.hide(), aF(n_, t.assetType), p = h, (void 0 === h ? "undefined" : e7(h)) !== "object" || !("responseText" in p.request)) return [2, Promise.reject(p.request)];
                        if ("Bad Request" === (m = p.request).responseText) ht(t, r);
                        else try {
                            v = JSON.parse(m.responseText || ""), hn(v, t, r), nL()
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

    function hi(e) {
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
                if (aF("AutoPurchaseStarted", e.assetType), null == (a = e.itemDetail) ? void 0 : a.subscriptionTargetKey) {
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
                                    return a.trys.push([1, 3, , 4]), [4, nC.post(t, {
                                        priceInRobux: e.expectedPrice,
                                        idempotencyKey: eL()
                                    })];
                                case 2:
                                    return a.sent(), aF(nx, e.assetType), n.hide(), i = e.userBalance - e.expectedPrice, he(e, i, r, n), [2, Promise.resolve()];
                                case 3:
                                    return o = a.sent(), n.hide(), aF(n_, e.assetType), ht(e, r), [2, Promise.reject(o)];
                                case 4:
                                    return [2]
                            }
                        })
                    })())]
                }
                return e.assetType === t5 ? [2, hr(u, e, n, r)] : s ? [2, hr(s, e, n, r)] : [2, hr(l, e, n, r)]
            })
        })()
    }
    var ho = function(e) {
        var t = e.thumbnailImageUrl;
        return (0, nk.jsxs)("div", {
            className: "item-preview",
            style: {
                overflow: "hidden",
                maxWidth: "100%"
            },
            children: [(0, nk.jsx)("div", {
                className: "item-card-thumb",
                children: (0, nk.jsx)("img", {
                    alt: "item preview",
                    src: null != t ? t : "",
                    style: {
                        width: "150px",
                        height: "150px",
                        objectFit: "cover",
                        borderRadius: "8px"
                    }
                })
            }), (0, nk.jsx)("div", {
                className: "item-info text-name"
            })]
        })
    };

    function ha(e, t, n, r, i) {
        var o = function(e, t) {
            var n, r, i, o, a = eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.exec(window.location.pathname);
            if (eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.lastIndex = 0, Array.isArray(a) && a.length > 0 && (o = eC(a, 1)[0]), !o || !e || Object.keys(e).length < 4) return "";
            var u = eL(),
                l = "".concat(e.expectedCurrency, ",").concat(e.expectedPrice, ",").concat(e.expectedSellerId, ",").concat(null != (n = e.userassetId) ? n : ""),
                s = e.productId || "";
            s += ",".concat(e.collectibleItemId || ""), s += ",".concat(e.collectibleItemInstanceId || ""), s += ",".concat(e.collectibleProductId || ""), s += ",".concat(e.subscriptionTargetKey || ""), s += ",".concat(encodeURIComponent(e.itemName || ""));
            var c = "".concat(u, ",").concat(o, ",").concat(null != (r = null == (i = nO()) ? void 0 : i.id) ? r : "", ",").concat(l, ",").concat(s),
                d = new Date;
            d.setHours(d.getHours() + 1);
            var f = [eB.constants.UPSELL_COOKIE_KEY, "=", encodeURIComponent(c), "; expires=".concat(d.toUTCString()), "; path=/", "; domain=.", eH.EnvironmentUrls.domain, ";"];
            document.cookie = f.join("");
            if (u && (null == t ? void 0 : t.length)) try {
                window.sessionStorage.setItem(nM(u), JSON.stringify(t))
            } catch (e) {}
            return u
        }(n && null != r ? eU(eO({}, n), {
            expectedPrice: String(r)
        }) : n, i);
        aF("UpsellContinued", null == n ? void 0 : n.assetType), tZ.sendUserPurchaseFlowEvent({
            triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
            purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
            viewMessage: tZ.ENUM_VIEW_MESSAGE.GO_TO_ROBUX_PURCHASE_PAGE
        }), window.location.href = (0, nS.getAbsoluteUrl)("".concat("/upgrades/paymentmethods", "?ap=").concat(e.roblox_product_id, "&UpsellUuid=").concat(o))
    }

    function hu(e, t, n, r) {
        var i = Date.now(),
            o = i - t;
        tZ.sendUserPurchaseFlowEvent({
            triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
            isMidPurchaseStep: !0,
            viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
            purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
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
    var hl = window.Roblox["core-scripts"].util.pageName;

    function hs(e, t) {
        try {
            (0, f6.sendEventWithTarget)("ItemPurchaseUpsellEvent", e, t, f6.targetTypes.WWW)
        } catch (e) {}
    }
    var hc = function(e) {
            var t = document.querySelector('.PurchaseButton[data-product-id="'.concat(e.productId, '"]')),
                n = null == t ? void 0 : t.closest(".store-card"),
                r = null == n ? void 0 : n.querySelector(".gear-passes-asset img");
            return r ? r.src : null
        },
        hd = function(e, t) {
            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : window.location.pathname;
            if (n.includes(t0)) {
                if (!t) throw Error("button data not exist");
                if (aF("UpsellFromGamesPage", t.assetType), "Subscription" === t.assetType) return e.imageurl;
                var r = hc(t);
                if (!r) throw aF("UpsellThumbnailProcessFailed", t.assetType), Error("thumbnail image url process failed");
                return r
            }
            return e.imageurl
        },
        hf = function() {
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
                                                        url: "".concat(eH.EnvironmentUrls.economyApi).concat("/v1/users/{userId}/currency".replace("{userId}", null != (e = null == (t = nO()) ? void 0 : t.id) ? e : "")),
                                                        withCredentials: !0,
                                                        retryable: !1,
                                                        noCache: !0
                                                    }, i.label = 1;
                                                case 1:
                                                    return i.trys.push([1, 3, , 4]), [4, nC.get(n)];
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
                                    return [4, hi(e, t, this.loadingOverlay, this.translationResource)];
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
                                    }, 1e3), this._state.retryRemainTimes -= 1) : (aF("AutoPurchaseFailedDueToStillLowBalance", null == e ? void 0 : e.assetType), this._processGenericErrorState(e))), [3, 6];
                                case 5:
                                    return o.sent(), aF(n_, null == e ? void 0 : e.assetType), this._processGenericErrorState(e), [3, 6];
                                case 6:
                                    return [2, Promise.resolve()]
                            }
                        })
                    }).call(r)
                }), ep(this, "_stopPeriodicChecking", function() {
                    r._state.timeoutHandle && (clearTimeout(r._state.timeoutHandle), r._state.timeoutHandle = null)
                }), ep(this, "_processGenericErrorState", function(e) {
                    r.loadingOverlay.hide(), ht(e, r.translationResource), nL()
                });
                var i = new(eg())(t ? eI() : void 0);
                this.intl = i, this.intlProvider = null != (n = null == t ? void 0 : t.intlProvider) ? n : new eE.TranslationResourceProvider(i), this.translationResource = this.intlProvider.getTranslationResource(t1), this.loadingOverlay = new f4
            }
            return eh(e, [{
                key: "startItemUpsellProcess",
                value: function(e, t, n) {
                    return es(function(e, t, n) {
                        var r, i, o, a, u, l, s, c, d, f, h, p, m, v, g, E, y, b, x = arguments;
                        return em(this, function(_) {
                            var A, C, w, P, S, T, R, N, I, D;
                            switch (_.label) {
                                case 0:
                                    if (r = x.length > 3 && void 0 !== x[3] ? x[3] : null == (A = document.getElementById(t$)) ? void 0 : A.dataset, i = x.length > 4 && void 0 !== x[4] && x[4], !(a = r) || t.isLimited || (null == t || null == (o = t.buyButtonElementDataset) ? void 0 : o.assetType) === "Product") return n(e), [2, Promise.reject(e)];
                                    if (u = eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.exec(window.location.pathname), eB.constants.UPSELL_TARGET_ITEM_URL_REGEX.lastIndex = 0, !Array.isArray(u)) return [3, 5];
                                    _.label = 1;
                                case 1:
                                    return _.trys.push([1, 4, , 5]), [4, es(function() {
                                        return em(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return e.trys.push([0, 2, , 3]), [4, (0, fK.callBehaviour)("vng-buy-robux")];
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
                                    if (_.sent()) return tZ.startRobuxUpsellFlow({
                                        assetType: null != (l = null == (s = t.buyButtonElementDataset) ? void 0 : s.assetType) ? l : "",
                                        isReseller: !!(null == (c = t.buyButtonElementDataset) ? void 0 : c.userassetId),
                                        itemId: null == (d = t.buyButtonElementDataset) ? void 0 : d.productId
                                    }), a.thumbnailImageUrl = hd(a, t.buyButtonElementDataset), C = a, w = this.translationResource, P = this.intlProvider, R = nF(t.expectedItemPrice), N = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(null != (S = C.thumbnailImageUrl) ? S : "", "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nP.escapeHtml)(t.assetName), "</div>\n          <div class='text-robux item-card-price'>").concat(R, "</div>\n        </div>\n      </div>"), aF(ng, null == (T = t.buyButtonElementDataset) ? void 0 : T.assetType), tZ.sendUserPurchaseFlowEvent({
                                        triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                        purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                    }), I = N + (w.get(nr, {}) || "<div class='modal-message-block text-center border-top'>Sorry, you don't have enough Robux to buy this item. Would you like to purchase a Robux package?</div>"), D = w.get("Message.InsufficientRobuxRedirectToExternalPartner", {}) || "<div class='text-footer modal-message-block text-center'> You will be taken to our partner’s page to complete the purchase.</div>", aR({
                                        titleText: w.get(nt, {}) || "Insufficient Robux",
                                        bodyContent: I,
                                        declineText: w.get(ne, {}),
                                        acceptText: w.get(t7, {}) || "Buy Robux",
                                        onAccept: function() {
                                            var e;
                                            return tZ.sendUserPurchaseFlowEvent({
                                                triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: tZ.ENUM_VIEW_MESSAGE.BUY_ROBUX
                                            }), (e = t.buyButtonElementDataset, es(function() {
                                                return em(this, function(t) {
                                                    try {
                                                        var n, r, i, o;
                                                        return tZ.sendUserPurchaseFlowEvent({
                                                            triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                            isMidPurchaseStep: !0,
                                                            viewName: tZ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                            purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN,
                                                            viewMessage: tZ.ENUM_VIEW_MESSAGE.EXTERNAL_LINK_MODAL
                                                        }), aF("ContinueBuyRobuxOnExternalSite", null == e ? void 0 : e.assetType), n = P.getTranslationResource(t3), r = P.getTranslationResource(t2), i = "<br /><br />", o = n.get(nr, {
                                                            lineBreak: i,
                                                            linebreak: i
                                                        }) || "This purchase must be completed on our partner’s website. You will be returned to Roblox after the purchase is completed.<br /><br /> Proceed to partner website for payment?", aR({
                                                            titleText: n.get("Heading.InsufficientRobuxLeaveRoblox", {}) || "Leaving Roblox",
                                                            bodyContent: "<div class='modal-message-block text-center'>".concat(o, "</div>"),
                                                            declineText: r.get(na, {}),
                                                            acceptText: r.get("Action.ContinueToPayment", {}) || "Continue to Payment",
                                                            onAccept: function() {
                                                                tZ.sendUserPurchaseFlowEvent({
                                                                    triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: tZ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: tZ.ENUM_VIEW_MESSAGE.CONTINUE_TO_VNG
                                                                }), aF("ConfirmLeaveRobloxModal", null == e ? void 0 : e.assetType), f7()
                                                            },
                                                            onDecline: function() {
                                                                tZ.sendUserPurchaseFlowEvent({
                                                                    triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: tZ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL
                                                                }), aF(nb, null == e ? void 0 : e.assetType)
                                                            },
                                                            onCancel: function() {
                                                                tZ.sendUserPurchaseFlowEvent({
                                                                    triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                                    isMidPurchaseStep: !0,
                                                                    viewName: tZ.ENUM_VIEW_NAME.LEAVE_ROBLOX_WARNING,
                                                                    purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                                    viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL
                                                                }), aF(nb, null == e ? void 0 : e.assetType)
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
                                                aF("LeaveRobloxFailedToShown", null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType), f7()
                                            }), !1
                                        },
                                        onDecline: function() {
                                            var e;
                                            tZ.sendUserPurchaseFlowEvent({
                                                triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL
                                            }), aF(nE, null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType)
                                        },
                                        onCancel: function() {
                                            var e;
                                            tZ.sendUserPurchaseFlowEvent({
                                                triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                                viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL
                                            }), aF(nE, null == (e = t.buyButtonElementDataset) ? void 0 : e.assetType)
                                        },
                                        allowHtmlContentInBody: !0,
                                        allowHtmlContentInFooter: !0,
                                        footerText: D,
                                        fieldValidationRequired: !0,
                                        xToCancel: !0
                                    }), [2, Promise.resolve()];
                                    return [4, nw(a, t)];
                                case 3:
                                    if (200 === (f = _.sent()).status) return tZ.startRobuxUpsellFlow({
                                        assetType: null != (h = null == (p = t.buyButtonElementDataset) ? void 0 : p.assetType) ? h : "",
                                        isReseller: !!(null == (m = t.buyButtonElementDataset) ? void 0 : m.userassetId),
                                        itemId: null == (v = t.buyButtonElementDataset) ? void 0 : v.productId
                                    }), a.thumbnailImageUrl = hd(a, t.buyButtonElementDataset), ! function(e, t, n, r, i, o, a) {
                                        var u, l, s = arguments.length > 7 && void 0 !== arguments[7] && arguments[7],
                                            c = nF(t.expectedItemPrice),
                                            d = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(null != (u = n.thumbnailImageUrl) ? u : "", "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nP.escapeHtml)(t.assetName), "</div>\n          <div class='text-robux item-card-price'>").concat(c, "</div>\n        </div>\n      </div>");
                                        aF(ng, null == (l = t.buyButtonElementDataset) ? void 0 : l.assetType), tZ.sendUserPurchaseFlowEvent({
                                                triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                                isMidPurchaseStep: !0,
                                                viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL,
                                                purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                            }),
                                            function(e, t, n, r, i, o, a, u) {
                                                var l = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                                                    s = Date.now(),
                                                    c = "<a class='text-link-secondary terms-of-use-link' target='_blank' href='".concat((0, nT.getUrlWithLocale)(tJ, o.getRobloxLocale()), "'>"),
                                                    d = nF(t.shortfallPrice, !1),
                                                    f = nF(i.robux_amount),
                                                    h = i.robux_amount_before_bonus ? nF(i.robux_amount_before_bonus, !1, !0) : "",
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
                                                    m = a.get(nn, {});

                                                function v() {
                                                    var e, t;
                                                    return hu(tZ.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n), aL(i, null != (e = null == (t = nO()) ? void 0 : t.isUnder13) && e, function() {
                                                        return ha(i, r, n.buyButtonElementDataset)
                                                    }, u, n.buyButtonElementDataset).catch(function() {
                                                        var e;
                                                        aF(nA, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType), ha(i, r, n.buyButtonElementDataset)
                                                    }), !1
                                                }

                                                function g() {
                                                    var e;
                                                    hu(tZ.ENUM_VIEW_MESSAGE.CANCEL, s, r, n), aF(nE, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType)
                                                }
                                                if (l) {
                                                    var E, y, b, x, _, A, C, w, P = (null == (x = n.buyButtonElementDataset) ? void 0 : x.assetType) === "Subscription",
                                                        S = P && n.thumbnail ? n.thumbnail : ho({
                                                            thumbnailImageUrl: null != (E = r.thumbnailImageUrl) ? E : ""
                                                        }),
                                                        T = null != (y = null == (_ = n.buyButtonElementDataset) ? void 0 : _.collectibleItemId) ? y : null,
                                                        R = null != (b = null == (A = n.buyButtonElementDataset) ? void 0 : A.rentalOptionDays) ? b : null,
                                                        N = Number(r.userBalanceRobux),
                                                        I = i,
                                                        D = 0;
                                                    w = f5({
                                                        variant: "standard",
                                                        expectedPrice: n.expectedItemPrice,
                                                        upsellProduct: i,
                                                        assetName: n.assetName,
                                                        assetType: (null == (C = n.buyButtonElementDataset) ? void 0 : C.assetType) || "",
                                                        thumbnail: S,
                                                        currentRobuxBalance: N,
                                                        onAccept: v,
                                                        onCancel: g,
                                                        priceSuffix: P ? n.priceSuffix : void 0,
                                                        title: P ? a.get("Action.BuyRobuxAndSubscription", {}) : void 0,
                                                        discountInformation: n.discountInformation,
                                                        collectibleItemId: T,
                                                        rentalOptionDays: R,
                                                        isLimited: n.isLimited,
                                                        onRefetchPackage: function(e) {
                                                            if (!Number.isFinite(N) || !(e <= N)) {
                                                                var t = D += 1;
                                                                null == w || w.setPackageLoading(!0), nw(r, n, e).then(function(e) {
                                                                    t === D && (200 === e.status && e.data ? (I = e.data, null == w || w.updatePackage(e.data, !1)) : null == w || w.setPackageLoading(!1))
                                                                }).catch(function() {
                                                                    t === D && (null == w || w.setPackageLoading(!1))
                                                                })
                                                            }
                                                        },
                                                        onAcceptOffers: function(e) {
                                                            var t, i, o = e.purchasePrice,
                                                                a = e.offerIds;
                                                            hu(tZ.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n);
                                                            var l = a.length ? a : void 0;
                                                            return aL(I, null != (t = null == (i = nO()) ? void 0 : i.isUnder13) && t, function() {
                                                                return ha(I, r, n.buyButtonElementDataset, o, l)
                                                            }, u, n.buyButtonElementDataset).catch(function() {
                                                                var e;
                                                                aF(nA, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType), ha(I, r, n.buyButtonElementDataset, o, l)
                                                            }), !1
                                                        },
                                                        onDirectPurchase: function(e) {
                                                            var t = e.purchasePrice,
                                                                i = e.offerIds;
                                                            hu(tZ.ENUM_VIEW_MESSAGE.BUY_ROBUX_AND_ITEM, s, r, n), (function(e) {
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
                                                                                }, (p = new f4).show(), p.updateMessage(a.get(ni, {})), [4, hi(h, null, p, a)];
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
                                                aR({
                                                    titleText: m,
                                                    bodyContent: p,
                                                    footerText: "",
                                                    declineText: a.get(ne, {}),
                                                    acceptText: a.get(t9, {}),
                                                    onAccept: v,
                                                    onDecline: function() {
                                                        var e;
                                                        hu(tZ.ENUM_VIEW_MESSAGE.CANCEL, s, r, n), aF(nE, null == (e = n.buyButtonElementDataset) ? void 0 : e.assetType)
                                                    },
                                                    onCancel: g,
                                                    allowHtmlContentInBody: !0,
                                                    allowHtmlContentInFooter: !1,
                                                    fieldValidationRequired: !0,
                                                    xToCancel: !0
                                                })
                                            }(d, e, t, n, r, i, o, a, s)
                                    }(e, t, a, f.data, this.intl, this.intlProvider.getTranslationResource(t1), this.intlProvider, i), [2, Promise.resolve()];
                                    return 204 === f.status ? aF("UpsellFailedDueToNoAvailablePackage", null == (g = t.buyButtonElementDataset) ? void 0 : g.assetType) : aF("UpsellFailedDueToFailedPackageRequest", null == (E = t.buyButtonElementDataset) ? void 0 : E.assetType), [3, 5];
                                case 4:
                                    return y = _.sent(), aF("UpsellFailed", null == (b = t.buyButtonElementDataset) ? void 0 : b.assetType), n(e), [2, Promise.reject(y)];
                                case 5:
                                    return n(e), [2, Promise.reject(e)]
                            }
                        })
                    }).apply(this, arguments)
                }
            }, {
                key: "showExceedLargestInsufficientRobuxModal",
                value: function(e, t, n) {
                    var r, i, o = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : null == (r = document.getElementById(t$)) ? void 0 : r.dataset,
                        a = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
                    if (aF("UpsellExceedLargestEntryPoint", null == t ? void 0 : t.assetType), !(null == o ? void 0 : o.imageurl)) {
                        aF("UpsellExceedLargestNoThumbnailImage", null == t ? void 0 : t.assetType), n();
                        return
                    }
                    try {
                        tZ.startRobuxUpsellFlow({
                                assetType: null != (i = null == t ? void 0 : t.assetType) ? i : "",
                                isReseller: !!(null == t ? void 0 : t.userassetId),
                                itemId: null == t ? void 0 : t.productId
                            }),
                            function(e, t, n, r) {
                                var i, o = arguments.length > 4 && void 0 !== arguments[4] && arguments[4],
                                    a = arguments.length > 5 ? arguments[5] : void 0,
                                    u = nF(e),
                                    l = parseInt(n.expectedPrice, 10),
                                    s = nF(l),
                                    c = window.location.pathname;
                                nS.supportLocalizedUrls && (c = (0, nS.removeUrlLocale)(c));
                                var d = t;
                                c.startsWith(t0) && (d = null != (i = hc(n)) ? i : d);
                                var f = "<div class='item-card-container item-preview'>\n        <div class='item-card-thumb'>\n          <img alt='item preview' src='".concat(d, "' />\n        </div>\n        <div class='item-info text-name'>\n        <div class='text-overflow item-card-name'>").concat((0, nP.escapeHtml)(n.itemName), "</div>\n          <div class='text-robux item-card-price'>").concat(s, "</div>\n        </div>\n      </div>") + r.get("Message.InsufficientRobuxExceedLargestPackage", {
                                    divTagStart: "<div class='modal-message-block text-center border-top'>",
                                    divTagEnd: "</div>",
                                    robuxNeeded: u
                                });

                                function h() {
                                    var e, t, r, i;
                                    return tZ.sendUserPurchaseFlowEvent({
                                        triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                        viewMessage: tZ.ENUM_VIEW_MESSAGE.GO_TO_ROBUX_STORE
                                    }), aF("UpsellExceedLargestGoToRobuxStoreClicked", null == n ? void 0 : n.assetType), ! function(e, t) {
                                        if (e && t) {
                                            window.location.href = (0, nT.getUrlWithQueries)("/Upgrades/Robux.aspx", {
                                                ctx: ""
                                            });
                                            return
                                        }
                                        window.location.href = (0, nS.getAbsoluteUrl)("/upgrades/robux?ctx=upsell")
                                    }(null != (e = null == (r = (0, ek.getDeviceMeta)()) ? void 0 : r.isTablet) && e, null != (t = null == (i = (0, ek.getDeviceMeta)()) ? void 0 : i.isUniversalApp) && t), !1
                                }

                                function p() {
                                    tZ.sendUserPurchaseFlowEvent({
                                        triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                        viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL
                                    }), aF(nE, null == n ? void 0 : n.assetType)
                                }
                                if (tZ.sendUserPurchaseFlowEvent({
                                        triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                        isMidPurchaseStep: !0,
                                        viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                        purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.VIEW_SHOWN
                                    }), aF("UpsellExceedLargestShown", n.assetType), o) {
                                    var m = !0 === n.isPrivateServer && a ? a : ho({
                                        thumbnailImageUrl: null != d ? d : ""
                                    });
                                    f5({
                                        variant: "tooExpensive",
                                        expectedPrice: l,
                                        assetName: n.itemName,
                                        thumbnail: m,
                                        onAccept: h,
                                        onCancel: p
                                    });
                                    return
                                }
                                aR({
                                    titleText: r.get(nt, {}),
                                    bodyContent: f,
                                    declineText: r.get(ne, {}),
                                    acceptText: r.get("Action.GoToRobuxStore", {}),
                                    onAccept: h,
                                    onDecline: function() {
                                        tZ.sendUserPurchaseFlowEvent({
                                            triggerContext: tZ.ENUM_TRIGGERING_CONTEXT.WEB_CATALOG_ROBUX_UPSELL,
                                            isMidPurchaseStep: !0,
                                            viewName: tZ.ENUM_VIEW_NAME.ROBUX_UPSELL_EXCEED_LARGEST_PACKAGE,
                                            purchaseEventType: tZ.ENUM_PURCHASE_EVENT_TYPE.USER_INPUT,
                                            viewMessage: tZ.ENUM_VIEW_MESSAGE.CANCEL
                                        }), aF("UpsellExceedLargestCancelled", null == n ? void 0 : n.assetType)
                                    },
                                    onCancel: p,
                                    allowHtmlContentInBody: !0,
                                    allowHtmlContentInFooter: !1,
                                    fieldValidationRequired: !0,
                                    xToCancel: !0
                                })
                            }(e, o.imageurl, t, this.intlProvider.getTranslationResource(t1), a), aF("UpsellExceedLargestModalExpTrue", null == t ? void 0 : t.assetType)
                    } catch (e) {
                        aF("UpsellExceedLargestModalExpError", null == t ? void 0 : t.assetType), n()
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
                                    n = c.length > 2 && void 0 !== c[2] ? c[2] : document.getElementById(t$), r = c.length > 3 && void 0 !== c[3] ? c[3] : document.getElementById("item-container"), this._state = {
                                        purchased: !1,
                                        retryRemainTimes: 5,
                                        timeoutHandle: null
                                    }, this.loadingOverlay.show(), aF("AutoPurchaseEntryPoint", nv), d.label = 1;
                                case 1:
                                    var f, h, p;
                                    return d.trys.push([1, 3, , 4]), (!e || !(e.startsWith("/catalog/") || e.startsWith("/bundles/") || e.startsWith("/game-pass/") || e.startsWith(t0)) || e.includes("UpsellUuid=")) && (eB.expireUpsellCookie(), window.location.href = (0, nS.getAbsoluteUrl)("/catalog")), [4, (f = r, h = null == r ? void 0 : r.dataset, p = null == n ? void 0 : n.dataset, es(function() {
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
                                                                    if ((t = eB.parseUpsellCookie()) && 0 !== Object.keys(t).length && (!t.targetItemUrl || e.startsWith(t.targetItemUrl)) || (aF("AutoPurchasePotentialHackingActionSpotted2", nv), hs(nd, {
                                                                            itemPath: e,
                                                                            upsellCookieData: t
                                                                        }), nL(), f8(e)), (n = p) || (nL(), f8(e)), t.subscriptionTargetKey) return i = {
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
                                                                                                    return i.trys.push([1, 3, , 4]), [4, nC.get(t)];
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
                                                                                    if (!(t = r.sent()) || 0 === Object.keys(t).length) return aF("AutoPurchasePotentialHackingActionSpotted3", nv), hs(nh, {
                                                                                        itemPath: e,
                                                                                        productId: a
                                                                                    }), [2, Promise.reject()];
                                                                                    return [2, t];
                                                                                case 3:
                                                                                    return n = r.sent(), aF("AutoPurchasePotentialHackingActionSpotted4", nv), hs(nf, {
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
                                                                    return u = c.sent(), hs(np, {
                                                                        itemPath: e,
                                                                        upsellCookieData: t,
                                                                        error: u
                                                                    }), nL(), f8(e), [2, Promise.reject()];
                                                                case 4:
                                                                    return [4, (d = o.assetId, f = o.assetType, es(function() {
                                                                        var e, t, n, r, i;
                                                                        return em(this, function(o) {
                                                                            switch (o.label) {
                                                                                case 0:
                                                                                    f === t5 ? (t = "/v1/game-passes", e = {
                                                                                        gamePassIds: d
                                                                                    }) : f === t4 ? (t = "/v1/bundles/thumbnails", e = {
                                                                                        bundleIds: d
                                                                                    }) : (t = "/v1/assets", e = {
                                                                                        assetIds: d
                                                                                    }), e = eO({}, e, t8), n = {
                                                                                        url: "".concat(eH.EnvironmentUrls.thumbnailsApi).concat(t),
                                                                                        withCredentials: !0
                                                                                    }, o.label = 1;
                                                                                case 1:
                                                                                    return o.trys.push([1, 3, , 4]), [4, nC.get(n, e)];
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
                                                    n = (t = eC.apply(void 0, [v.sent(), 2]))[0], i = (r = t[1]).placeproductpromotionId, o = "LibraryItem" === (hl.PageNameProvider.getInternalPageName() || ""), a = parseInt(n.userBalanceRobux, 10), u = parseInt(r.expectedCurrency, 10), l = parseInt(r.expectedPrice, 10), s = parseInt(r.expectedSellerId, 10), c = {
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
                                                            var t = window.sessionStorage.getItem(nM(e));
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
                                                        window.sessionStorage.removeItem(nM(d))
                                                    } catch (e) {}
                                                    return [2, c]
                                            }
                                        })
                                    })())];
                                case 2:
                                    return i = d.sent(), [3, 4];
                                case 3:
                                    return d.sent(), this.loadingOverlay.hide(), nL(), [2, Promise.resolve()];
                                case 4:
                                    o = this.translationResource.get(ni, {}), a = i.userBalance, u = i.expectedPrice, d.label = 5;
                                case 5:
                                    if (d.trys.push([5, 9, , 10]), e.startsWith(t0) && (null == (l = document.getElementById("tab-store")) || l.click()), !(a > u)) return [3, 7];
                                    return this.loadingOverlay.updateMessage(o), [4, hi(i, t, this.loadingOverlay, this.translationResource)];
                                case 6:
                                    return d.sent(), this._state.purchased = !0, [2, Promise.resolve()];
                                case 7:
                                    return [4, this._checkBalanceAndPurchase(i, t)];
                                case 8:
                                    return d.sent(), [3, 10];
                                case 9:
                                    return s = d.sent(), this.loadingOverlay.hide(), aF(n_, null == i ? void 0 : i.assetType), hs(nm, {
                                        itemPurchaseObj: i,
                                        error: s
                                    }), nL(), [3, 10];
                                case 10:
                                    return [2, Promise.resolve()]
                            }
                        })
                    }).apply(this, arguments)
                }
            }]), e
        }();
    if (void 0 === window.Roblox && (window.Roblox = {}), void 0 === window.Roblox.ItemPurchaseUpsellService) {
        window.Roblox.ItemPurchaseUpsellService = new hf;
        var hh = !1;
        X = function() {
            if (!hh && eu) {
                hh = !0;
                var e = eu.createElement("div");
                eu.body.appendChild(e), (0, en.render)((0, ee.createElement)(nX), e)
            }
        }
    }
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "ItemPurchaseUpsell");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/itemPurchaseUpsell-f4c98c3771f8da85.js.map