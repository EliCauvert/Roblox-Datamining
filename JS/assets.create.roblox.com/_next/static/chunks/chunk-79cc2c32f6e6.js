;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "82390b0b-0fbb-f364-1c8a-535a13e8919e")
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

    function i(e) {
        let a = (0, o.a)(e);
        return e !== a && a.styles ? (a.styles.match(/^@layer\s+[^{]*$/) || (a.styles = "@layer global{".concat(a.styles, "}")), a) : e
    }

    function s(e) {
        let {
            styles: a,
            themeId: t,
            defaultTheme: s = {}
        } = e, c = (0, n.u)(s), l = t && c[t] || c, d = "function" == typeof a ? a(l) : a;
        return l.modularCssLayers && (d = Array.isArray(d) ? d.map(e => i("function" == typeof e ? e(l) : e)) : i(d)), (0, r.jsx)(o.G, {
            styles: d
        })
    }
    e.s(["G", 0, function(e) {
        return (0, r.jsx)(s, (0, a._)({}, e, {
            defaultTheme: t.d,
            themeId: t.T
        }))
    }, "a", 0, s])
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
        let i, s = e.substring(o + 1, e.length - 1);
        if ("color" === n) {
            if (i = (s = s.split(" ")).shift(), 4 === s.length && "/" === s[3].charAt(0) && (s[3] = s[3].slice(1)), -1 === ["srgb", "display-p3", "a98-rgb", "prophoto-rgb", "rec-2020"].indexOf(i)) throw Error((0, a.f)(10, i))
        } else s = s.split(",");
        return {
            type: n,
            values: s = s.map(e => parseFloat(e)),
            colorSpace: i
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
        i = "'Builder Mono'",
        s = [n, "Helvetica", "Arial", "san-serif"].join(", "),
        c = [i, "monospace"].join(", "),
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
        g = {
            fontFamily: n,
            fontWeight: 700,
            fontStyle: "normal"
        },
        u = {
            fontFamily: i,
            fontWeight: 400,
            fontStyle: "normal"
        },
        p = "'Builder Extended'",
        m = [p, "Helvetica", "Arial", "san-serif"].join(", "),
        h = {
            fontFamily: p,
            fontWeight: 700,
            fontStyle: "normal"
        },
        b = [(0, a._)((0, a._)({}, l), {
            src: "url(".concat(t, "BuilderSans-Regular.woff2) format('woff2'), url(").concat(t, "BuilderSans-Regular.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, d), {
            src: "url(".concat(t, "BuilderSans-SemiBold.woff2) format('woff2'), url(").concat(t, "BuilderSans-SemiBold.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, g), {
            src: "url(".concat(t, "BuilderSans-Bold.woff2) format('woff2'), url(").concat(t, "BuilderSans-Bold.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, u), {
            src: "url(".concat(r, "BuilderMono-Regular.woff2) format('woff2'), url(").concat(r, "BuilderMono-Regular.woff) format('woff')"),
            fontDisplay: "swap"
        }), (0, a._)((0, a._)({}, h), {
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
        y = {
            Display: {
                Large: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[1e3],
                    lineHeight: "100%"
                }),
                Medium: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[800],
                    lineHeight: "100%"
                }),
                Small: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[500],
                    lineHeight: "120%"
                })
            },
            Heading: {
                Large: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[350],
                    lineHeight: "130%"
                }),
                Medium: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[300],
                    lineHeight: "135%"
                }),
                Small: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[250],
                    lineHeight: "120%"
                })
            },
            Title: {
                Large: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[200],
                    lineHeight: "140%"
                }),
                Medium: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[175],
                    lineHeight: "140%"
                }),
                Small: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[150],
                    lineHeight: "130%"
                })
            },
            Label: {
                ExtraLarge: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[200],
                    lineHeight: "100%"
                }),
                Large: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[200],
                    lineHeight: "100%"
                }),
                Medium: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[175],
                    lineHeight: "100%"
                }),
                Small: (0, a._)((0, a._)({}, g), {
                    fontFamily: s,
                    fontSize: f[150],
                    lineHeight: "100%"
                })
            },
            Body: {
                Large: (0, a._)((0, a._)({}, l), {
                    fontFamily: s,
                    fontSize: f[200],
                    lineHeight: "140%"
                }),
                Medium: (0, a._)((0, a._)({}, l), {
                    fontFamily: s,
                    fontSize: f[175],
                    lineHeight: "140%"
                }),
                Small: (0, a._)((0, a._)({}, l), {
                    fontFamily: s,
                    fontSize: f[150],
                    lineHeight: "130%"
                })
            },
            Caption: {
                Large: (0, a._)((0, a._)({}, d), {
                    fontFamily: s,
                    fontSize: f[150],
                    lineHeight: "130%"
                }),
                Small: (0, a._)((0, a._)({}, d), {
                    fontFamily: s,
                    fontSize: f[125],
                    lineHeight: "140%"
                })
            },
            Hero: {
                Large: (0, a._)((0, a._)({}, h), {
                    fontFamily: m,
                    fontSize: f[800],
                    lineHeight: "120%"
                })
            }
        };

    function v(e, t) {
        return (0, a._)({}, y[e][t])
    }
    var C = {
            captionHeader: v("Title", "Medium"),
            captionBody: v("Body", "Medium"),
            captionSmall: v("Caption", "Small"),
            footer: v("Body", "Medium"),
            code: (0, a._)((0, a._)({}, u), {
                fontFamily: c,
                fontSize: f[200],
                lineHeight: "140%"
            }),
            codeDense: (0, a._)((0, a._)({}, u), {
                fontFamily: c,
                fontSize: f[175],
                lineHeight: "140%"
            }),
            chip: v("Label", "Medium"),
            largeLabel1: v("Body", "Large"),
            largeLabel2: v("Label", "ExtraLarge"),
            legalDisclaimer: v("Caption", "Large"),
            smallLabel1: v("Body", "Medium"),
            smallLabel2: v("Label", "Medium"),
            buttonLarge: v("Label", "ExtraLarge"),
            buttonMedium: v("Label", "ExtraLarge"),
            buttonSmall: v("Label", "Medium"),
            tooltip: v("Label", "Medium"),
            alertTitle: v("Label", "ExtraLarge"),
            tableHead: v("Label", "Medium"),
            avatarLetter: v("Heading", "Small"),
            hero: v("Hero", "Large")
        },
        U = (0, a._)({
            h1: v("Heading", "Large"),
            h2: v("Heading", "Medium"),
            h3: v("Heading", "Medium"),
            h4: v("Heading", "Medium"),
            h5: v("Heading", "Small"),
            h6: v("Title", "Large"),
            subtitle1: v("Heading", "Small"),
            subtitle2: v("Title", "Large"),
            body1: v("Body", "Large"),
            body2: v("Body", "Medium"),
            caption: C.captionBody,
            overline: v("Body", "Medium"),
            button: C.buttonMedium,
            fontWeightBold: 700,
            fontWeightLight: 300,
            fontWeightMedium: 500,
            fontWeightRegular: 400,
            htmlFontSize: 16,
            fontFamily: s
        }, C);
    e.s(["U", 0, U, "I", 0, b])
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
}, 726474, 692587, 130778, 119172, e => {
    "use strict";
    var a, t = e.i(894432),
        r = e.i(307529),
        o = e.i(927868);

    function n(e) {
        if (null != e) return Array.isArray(e) ? e.at(0) : e
    }
    e.s(["U", 0, function(e) {
        return Object.entries(e).reduce((e, a) => {
            let [t, r] = a;
            return Array.isArray(r) ? e[t] = r.at(0) : e[t] = r, e
        }, {})
    }, "d", 0, n], 692587);
    let i = "AvatarItems",
        s = "".concat(i, "-"),
        c = r.f.HairAccessory;

    function l(e) {
        var a;
        let t = n(e);
        return t === i || null != (a = null == t ? void 0 : t.startsWith(s)) && a
    }

    function d(e) {
        let a = n(e);
        if (void 0 === a || !a.startsWith(s)) return;
        let t = a.slice(s.length);
        return t.length > 0 ? t : void 0
    }

    function g(e) {
        if (!l(e)) return !1;
        let a = d(e);
        return void 0 === a || "all" === a
    }

    function u(e) {
        return "Recents" === n(e) || "recents" === d(e)
    }
    let p = "looks";
    e.s(["X", 0, "all", "a", 0, i, "w", 0, p, "K", 0, c, "c", 0, function(e) {
        return e ? "".concat(s).concat(e) : i
    }, "e", 0, function(e) {
        return g(e) ? r.f.AllCatalogAsset : c
    }, "Y", 0, g, "Z", 0, function(e) {
        return d(e) === p
    }, "q", 0, u, "z", 0, l, "C", 0, d], 130778);
    var m = ((a = {}).Experiences = "experiences", a.ShareLinks = "share-links", a.AvatarItems = "avatar-items", a.DevelopmentItems = "development-items", a.Moments = "moments", a.Requests = "requests", a);
    let h = "/dashboard/creations",
        b = {
            experiences: h,
            "share-links": "".concat(h, "/share-links"),
            "avatar-items": "".concat(h, "/avatar-items"),
            "development-items": "".concat(h, "/development-items"),
            moments: "".concat(h, "/moments"),
            requests: "".concat(h, "/requests")
        };
    Object.values(b);
    let f = {
            experiences: r.f.Place,
            "share-links": r.f.ShareLink,
            "avatar-items": r.f.TShirt,
            "development-items": r.f.Decal,
            moments: r.f.Moments,
            requests: r.f.AssetPermissionRequests
        },
        y = Object.values(m),
        v = new Map(y.map(e => [f[e], e])),
        C = {
            experiences: [r.f.Place, r.f.MyExperiences, r.f.SharedExperiences],
            "share-links": [r.f.ShareLink],
            "avatar-items": [r.f.TShirt, r.f.Hat, r.f.HairAccessory, r.f.TShirtAccessory, r.f.EyeMakeup, r.f.AvatarBackground, r.f.AvatarLooks, r.f.Showcase, r.f.EmoteAnimation, r.f.AllCatalogAsset],
            "development-items": [r.f.Decal, r.f.Image, r.f.Audio, r.f.Model, r.f.Mesh, r.f.MeshPart, r.f.Plugin, r.f.Animation, r.f.Video, r.f.TextDocument],
            moments: [r.f.Moments],
            requests: [r.f.AssetPermissionRequests]
        },
        U = new Map(y.flatMap(e => C[e].map(a => [a, e])));

    function A(e) {
        let a = n(e);
        if (void 0 !== a) return l(a) || u(a) ? "avatar-items" : (0, o.s)(r.f, a) ? U.get(a) : void 0
    }
    let D = {
        experiences: {},
        "share-links": {},
        "avatar-items": {
            activeTab: i,
            filterIndex: 0
        },
        "development-items": {
            activeTab: r.f.Model,
            inventoryAssetTypes: "All"
        },
        moments: {},
        requests: {}
    };

    function x(e) {
        return D[e]
    }
    let S = e => {
        let a = new URLSearchParams;
        return Object.entries(e).forEach(e => {
            let [t, r] = e;
            void 0 !== r && "" !== r && a.set(t, String(r))
        }), a.toString()
    };

    function P() {
        var e;
        let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
            t = void 0 === a.activeTab ? void 0 : String(a.activeTab),
            r = null != (e = A(t)) ? e : "experiences",
            o = S("experiences" !== r && void 0 === x(r).activeTab && t === f[r] ? {
                ...a,
                activeTab: void 0
            } : a),
            n = b[r];
        return o ? "".concat(n, "?").concat(o) : n
    }
    e.s(["R", () => m, "p", 0, P, "i", 0, f, "b", 0, b, "O", 0, function(e) {
        let a = x(e).activeTab;
        return void 0 !== a ? String(a) : "experiences" === e ? void 0 : f[e]
    }, "f", 0, x, "n", 0, A, "_", 0, function(e) {
        var a;
        return null != (a = v.get(e)) ? a : "experiences"
    }, "h", 0, function(e) {
        let a = e && e.length > 1 && e.endsWith("/") ? e.slice(0, -1) : e;
        return y.find(e => b[e] === a)
    }, "C", 0, function(e, a) {
        let t = S({
                groupId: a,
                ...x(e)
            }),
            r = b[e];
        return t ? "".concat(r, "?").concat(t) : r
    }], 119172);
    var M = e.i(251622);
    let z = "".concat("https://create.roblox.com", "/store"),
        E = "".concat("https://create.roblox.com", "/docs"),
        k = {
            [t.C.Model]: "models",
            [t.C.Plugin]: "plugins",
            [t.C.Audio]: "audio",
            [t.C.FontFamily]: "fonts",
            [t.C.Decal]: "decals",
            [t.C.MeshPart]: "meshParts",
            [t.C.Video]: "videos",
            [t.C.Animation]: "",
            [t.C.Music]: "",
            [t.C.SoundEffect]: "",
            [t.C.UnknownAudio]: "",
            [t.C.Package]: "",
            [t.C.SharedPackage]: ""
        },
        L = (e, a) => "/dashboard/creations/experiences/".concat(e).concat(a ? "/observability" : "", "/server-management"),
        T = /^\.{1,2}$/,
        w = /^(?:%2E){1,2}$/i,
        R = e => T.test(e) ? e.replaceAll(".", "%252E") : encodeURIComponent(e),
        F = {
            getUrl: (e, a, t) => P({
                groupId: e || void 0,
                assetType: a,
                activeTab: t || void 0
            }),
            getConfigureItemUrl: (e, a) => {
                switch (a) {
                    case M.U.Game:
                        return F.getConfigureExperienceUrl(e);
                    case M.U.Bundle:
                        return F.getConfigureBundlePath(e);
                    case M.U.CatalogAsset:
                        return F.getConfigureAvatarItemsUrl(e);
                    default:
                        throw Error("Unsupported item type ".concat(String(a)))
                }
            },
            getExperienceOverviewUrl: e => "/dashboard/creations/experiences/".concat(e, "/overview"),
            getConfigureBundlePath: e => "/dashboard/creations/bundle/".concat(e, "/configure"),
            getConfigureExperienceUrl: e => "/dashboard/creations/experiences/".concat(e, "/configure"),
            configureCreatorStoreItemBasePath: "/dashboard/creations/store/",
            getConfigureCreatorStoreItemUrl: e => "".concat(F.configureCreatorStoreItemBasePath).concat(e, "/configure"),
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
                let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : r.f.TShirt;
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
                return L(e, a)
            },
            getServerManagementServersUrl: function(e, a) {
                let t = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = arguments.length > 3 ? arguments[3] : void 0,
                    o = "".concat(L(e, t), "/").concat(a, "/servers");
                if (!r || 0 === r.length) return o;
                let n = new URLSearchParams;
                return n.set("serverStatus", r.join(",")), "".concat(o, "?").concat(n.toString())
            },
            getServerManagementDetailsUrl: function(e, a, t) {
                let r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                    o = arguments.length > 4 ? arguments[4] : void 0,
                    n = arguments.length > 5 ? arguments[5] : void 0,
                    i = new URLSearchParams;
                (null != o || null != n) && i.set("logRange", "custom"), null != o && i.set("logStart", String(o)), null != n && i.set("logEnd", String(n));
                let s = i.toString();
                return "".concat(L(e, r), "/").concat(a, "/servers/").concat(t, "/details").concat(s ? "?".concat(s) : "")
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
            getObservabilityDataCaptureEditUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/observability/data-captures/").concat(R(a), "/edit"),
            getPlayerSupportUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/player-support").concat(a ? "/".concat(a) : ""),
            getComputeFunctionsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/compute-functions").concat(null != a ? "?assetId=".concat(a) : ""),
            getCreateComputeFunctionUrl: e => "/dashboard/creations/experiences/".concat(e, "/compute-functions/create-compute-function"),
            getComputeFunctionInvocationsUrl: (e, a) => "/dashboard/creations/experiences/".concat(e, "/compute-functions/").concat(a, "/invocations"),
            getComputeFunctionInvocationLogsUrl: (e, a, t) => "/dashboard/creations/experiences/".concat(e, "/compute-functions/").concat(a, "/invocations/").concat(encodeURIComponent(t))
        };
    e.s(["creatorStore", 0, {
        getUrl: () => z,
        getAssetUrl: e => "".concat(z, "/asset/").concat(e),
        getSearchUrl: (e, a) => {
            if ("" !== k[e]) return "".concat(z, "/").concat(k[e], "?keyword=").concat(encodeURIComponent(a));
            throw Error("Unsupported search asset type ".concat(e))
        }
    }, "dashboard", 0, F, "decodeDataCaptureKeyPathSegment", 0, e => w.test(e) ? e.replaceAll(/%2E/gi, ".") : e, "developerForum", 0, {
        getBaseUrl: () => "https://devforum.roblox.com",
        getPublicSfxAnnouncementPath: () => "/t/public-sound-effects-upload-are-now-available-for-creators/2980704"
    }, "docs", 0, {
        getUrl: () => E,
        getAiDataSharingUrl: () => "".concat(E, "/ai-data-sharing"),
        getBadgesPublishingUrl: () => "".concat(E, "/production/publishing/badges"),
        getExperiencesPublishingUrl: () => "".concat(E, "/production/publishing/publishing-experiences-and-places"),
        getCrossServerChatUrl: () => "".concat(E, "/chat/cross-server-chat"),
        getStrongLanguageUrl: () => "".concat(E, "/projects/configure-games#allow-strong-language"),
        getSellingOnCreatorStoreUrl: () => "".concat(E, "/production/creator-store#distribute-and-sell-assets"),
        getPassesMonetizationUrl: () => "".concat(E, "/production/monetization/game-passes"),
        getDeveloperProductsMonetizationUrl: () => "".concat(E, "/production/monetization/developer-products"),
        getDeveloperProductsExternalPurchaseSettingsMonetizationUrl: () => "".concat(E, "/production/monetization/developer-products#outside-your-experience"),
        getExternalEligibilityReferenceUrl: () => "".concat(E, "/reference/engine/classes/MarketplaceService#ProcessReceipt"),
        getSubscriptionsMonetizationUrl: () => "".concat(E, "/production/monetization/subscriptions"),
        getSubscriptionsMonetizationAnalyticsUrl: () => "".concat(E, "/production/monetization/subscriptions#subscription-analytics"),
        getPriceOptimizationMonetizationUrl: () => "".concat(E, "/production/monetization/price-optimization"),
        getDynamicPriceCheckMonetizationUrl: () => "".concat(E, "/production/monetization/price-optimization#using-the-dynamic-price-check-tool"),
        getRegionalPricingMonetizationUrl: () => "".concat(E, "/production/monetization/regional-pricing"),
        getPriceLevelsApiMonetizationUrl: () => "".concat(E, "/production/monetization/regional-pricing#protect-your-trades-and-gifts"),
        getManagedPricingMonetizationUrl: () => "".concat(E, "/production/monetization/managed-pricing"),
        getPersonalizedShopsMonetizationUrl: () => "".concat(E, "/production/monetization/shop"),
        getImmersiveAdsMonetizationUrl: () => "".concat(E, "/production/monetization/immersive-ads"),
        getRewardedVideoUrl: () => "".concat(E, "/production/promotion/rewarded-video-ads"),
        getRewardedVideoHudsPreviewUrl: () => "".concat(E, "/production/promotion/rewarded-video-huds-preview"),
        getKidsAndSelectPublishingUrl: () => "".concat(E, "/production/publishing/kids-and-select"),
        getExperienceDetailsPageRewardedAdsUrl: () => "".concat(E, "/production/monetization/immersive-ads"),
        getCreatorStorePublishingUrl: () => "".concat(E, "/production/creator-store#distribute-and-sell-assets"),
        getDecalReferenceUrl: () => "".concat(E, "/reference/engine/classes/Decal"),
        getIntegrityServiceReferenceUrl: () => "".concat(E, "/reference/engine/classes/IntegrityService"),
        getOpenCloudReferenceUrl: () => "".concat(E, "/reference/cloud"),
        getAudioAssetsUrl: () => "".concat(E, "/building-and-visuals/audio/audio-assets"),
        getAssetsUrl: () => "".concat(E, "/projects/assets"),
        getClassicClothingUrl: () => "".concat(E, "/avatar/accessories/classic-clothing"),
        getEarningOnRobloxUrl: () => "".concat(E, "/production/earning-on-roblox"),
        getSettingUpStudioUrl: () => "".concat(E, "/studio/setup"),
        getStudioUrl: () => "".concat(E, "/studio"),
        getPlatformUrl: () => "".concat(E, "/platform"),
        getAnalyticsUrl: () => "".concat(E, "/production/analytics"),
        getAnalyticsErrorReportUrl: () => "".concat(E, "/production/analytics/error-report"),
        getAnalyticsJourneyEventsUrl: () => "".concat(E, "/production/analytics/journey-events"),
        getUnityGuideUrl: () => "".concat(E, "/unity"),
        getUnrealGuideUrl: () => "".concat(E, "/unreal"),
        getEventsPlatformUrl: () => "".concat(E, "/production/promotion/events-platform"),
        getAvatarItemsUrl: () => "".concat(E, "/avatar"),
        getClassicAccessoriesUrl: () => "".concat(E, "/art/accessories/classic-clothing"),
        getModelsUrl: () => "".concat(E, "/parts/models"),
        getMakeupLooksUrl: () => "".concat(E, "/avatar/makeup-looks"),
        getPluginsReferenceUrl: () => "".concat(E, "/reference/engine/classes/Plugin"),
        getVideoFrameReferenceUrl: () => "".concat(E, "/reference/engine/classes/VideoFrame#Video"),
        getMeshPartReferenceUrl: () => "".concat(E, "/reference/engine/classes/MeshPart"),
        getAnimationReferenceUrl: () => "".concat(E, "/reference/engine/classes/Animation"),
        getLocalizationGuideUrl: () => "".concat(E, "/production/localization"),
        getAssistantUrl: () => "".concat(E, "/assistant"),
        getAnalyticsRetentionGuideUrl: () => "".concat(E, "/production/analytics/retention#improve-day-1-retention"),
        getMonetizationNewUserExperienceGuideUrl: () => "".concat(E, "/production/monetization/improve-new-user-experience"),
        getAnalyticsEngagementGuideUrl: () => "".concat(E, "/production/analytics/engagement#improving-average-session-time"),
        getAnalyticsRetentionD7GuideUrl: () => "".concat(E, "/production/analytics/retention#improve-day-7-retention"),
        getAnalyticsRetentionD30GuideUrl: () => "".concat(E, "/production/analytics/retention#improve-day-30-retention"),
        getAnalyticsMonetizationPayerConversionRateGuideUrl: () => "".concat(E, "/production/analytics/monetization#improving-payer-conversion-rate"),
        getAnalyticsMonetizationARPPUGuideUrl: () => "".concat(E, "/production/analytics/monetization#improving-average-revenue-per-paying-user-arppu"),
        getAnalyticsFilterByMetricsGuideUrl: () => "".concat(E, "/production/analytics/analytics-dashboard#filter-by-metrics"),
        getAnalyticsEventTypesUrl: () => "".concat(E, "/production/analytics/event-types"),
        getTemporaryLimitsUrl: () => "".concat(E, "/ui/temporary-limits"),
        getDiscoveryUrl: () => "".concat(E, "/discovery"),
        getDiscoveryBestPracticesUrl: () => "".concat(E, "/discovery#best-practices-for-discovery"),
        getDiscoveryRecommendationUrl: () => "".concat(E, "/discovery#how-recommendation-works"),
        getDiscoveryKeySignalsUrl: () => "".concat(E, "/discovery#key-signals"),
        getDiscoveryGetDiscoveredUrl: () => "".concat(E, "/discovery#how-you-can-get-discovered-via-recommendations"),
        getCreatorStoreAssetModerationUrl: () => "".concat(E, "/production/creator-store#asset-requirements"),
        getCreatorStoreAccountRequirementsUrl: () => "".concat(E, "/production/creator-store#account-requirements"),
        getPerformanceOptimizationUrl: () => "".concat(E, "/performance-optimization"),
        getPromotionalThumbnailsUrl: () => "".concat(E, "/production/promotion/promotional-thumbnails"),
        getExperienceGenresUrl: () => "".concat(E, "/production/publishing/experience-genres"),
        getGenreDefinitionsUrl: () => "".concat(E, "/production/publishing/experience-genres#genre-and-subgenre-descriptions"),
        getExperienceGenresAppealUrl: () => "".concat(E, "/production/publishing/experience-genres#genre-accuracy"),
        getMakeExperiencePublicUrl: () => "".concat(E, "/production/publishing/publish-experiences-and-places#make-experience-public"),
        getPublishGamesUrl: () => "".concat(E, "/production/publishing/publish-games-and-places#publish-games"),
        getOwnershipTransferUrl: () => "".concat(E, "/projects/experience-ownership-transfer"),
        getStreamingUrl: () => "".concat(E, "/workspace/streaming"),
        getAnimationTransferUrl: () => "".concat(E, "/projects/transferring-animations"),
        getGameDesignMissionsUrl: () => "".concat(E, "/production/game-design/introduction-to-quest-design"),
        getGameDesignStarterPackUrl: () => "".concat(E, "/production/game-design/starter-pack-design"),
        getGameDesignBundlesUrl: () => "".concat(E, "/production/game-design/monetization-foundations#bundles"),
        getGameDesignSeasonPassUrl: () => "".concat(E, "/production/game-design/season-pass-design"),
        getGameDesignEngagementRewardsUrl: () => "".concat(E, "/production/game-design/analytics-essentials#engagement-metrics\n"),
        getCloudServicesMemoryStoresAPIRequestsUrl: () => "".concat(E, "/cloud-services/memory-stores/observability#api-request-alerts"),
        getCloudServicesMemoryStoresMemoryUsageUrl: () => "".concat(E, "/cloud-services/memory-stores/observability#memory-usage-alerts"),
        getExperimentationUrl: () => "".concat(E, "/production/experiments"),
        getExperimentationBestPracticesUrl: () => "".concat(E, "/production/experiments#best-practices-for-experiments"),
        getExperimentationDailyResultsUrl: () => "".concat(E, "/production/experiments#daily-results"),
        getExperimentationEarlyHarmMetricsUrl: () => "".concat(E, "/production/experiments#early-harm-metrics"),
        getExperimentationEarlyHarmThresholdsUrl: () => "".concat(E, "/production/experiments#early-harm-thresholds"),
        getExperimentationSrmUrl: () => "".concat(E, "/production/experiments#sample-ratio-mismatch"),
        getExperimentationTargetedValuesUrl: () => "".concat(E, "/production/experiments#how-roblox-resolves-targeted-values"),
        getReleaseNotesUrl: e => "".concat(E, "/release-notes/release-notes-").concat(e),
        getProductIntelligenceApisUrl: () => "".concat(E, "/production/monetization/developer-products#personalize-your-in-experience-store")
    }, "encodeDataCaptureKeyPathSegment", 0, R, "getDataCollectionSettingsUrl", 0, function(e, a) {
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
    }, "getGroupRoleUrl", 0, e => "/dashboard/group/roles/".concat(e), "getRoadmapUrl", 0, () => "/roadmap", "getUrl", 0, () => "/"], 726474)
}, 927868, e => {
    "use strict";
    e.s(["h", 0, (e, a) => {
        let t = Object.entries(e).find(e => {
            let [, t] = e;
            return t === a
        });
        return t ? t[0] : null
    }, "I", 0, (e, a) => e.includes(a), "s", 0, (e, a) => Object.values(e).includes(a)])
}]);

//# debugId=82390b0b-0fbb-f364-1c8a-535a13e8919e
//# sourceMappingURL=1ndy5-vht5lyx.js.map