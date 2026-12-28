;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "552c1b7a-0834-a699-eb64-4274371dc9b8")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 245837, e => {
    "use strict";
    var t = e.i(152972),
        r = e.i(519003),
        s = e.i(577896);
    let {
        rootDomain: i,
        apiGateway: a,
        apiGatewayCdn: n,
        wwwRoblox: o,
        authApi: l,
        metricsApi: p
    } = (0, r.getPageBaseUrls)(), u = e => e.toString().replace(/\/+$/, ""), c = {
        apiGatewayUrl: u(a),
        websiteUrl: u(o),
        authApi: u(l),
        avatarApi: `https://avatar.${i}`,
        beaconApi: a.withPath("/beacon-api").toString(),
        catalogApi: `https://catalog.${i}`,
        domain: i,
        economyApi: `https://economy.${i}`,
        inventoryApi: `https://inventory.${i}`,
        metricsApi: u(p),
        privateMessagesApi: `https://privatemessages.${i}`,
        thumbnailsApi: `https://thumbnails.${i}`,
        accountInformationApi: `https://accountinformation.${i}`,
        accountSettingsApi: `https://accountsettings.${i}`,
        apiGatewayCdnUrl: u(n),
        gamesApi: `https://games.${i}`,
        tradesApi: `https://trades.${i}`,
        twoStepVerificationApi: `https://twostepverification.${i}`,
        userModerationApi: `https://usermoderation.${i}`,
        usersApi: `https://users.${i}`,
        abtestingApiSite: `https://abtesting.${i}`,
        adConfigurationApi: `https://adconfiguration.${i}`,
        adsApi: `https://ads.${i}`,
        advertiseApi: `https://advertise.${s.defaultRootDomain}`,
        apiProxyUrl: `https://api.${i}`,
        assetDeliveryApi: `https://assetdelivery.${i}`,
        assetPathPrefix: `https://assets.create.${s.defaultRootDomain}`,
        badgesApi: `https://badges.${i}`,
        billingApi: `https://billing.${i}`,
        captchaApi: `https://captcha.${s.defaultRootDomain}`,
        chatApi: a.withPath("/platform-chat-api").toString(),
        chatModerationApi: `https://chatmoderation.${i}`,
        contactsApi: `https://contacts.${i}`,
        contactsServiceApi: a.withPath("/contacts-api").toString(),
        contentStoreApi: `https://contentstore.${i}`,
        developApi: `https://develop.${i}`,
        economycreatorstatsApi: `https://economycreatorstats.${i}`,
        engagementPayoutsApi: `https://engagementpayouts.${i}`,
        followingsApi: `https://followings.${i}`,
        friendsApi: `https://friends.${i}`,
        gameInternationalizationApi: `https://gameinternationalization.${i}`,
        gameJoinApi: `https://gamejoin.${i}`,
        gameUpdateNotificationsApi: a.withPath("/game-update-notifications").toString(),
        groupsApi: `https://groups.${i}`,
        groupsModerationApi: `https://groupsmoderation.${i}`,
        helpSite: `https://en.help.${s.defaultRootDomain}`,
        itemConfigurationApi: `https://itemconfiguration.${i}`,
        legacyChatApi: `https://chat.${i}`,
        localeApi: `https://locale.${i}`,
        localizationTablesApi: `https://localizationtables.${i}`,
        matchmakingApi: a.withPath("/matchmaking-api").toString(),
        midasApi: `https://midas.${i}`,
        modalsApi: a.withPath("/modals-api").toString(),
        notificationApi: `https://notifications.${i}`,
        passProductPurchasingApi: a.withPath("/pass-product-purchasing").toString(),
        playWebsite: `https://play.${s.defaultRootDomain}`,
        bundlesProductPurchasingApi: a.withPath("/bundles-product-purchasing").toString(),
        premiumFeaturesApi: `https://premiumfeatures.${i}`,
        presenceApi: `https://presence.${i}`,
        profileInsightsApi: a.withPath("/profile-insights-api").toString(),
        publishApi: `https://publish.${i}`,
        restrictedHoursServiceApi: a.withPath("/restricted-hours-service").toString(),
        screenTimeApi: "https://apis.rcs.roblox.com/screen-time-api",
        shareApi: `https://share.${i}`,
        shareLinksApi: a.withPath("/sharelinks").toString(),
        shareLinksApiV2: a.withPath("/deeplinks").toString(),
        showcasesApi: a.withPath("/showcases-api").toString(),
        translationRolesApi: `https://translationroles.${i}`,
        userAgreementsServiceApi: a.withPath("/user-agreements").toString(),
        userSettingsApi: a.withPath("/user-settings-api").toString(),
        voiceApi: `https://voice.${i}`,
        eduAuthenticationApi: "production" === t.robloxEnv ? "https://auth.rblx.org" : `https://auth.${t.robloxEnv}.rblx.org`,
        eduWebsiteUrl: "production" === t.robloxEnv ? "https://www.rblx.org" : `https://www.${t.robloxEnv}.rblx.org`,
        guildedBaseUrl: "production" === t.robloxEnv ? "https://guilded.gg" : "sitetest1" === t.robloxEnv ? "https://tarobi-dev-test.com" : "https://tarobi-dev-sandbox.com",
        vngGamesShopUrl: "production" === t.robloxEnv ? "https://shop.vnggames.com/vn/game/roblox" : "https://sbx-shop.vnggames.com/vn/game/roblox",
        stripeCheckoutDomain: `pay.${s.defaultRootDomain}`,
        amazonStoreLink: "https://www.amazon.com/Roblox-Corporation/dp/B00NUF4YOA",
        amazonWebStoreLink: "https%3a%2f%2fwww.amazon.com%2froblox%3f%26_encoding%3dUTF8%26tag%3dr05d13-20%26linkCode%3dur2%26linkId%3d5562fc29c05b45562a86358c198356eb%26camp%3d1789%26creative%3d9325",
        appProtocolUrl: "robloxmobile://",
        googlePlayStoreLink: "https://play.google.com/store/apps/details?id=com.roblox.client&hl=en",
        appStoreLink: "https://itunes.apple.com/us/app/roblox-mobile/id431946152",
        iosAppStoreLink: "https://itunes.apple.com/us/app/roblox-mobile/id431946152",
        windowsStoreLink: "https://www.microsoft.com/en-us/store/games/roblox/9nblgggzm6wm",
        xboxStoreLink: "https://www.microsoft.com/en-us/p/roblox/bq1tn1t79v9k"
    };
    e.s(["EnvironmentUrls", 0, c, "default", 0, c])
}, 61907, e => {
    "use strict";
    e.s(["fromPeriodToColonDelimited", 0, e => e.replaceAll(".", ":"), "toFullKeyPath", 0, e => {
        if ("string" != typeof e || 0 === e.length) return;
        let t = e.split(".");
        if (t.length <= 2 || t.some(e => 0 === e.length)) return;
        let r = t.slice(0, 2),
            s = t.slice(2).join(":"),
            i = r.join(":");
        return {
            path: `${i}.${s}`,
            namespace: r.join("."),
            key: s
        }
    }])
}, 880983, e => {
    "use strict";
    var t = e.i(682259);
    let r = ["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"],
        s = [...r, "bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"],
        i = ["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"],
        a = ["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"],
        n = [...a, ...i];
    e.s(["defaultLanguage", 0, "en", "defaultLocale", 0, "en-us", "fullySupportedLocalesLowercaseUnderscore", 0, r, "languageToLocale", 0, {
        ar: "ar-001",
        bg: "bg-bg",
        bn: "bn-bd",
        bs: "bs-ba",
        cs: "cs-cz",
        da: "da-dk",
        de: "de-de",
        el: "el-gr",
        en: "en-us",
        es: "es-es",
        et: "et-ee",
        fi: "fi-fi",
        fil: "fil-ph",
        fr: "fr-fr",
        hi: "hi-in",
        hr: "hr-hr",
        hu: "hu-hu",
        id: "id-id",
        it: "it-it",
        ja: "ja-jp",
        ka: "ka-ge",
        kk: "kk-kz",
        km: "km-kh",
        ko: "ko-kr",
        lt: "lt-lt",
        lv: "lv-lv",
        ms: "ms-my",
        my: "my-mm",
        nb: "nb-no",
        nl: "nl-nl",
        pl: "pl-pl",
        pt: "pt-br",
        ro: "ro-ro",
        ru: "ru-ru",
        si: "si-lk",
        sk: "sk-sk",
        sl: "sl-sl",
        sq: "sq-al",
        sr: "sr-rs",
        sv: "sv-se",
        th: "th-th",
        tr: "tr-tr",
        uk: "uk-ua",
        vi: "vi-vn",
        "zh-hans": "zh-cn",
        "zh-hant": "zh-tw"
    }, "localeFromLowercaseUnderscore", 0, e => e.replace("_", "-"), "localeFromUppercaseDash", 0, e => e.toLowerCase(), "localeToLowercaseUnderscore", 0, e => e.replace("-", "_").toLowerCase(), "localeToUppercaseDash", 0, e => {
        let [t, r] = e.split("-");
        return `${t}-${r?.toUpperCase()}`
    }, "localeToUrlLanguagePrefix", 0, e => {
        let r = e.substring(0, e.indexOf("-"));
        return (0, t.arrayIncludes)(a, r) ? r : null
    }, "locales", 0, ["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw", "bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"], "localesLowercaseUnderscore", 0, s, "localesUppercaseDash", 0, ["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW", "bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"], "stripLocalePrefix", 0, e => {
        if (!e.startsWith("/")) return e;
        let r = e.indexOf("/", 1),
            s = (-1 === r ? e.substring(1) : e.substring(1, r)).toLowerCase();
        return (0, t.arrayIncludes)(a, s) ? -1 === r ? "/" : e.substring(r) : e
    }, "urlLanguageOrLocalePrefixes", 0, n, "urlLocalePrefixes", 0, i])
}, 683898, e => {
    "use strict";
    let t = ["android", "ios", "xbox", "uwp", "amazon", "win32", "universalApp", "unknown"],
        r = new Map(t.map(e => [e.toLowerCase(), e]));
    e.s(["AppType", 0, t, "toAppType", 0, e => r.get(e?.trim().toLowerCase() ?? "") ?? "unknown"])
}, 358239, 673518, e => {
    "use strict";
    var t = e.i(357355);
    e.i(350223);
    var r = e.i(874296),
        s = e.i(189571),
        s = s,
        i = e.i(683898);
    let a = r.catch(r.union([r.boolean(), r.stringbool({
            truthy: ["true"],
            falsy: ["false"]
        })]), !1),
        n = (e, t) => {
            let i = new Map(e.map(e => [e.toLowerCase(), e]));
            return r.pipe(r.catch(r.string().check(s._toLowerCase()), t.toLowerCase()), r.transform(e => i.get(e) ?? t))
        },
        o = {
            isUwpApp: "isUWPApp",
            isPcgdkApp: "isPcGdkApp"
        },
        l = r.object({
            browser: n(["chrome", "edge", "firefox", "safari", "unknown"], "unknown"),
            operatingSystem: n(["ios", "android", "osx", "windows", "windowsPhone", "xboxOne", "xboxOneSTx", "playStation", "chromeOS", "unknown"], "unknown"),
            deviceType: n(["computer", "tablet", "phone", "console", "vr", "unknown"], "unknown"),
            appType: n(i.AppType, "unknown"),
            isInApp: a,
            isDesktop: a,
            isPhone: a,
            isTablet: a,
            isConsole: a,
            isAndroidApp: a,
            isIosApp: a,
            isUWPApp: a,
            isXboxApp: a,
            isAmazonApp: a,
            isWin32App: a,
            isStudio: a,
            isIosDevice: a,
            isAndroidDevice: a,
            isUniversalApp: a,
            isChromeOs: a,
            isSamsungGalaxyStoreApp: a,
            isPcGdkApp: a,
            isMac: a,
            isWindows: a
        }),
        p = Object.assign(r.pipe(r.transform(e => {
            if (!("object" == typeof e && null != e && !Array.isArray(e))) return e;
            let t = {
                ...e
            };
            for (let [e, r] of Object.entries(o)) void 0 === t[r] && void 0 !== t[e] && (t[r] = t[e]);
            return t
        }), l), {
            shape: l.shape
        }),
        u = {
            browser: "unknown",
            deviceType: "unknown",
            operatingSystem: "unknown",
            appType: "unknown",
            isInApp: !1,
            isDesktop: !1,
            isPhone: !1,
            isTablet: !1,
            isConsole: !1,
            isAndroidApp: !1,
            isIosApp: !1,
            isUWPApp: !1,
            isXboxApp: !1,
            isAmazonApp: !1,
            isWin32App: !1,
            isStudio: !1,
            isIosDevice: !1,
            isAndroidDevice: !1,
            isUniversalApp: !1,
            isChromeOs: !1,
            isPcGdkApp: !1,
            isSamsungGalaxyStoreApp: !1,
            isMac: !1,
            isWindows: !1
        },
        c = e => /Firefox\/|FxiOS\//i.test(e) ? "firefox" : /Edg(?:e|A|iOS)?\//i.test(e) ? "edge" : /Chrome\/|CriOS\//i.test(e) ? "chrome" : /Safari\//i.test(e) ? "safari" : "unknown";
    e.s(["browserFromUserAgent", 0, c, "defaultDeviceMeta", 0, u], 673518);
    let d = () => {
        if (null == t.document) return u;
        let e = t.document.querySelector('meta[name="device-meta"]');
        if (null != e) {
            let r = p.safeParse(e.dataset);
            if (r.success) return {
                ...r.data,
                browser: "unknown" === r.data.browser ? c(t.navigator?.userAgent ?? "") : r.data.browser
            }
        }
        return u
    };
    e.s(["getDeviceClient", 0, d, "getDeviceMeta", 0, d, "isIos13Ipad", 0, () => t.navigator?.platform === "MacIntel" && t.navigator.maxTouchPoints > 1], 358239)
}, 645020, e => {
    "use strict";
    e.s(["parseFloat", 0, e => {
        let t = Number.parseFloat(e);
        return Number.isNaN(t) ? null : t
    }, "parseInt", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
            r = Number.parseInt(e, t);
        return Number.isNaN(r) ? null : r
    }])
}, 734899, e => {
    "use strict";
    let t = () => {
            let e, t;
            return {
                promise: new Promise((r, s) => {
                    e = r, t = s
                }),
                resolve: e,
                reject: t
            }
        },
        r = (e, r) => {
            let s, {
                    delay: i,
                    maxSize: a
                } = e,
                n = [],
                o = t(),
                l = () => {
                    let {
                        resolve: e,
                        reject: s
                    } = o, i = n;
                    n = [], o = t(), r(i).then(e).catch(s)
                };
            return e => {
                0 === n.length && (s = setTimeout(l, i)), n.push(e);
                let {
                    promise: t
                } = o;
                return null != a && n.length >= a && (clearTimeout(s), l()), t
            }
        };
    e.s(["batch", 0, r, "batchQuery", 0, (e, t, s) => {
        let i = r(e, t);
        return e => i(e).then(t => s(t, e))
    }, "queue", 0, (e, r) => {
        let s = 0,
            i = [],
            a = () => {
                let e = i.shift();
                if (void 0 === e) s -= 1;
                else {
                    let [t, {
                        resolve: s,
                        reject: i
                    }] = e;
                    r(...t).then(s).catch(i).finally(a)
                }
            };
        return function() {
            for (var n = arguments.length, o = Array(n), l = 0; l < n; l++) o[l] = arguments[l];
            if (s < e) return s += 1, r(...o).finally(a);
            let p = t();
            return i.push([o, p]), p.promise
        }
    }, "timeout", 0, e => new Promise(t => {
        setTimeout(t, e)
    }), "withResolvers", 0, t])
}, 646424, 552566, 849735, 763170, 874775, e => {
    "use strict";
    var t = e.i(868275);
    class r extends Error {
        static fromError(e) {
            return e instanceof DOMException && ("AbortError" === e.name || "TimeoutError" === e.name) ? new r({
                code: "AbortError" === e.name ? "Abort" : "Timeout",
                message: e.message
            }) : null
        }
        static fromSignal(e) {
            return r.fromError(e.reason) ?? new r({
                code: "Reason",
                reason: e.reason
            })
        }
        static tryFromSignal(e) {
            return e.aborted ? r.fromSignal(e) : null
        }
        constructor(e) {
            super("Reason" === e.code ? void 0 : e.message, {
                cause: e
            }), (0, t._)(this, "cause", void 0), this.cause = e
        }
    }
    e.s(["AbortError", 0, r], 552566);
    var s = e.i(723941),
        i = e.i(360702),
        a = e.i(240549);
    class n extends Error {
        static new(e, t, r, s) {
            let {
                headers: i,
                redirected: a,
                status: o,
                statusText: l,
                type: p,
                url: u
            } = r;
            return new n(e, t, {
                headers: i,
                redirected: a,
                status: o,
                statusText: l,
                type: p,
                url: u,
                body: s
            })
        }
        constructor(e, r, s) {
            super(`${s.status} ${r.method} ${e.href}`), (0, t._)(this, "url", void 0), (0, t._)(this, "request", void 0), (0, t._)(this, "response", void 0), this.url = e, this.request = r, this.response = s
        }
    }
    class o extends Error {
        constructor(e) {
            super(e.message, {
                cause: e
            }), (0, t._)(this, "cause", void 0), this.cause = e
        }
    }
    e.s(["HttpError", 0, n, "UnknownFetchError", 0, o], 849735);
    var l = e.i(734899);
    let p = (e, t) => i.AsyncResult.fromExecutor(s => {
        if (t.aborted) return void s((0, i.err)(r.fromSignal(t)));
        let a = setTimeout(() => {
            s((0, i.ok)(null))
        }, e);
        t.addEventListener("abort", () => {
            clearTimeout(a), s((0, i.err)(r.fromSignal(t)))
        }, {
            once: !0
        })
    });
    e.s(["abortableTimeout", 0, p], 763170);
    var u = e.i(645020);
    let c = (e, t) => r => Math.min(2 ** r * e, t),
        d = [408, 429, 500, 502, 503, 504],
        h = e => {
            if (!(e instanceof n)) return null;
            let t = e.response.headers.get("Retry-After");
            if (null == t) return null;
            let r = (0, u.parseInt)(t);
            if (null != r) return 1e3 * r;
            let s = (0, i.tryCatch)(() => new Date(t), () => null).getOrNull();
            return null != s ? s.getTime() - Date.now() : null
        },
        m = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : d;
            return e instanceof o || e instanceof n && t.includes(e.response.status)
        },
        g = e => (t, r) => {
            let {
                retry: s,
                signal: a
            } = r;
            return null == s ? e(t, r) : e(t, r).orElse(async n => {
                let o = n,
                    u = 0,
                    c = s(0, o);
                for (; null != c && Number.isFinite(c);) {
                    if (c > 0)
                        if (null == a) await (0, l.timeout)(c);
                        else {
                            let e = await p(c, a);
                            if (e.isErr()) return e.cast()
                        } u += 1, r.headers.set("x-retry-attempt", u.toString());
                    let i = await e(t, r);
                    if (i.isOk()) return i;
                    ({
                        error: o
                    } = i), c = s(u, o)
                }
                return (0, i.errAsync)(o)
            })
        };
    e.s(["defaultRetryableHttpStatuses", 0, d, "exponentialBackoff", 0, c, "isRetryableError", 0, m, "retryAfterHeaderDelay", 0, h, "retryInterceptor", 0, g], 874775);
    let f = (e => {
            let {
                maxRetries: t,
                factor: r,
                maxDelay: s,
                retryableHttpStatuses: i = d
            } = e, a = c(r, s);
            return (e, r) => e < t && m(r, i) ? h(r) ?? a(e) : NaN
        })({
            maxRetries: 3,
            factor: 1e3,
            maxDelay: 3e4
        }),
        b = (e, t) => i.AsyncResult.fromPromise(globalThis.fetch(e.href, t), e => r.fromError(e) ?? new o(e)).andThen(r => r.ok ? (0, i.ok)(r) : t.includeBodyOnError ? r.text().catch(() => void 0).then(s => (0, i.err)(n.new(e, t, r, s))) : (0, i.err)(n.new(e, t, r))),
        v = g(b),
        w = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                r = t.method ?? "GET",
                s = new Headers(t.headers);
            return v(e, {
                ...t,
                method: r,
                headers: s
            })
        },
        A = e => i.AsyncResult.fromPromise(e.json(), e => new s.JsonDeserializationError({
            code: "Syntax",
            error: e
        })),
        y = e => t => A(t).andThen(t => (0, a.zodSafeParse)(e, t).mapErr(e => new s.JsonDeserializationError({
            code: "Validation",
            error: e
        }))),
        k = (e, t, r) => {
            let a = (0, s.serialize)(t);
            if (a.isErr()) return (0, i.errAsync)(a.error);
            let n = new Headers(r?.headers);
            return n.set("content-type", "application/json"), w(e, {
                ...r,
                method: "POST",
                headers: n,
                body: a.value
            })
        };
    e.s(["defaultBrowserRetryDelay", 0, f, "fetch", 0, w, "get", 0, (e, t, r) => w(e, r).andThen(y(t)), "getUntyped", 0, (e, t) => w(e, t).andThen(A), "post", 0, (e, t, r, s) => k(e, t, s).andThen(y(r)), "postUntyped", 0, (e, t, r) => k(e, t, r).andThen(e => {
        let t;
        return "application/json" === (t = e.headers.get("content-type")) || t?.startsWith("application/json;") ? A(e) : (0, i.okAsync)(void 0)
    }), "setInterceptors", 0, e => {
        v = e.toReversed().reduce((e, t) => t(e), b)
    }], 646424)
}, 545819, e => {
    "use strict";
    let t = (e, t, r) => {
        let s = null == r.sameSite ? "" : `;samesite=${r.sameSite}`,
            i = null == r.domain ? "" : `;domain=${r.domain}`,
            a = `;path=${r.path??"/"}`,
            n = null == r.expires ? "" : `;expires=${r.expires.toUTCString()}`,
            o = null == r.maxAge ? "" : `;max-age=${r.maxAge}`;
        document.cookie = `${e}=${encodeURIComponent(t)};secure${s}${i}${a}${n}${o}`
    };
    e.s(["delete", 0, (e, r) => {
        let {
            domain: s,
            path: i
        } = r;
        t(e, "", {
            domain: s,
            path: i,
            expires: new Date(0)
        })
    }, "get", 0, e => {
        let t = `${e}=`,
            r = document.cookie.split("; ").find(e => e.startsWith(t))?.slice(t.length);
        return null == r ? null : {
            name: e,
            value: decodeURIComponent(r)
        }
    }, "set", 0, (e, r, s) => {
        t(e, r, s)
    }])
}, 621899, e => {
    "use strict";
    var t = e.i(868275);
    class r {
        constructor(e = {
            baseUrl: ""
        }) {
            (0, t._)(this, "configuration", void 0), (0, t._)(this, "baseUrl", void 0), this.configuration = e, this.baseUrl = e.baseUrl
        }
    }
    e.s(["Configuration", 0, r, "Tracker", 0, class {
        sendEvent(e) {
            let {
                localTime: t,
                target: r,
                eventType: s,
                context: i,
                additionalProperties: a,
                currentUrl: n,
                guestId: o,
                sessionId: l
            } = e, p = t.toISOString(), u = new URL(`${this.baseUrl}/pe`);
            return u.searchParams.append("t", r), u.searchParams.append("evt", s), u.searchParams.append("ctx", i), u.searchParams.append("lt", p), u.searchParams.append("url", n || window.location.href), void 0 !== o && u.searchParams.append("gid", o), void 0 !== l && u.searchParams.append("sid", l), void 0 !== a && Object.keys(a).forEach(e => {
                u.searchParams.append(e, (a[e] ?? "").toString())
            }), fetch(u.href, {
                credentials: "same-origin"
            })
        }
        sendEventViaImg(e, t) {
            let r = this.buildEventUrl(e),
                s = new Image;
            return s.src = r.href, s.onload = () => {
                void 0 !== t && t(!0)
            }, s.onerror = () => {
                void 0 !== t && t(!1)
            }, s
        }
        async sendEventViaFetch(e, t) {
            let r = this.buildEventUrl(e),
                s = await fetch(r.href, {
                    mode: "cors",
                    credentials: "include",
                    keepalive: !0
                }).then(e => e.ok, () => !1);
            t?.(s)
        }
        buildEventUrl(e) {
            let {
                localTime: t,
                target: r,
                eventType: s,
                context: i,
                additionalProperties: a,
                currentUrl: n,
                guestId: o,
                sessionId: l
            } = e, p = t.toISOString(), u = new URL(`${this.baseUrl}/e.png`);
            return u.searchParams.append("t", r), u.searchParams.append("evt", s), u.searchParams.append("ctx", i), u.searchParams.append("lt", p), u.searchParams.append("url", n || window.location.href), void 0 !== o && u.searchParams.append("gid", o), void 0 !== l && u.searchParams.append("sid", l), void 0 !== a && Object.keys(a).forEach(e => {
                u.searchParams.append(e, (a[e] ?? "").toString())
            }), u
        }
        constructor(e = new r) {
            (0, t._)(this, "configuration", void 0), (0, t._)(this, "baseUrl", void 0), this.configuration = e, this.baseUrl = e.baseUrl
        }
    }])
}, 270784, e => {
    "use strict";
    var t = e.i(545819);
    e.s(["getBrowserTrackerId", 0, () => (0, t.get)("RBXEventTrackerV2")?.value.match(/browserid=([^&]*)/i)?.[1] ?? !1, "getGuestId", 0, () => (0, t.get)("GuestData")?.value.match(/userid=([^&]*)/i)?.[1] ?? !1, "getSessionId", 0, () => (0, t.get)("RBXSessionTracker")?.value.match(/sessionid=([^&]*)/i)?.[1] ?? !1])
}, 889375, e => {
    "use strict";
    let t, r;
    var s = e.i(357355),
        i = e.i(646424),
        a = e.i(849735),
        n = e.i(621899),
        o = e.i(270784),
        l = e.i(519003);
    let p = (t = new n.Tracker(new n.Configuration({
        baseUrl: (0, l.getPageBaseUrls)().eventStreamApi.withPath("www").href
    })), r = (e, t, r) => {
        let i = null != s.document;
        return {
            target: "www",
            localTime: new Date,
            eventType: e,
            context: t ?? "click",
            guestId: i && (0, o.getGuestId)() || void 0,
            sessionId: i && (0, o.getSessionId)() || void 0,
            additionalProperties: {
                renderingPlatform: "nextjs",
                ...r
            }
        }
    }, {
        sendEvent: (e, s, i) => {
            t.sendEventViaImg(r(e, s, i))
        },
        sendEventWithKeepalive: (e, t, n) => {
            var o;
            let p, u = (p = [
                ["t", (o = r(e, t, n)).target],
                ["evt", o.eventType],
                ["ctx", o.context],
                ["lt", o.localTime.toISOString()],
                ["url", o.currentUrl ?? s.document?.URL ?? ""]
            ], void 0 !== o.guestId && p.push(["gid", o.guestId]), void 0 !== o.sessionId && p.push(["sid", o.sessionId]), Object.entries(o.additionalProperties ?? {}).forEach(e => {
                let [t, r] = e;
                p.push([t, String(r ?? "")])
            }), (0, l.getPageBaseUrls)().eventStreamApi.withPath("www/e.png").withSearchParams(p));
            i.fetch(u, {
                mode: "no-cors",
                credentials: "include",
                keepalive: !0,
                retry: () => null
            }).inspectErr(e => {
                e instanceof a.HttpError || console.error(e)
            })
        }
    });
    e.s(["eventStreamClientV1", 0, p, "sendEvent", 0, (e, t, r) => {
        p.sendEvent(e, t, r)
    }, "sendEventWithKeepalive", 0, (e, t, r) => {
        p.sendEventWithKeepalive(e, t, r)
    }])
}, 683740, e => {
    "use strict";
    e.s(["bigIntFromNumber", 0, e => {
        try {
            return BigInt(e)
        } catch {
            return null
        }
    }, "bigIntToNumber", 0, e => Number.MIN_SAFE_INTEGER <= e && e <= Number.MAX_SAFE_INTEGER ? Number(e) : null, "parseBigInt", 0, e => {
        if (!e.trim()) return null;
        try {
            return BigInt(e)
        } catch {
            return null
        }
    }])
}, 784859, e => {
    "use strict";
    let t = void 0 === globalThis.window,
        r = void 0 !== globalThis.window;
    e.s(["isClient", 0, r, "isServer", 0, t])
}, 792519, e => {
    "use strict";
    var t = e.i(473897),
        r = e.i(645020),
        s = e.i(683740);
    e.s(["parseUserId", 0, e => {
        if ("function" != typeof BigInt) {
            let s = e.trim(),
                i = /^\d+$/.test(s) ? (0, r.parseInt)(s) : null;
            return null == i ? null : Number.isSafeInteger(i) && i > 0 ? (0, t.downcast)(i.toString()) : null
        }
        let i = (0, s.parseBigInt)(e);
        return null == i ? null : i > 0 && i <= Number.MAX_SAFE_INTEGER ? (0, t.downcast)(i.toString()) : null
    }, "userIdToNumber", 0, function(e) {
        if (void 0 === e) return;
        let t = (0, r.parseInt)(e);
        if (null == t) throw Error(`UserId ${e} was not parsable as an integer.`);
        return t
    }])
}, 347330, 813608, e => {
    "use strict";
    let t;
    var r = e.i(357355),
        s = e.i(784859),
        i = e.i(792519);
    let a = {
            id: "user",
            userName: "userName",
            displayName: "userDisplayName",
            hasVerifiedBadge: "userHasVerifiedBadge",
            membership: "userMembership",
            isPremium: "userIsPremium",
            created: "userCreated",
            ageBracket: "userAgeBracket"
        },
        n = e => {
            let t = e.userid ?? e.user,
                r = null == t ? null : (0, i.parseUserId)(t);
            return null == r ? null : {
                id: r,
                userName: e[a.userName],
                displayName: e[a.displayName],
                isVerified: "true" === e[a.hasVerifiedBadge],
                membership: "blackbird" === e[a.membership] ? "blackbird" : void 0,
                isPremiumUser: "true" === e[a.isPremium],
                isUnder13: "AgeUnder13" === e[a.ageBracket],
                isAuthenticated: !0
            }
        };
    e.s(["userDataAttrs", 0, a, "userFromDataset", 0, n], 813608), e.s(["getCurrentUser", 0, () => {
        if (s.isServer && console.error(Error("called getCurrentUser on the server")), void 0 === t) {
            let e = r.document?.documentElement.dataset;
            null != e && (t = n(e))
        }
        return t ?? void 0
    }], 347330)
}, 782009, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(682259),
        s = e.i(880983);
    let i = new Map([
        ["zh_cjv", "zh_cn"]
    ]);

    function a() {
        return function() {
            if ("u" < typeof document) return;
            let {
                lang: e
            } = document.documentElement;
            if (e) return (0, r.arrayIncludes)(s.localesUppercaseDash, e) ? (0, s.localeFromUppercaseDash)(e) : void 0
        }() ?? function() {
            if ("u" < typeof document) return;
            let e = document.querySelector('meta[name="locale-data"]');
            if (!(e instanceof HTMLMetaElement)) return;
            let {
                languageCode: t
            } = e.dataset;
            if (!t) return;
            let a = i.get(t) ?? t;
            if ((0, r.arrayIncludes)(s.localesLowercaseUnderscore, a)) return (0, s.localeFromLowercaseUnderscore)(a)
        }() ?? s.defaultLocale
    }

    function n(e) {
        return {
            dateTime: (t, r) => {
                try {
                    return new Intl.DateTimeFormat((0, s.localeToUppercaseDash)(e), r).format(t instanceof Date ? t : new Date(t))
                } catch {
                    return ""
                }
            },
            number: (t, r) => {
                try {
                    return new Intl.NumberFormat((0, s.localeToUppercaseDash)(e), r).format(t)
                } catch {
                    return String(t)
                }
            }
        }
    }
    e.s(["format", 0, {
        dateTime: (e, t) => n(a()).dateTime(e, t),
        number: (e, t) => n(a()).number(e, t)
    }, "getLocaleFromDocument", 0, a, "useFormatter", 0, function(e) {
        let r = e ?? a();
        return (0, t.useMemo)(() => n(r), [r])
    }])
}, 44170, 476752, e => {
    "use strict";
    var t = e.i(473897);
    let r = e => {
            let r = Array.from(e, e => String.fromCodePoint(e)).join("");
            return (0, t.downcast)(btoa(r))
        },
        s = e => Uint8Array.from(atob(e), e => e.codePointAt(0)),
        i = new TextEncoder;
    new TextDecoder;
    let a = {
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;",
        "/": "&#x2F;"
    };
    e.s(["base64ToBytes", 0, s, "bytesToBase64", 0, r, "escapeHtml", 0, e => e.replace(/[&<>"'\\/]/g, e => a[e] ?? e), "formatSeoName", 0, e => e.replace(/'/g, "").replace(/[^a-zA-Z0-9]+/g, "-").replace(/^-+|-+$/g, "").replace(/^(COM\d|LPT\d|AUX|PRT|NUL|CON|BIN)$/i, "") || "unnamed", "stringToBase64", 0, e => r(i.encode(e))], 476752);
    let n = {
            name: "ECDSA",
            namedCurve: "P-256"
        },
        o = {
            name: "ECDSA",
            hash: {
                name: "SHA-256"
            }
        },
        l = e => r(new Uint8Array(e)),
        p = async () => crypto.subtle.generateKey(n, !1, ["sign"]), u = e => new TextEncoder().encode(e), c = async (e, t) => l(await crypto.subtle.sign(o, e, u(t))), d = async e => l(await crypto.subtle.exportKey("spki", e)), h = async e => {
            let t = u(e);
            return l(await crypto.subtle.digest(o.hash.name, t))
        };
    e.s(["arrayBufferToBase64String", 0, l, "base64StringToArrayBuffer", 0, e => new Uint8Array(s((0, t.downcast)(e))).buffer, "exportPublicKeyAsSpki", 0, d, "generateSigningKeyPairUnextractable", 0, p, "hashStringWithFnv1a32", 0, e => {
        let t = u(e),
            r = 0x811c9dc5;
        for (let e of t) r ^= e, r = Math.imul(r, 0x1000193);
        let s = (r >>> 0).toString(16).toLowerCase();
        for (; s.length < 8;) s = `0${s}`;
        return s
    }, "hashStringWithSha256", 0, h, "sign", 0, c, "stringToArrayBuffer", 0, e => {
        let t = new Uint8Array(e.length);
        for (let r = 0; r < e.length; r += 1) t[r] = e.charCodeAt(r);
        return t.buffer
    }, "stringToUrlSafeBase64", 0, e => l(u(e).buffer).replace(/\+/g, "-").replace(/\//g, "_").replace(/=/g, ""), "textEncode", 0, u], 44170)
}]);

//# debugId=552c1b7a-0834-a699-eb64-4274371dc9b8
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0q7d39d8ayl9q.js.map