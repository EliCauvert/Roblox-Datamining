;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "db85b987-963e-398a-724d-c192ffa85299")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 39873, e => {
    "use strict";
    var a = e.i(179183);
    e.i(643766), e.i(433659);
    var t = e.i(357967),
        r = e.i(785517),
        o = e.i(520240),
        n = e.i(830793);

    function s(e) {
        let a = (0, o.a)(e);
        return e !== a && a.styles ? (a.styles.match(/^@layer\s+[^{]*$/) || (a.styles = "@layer global{".concat(a.styles, "}")), a) : e
    }

    function i(e) {
        let {
            styles: a,
            themeId: t,
            defaultTheme: i = {}
        } = e, c = (0, n.u)(i), l = t && c[t] || c, d = "function" == typeof a ? a(l) : a;
        return l.modularCssLayers && (d = Array.isArray(d) ? d.map(e => s("function" == typeof e ? e(l) : e)) : s(d)), (0, r.jsx)(o.G, {
            styles: d
        })
    }
    e.s(["G", 0, function(e) {
        return (0, r.jsx)(i, (0, a._)({}, e, {
            defaultTheme: t.d,
            themeId: t.T
        }))
    }, "a", 0, i])
}, 678606, e => {
    "use strict";
    var a = e.i(693043);

    function t(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0,
            r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 1;
        return (0, a.c)(e, t, r)
    }

    function r(e) {
        if (e.type) return e;
        if ("#" === e.charAt(0)) {
            var t;
            let a, o;
            return r((t = (t = e).slice(1), a = RegExp(".{1,".concat(t.length >= 6 ? 2 : 1, "}"), "g"), (o = t.match(a)) && 1 === o[0].length && (o = o.map(e => e + e)), o ? "rgb".concat(4 === o.length ? "a" : "", "(").concat(o.map((e, a) => a < 3 ? parseInt(e, 16) : Math.round(parseInt(e, 16) / 255 * 1e3) / 1e3).join(", "), ")") : ""))
        }
        let o = e.indexOf("("),
            n = e.substring(0, o);
        if (-1 === ["rgb", "rgba", "hsl", "hsla", "color"].indexOf(n)) throw Error((0, a.f)(9, e));
        let s, i = e.substring(o + 1, e.length - 1);
        if ("color" === n) {
            if (s = (i = i.split(" ")).shift(), 4 === i.length && "/" === i[3].charAt(0) && (i[3] = i[3].slice(1)), -1 === ["srgb", "display-p3", "a98-rgb", "prophoto-rgb", "rec-2020"].indexOf(s)) throw Error((0, a.f)(10, s))
        } else i = i.split(",");
        return {
            type: n,
            values: i = i.map(e => parseFloat(e)),
            colorSpace: s
        }
    }

    function o(e) {
        let {
            type: a,
            colorSpace: t
        } = e, {
            values: r
        } = e;
        return -1 !== a.indexOf("rgb") ? r = r.map((e, a) => a < 3 ? parseInt(e, 10) : e) : -1 !== a.indexOf("hsl") && (r[1] = "".concat(r[1], "%"), r[2] = "".concat(r[2], "%")), r = -1 !== a.indexOf("color") ? "".concat(t, " ").concat(r.join(" ")) : "".concat(r.join(", ")), "".concat(a, "(").concat(r, ")")
    }
    e.s(["a", 0, function(e, a) {
        return e = r(e), a = t(a), "rgb" !== e.type && "hsl" !== e.type || (e.type += "a"), "color" === e.type ? e.values[3] = "/".concat(a) : e.values[3] = a, o(e)
    }, "l", 0, function(e, a) {
        if (e = r(e), a = t(a), -1 !== e.type.indexOf("hsl")) e.values[2] += (100 - e.values[2]) * a;
        else if (-1 !== e.type.indexOf("rgb"))
            for (let t = 0; t < 3; t += 1) e.values[t] += (255 - e.values[t]) * a;
        else if (-1 !== e.type.indexOf("color"))
            for (let t = 0; t < 3; t += 1) e.values[t] += (1 - e.values[t]) * a;
        return o(e)
    }])
}, 555825, e => {
    "use strict";
    var a = e.i(677484),
        t = e.i(433659),
        r = (0, a.g)("MuiMenuItem", ["root", "focusVisible", "dense", "disabled", "divider", "gutters", "selected"]);
    e.s(["g", 0, function(e) {
        return (0, t.g)("MuiMenuItem", e)
    }, "m", 0, r])
}, 696053, e => {
    "use strict";
    var a = e.i(225226),
        t = "https://cdn.foundation.roblox.com/current/fonts/builder-sans/",
        r = "https://cdn.foundation.roblox.com/current/fonts/builder-mono/",
        o = "https://cdn.foundation.roblox.com/current/fonts/builder-extended/",
        n = "'Builder Sans'",
        s = "'Builder Mono'",
        i = [n, "Helvetica", "Arial", "san-serif"].join(", "),
        c = [s, "monospace"].join(", "),
        l = {
            fontFamily: n,
            fontWeight: 400,
            fontStyle: "normal"
        },
        d = {
            fontFamily: n,
            fontWeight: 600,
            fontStyle: "normal"
        },
        u = {
            fontFamily: n,
            fontWeight: 700,
            fontStyle: "normal"
        },
        g = {
            fontFamily: s,
            fontWeight: 400,
            fontStyle: "normal"
        },
        p = "'Builder Extended'",
        m = [p, "Helvetica", "Arial", "san-serif"].join(", "),
        b = {
            fontFamily: p,
            fontWeight: 700,
            fontStyle: "normal"
        },
        h = [(0, a._)((0, a._)({}, l), {
            src: "url(".concat(t, "BuilderSans-Regular.woff2) format('woff2'), url(").concat(t, "BuilderSans-Regular.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, d), {
            src: "url(".concat(t, "BuilderSans-SemiBold.woff2) format('woff2'), url(").concat(t, "BuilderSans-SemiBold.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, u), {
            src: "url(".concat(t, "BuilderSans-Bold.woff2) format('woff2'), url(").concat(t, "BuilderSans-Bold.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, g), {
            src: "url(".concat(r, "BuilderMono-Regular.woff2) format('woff2'), url(").concat(r, "BuilderMono-Regular.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, b), {
            src: "url(".concat(o, "BuilderExtended-Bold.woff2) format('woff2'), url(").concat(o, "BuilderExtended-Bold.woff) format('woff')"),
            fontDisplay: "swap"
        })],
        f = {
            100: "8px",
            125: "10px",
            150: "12px",
            175: "14px",
            200: "16px",
            250: "20px",
            300: "24px",
            350: "28px",
            400: "32px",
            500: "40px",
            600: "48px",
            700: "56px",
            800: "64px",
            900: "72px",
            1e3: "80px",
            1100: "88px",
            1200: "96px"
        },
        U = {
            Display: {
                Large: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[1e3],
                    lineHeight: "100%"
                }),
                Medium: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[800],
                    lineHeight: "100%"
                }),
                Small: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[500],
                    lineHeight: "120%"
                })
            },
            Heading: {
                Large: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[350],
                    lineHeight: "130%"
                }),
                Medium: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[300],
                    lineHeight: "135%"
                }),
                Small: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[250],
                    lineHeight: "120%"
                })
            },
            Title: {
                Large: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[200],
                    lineHeight: "140%"
                }),
                Medium: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[175],
                    lineHeight: "140%"
                }),
                Small: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[150],
                    lineHeight: "130%"
                })
            },
            Label: {
                ExtraLarge: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[200],
                    lineHeight: "100%"
                }),
                Large: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[200],
                    lineHeight: "100%"
                }),
                Medium: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[175],
                    lineHeight: "100%"
                }),
                Small: (0, a._)((0, a._)({}, u), {
                    fontFamily: i,
                    fontSize: f[150],
                    lineHeight: "100%"
                })
            },
            Body: {
                Large: (0, a._)((0, a._)({}, l), {
                    fontFamily: i,
                    fontSize: f[200],
                    lineHeight: "140%"
                }),
                Medium: (0, a._)((0, a._)({}, l), {
                    fontFamily: i,
                    fontSize: f[175],
                    lineHeight: "140%"
                }),
                Small: (0, a._)((0, a._)({}, l), {
                    fontFamily: i,
                    fontSize: f[150],
                    lineHeight: "130%"
                })
            },
            Caption: {
                Large: (0, a._)((0, a._)({}, d), {
                    fontFamily: i,
                    fontSize: f[150],
                    lineHeight: "130%"
                }),
                Small: (0, a._)((0, a._)({}, d), {
                    fontFamily: i,
                    fontSize: f[125],
                    lineHeight: "140%"
                })
            },
            Hero: {
                Large: (0, a._)((0, a._)({}, b), {
                    fontFamily: m,
                    fontSize: f[800],
                    lineHeight: "120%"
                })
            }
        };

    function y(e, t) {
        return (0, a._)({}, U[e][t])
    }
    var A = {
            captionHeader: y("Title", "Medium"),
            captionBody: y("Body", "Medium"),
            captionSmall: y("Caption", "Small"),
            footer: y("Body", "Medium"),
            code: (0, a._)((0, a._)({}, g), {
                fontFamily: c,
                fontSize: f[200],
                lineHeight: "140%"
            }),
            codeDense: (0, a._)((0, a._)({}, g), {
                fontFamily: c,
                fontSize: f[175],
                lineHeight: "140%"
            }),
            chip: y("Label", "Medium"),
            largeLabel1: y("Body", "Large"),
            largeLabel2: y("Label", "ExtraLarge"),
            legalDisclaimer: y("Caption", "Large"),
            smallLabel1: y("Body", "Medium"),
            smallLabel2: y("Label", "Medium"),
            buttonLarge: y("Label", "ExtraLarge"),
            buttonMedium: y("Label", "ExtraLarge"),
            buttonSmall: y("Label", "Medium"),
            tooltip: y("Label", "Medium"),
            alertTitle: y("Label", "ExtraLarge"),
            tableHead: y("Label", "Medium"),
            avatarLetter: y("Heading", "Small"),
            hero: y("Hero", "Large")
        },
        v = (0, a._)({
            h1: y("Heading", "Large"),
            h2: y("Heading", "Medium"),
            h3: y("Heading", "Medium"),
            h4: y("Heading", "Medium"),
            h5: y("Heading", "Small"),
            h6: y("Title", "Large"),
            subtitle1: y("Heading", "Small"),
            subtitle2: y("Title", "Large"),
            body1: y("Body", "Large"),
            body2: y("Body", "Medium"),
            caption: A.captionBody,
            overline: y("Body", "Medium"),
            button: A.buttonMedium,
            fontWeightBold: 700,
            fontWeightLight: 300,
            fontWeightMedium: 500,
            fontWeightRegular: 400,
            htmlFontSize: 16,
            fontFamily: i
        }, A);
    e.s(["U", 0, v, "I", 0, h])
}, 730530, e => {
    "use strict";
    let a = e => e;
    e.s(["i", 0, e => a(e), "q", 0, a, "t", 0, e => {
        let {
            translateHTML: a
        } = e;
        return (e, t, r) => {
            let {
                key: o
            } = e;
            return a(o, t, r)
        }
    }, "O", 0, e => {
        let {
            translate: a
        } = e;
        return (e, t) => {
            let {
                key: r
            } = e;
            return a(r, t)
        }
    }, "Q", 0, (e, a) => ({
        key: e,
        namespace: a
    }), "o", 0, e => ({
        key: e,
        namespace: void 0
    })])
}, 185915, e => {
    "use strict";
    e.s(["f", 0, function(e) {
        return e && "object" == typeof e && "response" in e ? e.response : e && "object" == typeof e && "json" in e ? e : null
    }])
}, 759283, 253536, e => {
    "use strict";
    var a = e.i(218701),
        t = e.i(307529),
        r = e.i(251622),
        o = e.i(260022);
    let n = "".concat((0, o.H)("global"), "/docs/reference/engine/classes/Player#GetJoinData"),
        s = (0, o.h)("developerArticleProductsInGamePurchasesUrl", "production", "global"),
        i = (0, o.h)("developerArticleBadgesSpecialGameAwardsUrl", "production", "global"),
        c = "".concat((0, o.H)("global"), "/docs/production/monetization/game-passes"),
        l = (0, o.h)("developerArticleCreateVipServerUrl", "production", "global"),
        d = "".concat((0, o.H)("global"), "/docs/production/publishing/publish-experiences-and-places#release-to-the-public"),
        u = "".concat((0, o.H)("global"), "/docs/projects/assets/privacy"),
        g = "".concat((0, o.H)("global"), "/docs/projects/assets/draft-status"),
        p = "".concat((0, o.H)("global"), "/docs/parts/models#distribute-models"),
        m = "".concat((0, o.H)("global"), "/docs/art/marketplace/publishing-to-marketplace#sale-location"),
        b = "".concat((0, o.H)("global"), "/docs/production/monetization/subscriptions#creating-subscriptions"),
        h = "".concat((0, o.H)("global"), "/docs/production/game-design/subscription-design#bundles"),
        f = "".concat((0, o.H)("global"), "/docs/production/monetization/subscriptions#earning-with-subscriptions"),
        U = (0, o.h)("robloxCommunityStandardsUrl", "production", "global"),
        y = "".concat((0, o.H)("global"), "/docs/art/marketplace/marketplace-policy#ugc-program-guidelines"),
        A = "".concat((0, o.H)("global"), "/docs/art/marketplace/marketplace-fees-and-commissions#publishing-advance"),
        v = "".concat((0, o.H)("global"), "/docs/production/publishing/account-verification");
    (0, o.H)("global"), (0, o.H)("global");
    let C = (0, o.h)("ugcSubscriptionTermsOfUseUrl", "production", "global"),
        S = (0, o.h)("robloxTermsOfUseUrl", "production", "global"),
        L = (0, o.h)("advertisingStandardsUrl", "production", "global"),
        P = "".concat((0, o.H)("global"), "/docs/production/publishing/account-verification"),
        D = "".concat((0, o.H)("global"), "/docs/production/monetization/avatar-creation-token");
    e.s(["F", 0, P, "U", 0, u, "L", 0, g, "j", 0, i, "M", 0, v, "Y", 0, s, "Z", 0, p, "e", 0, n, "P", 0, y, "T", 0, "https://about.roblox.com/newsroom/2025/09/roblox-moments-user-generated-discovery", "q", 0, c, "I", 0, l, "G", 0, A, "k", 0, d, "K", 0, L, "v", 0, U, "V", 0, S, "i", 0, m, "W", 0, f, "l", 0, h, "d", 0, b, "x", 0, C, "X", 0, D], 253536);
    let x = {
            [t.f.Place]: r.U.Game,
            [t.f.SharedExperiences]: r.U.Game,
            [t.f.MyExperiences]: r.U.Game,
            [t.f.ShareLink]: r.U.Game,
            [t.f.Moments]: r.U.Game,
            [t.f.TShirt]: r.U.CatalogAsset,
            [t.f.Shirt]: r.U.CatalogAsset,
            [t.f.Pants]: r.U.CatalogAsset,
            [t.f.Hat]: r.U.CatalogAsset,
            [t.f.HairAccessory]: r.U.CatalogAsset,
            [t.f.FaceAccessory]: r.U.CatalogAsset,
            [t.f.NeckAccessory]: r.U.CatalogAsset,
            [t.f.ShoulderAccessory]: r.U.CatalogAsset,
            [t.f.FrontAccessory]: r.U.CatalogAsset,
            [t.f.BackAccessory]: r.U.CatalogAsset,
            [t.f.WaistAccessory]: r.U.CatalogAsset,
            [t.f.TShirtAccessory]: r.U.CatalogAsset,
            [t.f.ShirtAccessory]: r.U.CatalogAsset,
            [t.f.PantsAccessory]: r.U.CatalogAsset,
            [t.f.JacketAccessory]: r.U.CatalogAsset,
            [t.f.SweaterAccessory]: r.U.CatalogAsset,
            [t.f.ShortsAccessory]: r.U.CatalogAsset,
            [t.f.DressSkirtAccessory]: r.U.CatalogAsset,
            [t.f.EmoteAnimation]: r.U.CatalogAsset,
            [t.f.EyebrowAccessory]: r.U.CatalogAsset,
            [t.f.EyelashAccessory]: r.U.CatalogAsset,
            [t.f.FaceMakeup]: r.U.CatalogAsset,
            [t.f.LipMakeup]: r.U.CatalogAsset,
            [t.f.EyeMakeup]: r.U.CatalogAsset,
            [t.f.AvatarBackground]: r.U.CatalogAsset,
            [t.f.AvatarLooks]: r.U.CatalogAsset,
            [t.f.Showcase]: r.U.CatalogAsset,
            [t.f.AllCatalogAsset]: r.U.CatalogAsset,
            [t.f.Decal]: r.U.LibraryAsset,
            [t.f.Image]: r.U.LibraryAsset,
            [t.f.Audio]: r.U.LibraryAsset,
            [t.f.Model]: r.U.LibraryAsset,
            [t.f.Mesh]: r.U.LibraryAsset,
            [t.f.MeshPart]: r.U.LibraryAsset,
            [t.f.Plugin]: r.U.LibraryAsset,
            [t.f.Animation]: r.U.LibraryAsset,
            [t.f.FontFamily]: r.U.LibraryAsset,
            [t.f.Video]: r.U.LibraryAsset,
            [t.f.Event]: r.U.Event,
            [t.f.PastEvent]: r.U.Event,
            [t.f.DraftEvent]: r.U.Event,
            [t.f.UpcomingEvent]: r.U.Event,
            [t.f.StorePreviewVideo]: r.U.LibraryAsset,
            [t.f.GamePreviewVideo]: r.U.LibraryAsset,
            [t.f.TextDocument]: r.U.LibraryAsset,
            [t.f.AssetPermissionRequests]: r.U.Game
        },
        E = {
            [r.U.Game]: "experiences",
            [r.U.CatalogAsset]: "catalog",
            [r.U.LibraryAsset]: "library",
            [r.U.Bundle]: "bundle",
            [r.U.Badge]: "badges",
            [r.U.GamePass]: "passes",
            [r.U.DeveloperProduct]: "developer-products",
            [r.U.TranslatorGame]: "experiences",
            [r.U.Places]: "places",
            [r.U.CreatedPlaces]: "places",
            [r.U.Event]: "events",
            [r.U.Notifications]: "notifications",
            [r.U.ExperienceSubscription]: "experience-subscriptions",
            [r.U.Advanced]: "advanced",
            [r.U.AvatarCreationToken]: "avatar-creation-tokens",
            [r.U.ReferralRewards]: "referral-reward-details",
            [r.U.Environment]: "environments",
            [r.U.Look]: "look",
            [r.U.Alert]: "alerts",
            [r.U.Journey]: "analytics/journeys",
            [r.U.DataCapture]: "data-captures"
        },
        M = {
            [r.U.Game]: a.V.gameIcon,
            [r.U.CatalogAsset]: a.V.assetThumbnail,
            [r.U.LibraryAsset]: a.V.assetThumbnail,
            [r.U.Bundle]: a.V.bundleThumbnail,
            [r.U.Badge]: a.V.badgeIcon,
            [r.U.GamePass]: a.V.gamePassIcon,
            [r.U.DeveloperProduct]: a.V.developerProductIcon,
            [r.U.TranslatorGame]: a.V.gameIcon,
            [r.U.Places]: a.V.placeIcon,
            [r.U.CreatedPlaces]: a.V.placeIcon,
            [r.U.Event]: a.V.universeThumbnail,
            [r.U.Notifications]: a.V.assetThumbnail,
            [r.U.ExperienceSubscription]: a.V.assetThumbnail,
            [r.U.Advanced]: a.V.assetThumbnail,
            [r.U.AvatarCreationToken]: a.V.bundleThumbnail,
            [r.U.ReferralRewards]: a.V.assetThumbnail,
            [r.U.Environment]: a.V.universeThumbnail,
            [r.U.Alert]: a.V.universeThumbnail,
            [r.U.Journey]: a.V.universeThumbnail,
            [r.U.DataCapture]: a.V.universeThumbnail,
            [r.U.Look]: a.V.assetThumbnail
        },
        k = {
            [r.U.Game]: a.X.AutoGenerated,
            [r.U.Bundle]: a.X.AutoGenerated,
            [r.U.CatalogAsset]: a.X.PlaceHolder,
            [r.U.LibraryAsset]: a.X.AutoGenerated,
            [r.U.Badge]: a.X.AutoGenerated,
            [r.U.GamePass]: a.X.AutoGenerated,
            [r.U.DeveloperProduct]: a.X.AutoGenerated,
            [r.U.TranslatorGame]: a.X.PlaceHolder,
            [r.U.Places]: a.X.AutoGenerated,
            [r.U.CreatedPlaces]: a.X.AutoGenerated,
            [r.U.Event]: a.X.PlaceHolder,
            [r.U.Notifications]: a.X.AutoGenerated,
            [r.U.ExperienceSubscription]: a.X.AutoGenerated,
            [r.U.Advanced]: a.X.AutoGenerated,
            [r.U.AvatarCreationToken]: a.X.AutoGenerated,
            [r.U.ReferralRewards]: a.X.AutoGenerated,
            [r.U.Environment]: a.X.AutoGenerated,
            [r.U.Look]: a.X.AutoGenerated,
            [r.U.Alert]: a.X.AutoGenerated,
            [r.U.Journey]: a.X.AutoGenerated,
            [r.U.DataCapture]: a.X.AutoGenerated
        },
        T = {
            [t.f.Place]: "Label.Games",
            [t.f.MyExperiences]: "Label.Games",
            [t.f.SharedExperiences]: "Label.Games",
            [t.f.TShirt]: "Label.TShirts",
            [t.f.Shirt]: "Label.Shirts",
            [t.f.Pants]: "Label.Pants",
            [t.f.Hat]: "Label.Hats",
            [t.f.HairAccessory]: "Label.HairAccessories",
            [t.f.FaceAccessory]: "Label.FaceAccessories",
            [t.f.NeckAccessory]: "Label.NeckAccessories",
            [t.f.ShoulderAccessory]: "Label.ShoulderAccessories",
            [t.f.FrontAccessory]: "Label.FrontAccessories",
            [t.f.BackAccessory]: "Label.BackAccessories",
            [t.f.WaistAccessory]: "Label.WaistAccessories",
            [t.f.TShirtAccessory]: "Label.TShirts",
            [t.f.ShirtAccessory]: "Label.Shirts",
            [t.f.PantsAccessory]: "Label.Pants",
            [t.f.JacketAccessory]: "Label.Jackets",
            [t.f.SweaterAccessory]: "Label.Sweaters",
            [t.f.ShortsAccessory]: "Label.ShortsAccessories",
            [t.f.DressSkirtAccessory]: "Label.Skirts",
            [t.f.EmoteAnimation]: "Label.Emote",
            [t.f.EyebrowAccessory]: "Label.EyebrowAccessories",
            [t.f.EyelashAccessory]: "Label.EyelashAccessories",
            [t.f.FaceMakeup]: "Label.FaceMakeupAccessories",
            [t.f.LipMakeup]: "Label.LipMakeupAccessories",
            [t.f.EyeMakeup]: "Label.EyeMakeupAccessories",
            [t.f.AvatarBackground]: "Label.Backgrounds",
            [t.f.AvatarLooks]: "Label.Avatars",
            [t.f.Showcase]: "Label.Showcases",
            [t.f.AllCatalogAsset]: "Label.AllAssetTypes",
            [t.f.Decal]: "Label.Decals",
            [t.f.Image]: "Label.Images",
            [t.f.Audio]: "Label.Audios",
            [t.f.Model]: "Label.Models",
            [t.f.Mesh]: "Label.Meshes",
            [t.f.MeshPart]: "Label.MeshParts",
            [t.f.Plugin]: "Label.Plugins",
            [t.f.FontFamily]: "Label.FontFamily",
            [t.f.Animation]: "Label.Animations",
            [t.f.Video]: "Label.Videos",
            [t.f.Event]: "Label.Events",
            [t.f.PastEvent]: "Label.PastEvents",
            [t.f.DraftEvent]: "Label.DraftEvents",
            [t.f.UpcomingEvent]: "Label.UpcomingEvents",
            [t.f.ShareLink]: "Label.ShareLinks",
            [t.f.Moments]: "Label.Moments",
            [t.f.StorePreviewVideo]: "Label.StorePreviewVideo",
            [t.f.GamePreviewVideo]: "Label.GamePreviewVideo",
            [t.f.TextDocument]: "Label.TextDocuments",
            [t.f.AssetPermissionRequests]: "Label.Requests"
        },
        z = {
            [t.f.Place]: "Label.Games",
            [t.f.MyExperiences]: "Label.Games",
            [t.f.SharedExperiences]: "Label.Games",
            [t.f.TShirt]: "Label.TShirt",
            [t.f.Shirt]: "Label.Shirt",
            [t.f.Pants]: "Label.Pants",
            [t.f.Hat]: "Label.Hat",
            [t.f.HairAccessory]: "Label.HairAccessory",
            [t.f.FaceAccessory]: "Label.FaceAccessory",
            [t.f.NeckAccessory]: "Label.NeckAccessory",
            [t.f.ShoulderAccessory]: "Label.ShoulderAccessory",
            [t.f.FrontAccessory]: "Label.FrontAccessory",
            [t.f.BackAccessory]: "Label.BackAccessory",
            [t.f.WaistAccessory]: "Label.WaistAccessory",
            [t.f.TShirtAccessory]: "Label.TShirt",
            [t.f.ShirtAccessory]: "Label.Shirt",
            [t.f.PantsAccessory]: "Label.Pants",
            [t.f.JacketAccessory]: "Label.Jacket",
            [t.f.SweaterAccessory]: "Label.Sweater",
            [t.f.ShortsAccessory]: "Label.ShortsAccessories",
            [t.f.DressSkirtAccessory]: "Label.Skirt",
            [t.f.EmoteAnimation]: "Label.Emote",
            [t.f.EyebrowAccessory]: "Label.EyebrowAccessory",
            [t.f.EyelashAccessory]: "Label.EyelashAccessory",
            [t.f.FaceMakeup]: "Label.FaceMakeup",
            [t.f.LipMakeup]: "Label.LipMakeup",
            [t.f.EyeMakeup]: "Label.EyeMAkeup",
            [t.f.AvatarBackground]: "Label.AvatarBackground",
            [t.f.AvatarLooks]: "Label.Avatars",
            [t.f.Showcase]: "Label.Showcase",
            [t.f.AllCatalogAsset]: "Label.AllAssetTypes",
            [t.f.Decal]: "Label.Decal",
            [t.f.Image]: "Label.Image",
            [t.f.Audio]: "Label.Audios",
            [t.f.Model]: "Label.Model",
            [t.f.Mesh]: "Label.Mesh",
            [t.f.MeshPart]: "Label.MeshPart",
            [t.f.Plugin]: "Label.Plugin",
            [t.f.Animation]: "Label.Animation",
            [t.f.FontFamily]: "Label.FontFamily",
            [t.f.Video]: "Label.Video",
            [t.f.Event]: "Label.Event",
            [t.f.PastEvent]: "Label.PastEvent",
            [t.f.DraftEvent]: "Label.DraftEvent",
            [t.f.UpcomingEvent]: "Label.UpcomingEvent",
            [t.f.ShareLink]: "Label.ShareLink",
            [t.f.Moments]: "Label.Moments",
            [t.f.StorePreviewVideo]: "Label.StorePreviewVideo",
            [t.f.GamePreviewVideo]: "Label.GamePreviewVideo",
            [t.f.TextDocument]: "Label.TextDocument",
            [t.f.AssetPermissionRequests]: "Label.Requests"
        },
        G = {
            [r.U.Game]: "Label.Games",
            [r.U.CatalogAsset]: "Label.AvatarItems",
            [r.U.Bundle]: "Label.AvatarItem",
            [r.U.LibraryAsset]: "Label.DevelopmentItems",
            [r.U.Badge]: "Label.Badges",
            [r.U.GamePass]: "Label.GamePasses",
            [r.U.DeveloperProduct]: "Label.DeveloperProducts",
            [r.U.TranslatorGame]: "Label.TranslatorGame",
            [r.U.Places]: "Label.Places",
            [r.U.CreatedPlaces]: "Label.Places",
            [r.U.Event]: "Label.Events",
            [r.U.Notifications]: "Label.Notifications",
            [r.U.ExperienceSubscription]: "Label.Subscriptions",
            [r.U.Advanced]: "Header.Title",
            [r.U.AvatarCreationToken]: "Label.AvatarCreationTokens",
            [r.U.ReferralRewards]: "Label.ReferralRewards",
            [r.U.Environment]: "Label.Environments",
            [r.U.Look]: "Label.Looks",
            [r.U.Alert]: "Heading.Alerts",
            [r.U.Journey]: "Heading.Journeys",
            [r.U.DataCapture]: "Heading.DataCaptures"
        },
        w = {
            [r.U.Game]: "Label.Game",
            [r.U.CatalogAsset]: "Label.AvatarItem",
            [r.U.Bundle]: "Label.AvatarItem",
            [r.U.LibraryAsset]: "Label.DevelopmentItem",
            [r.U.Badge]: "Label.Badge",
            [r.U.GamePass]: "Label.GamePass",
            [r.U.DeveloperProduct]: "Label.DeveloperProduct",
            [r.U.TranslatorGame]: "Label.TranslatorGame",
            [r.U.Places]: "Label.Place",
            [r.U.CreatedPlaces]: "Label.Places",
            [r.U.Event]: "Label.Event",
            [r.U.Notifications]: "Label.Notifications",
            [r.U.ExperienceSubscription]: "Label.Subscription",
            [r.U.Advanced]: "Header.Title",
            [r.U.AvatarCreationToken]: "Label.Token",
            [r.U.ReferralRewards]: "Label.ReferralRewards",
            [r.U.Environment]: "Label.Environment",
            [r.U.Look]: "Label.Looks",
            [r.U.Alert]: "Heading.Alert",
            [r.U.Journey]: "Heading.Journey",
            [r.U.DataCapture]: "Heading.DataCapture"
        },
        R = {
            [r.U.Game]: "Heading.Game",
            [r.U.CatalogAsset]: "Heading.AvatarItem",
            [r.U.Bundle]: "Heading.AvatarItem",
            [r.U.LibraryAsset]: "Heading.DevelopmentItem",
            [r.U.Badge]: "Heading.Badge",
            [r.U.GamePass]: "Heading.Pass",
            [r.U.DeveloperProduct]: "Heading.DeveloperProduct",
            [r.U.TranslatorGame]: "Heading.TranslatorGame",
            [r.U.Places]: "Heading.Place",
            [r.U.CreatedPlaces]: "Heading.Place",
            [r.U.Event]: "Heading.Event",
            [r.U.Notifications]: "Heading.Notifications.CreateContent",
            [r.U.ExperienceSubscription]: "Heading.Subscription",
            [r.U.Advanced]: "Header.Title",
            [r.U.AvatarCreationToken]: "Label.AvatarCreationToken",
            [r.U.ReferralRewards]: "Heading.ReferralRewards",
            [r.U.Environment]: "Heading.Environment",
            [r.U.Look]: "Heading.Looks",
            [r.U.Alert]: "Heading.Alert",
            [r.U.Journey]: "Heading.Journey",
            [r.U.DataCapture]: "Heading.DataCapture"
        },
        H = {
            [r.U.Game]: null,
            [r.U.CatalogAsset]: null,
            [r.U.Bundle]: null,
            [r.U.LibraryAsset]: null,
            [r.U.Badge]: "badges/create",
            [r.U.GamePass]: "passes/create",
            [r.U.DeveloperProduct]: "developer-products/create",
            [r.U.ReferralRewards]: "referral-reward-details/create",
            [r.U.TranslatorGame]: null,
            [r.U.Places]: null,
            [r.U.CreatedPlaces]: null,
            [r.U.Event]: "events/create",
            [r.U.Notifications]: null,
            [r.U.ExperienceSubscription]: "experience-subscriptions/create",
            [r.U.Advanced]: null,
            [r.U.AvatarCreationToken]: "avatar-creation-tokens/create",
            [r.U.Environment]: "environments/create",
            [r.U.Look]: "looks/create",
            [r.U.Alert]: "alerts/create",
            [r.U.Journey]: "analytics/journeys/create",
            [r.U.DataCapture]: "observability/data-captures/create"
        },
        F = {
            [r.U.Game]: null,
            [r.U.CatalogAsset]: null,
            [r.U.Bundle]: null,
            [r.U.LibraryAsset]: null,
            [r.U.Badge]: "badges/reorder",
            [r.U.ReferralRewards]: null,
            [r.U.GamePass]: null,
            [r.U.DeveloperProduct]: null,
            [r.U.TranslatorGame]: null,
            [r.U.Places]: null,
            [r.U.CreatedPlaces]: null,
            [r.U.Event]: null,
            [r.U.Notifications]: null,
            [r.U.ExperienceSubscription]: null,
            [r.U.Advanced]: null,
            [r.U.AvatarCreationToken]: null,
            [r.U.Environment]: null,
            [r.U.Look]: null,
            [r.U.Alert]: null,
            [r.U.Journey]: null,
            [r.U.DataCapture]: null
        },
        B = {
            [r.U.Badge]: i,
            [r.U.DeveloperProduct]: s,
            [r.U.GamePass]: c,
            [r.U.CatalogAsset]: m,
            [r.U.ExperienceSubscription]: b,
            [r.U.AvatarCreationToken]: D,
            [r.U.Look]: void 0
        };
    e.s(["l", 0, "rejected", "Z", 0, "fulfilled", "M", 0, T, "K", 0, x, "b", 0, z, "w", 0, G, "r", 0, H, "n", 0, B, "m", 0, w, "e", 0, E, "Y", 0, F, "I", 0, k, "x", 0, R, "j", 0, M, "A", 0, 3e3, "h", 0, -1], 759283)
}, 307529, e => {
    "use strict";
    var a, t = ((a = t || {}).Place = "Place", a.MyExperiences = "MyExperiences", a.SharedExperiences = "SharedExperiences", a.TShirt = "TShirt", a.Shirt = "Shirt", a.Pants = "Pants", a.Hat = "Hat", a.HairAccessory = "HairAccessory", a.FaceAccessory = "FaceAccessory", a.NeckAccessory = "NeckAccessory", a.ShoulderAccessory = "ShoulderAccessory", a.FrontAccessory = "FrontAccessory", a.BackAccessory = "BackAccessory", a.WaistAccessory = "WaistAccessory", a.TShirtAccessory = "TShirtAccessory", a.ShirtAccessory = "ShirtAccessory", a.PantsAccessory = "PantsAccessory", a.JacketAccessory = "JacketAccessory", a.SweaterAccessory = "SweaterAccessory", a.ShortsAccessory = "ShortsAccessory", a.DressSkirtAccessory = "DressSkirtAccessory", a.EyebrowAccessory = "EyebrowAccessory", a.EyelashAccessory = "EyelashAccessory", a.FaceMakeup = "FaceMakeup", a.LipMakeup = "LipMakeup", a.EyeMakeup = "EyeMakeup", a.AvatarBackground = "AvatarBackground", a.AvatarLooks = "AvatarLooks", a.Showcase = "Showcase", a.Decal = "Decal", a.Image = "Image", a.Audio = "Audio", a.Model = "Model", a.Mesh = "Mesh", a.MeshPart = "MeshPart", a.Plugin = "Plugin", a.EmoteAnimation = "EmoteAnimation", a.Animation = "Animation", a.Video = "Video", a.TextDocument = "TextDocument", a.Event = "Event", a.UpcomingEvent = "UpcomingEvent", a.DraftEvent = "DraftEvent", a.PastEvent = "PastEvent", a.FontFamily = "FontFamily", a.ShareLink = "ShareLink", a.Moments = "Moments", a.StorePreviewVideo = "StorePreviewVideo", a.GamePreviewVideo = "GamePreviewVideo", a.AllCatalogAsset = "All", a.AssetPermissionRequests = "AssetPermissionRequests", a);
    e.s(["f", 0, t])
}, 251622, e => {
    "use strict";
    var a, t = ((a = t || {}).Game = "Game", a.Bundle = "Bundle", a.CatalogAsset = "CatalogAsset", a.LibraryAsset = "LibraryAsset", a.GamePass = "Pass", a.Badge = "Badge", a.DeveloperProduct = "DeveloperProduct", a.TranslatorGame = "TranslatorGame", a.Places = "Places", a.CreatedPlaces = "CreatedPlaces", a.Event = "Event", a.Notifications = "Notifications", a.ExperienceSubscription = "Subscription", a.Advanced = "Advanced", a.AvatarCreationToken = "AvatarCreationToken", a.ReferralRewards = "ReferralRewards", a.Environment = "Environment", a.Look = "Look", a.Alert = "Alert", a.Journey = "Journey", a.DataCapture = "DataCapture", a);
    let r = Object.values(t);
    e.s(["U", 0, t, "T", 0, e => r.includes(e)])
}, 220311, e => {
    "use strict";
    var a, t = ((a = t || {}).Home = "CreatorDashboard.Home", a.RoadMap = "CreatorDashboard.RoadMap", a.Features = "CreatorDashboard.Features", a.Landing = "CreatorDashboard.Landing", a.Navigation = "CreatorDashboard.Navigation", a.Metadata = "CreatorDashboard.Metadata", a.LogIn = "CreatorDashboard.LogIn", a.SignUp = "CreatorDashboard.SignUp", a.DevEx = "CreatorDashboard.DevEx", a.Wallet = "CreatorDashboard.Wallet", a.TaxDocumentation = "CreatorDashboard.TaxDocumentation", a.Controls = "CreatorDashboard.Controls", a.Error = "CreatorDashboard.Error", a.Creations = "CreatorDashboard.Creations", a.AgreementsManager = "CreatorDashboard.AgreementsManager", a.AssetTypes = "CreatorDashboard.AssetTypes", a.DevStatsGame = "CreatorDashboard.DevStatsGame", a.DevStatsExport = "CreatorDashboard.DevStatsExport", a.DevStatsPremium = "CreatorDashboard.EngagementPayout", a.DeveloperQuestionnaire = "CreatorDashboard.DeveloperQuestionnaire", a.Analytics = "CreatorDashboard.Analytics", a.AudienceReach = "CreatorDashboard.AudienceReach", a.ExperienceDetails = "Feature.ExperienceDetails", a.ExperienceAlerts = "CreatorDashboard.ExperienceAlerts", a.ImmersiveAdsAnalytics = "CreatorDashboard.ImmersiveAdsAnalytics", a.AdsUnifiedAttribution = "CreatorDashboard.AdsUnifiedAttribution", a.Insights = "CreatorDashboard.Insights", a.AvatarAnalytics = "CreatorDashboard.AvatarAnalytics", a.StoreAnalytics = "CreatorDashboard.StoreAnalytics", a.ShareLinkAnalytics = "CreatorDashboard.ShareLinkAnalytics", a.ComputeTelemetry = "CreatorDashboard.ComputeTelemetry", a.GameLocalization = "CreatorDashboard.GameLocalization", a.GameLocalizationLanguages = "CreatorDashboard.GameLocalizationLanguages", a.GameLocalizationReports = "CreatorDashboard.GameLocalizationReports", a.GameLocalizationSettings = "CreatorDashboard.GameLocalizationSettings", a.GameLocalizationTranslators = "CreatorDashboard.GameLocalizationTranslators", a.GameLocalizationTableManagement = "CreatorDashboard.GameLocalizationTableManagement", a.GameTranslation = "CreatorDashboard.GameTranslation", a.GameInfoTranslation = "CreatorDashboard.GameInfoTranslation", a.GameStringTranslation = "CreatorDashboard.GameStringTranslation", a.GameImageTranslation = "CreatorDashboard.GameImageTranslation", a.GameProductTranslation = "CreatorDashboard.GameProductTranslation", a.ConfigureItem = "CreatorDashboard.ConfigureItem", a.OpenCloud = "CreatorDashboard.OpenCloud", a.OAuth = "CreatorDashboard.OAuth", a.ScopeSystem = "CreatorDashboard.ScopeSystem", a.AgreementsUpdate = "CreatorDashboard.AgreementsUpdate", a.AssetAnalytics = "CreatorDashboard.AssetAnalytics", a.UniverseConfigAndExperimentation = "CreatorDashboard.UniverseConfigAndExperimentation", a.Table = "CreatorDashboard.Table", a.TranslatorPortal = "CreatorDashboard.TranslatorPortal", a.Badges = "CreatorDashboard.Badges", a.DeveloperProducts = "CreatorDashboard.DeveloperProducts", a.SocialLinks = "CreatorDashboard.SocialLinks", a.Updates = "CreatorDashboard.Updates", a.Places = "CreatorDashboard.Places", a.PlaceThumbnails = "CreatorDashboard.PlaceThumbnails", a.GenreType = "CreatorDashboard.GenreType", a.AssetUpload = "CreatorDashboard.AssetUpload", a.AssetPermissions = "CreatorDashboard.AssetPermissions", a.Access = "CreatorDashboard.Access", a.Secrets = "CreatorDashboard.Secrets", a.PlaceAccess = "CreatorDashboard.PlaceAccess", a.Passes = "CreatorDashboard.Passes", a.ActivityFeed = "CreatorDashboard.ActivityFeed", a.VersionHistory = "CreatorDashboard.VersionHistory", a.Notifications = "CreatorDashboard.Notifications", a.DeveloperItem = "CreatorDashboard.DeveloperItem", a.Settings = "CreatorDashboard.Settings", a.SendrNotificationPreferences = "Notifications.Preferences", a.CloudServices = "CreatorDashboard.CloudServices", a.Community = "CreatorDashboard.Community", a.Preferences = "CreatorDashboard.Preferences", a.ExperienceSubscriptions = "CreatorDashboard.DeveloperSubscriptions", a.Commerce = "CreatorDashboard.Commerce", a.CreatorAccount = "CreatorDashboard.CreatorAccount", a.Advanced = "CreatorDashboard.Advanced", a.RightsPortal = "CreatorDashboard.RightsPortal", a.Transactions = "CreatorDashboard.Transactions", a.DataCollection = "CreatorDashboard.DataCollection", a.DataCollectionSettings = "CreatorDashboard.DataCollectionSettings", a.DataCollectionTerms = "CreatorDashboard.DataCollectionTerms", a.MarketplaceOnboarding = "CreatorDashboard.MarketplaceOnboarding", a.Organization = "CreatorDashboard.Organization", a.CommunicationSettings = "CreatorDashboard.CommunicationSettings", a.UnifiedNavigation = "CreatorDocumentation.Navigation", a.DeveloperLanding = "CreatorDashboard.DeveloperLanding", a.Payouts = "CreatorDashboard.Payouts", a.RevenueShareAgreements = "CreatorDashboard.RevenueShareAgreements", a.DataSharingSettingsV2 = "CreatorDashboard.DataSharingSettingsV2", a.PriceOptimization = "CreatorDashboard.PriceOptimization", a.SafetyControls = "CreatorDashboard.SafetyControls", a.AntiCheat = "CreatorDashboard.AntiCheat", a.ShareLinksManagement = "CreatorDashboard.ShareLinksManagament", a.ShareLinkPromo = "CreatorDashboard.ShareLinkPromo", a.FiatPaidAccess = "CreatorDashboard.FiatPaidAccess", a.PublicPublish = "CreatorDashboard.PublicReach", a.Genres = "Experience.Genre", a.OwnershipTransfer = "CreatorDashboard.OwnershipTransfer", a.DocsAssistant = "Feature.QNAB", a.AssetPrivacy = "CreatorDashboard.AssetPrivacy", a.AssetDraftStatus = "CreatorDashboard.AssetDraftStatus", a.AffiliateProgram = "CreatorDashboard.AffiliateProgram", a.PlayerFeedback = "CreatorDashboard.PlayerFeedback", a.RegionalPricing = "CreatorDashboard.RegionalPricing", a.AnalyticsAssistant = "CreatorDashboard.AnalyticsAssistant", a.Matchmaking = "CreatorDashboard.CustomMatchmaking", a.Licenses = "CreatorDashboard.Licenses", a.Permissions = "CreatorDashboard.Permissions", a.ReferralRewards = "CreatorDashboard.ReferralRewards", a.DynamicPriceCheck = "CreatorDashboard.DynamicPriceCheck", a.NotApproved = "Feature.NotApproved", a.Moderation = "Feature.Moderation", a.AppealsPortal = "Feature.AppealsPortal", a.DashboardModeration = "CreatorDashboard.Moderation", a.Environments = "CreatorDashboard.Environments", a.PageTitles = "CreatorDashboard.PageTitles", a.CreatorRewards = "CreatorDashboard.CreatorRewards", a.CreatorRewardsLanding = "CreatorDashboard.CreatorRewardsLanding", a.ExperienceReleases = "CreatorDashboard.ExperienceReleases", a.Variants = "CreatorDashboard.Variants", a.ServerManagement = "CreatorDashboard.ServerManagement", a.Safety = "CreatorDashboard.Safety", a.CommonUIControls = "CommonUI.Controls", a.CommonUIMessages = "CommonUI.Messages", a.Taxonomy = "CreatorDashboard.Taxonomy", a.RecommendationService = "CreatorDashboard.RecommendationService", a.DataStoresManager = "CreatorDashboard.DataStoresManager", a.AccessPolicy = "CreatorDashboard.AccessPolicy", a.Groups = "Feature.Groups", a.GroupManagement = "Feature.GroupManagement", a.Privacy = "Feature.Privacy", a.ManagedPricing = "CreatorDashboard.ManagedPricing", a.HardCodedPrices = "CreatorDashboard.HardCodedPrices", a.SocialLinksAgeVerificationUpsell = "Feature.SocialLinks", a.PurchaseError = "IAPExperience.PurchaseError", a.TalentHubV2 = "CreatorDashboard.TalentHubV2", a.Leaderboards = "CreatorDashboard.Leaderboards", a.PersonalizedShop = "CreatorDashboard.PersonalizedShop", a.PresetChat = "CreatorDashboard.PresetChat", a.Publishing = "CreatorDashboard.Publishing", a.ItemModel = "Feature.ItemModel", a.ProductTrials = "CreatorDashboard.ProductTrials", a.ComputeFunctions = "CreatorDashboard.ComputeFunctions", a.AnalyticsObservability = "CreatorDashboard.AnalyticsObservability", a);
    e.s(["f", 0, t])
}, 881670, e => {
    "use strict";
    var a = e.i(220311);
    e.s(["f", () => a.f])
}, 726474, e => {
    "use strict";
    var a = e.i(894432),
        t = e.i(307529),
        r = e.i(251622);
    let o = "".concat("https://create.roblox.com", "/store"),
        n = "".concat("https://create.roblox.com", "/docs"),
        s = {
            [a.C.Model]: "models",
            [a.C.Plugin]: "plugins",
            [a.C.Audio]: "audio",
            [a.C.FontFamily]: "fonts",
            [a.C.Decal]: "decals",
            [a.C.MeshPart]: "meshParts",
            [a.C.Video]: "videos",
            [a.C.Animation]: "",
            [a.C.Music]: "",
            [a.C.SoundEffect]: "",
            [a.C.UnknownAudio]: "",
            [a.C.Package]: "",
            [a.C.SharedPackage]: ""
        },
        i = (e, a) => "/dashboard/creations/experiences/".concat(e).concat(a ? "/observability" : "", "/server-management"),
        c = /^\.{1,2}$/,
        l = /^(?:%2E){1,2}$/i,
        d = e => c.test(e) ? e.replaceAll(".", "%252E") : encodeURIComponent(e),
        u = {
            getUrl: (e, a, t) => {
                let r = new URLSearchParams({
                    ...e ? {
                        groupId: e
                    } : {},
                    ...a ? {
                        assetType: a
                    } : {},
                    ...t ? {
                        activeTab: t
                    } : {}
                }).toString();
                return "/dashboard/creations".concat(r.length > 0 ? "?" : "").concat(r)
            },
            getConfigureItemUrl: (e, a) => {
                switch (a) {
                    case r.U.Game:
                        return u.getConfigureExperienceUrl(e);
                    case r.U.Bundle:
                        return u.getConfigureBundlePath(e);
                    case r.U.CatalogAsset:
                        return u.getConfigureAvatarItemsUrl(e);
                    default:
                        throw Error("Unsupported item type ".concat(String(a)))
                }
            },
            getExperienceOverviewUrl: e => "/dashboard/creations/experiences/".concat(e, "/overview"),
            getConfigureBundlePath: e => "/dashboard/creations/bundle/".concat(e, "/configure"),
            getConfigureExperienceUrl: e => "/dashboard/creations/experiences/".concat(e, "/configure"),
            configureCreatorStoreItemBasePath: "/dashboard/creations/store/",
            getConfigureCreatorStoreItemUrl: e => "".concat(u.configureCreatorStoreItemBasePath).concat(e, "/configure"),
            getConfigureAvatarItemsUrl: e => "/dashboard/creations/catalog/".concat(e, "/configure"),
            getConfigureDeveloperProductUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/developer-products/").concat(a, "/configure"),
            getCreateDeveloperProductUrl: e => "/dashboard/creations/experiences/".concat(e, "/developer-products/create"),
            getConfigurePassUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/passes/").concat(a, "/configure"),
            getConfigurePassSalesUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/passes/").concat(a, "/sales"),
            getCreatePassUrl: e => "/dashboard/creations/experiences/".concat(e, "/passes/create"),
            getConfigureExperienceSubscriptionUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/experience-subscriptions/").concat(a, "/configure"),
            getCreateExperienceSubscriptionUrl: e => "/dashboard/creations/experiences/".concat(e, "/experience-subscriptions/create"),
            getUserBansUrl: e => "/dashboard/creations/experiences/".concat(e, "/safety/bans"),
            getAddUsersToBanUrl: e => "/dashboard/creations/experiences/".concat(e, "/safety/bans/add"),
            getAntiCheatUrl: e => "/dashboard/creations/experiences/".concat(e, "/safety/anti-cheat"),
            getIssuesAndAppealsUrl: e => "/dashboard/creations/experiences/".concat(e, "/safety/issues-and-appeals"),
            getGameViolationUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/safety/issues-and-appeals/").concat(encodeURIComponent(a)),
            getAnalyticsOverviewUrl: () => "/dashboard/analytics",
            getAnalyticsUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics"),
            getAnalyticsPerformanceUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/performance"),
            getAnalyticsPerformanceClientUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/performance?tab=client"),
            getAnalyticsEngagementUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/engagement"),
            getAnalyticsFunnelsUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/funnels"),
            getAnalyticsEconomyUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/economy"),
            getAnalyticAcquisitionUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/acquisition"),
            getAnalyticAcquisitionHomeRecommendationsUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/acquisition?tab=homeRecommendations"),
            getAnalyticsConfigsUrl: e => "/dashboard/creations/experiences/".concat(e, "/configs"),
            getAnalyticsConfigsCreateUrl: e => "/dashboard/creations/experiences/".concat(e, "/configs/config-create"),
            getAnalyticsErrorsUrls: e => "/dashboard/creations/experiences/".concat(e, "/analytics/errors"),
            getAnalyticsExploreUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/explore"),
            getAnalyticsAgentUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/agent"),
            getAnalyticsJourneysUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/journeys"),
            getAnalyticsJourneysCreateUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/journeys/create"),
            getAnalyticsJourneysEditUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/analytics/journeys/edit?journeyName=").concat(encodeURIComponent(a)),
            getAnalyticsJourneysViewUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/analytics/journeys/view?filter_JourneyName=").concat(encodeURIComponent(a)),
            getBundleAnalyticsUrl: function(e) {
                let a = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Last7Days";
                return "/dashboard/creations/bundle/".concat(e, "/analytics?rangeType=").concat(a)
            },
            getCatalogAnalyticsUrl: function(e) {
                let a = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Last7Days";
                return "/dashboard/creations/catalog/".concat(e, "/analytics?rangeType=").concat(a)
            },
            getPlaceThumbnailsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/places/").concat(a, "/thumbnails"),
            getPlaceVideosUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/places/").concat(a, "/videos"),
            getPlaceIconUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/places/").concat(a, "/icon"),
            getExperienceAlertCreateUrl: e => "/dashboard/creations/experiences/".concat(e, "/alerts/create"),
            getExperienceAlertConfigureUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/alerts/").concat(a, "/configure"),
            getExperienceAlertsUrl: e => "/dashboard/creations/experiences/".concat(e, "/alerts"),
            getExperienceWebhooksUrl: e => "/dashboard/creations/experiences/".concat(e, "/webhooks"),
            getExperimentsUrl: e => "/dashboard/creations/experiences/".concat(e, "/experiments"),
            getUploadUrl: function() {
                let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : t.f.TShirt;
                return "/dashboard/creations/upload?assetType=".concat(e)
            },
            getDevexUrl: () => "/dashboard/devex",
            getBillingStatementUrl: e => "/dashboard/summary/".concat(e),
            getServiceActivityUrl: () => "/dashboard/billing",
            getMonetizationOverviewUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/overview"),
            getMonetizationDeveloperProductsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/developer-products"),
            getMonetizationDeveloperProductsAnalyticsTabUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/developer-products?tab=Analytics"),
            getMonetizationDeveloperProductsExternalPurchaseSettingsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/developer-products/external-purchase-settings"),
            getMonetizationPassesUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/passes"),
            getMonetizationPassesAnalyticsTabUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/passes?tab=Analytics"),
            getMonetizationAvatarItemsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/avatar-items"),
            getMonetizationAvatarItemsAnalyticsTabUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/avatar-items?tab=Analytics"),
            getMonetizationSubscriptionsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/subscriptions"),
            getMonetizationSubscriptionsAnalyticsTabUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/subscriptions?tab=Analytics"),
            getMonetizationSubscriptionsHistoryTabUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/subscriptions?tab=History"),
            getMonetizationCommerceUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/commerce"),
            getMonetizationCommerceCreateProductUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/commerce/create-products"),
            getMonetizationImmersiveAdsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/immersive-ads"),
            getMonetizationImmersiveAdsCreatePlacementUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/immersive-ads/create-placement"),
            getMonetizationImmersiveAdsEditPlacementUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/monetization/immersive-ads/placements/").concat(a, "/edit"),
            getMonetizationCreatorRewardsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/creator-rewards"),
            getMonetizationBountyPayoutsUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/roblox-plus"),
            getMonetizationAvatarCreationTokensUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/avatar-creation-tokens"),
            getConfigureAvatarCreationTokenUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/avatar-creation-tokens/").concat(a, "/configure"),
            getMonetizationPriceOptimizationUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/price-optimization"),
            getMonetizationDynamicPriceCheckUrl: function(e) {
                let a = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    t = new URLSearchParams(a).toString();
                return "/dashboard/creations/experiences/".concat(e, "/monetization/price-check").concat(t.length > 0 ? "?".concat(t) : "")
            },
            getManagedPricingUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/monetization/managed-pricing").concat(a ? "?tab=".concat(a) : ""),
            getManagedPricingEventDetailsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/monetization/managed-pricing/events/").concat(a, "/details"),
            getMonetizationHardCodedPricesUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/hard-coded-prices"),
            getPersonalizedShopsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/monetization/shop").concat(a ? "?tab=".concat(a) : ""),
            getDeveloperProductPurchasesBlockedUrl: e => "/dashboard/creations/experiences/".concat(e, "/monetization/shop/developer-product-purchases-blocked"),
            getSellerOnboardingUrl: () => "/settings/eligibility/priced-assets",
            getTranslatorPortalUrl: () => "/dashboard/translator-portal",
            getAudioDistributionOnboardingUrl: () => "/settings/eligibility/audio-distribution",
            getCreateGroupUrl: () => "/dashboard/group/create",
            getGroupProfileUrl: e => {
                let a = new URLSearchParams({
                    groupId: e
                }).toString();
                return "/dashboard/group/profile".concat(a.length > 0 ? "?" : "").concat(a)
            },
            getRightsManagerAssetUrl: e => "/dashboard/rights-manager/accounts/contents/asset/".concat(e),
            getCustomMatchmakingDashboardUrl: e => "/dashboard/creations/experiences/".concat(e, "/matchmaking"),
            getCustomMatchmakingConfigurationDashboardUrl: e => "/dashboard/creations/experiences/".concat(e, "/matchmaking?activeTab=Configuration"),
            getCustomMatchmakingAttributesDashboardUrl: e => "/dashboard/creations/experiences/".concat(e, "/matchmaking?activeTab=Attributes"),
            getCustomMatchmakingAnalyticsDashboardUrl: e => "/dashboard/creations/experiences/".concat(e, "/matchmaking?activeTab=Analytics"),
            getCustomMatchmakingConfigurationCreationUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/matchmaking/create-configuration/").concat(a),
            getCustomMatchmakingEditConfigurationUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/matchmaking/edit-configuration/").concat(a),
            getCustomMatchmakingAttributeCreationUrl: e => "/dashboard/creations/experiences/".concat(e, "/matchmaking/create-attribute"),
            getCustomMatchmakingEditServerAttributeUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/matchmaking/edit-server-attribute/").concat(a),
            getCustomMatchmakingEditPlayerAttributeUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/matchmaking/edit-player-attribute/").concat(a),
            getLocalizationUrl: e => "/dashboard/creations/experiences/".concat(e, "/localization"),
            getDataStoresManagerUrl: e => "/dashboard/creations/experiences/".concat(e, "/analytics/data-stores"),
            getExtendedServicesUnlock: e => "/dashboard/creations/experiences/".concat(e, "/extended-services"),
            getPaymentsUrl: () => "/dashboard/payments",
            getServerManagementUrl: function(e) {
                let a = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return i(e, a)
            },
            getServerManagementServersUrl: function(e, a) {
                let t = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = arguments.length > 3 ? arguments[3] : void 0,
                    o = "".concat(i(e, t), "/").concat(a, "/servers");
                if (!r || 0 === r.length) return o;
                let n = new URLSearchParams;
                return n.set("serverStatus", r.join(",")), "".concat(o, "?").concat(n.toString())
            },
            getServerManagementDetailsUrl: function(e, a, t) {
                let r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                    o = arguments.length > 4 ? arguments[4] : void 0,
                    n = arguments.length > 5 ? arguments[5] : void 0,
                    s = new URLSearchParams;
                (null != o || null != n) && s.set("logRange", "custom"), null != o && s.set("logStart", String(o)), null != n && s.set("logEnd", String(n));
                let c = s.toString();
                return "".concat(i(e, r), "/").concat(a, "/servers/").concat(t, "/details").concat(c ? "?".concat(c) : "")
            },
            getClientSessionsUrl: (e, a) => {
                let t = "/dashboard/creations/experiences/".concat(e, "/observability/client-sessions");
                return void 0 === a ? t : "".concat(t, "?filter_ExitReason=").concat(encodeURIComponent(a))
            },
            getClientSessionDetailsUrl: (e, a, t) => {
                let r = "/dashboard/creations/experiences/".concat(e, "/observability/client-sessions/").concat(a);
                return void 0 === t ? r : "".concat(r, "?timestamp=").concat(t)
            },
            getObservabilityServerJobUrl: (e, a, t) => {
                let r = "/dashboard/creations/experiences/".concat(e, "/observability/server-jobs/").concat(a);
                return void 0 === t ? r : "".concat(r, "?timestamp=").concat(t)
            },
            getObservabilityDataCapturesUrl: e => "/dashboard/creations/experiences/".concat(e, "/observability/data-captures"),
            getObservabilityDataCaptureCreateUrl: e => "/dashboard/creations/experiences/".concat(e, "/observability/data-captures/create"),
            getObservabilityDataCaptureEditUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/observability/data-captures/").concat(d(a), "/edit"),
            getPlayerSupportUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/player-support").concat(a ? "/".concat(a) : ""),
            getComputeFunctionsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/compute-functions").concat(null != a ? "?assetId=".concat(a) : ""),
            getCreateComputeFunctionUrl: e => "/dashboard/creations/experiences/".concat(e, "/compute-functions/create-compute-function"),
            getComputeFunctionInvocationsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/compute-functions/").concat(a, "/invocations"),
            getComputeFunctionInvocationLogsUrl: (e, a, t) => "/dashboard/creations/experiences/".concat(e, "/compute-functions/").concat(a, "/invocations/").concat(encodeURIComponent(t))
        };
    e.s(["creatorStore", 0, {
        getUrl: () => o,
        getAssetUrl: e => "".concat(o, "/asset/").concat(e),
        getSearchUrl: (e, a) => {
            if ("" !== s[e]) return "".concat(o, "/").concat(s[e], "?keyword=").concat(encodeURIComponent(a));
            throw Error("Unsupported search asset type ".concat(e))
        }
    }, "dashboard", 0, u, "decodeDataCaptureKeyPathSegment", 0, e => l.test(e) ? e.replaceAll(/%2E/gi, ".") : e, "developerForum", 0, {
        getBaseUrl: () => "https://devforum.roblox.com",
        getPublicSfxAnnouncementPath: () => "/t/public-sound-effects-upload-are-now-available-for-creators/2980704"
    }, "docs", 0, {
        getUrl: () => n,
        getAiDataSharingUrl: () => "".concat(n, "/ai-data-sharing"),
        getBadgesPublishingUrl: () => "".concat(n, "/production/publishing/badges"),
        getExperiencesPublishingUrl: () => "".concat(n, "/production/publishing/publishing-experiences-and-places"),
        getCrossServerChatUrl: () => "".concat(n, "/chat/cross-server-chat"),
        getStrongLanguageUrl: () => "".concat(n, "/projects/configure-games#allow-strong-language"),
        getSellingOnCreatorStoreUrl: () => "".concat(n, "/production/creator-store#distribute-and-sell-assets"),
        getPassesMonetizationUrl: () => "".concat(n, "/production/monetization/game-passes"),
        getDeveloperProductsMonetizationUrl: () => "".concat(n, "/production/monetization/developer-products"),
        getDeveloperProductsExternalPurchaseSettingsMonetizationUrl: () => "".concat(n, "/production/monetization/developer-products#outside-your-experience"),
        getExternalEligibilityReferenceUrl: () => "".concat(n, "/reference/engine/classes/MarketplaceService#ProcessReceipt"),
        getSubscriptionsMonetizationUrl: () => "".concat(n, "/production/monetization/subscriptions"),
        getSubscriptionsMonetizationAnalyticsUrl: () => "".concat(n, "/production/monetization/subscriptions#subscription-analytics"),
        getPriceOptimizationMonetizationUrl: () => "".concat(n, "/production/monetization/price-optimization"),
        getDynamicPriceCheckMonetizationUrl: () => "".concat(n, "/production/monetization/price-optimization#using-the-dynamic-price-check-tool"),
        getRegionalPricingMonetizationUrl: () => "".concat(n, "/production/monetization/regional-pricing"),
        getPriceLevelsApiMonetizationUrl: () => "".concat(n, "/production/monetization/regional-pricing#protect-your-trades-and-gifts"),
        getManagedPricingMonetizationUrl: () => "".concat(n, "/production/monetization/managed-pricing"),
        getPersonalizedShopsMonetizationUrl: () => "".concat(n, "/production/monetization/shop"),
        getImmersiveAdsMonetizationUrl: () => "".concat(n, "/production/monetization/immersive-ads"),
        getRewardedVideoUrl: () => "".concat(n, "/production/promotion/rewarded-video-ads"),
        getKidsAndSelectPublishingUrl: () => "".concat(n, "/production/publishing/kids-and-select"),
        getExperienceDetailsPageRewardedAdsUrl: () => "".concat(n, "/production/monetization/immersive-ads"),
        getCreatorStorePublishingUrl: () => "".concat(n, "/production/creator-store#distribute-and-sell-assets"),
        getDecalReferenceUrl: () => "".concat(n, "/reference/engine/classes/Decal"),
        getIntegrityServiceReferenceUrl: () => "".concat(n, "/reference/engine/classes/IntegrityService"),
        getOpenCloudReferenceUrl: () => "".concat(n, "/reference/cloud"),
        getAudioAssetsUrl: () => "".concat(n, "/building-and-visuals/audio/audio-assets"),
        getAssetsUrl: () => "".concat(n, "/projects/assets"),
        getClassicClothingUrl: () => "".concat(n, "/avatar/accessories/classic-clothing"),
        getEarningOnRobloxUrl: () => "".concat(n, "/production/earning-on-roblox"),
        getSettingUpStudioUrl: () => "".concat(n, "/studio/setup"),
        getStudioUrl: () => "".concat(n, "/studio"),
        getPlatformUrl: () => "".concat(n, "/platform"),
        getAnalyticsUrl: () => "".concat(n, "/production/analytics"),
        getAnalyticsErrorReportUrl: () => "".concat(n, "/production/analytics/error-report"),
        getAnalyticsJourneyEventsUrl: () => "".concat(n, "/production/analytics/journey-events"),
        getUnityGuideUrl: () => "".concat(n, "/unity"),
        getUnrealGuideUrl: () => "".concat(n, "/unreal"),
        getEventsPlatformUrl: () => "".concat(n, "/production/promotion/events-platform"),
        getAvatarItemsUrl: () => "".concat(n, "/avatar"),
        getClassicAccessoriesUrl: () => "".concat(n, "/art/accessories/classic-clothing"),
        getModelsUrl: () => "".concat(n, "/parts/models"),
        getMakeupLooksUrl: () => "".concat(n, "/avatar/makeup-looks"),
        getPluginsReferenceUrl: () => "".concat(n, "/reference/engine/classes/Plugin"),
        getVideoFrameReferenceUrl: () => "".concat(n, "/reference/engine/classes/VideoFrame#Video"),
        getMeshPartReferenceUrl: () => "".concat(n, "/reference/engine/classes/MeshPart"),
        getAnimationReferenceUrl: () => "".concat(n, "/reference/engine/classes/Animation"),
        getLocalizationGuideUrl: () => "".concat(n, "/production/localization"),
        getAssistantUrl: () => "".concat(n, "/assistant"),
        getAnalyticsRetentionGuideUrl: () => "".concat(n, "/production/analytics/retention#improve-day-1-retention"),
        getMonetizationNewUserExperienceGuideUrl: () => "".concat(n, "/production/monetization/improve-new-user-experience"),
        getAnalyticsEngagementGuideUrl: () => "".concat(n, "/production/analytics/engagement#improving-average-session-time"),
        getAnalyticsRetentionD7GuideUrl: () => "".concat(n, "/production/analytics/retention#improve-day-7-retention"),
        getAnalyticsRetentionD30GuideUrl: () => "".concat(n, "/production/analytics/retention#improve-day-30-retention"),
        getAnalyticsMonetizationPayerConversionRateGuideUrl: () => "".concat(n, "/production/analytics/monetization#improving-payer-conversion-rate"),
        getAnalyticsMonetizationARPPUGuideUrl: () => "".concat(n, "/production/analytics/monetization#improving-average-revenue-per-paying-user-arppu"),
        getAnalyticsFilterByMetricsGuideUrl: () => "".concat(n, "/production/analytics/analytics-dashboard#filter-by-metrics"),
        getAnalyticsEventTypesUrl: () => "".concat(n, "/production/analytics/event-types"),
        getTemporaryLimitsUrl: () => "".concat(n, "/ui/temporary-limits"),
        getDiscoveryUrl: () => "".concat(n, "/discovery"),
        getDiscoveryBestPracticesUrl: () => "".concat(n, "/discovery#best-practices-for-discovery"),
        getDiscoveryRecommendationUrl: () => "".concat(n, "/discovery#how-recommendation-works"),
        getDiscoveryKeySignalsUrl: () => "".concat(n, "/discovery#key-signals"),
        getDiscoveryGetDiscoveredUrl: () => "".concat(n, "/discovery#how-you-can-get-discovered-via-recommendations"),
        getCreatorStoreAssetModerationUrl: () => "".concat(n, "/production/creator-store#asset-requirements"),
        getCreatorStoreAccountRequirementsUrl: () => "".concat(n, "/production/creator-store#account-requirements"),
        getPerformanceOptimizationUrl: () => "".concat(n, "/performance-optimization"),
        getPromotionalThumbnailsUrl: () => "".concat(n, "/production/promotion/promotional-thumbnails"),
        getExperienceGenresUrl: () => "".concat(n, "/production/publishing/experience-genres"),
        getGenreDefinitionsUrl: () => "".concat(n, "/production/publishing/experience-genres#genre-and-subgenre-descriptions"),
        getExperienceGenresAppealUrl: () => "".concat(n, "/production/publishing/experience-genres#genre-accuracy"),
        getMakeExperiencePublicUrl: () => "".concat(n, "/production/publishing/publish-experiences-and-places#make-experience-public"),
        getPublishGamesUrl: () => "".concat(n, "/production/publishing/publish-games-and-places#publish-games"),
        getOwnershipTransferUrl: () => "".concat(n, "/projects/experience-ownership-transfer"),
        getStreamingUrl: () => "".concat(n, "/workspace/streaming"),
        getAnimationTransferUrl: () => "".concat(n, "/projects/transferring-animations"),
        getGameDesignMissionsUrl: () => "".concat(n, "/production/game-design/introduction-to-quest-design"),
        getGameDesignStarterPackUrl: () => "".concat(n, "/production/game-design/starter-pack-design"),
        getGameDesignBundlesUrl: () => "".concat(n, "/production/game-design/monetization-foundations#bundles"),
        getGameDesignSeasonPassUrl: () => "".concat(n, "/production/game-design/season-pass-design"),
        getGameDesignEngagementRewardsUrl: () => "".concat(n, "/production/game-design/analytics-essentials#engagement-metrics\n"),
        getCloudServicesMemoryStoresAPIRequestsUrl: () => "".concat(n, "/cloud-services/memory-stores/observability#api-request-alerts"),
        getCloudServicesMemoryStoresMemoryUsageUrl: () => "".concat(n, "/cloud-services/memory-stores/observability#memory-usage-alerts"),
        getExperimentationUrl: () => "".concat(n, "/production/experiments"),
        getExperimentationBestPracticesUrl: () => "".concat(n, "/production/experiments#best-practices-for-experiments"),
        getExperimentationDailyResultsUrl: () => "".concat(n, "/production/experiments#daily-results"),
        getExperimentationEarlyHarmMetricsUrl: () => "".concat(n, "/production/experiments#early-harm-metrics"),
        getExperimentationEarlyHarmThresholdsUrl: () => "".concat(n, "/production/experiments#early-harm-thresholds"),
        getExperimentationSrmUrl: () => "".concat(n, "/production/experiments#sample-ratio-mismatch"),
        getExperimentationTargetedValuesUrl: () => "".concat(n, "/production/experiments#how-roblox-resolves-targeted-values"),
        getReleaseNotesUrl: e => "".concat(n, "/release-notes/release-notes-").concat(e),
        getProductIntelligenceApisUrl: () => "".concat(n, "/production/monetization/developer-products#personalize-your-in-experience-store")
    }, "encodeDataCaptureKeyPathSegment", 0, d, "getDataCollectionSettingsUrl", 0, function(e, a) {
        let t = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "",
            r = new URLSearchParams({
                ...e ? {
                    roblox: "true"
                } : {},
                ...a ? {
                    public: "true"
                } : {},
                ...t ? {
                    tab: t
                } : {}
            }).toString();
        return "/settings/data-collection".concat(r.length > 0 ? "?" : "").concat(r)
    }, "getGroupRoleUrl", 0, e => "/dashboard/group/roles/".concat(e), "getRoadmapUrl", 0, () => "/roadmap", "getUrl", 0, () => "/"])
}]);

//# debugId=db85b987-963e-398a-724d-c192ffa85299
//# sourceMappingURL=20gak9f6zcq-s.js.map