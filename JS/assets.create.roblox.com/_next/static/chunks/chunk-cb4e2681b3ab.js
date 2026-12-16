;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "72b6d4c8-3b68-0c9e-da1a-42957abdbd9f")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 294109, a => {
        var b = a.i(433659),
            c = a.i(179183),
            d = a.i(643766),
            e = a.i(365434),
            f = a.i(677484),
            g = a.i(785517),
            h = a.i(268953);

        function i(a) {
            return (0, b.g)("MuiDialogActions", a)
        }(0, f.g)("MuiDialogActions", ["root", "spacing"]);
        let j = ["className", "disableSpacing"],
            k = (0, e.s)("div", {
                name: "MuiDialogActions",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, !c.disableSpacing && b.spacing]
                }
            })(a => {
                let {
                    ownerState: b
                } = a;
                return (0, c._)({
                    display: "flex",
                    alignItems: "center",
                    padding: 8,
                    justifyContent: "flex-end",
                    flex: "0 0 auto"
                }, !b.disableSpacing && {
                    "& > :not(style) ~ :not(style)": {
                        marginLeft: 8
                    }
                })
            }),
            l = d.forwardRef(function(a, d) {
                let f = (0, h.u)({
                        props: a,
                        name: "MuiDialogActions"
                    }),
                    {
                        className: l,
                        disableSpacing: m = !1
                    } = f,
                    n = (0, b._)(f, j),
                    o = (0, c._)({}, f, {
                        disableSpacing: m
                    }),
                    p = (a => {
                        let {
                            classes: b,
                            disableSpacing: c
                        } = a;
                        return (0, e.a)({
                            root: ["root", !c && "spacing"]
                        }, i, b)
                    })(o);
                return (0, g.jsx)(k, (0, c._)({
                    className: (0, e.c)(p.root, l),
                    ownerState: o,
                    ref: d
                }, n))
            });
        a.s(["D", 0, l])
    }, 922471, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(294109);
        a.i(785517);
        var g = (0, d.f)({
                name: "DialogActions"
            })({
                root: {
                    justifyContent: "flex-end",
                    padding: 20
                }
            }),
            h = (0, c.forwardRef)(function(a, d) {
                var h = a.classes,
                    i = a.children,
                    j = a.className,
                    k = (0, b.a)(a, ["classes", "children", "className"]),
                    l = g(void 0, {
                        props: {
                            classes: (0, e.f)(h, j)
                        }
                    });
                return c.default.createElement(f.D, (0, b._)({}, k, {
                    classes: l.classes,
                    ref: d
                }), i)
            });
        a.s(["f", 0, h])
    }, 811314, a => {
        var b = a.i(922471);
        a.s(["f", () => b.f])
    }, 796866, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(179183),
            g = a.i(433659),
            h = a.i(365434),
            i = a.i(197240),
            j = a.i(628520),
            k = a.i(785517),
            l = a.i(422166),
            m = a.i(268953);
        let n = ["className", "id"],
            o = (0, h.s)(l.T, {
                name: "MuiDialogTitle",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({
                padding: "16px 24px",
                flex: "0 0 auto"
            }),
            p = c.forwardRef(function(a, b) {
                let d = (0, m.u)({
                        props: a,
                        name: "MuiDialogTitle"
                    }),
                    {
                        className: e,
                        id: l
                    } = d,
                    p = (0, g._)(d, n),
                    q = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, h.a)({
                            root: ["root"]
                        }, i.g, b)
                    })(d),
                    {
                        titleId: r = l
                    } = c.useContext(j.D);
                return (0, k.jsx)(o, (0, f._)({
                    component: "h2",
                    className: (0, h.c)(q.root, e),
                    ownerState: d,
                    ref: b,
                    variant: "h6",
                    id: null != l ? l : r
                }, p))
            });
        var q = (0, d.f)({
                name: "DialogTitle"
            })(function(a) {
                return {
                    root: (0, b._)((0, b._)({}, a.typography.h4), {
                        textAlign: "left",
                        padding: 20,
                        paddingBottom: 8
                    })
                }
            }),
            r = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.children,
                    h = a.className,
                    i = (0, b.a)(a, ["classes", "children", "className"]),
                    j = q(void 0, {
                        props: {
                            classes: (0, e.f)(f, h)
                        }
                    });
                return c.default.createElement(p, (0, b._)({}, i, {
                    classes: j.classes,
                    ref: d
                }), g)
            });
        a.s(["f", 0, r])
    }, 402976, a => {
        var b = a.i(796866);
        a.s(["f", () => b.f])
    }, 730530, a => {
        let b = a => a;
        a.s(["O", 0, a => {
            let {
                translate: b
            } = a;
            return (a, c) => {
                let {
                    key: d
                } = a;
                return b(d, c)
            }
        }, "Q", 0, (a, b) => ({
            key: a,
            namespace: b
        }), "i", 0, a => b(a), "o", 0, a => ({
            key: a,
            namespace: void 0
        }), "q", 0, b, "t", 0, a => {
            let {
                translateHTML: b
            } = a;
            return (a, c, d) => {
                let {
                    key: e
                } = a;
                return b(e, c, d)
            }
        }])
    }, 213067, a => {
        var b = a.i(776203);
        a.s(["f", 0, class extends Error {
            constructor(a, c = "") {
                super("Generic BEDEV1 Error"), (0, b._)(this, "code", void 0), (0, b._)(this, "message", void 0), this.code = a, this.message = c
            }
        }])
    }, 185915, a => {
        a.s(["f", 0, function(a) {
            return a && "object" == typeof a && "response" in a ? a.response : a && "object" == typeof a && "json" in a ? a : null
        }])
    }, 533968, a => {
        var b = a.i(185915);
        a.s(["f", () => b.f])
    }, 227987, a => {
        var b = a.i(185915);
        a.s(["f", 0, async function(a) {
            try {
                var c, d, e;
                let f = (0, b.f)(a);
                if (!f) return null;
                let g = await f.json();
                if (Array.isArray(g.errors) && g.errors.length > 0) {
                    let a = g.errors[0];
                    if (a) return {
                        status: f.status,
                        code: a.code,
                        message: a.message,
                        userFacingMessage: a.userFacingMessage,
                        fieldData: a.fieldData,
                        allErrors: g.errors.map(a => ({
                            code: a.code,
                            message: a.message,
                            userFacingMessage: a.userFacingMessage,
                            fieldData: a.fieldData
                        }))
                    }
                }
                if (void 0 !== g.message || void 0 !== g.code) return {
                    status: f.status,
                    code: "number" == typeof g.code ? g.code : 0,
                    message: null != (c = g.message) ? c : "",
                    userFacingMessage: g.userFacingMessage
                };
                if (void 0 !== g.detail || void 0 !== g.title) return {
                    status: f.status,
                    code: 0,
                    message: null != (d = null != (e = g.detail) ? e : g.title) ? d : ""
                };
                return null
            } catch (a) {
                return null
            }
        }])
    }, 521811, a => {
        var b, c = ((b = c || {}).Click = "click", b.Hover = "hover", b.Load = "load", b);
        a.s(["f", 0, c])
    }, 709337, a => {
        var b = a.i(785517),
            c = a.i(643766);
        let d = (0, c.createContext)(null);
        a.s(["e", 0, a => {
            let {
                children: e,
                trackerClient: f
            } = a, g = (0, c.useMemo)(() => ({
                trackerClient: f
            }), [f]);
            return (0, b.jsx)(d.Provider, {
                value: g,
                children: e
            })
        }, "l", 0, function() {
            let a = (0, c.useContext)(d);
            if (null === a) throw Error("useEventTrackerProvider must be used within a EventTrackerProvider");
            return a
        }])
    }, 759283, 253536, a => {
        var b = a.i(532362),
            c = a.i(307529),
            d = a.i(251622),
            e = a.i(260022);
        let f = "".concat((0, e.H)("global"), "/docs/reference/engine/classes/Player#GetJoinData"),
            g = (0, e.h)("developerArticleProductsInGamePurchasesUrl", "production", "global"),
            h = (0, e.h)("developerArticleBadgesSpecialGameAwardsUrl", "production", "global"),
            i = "".concat((0, e.H)("global"), "/docs/production/monetization/game-passes"),
            j = (0, e.h)("developerArticleCreateVipServerUrl", "production", "global"),
            k = "".concat((0, e.H)("global"), "/docs/production/publishing/publish-experiences-and-places#release-to-the-public"),
            l = "".concat((0, e.H)("global"), "/docs/projects/assets/privacy"),
            m = "".concat((0, e.H)("global"), "/docs/projects/assets/draft-status"),
            n = "".concat((0, e.H)("global"), "/docs/parts/models#distribute-models"),
            o = "".concat((0, e.H)("global"), "/docs/art/marketplace/publishing-to-marketplace#sale-location"),
            p = "".concat((0, e.H)("global"), "/docs/production/monetization/subscriptions#creating-subscriptions"),
            q = "".concat((0, e.H)("global"), "/docs/production/game-design/subscription-design#bundles"),
            r = "".concat((0, e.H)("global"), "/docs/production/monetization/subscriptions#earning-with-subscriptions"),
            s = (0, e.h)("robloxCommunityStandardsUrl", "production", "global"),
            t = "".concat((0, e.H)("global"), "/docs/art/marketplace/marketplace-policy#ugc-program-guidelines"),
            u = "".concat((0, e.H)("global"), "/docs/art/marketplace/marketplace-fees-and-commissions#publishing-advance"),
            v = "".concat((0, e.H)("global"), "/docs/production/publishing/account-verification");
        (0, e.H)("global"), (0, e.H)("global");
        let w = (0, e.h)("ugcSubscriptionTermsOfUseUrl", "production", "global"),
            x = (0, e.h)("robloxTermsOfUseUrl", "production", "global"),
            y = (0, e.h)("advertisingStandardsUrl", "production", "global"),
            z = "".concat((0, e.H)("global"), "/docs/production/publishing/account-verification"),
            A = "".concat((0, e.H)("global"), "/docs/production/monetization/avatar-creation-token");
        a.s(["F", 0, z, "G", 0, u, "I", 0, j, "K", 0, y, "L", 0, m, "M", 0, v, "P", 0, t, "T", 0, "https://about.roblox.com/newsroom/2025/09/roblox-moments-user-generated-discovery", "U", 0, l, "V", 0, x, "W", 0, r, "X", 0, A, "Y", 0, g, "Z", 0, n, "d", 0, p, "e", 0, f, "i", 0, o, "j", 0, h, "k", 0, k, "l", 0, q, "q", 0, i, "v", 0, s, "x", 0, w], 253536);
        let B = {
                [c.f.Place]: d.U.Game,
                [c.f.SharedExperiences]: d.U.Game,
                [c.f.MyExperiences]: d.U.Game,
                [c.f.ShareLink]: d.U.Game,
                [c.f.Moments]: d.U.Game,
                [c.f.TShirt]: d.U.CatalogAsset,
                [c.f.Shirt]: d.U.CatalogAsset,
                [c.f.Pants]: d.U.CatalogAsset,
                [c.f.Hat]: d.U.CatalogAsset,
                [c.f.HairAccessory]: d.U.CatalogAsset,
                [c.f.FaceAccessory]: d.U.CatalogAsset,
                [c.f.NeckAccessory]: d.U.CatalogAsset,
                [c.f.ShoulderAccessory]: d.U.CatalogAsset,
                [c.f.FrontAccessory]: d.U.CatalogAsset,
                [c.f.BackAccessory]: d.U.CatalogAsset,
                [c.f.WaistAccessory]: d.U.CatalogAsset,
                [c.f.TShirtAccessory]: d.U.CatalogAsset,
                [c.f.ShirtAccessory]: d.U.CatalogAsset,
                [c.f.PantsAccessory]: d.U.CatalogAsset,
                [c.f.JacketAccessory]: d.U.CatalogAsset,
                [c.f.SweaterAccessory]: d.U.CatalogAsset,
                [c.f.ShortsAccessory]: d.U.CatalogAsset,
                [c.f.DressSkirtAccessory]: d.U.CatalogAsset,
                [c.f.EmoteAnimation]: d.U.CatalogAsset,
                [c.f.EyebrowAccessory]: d.U.CatalogAsset,
                [c.f.EyelashAccessory]: d.U.CatalogAsset,
                [c.f.FaceMakeup]: d.U.CatalogAsset,
                [c.f.LipMakeup]: d.U.CatalogAsset,
                [c.f.EyeMakeup]: d.U.CatalogAsset,
                [c.f.AvatarBackground]: d.U.CatalogAsset,
                [c.f.AvatarLooks]: d.U.CatalogAsset,
                [c.f.Showcase]: d.U.CatalogAsset,
                [c.f.AllCatalogAsset]: d.U.CatalogAsset,
                [c.f.Decal]: d.U.LibraryAsset,
                [c.f.Image]: d.U.LibraryAsset,
                [c.f.Audio]: d.U.LibraryAsset,
                [c.f.Model]: d.U.LibraryAsset,
                [c.f.Mesh]: d.U.LibraryAsset,
                [c.f.MeshPart]: d.U.LibraryAsset,
                [c.f.Plugin]: d.U.LibraryAsset,
                [c.f.Animation]: d.U.LibraryAsset,
                [c.f.FontFamily]: d.U.LibraryAsset,
                [c.f.Video]: d.U.LibraryAsset,
                [c.f.Event]: d.U.Event,
                [c.f.PastEvent]: d.U.Event,
                [c.f.DraftEvent]: d.U.Event,
                [c.f.UpcomingEvent]: d.U.Event,
                [c.f.StorePreviewVideo]: d.U.LibraryAsset,
                [c.f.GamePreviewVideo]: d.U.LibraryAsset,
                [c.f.TextDocument]: d.U.LibraryAsset,
                [c.f.Voice]: d.U.LibraryAsset,
                [c.f.AssetPermissionRequests]: d.U.Game
            },
            C = {
                [d.U.Game]: "experiences",
                [d.U.CatalogAsset]: "catalog",
                [d.U.LibraryAsset]: "library",
                [d.U.Bundle]: "bundle",
                [d.U.Badge]: "badges",
                [d.U.GamePass]: "passes",
                [d.U.DeveloperProduct]: "developer-products",
                [d.U.TranslatorGame]: "experiences",
                [d.U.Places]: "places",
                [d.U.CreatedPlaces]: "places",
                [d.U.Event]: "events",
                [d.U.Notifications]: "notifications",
                [d.U.ExperienceSubscription]: "experience-subscriptions",
                [d.U.Advanced]: "advanced",
                [d.U.AvatarCreationToken]: "avatar-creation-tokens",
                [d.U.ReferralRewards]: "referral-reward-details",
                [d.U.Environment]: "environments",
                [d.U.Look]: "look",
                [d.U.Alert]: "alerts",
                [d.U.Journey]: "analytics/journeys",
                [d.U.DataCapture]: "data-captures"
            },
            D = {
                [d.U.Game]: b.V.gameIcon,
                [d.U.CatalogAsset]: b.V.assetThumbnail,
                [d.U.LibraryAsset]: b.V.assetThumbnail,
                [d.U.Bundle]: b.V.bundleThumbnail,
                [d.U.Badge]: b.V.badgeIcon,
                [d.U.GamePass]: b.V.gamePassIcon,
                [d.U.DeveloperProduct]: b.V.developerProductIcon,
                [d.U.TranslatorGame]: b.V.gameIcon,
                [d.U.Places]: b.V.placeIcon,
                [d.U.CreatedPlaces]: b.V.placeIcon,
                [d.U.Event]: b.V.universeThumbnail,
                [d.U.Notifications]: b.V.assetThumbnail,
                [d.U.ExperienceSubscription]: b.V.assetThumbnail,
                [d.U.Advanced]: b.V.assetThumbnail,
                [d.U.AvatarCreationToken]: b.V.bundleThumbnail,
                [d.U.ReferralRewards]: b.V.assetThumbnail,
                [d.U.Environment]: b.V.universeThumbnail,
                [d.U.Alert]: b.V.universeThumbnail,
                [d.U.Journey]: b.V.universeThumbnail,
                [d.U.DataCapture]: b.V.universeThumbnail,
                [d.U.Look]: b.V.assetThumbnail
            },
            E = {
                [d.U.Game]: b.X.AutoGenerated,
                [d.U.Bundle]: b.X.AutoGenerated,
                [d.U.CatalogAsset]: b.X.PlaceHolder,
                [d.U.LibraryAsset]: b.X.AutoGenerated,
                [d.U.Badge]: b.X.AutoGenerated,
                [d.U.GamePass]: b.X.AutoGenerated,
                [d.U.DeveloperProduct]: b.X.AutoGenerated,
                [d.U.TranslatorGame]: b.X.PlaceHolder,
                [d.U.Places]: b.X.AutoGenerated,
                [d.U.CreatedPlaces]: b.X.AutoGenerated,
                [d.U.Event]: b.X.PlaceHolder,
                [d.U.Notifications]: b.X.AutoGenerated,
                [d.U.ExperienceSubscription]: b.X.AutoGenerated,
                [d.U.Advanced]: b.X.AutoGenerated,
                [d.U.AvatarCreationToken]: b.X.AutoGenerated,
                [d.U.ReferralRewards]: b.X.AutoGenerated,
                [d.U.Environment]: b.X.AutoGenerated,
                [d.U.Look]: b.X.AutoGenerated,
                [d.U.Alert]: b.X.AutoGenerated,
                [d.U.Journey]: b.X.AutoGenerated,
                [d.U.DataCapture]: b.X.AutoGenerated
            },
            F = {
                [c.f.Place]: "Label.Games",
                [c.f.MyExperiences]: "Label.Games",
                [c.f.SharedExperiences]: "Label.Games",
                [c.f.TShirt]: "Label.TShirts",
                [c.f.Shirt]: "Label.Shirts",
                [c.f.Pants]: "Label.Pants",
                [c.f.Hat]: "Label.Hats",
                [c.f.HairAccessory]: "Label.HairAccessories",
                [c.f.FaceAccessory]: "Label.FaceAccessories",
                [c.f.NeckAccessory]: "Label.NeckAccessories",
                [c.f.ShoulderAccessory]: "Label.ShoulderAccessories",
                [c.f.FrontAccessory]: "Label.FrontAccessories",
                [c.f.BackAccessory]: "Label.BackAccessories",
                [c.f.WaistAccessory]: "Label.WaistAccessories",
                [c.f.TShirtAccessory]: "Label.TShirts",
                [c.f.ShirtAccessory]: "Label.Shirts",
                [c.f.PantsAccessory]: "Label.Pants",
                [c.f.JacketAccessory]: "Label.Jackets",
                [c.f.SweaterAccessory]: "Label.Sweaters",
                [c.f.ShortsAccessory]: "Label.ShortsAccessories",
                [c.f.DressSkirtAccessory]: "Label.Skirts",
                [c.f.EmoteAnimation]: "Label.Emote",
                [c.f.EyebrowAccessory]: "Label.EyebrowAccessories",
                [c.f.EyelashAccessory]: "Label.EyelashAccessories",
                [c.f.FaceMakeup]: "Label.FaceMakeupAccessories",
                [c.f.LipMakeup]: "Label.LipMakeupAccessories",
                [c.f.EyeMakeup]: "Label.EyeMakeupAccessories",
                [c.f.AvatarBackground]: "Label.Backgrounds",
                [c.f.AvatarLooks]: "Label.Avatars",
                [c.f.Showcase]: "Label.Showcases",
                [c.f.AllCatalogAsset]: "Label.AllAssetTypes",
                [c.f.Decal]: "Label.Decals",
                [c.f.Image]: "Label.Images",
                [c.f.Audio]: "Label.Audios",
                [c.f.Model]: "Label.Models",
                [c.f.Mesh]: "Label.Meshes",
                [c.f.MeshPart]: "Label.MeshParts",
                [c.f.Plugin]: "Label.Plugins",
                [c.f.FontFamily]: "Label.FontFamily",
                [c.f.Animation]: "Label.Animations",
                [c.f.Video]: "Label.Videos",
                [c.f.Event]: "Label.Events",
                [c.f.PastEvent]: "Label.PastEvents",
                [c.f.DraftEvent]: "Label.DraftEvents",
                [c.f.UpcomingEvent]: "Label.UpcomingEvents",
                [c.f.ShareLink]: "Label.ShareLinks",
                [c.f.Moments]: "Label.Moments",
                [c.f.StorePreviewVideo]: "Label.StorePreviewVideo",
                [c.f.GamePreviewVideo]: "Label.GamePreviewVideo",
                [c.f.TextDocument]: "Label.TextDocuments",
                [c.f.Voice]: "Label.Voices",
                [c.f.AssetPermissionRequests]: "Label.Requests"
            },
            G = {
                [c.f.Place]: "Label.Games",
                [c.f.MyExperiences]: "Label.Games",
                [c.f.SharedExperiences]: "Label.Games",
                [c.f.TShirt]: "Label.TShirt",
                [c.f.Shirt]: "Label.Shirt",
                [c.f.Pants]: "Label.Pants",
                [c.f.Hat]: "Label.Hat",
                [c.f.HairAccessory]: "Label.HairAccessory",
                [c.f.FaceAccessory]: "Label.FaceAccessory",
                [c.f.NeckAccessory]: "Label.NeckAccessory",
                [c.f.ShoulderAccessory]: "Label.ShoulderAccessory",
                [c.f.FrontAccessory]: "Label.FrontAccessory",
                [c.f.BackAccessory]: "Label.BackAccessory",
                [c.f.WaistAccessory]: "Label.WaistAccessory",
                [c.f.TShirtAccessory]: "Label.TShirt",
                [c.f.ShirtAccessory]: "Label.Shirt",
                [c.f.PantsAccessory]: "Label.Pants",
                [c.f.JacketAccessory]: "Label.Jacket",
                [c.f.SweaterAccessory]: "Label.Sweater",
                [c.f.ShortsAccessory]: "Label.ShortsAccessories",
                [c.f.DressSkirtAccessory]: "Label.Skirt",
                [c.f.EmoteAnimation]: "Label.Emote",
                [c.f.EyebrowAccessory]: "Label.EyebrowAccessory",
                [c.f.EyelashAccessory]: "Label.EyelashAccessory",
                [c.f.FaceMakeup]: "Label.FaceMakeup",
                [c.f.LipMakeup]: "Label.LipMakeup",
                [c.f.EyeMakeup]: "Label.EyeMAkeup",
                [c.f.AvatarBackground]: "Label.AvatarBackground",
                [c.f.AvatarLooks]: "Label.Avatars",
                [c.f.Showcase]: "Label.Showcase",
                [c.f.AllCatalogAsset]: "Label.AllAssetTypes",
                [c.f.Decal]: "Label.Decal",
                [c.f.Image]: "Label.Image",
                [c.f.Audio]: "Label.Audios",
                [c.f.Model]: "Label.Model",
                [c.f.Mesh]: "Label.Mesh",
                [c.f.MeshPart]: "Label.MeshPart",
                [c.f.Plugin]: "Label.Plugin",
                [c.f.Animation]: "Label.Animation",
                [c.f.FontFamily]: "Label.FontFamily",
                [c.f.Video]: "Label.Video",
                [c.f.Event]: "Label.Event",
                [c.f.PastEvent]: "Label.PastEvent",
                [c.f.DraftEvent]: "Label.DraftEvent",
                [c.f.UpcomingEvent]: "Label.UpcomingEvent",
                [c.f.ShareLink]: "Label.ShareLink",
                [c.f.Moments]: "Label.Moments",
                [c.f.StorePreviewVideo]: "Label.StorePreviewVideo",
                [c.f.GamePreviewVideo]: "Label.GamePreviewVideo",
                [c.f.TextDocument]: "Label.TextDocument",
                [c.f.Voice]: "Label.Voice",
                [c.f.AssetPermissionRequests]: "Label.Requests"
            },
            H = {
                [d.U.Game]: "Label.Games",
                [d.U.CatalogAsset]: "Label.AvatarItems",
                [d.U.Bundle]: "Label.AvatarItem",
                [d.U.LibraryAsset]: "Label.DevelopmentItems",
                [d.U.Badge]: "Label.Badges",
                [d.U.GamePass]: "Label.GamePasses",
                [d.U.DeveloperProduct]: "Label.DeveloperProducts",
                [d.U.TranslatorGame]: "Label.TranslatorGame",
                [d.U.Places]: "Label.Places",
                [d.U.CreatedPlaces]: "Label.Places",
                [d.U.Event]: "Label.Events",
                [d.U.Notifications]: "Label.Notifications",
                [d.U.ExperienceSubscription]: "Label.Subscriptions",
                [d.U.Advanced]: "Header.Title",
                [d.U.AvatarCreationToken]: "Label.AvatarCreationTokens",
                [d.U.ReferralRewards]: "Label.ReferralRewards",
                [d.U.Environment]: "Label.Environments",
                [d.U.Look]: "Label.Looks",
                [d.U.Alert]: "Heading.Alerts",
                [d.U.Journey]: "Heading.Journeys",
                [d.U.DataCapture]: "Heading.DataCaptures"
            },
            I = {
                [d.U.Game]: "Label.Game",
                [d.U.CatalogAsset]: "Label.AvatarItem",
                [d.U.Bundle]: "Label.AvatarItem",
                [d.U.LibraryAsset]: "Label.DevelopmentItem",
                [d.U.Badge]: "Label.Badge",
                [d.U.GamePass]: "Label.GamePass",
                [d.U.DeveloperProduct]: "Label.DeveloperProduct",
                [d.U.TranslatorGame]: "Label.TranslatorGame",
                [d.U.Places]: "Label.Place",
                [d.U.CreatedPlaces]: "Label.Places",
                [d.U.Event]: "Label.Event",
                [d.U.Notifications]: "Label.Notifications",
                [d.U.ExperienceSubscription]: "Label.Subscription",
                [d.U.Advanced]: "Header.Title",
                [d.U.AvatarCreationToken]: "Label.Token",
                [d.U.ReferralRewards]: "Label.ReferralRewards",
                [d.U.Environment]: "Label.Environment",
                [d.U.Look]: "Label.Looks",
                [d.U.Alert]: "Heading.Alert",
                [d.U.Journey]: "Heading.Journey",
                [d.U.DataCapture]: "Heading.DataCapture"
            },
            J = {
                [d.U.Game]: "Heading.Game",
                [d.U.CatalogAsset]: "Heading.AvatarItem",
                [d.U.Bundle]: "Heading.AvatarItem",
                [d.U.LibraryAsset]: "Heading.DevelopmentItem",
                [d.U.Badge]: "Heading.Badge",
                [d.U.GamePass]: "Heading.Pass",
                [d.U.DeveloperProduct]: "Heading.DeveloperProduct",
                [d.U.TranslatorGame]: "Heading.TranslatorGame",
                [d.U.Places]: "Heading.Place",
                [d.U.CreatedPlaces]: "Heading.Place",
                [d.U.Event]: "Heading.Event",
                [d.U.Notifications]: "Heading.Notifications.CreateContent",
                [d.U.ExperienceSubscription]: "Heading.Subscription",
                [d.U.Advanced]: "Header.Title",
                [d.U.AvatarCreationToken]: "Label.AvatarCreationToken",
                [d.U.ReferralRewards]: "Heading.ReferralRewards",
                [d.U.Environment]: "Heading.Environment",
                [d.U.Look]: "Heading.Looks",
                [d.U.Alert]: "Heading.Alert",
                [d.U.Journey]: "Heading.Journey",
                [d.U.DataCapture]: "Heading.DataCapture"
            },
            K = {
                [d.U.Game]: null,
                [d.U.CatalogAsset]: null,
                [d.U.Bundle]: null,
                [d.U.LibraryAsset]: null,
                [d.U.Badge]: "badges/create",
                [d.U.GamePass]: "passes/create",
                [d.U.DeveloperProduct]: "developer-products/create",
                [d.U.ReferralRewards]: "referral-reward-details/create",
                [d.U.TranslatorGame]: null,
                [d.U.Places]: null,
                [d.U.CreatedPlaces]: null,
                [d.U.Event]: "events/create",
                [d.U.Notifications]: null,
                [d.U.ExperienceSubscription]: "experience-subscriptions/create",
                [d.U.Advanced]: null,
                [d.U.AvatarCreationToken]: "avatar-creation-tokens/create",
                [d.U.Environment]: "environments/create",
                [d.U.Look]: "looks/create",
                [d.U.Alert]: "alerts/create",
                [d.U.Journey]: "analytics/journeys/create",
                [d.U.DataCapture]: "observability/data-captures/create"
            },
            L = {
                [d.U.Game]: null,
                [d.U.CatalogAsset]: null,
                [d.U.Bundle]: null,
                [d.U.LibraryAsset]: null,
                [d.U.Badge]: "badges/reorder",
                [d.U.ReferralRewards]: null,
                [d.U.GamePass]: null,
                [d.U.DeveloperProduct]: null,
                [d.U.TranslatorGame]: null,
                [d.U.Places]: null,
                [d.U.CreatedPlaces]: null,
                [d.U.Event]: null,
                [d.U.Notifications]: null,
                [d.U.ExperienceSubscription]: null,
                [d.U.Advanced]: null,
                [d.U.AvatarCreationToken]: null,
                [d.U.Environment]: null,
                [d.U.Look]: null,
                [d.U.Alert]: null,
                [d.U.Journey]: null,
                [d.U.DataCapture]: null
            },
            M = {
                [d.U.Badge]: h,
                [d.U.DeveloperProduct]: g,
                [d.U.GamePass]: i,
                [d.U.CatalogAsset]: o,
                [d.U.ExperienceSubscription]: p,
                [d.U.AvatarCreationToken]: A,
                [d.U.Look]: void 0
            };
        a.s(["A", 0, 3e3, "I", 0, E, "K", 0, B, "M", 0, F, "Y", 0, L, "Z", 0, "fulfilled", "b", 0, G, "e", 0, C, "h", 0, -1, "j", 0, D, "l", 0, "rejected", "m", 0, I, "n", 0, M, "r", 0, K, "w", 0, H, "x", 0, J], 759283)
    }, 307529, a => {
        var b, c = ((b = c || {}).Place = "Place", b.MyExperiences = "MyExperiences", b.SharedExperiences = "SharedExperiences", b.TShirt = "TShirt", b.Shirt = "Shirt", b.Pants = "Pants", b.Hat = "Hat", b.HairAccessory = "HairAccessory", b.FaceAccessory = "FaceAccessory", b.NeckAccessory = "NeckAccessory", b.ShoulderAccessory = "ShoulderAccessory", b.FrontAccessory = "FrontAccessory", b.BackAccessory = "BackAccessory", b.WaistAccessory = "WaistAccessory", b.TShirtAccessory = "TShirtAccessory", b.ShirtAccessory = "ShirtAccessory", b.PantsAccessory = "PantsAccessory", b.JacketAccessory = "JacketAccessory", b.SweaterAccessory = "SweaterAccessory", b.ShortsAccessory = "ShortsAccessory", b.DressSkirtAccessory = "DressSkirtAccessory", b.EyebrowAccessory = "EyebrowAccessory", b.EyelashAccessory = "EyelashAccessory", b.FaceMakeup = "FaceMakeup", b.LipMakeup = "LipMakeup", b.EyeMakeup = "EyeMakeup", b.AvatarBackground = "AvatarBackground", b.AvatarLooks = "AvatarLooks", b.Showcase = "Showcase", b.Decal = "Decal", b.Image = "Image", b.Audio = "Audio", b.Model = "Model", b.Mesh = "Mesh", b.MeshPart = "MeshPart", b.Plugin = "Plugin", b.EmoteAnimation = "EmoteAnimation", b.Animation = "Animation", b.Video = "Video", b.TextDocument = "TextDocument", b.Voice = "Voice", b.Event = "Event", b.UpcomingEvent = "UpcomingEvent", b.DraftEvent = "DraftEvent", b.PastEvent = "PastEvent", b.FontFamily = "FontFamily", b.ShareLink = "ShareLink", b.Moments = "Moments", b.StorePreviewVideo = "StorePreviewVideo", b.GamePreviewVideo = "GamePreviewVideo", b.AllCatalogAsset = "All", b.AssetPermissionRequests = "AssetPermissionRequests", b);
        a.s(["f", 0, c])
    }, 17829, a => {
        var b, c = ((b = c || {}).User = "User", b.Group = "Group", b);
        a.s(["f", 0, c])
    }, 251622, a => {
        var b, c = ((b = c || {}).Game = "Game", b.Bundle = "Bundle", b.CatalogAsset = "CatalogAsset", b.LibraryAsset = "LibraryAsset", b.GamePass = "Pass", b.Badge = "Badge", b.DeveloperProduct = "DeveloperProduct", b.TranslatorGame = "TranslatorGame", b.Places = "Places", b.CreatedPlaces = "CreatedPlaces", b.Event = "Event", b.Notifications = "Notifications", b.ExperienceSubscription = "Subscription", b.Advanced = "Advanced", b.AvatarCreationToken = "AvatarCreationToken", b.ReferralRewards = "ReferralRewards", b.Environment = "Environment", b.Look = "Look", b.Alert = "Alert", b.Journey = "Journey", b.DataCapture = "DataCapture", b);
        let d = Object.values(c);
        a.s(["T", 0, a => d.includes(a), "U", 0, c])
    }, 927868, a => {
        a.s(["I", 0, (a, b) => a.includes(b), "h", 0, (a, b) => {
            let c = Object.entries(a).find(a => {
                let [, c] = a;
                return c === b
            });
            return c ? c[0] : null
        }, "s", 0, (a, b) => Object.values(a).includes(b)])
    }, 114209, 559227, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(128252),
            e = a.i(773057),
            f = a.i(392782);
        let g = (0, c.createContext)({
            isLoadingGame: !1,
            isErrorLoadingGame: !1,
            canConfigure: !1,
            gameDetails: null,
            refreshGameDetails: () => {
                throw Error("Not implemented")
            }
        });
        g.displayName = "Game", a.s(["f", 0, g], 559227);
        var h = a.i(776203),
            i = a.i(252842),
            j = a.i(533968);
        let k = new class {
            async getGameDetail(a, b) {
                var c, d, e;
                if (!b && this.gameDetailsMap.has(a)) return null != (c = this.gameDetailsMap.get(a)) ? c : null;
                try {
                    let b = null != (d = null == (e = (await this.gamesClient.getDetails([a])).data) ? void 0 : e[0]) ? d : null;
                    return b && this.gameDetailsMap.set(a, b), b
                } catch (c) {
                    let b = (0, j.f)(c);
                    if ((null == b ? void 0 : b.status) === i.R.BAD_REQUEST) return null;
                    throw console.log("Could not fetch game details for universeId ".concat(a)), c
                }
            }
            async getConfiguration(a, b) {
                if (!b && this.gameConfigurationMap.has(a)) {
                    var c;
                    return null != (c = this.gameConfigurationMap.get(a)) ? c : null
                }
                try {
                    return await this.developClient.getUniverseConfiguration(a), this.gameConfigurationMap.set(a, !0), !0
                } catch (c) {
                    let b = (0, j.f)(c);
                    if ((null == b ? void 0 : b.status) === i.R.FORBIDDEN) return this.gameConfigurationMap.set(a, !1), !1;
                    return console.warn("Could not fetch game details for universeId ".concat(a)), null
                }
            }
            constructor(a, b) {
                (0, h._)(this, "gamesClient", void 0), (0, h._)(this, "developClient", void 0), (0, h._)(this, "gameDetailsMap", void 0), (0, h._)(this, "gameConfigurationMap", void 0), this.gamesClient = a, this.developClient = b, this.gameDetailsMap = new Map, this.gameConfigurationMap = new Map
            }
        }(f.f, e.f);
        a.s(["U", 0, a => {
            let {
                requestedGameId: e,
                children: f
            } = a, h = (0, d.useRouter)(), [i, j] = (0, c.useState)(!0), [l, m] = (0, c.useState)(null), [n, o] = (0, c.useState)(null), [p, q] = (0, c.useState)(!1), [r, s] = (0, c.useState)(), t = (0, c.useRef)(0), u = (0, c.useCallback)(async function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    c = t.current += 1,
                    d = k.getConfiguration(a),
                    e = k.getGameDetail(a, b),
                    [f, g] = await Promise.allSettled([d, e]);
                c === t.current && ("fulfilled" === f.status ? m(f.value) : m(null), "fulfilled" === g.status ? (q(!1), o(g.value)) : ("rejected" === g.status ? q(!0) : q(!1), o(null)), s(a), j(!1))
            }, []), v = (0, c.useMemo)(() => {
                let {
                    id: a
                } = h.query;
                return e || ("string" == typeof a ? parseInt(a, 10) : void 0)
            }, [e, h.query]), w = (0, c.useCallback)(() => v ? u(v, !0) : Promise.reject(Error("Cannot refresh game details without a game ID")), [v, u]);
            (0, c.useEffect)(() => {
                try {
                    if (void 0 !== v && !Number.isNaN(v) && v > 0) return void u(v);
                    t.current += 1, s(void 0), m(null), o(null), q(!1), j(!1)
                } catch (a) {
                    console.warn("Could not fetch game details for universeId ".concat(v))
                }
            }, [v, u]);
            let x = i || void 0 !== v && !Number.isNaN(v) && v > 0 && r !== v,
                y = (0, c.useMemo)(() => ({
                    isLoadingGame: x,
                    canConfigure: l,
                    gameDetails: n,
                    isErrorLoadingGame: p,
                    refreshGameDetails: w
                }), [x, l, n, p, w]);
            return (0, b.jsx)(g.Provider, {
                value: y,
                children: f
            })
        }, "i", 0, function() {
            let a = (0, c.useContext)(g);
            if (null === a) throw Error("useCurrentGame must be used within a GameProvider");
            return a
        }], 114209)
    }]);
})()

//# debugId=72b6d4c8-3b68-0c9e-da1a-42957abdbd9f
//# sourceMappingURL=1ghb6b1hxej81.js.map