;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "69779e31-b7f1-395c-34e7-1d68b8a9dea0")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 307529, a => {
        var b, c = ((b = c || {}).Place = "Place", b.MyExperiences = "MyExperiences", b.SharedExperiences = "SharedExperiences", b.TShirt = "TShirt", b.Shirt = "Shirt", b.Pants = "Pants", b.Hat = "Hat", b.HairAccessory = "HairAccessory", b.FaceAccessory = "FaceAccessory", b.NeckAccessory = "NeckAccessory", b.ShoulderAccessory = "ShoulderAccessory", b.FrontAccessory = "FrontAccessory", b.BackAccessory = "BackAccessory", b.WaistAccessory = "WaistAccessory", b.TShirtAccessory = "TShirtAccessory", b.ShirtAccessory = "ShirtAccessory", b.PantsAccessory = "PantsAccessory", b.JacketAccessory = "JacketAccessory", b.SweaterAccessory = "SweaterAccessory", b.ShortsAccessory = "ShortsAccessory", b.DressSkirtAccessory = "DressSkirtAccessory", b.EyebrowAccessory = "EyebrowAccessory", b.EyelashAccessory = "EyelashAccessory", b.FaceMakeup = "FaceMakeup", b.LipMakeup = "LipMakeup", b.EyeMakeup = "EyeMakeup", b.AvatarBackground = "AvatarBackground", b.AvatarLooks = "AvatarLooks", b.Showcase = "Showcase", b.Decal = "Decal", b.Image = "Image", b.Audio = "Audio", b.Model = "Model", b.Mesh = "Mesh", b.MeshPart = "MeshPart", b.Plugin = "Plugin", b.EmoteAnimation = "EmoteAnimation", b.Animation = "Animation", b.Video = "Video", b.TextDocument = "TextDocument", b.Event = "Event", b.UpcomingEvent = "UpcomingEvent", b.DraftEvent = "DraftEvent", b.PastEvent = "PastEvent", b.FontFamily = "FontFamily", b.ShareLink = "ShareLink", b.Moments = "Moments", b.StorePreviewVideo = "StorePreviewVideo", b.GamePreviewVideo = "GamePreviewVideo", b.AllCatalogAsset = "All", b.AssetPermissionRequests = "AssetPermissionRequests", b);
        a.s(["f", 0, c])
    }, 251622, a => {
        var b, c = ((b = c || {}).Game = "Game", b.Bundle = "Bundle", b.CatalogAsset = "CatalogAsset", b.LibraryAsset = "LibraryAsset", b.GamePass = "Pass", b.Badge = "Badge", b.DeveloperProduct = "DeveloperProduct", b.TranslatorGame = "TranslatorGame", b.Places = "Places", b.CreatedPlaces = "CreatedPlaces", b.Event = "Event", b.Notifications = "Notifications", b.ExperienceSubscription = "Subscription", b.Advanced = "Advanced", b.AvatarCreationToken = "AvatarCreationToken", b.ReferralRewards = "ReferralRewards", b.Environment = "Environment", b.Look = "Look", b.Alert = "Alert", b.Journey = "Journey", b.DataCapture = "DataCapture", b);
        let d = Object.values(c);
        a.s(["T", 0, a => d.includes(a), "U", 0, c])
    }, 726474, 692587, 130778, 119172, a => {
        var b, c = a.i(894432),
            d = a.i(307529),
            e = a.i(927868);

        function f(a) {
            if (null != a) return Array.isArray(a) ? a.at(0) : a
        }
        a.s(["U", 0, function(a) {
            return Object.entries(a).reduce((a, b) => {
                let [c, d] = b;
                return Array.isArray(d) ? a[c] = d.at(0) : a[c] = d, a
            }, {})
        }, "d", 0, f], 692587);
        let g = "AvatarItems",
            h = "".concat(g, "-"),
            i = d.f.HairAccessory;

        function j(a) {
            var b;
            let c = f(a);
            return c === g || null != (b = null == c ? void 0 : c.startsWith(h)) && b
        }

        function k(a) {
            let b = f(a);
            if (void 0 === b || !b.startsWith(h)) return;
            let c = b.slice(h.length);
            return c.length > 0 ? c : void 0
        }

        function l(a) {
            if (!j(a)) return !1;
            let b = k(a);
            return void 0 === b || "all" === b
        }

        function m(a) {
            return "Recents" === f(a) || "recents" === k(a)
        }
        let n = "looks";
        a.s(["C", 0, k, "K", 0, i, "X", 0, "all", "Y", 0, l, "Z", 0, function(a) {
            return k(a) === n
        }, "a", 0, g, "c", 0, function(a) {
            return a ? "".concat(h).concat(a) : g
        }, "e", 0, function(a) {
            return l(a) ? d.f.AllCatalogAsset : i
        }, "q", 0, m, "w", 0, n, "z", 0, j], 130778);
        var o = ((b = {}).Experiences = "experiences", b.ShareLinks = "share-links", b.AvatarItems = "avatar-items", b.DevelopmentItems = "development-items", b.Moments = "moments", b.Requests = "requests", b);
        let p = "/dashboard/creations",
            q = {
                experiences: p,
                "share-links": "".concat(p, "/share-links"),
                "avatar-items": "".concat(p, "/avatar-items"),
                "development-items": "".concat(p, "/development-items"),
                moments: "".concat(p, "/moments"),
                requests: "".concat(p, "/requests")
            };
        Object.values(q);
        let r = {
                experiences: d.f.Place,
                "share-links": d.f.ShareLink,
                "avatar-items": d.f.TShirt,
                "development-items": d.f.Decal,
                moments: d.f.Moments,
                requests: d.f.AssetPermissionRequests
            },
            s = Object.values(o),
            t = new Map(s.map(a => [r[a], a])),
            u = {
                experiences: [d.f.Place, d.f.MyExperiences, d.f.SharedExperiences],
                "share-links": [d.f.ShareLink],
                "avatar-items": [d.f.TShirt, d.f.Hat, d.f.HairAccessory, d.f.TShirtAccessory, d.f.EyeMakeup, d.f.AvatarBackground, d.f.AvatarLooks, d.f.Showcase, d.f.EmoteAnimation, d.f.AllCatalogAsset],
                "development-items": [d.f.Decal, d.f.Image, d.f.Audio, d.f.Model, d.f.Mesh, d.f.MeshPart, d.f.Plugin, d.f.Animation, d.f.Video, d.f.TextDocument],
                moments: [d.f.Moments],
                requests: [d.f.AssetPermissionRequests]
            },
            v = new Map(s.flatMap(a => u[a].map(b => [b, a])));

        function w(a) {
            let b = f(a);
            if (void 0 !== b) return j(b) || m(b) ? "avatar-items" : (0, e.s)(d.f, b) ? v.get(b) : void 0
        }
        let x = {
            experiences: {},
            "share-links": {},
            "avatar-items": {
                activeTab: g,
                filterIndex: 0
            },
            "development-items": {
                activeTab: d.f.Model,
                inventoryAssetTypes: "All"
            },
            moments: {},
            requests: {}
        };

        function y(a) {
            return x[a]
        }
        let z = a => {
            let b = new URLSearchParams;
            return Object.entries(a).forEach(a => {
                let [c, d] = a;
                void 0 !== d && "" !== d && b.set(c, String(d))
            }), b.toString()
        };

        function A() {
            var a;
            let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                c = void 0 === b.activeTab ? void 0 : String(b.activeTab),
                d = null != (a = w(c)) ? a : "experiences",
                e = z("experiences" !== d && void 0 === y(d).activeTab && c === r[d] ? {
                    ...b,
                    activeTab: void 0
                } : b),
                f = q[d];
            return e ? "".concat(f, "?").concat(e) : f
        }
        a.s(["C", 0, function(a, b) {
            let c = z({
                    groupId: b,
                    ...y(a)
                }),
                d = q[a];
            return c ? "".concat(d, "?").concat(c) : d
        }, "O", 0, function(a) {
            let b = y(a).activeTab;
            return void 0 !== b ? String(b) : "experiences" === a ? void 0 : r[a]
        }, "R", 0, o, "_", 0, function(a) {
            var b;
            return null != (b = t.get(a)) ? b : "experiences"
        }, "b", 0, q, "f", 0, y, "h", 0, function(a) {
            let b = a && a.length > 1 && a.endsWith("/") ? a.slice(0, -1) : a;
            return s.find(a => q[a] === b)
        }, "i", 0, r, "n", 0, w, "p", 0, p, "q", 0, A], 119172);
        var B = a.i(251622);
        let C = "".concat("https://create.roblox.com", "/store"),
            D = "".concat("https://create.roblox.com", "/docs"),
            E = {
                [c.C.Model]: "models",
                [c.C.Plugin]: "plugins",
                [c.C.Audio]: "audio",
                [c.C.FontFamily]: "fonts",
                [c.C.Decal]: "decals",
                [c.C.MeshPart]: "meshParts",
                [c.C.Video]: "videos",
                [c.C.Animation]: "",
                [c.C.Music]: "",
                [c.C.SoundEffect]: "",
                [c.C.UnknownAudio]: "",
                [c.C.Package]: "",
                [c.C.SharedPackage]: ""
            },
            F = (a, b) => "/dashboard/creations/experiences/".concat(a).concat(b ? "/observability" : "", "/server-management"),
            G = /^\.{1,2}$/,
            H = /^(?:%2E){1,2}$/i,
            I = a => G.test(a) ? a.replaceAll(".", "%252E") : encodeURIComponent(a),
            J = {
                getUrl: (a, b, c) => A({
                    groupId: a || void 0,
                    assetType: b,
                    activeTab: c || void 0
                }),
                getConfigureItemUrl: (a, b) => {
                    switch (b) {
                        case B.U.Game:
                            return J.getConfigureExperienceUrl(a);
                        case B.U.Bundle:
                            return J.getConfigureBundlePath(a);
                        case B.U.CatalogAsset:
                            return J.getConfigureAvatarItemsUrl(a);
                        default:
                            throw Error("Unsupported item type ".concat(String(b)))
                    }
                },
                getExperienceOverviewUrl: a => "/dashboard/creations/experiences/".concat(a, "/overview"),
                getConfigureBundlePath: a => "/dashboard/creations/bundle/".concat(a, "/configure"),
                getConfigureExperienceUrl: a => "/dashboard/creations/experiences/".concat(a, "/configure"),
                getExperienceEventsUrl: a => "/dashboard/creations/experiences/".concat(a, "/events"),
                configureCreatorStoreItemBasePath: "/dashboard/creations/store/",
                getConfigureCreatorStoreItemUrl: a => "".concat(J.configureCreatorStoreItemBasePath).concat(a, "/configure"),
                getConfigureAvatarItemsUrl: a => "/dashboard/creations/catalog/".concat(a, "/configure"),
                getConfigureDeveloperProductUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/developer-products/").concat(b, "/configure"),
                getCreateDeveloperProductUrl: a => "/dashboard/creations/experiences/".concat(a, "/developer-products/create"),
                getConfigurePassUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/passes/").concat(b, "/configure"),
                getConfigurePassSalesUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/passes/").concat(b, "/sales"),
                getCreatePassUrl: a => "/dashboard/creations/experiences/".concat(a, "/passes/create"),
                getConfigureExperienceSubscriptionUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/experience-subscriptions/").concat(b, "/configure"),
                getCreateExperienceSubscriptionUrl: a => "/dashboard/creations/experiences/".concat(a, "/experience-subscriptions/create"),
                getUserBansUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/bans"),
                getAddUsersToBanUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/bans/add"),
                getAntiCheatUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/anti-cheat"),
                getIssuesAndAppealsUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/issues-and-appeals"),
                getGameViolationUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/safety/issues-and-appeals/").concat(encodeURIComponent(b)),
                getAnalyticsOverviewUrl: () => "/dashboard/analytics",
                getAnalyticsUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics"),
                getAnalyticsPerformanceUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/performance"),
                getAnalyticsPerformanceClientUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/performance?tab=client"),
                getAnalyticsEngagementUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/engagement"),
                getAnalyticsFunnelsUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/funnels"),
                getAnalyticsEconomyUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/economy"),
                getAnalyticAcquisitionUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/acquisition"),
                getAnalyticAcquisitionHomeRecommendationsUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/acquisition?tab=homeRecommendations"),
                getAnalyticsConfigsUrl: a => "/dashboard/creations/experiences/".concat(a, "/configs"),
                getAnalyticsConfigsCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/configs/config-create"),
                getAnalyticsErrorsUrls: a => "/dashboard/creations/experiences/".concat(a, "/analytics/errors"),
                getAnalyticsExploreUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/explore"),
                getAnalyticsAgentUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/agent"),
                getAnalyticsJourneysUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys"),
                getAnalyticsJourneysCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys/create"),
                getAnalyticsJourneysEditUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys/edit?journeyName=").concat(encodeURIComponent(b)),
                getAnalyticsJourneysViewUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys/view?filter_JourneyName=").concat(encodeURIComponent(b)),
                getBundleAnalyticsUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Last7Days";
                    return "/dashboard/creations/bundle/".concat(a, "/analytics?rangeType=").concat(b)
                },
                getCatalogAnalyticsUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Last7Days";
                    return "/dashboard/creations/catalog/".concat(a, "/analytics?rangeType=").concat(b)
                },
                getPlaceThumbnailsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/places/").concat(b, "/thumbnails"),
                getPlaceVideosUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/places/").concat(b, "/videos"),
                getPlaceIconUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/places/").concat(b, "/icon"),
                getExperienceAlertCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/alerts/create"),
                getExperienceAlertConfigureUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/alerts/").concat(b, "/configure"),
                getExperienceAlertsUrl: a => "/dashboard/creations/experiences/".concat(a, "/alerts"),
                getExperienceWebhooksUrl: a => "/dashboard/creations/experiences/".concat(a, "/webhooks"),
                getExperimentsUrl: a => "/dashboard/creations/experiences/".concat(a, "/experiments"),
                getUploadUrl: function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : d.f.TShirt;
                    return "/dashboard/creations/upload?assetType=".concat(a)
                },
                getDevexUrl: () => "/dashboard/devex",
                getBillingStatementUrl: a => "/dashboard/summary/".concat(a),
                getServiceActivityUrl: () => "/dashboard/billing",
                getMonetizationOverviewUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/overview"),
                getMonetizationDeveloperProductsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/developer-products"),
                getMonetizationDeveloperProductsAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/developer-products?tab=Analytics"),
                getMonetizationDeveloperProductsExternalPurchaseSettingsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/developer-products/external-purchase-settings"),
                getMonetizationPassesUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/passes"),
                getMonetizationPassesAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/passes?tab=Analytics"),
                getMonetizationAvatarItemsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/avatar-items"),
                getMonetizationAvatarItemsAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/avatar-items?tab=Analytics"),
                getMonetizationSubscriptionsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/subscriptions"),
                getMonetizationSubscriptionsAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/subscriptions?tab=Analytics"),
                getMonetizationSubscriptionsHistoryTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/subscriptions?tab=History"),
                getMonetizationCommerceUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/commerce"),
                getMonetizationCommerceCreateProductUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/commerce/create-products"),
                getMonetizationImmersiveAdsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/immersive-ads"),
                getMonetizationImmersiveAdsCreatePlacementUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/immersive-ads/create-placement"),
                getMonetizationImmersiveAdsEditPlacementUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/immersive-ads/placements/").concat(b, "/edit"),
                getMonetizationCreatorRewardsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/creator-rewards"),
                getMonetizationBountyPayoutsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/roblox-plus"),
                getMonetizationAvatarCreationTokensUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/avatar-creation-tokens"),
                getConfigureAvatarCreationTokenUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/avatar-creation-tokens/").concat(b, "/configure"),
                getMonetizationPriceOptimizationUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/price-optimization"),
                getMonetizationDynamicPriceCheckUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        c = new URLSearchParams(b).toString();
                    return "/dashboard/creations/experiences/".concat(a, "/monetization/price-check").concat(c.length > 0 ? "?".concat(c) : "")
                },
                getManagedPricingUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/managed-pricing").concat(b ? "?tab=".concat(b) : ""),
                getManagedPricingEventDetailsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/managed-pricing/events/").concat(b, "/details"),
                getMonetizationHardCodedPricesUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/hard-coded-prices"),
                getPersonalizedShopsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/shop").concat(b ? "?tab=".concat(b) : ""),
                getDeveloperProductPurchasesBlockedUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/shop/developer-product-purchases-blocked"),
                getSellerOnboardingUrl: () => "/settings/eligibility/priced-assets",
                getTranslatorPortalUrl: () => "/dashboard/translator-portal",
                getAudioDistributionOnboardingUrl: () => "/settings/eligibility/audio-distribution",
                getCreateGroupUrl: () => "/dashboard/group/create",
                getGroupProfileUrl: a => {
                    let b = new URLSearchParams({
                        groupId: a
                    }).toString();
                    return "/dashboard/group/profile".concat(b.length > 0 ? "?" : "").concat(b)
                },
                getRightsManagerAssetUrl: a => "/dashboard/rights-manager/accounts/contents/asset/".concat(a),
                getCustomMatchmakingDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking"),
                getCustomMatchmakingConfigurationDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking?activeTab=Configuration"),
                getCustomMatchmakingAttributesDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking?activeTab=Attributes"),
                getCustomMatchmakingAnalyticsDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking?activeTab=Analytics"),
                getCustomMatchmakingConfigurationCreationUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/create-configuration/").concat(b),
                getCustomMatchmakingEditConfigurationUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/edit-configuration/").concat(b),
                getCustomMatchmakingAttributeCreationUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking/create-attribute"),
                getCustomMatchmakingEditServerAttributeUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/edit-server-attribute/").concat(b),
                getCustomMatchmakingEditPlayerAttributeUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/edit-player-attribute/").concat(b),
                getLocalizationUrl: a => "/dashboard/creations/experiences/".concat(a, "/localization"),
                getDataStoresManagerUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/data-stores"),
                getExtendedServicesUnlock: a => "/dashboard/creations/experiences/".concat(a, "/extended-services"),
                getPaymentsUrl: () => "/dashboard/payments",
                getServerManagementUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    return F(a, b)
                },
                getServerManagementServersUrl: function(a, b) {
                    let c = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                        d = arguments.length > 3 ? arguments[3] : void 0,
                        e = "".concat(F(a, c), "/").concat(b, "/servers");
                    if (!d || 0 === d.length) return e;
                    let f = new URLSearchParams;
                    return f.set("serverStatus", d.join(",")), "".concat(e, "?").concat(f.toString())
                },
                getServerManagementDetailsUrl: function(a, b, c) {
                    let d = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                        e = arguments.length > 4 ? arguments[4] : void 0,
                        f = arguments.length > 5 ? arguments[5] : void 0,
                        g = new URLSearchParams;
                    (null != e || null != f) && g.set("logRange", "custom"), null != e && g.set("logStart", String(e)), null != f && g.set("logEnd", String(f));
                    let h = g.toString();
                    return "".concat(F(a, d), "/").concat(b, "/servers/").concat(c, "/details").concat(h ? "?".concat(h) : "")
                },
                getClientSessionsUrl: (a, b) => {
                    let c = "/dashboard/creations/experiences/".concat(a, "/observability/client-sessions");
                    return void 0 === b ? c : "".concat(c, "?filter_ExitReason=").concat(encodeURIComponent(b))
                },
                getClientSessionDetailsUrl: (a, b, c) => {
                    let d = "/dashboard/creations/experiences/".concat(a, "/observability/client-sessions/").concat(b);
                    return void 0 === c ? d : "".concat(d, "?timestamp=").concat(c)
                },
                getObservabilityServerJobUrl: (a, b, c) => {
                    let d = "/dashboard/creations/experiences/".concat(a, "/observability/server-jobs/").concat(b);
                    return void 0 === c ? d : "".concat(d, "?timestamp=").concat(c)
                },
                getObservabilityDataCapturesUrl: a => "/dashboard/creations/experiences/".concat(a, "/observability/data-captures"),
                getObservabilityDataCaptureCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/observability/data-captures/create"),
                getObservabilityDataCaptureEditUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/observability/data-captures/").concat(I(b), "/edit"),
                getPlayerSupportUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/player-support").concat(b ? "/".concat(b) : ""),
                getComputeFunctionsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/compute-functions").concat(null != b ? "?assetId=".concat(b) : ""),
                getCreateComputeFunctionUrl: a => "/dashboard/creations/experiences/".concat(a, "/compute-functions/create-compute-function"),
                getComputeFunctionInvocationsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/compute-functions/").concat(b, "/invocations"),
                getComputeFunctionInvocationLogsUrl: (a, b, c) => "/dashboard/creations/experiences/".concat(a, "/compute-functions/").concat(b, "/invocations/").concat(encodeURIComponent(c))
            };
        a.s(["creatorStore", 0, {
            getUrl: () => C,
            getAssetUrl: a => "".concat(C, "/asset/").concat(a),
            getSearchUrl: (a, b) => {
                if ("" !== E[a]) return "".concat(C, "/").concat(E[a], "?keyword=").concat(encodeURIComponent(b));
                throw Error("Unsupported search asset type ".concat(a))
            }
        }, "dashboard", 0, J, "decodeDataCaptureKeyPathSegment", 0, a => H.test(a) ? a.replaceAll(/%2E/gi, ".") : a, "developerForum", 0, {
            getBaseUrl: () => "https://devforum.roblox.com",
            getPublicSfxAnnouncementPath: () => "/t/public-sound-effects-upload-are-now-available-for-creators/2980704"
        }, "docs", 0, {
            getUrl: () => D,
            getAiDataSharingUrl: () => "".concat(D, "/ai-data-sharing"),
            getBadgesPublishingUrl: () => "".concat(D, "/production/publishing/badges"),
            getExperiencesPublishingUrl: () => "".concat(D, "/production/publishing/publishing-experiences-and-places"),
            getCrossServerChatUrl: () => "".concat(D, "/chat/cross-server-chat"),
            getStrongLanguageUrl: () => "".concat(D, "/projects/configure-games#allow-strong-language"),
            getSellingOnCreatorStoreUrl: () => "".concat(D, "/production/creator-store#distribute-and-sell-assets"),
            getPassesMonetizationUrl: () => "".concat(D, "/production/monetization/game-passes"),
            getDeveloperProductsMonetizationUrl: () => "".concat(D, "/production/monetization/developer-products"),
            getDeveloperProductsExternalPurchaseSettingsMonetizationUrl: () => "".concat(D, "/production/monetization/developer-products#outside-your-experience"),
            getExternalEligibilityReferenceUrl: () => "".concat(D, "/reference/engine/classes/MarketplaceService#ProcessReceipt"),
            getSubscriptionsMonetizationUrl: () => "".concat(D, "/production/monetization/subscriptions"),
            getSubscriptionsMonetizationAnalyticsUrl: () => "".concat(D, "/production/monetization/subscriptions#subscription-analytics"),
            getPriceOptimizationMonetizationUrl: () => "".concat(D, "/production/monetization/price-optimization"),
            getDynamicPriceCheckMonetizationUrl: () => "".concat(D, "/production/monetization/price-optimization#using-the-dynamic-price-check-tool"),
            getRegionalPricingMonetizationUrl: () => "".concat(D, "/production/monetization/regional-pricing"),
            getPriceLevelsApiMonetizationUrl: () => "".concat(D, "/production/monetization/regional-pricing#protect-your-trades-and-gifts"),
            getManagedPricingMonetizationUrl: () => "".concat(D, "/production/monetization/managed-pricing"),
            getPersonalizedShopsMonetizationUrl: () => "".concat(D, "/production/monetization/shop"),
            getImmersiveAdsMonetizationUrl: () => "".concat(D, "/production/monetization/immersive-ads"),
            getRewardedVideoUrl: () => "".concat(D, "/production/promotion/rewarded-video-ads"),
            getRewardedVideoHudsPreviewUrl: () => "".concat(D, "/production/promotion/rewarded-video-huds-preview"),
            getKidsAndSelectPublishingUrl: () => "".concat(D, "/production/publishing/kids-and-select"),
            getExperienceDetailsPageRewardedAdsUrl: () => "".concat(D, "/production/monetization/immersive-ads"),
            getCreatorStorePublishingUrl: () => "".concat(D, "/production/creator-store#distribute-and-sell-assets"),
            getDecalReferenceUrl: () => "".concat(D, "/reference/engine/classes/Decal"),
            getIntegrityServiceReferenceUrl: () => "".concat(D, "/reference/engine/classes/IntegrityService"),
            getOpenCloudReferenceUrl: () => "".concat(D, "/reference/cloud"),
            getAudioAssetsUrl: () => "".concat(D, "/building-and-visuals/audio/audio-assets"),
            getAssetsUrl: () => "".concat(D, "/projects/assets"),
            getClassicClothingUrl: () => "".concat(D, "/avatar/accessories/classic-clothing"),
            getEarningOnRobloxUrl: () => "".concat(D, "/production/earning-on-roblox"),
            getSettingUpStudioUrl: () => "".concat(D, "/studio/setup"),
            getStudioUrl: () => "".concat(D, "/studio"),
            getPlatformUrl: () => "".concat(D, "/platform"),
            getAnalyticsUrl: () => "".concat(D, "/production/analytics"),
            getAnalyticsErrorReportUrl: () => "".concat(D, "/production/analytics/error-report"),
            getAnalyticsJourneyEventsUrl: () => "".concat(D, "/production/analytics/journey-events"),
            getUnityGuideUrl: () => "".concat(D, "/unity"),
            getUnrealGuideUrl: () => "".concat(D, "/unreal"),
            getEventsPlatformUrl: () => "".concat(D, "/production/promotion/events-platform"),
            getAvatarItemsUrl: () => "".concat(D, "/avatar"),
            getClassicAccessoriesUrl: () => "".concat(D, "/art/accessories/classic-clothing"),
            getModelsUrl: () => "".concat(D, "/parts/models"),
            getMakeupLooksUrl: () => "".concat(D, "/avatar/makeup-looks"),
            getPluginsReferenceUrl: () => "".concat(D, "/reference/engine/classes/Plugin"),
            getVideoFrameReferenceUrl: () => "".concat(D, "/reference/engine/classes/VideoFrame#Video"),
            getMeshPartReferenceUrl: () => "".concat(D, "/reference/engine/classes/MeshPart"),
            getAnimationReferenceUrl: () => "".concat(D, "/reference/engine/classes/Animation"),
            getLocalizationGuideUrl: () => "".concat(D, "/production/localization"),
            getAssistantUrl: () => "".concat(D, "/assistant"),
            getAnalyticsRetentionGuideUrl: () => "".concat(D, "/production/analytics/retention#improve-day-1-retention"),
            getMonetizationNewUserExperienceGuideUrl: () => "".concat(D, "/production/monetization/improve-new-user-experience"),
            getAnalyticsEngagementGuideUrl: () => "".concat(D, "/production/analytics/engagement#improving-average-session-time"),
            getAnalyticsRetentionD7GuideUrl: () => "".concat(D, "/production/analytics/retention#improve-day-7-retention"),
            getAnalyticsRetentionD30GuideUrl: () => "".concat(D, "/production/analytics/retention#improve-day-30-retention"),
            getAnalyticsMonetizationPayerConversionRateGuideUrl: () => "".concat(D, "/production/analytics/monetization#improving-payer-conversion-rate"),
            getAnalyticsMonetizationARPPUGuideUrl: () => "".concat(D, "/production/analytics/monetization#improving-average-revenue-per-paying-user-arppu"),
            getAnalyticsFilterByMetricsGuideUrl: () => "".concat(D, "/production/analytics/analytics-dashboard#filter-by-metrics"),
            getAnalyticsEventTypesUrl: () => "".concat(D, "/production/analytics/event-types"),
            getTemporaryLimitsUrl: () => "".concat(D, "/ui/temporary-limits"),
            getDiscoveryUrl: () => "".concat(D, "/discovery"),
            getDiscoveryBestPracticesUrl: () => "".concat(D, "/discovery#best-practices-for-discovery"),
            getDiscoveryRecommendationUrl: () => "".concat(D, "/discovery#how-recommendation-works"),
            getDiscoveryKeySignalsUrl: () => "".concat(D, "/discovery#key-signals"),
            getDiscoveryGetDiscoveredUrl: () => "".concat(D, "/discovery#how-you-can-get-discovered-via-recommendations"),
            getCreatorStoreAssetModerationUrl: () => "".concat(D, "/production/creator-store#asset-requirements"),
            getCreatorStoreAccountRequirementsUrl: () => "".concat(D, "/production/creator-store#account-requirements"),
            getPerformanceOptimizationUrl: () => "".concat(D, "/performance-optimization"),
            getPromotionalThumbnailsUrl: () => "".concat(D, "/production/promotion/promotional-thumbnails"),
            getExperienceGenresUrl: () => "".concat(D, "/production/publishing/experience-genres"),
            getGenreDefinitionsUrl: () => "".concat(D, "/production/publishing/experience-genres#genre-and-subgenre-descriptions"),
            getExperienceGenresAppealUrl: () => "".concat(D, "/production/publishing/experience-genres#genre-accuracy"),
            getMakeExperiencePublicUrl: () => "".concat(D, "/production/publishing/publish-experiences-and-places#make-experience-public"),
            getPublishGamesUrl: () => "".concat(D, "/production/publishing/publish-games-and-places#publish-games"),
            getOwnershipTransferUrl: () => "".concat(D, "/projects/experience-ownership-transfer"),
            getStreamingUrl: () => "".concat(D, "/workspace/streaming"),
            getAnimationTransferUrl: () => "".concat(D, "/projects/transferring-animations"),
            getGameDesignMissionsUrl: () => "".concat(D, "/production/game-design/introduction-to-quest-design"),
            getGameDesignStarterPackUrl: () => "".concat(D, "/production/game-design/starter-pack-design"),
            getGameDesignBundlesUrl: () => "".concat(D, "/production/game-design/monetization-foundations#bundles"),
            getGameDesignSeasonPassUrl: () => "".concat(D, "/production/game-design/season-pass-design"),
            getGameDesignEngagementRewardsUrl: () => "".concat(D, "/production/game-design/analytics-essentials#engagement-metrics\n"),
            getCloudServicesMemoryStoresAPIRequestsUrl: () => "".concat(D, "/cloud-services/memory-stores/observability#api-request-alerts"),
            getCloudServicesMemoryStoresMemoryUsageUrl: () => "".concat(D, "/cloud-services/memory-stores/observability#memory-usage-alerts"),
            getExperimentationUrl: () => "".concat(D, "/production/experiments"),
            getExperimentationBestPracticesUrl: () => "".concat(D, "/production/experiments#best-practices-for-experiments"),
            getExperimentationDailyResultsUrl: () => "".concat(D, "/production/experiments#daily-results"),
            getExperimentationEarlyHarmMetricsUrl: () => "".concat(D, "/production/experiments#early-harm-metrics"),
            getExperimentationEarlyHarmThresholdsUrl: () => "".concat(D, "/production/experiments#early-harm-thresholds"),
            getExperimentationSrmUrl: () => "".concat(D, "/production/experiments#sample-ratio-mismatch"),
            getExperimentationTargetedValuesUrl: () => "".concat(D, "/production/experiments#how-roblox-resolves-targeted-values"),
            getReleaseNotesUrl: a => "".concat(D, "/release-notes/release-notes-").concat(a),
            getProductIntelligenceApisUrl: () => "".concat(D, "/production/monetization/developer-products#personalize-your-in-experience-store")
        }, "encodeDataCaptureKeyPathSegment", 0, I, "getDataCollectionSettingsUrl", 0, function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "",
                d = new URLSearchParams({
                    ...a ? {
                        roblox: "true"
                    } : {},
                    ...b ? {
                        public: "true"
                    } : {},
                    ...c ? {
                        tab: c
                    } : {}
                }).toString();
            return "/settings/data-collection".concat(d.length > 0 ? "?" : "").concat(d)
        }, "getGroupRoleUrl", 0, a => "/dashboard/group/roles/".concat(a), "getRoadmapUrl", 0, () => "/roadmap", "getUrl", 0, () => "/"], 726474)
    }, 927868, a => {
        a.s(["I", 0, (a, b) => a.includes(b), "h", 0, (a, b) => {
            let c = Object.entries(a).find(a => {
                let [, c] = a;
                return c === b
            });
            return c ? c[0] : null
        }, "s", 0, (a, b) => Object.values(a).includes(b)])
    }]);
})()

//# debugId=69779e31-b7f1-395c-34e7-1d68b8a9dea0
//# sourceMappingURL=0y1b3rq0u2x00.js.map