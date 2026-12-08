;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "0422d75a-bc7b-6241-7330-7da36423ef8f")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 803087, a => {
        var b = a.i(415858),
            c = function(a, b) {
                return (c = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function d(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function e(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function f(a) {
            return a
        }

        function g(a) {
            return a
        }

        function h(a) {
            return a
        }

        function i(a) {
            return a
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                duration: (0, b.u)(c, "duration") ? c.duration : void 0,
                usage: (0, b.u)(c, "usage") ? c.usage : void 0,
                capacity: (0, b.u)(c, "capacity") ? c.capacity : void 0,
                expirationTime: (0, b.u)(c, "expirationTime") ? null === c.expirationTime ? null : new Date(c.expirationTime) : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;
        var k = function(a) {
            function k() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function d() {
                    this.constructor = a
                }
                c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
            }(k, a), k.prototype.marketplacePublishingRequirementsApiGetRequirementsRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, k, l;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.marketplaceType && (d.MarketplaceType = a.marketplaceType), void 0 !== a.assetType && (d.AssetType = a.assetType), a.assetSubTypes && (d.AssetSubTypes = a.assetSubTypes), void 0 !== a.assetId && (d.AssetId = a.assetId), void 0 !== a.assetVersionNumber && (d.AssetVersionNumber = a.assetVersionNumber), a.requirementChecks && (d.RequirementChecks = a.requirementChecks), k = {}, [4, this.request({
                                    path: "/v1/requirements",
                                    schemaPath: "/v1/requirements",
                                    method: "GET",
                                    headers: k,
                                    query: d
                                }, c)];
                            case 1:
                                return l = e.sent(), [2, new b.H(l, function(a) {
                                    var c, d, e, k, l, m, n;
                                    return null == a ? a : {
                                        publishing: (0, b.u)(a, "publishing") ? null == (c = a.publishing) ? c : {
                                            restrictions: (0, b.u)(c, "restrictions") ? null === c.restrictions ? null : c.restrictions.map(f) : void 0,
                                            allowedSubTypes: (0, b.u)(c, "allowedSubTypes") ? null === c.allowedSubTypes ? null : c.allowedSubTypes.map(g) : void 0,
                                            isAllowed: (0, b.u)(c, "isAllowed") ? c.isAllowed : void 0
                                        } : void 0,
                                        verification: (0, b.u)(a, "verification") ? null == (d = a.verification) ? d : {
                                            isVerified: (0, b.u)(d, "isVerified") ? d.isVerified : void 0,
                                            status: (0, b.u)(d, "status") ? d.status : void 0,
                                            supportedTypes: (0, b.u)(d, "supportedTypes") ? null === d.supportedTypes ? null : d.supportedTypes.map(i) : void 0
                                        } : void 0,
                                        sellerOnboarding: (0, b.u)(a, "sellerOnboarding") ? null == (e = a.sellerOnboarding) ? e : {
                                            restrictions: (0, b.u)(e, "restrictions") ? null === e.restrictions ? null : e.restrictions.map(f) : void 0,
                                            isAllowed: (0, b.u)(e, "isAllowed") ? e.isAllowed : void 0
                                        } : void 0,
                                        pricing: (0, b.u)(a, "pricing") ? null == (k = a.pricing) ? k : {
                                            restrictions: (0, b.u)(k, "restrictions") ? null === k.restrictions ? null : k.restrictions.map(f) : void 0,
                                            isAllowed: (0, b.u)(k, "isAllowed") ? k.isAllowed : void 0
                                        } : void 0,
                                        openUse: (0, b.u)(a, "openUse") ? null == (l = a.openUse) ? l : {
                                            restrictions: (0, b.u)(l, "restrictions") ? null === l.restrictions ? null : l.restrictions.map(f) : void 0,
                                            isAllowed: (0, b.u)(l, "isAllowed") ? l.isAllowed : void 0
                                        } : void 0,
                                        roles: (0, b.u)(a, "roles") ? null == (m = a.roles) ? m : {
                                            roles: (0, b.u)(m, "roles") ? null === m.roles ? null : m.roles.map(h) : void 0
                                        } : void 0,
                                        assetConfigMetadata: (0, b.u)(a, "assetConfigMetadata") ? null == (n = a.assetConfigMetadata) ? n : {
                                            restrictions: (0, b.u)(n, "restrictions") ? null === n.restrictions ? null : n.restrictions.map(f) : void 0
                                        } : void 0,
                                        quotas: (0, b.u)(a, "quotas") ? null === a.quotas ? null : a.quotas.map(j) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, k.prototype.marketplacePublishingRequirementsApiGetRequirements = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.marketplacePublishingRequirementsApiGetRequirementsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, k
        }(b._);
        a.s(["J", 0, {
            Invalid: "Invalid",
            Authorization: "Authorization",
            Verification: "Verification",
            Quota: "Quota",
            AssetType: "AssetType",
            SafetyStatus: "SafetyStatus",
            KillSwitch: "KillSwitch",
            SellerAccountNotOnboarded: "SellerAccountNotOnboarded",
            SellerAccountRestricted: "SellerAccountRestricted",
            UnsupportedAssetOwner: "UnsupportedAssetOwner",
            Chargebacks: "Chargebacks",
            Moderation: "Moderation",
            ModerationHistory: "ModerationHistory",
            AssetModeration: "AssetModeration",
            AudioDuration: "AudioDuration",
            Packages: "Packages",
            CompositeAssetSubcomponentsRestricted: "CompositeAssetSubcomponentsRestricted",
            PricedAsset: "PricedAsset",
            RightsClaim: "RightsClaim",
            CompositeAssetSubcomponentsEligibilityPending: "CompositeAssetSubcomponentsEligibilityPending",
            UnsupportedSellerCountry: "UnsupportedSellerCountry",
            CompositeAssetLatestVersionUnverified: "CompositeAssetLatestVersionUnverified",
            CompositeAssetBrokenUnknownPermissions: "CompositeAssetBrokenUnknownPermissions",
            CompositeAssetBrokenDependenciesLimit: "CompositeAssetBrokenDependenciesLimit",
            CompositeAssetBrokenReferencedAssetNotFound: "CompositeAssetBrokenReferencedAssetNotFound",
            NotOriginalCreatorOfGroupAsset: "NotOriginalCreatorOfGroupAsset",
            CompositeAssetRevertedToUnevaluatedVersion: "CompositeAssetRevertedToUnevaluatedVersion",
            TwoStepVerification: "TwoStepVerification",
            AgeVerification: "AgeVerification",
            SocialLinkCreate: "SocialLinkCreate",
            SocialLinkView: "SocialLinkView",
            NoPublishedVersion: "NoPublishedVersion"
        }, "Y", 0, {
            Invalid: "Invalid",
            Creator: "Creator"
        }, "n", 0, {
            Invalid: "Invalid",
            Reseller: "Reseller"
        }, "s", 0, {
            Invalid: "Invalid",
            Image: "Image",
            Tshirt: "Tshirt",
            Audio: "Audio",
            Mesh: "Mesh",
            Lua: "Lua",
            Html: "Html",
            Text: "Text",
            Hat: "Hat",
            Place: "Place",
            Model: "Model",
            Shirt: "Shirt",
            Pants: "Pants",
            Decal: "Decal",
            Avatar: "Avatar",
            Head: "Head",
            Face: "Face",
            Gear: "Gear",
            Badge: "Badge",
            GroupEmblem: "GroupEmblem",
            Animation: "Animation",
            Arms: "Arms",
            Legs: "Legs",
            Torso: "Torso",
            RightArm: "RightArm",
            LeftArm: "LeftArm",
            LeftLeg: "LeftLeg",
            RightLeg: "RightLeg",
            Package: "Package",
            YoutubeVideo: "YoutubeVideo",
            GamePass: "GamePass",
            App: "App",
            Code: "Code",
            Plugin: "Plugin",
            SolidModel: "SolidModel",
            MeshPart: "MeshPart",
            HairAccessory: "HairAccessory",
            FaceAccessory: "FaceAccessory",
            NeckAccessory: "NeckAccessory",
            ShoulderAccessory: "ShoulderAccessory",
            FrontAccessory: "FrontAccessory",
            BackAccessory: "BackAccessory",
            WaistAccessory: "WaistAccessory",
            ClimbAnimation: "ClimbAnimation",
            DeathAnimation: "DeathAnimation",
            FallAnimation: "FallAnimation",
            IdleAnimation: "IdleAnimation",
            JumpAnimation: "JumpAnimation",
            RunAnimation: "RunAnimation",
            SwimAnimation: "SwimAnimation",
            WalkAnimation: "WalkAnimation",
            PoseAnimation: "PoseAnimation",
            LocalizationTableManifest: "LocalizationTableManifest",
            LocalizationTableTranslation: "LocalizationTableTranslation",
            EmoteAnimation: "EmoteAnimation",
            Video: "Video",
            TexturePack: "TexturePack",
            TshirtAccessory: "TshirtAccessory",
            ShirtAccessory: "ShirtAccessory",
            PantsAccessory: "PantsAccessory",
            JacketAccessory: "JacketAccessory",
            SweaterAccessory: "SweaterAccessory",
            ShortsAccessory: "ShortsAccessory",
            LeftShoeAccessory: "LeftShoeAccessory",
            RightShoeAccessory: "RightShoeAccessory",
            DressSkirtAccessory: "DressSkirtAccessory",
            FontFamily: "FontFamily",
            FontFace: "FontFace",
            MeshHiddenSurfaceRemoval: "MeshHiddenSurfaceRemoval",
            EyebrowAccessory: "EyebrowAccessory",
            EyelashAccessory: "EyelashAccessory",
            MoodAnimation: "MoodAnimation",
            DynamicHead: "DynamicHead",
            CodeSnippet: "CodeSnippet",
            AdsVideo: "AdsVideo",
            OtaUpdate: "OtaUpdate",
            Screenshot: "Screenshot",
            RuntimePropertySet: "RuntimePropertySet",
            StorePreviewVideo: "StorePreviewVideo",
            GamePreviewVideo: "GamePreviewVideo",
            CreatorExperienceConfig: "CreatorExperienceConfig",
            FaceMakeup: "FaceMakeup",
            LipMakeup: "LipMakeup",
            EyeMakeup: "EyeMakeup"
        }, "v", 0, k, "y", 0, {
            Invalid: "Invalid",
            SellerOnboarding: "SellerOnboarding",
            Publishing: "Publishing",
            Pricing: "Pricing",
            Roles: "Roles",
            Sharing: "Sharing",
            OpenUse: "OpenUse",
            AssetConfig: "AssetConfig"
        }])
    }, 261482, 858148, 966956, 719743, 477749, a => {
        var b, c = a.i(910272),
            d = a.i(776203),
            e = a.i(415858),
            f = function(a, b) {
                return (f = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function g(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            f(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }

        function h(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function i(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function j(a) {
            if (void 0 !== a) return null === a ? null : {
                label_id: a.labelId,
                target_id: a.targetId,
                target_type: a.targetType,
                values: a.values,
                attributes: a.attributes,
                from_name_ls: a.fromNameLs,
                type_ls: a.typeLs,
                omit_alignment: a.omitAlignment,
                raw_ls: a.rawLs
            }
        }

        function k(a) {
            var b, c;
            return null == (b = a) ? b : {
                virtualPurchasingProductId: (0, e.u)(b, "virtualPurchasingProductId") ? b.virtualPurchasingProductId : void 0,
                virtualPurchasingProductType: (0, e.u)(b, "virtualPurchasingProductType") ? b.virtualPurchasingProductType : void 0,
                virtualPurchasingProductTargetId: (0, e.u)(b, "virtualPurchasingProductTargetId") ? b.virtualPurchasingProductTargetId : void 0,
                universalProductIdentifier: (0, e.u)(b, "universalProductIdentifier") ? null == (c = b.universalProductIdentifier) ? c : {
                    namespace: (0, e.u)(c, "namespace") ? c.namespace : void 0,
                    targetIdentifier: (0, e.u)(c, "targetIdentifier") ? c.targetIdentifier : void 0
                } : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function l(a) {
            var b, c, d;
            return null == (b = a) ? b : {
                bonus: (0, e.u)(b, "bonus") ? k(b.bonus) : void 0,
                gamePassPayload: (0, e.u)(b, "gamePassPayload") ? null == (c = b.gamePassPayload) ? c : {
                    rootPlaceId: (0, e.u)(c, "rootPlaceId") ? c.rootPlaceId : void 0,
                    gamePassDisplayName: (0, e.u)(c, "gamePassDisplayName") ? c.gamePassDisplayName : void 0,
                    experienceDisplayName: (0, e.u)(c, "experienceDisplayName") ? c.experienceDisplayName : void 0,
                    gamePassDisplayImageUrl: (0, e.u)(c, "gamePassDisplayImageUrl") ? c.gamePassDisplayImageUrl : void 0,
                    experienceImageUrl: (0, e.u)(c, "experienceImageUrl") ? c.experienceImageUrl : void 0,
                    experienceRatingText: (0, e.u)(c, "experienceRatingText") ? c.experienceRatingText : void 0
                } : void 0,
                avatarItemPayload: (0, e.u)(b, "avatarItemPayload") ? null == (d = b.avatarItemPayload) ? d : {
                    assetId: (0, e.u)(d, "assetId") ? d.assetId : void 0,
                    displayName: (0, e.u)(d, "displayName") ? d.displayName : void 0,
                    thumbnailUrl: (0, e.u)(d, "thumbnailUrl") ? d.thumbnailUrl : void 0,
                    hasThumbnailUrl: (0, e.u)(d, "hasThumbnailUrl") ? d.hasThumbnailUrl : void 0,
                    creatorName: (0, e.u)(d, "creatorName") ? d.creatorName : void 0,
                    hasCreatorName: (0, e.u)(d, "hasCreatorName") ? d.hasCreatorName : void 0,
                    creatorIsVerified: (0, e.u)(d, "creatorIsVerified") ? d.creatorIsVerified : void 0,
                    hasCreatorIsVerified: (0, e.u)(d, "hasCreatorIsVerified") ? d.hasCreatorIsVerified : void 0,
                    backgroundImageUrl: (0, e.u)(d, "backgroundImageUrl") ? d.backgroundImageUrl : void 0,
                    hasBackgroundImageUrl: (0, e.u)(d, "hasBackgroundImageUrl") ? d.hasBackgroundImageUrl : void 0,
                    thumbnailAnimatedUrl: (0, e.u)(d, "thumbnailAnimatedUrl") ? d.thumbnailAnimatedUrl : void 0,
                    hasThumbnailAnimatedUrl: (0, e.u)(d, "hasThumbnailAnimatedUrl") ? d.hasThumbnailAnimatedUrl : void 0
                } : void 0,
                offeringType: (0, e.u)(b, "offeringType") ? b.offeringType : void 0,
                expirationTimestampMs: (0, e.u)(b, "expirationTimestampMs") ? b.expirationTimestampMs : void 0
            }
        }

        function m(a) {
            if (void 0 !== a) return null === a ? null : {
                productNamespace: a.productNamespace,
                productId: a.productId,
                bonusPoliciesName: a.bonusPoliciesName
            }
        }

        function n(a) {
            var b, c;
            return null == (b = a) ? b : {
                key: (0, e.u)(b, "key") ? null == (c = b.key) ? c : {
                    productNamespace: (0, e.u)(c, "productNamespace") ? c.productNamespace : void 0,
                    productId: (0, e.u)(c, "productId") ? c.productId : void 0,
                    bonusPoliciesName: (0, e.u)(c, "bonusPoliciesName") ? c.bonusPoliciesName : void 0,
                    hasBonusPoliciesName: (0, e.u)(c, "hasBonusPoliciesName") ? c.hasBonusPoliciesName : void 0
                } : void 0,
                displayableBonuses: (0, e.u)(b, "displayableBonuses") ? null === b.displayableBonuses ? null : b.displayableBonuses.map(l) : void 0
            }
        }

        function o(a, b) {
            return null == a ? a : {
                selectedDisplayableBonuses: (0, e.u)(a, "selectedDisplayableBonuses") ? null === a.selectedDisplayableBonuses ? null : a.selectedDisplayableBonuses.map(l) : void 0
            }
        }
        var p = e._;

        function q() {
            return null !== p && p.apply(this, arguments) || this
        }
        g(q, p), q.prototype.paymentsBonusModerationApplyBonusModerationDecisionRaw = function(a, b) {
            return h(this, void 0, void 0, function() {
                var c, d, f;
                return i(this, function(g) {
                    switch (g.label) {
                        case 0:
                            return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/moderation-decision",
                                schemaPath: "/v1/moderation-decision",
                                method: "POST",
                                headers: d,
                                query: c,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        decision_id: a.decisionId,
                                        decision_event_id: a.decisionEventId,
                                        idempotency_key: a.idempotencyKey,
                                        reasons: a.reasons,
                                        associated_entity: a.associatedEntity,
                                        decider_id: a.deciderId,
                                        decider_type: a.deciderType,
                                        labels: a.labels,
                                        ticket_id: a.ticketId,
                                        annotations: void 0 === a.annotations ? void 0 : null === a.annotations ? null : a.annotations.map(j),
                                        raw_ls: a.rawLs,
                                        category: a.category,
                                        run_id: a.runId,
                                        correlation_id: a.correlationId,
                                        user: a.user,
                                        report: a.report,
                                        appeal: a.appeal,
                                        media: a.media,
                                        content: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                id: a.id,
                                                type: a.type,
                                                update_time: a.updateTime,
                                                custom: a.custom,
                                                user_id: a.userId,
                                                locale: a.locale,
                                                content_type: a.contentType,
                                                media_type: a.mediaType
                                            }
                                        }(a.content),
                                        custom: a.custom
                                    }
                                }(a.paymentsBonusModerationApplyBonusModerationDecisionRequest)
                            }, b)];
                        case 1:
                            return f = g.sent(), [2, new e.H(f)]
                    }
                })
            })
        }, q.prototype.paymentsBonusModerationApplyBonusModerationDecision = function() {
            return h(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), i(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.paymentsBonusModerationApplyBonusModerationDecisionRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, q.prototype.paymentsBonusModerationFixBonusOptInStatusRaw = function(a, b) {
            return h(this, void 0, void 0, function() {
                var c, d, f;
                return i(this, function(g) {
                    switch (g.label) {
                        case 0:
                            return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/fix-bonus-opt-in-status",
                                schemaPath: "/v1/fix-bonus-opt-in-status",
                                method: "POST",
                                headers: d,
                                query: c,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        gamePassId: a.gamePassId
                                    }
                                }(a.paymentsBonusModerationFixBonusOptInStatusRequest)
                            }, b)];
                        case 1:
                            return f = g.sent(), [2, new e.H(f)]
                    }
                })
            })
        }, q.prototype.paymentsBonusModerationFixBonusOptInStatus = function() {
            return h(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), i(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.paymentsBonusModerationFixBonusOptInStatusRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        };
        var r = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return g(b, a), b.prototype.paymentsBonusServiceCreateOrUpdateBonusOptInStatusRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/opt-in-status",
                                        schemaPath: "/v1/opt-in-status",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                virtualPurchasingProductType: a.virtualPurchasingProductType,
                                                virtualPurchasingProductTargetId: a.virtualPurchasingProductTargetId,
                                                isOptedIn: a.isOptedIn
                                            }
                                        }(a.paymentsBonusServiceCreateOrUpdateBonusOptInStatusRequest)
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f)]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceCreateOrUpdateBonusOptInStatus = function() {
                    return h(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceCreateOrUpdateBonusOptInStatusRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetBonusOptInInfoRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return c = {}, void 0 !== a.productType && (c.productType = a.productType), void 0 !== a.productTargetId && (c.productTargetId = a.productTargetId), d = {}, [4, this.request({
                                        path: "/v1/opt-in-status",
                                        schemaPath: "/v1/opt-in-status",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f, function(a) {
                                        return null == a ? a : {
                                            isBonusOptedIn: (0, e.u)(a, "isBonusOptedIn") ? a.isBonusOptedIn : void 0,
                                            isEligible: (0, e.u)(a, "isEligible") ? a.isEligible : void 0,
                                            moderationStatus: (0, e.u)(a, "moderationStatus") ? a.moderationStatus : void 0,
                                            isBonusOptInVisible: (0, e.u)(a, "isBonusOptInVisible") ? a.isBonusOptInVisible : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetBonusOptInInfo = function() {
                    return h(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceGetBonusOptInInfoRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetBonusSessionRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return c = {}, void 0 !== a.paymentSessionId && (c.paymentSessionId = a.paymentSessionId), d = {}, [4, this.request({
                                        path: "/v1/bonus-sessions",
                                        schemaPath: "/v1/bonus-sessions",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f, function(a) {
                                        return null == a ? a : {
                                            selectedBonuses: (0, e.u)(a, "selectedBonuses") ? null === a.selectedBonuses ? null : a.selectedBonuses.map(k) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetBonusSession = function() {
                    return h(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceGetBonusSessionRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetOrCreateBonusSessionRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/bonus-sessions",
                                        schemaPath: "/v1/bonus-sessions",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                paymentSessionId: a.paymentSessionId,
                                                productBonusKeys: void 0 === a.productBonusKeys ? void 0 : null === a.productBonusKeys ? null : a.productBonusKeys.map(m)
                                            }
                                        }(a.paymentsBonusServiceGetOrCreateBonusSessionRequest)
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f, function(a) {
                                        return null == a ? a : {
                                            selectedDisplayableBonuses: (0, e.u)(a, "selectedDisplayableBonuses") ? null === a.selectedDisplayableBonuses ? null : a.selectedDisplayableBonuses.map(l) : void 0,
                                            created: (0, e.u)(a, "created") ? a.created : void 0,
                                            productDisplayableBonuses: (0, e.u)(a, "productDisplayableBonuses") ? null === a.productDisplayableBonuses ? null : a.productDisplayableBonuses.map(n) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetOrCreateBonusSession = function() {
                    return h(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceGetOrCreateBonusSessionRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetPaymentBonusByCheckoutSessionIdRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.checkoutSessionId || void 0 === a.checkoutSessionId) throw new e.w("checkoutSessionId", "Required parameter requestParameters.checkoutSessionId was null or undefined when calling paymentsBonusServiceGetPaymentBonusByCheckoutSessionId.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/checkout-session/{checkoutSessionId}/payment-bonus".replace("{".concat("checkoutSessionId", "}"), encodeURIComponent(String(a.checkoutSessionId))),
                                        schemaPath: "/v1/checkout-session/{checkoutSessionId}/payment-bonus",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f, function(a) {
                                        return o(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetPaymentBonusByCheckoutSessionId = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        return i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceGetPaymentBonusByCheckoutSessionIdRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetPaymentBonusByPaymentSessionIdRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.paymentSessionId || void 0 === a.paymentSessionId) throw new e.w("paymentSessionId", "Required parameter requestParameters.paymentSessionId was null or undefined when calling paymentsBonusServiceGetPaymentBonusByPaymentSessionId.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/payment-session/{paymentSessionId}/payment-bonus".replace("{".concat("paymentSessionId", "}"), encodeURIComponent(String(a.paymentSessionId))),
                                        schemaPath: "/v1/payment-session/{paymentSessionId}/payment-bonus",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f, function(a) {
                                        return o(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceGetPaymentBonusByPaymentSessionId = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        return i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceGetPaymentBonusByPaymentSessionIdRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceHandleGameJoinEventRaw = function(a, b) {
                    return h(this, void 0, void 0, function() {
                        var c, d, f;
                        return i(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/handle-game-join-event",
                                        schemaPath: "/v1/handle-game-join-event",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                gamePassId: a.gamePassId,
                                                rootPlaceId: a.rootPlaceId,
                                                checkoutSessionId: a.checkoutSessionId,
                                                paymentSessionId: a.paymentSessionId
                                            }
                                        }(a.paymentsBonusServiceHandleGameJoinEventRequest)
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new e.H(f)]
                            }
                        })
                    })
                }, b.prototype.paymentsBonusServiceHandleGameJoinEvent = function() {
                    return h(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), i(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.paymentsBonusServiceHandleGameJoinEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(e._),
            s = a.i(272593),
            t = ((b = {})[b.Unspecified = 0] = "Unspecified", b[b.PendingReview = 1] = "PendingReview", b[b.Approved = 2] = "Approved", b[b.Rejected = 3] = "Rejected", b);
        let u = new class {
            getOptInStatus(a) {
                return this.bonusItemApi.paymentsBonusServiceGetBonusOptInInfo(a)
            }
            updateOptInStatus(a) {
                return this.bonusItemApi.paymentsBonusServiceCreateOrUpdateBonusOptInStatus(a)
            }
            constructor() {
                (0, d._)(this, "bonusItemApi", void 0), this.bonusItemApi = new r((0, s.f)("payments-bonus-service", "bedev2"))
            }
        };
        a.s(["I", 0, 6, "T", 0, t, "U", 0, u], 858148);
        let v = {
            all: a => ["passes", a],
            listAll: (a, b) => [...v.all(a), "listAll", b],
            config: (a, b) => [...v.all(a), "config", b],
            batchConfigs: (a, b) => [...v.all(a), "batchConfigs", [...b].sort((a, b) => a - b)],
            create: a => [...v.all(a), "create"],
            update: (a, b) => [...v.all(a), b, "update"],
            batchUpdate: a => [...v.all(a), "batchUpdate"],
            bonusOptIn: (a, b) => [...v.all(a), b, "bonusOptIn"],
            metadata: () => ["passes", "metadata"]
        };
        a.s(["M", 0, 1, "c", 0, function(a, b) {
            let c = a.queryKey;
            return "passes" === c[0] && c[1] === b && "listAll" === c[2]
        }, "e", 0, 1 / 0, "f", 0, v, "z", 0, function(a, b) {
            let c = a.queryKey;
            return "passes" === c[0] && c[1] === b && "batchConfigs" === c[2] && Array.isArray(c[3])
        }], 966956), a.s(["M", 0, 1, "e", 0, 1 / 0], 719743), a.s(["f", 0, function(a) {
            var b;
            let {
                universeId: d,
                gamePassId: e
            } = a, f = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return (0, c.f)({
                queryKey: v.bonusOptIn(d, e),
                queryFn: () => u.getOptInStatus({
                    productTargetId: e,
                    productType: 6
                }),
                staleTime: 1 / 0,
                retry: 1,
                ...f,
                enabled: (null == (b = f.enabled) || b) && !!d && !!e
            })
        }], 261482);
        var w = a.i(128252);
        a.s(["f", 0, function() {
            let a = (0, w.useRouter)(),
                b = a.query.passId;
            if (!a.isReady) return {
                isLoading: !0,
                isError: !1
            };
            if (!b || Array.isArray(b)) return {
                isLoading: !1,
                isError: !0
            };
            let c = Number(b);
            return Number.isNaN(c) || !Number.isInteger(c) ? {
                isLoading: !1,
                isError: !0
            } : {
                passId: c,
                isLoading: !1,
                isError: !1
            }
        }], 477749)
    }, 503725, 517176, a => {
        var b = a.i(776203),
            c = a.i(415858),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function e(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }
        var f = function() {
            return (f = Object.assign || function(a) {
                for (var b, c = 1, d = arguments.length; c < d; c++)
                    for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                return a
            }).apply(this, arguments)
        };

        function g(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function h(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function i(a) {
            return a
        }
        "function" == typeof SuppressedError && SuppressedError;

        function j(a, b) {
            return null == a ? a : {
                defaultPriceInRobux: a.defaultPriceInRobux,
                enabledFeatures: a.enabledFeatures.map(i)
            }
        }

        function k(a) {
            var b;
            return null == (b = a) ? b : {
                productId: b.productId,
                name: b.name,
                description: b.description,
                iconImageAssetId: b.iconImageAssetId,
                universeId: b.universeId,
                isForSale: b.isForSale,
                priceInformation: j(b.priceInformation),
                isImmutable: b.isImmutable,
                createdTimestamp: new Date(b.createdTimestamp),
                updatedTimestamp: new Date(b.updatedTimestamp),
                isArchived: null == b.isArchived ? void 0 : b.isArchived,
                isManagedPricingEnabled: b.isManagedPricingEnabled
            }
        }
        var l = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.developerProductsBatchGetDeveloperProductConfigsRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        var f;
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsBatchGetDeveloperProductConfigs().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", [2, {
                            path: "/v2/universes/{universeId}/developer-products/creator:batchGet".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v2/universes/{universeId}/developer-products/creator:batchGet",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.batchGetDeveloperProductConfigsRequest) ? f : {
                                productIds: f.productIds
                            }
                        }]
                    })
                })
            }, b.prototype.developerProductsBatchGetDeveloperProductConfigsRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsBatchGetDeveloperProductConfigsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        developerProducts: a.developerProducts.map(k)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsBatchGetDeveloperProductConfigs = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsBatchGetDeveloperProductConfigsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsCreateDeveloperProductV2RequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d, e;
                    return h(this, function(f) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsCreateDeveloperProductV2().');
                        if (null == a.name) throw new c.w("name", 'Required parameter "name" was null or undefined when calling developerProductsCreateDeveloperProductV2().');
                        return b = {}, d = {}, e = (0, c.I)([{
                            contentType: "multipart/form-data"
                        }]) ? new FormData : new URLSearchParams, null != a.name && e.append("name", a.name), null != a.description && e.append("description", a.description), null != a.isForSale && e.append("isForSale", a.isForSale), null != a.price && e.append("price", a.price), null != a.imageFile && e.append("imageFile", a.imageFile), null != a.isManagedPricingEnabled && e.append("isManagedPricingEnabled", a.isManagedPricingEnabled), [2, {
                            path: "/v2/universes/{universeId}/developer-products".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v2/universes/{universeId}/developer-products",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: e
                        }]
                    })
                })
            }, b.prototype.developerProductsCreateDeveloperProductV2Raw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsCreateDeveloperProductV2RequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return k(a)
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsCreateDeveloperProductV2 = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsCreateDeveloperProductV2Raw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsGetDeveloperProductConfigV2RequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsGetDeveloperProductConfigV2().');
                        if (null == a.productId) throw new c.w("productId", 'Required parameter "productId" was null or undefined when calling developerProductsGetDeveloperProductConfigV2().');
                        return b = {}, d = {}, [2, {
                            path: "/v2/universes/{universeId}/developer-products/{productId}/creator".replace("{universeId}", encodeURIComponent(String(a.universeId))).replace("{productId}", encodeURIComponent(String(a.productId))),
                            schemaPath: "/v2/universes/{universeId}/developer-products/{productId}/creator",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsGetDeveloperProductConfigV2Raw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsGetDeveloperProductConfigV2RequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return k(a)
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsGetDeveloperProductConfigV2 = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsGetDeveloperProductConfigV2Raw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsListDeveloperProductConfigsByUniverseV2RequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsListDeveloperProductConfigsByUniverseV2().');
                        return b = {}, null != a.pageSize && (b.pageSize = a.pageSize), null != a.pageToken && (b.pageToken = a.pageToken), null != a.isForSale && (b.isForSale = a.isForSale), null != a.isArchived && (b.isArchived = a.isArchived), d = {}, [2, {
                            path: "/v2/universes/{universeId}/developer-products/creator".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v2/universes/{universeId}/developer-products/creator",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsListDeveloperProductConfigsByUniverseV2Raw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsListDeveloperProductConfigsByUniverseV2RequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        developerProducts: a.developerProducts.map(k),
                                        nextPageToken: a.nextPageToken
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsListDeveloperProductConfigsByUniverseV2 = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsListDeveloperProductConfigsByUniverseV2Raw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsUpdateDeveloperProductV2RequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d, e;
                    return h(this, function(f) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsUpdateDeveloperProductV2().');
                        if (null == a.productId) throw new c.w("productId", 'Required parameter "productId" was null or undefined when calling developerProductsUpdateDeveloperProductV2().');
                        return b = {}, d = {}, e = (0, c.I)([{
                            contentType: "multipart/form-data"
                        }]) ? new FormData : new URLSearchParams, null != a.name && e.append("name", a.name), null != a.description && e.append("description", a.description), null != a.isForSale && e.append("isForSale", a.isForSale), null != a.price && e.append("price", a.price), null != a.imageFile && e.append("imageFile", a.imageFile), null != a.isManagedPricingEnabled && e.append("isManagedPricingEnabled", a.isManagedPricingEnabled), null != a.isArchived && e.append("isArchived", a.isArchived), [2, {
                            path: "/v2/universes/{universeId}/developer-products/{productId}".replace("{universeId}", encodeURIComponent(String(a.universeId))).replace("{productId}", encodeURIComponent(String(a.productId))),
                            schemaPath: "/v2/universes/{universeId}/developer-products/{productId}",
                            method: "PATCH",
                            headers: d,
                            query: b,
                            body: e
                        }]
                    })
                })
            }, b.prototype.developerProductsUpdateDeveloperProductV2Raw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsUpdateDeveloperProductV2RequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.V(e)]
                        }
                    })
                })
            }, b.prototype.developerProductsUpdateDeveloperProductV2 = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsUpdateDeveloperProductV2Raw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b
        }(c._);

        function m(a) {
            var b, c;
            return null == (b = a) ? b : {
                productId: b.productId,
                changedProperties: null == (c = b.changedProperties) ? c : {
                    isManagedPricingEnabled: c.isManagedPricingEnabled,
                    isArchived: c.isArchived
                }
            }
        }

        function n(a) {
            var b, c;
            return null == (b = a) ? b : {
                productId: b.productId,
                error: null == (c = b.error) ? c : {
                    errorCode: null == c.errorCode ? void 0 : c.errorCode,
                    errorMessage: null == c.errorMessage ? void 0 : c.errorMessage,
                    field: void 0 === c.field ? void 0 : null === c.field ? null : c.field,
                    hint: void 0 === c.hint ? void 0 : null === c.hint ? null : c.hint
                }
            }
        }

        function o(a) {
            var b;
            return null == (b = a) ? b : {
                type: null == b.Type ? void 0 : b.Type,
                amountInRobux: null == b.AmountInRobux ? void 0 : b.AmountInRobux,
                percent: null == b.Percent ? void 0 : b.Percent,
                endTime: void 0 === b.EndTime ? void 0 : null === b.EndTime ? null : new Date(b.EndTime)
            }
        }

        function p(a, b) {
            return null == a ? a : {
                id: null == a.Id ? void 0 : a.Id,
                name: void 0 === a.Name ? void 0 : null === a.Name ? null : a.Name,
                creatorType: void 0 === a.CreatorType ? void 0 : null === a.CreatorType ? null : a.CreatorType,
                creatorTargetId: null == a.CreatorTargetId ? void 0 : a.CreatorTargetId
            }
        }

        function q(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? f(f({}, v(a, !0)), {
                universeId: a.universeId,
                placeId: a.placeId,
                location: function(a) {
                    if (null == a) return a;
                    switch (a.locationType) {
                        case "developerPrompted":
                            return Object.assign({}, a, {
                                locationType: "developerPrompted"
                            });
                        case "personalizedShop":
                            return Object.assign({}, function a(b, c) {
                                return void 0 === c && (c = !1), null == b ? b : c ? f(f({}, function(b, c) {
                                    if (void 0 === c && (c = !1), null == b) return b;
                                    if (!c) switch (b.locationType) {
                                        case "developerPrompted":
                                        default:
                                            return b;
                                        case "personalizedShop":
                                            return a(b, c)
                                    }
                                    return {
                                        locationType: b.locationType
                                    }
                                }(b, !0)), {
                                    stableCategoryId: b.stableCategoryId,
                                    categoryGroup: b.categoryGroup,
                                    categoryPosition: b.categoryPosition,
                                    gridPositionRow: b.gridPositionRow,
                                    gridPositionColumn: b.gridPositionColumn,
                                    categoryName: b.categoryName
                                }) : (b.locationType, b)
                            }(a, !1), {
                                locationType: "personalizedShop"
                            });
                        default:
                            return a
                    }
                }(a.location)
            }) : (a.scopeType, a)
        }

        function r(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? f(f({}, s(a, !0)), {
                profileId: a.profileId,
                type: a.type
            }) : (a.pageType, a)
        }

        function s(a, b) {
            if (void 0 === b && (b = !1), null == a) return a;
            if (!b) switch (a.pageType) {
                case "experienceDetail":
                    return t(a, b);
                case "marketplace":
                case "postPurchase":
                default:
                    return a;
                case "profile":
                    return r(a, b)
            }
            return {
                pageType: a.pageType
            }
        }

        function t(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? f(f({}, s(a, !0)), {
                universeId: a.universeId
            }) : (a.pageType, a)
        }

        function u(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? f(f({}, v(a, !0)), {
                page: function(a) {
                    if (null == a) return a;
                    switch (a.pageType) {
                        case "experienceDetail":
                            return Object.assign({}, t(a, !1), {
                                pageType: "experienceDetail"
                            });
                        case "marketplace":
                            return Object.assign({}, a, {
                                pageType: "marketplace"
                            });
                        case "postPurchase":
                            return Object.assign({}, a, {
                                pageType: "postPurchase"
                            });
                        case "profile":
                            return Object.assign({}, r(a, !1), {
                                pageType: "profile"
                            });
                        default:
                            return a
                    }
                }(a.page)
            }) : (a.scopeType, a)
        }

        function v(a, b) {
            if (void 0 === b && (b = !1), null == a) return a;
            if (!b) switch (a.scopeType) {
                case "api":
                default:
                    return a;
                case "inExperience":
                    return q(a, b);
                case "lua":
                    return w(a, b);
                case "web":
                    return u(a, b)
            }
            return {
                scopeType: a.scopeType
            }
        }

        function w(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? f(f({}, v(a, !0)), {
                location: function(a) {
                    if (null == a) return a;
                    switch (a.locationType) {
                        case "homePageGameItemShop":
                            return Object.assign({}, a, {
                                locationType: "homePageGameItemShop"
                            });
                        case "searchPageGameItemShop":
                            return Object.assign({}, a, {
                                locationType: "searchPageGameItemShop"
                            });
                        default:
                            return a
                    }
                }(a.location)
            }) : (a.scopeType, a)
        }

        function x(a) {
            var b;
            return null == (b = a) ? b : {
                source: b.source,
                discountId: b.discountId
            }
        }

        function y(a) {
            var b;
            return null == (b = a) ? b : {
                productId: void 0 === b.ProductId ? void 0 : null === b.ProductId ? null : b.ProductId,
                developerProductId: null == b.DeveloperProductId ? void 0 : b.DeveloperProductId,
                name: null == b.Name ? void 0 : b.Name,
                description: null == b.Description ? void 0 : b.Description,
                iconImageAssetId: void 0 === b.IconImageAssetId ? void 0 : null === b.IconImageAssetId ? null : b.IconImageAssetId,
                displayIcon: void 0 === b.displayIcon ? void 0 : null === b.displayIcon ? null : b.displayIcon,
                priceInRobux: void 0 === b.PriceInRobux ? void 0 : null === b.PriceInRobux ? null : b.PriceInRobux,
                isForSale: null == b.IsForSale ? void 0 : b.IsForSale,
                created: null == b.Created ? void 0 : new Date(b.Created),
                updated: null == b.Updated ? void 0 : new Date(b.Updated),
                isNew: null == b.IsNew ? void 0 : b.IsNew,
                universeId: null == b.UniverseId ? void 0 : b.UniverseId,
                productType: void 0 === b.ProductType ? void 0 : null === b.ProductType ? null : b.ProductType,
                creator: null == b.Creator ? void 0 : p(b.Creator),
                targetId: void 0 === b.TargetId ? void 0 : null === b.TargetId ? null : b.TargetId,
                displayIconImageAssetId: void 0 === b.DisplayIconImageAssetId ? void 0 : null === b.DisplayIconImageAssetId ? null : b.DisplayIconImageAssetId,
                displayName: void 0 === b.DisplayName ? void 0 : null === b.DisplayName ? null : b.DisplayName,
                displayDescription: void 0 === b.DisplayDescription ? void 0 : null === b.DisplayDescription ? null : b.DisplayDescription,
                isPublicDomain: void 0 === b.IsPublicDomain ? void 0 : null === b.IsPublicDomain ? null : b.IsPublicDomain,
                isLimited: void 0 === b.IsLimited ? void 0 : null === b.IsLimited ? null : b.IsLimited,
                minimumMembershipLevel: void 0 === b.MinimumMembershipLevel ? void 0 : null === b.MinimumMembershipLevel ? null : b.MinimumMembershipLevel,
                isLimitedUnique: void 0 === b.IsLimitedUnique ? void 0 : null === b.IsLimitedUnique ? null : b.IsLimitedUnique,
                assetId: void 0 === b.AssetId ? void 0 : null === b.AssetId ? null : b.AssetId,
                assetTypeId: void 0 === b.AssetTypeId ? void 0 : null === b.AssetTypeId ? null : b.AssetTypeId,
                userBasePriceInRobux: null == b.UserBasePriceInRobux ? void 0 : b.UserBasePriceInRobux,
                priceDiscountDetails: null == b.PriceDiscountDetails ? void 0 : b.PriceDiscountDetails.map(o)
            }
        }

        function z(a, b) {
            return null == a ? a : {
                developerProducts: a.developerProducts.map(y),
                nextPageCursor: a.nextPageCursor
            }
        }

        function A(a, b) {
            return null == a ? a : {
                purchased: void 0 === a.purchased ? void 0 : null === a.purchased ? null : a.purchased,
                transactionStatus: void 0 === a.transactionStatus ? void 0 : null === a.transactionStatus ? null : a.transactionStatus,
                productId: void 0 === a.productId ? void 0 : null === a.productId ? null : a.productId,
                price: void 0 === a.price ? void 0 : null === a.price ? null : a.price,
                receipt: null == a.receipt ? void 0 : a.receipt,
                receiptType: null == a.receiptType ? void 0 : a.receiptType,
                success: null == a.success ? void 0 : a.success
            }
        }
        var B = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.developerProductsApiBatchGetDeveloperProductsTempRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, c;
                    return h(this, function(d) {
                        return b = {}, null != a.productIds && (b.productIds = a.productIds), c = {}, null != a.robloxUniverseId && (c["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/developer-products/batch",
                            schemaPath: "/v1/developer-products/batch",
                            method: "GET",
                            headers: c,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsApiBatchGetDeveloperProductsTempRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiBatchGetDeveloperProductsTempRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiBatchGetDeveloperProductsTemp = function() {
                return g(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiBatchGetDeveloperProductsTempRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiBulkUpdateDeveloperProductsRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        var f;
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsApiBulkUpdateDeveloperProducts().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", [2, {
                            path: "/v1/universes/{universeId}/developer-products".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/developer-products",
                            method: "PATCH",
                            headers: d,
                            query: b,
                            body: null == (f = a.bulkUpdateDeveloperProductsRequest) ? f : {
                                developerProductUpdates: f.developerProductUpdates.map(m)
                            }
                        }]
                    })
                })
            }, b.prototype.developerProductsApiBulkUpdateDeveloperProductsRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiBulkUpdateDeveloperProductsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        errors: a.errors.map(n)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiBulkUpdateDeveloperProducts = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiBulkUpdateDeveloperProductsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiConsumePendingDeveloperProductPurchaseRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, c;
                    return h(this, function(d) {
                        var e;
                        return b = {}, (c = {})["Content-Type"] = "application/json", [2, {
                            path: "/v1/developer-products/enforce-consume",
                            schemaPath: "/v1/developer-products/enforce-consume",
                            method: "POST",
                            headers: c,
                            query: b,
                            body: null == (e = a.virtualPurchaseV2CallBackModel) ? e : {
                                PurchaseToken: e.purchaseToken,
                                PurchaseStatusType: e.purchaseStatusType
                            }
                        }]
                    })
                })
            }, b.prototype.developerProductsApiConsumePendingDeveloperProductPurchaseRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiConsumePendingDeveloperProductPurchaseRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return A(a)
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiConsumePendingDeveloperProductPurchase = function() {
                return g(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiConsumePendingDeveloperProductPurchaseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiGetDeveloperProductDetailsRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        if (null == a.productId) throw new c.w("productId", 'Required parameter "productId" was null or undefined when calling developerProductsApiGetDeveloperProductDetails().');
                        return b = {}, d = {}, null != a.robloxUniverseId && (d["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/developer-products/{productId}/details".replace("{productId}", encodeURIComponent(String(a.productId))),
                            schemaPath: "/v1/developer-products/{productId}/details",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsApiGetDeveloperProductDetailsRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiGetDeveloperProductDetailsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        displayName: null == a.DisplayName ? void 0 : a.DisplayName,
                                        displayDescription: null == a.DisplayDescription ? void 0 : a.DisplayDescription,
                                        displayIconImageAssetId: null == a.DisplayIconImageAssetId ? void 0 : a.DisplayIconImageAssetId,
                                        priceInformation: void 0 === a.PriceInformation ? void 0 : null === a.PriceInformation ? null : j(a.PriceInformation),
                                        storePageEnabled: void 0 === a.StorePageEnabled ? void 0 : null === a.StorePageEnabled ? null : a.StorePageEnabled,
                                        universeId: void 0 === a.UniverseId ? void 0 : null === a.UniverseId ? null : a.UniverseId,
                                        isImmutable: void 0 === a.IsImmutable ? void 0 : null === a.IsImmutable ? null : a.IsImmutable,
                                        userBasePriceInRobux: null == a.UserBasePriceInRobux ? void 0 : a.UserBasePriceInRobux,
                                        priceDiscountDetails: null == a.PriceDiscountDetails ? void 0 : a.PriceDiscountDetails.map(o),
                                        targetId: null == a.TargetId ? void 0 : a.TargetId,
                                        productType: void 0 === a.ProductType ? void 0 : null === a.ProductType ? null : a.ProductType,
                                        assetId: null == a.AssetId ? void 0 : a.AssetId,
                                        productId: null == a.ProductId ? void 0 : a.ProductId,
                                        name: void 0 === a.Name ? void 0 : null === a.Name ? null : a.Name,
                                        description: void 0 === a.Description ? void 0 : null === a.Description ? null : a.Description,
                                        assetTypeId: null == a.AssetTypeId ? void 0 : a.AssetTypeId,
                                        creator: null == a.Creator ? void 0 : p(a.Creator),
                                        iconImageAssetId: null == a.IconImageAssetId ? void 0 : a.IconImageAssetId,
                                        created: null == a.Created ? void 0 : new Date(a.Created),
                                        updated: null == a.Updated ? void 0 : new Date(a.Updated),
                                        priceInRobux: void 0 === a.PriceInRobux ? void 0 : null === a.PriceInRobux ? null : a.PriceInRobux,
                                        premiumPriceInRobux: void 0 === a.PremiumPriceInRobux ? void 0 : null === a.PremiumPriceInRobux ? null : a.PremiumPriceInRobux,
                                        priceInTickets: void 0 === a.PriceInTickets ? void 0 : null === a.PriceInTickets ? null : a.PriceInTickets,
                                        isNew: null == a.IsNew ? void 0 : a.IsNew,
                                        isForSale: null == a.IsForSale ? void 0 : a.IsForSale,
                                        isPublicDomain: null == a.IsPublicDomain ? void 0 : a.IsPublicDomain,
                                        isLimited: null == a.IsLimited ? void 0 : a.IsLimited,
                                        isLimitedUnique: null == a.IsLimitedUnique ? void 0 : a.IsLimitedUnique,
                                        remaining: void 0 === a.Remaining ? void 0 : null === a.Remaining ? null : a.Remaining,
                                        sales: void 0 === a.Sales ? void 0 : null === a.Sales ? null : a.Sales,
                                        minimumMembershipLevel: null == a.MinimumMembershipLevel ? void 0 : a.MinimumMembershipLevel
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiGetDeveloperProductDetails = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiGetDeveloperProductDetailsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiGetGiftingTradingStatusRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsApiGetGiftingTradingStatus().');
                        return b = {}, d = {}, [2, {
                            path: "/v1/universes/{universeId}/gifting-trading".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/gifting-trading",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsApiGetGiftingTradingStatusRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiGetGiftingTradingStatusRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        giftingTradingStatus: a.giftingTradingStatus
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiGetGiftingTradingStatus = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiGetGiftingTradingStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiGetUsersPriceLevelsRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsApiGetUsersPriceLevels().');
                        return b = {}, null != a.userIds && (b.userIds = a.userIds), d = {}, [2, {
                            path: "/v1/universes/{universeId}/price-levels".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/price-levels",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsApiGetUsersPriceLevelsRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiGetUsersPriceLevelsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        userPriceLevels: null == a.userPriceLevels ? void 0 : a.userPriceLevels
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiGetUsersPriceLevels = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiGetUsersPriceLevelsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiListDeveloperProductsCursoredRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsApiListDeveloperProductsCursored().');
                        return b = {}, null != a.productIds && (b.productIds = a.productIds), null != a.cursor && (b.cursor = a.cursor), null != a.limit && (b.limit = a.limit), d = {}, null != a.robloxUniverseId && (d["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v2/universes/{universeId}/developerproducts".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v2/universes/{universeId}/developerproducts",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsApiListDeveloperProductsCursoredRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiListDeveloperProductsCursoredRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiListDeveloperProductsCursored = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiListDeveloperProductsCursoredRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiListGameTransactionsRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b;
                    return h(this, function(c) {
                        return b = {}, null != a.playerId && (b.playerId = a.playerId), null != a.placeId && (b.placeId = a.placeId), null != a.status && (b.status = a.status), null != a.locationType && (b.locationType = a.locationType), [2, {
                            path: "/v1/game-transactions",
                            schemaPath: "/v1/game-transactions",
                            method: "GET",
                            headers: {},
                            query: b
                        }]
                    })
                })
            }, b.prototype.developerProductsApiListGameTransactionsRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiListGameTransactionsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.V(e)]
                        }
                    })
                })
            }, b.prototype.developerProductsApiListGameTransactions = function() {
                return g(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiListGameTransactionsRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.developerProductsApiPurchaseDeveloperProductRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        var f, g;
                        if (null == a.productId) throw new c.w("productId", 'Required parameter "productId" was null or undefined when calling developerProductsApiPurchaseDeveloperProduct().');
                        return b = {}, null != a.requestLocationType && (b.requestLocationType = a.requestLocationType), (d = {})["Content-Type"] = "application/json", null != a.robloxPlaceId && (d["roblox-Place-Id"] = String(a.robloxPlaceId)), null != a.robloxGameId && (d["roblox-Game-Id"] = String(a.robloxGameId)), [2, {
                            path: "/v1/developer-products/{productId}/purchase".replace("{productId}", encodeURIComponent(String(a.productId))),
                            schemaPath: "/v1/developer-products/{productId}/purchase",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.developerProductPurchaseRequest) ? f : {
                                expectedPrice: f.expectedPrice,
                                saleLocationType: f.saleLocationType,
                                saleLocationId: f.saleLocationId,
                                requestId: f.requestId,
                                idempotencyKey: f.idempotencyKey,
                                purchasePayload: null == (g = f.purchasePayload) ? g : {
                                    surface: function(a) {
                                        if (null == a) return a;
                                        switch (a.scopeType) {
                                            case "api":
                                                return Object.assign({}, a, {
                                                    scopeType: "api"
                                                });
                                            case "inExperience":
                                                return Object.assign({}, q(a, !1), {
                                                    scopeType: "inExperience"
                                                });
                                            case "lua":
                                                return Object.assign({}, w(a, !1), {
                                                    scopeType: "lua"
                                                });
                                            case "web":
                                                return Object.assign({}, u(a, !1), {
                                                    scopeType: "web"
                                                });
                                            default:
                                                return a
                                        }
                                    }(g.surface),
                                    discounts: null == g.discounts ? void 0 : g.discounts.map(x)
                                }
                            }
                        }]
                    })
                })
            }, b.prototype.developerProductsApiPurchaseDeveloperProductRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiPurchaseDeveloperProductRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return A(a)
                                })]
                        }
                    })
                })
            }, b.prototype.developerProductsApiPurchaseDeveloperProduct = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiPurchaseDeveloperProductRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.developerProductsApiSetGiftingTradingStatusRequestOpts = function(a) {
                return g(this, void 0, void 0, function() {
                    var b, d;
                    return h(this, function(e) {
                        var f;
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling developerProductsApiSetGiftingTradingStatus().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", [2, {
                            path: "/v1/universes/{universeId}/gifting-trading".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/gifting-trading",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.setGiftingTradingStatusRequest) ? f : {
                                hasGiftingTrading: f.hasGiftingTrading
                            }
                        }]
                    })
                })
            }, b.prototype.developerProductsApiSetGiftingTradingStatusRaw = function(a, b) {
                return g(this, void 0, void 0, function() {
                    var d, e;
                    return h(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.developerProductsApiSetGiftingTradingStatusRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.V(e)]
                        }
                    })
                })
            }, b.prototype.developerProductsApiSetGiftingTradingStatus = function(a, b) {
                return g(this, void 0, void 0, function() {
                    return h(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.developerProductsApiSetGiftingTradingStatusRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b
        }(c._);
        a.s(["P", 0, l, "Q", 0, B, "p", 0, {
            InvalidImageFile: "InvalidImageFile",
            ImageFileTooLarge: "ImageFileTooLarge",
            UnauthorizedAccess: "UnauthorizedAccess",
            NotAuthenticated: "NotAuthenticated",
            NotFound: "NotFound",
            Internal: "Internal",
            BadRequest: "BadRequest",
            InvalidProductId: "InvalidProductId",
            UnauthorizedProductAccess: "UnauthorizedProductAccess",
            InvalidDeveloperProductId: "InvalidDeveloperProductId",
            DuplicateProductName: "DuplicateProductName",
            InvalidUniverseId: "InvalidUniverseId",
            UnauthorizedUniverseAccess: "UnauthorizedUniverseAccess",
            InvalidShopId: "InvalidShopId",
            UnknownError: "UnknownError",
            InvalidPriceInRobux: "InvalidPriceInRobux",
            InvalidPostBody: "InvalidPostBody",
            InvalidPageNumber: "InvalidPageNumber",
            InvalidPageSize: "InvalidPageSize",
            UnsupportedDeveloperProductUpdate: "UnsupportedDeveloperProductUpdate",
            PendingProductsLimitExceeded: "PendingProductsLimitExceeded",
            InvalidCursor: "InvalidCursor",
            InvalidRegionalPricing: "InvalidRegionalPricing",
            ProductRetrievalLimitExceeded: "ProductRetrievalLimitExceeded",
            InvalidProductIds: "InvalidProductIds",
            InvalidName: "InvalidName",
            InvalidDescription: "InvalidDescription",
            InvalidIsForSale: "InvalidIsForSale",
            InvalidStorePageEnabled: "InvalidStorePageEnabled",
            Unavailable: "Unavailable",
            InvalidPrice: "InvalidPrice",
            Blocked: "Blocked",
            Conflict: "Conflict",
            InvalidManagedPricing: "InvalidManagedPricing"
        }], 517176);
        var C = a.i(272593);
        let D = new class {
            listDeveloperProducts(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsApi.developerProductsApiListDeveloperProductsCursored(a, b)
            }
            getDeveloperProductDetails(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsApi.developerProductsApiGetDeveloperProductDetails({
                    productId: a
                }, b)
            }
            createDeveloperProduct(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsV2Api.developerProductsCreateDeveloperProductV2(a, b)
            }
            updateDeveloperProduct(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsV2Api.developerProductsUpdateDeveloperProductV2(a, b)
            }
            batchUpdateDeveloperProducts(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsApi.developerProductsApiBulkUpdateDeveloperProducts({
                    universeId: a.universeId,
                    bulkUpdateDeveloperProductsRequest: a.body
                }, b)
            }
            getGiftingTradingStatus(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsApi.developerProductsApiGetGiftingTradingStatus({
                    universeId: a
                }, b)
            }
            setGiftingTradingStatus(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsApi.developerProductsApiSetGiftingTradingStatus({
                    universeId: a.universeId,
                    setGiftingTradingStatusRequest: {
                        hasGiftingTrading: a.hasGiftingTrading
                    }
                }, b)
            }
            getDeveloperProductConfig(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsV2Api.developerProductsGetDeveloperProductConfigV2(a, b)
            }
            batchGetDeveloperProductConfigs(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsV2Api.developerProductsBatchGetDeveloperProductConfigs({
                    universeId: a.universeId,
                    batchGetDeveloperProductConfigsRequest: {
                        productIds: a.productIds
                    }
                }, b)
            }
            listDeveloperProductConfigsByUniverse(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return this.developerProductsV2Api.developerProductsListDeveloperProductConfigsByUniverseV2(a, b)
            }
            constructor() {
                (0, b._)(this, "developerProductsApi", void 0), (0, b._)(this, "developerProductsV2Api", void 0);
                let a = (0, C.f)("developer-products", "bedev2");
                this.developerProductsApi = new B(a), this.developerProductsV2Api = new l(a)
            }
        };
        a.s(["f", 0, D], 503725)
    }, 851130, 966622, a => {
        var b = a.i(776203),
            c = a.i(415858),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            },
            e = function() {
                return (e = Object.assign || function(a) {
                    for (var b, c = 1, d = arguments.length; c < d; c++)
                        for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                    return a
                }).apply(this, arguments)
            };

        function f(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function g(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function h(a) {
            return a
        }

        function i(a) {
            var b, c;
            return null == (b = a) ? b : {
                gamePassId: b.gamePassId,
                name: b.name,
                description: b.description,
                isForSale: b.isForSale,
                iconAssetId: b.iconAssetId,
                createdTimestamp: new Date(b.createdTimestamp),
                updatedTimestamp: new Date(b.updatedTimestamp),
                isArchived: null == b.isArchived ? void 0 : b.isArchived,
                priceInformation: null == (c = b.priceInformation) ? c : {
                    defaultPriceInRobux: c.defaultPriceInRobux,
                    enabledFeatures: c.enabledFeatures.map(h)
                },
                isManagedPricingEnabled: b.isManagedPricingEnabled,
                isTrialEnabled: b.isTrialEnabled
            }
        }

        function j(a) {
            var b;
            return null == (b = a) ? b : {
                userId: b.userId,
                gamePassId: b.gamePassId
            }
        }

        function k(a) {
            var b;
            return null == (b = a) ? b : {
                userId: b.userId,
                gamePassId: b.gamePassId
            }
        }

        function l(a) {
            var b;
            return null == (b = a) ? b : {
                startTime: new Date(b.startTime),
                endTime: new Date(b.endTime)
            }
        }

        function m(a) {
            var b;
            return null == (b = a) ? b : {
                userId: b.userId,
                gamePassId: b.gamePassId,
                isOwned: b.isOwned,
                overrides: null == b.overrides ? void 0 : b.overrides.map(l)
            }
        }

        function n(a) {
            var b;
            return null == (b = a) ? b : {
                type: b.Type,
                amountInRobux: b.AmountInRobux,
                percent: b.Percent,
                endTime: b.EndTime
            }
        }

        function o(a) {
            var b, c;
            return null == (b = a) ? b : {
                id: b.id,
                productId: b.productId,
                name: b.name,
                isForSale: b.isForSale,
                price: void 0 === b.price ? void 0 : null === b.price ? null : b.price,
                userBasePriceInRobux: null == b.userBasePriceInRobux ? void 0 : b.userBasePriceInRobux,
                priceDiscountDetails: null == b.priceDiscountDetails ? void 0 : b.priceDiscountDetails.map(n),
                isOwned: null == b.isOwned ? void 0 : b.isOwned,
                creator: void 0 === b.creator ? void 0 : null === b.creator ? null : null == (c = b.creator) ? c : {
                    creatorType: c.creatorType,
                    creatorId: c.creatorId,
                    name: c.name,
                    deprecatedId: null == c.deprecatedId ? void 0 : c.deprecatedId
                },
                displayName: b.displayName,
                displayDescription: b.displayDescription,
                displayIconImageAssetId: b.displayIconImageAssetId,
                created: new Date(b.created),
                updated: new Date(b.updated)
            }
        }

        function p(a) {
            return a
        }

        function q(a) {
            var b, c;
            return null == (b = a) ? b : {
                gamePassId: b.gamePassId,
                changedPropertyNames: b.changedPropertyNames.map(p),
                changedProperties: null == (c = b.changedProperties) ? c : {
                    ManagedPricing: c.managedPricing,
                    Archived: c.archived,
                    Trial: c.trial
                }
            }
        }

        function r(a) {
            var b, c;
            return null == (b = a) ? b : {
                gamePassId: b.gamePassId,
                error: null == (c = b.error) ? c : {
                    errorCode: c.errorCode,
                    errorMessage: c.errorMessage,
                    field: void 0 === c.field ? void 0 : null === c.field ? null : c.field,
                    hint: void 0 === c.hint ? void 0 : null === c.hint ? null : c.hint
                }
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function s(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? e(e({}, x(a, !0)), {
                universeId: a.universeId,
                placeId: a.placeId,
                location: function(a) {
                    if (null == a) return a;
                    switch (a.locationType) {
                        case "developerPrompted":
                            return Object.assign({}, a, {
                                locationType: "developerPrompted"
                            });
                        case "personalizedShop":
                            return Object.assign({}, function a(b, c) {
                                return void 0 === c && (c = !1), null == b ? b : c ? e(e({}, function(b, c) {
                                    if (void 0 === c && (c = !1), null == b) return b;
                                    if (!c) switch (b.locationType) {
                                        case "developerPrompted":
                                        default:
                                            return b;
                                        case "personalizedShop":
                                            return a(b, c)
                                    }
                                    return {
                                        locationType: b.locationType
                                    }
                                }(b, !0)), {
                                    stableCategoryId: b.stableCategoryId,
                                    categoryGroup: b.categoryGroup,
                                    categoryPosition: b.categoryPosition,
                                    gridPositionRow: b.gridPositionRow,
                                    gridPositionColumn: b.gridPositionColumn,
                                    categoryName: b.categoryName
                                }) : (b.locationType, b)
                            }(a, !1), {
                                locationType: "personalizedShop"
                            });
                        default:
                            return a
                    }
                }(a.location)
            }) : (a.scopeType, a)
        }

        function t(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? e(e({}, u(a, !0)), {
                profileId: a.profileId,
                type: a.type
            }) : (a.pageType, a)
        }

        function u(a, b) {
            if (void 0 === b && (b = !1), null == a) return a;
            if (!b) switch (a.pageType) {
                case "experienceDetail":
                    return v(a, b);
                case "marketplace":
                case "postPurchase":
                default:
                    return a;
                case "profile":
                    return t(a, b)
            }
            return {
                pageType: a.pageType
            }
        }

        function v(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? e(e({}, u(a, !0)), {
                universeId: a.universeId
            }) : (a.pageType, a)
        }

        function w(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? e(e({}, x(a, !0)), {
                page: function(a) {
                    if (null == a) return a;
                    switch (a.pageType) {
                        case "experienceDetail":
                            return Object.assign({}, v(a, !1), {
                                pageType: "experienceDetail"
                            });
                        case "marketplace":
                            return Object.assign({}, a, {
                                pageType: "marketplace"
                            });
                        case "postPurchase":
                            return Object.assign({}, a, {
                                pageType: "postPurchase"
                            });
                        case "profile":
                            return Object.assign({}, t(a, !1), {
                                pageType: "profile"
                            });
                        default:
                            return a
                    }
                }(a.page)
            }) : (a.scopeType, a)
        }

        function x(a, b) {
            if (void 0 === b && (b = !1), null == a) return a;
            if (!b) switch (a.scopeType) {
                case "api":
                default:
                    return a;
                case "inExperience":
                    return s(a, b);
                case "lua":
                    return y(a, b);
                case "web":
                    return w(a, b)
            }
            return {
                scopeType: a.scopeType
            }
        }

        function y(a, b) {
            return void 0 === b && (b = !1), null == a ? a : b ? e(e({}, x(a, !0)), {
                location: function(a) {
                    if (null == a) return a;
                    switch (a.locationType) {
                        case "campaignPageGameItemShop":
                            return Object.assign({}, a, {
                                locationType: "campaignPageGameItemShop"
                            });
                        case "experienceDetailPagePreview":
                            return Object.assign({}, a, {
                                locationType: "experienceDetailPagePreview"
                            });
                        case "experienceDetailPageStore":
                            return Object.assign({}, a, {
                                locationType: "experienceDetailPageStore"
                            });
                        case "homePageGameItemShop":
                            return Object.assign({}, a, {
                                locationType: "homePageGameItemShop"
                            });
                        case "searchPageGameItemShop":
                            return Object.assign({}, a, {
                                locationType: "searchPageGameItemShop"
                            });
                        default:
                            return a
                    }
                }(a.location)
            }) : (a.scopeType, a)
        }

        function z(a) {
            var b;
            return null == (b = a) ? b : {
                source: b.source,
                discountId: b.discountId
            }
        }

        function A(a) {
            var b;
            return null == (b = a) ? b : {
                gamePassId: b.gamePassId,
                status: b.status,
                startTime: null == b.startTime ? void 0 : new Date(b.startTime),
                endTime: null == b.endTime ? void 0 : new Date(b.endTime)
            }
        }

        function B(a) {
            var b, c;
            return null == (b = a) ? b : {
                gamePassId: b.gamePassId,
                iconAssetId: b.iconAssetId,
                name: b.name,
                description: b.description,
                isForSale: b.isForSale,
                price: b.price,
                creator: null == (c = b.creator) ? c : {
                    creatorType: c.creatorType,
                    creatorId: c.creatorId,
                    name: c.name
                }
            }
        }
        var C = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function c() {
                    this.constructor = a
                }
                d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
            }(b, a), b.prototype.gamePassesBatchGetGamePassConfigsRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        var f;
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesBatchGetGamePassConfigs().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", [2, {
                            path: "/v1/universes/{universeId}/game-passes/creator:batchGet".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/game-passes/creator:batchGet",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.batchGetGamePassConfigsRequest) ? f : {
                                gamePassIds: f.gamePassIds
                            }
                        }]
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassConfigsRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesBatchGetGamePassConfigsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        gamePasses: a.gamePasses.map(i)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassConfigs = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesBatchGetGamePassConfigsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassOwnershipsRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, c;
                    return g(this, function(d) {
                        var e;
                        return b = {}, (c = {})["Content-Type"] = "application/json", null != a.robloxUniverseId && (c["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/game-passes:batchGetOwnership",
                            schemaPath: "/v1/game-passes:batchGetOwnership",
                            method: "POST",
                            headers: c,
                            query: b,
                            body: null == (e = a.batchGetGamePassOwnershipsRequest) ? e : {
                                ownershipIdentifiers: e.ownershipIdentifiers.map(k),
                                includeOverrides: e.includeOverrides
                            }
                        }]
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassOwnershipsRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesBatchGetGamePassOwnershipsRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        ownershipIdentifiers: a.ownershipIdentifiers.map(j),
                                        ownerships: null == a.ownerships ? void 0 : a.ownerships.map(m)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassOwnerships = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesBatchGetGamePassOwnershipsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassesRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, c;
                    return g(this, function(d) {
                        var e;
                        return b = {}, (c = {})["Content-Type"] = "application/json", null != a.robloxUniverseId && (c["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/game-passes:batchGet",
                            schemaPath: "/v1/game-passes:batchGet",
                            method: "POST",
                            headers: c,
                            query: b,
                            body: null == (e = a.batchGetGamePassesRequest) ? e : {
                                gamePassIds: e.gamePassIds,
                                passView: e.passView
                            }
                        }]
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePassesRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesBatchGetGamePassesRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        gamePasses: a.gamePasses.map(o)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesBatchGetGamePasses = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesBatchGetGamePassesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesBulkUpdateRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        var f;
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesBulkUpdate().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", [2, {
                            path: "/v1/game-passes/universes/{universeId}/bulk-update".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/game-passes/universes/{universeId}/bulk-update",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.gamePassBulkUpdateRequest) ? f : {
                                gamePassUpdates: f.gamePassUpdates.map(q)
                            }
                        }]
                    })
                })
            }, b.prototype.gamePassesBulkUpdateRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesBulkUpdateRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        errors: a.errors.map(r)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesBulkUpdate = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesBulkUpdateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesCreateGamePassRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesCreateGamePass().');
                        if (null == a.name) throw new c.w("name", 'Required parameter "name" was null or undefined when calling gamePassesCreateGamePass().');
                        return b = {}, d = {}, e = (0, c.I)([{
                            contentType: "multipart/form-data"
                        }]) ? new FormData : new URLSearchParams, null != a.name && e.append("name", a.name), null != a.description && e.append("description", a.description), null != a.imageFile && e.append("imageFile", a.imageFile), null != a.isForSale && e.append("isForSale", a.isForSale), null != a.price && e.append("price", a.price), null != a.isManagedPricingEnabled && e.append("isManagedPricingEnabled", a.isManagedPricingEnabled), null != a.isTrialEnabled && e.append("isTrialEnabled", a.isTrialEnabled), [2, {
                            path: "/v1/universes/{universeId}/game-passes".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/game-passes",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: e
                        }]
                    })
                })
            }, b.prototype.gamePassesCreateGamePassRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesCreateGamePassRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return i(a)
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesCreateGamePass = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesCreateGamePassRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesGetGamePassConfigRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesGetGamePassConfig().');
                        if (null == a.gamePassId) throw new c.w("gamePassId", 'Required parameter "gamePassId" was null or undefined when calling gamePassesGetGamePassConfig().');
                        return b = {}, d = {}, [2, {
                            path: "/v1/universes/{universeId}/game-passes/{gamePassId}/creator".replace("{universeId}", encodeURIComponent(String(a.universeId))).replace("{gamePassId}", encodeURIComponent(String(a.gamePassId))),
                            schemaPath: "/v1/universes/{universeId}/game-passes/{gamePassId}/creator",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesGetGamePassConfigRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesGetGamePassConfigRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return i(a)
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesGetGamePassConfig = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesGetGamePassConfigRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesGetGamePassMetadataRequestOpts = function() {
                return f(this, void 0, void 0, function() {
                    return g(this, function(a) {
                        return [2, {
                            path: "/v1/metadata",
                            schemaPath: "/v1/metadata",
                            method: "GET",
                            headers: {},
                            query: {}
                        }]
                    })
                })
            }, b.prototype.gamePassesGetGamePassMetadataRaw = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return [4, this.gamePassesGetGamePassMetadataRequestOpts()];
                            case 1:
                                return b = e.sent(), [4, this.request(b, a)];
                            case 2:
                                return d = e.sent(), [2, new c.H(d, function(a) {
                                    return null == a ? a : {
                                        gamePassMaxNameLength: a.gamePassMaxNameLength,
                                        gamePassMaxDescriptionLength: a.gamePassMaxDescriptionLength,
                                        gamePassMinPrice: a.gamePassMinPrice,
                                        gamePassMaxPrice: a.gamePassMaxPrice,
                                        gamePassPixelImageSize: a.GamePassPixelImageSize,
                                        gamePassDefaultIconAssetId: a.gamePassDefaultIconAssetId
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesGetGamePassMetadata = function(a) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.gamePassesGetGamePassMetadataRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesGetPassProductInfoRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.gamePassId) throw new c.w("gamePassId", 'Required parameter "gamePassId" was null or undefined when calling gamePassesGetPassProductInfo().');
                        return b = {}, d = {}, null != a.robloxUniverseId && (d["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/game-passes/{gamePassId}/product-info".replace("{gamePassId}", encodeURIComponent(String(a.gamePassId))),
                            schemaPath: "/v1/game-passes/{gamePassId}/product-info",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesGetPassProductInfoRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesGetPassProductInfoRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        targetId: null == a.TargetId ? void 0 : a.TargetId,
                                        productType: null == a.ProductType ? void 0 : a.ProductType,
                                        assetId: null == a.AssetId ? void 0 : a.AssetId,
                                        productId: null == a.ProductId ? void 0 : a.ProductId,
                                        name: null == a.Name ? void 0 : a.Name,
                                        description: null == a.Description ? void 0 : a.Description,
                                        assetTypeId: null == a.AssetTypeId ? void 0 : a.AssetTypeId,
                                        creator: void 0 === a.Creator ? void 0 : null === a.Creator ? null : null == (b = a.Creator) ? b : {
                                            id: null == b.Id ? void 0 : b.Id,
                                            name: null == b.Name ? void 0 : b.Name,
                                            creatorType: null == b.CreatorType ? void 0 : b.CreatorType,
                                            creatorTargetId: null == b.CreatorTargetId ? void 0 : b.CreatorTargetId
                                        },
                                        iconImageAssetId: null == a.IconImageAssetId ? void 0 : a.IconImageAssetId,
                                        created: null == a.Created ? void 0 : new Date(a.Created),
                                        updated: null == a.Updated ? void 0 : new Date(a.Updated),
                                        priceInRobux: void 0 === a.PriceInRobux ? void 0 : null === a.PriceInRobux ? null : a.PriceInRobux,
                                        premiumPriceInRobux: void 0 === a.PremiumPriceInRobux ? void 0 : null === a.PremiumPriceInRobux ? null : a.PremiumPriceInRobux,
                                        priceInTickets: void 0 === a.PriceInTickets ? void 0 : null === a.PriceInTickets ? null : a.PriceInTickets,
                                        sales: null == a.Sales ? void 0 : a.Sales,
                                        isNew: null == a.IsNew ? void 0 : a.IsNew,
                                        isForSale: null == a.IsForSale ? void 0 : a.IsForSale,
                                        isPublicDomain: null == a.IsPublicDomain ? void 0 : a.IsPublicDomain,
                                        isLimited: null == a.IsLimited ? void 0 : a.IsLimited,
                                        isLimitedUnique: null == a.IsLimitedUnique ? void 0 : a.IsLimitedUnique,
                                        remaining: void 0 === a.Remaining ? void 0 : null === a.Remaining ? null : a.Remaining,
                                        minimumMembershipLevel: null == a.MinimumMembershipLevel ? void 0 : a.MinimumMembershipLevel,
                                        userBasePriceInRobux: null == a.UserBasePriceInRobux ? void 0 : a.UserBasePriceInRobux,
                                        priceDiscountDetails: null == a.PriceDiscountDetails ? void 0 : a.PriceDiscountDetails.map(n)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesGetPassProductInfo = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesGetPassProductInfoRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesGetSalesLimitInfoRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.universeid) throw new c.w("universeid", 'Required parameter "universeid" was null or undefined when calling gamePassesGetSalesLimitInfo().');
                        return b = {}, d = {}, [2, {
                            path: "/v1/game-passes/universes/{universeid}/sales-limit".replace("{universeid}", encodeURIComponent(String(a.universeid))),
                            schemaPath: "/v1/game-passes/universes/{universeid}/sales-limit",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesGetSalesLimitInfoRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesGetSalesLimitInfoRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        salesLimit: a.salesLimit,
                                        hasLimitBeenReached: a.hasLimitBeenReached
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesGetSalesLimitInfo = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesGetSalesLimitInfoRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesGetTrialAvailabilitiesRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesGetTrialAvailabilities().');
                        return b = {}, d = {}, [2, {
                            path: "/v1/universes/{universeId}/trial-availabilities".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/trial-availabilities",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesGetTrialAvailabilitiesRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesGetTrialAvailabilitiesRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        trialAvailabilities: a.trialAvailabilities.map(A)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesGetTrialAvailabilities = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesGetTrialAvailabilitiesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesGetUserGamePassesRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.userId) throw new c.w("userId", 'Required parameter "userId" was null or undefined when calling gamePassesGetUserGamePasses().');
                        return b = {}, null != a.exclusiveStartId && (b.exclusiveStartId = a.exclusiveStartId), null != a.count && (b.count = a.count), d = {}, [2, {
                            path: "/v1/users/{userId}/game-passes".replace("{userId}", encodeURIComponent(String(a.userId))),
                            schemaPath: "/v1/users/{userId}/game-passes",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesGetUserGamePassesRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesGetUserGamePassesRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        gamePasses: a.gamePasses.map(B)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesGetUserGamePasses = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesGetUserGamePassesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesListGamePassConfigsByUniverseRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesListGamePassConfigsByUniverse().');
                        return b = {}, null != a.pageSize && (b.pageSize = a.pageSize), null != a.pageToken && (b.pageToken = a.pageToken), null != a.isForSale && (b.isForSale = a.isForSale), null != a.isArchived && (b.isArchived = a.isArchived), d = {}, [2, {
                            path: "/v1/universes/{universeId}/game-passes/creator".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/game-passes/creator",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesListGamePassConfigsByUniverseRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesListGamePassConfigsByUniverseRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        gamePasses: a.gamePasses.map(i),
                                        nextPageToken: a.nextPageToken
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesListGamePassConfigsByUniverse = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesListGamePassConfigsByUniverseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesListGamePassesByUniverseRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesListGamePassesByUniverse().');
                        return b = {}, null != a.pageSize && (b.pageSize = a.pageSize), null != a.pageToken && (b.pageToken = a.pageToken), null != a.passView && (b.passView = a.passView), d = {}, null != a.robloxUniverseId && (d["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/universes/{universeId}/game-passes".replace("{universeId}", encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/game-passes",
                            method: "GET",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesListGamePassesByUniverseRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesListGamePassesByUniverseRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        gamePasses: a.gamePasses.map(o),
                                        nextPageToken: a.nextPageToken
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesListGamePassesByUniverse = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesListGamePassesByUniverseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesPurchaseGamePassRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        var f, g;
                        if (null == a.productId) throw new c.w("productId", 'Required parameter "productId" was null or undefined when calling gamePassesPurchaseGamePass().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", null != a.robloxPlaceId && (d["roblox-Place-Id"] = String(a.robloxPlaceId)), null != a.robloxGameId && (d["roblox-Game-Id"] = String(a.robloxGameId)), null != a.robloxUniverseId && (d["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/game-passes/{productId}/purchase".replace("{productId}", encodeURIComponent(String(a.productId))),
                            schemaPath: "/v1/game-passes/{productId}/purchase",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.gamePassPurchaseRequest) ? f : {
                                expectedPrice: f.expectedPrice,
                                purchasePayload: null == (g = f.purchasePayload) ? g : {
                                    surface: function(a) {
                                        if (null == a) return a;
                                        switch (a.scopeType) {
                                            case "api":
                                                return Object.assign({}, a, {
                                                    scopeType: "api"
                                                });
                                            case "inExperience":
                                                return Object.assign({}, s(a, !1), {
                                                    scopeType: "inExperience"
                                                });
                                            case "lua":
                                                return Object.assign({}, y(a, !1), {
                                                    scopeType: "lua"
                                                });
                                            case "web":
                                                return Object.assign({}, w(a, !1), {
                                                    scopeType: "web"
                                                });
                                            default:
                                                return a
                                        }
                                    }(g.surface),
                                    discounts: null == g.discounts ? void 0 : g.discounts.map(z)
                                },
                                idempotencyKey: f.idempotencyKey
                            }
                        }]
                    })
                })
            }, b.prototype.gamePassesPurchaseGamePassRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesPurchaseGamePassRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        reason: void 0 === a.reason ? void 0 : null === a.reason ? null : a.reason,
                                        productId: void 0 === a.productId ? void 0 : null === a.productId ? null : a.productId,
                                        statusCode: void 0 === a.statusCode ? void 0 : null === a.statusCode ? null : a.statusCode,
                                        title: void 0 === a.title ? void 0 : null === a.title ? null : a.title,
                                        errorMsg: void 0 === a.errorMsg ? void 0 : null === a.errorMsg ? null : a.errorMsg,
                                        showDivId: void 0 === a.showDivId ? void 0 : null === a.showDivId ? null : a.showDivId,
                                        shortfallPrice: void 0 === a.shortfallPrice ? void 0 : null === a.shortfallPrice ? null : a.shortfallPrice,
                                        balanceAfterSale: void 0 === a.balanceAfterSale ? void 0 : null === a.balanceAfterSale ? null : a.balanceAfterSale,
                                        expectedPrice: void 0 === a.expectedPrice ? void 0 : null === a.expectedPrice ? null : a.expectedPrice,
                                        currency: void 0 === a.currency ? void 0 : null === a.currency ? null : a.currency,
                                        price: void 0 === a.price ? void 0 : null === a.price ? null : a.price,
                                        assetId: void 0 === a.assetId ? void 0 : null === a.assetId ? null : a.assetId,
                                        assetName: void 0 === a.assetName ? void 0 : null === a.assetName ? null : a.assetName,
                                        assetType: void 0 === a.assetType ? void 0 : null === a.assetType ? null : a.assetType,
                                        assetTypeDisplayName: void 0 === a.assetTypeDisplayName ? void 0 : null === a.assetTypeDisplayName ? null : a.assetTypeDisplayName,
                                        assetIsWearable: void 0 === a.assetIsWearable ? void 0 : null === a.assetIsWearable ? null : a.assetIsWearable,
                                        sellerName: void 0 === a.sellerName ? void 0 : null === a.sellerName ? null : a.sellerName,
                                        transactionVerb: void 0 === a.transactionVerb ? void 0 : null === a.transactionVerb ? null : a.transactionVerb,
                                        isMultiPrivateSale: void 0 === a.isMultiPrivateSale ? void 0 : null === a.isMultiPrivateSale ? null : a.isMultiPrivateSale,
                                        purchased: void 0 === a.purchased ? void 0 : null === a.purchased ? null : a.purchased
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesPurchaseGamePass = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesPurchaseGamePassRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesRedeemTrialRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        var f;
                        if (null == a.gamePassId) throw new c.w("gamePassId", 'Required parameter "gamePassId" was null or undefined when calling gamePassesRedeemTrial().');
                        return b = {}, (d = {})["Content-Type"] = "application/json", null != a.robloxUniverseId && (d["roblox-Universe-Id"] = String(a.robloxUniverseId)), [2, {
                            path: "/v1/game-passes/{gamePassId}/trial:redeem".replace("{gamePassId}", encodeURIComponent(String(a.gamePassId))),
                            schemaPath: "/v1/game-passes/{gamePassId}/trial:redeem",
                            method: "POST",
                            headers: d,
                            query: b,
                            body: null == (f = a.redeemTrialRequest) ? f : {
                                surface: function(a) {
                                    if (null == a) return a;
                                    switch (a.scopeType) {
                                        case "api":
                                            return Object.assign({}, a, {
                                                scopeType: "api"
                                            });
                                        case "inExperience":
                                            return Object.assign({}, s(a, !1), {
                                                scopeType: "inExperience"
                                            });
                                        case "lua":
                                            return Object.assign({}, y(a, !1), {
                                                scopeType: "lua"
                                            });
                                        case "web":
                                            return Object.assign({}, w(a, !1), {
                                                scopeType: "web"
                                            });
                                        default:
                                            return a
                                    }
                                }(f.surface)
                            }
                        }]
                    })
                })
            }, b.prototype.gamePassesRedeemTrialRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesRedeemTrialRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        gamePassId: a.gamePassId,
                                        startTime: new Date(a.startTime),
                                        endTime: new Date(a.endTime)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.gamePassesRedeemTrial = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesRedeemTrialRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.gamePassesRevokeGamePassRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d;
                    return g(this, function(e) {
                        if (null == a.gamePassId) throw new c.w("gamePassId", 'Required parameter "gamePassId" was null or undefined when calling gamePassesRevokeGamePass().');
                        return b = {}, d = {}, [2, {
                            path: "/v1/game-passes/{gamePassId}:revokeOwnership".replace("{gamePassId}", encodeURIComponent(String(a.gamePassId))),
                            schemaPath: "/v1/game-passes/{gamePassId}:revokeOwnership",
                            method: "POST",
                            headers: d,
                            query: b
                        }]
                    })
                })
            }, b.prototype.gamePassesRevokeGamePassRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesRevokeGamePassRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.V(e)]
                        }
                    })
                })
            }, b.prototype.gamePassesRevokeGamePass = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesRevokeGamePassRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.gamePassesUpdateGamePassRequestOpts = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        if (null == a.universeId) throw new c.w("universeId", 'Required parameter "universeId" was null or undefined when calling gamePassesUpdateGamePass().');
                        if (null == a.gamePassId) throw new c.w("gamePassId", 'Required parameter "gamePassId" was null or undefined when calling gamePassesUpdateGamePass().');
                        return b = {}, d = {}, e = (0, c.I)([{
                            contentType: "multipart/form-data"
                        }]) ? new FormData : new URLSearchParams, null != a.name && e.append("name", a.name), null != a.description && e.append("description", a.description), null != a.file && e.append("file", a.file), null != a.imageFile && e.append("imageFile", a.imageFile), null != a.isForSale && e.append("isForSale", a.isForSale), null != a.price && e.append("price", a.price), null != a.isManagedPricingEnabled && e.append("isManagedPricingEnabled", a.isManagedPricingEnabled), null != a.isArchived && e.append("isArchived", a.isArchived), null != a.isTrialEnabled && e.append("isTrialEnabled", a.isTrialEnabled), [2, {
                            path: "/v1/universes/{universeId}/game-passes/{gamePassId}".replace("{universeId}", encodeURIComponent(String(a.universeId))).replace("{gamePassId}", encodeURIComponent(String(a.gamePassId))),
                            schemaPath: "/v1/universes/{universeId}/game-passes/{gamePassId}",
                            method: "PATCH",
                            headers: d,
                            query: b,
                            body: e
                        }]
                    })
                })
            }, b.prototype.gamePassesUpdateGamePassRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return [4, this.gamePassesUpdateGamePassRequestOpts(a)];
                            case 1:
                                return d = f.sent(), [4, this.request(d, b)];
                            case 2:
                                return e = f.sent(), [2, new c.V(e)]
                        }
                    })
                })
            }, b.prototype.gamePassesUpdateGamePass = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.gamePassesUpdateGamePassRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b
        }(c._);
        a.s(["p", 0, {
            InternalError: "InternalError",
            BadRequest: "BadRequest",
            NotFound: "NotFound",
            UnauthorizedAccess: "UnauthorizedAccess",
            NotAuthenticated: "NotAuthenticated",
            PassNotFound: "PassNotFound",
            TargetUnauthorizedAccess: "TargetUnauthorizedAccess",
            UniverseNotFound: "UniverseNotFound",
            MissingArgument: "MissingArgument",
            AssetCreationFailure: "AssetCreationFailure",
            PassRevokeFailure: "PassRevokeFailure",
            PassAlreadyRevoked: "PassAlreadyRevoked",
            SalesNotFound: "SalesNotFound",
            CommissionRateNotFound: "CommissionRateNotFound",
            AssetNotFound: "AssetNotFound",
            FileTooLarge: "FileTooLarge",
            ActiveInPo: "ActiveInPO",
            NotForSale: "NotForSale",
            NotSameUniverse: "NotSameUniverse",
            PricingConfigError: "PricingConfigError",
            InvalidCount: "InvalidCount",
            Blocked: "Blocked",
            InvalidPageSize: "InvalidPageSize",
            InvalidRegionalPricing: "InvalidRegionalPricing",
            InvalidManagedPricing: "InvalidManagedPricing",
            UnsupportedGamePassUpdate: "UnsupportedGamePassUpdate"
        }, "v", 0, C], 966622);
        var D = a.i(272593);
        let E = new class {
            getPassSalesLimitInfo(a, b) {
                return this.passesApi.gamePassesGetSalesLimitInfo(a, b)
            }
            getPassMetadata(a) {
                return this.passesApi.gamePassesGetGamePassMetadata(a)
            }
            getPassProductInfo(a, b) {
                return this.passesApi.gamePassesGetPassProductInfo({
                    gamePassId: a
                }, b)
            }
            batchUpdateGamePasses(a, b) {
                return this.passesApi.gamePassesBulkUpdate(a, b)
            }
            listGamePassesByUniverse(a, b) {
                return this.passesApi.gamePassesListGamePassesByUniverse(a, b)
            }
            getGamePassConfig(a, b) {
                return this.passesApi.gamePassesGetGamePassConfig(a, b)
            }
            listGamePassConfigsByUniverse(a, b) {
                return this.passesApi.gamePassesListGamePassConfigsByUniverse(a, b)
            }
            batchGetGamePassConfigs(a, b) {
                return this.passesApi.gamePassesBatchGetGamePassConfigs({
                    universeId: a.universeId,
                    batchGetGamePassConfigsRequest: {
                        gamePassIds: a.gamePassIds
                    }
                }, b)
            }
            createGamePass(a, b) {
                return this.passesApi.gamePassesCreateGamePass(a, b)
            }
            updateGamePass(a, b) {
                return this.passesApi.gamePassesUpdateGamePass(a, b)
            }
            constructor() {
                (0, b._)(this, "passesApi", void 0), this.passesApi = new C((0, D.f)("game-passes", "bedev2"))
            }
        };
        a.s(["f", 0, E], 851130)
    }, 239320, a => {
        var b, c = a.i(415858),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function e(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }

        function f(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function g(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function h(a) {
            var b;
            return null == (b = a) ? b : {
                duration: (0, c.u)(b, "duration") ? b.duration : void 0,
                usage: (0, c.u)(b, "usage") ? b.usage : void 0,
                capacity: (0, c.u)(b, "capacity") ? b.capacity : void 0,
                expirationTime: (0, c.u)(b, "expirationTime") ? b.expirationTime : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function i(a, b) {
            return null == a ? a : {
                targetId: (0, c.u)(a, "targetId") ? a.targetId : void 0
            }
        }

        function j(a, b) {
            return null == a ? a : {
                data: (0, c.u)(a, "data") ? a.data : void 0
            }
        }
        var k = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return e(b, a), b.prototype.v1AssetQuotasGetRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.resourceType || void 0 === a.resourceType) throw new c.w("resourceType", "Required parameter requestParameters.resourceType was null or undefined when calling v1AssetQuotasGet.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new c.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling v1AssetQuotasGet.");
                                    return d = {}, void 0 !== a.resourceType && (d.resourceType = a.resourceType), void 0 !== a.assetType && (d.assetType = a.assetType), void 0 !== a.useDummyData && (d.useDummyData = a.useDummyData), e = {}, [4, this.request({
                                        path: "/v1/asset-quotas",
                                        schemaPath: "/v1/asset-quotas",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return null == a ? a : {
                                            quotas: (0, c.u)(a, "quotas") ? a.quotas.map(h) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AssetQuotasGet = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetQuotasGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            l = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return e(b, a), b.prototype.v1AssetsAssetIdMediaGetRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdMediaGet.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/assets/{assetId}/media".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/assets/{assetId}/media",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return j(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaGet = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdMediaGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaMediaAssetIdDeleteRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdMediaMediaAssetIdDelete.");
                                    if (null === a.mediaAssetId || void 0 === a.mediaAssetId) throw new c.w("mediaAssetId", "Required parameter requestParameters.mediaAssetId was null or undefined when calling v1AssetsAssetIdMediaMediaAssetIdDelete.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/assets/{assetId}/media/{mediaAssetId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))).replace("{".concat("mediaAssetId", "}"), encodeURIComponent(String(a.mediaAssetId))),
                                        schemaPath: "/v1/assets/{assetId}/media/{mediaAssetId}",
                                        method: "DELETE",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f)]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaMediaAssetIdDelete = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdMediaMediaAssetIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaOrderPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdMediaOrderPost.");
                                    if (null === a.mediaAssetIds || void 0 === a.mediaAssetIds) throw new c.w("mediaAssetIds", "Required parameter requestParameters.mediaAssetIds was null or undefined when calling v1AssetsAssetIdMediaOrderPost.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/assets/{assetId}/media/order".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/assets/{assetId}/media/order",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: a.mediaAssetIds
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f)]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaOrderPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdMediaOrderPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdMediaPost.");
                                    return d = {}, e = {}, f = (0, c.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.requestFiles && f.append("request.files", a.requestFiles), [4, this.request({
                                        path: "/v1/assets/{assetId}/media".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/assets/{assetId}/media",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, b)];
                                case 1:
                                    return h = g.sent(), [2, new c.H(h, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdMediaPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdMediaPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdThumbnailDeleteRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdThumbnailDelete.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/assets/{assetId}/thumbnail".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/assets/{assetId}/thumbnail",
                                        method: "DELETE",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f)]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdThumbnailDelete = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdThumbnailDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdThumbnailGetRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdThumbnailGet.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/assets/{assetId}/thumbnail".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/assets/{assetId}/thumbnail",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return j(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdThumbnailGet = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdThumbnailGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdThumbnailPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdThumbnailPost.");
                                    return d = {}, e = {}, f = (0, c.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.requestFiles && f.append("request.files", a.requestFiles), [4, this.request({
                                        path: "/v1/assets/{assetId}/thumbnail".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/assets/{assetId}/thumbnail",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, b)];
                                case 1:
                                    return h = g.sent(), [2, new c.H(h, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AssetsAssetIdThumbnailPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsAssetIdThumbnailPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            m = (function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                e(b, a), b.prototype.v1AudioPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1AudioPost.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/audio",
                                        schemaPath: "/v1/audio",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name,
                                                file: a.file,
                                                groupId: a.groupId,
                                                paymentSource: a.paymentSource,
                                                estimatedFileSize: a.estimatedFileSize,
                                                estimatedDuration: a.estimatedDuration,
                                                assetPrivacy: a.assetPrivacy
                                            }
                                        }(a.request)
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return null == a ? a : {
                                            id: (0, c.u)(a, "Id") ? a.Id : void 0,
                                            name: (0, c.u)(a, "Name") ? a.Name : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AudioPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AudioPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1AudioVerifyPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1AudioVerifyPost.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/audio/verify",
                                        schemaPath: "/v1/audio/verify",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name,
                                                file: a.file,
                                                groupId: a.groupId,
                                                paymentSource: a.paymentSource,
                                                fileSize: a.fileSize,
                                                duration: a.duration
                                            }
                                        }(a.request)
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return null == a ? a : {
                                            name: (0, c.u)(a, "name") ? a.name : void 0,
                                            price: (0, c.u)(a, "price") ? a.price : void 0,
                                            balance: (0, c.u)(a, "balance") ? a.balance : void 0,
                                            canAfford: (0, c.u)(a, "canAfford") ? a.canAfford : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1AudioVerifyPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AudioVerifyPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(c._), function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return e(b, a), b.prototype.v1BadgesBadgeIdIconPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.badgeId || void 0 === a.badgeId) throw new c.w("badgeId", "Required parameter requestParameters.badgeId was null or undefined when calling v1BadgesBadgeIdIconPost.");
                                    return d = {}, e = {}, f = (0, c.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.requestFiles && f.append("request.files", a.requestFiles), [4, this.request({
                                        path: "/v1/badges/{badgeId}/icon".replace("{".concat("badgeId", "}"), encodeURIComponent(String(a.badgeId))),
                                        schemaPath: "/v1/badges/{badgeId}/icon",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, b)];
                                case 1:
                                    return h = g.sent(), [2, new c.H(h, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1BadgesBadgeIdIconPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1BadgesBadgeIdIconPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._)),
            n = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return e(b, a), b.prototype.v1GamesGameIdIconPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.gameId || void 0 === a.gameId) throw new c.w("gameId", "Required parameter requestParameters.gameId was null or undefined when calling v1GamesGameIdIconPost.");
                                    return d = {}, e = {}, f = (0, c.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.requestFiles && f.append("request.files", a.requestFiles), [4, this.request({
                                        path: "/v1/games/{gameId}/icon".replace("{".concat("gameId", "}"), encodeURIComponent(String(a.gameId))),
                                        schemaPath: "/v1/games/{gameId}/icon",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, b)];
                                case 1:
                                    return h = g.sent(), [2, new c.H(h, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1GamesGameIdIconPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GamesGameIdIconPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            o = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return e(b, a), b.prototype.v1GamesGameIdThumbnailImagePostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.gameId || void 0 === a.gameId) throw new c.w("gameId", "Required parameter requestParameters.gameId was null or undefined when calling v1GamesGameIdThumbnailImagePost.");
                                    return d = {}, e = {}, f = (0, c.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.requestFiles && f.append("request.files", a.requestFiles), [4, this.request({
                                        path: "/v1/games/{gameId}/thumbnail/image".replace("{".concat("gameId", "}"), encodeURIComponent(String(a.gameId))),
                                        schemaPath: "/v1/games/{gameId}/thumbnail/image",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, b)];
                                case 1:
                                    return h = g.sent(), [2, new c.H(h, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1GamesGameIdThumbnailImagePost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GamesGameIdThumbnailImagePostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            p = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return e(b, a), b.prototype.v1PluginsPluginIdIconPostRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.pluginId || void 0 === a.pluginId) throw new c.w("pluginId", "Required parameter requestParameters.pluginId was null or undefined when calling v1PluginsPluginIdIconPost.");
                                    return d = {}, e = {}, f = (0, c.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.requestFiles && f.append("request.files", a.requestFiles), [4, this.request({
                                        path: "/v1/plugins/{pluginId}/icon".replace("{".concat("pluginId", "}"), encodeURIComponent(String(a.pluginId))),
                                        schemaPath: "/v1/plugins/{pluginId}/icon",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, b)];
                                case 1:
                                    return h = g.sent(), [2, new c.H(h, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1PluginsPluginIdIconPost = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1PluginsPluginIdIconPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            q = a.i(213067),
            r = a.i(272593),
            s = a.i(227987),
            t = ((b = {}).Month = "Month", b);
        let u = (0, r.f)("publish", "bedev1"),
            v = new m(u),
            w = new o(u),
            x = new n(u),
            y = new k(u),
            z = new p(u),
            A = new l(u);
        a.s(["U", 0, {
            async patchBadgeIcon(a, b) {
                try {
                    return await v.v1BadgesBadgeIdIconPost({
                        badgeId: a,
                        requestFiles: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            async patchPluginIcon(a, b) {
                try {
                    return await z.v1PluginsPluginIdIconPost({
                        pluginId: a,
                        requestFiles: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            uploadThumbnailImage: async (a, b) => w.v1GamesGameIdThumbnailImagePost({
                gameId: a,
                requestFiles: b
            }),
            async patchUniverseIcon(a, b) {
                try {
                    return await x.v1GamesGameIdIconPost({
                        gameId: a,
                        requestFiles: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            async getAssetQuotas(a, b) {
                try {
                    return await y.v1AssetQuotasGet({
                        resourceType: a,
                        assetType: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            async getAssetMedia(a) {
                try {
                    return await A.v1AssetsAssetIdMediaGet({
                        assetId: a
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            async postAssetMedia(a, b) {
                try {
                    return await A.v1AssetsAssetIdMediaPost({
                        assetId: a,
                        requestFiles: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            async deleteAssetMedia(a, b) {
                try {
                    await A.v1AssetsAssetIdMediaMediaAssetIdDelete({
                        assetId: a,
                        mediaAssetId: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            },
            async postOrderAssetMedia(a, b) {
                try {
                    await A.v1AssetsAssetIdMediaOrderPost({
                        assetId: a,
                        mediaAssetIds: b
                    })
                } catch (b) {
                    let a = await (0, s.f)(b);
                    if (a) throw new q.f(a.code, a.message);
                    throw b
                }
            }
        }, "Y", 0, {
            Month: "30"
        }, "e", 0, t], 239320)
    }, 663629, 205769, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            isBadgeRefreshRequired: !1,
            badgeDetails: void 0,
            refreshBadgeDetails: () => ({}),
            isBadgeLoading: !1
        });
        c.displayName = "Badge", a.s(["f", 0, c], 205769), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 663629)
    }, 691450, 720054, a => {
        var b, c = a.i(785517),
            d = a.i(643766),
            e = a.i(128252),
            f = a.i(228096),
            g = a.i(218701),
            h = a.i(814975),
            i = a.i(968284),
            j = a.i(773057),
            k = a.i(759283),
            l = a.i(671376),
            m = a.i(627636),
            n = a.i(450639),
            o = a.i(970494),
            p = a.i(735018),
            q = a.i(803087),
            r = a.i(894432),
            s = a.i(255382),
            t = a.i(392782),
            u = a.i(239320),
            v = a.i(17829),
            w = a.i(927868),
            x = a.i(119172);
        let y = async (a, b) => {
            var c, d, e, f;
            let g = await s.f.batchCheckAssetPermissions([{
                assetId: b,
                subject: p.$.User,
                subjectId: a.toString(),
                permissionType: p._.Edit
            }]);
            if (!g || g.length < 1 || g[0].error) throw Error(null != (d = null == g || null == (f = g[0]) || null == (e = f.error) ? void 0 : e.message) ? d : "Something went wrong fetching asset edit permissions");
            return (null == (c = g[0].value) ? void 0 : c.status) === p.W.HasPermission
        };
        var z = ((b = {}).AssetNotPublic = "AssetNotPublic", b.UserNotVerified = "UserNotVerified", b.InvalidAssetType = "InvalidAssetType", b.PotentialPolicyViolation = "PotentialPolicyViolation", b.IneligibleFiatSeller = "IneligibleFiatSeller", b.Other = "Other", b.Unauthorized = "Unauthorized", b.NotStarted = "NotStarted", b.NotStartedAudioDistribution = "NotStartedAudioDistribution", b.Approved = "Approved", b.PackageIneligible = "PackageIneligible", b.RightsClaim = "RightsClaim", b.CompositeAssetBrokenDependencies = "CompositeAssetBrokenDependencies", b.CompositeAssetIneligibleDependencies = "CompositeAssetIneligibleDependencies", b.CompositeAssetDependenciesLimit = "CompositeAssetDependenciesLimit", b.HiddenFromSearch = "HiddenFromSearch", b.IneligiblePublisher = "IneligiblePublisher", b.NoPublishedVersion = "NoPublishedVersion", b);
        a.s(["$", 0, async (a, b) => await s.f.batchCheckAssetPermissions(b.map(b => ({
            assetId: a,
            subject: p.$.Universe,
            subjectId: b.toString(),
            permissionType: p._.Use
        }))), "A", 0, async a => await s.f.getAssetPermissions(a), "I", 0, y, "O", 0, a => (null == a ? void 0 : a.type) ? (0, x.p)({
            activeTab: a.type,
            groupId: a.creator.type === v.f.Group ? a.creator.id : void 0
        }) : (0, x.p)(), "W", 0, (a, b, c, d, e, f, g) => a.includes(q.J.NoPublishedVersion) ? "NoPublishedVersion" : a.includes(q.J.CompositeAssetSubcomponentsRestricted) ? "CompositeAssetIneligibleDependencies" : a.includes(q.J.CompositeAssetBrokenUnknownPermissions) || a.includes(q.J.CompositeAssetBrokenReferencedAssetNotFound) ? "CompositeAssetBrokenDependencies" : a.includes(q.J.CompositeAssetBrokenDependenciesLimit) ? "CompositeAssetDependenciesLimit" : a.includes(q.J.AgeVerification) || a.includes(q.J.Moderation) ? "IneligiblePublisher" : a.includes(q.J.SafetyStatus) ? "PotentialPolicyViolation" : a.includes(q.J.AssetType) ? "InvalidAssetType" : a.includes(q.J.Authorization) ? "Unauthorized" : a.includes(q.J.Packages) ? "PackageIneligible" : b ? f && (c.includes(q.J.Moderation) || c.includes(q.J.ModerationHistory) || c.includes(q.J.TwoStepVerification) || c.includes(q.J.Verification)) ? "IneligibleFiatSeller" : a.includes(q.J.RightsClaim) || c.includes(q.J.RightsClaim) ? "RightsClaim" : !d && f ? "Other" : g === r.o.Hidden ? "HiddenFromSearch" : void 0 : "Other", "c", 0, async a => {
            var b;
            let c = null == (b = (await u.U.getAssetQuotas("RateLimitCreatorMarketplaceDistribute", a)).quotas) ? void 0 : b[0];
            if (c && void 0 !== c.usage && void 0 !== c.capacity && void 0 !== c.duration && (0, w.s)(u.e, c.duration)) return {
                capacity: c.capacity,
                duration: c.duration,
                expirationTime: c.expirationTime ? new Date(c.expirationTime) : void 0,
                usage: c.usage
            };
            throw Error("empty quota")
        }, "e", 0, z, "l", 0, (a, b) => j.f.updateAsset(parseInt(a, 10), {
            ...b
        }), "o", 0, async a => {
            if (0 === a.length) return null;
            let b = await t.f.getDetails(a);
            return b.data && b.data.length > 0 ? b.data.filter(a => a && a.id && a.name && a.creator && a.creator.name && a.creator.id && a.creator.type).map(a => {
                var b, c, d;
                return {
                    universeId: a.id,
                    experienceName: a.name,
                    creatorName: null == (b = a.creator) ? void 0 : b.name,
                    creatorId: null == (c = a.creator) ? void 0 : c.id,
                    creatorType: null == (d = a.creator) ? void 0 : d.type
                }
            }) : null
        }], 720054);
        let A = (0, d.createContext)({
            canConfigureDeveloperItem: void 0,
            developerItemDetails: null,
            developerItemId: void 0,
            developerItemImage: "no image",
            iconAssetId: null,
            isLoadingDeveloperItem: !0,
            refreshDeveloperItemDetails: () => {
                throw Error("function is not implemented")
            },
            updateIconAssetId: () => {
                throw Error("function is not implemented")
            }
        });
        A.displayName = "DeveloperItemDetail", a.s(["U", 0, a => {
            var b;
            let {
                children: p
            } = a, [q, r] = (0, d.useState)(!0), [s, t] = (0, d.useState)(void 0), [u, v] = (0, d.useState)(null), [w, x] = (0, d.useState)(), z = (0, f.d)(), {
                user: B
            } = (0, h.f)(), {
                query: C,
                isReady: D
            } = (0, e.useRouter)(), E = (0, d.useMemo)(() => {
                if (D) {
                    let {
                        id: a
                    } = C;
                    if (a) {
                        let b = parseInt(String(a), 10);
                        return b > 0 ? b : void 0
                    }
                }
            }, [C, D]), [F, G] = (0, d.useState)(null);
            (0, d.useEffect)(() => {
                E && (null == u ? void 0 : u.type) === l.f.Audio && i.U.getAsset(E, [i.b.ICON]).then(a => {
                    if (a.icon) {
                        let b = parseInt(a.icon.replace("assets/", ""), 10);
                        Number.isNaN(b) || G(b)
                    }
                })
            }, [E, null == u ? void 0 : u.type]);
            let H = null != (b = null != F ? F : E) ? b : 0,
                {
                    thumbnailImage: I,
                    refreshThumbnail: J
                } = (0, n.f)({
                    targetId: H,
                    targetType: g.V.assetThumbnail,
                    fontColor: "dark",
                    returnPolicy: g.X.PlaceHolder
                }),
                K = (0, d.useCallback)(a => {
                    var b, c;
                    let d = Object.values(l.f),
                        e = a.type && d.includes(a.type);
                    return a.id && e && a.name && (null == (b = a.creator) ? void 0 : b.targetId) && (null == (c = a.creator) ? void 0 : c.type) && void 0 !== a.enableComments && void 0 !== a.isCopyingAllowed
                }, []),
                L = (0, d.useCallback)(async (a, b) => {
                    r(!0);
                    let [c, d] = await Promise.allSettled([j.f.getAssetDetails([a]), y(b, a)]);
                    if (c.status === k.Z && d.status === k.Z) {
                        var e, f, g, h, i, n, p, q;
                        let b = null == (e = c.value.data) ? void 0 : e[0];
                        if (b && K(b)) {
                            let c = Object.values(l.f).find(a => a === b.type),
                                d = Object.values(m.f).find(a => {
                                    var c;
                                    return a === (null == (c = b.creator) ? void 0 : c.type)
                                });
                            if (!c || !d) {
                                v(null), x(void 0), r(!1);
                                return
                            }
                            let e = {
                                    id: (null != (f = b.id) ? f : 0).toString(),
                                    type: c,
                                    name: null != (g = b.name) ? g : "",
                                    creator: {
                                        id: null != (h = null == (q = b.creator) ? void 0 : q.targetId) ? h : 0,
                                        type: d
                                    },
                                    enableComments: null != (i = b.enableComments) && i,
                                    isCopyingAllowed: null != (n = b.isCopyingAllowed) && n,
                                    isVersioningEnabled: null != (p = b.isVersioningEnabled) && p,
                                    description: b.description
                                },
                                j = (0, o.e)(z, a, e);
                            v(j.details), x(j.expiresAt)
                        } else v(null), x(void 0);
                        t(d.value)
                    } else v(null), x(void 0);
                    r(!1)
                }, [K, z]),
                M = (0, d.useCallback)(async function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                    if (a && J(), E && (null == B ? void 0 : B.id)) return L(E, B.id)
                }, [B, E, L, J]);
            (0, d.useEffect)(() => {
                let a = window.setTimeout(() => {
                    M()
                }, 0);
                return () => window.clearTimeout(a)
            }, [M]), (0, d.useEffect)(() => {
                if (null == w) return;
                let a = window.setTimeout(() => {
                    x(void 0), M()
                }, Math.max(0, w - Date.now()));
                return () => window.clearTimeout(a)
            }, [w, M]);
            let N = (0, d.useMemo)(() => ({
                canConfigureDeveloperItem: s,
                developerItemId: E,
                iconAssetId: F,
                isLoadingDeveloperItem: q,
                developerItemDetails: u,
                refreshDeveloperItemDetails: M,
                developerItemImage: I,
                updateIconAssetId: G
            }), [s, u, E, F, q, M, I]);
            return (0, c.jsx)(A.Provider, {
                value: N,
                children: p
            })
        }, "x", 0, function() {
            return (0, d.useContext)(A)
        }], 691450)
    }, 914570, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(863755),
            e = a.i(495011),
            f = a.i(92653);
        let g = (0, c.createContext)({
            developerProductDetails: void 0,
            isLoading: !1,
            isPending: !1,
            isError: !1,
            isStale: !1,
            isRefetching: !1
        });
        a.s(["e", 0, a => {
            let {
                children: h
            } = a, {
                universeId: i
            } = (0, f.f)(), {
                productId: j
            } = (0, e.f)(), k = (0, d.f)({
                universeId: i,
                productId: j
            }, {
                enabled: !!j && !!i
            });
            return (0, b.jsx)(g.Provider, {
                value: (0, c.useMemo)(() => ({
                    ...k,
                    developerProductDetails: k.data
                }), [k]),
                children: h
            })
        }, "u", 0, function() {
            return (0, c.useContext)(g)
        }])
    }, 768243, 4843, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            isLoading: !1,
            eventDetails: null,
            refreshEventDetails: () => {
                throw Error("Cannot refresh event details prior to fetching for the first time")
            }
        });
        a.s(["f", 0, c], 4843), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 768243)
    }, 199186, 293293, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            experienceSubscriptionDetails: void 0,
            usedSubscriptionNames: [],
            isExperienceSubscriptionLoading: !1,
            isExperienceSubscriptionRefreshRequired: !1,
            priceTierMap: void 0,
            revshareStatModelMap: void 0,
            canAccessExperienceSubscription: !1,
            refreshExperienceSubscriptionDetails: () => ({})
        });
        c.displayName = "experienceSubscriptions", a.s(["f", 0, c], 293293), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 199186)
    }, 731815, 213465, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            isLoadingItem: !1,
            isErrorLoadingItem: !1,
            refreshItemDetails: () => {
                throw Error("function is not implemented")
            },
            collectiblesMetadata: void 0,
            marketplaceItemDetails: void 0
        });
        c.displayName = "ItemDetails", a.s(["f", 0, c], 213465), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 731815)
    }, 882221, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(261482),
            e = a.i(477749),
            f = a.i(92653),
            g = a.i(910272),
            h = a.i(851130),
            i = a.i(966956);
        let j = (0, c.createContext)({
            passDetails: void 0,
            passPromotionsStatus: void 0,
            isPassLoading: !1,
            isPassDetailsRefetching: !1
        });
        j.displayName = "Pass", a.s(["b", 0, function() {
            return (0, c.useContext)(j)
        }, "d", 0, function(a) {
            let {
                children: k
            } = a, {
                universeId: l
            } = (0, f.f)(), {
                passId: m
            } = (0, e.f)(), n = !!l && !!m, {
                data: o,
                isLoading: p,
                isRefetching: q
            } = function(a) {
                var b;
                let {
                    universeId: c,
                    gamePassId: d
                } = a, e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return (0, g.f)({
                    queryKey: i.f.config(c, d),
                    queryFn: a => {
                        let {
                            signal: b
                        } = a;
                        return h.f.getGamePassConfig({
                            universeId: c,
                            gamePassId: d
                        }, {
                            signal: b
                        })
                    },
                    staleTime: i.e,
                    retry: i.M,
                    ...e,
                    enabled: (null == (b = e.enabled) || b) && !!c && c > 0 && !!d
                })
            }({
                universeId: l,
                gamePassId: m
            }, {
                enabled: n
            }), {
                data: r,
                isLoading: s
            } = (0, d.f)({
                universeId: l,
                gamePassId: m
            }, {
                enabled: n
            }), t = p || s;
            return (0, b.jsx)(j.Provider, {
                value: (0, c.useMemo)(() => ({
                    passDetails: o,
                    passPromotionsStatus: r,
                    isPassLoading: t,
                    isPassDetailsRefetching: q
                }), [o, r, t, q]),
                children: k
            })
        }], 882221)
    }, 967775, 946897, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            placeDetails: void 0,
            refreshPlaceDetails: () => Promise.reject(Error("not implemented")),
            canConfigurePlace: !1,
            containingUniverse: 0,
            isPlaceLoading: !1,
            placeIcon: void 0,
            refreshPlaceIcon: () => Promise.reject(Error("not implemented"))
        });
        c.displayName = "PlaceDetails", a.s(["f", 0, c], 946897), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 967775)
    }, 863755, 285040, 495011, a => {
        var b = a.i(910272),
            c = a.i(503725);
        let d = {
            all: a => ["universes", a, "developerproducts"],
            list: (a, b) => [...d.all(a), "list", b],
            config: (a, b) => [...d.all(a), "config", b],
            batchConfigs: (a, b) => [...d.all(a), "batchConfigs", [...b].sort((a, b) => a - b)],
            create: a => [...d.all(a), "create"],
            update: (a, b) => [...d.all(a), b, "update"],
            batchUpdate: a => [...d.all(a), "batchUpdate"]
        };
        a.s(["$", 0, 400, "A", 0, function(a, b) {
            let c = a.queryKey;
            return "universes" === c[0] && c[1] === b && "developerproducts" === c[2] && "batchConfigs" === c[3] && Array.isArray(c[4])
        }, "I", 0, d, "M", 0, 3, "e", 0, 6e5, "f", 0, 3e3, "g", 0, function(a, b) {
            let c = a.queryKey;
            return "universes" === c[0] && c[1] === b && "developerproducts" === c[2] && "list" === c[3]
        }, "i", 0, 3e3], 285040), a.s(["f", 0, function(a) {
            let {
                universeId: e,
                productId: f
            } = a, g = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return (0, b.f)({
                queryKey: d.config(e, f),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.f.getDeveloperProductConfig({
                        universeId: e,
                        productId: f
                    }, {
                        signal: b
                    })
                },
                retry: 3,
                ...g
            })
        }], 863755);
        var e = a.i(128252);
        a.s(["f", 0, function() {
            let a = (0, e.useRouter)(),
                b = a.query.productId;
            if (!a.isReady) return {
                isLoading: !0,
                isError: !1
            };
            if (!b || Array.isArray(b)) return {
                isLoading: !1,
                isError: !0
            };
            let c = Number(b);
            return Number.isNaN(c) || !Number.isInteger(c) ? {
                isLoading: !1,
                isError: !0
            } : {
                productId: c,
                isLoading: !1,
                isError: !1
            }
        }], 495011)
    }, 92653, a => {
        var b = a.i(128252);
        a.s(["f", 0, function() {
            let a = (0, b.useRouter)(),
                c = a.query.id;
            if (!a.isReady) return {
                isLoading: !0,
                isError: !1
            };
            if (!c || Array.isArray(c)) return {
                isLoading: !1,
                isError: !0
            };
            let d = Number(c);
            return Number.isNaN(d) || !Number.isInteger(d) ? {
                isLoading: !1,
                isError: !0
            } : {
                universeId: d,
                isLoading: !1,
                isError: !1
            }
        }])
    }, 943758, a => {
        var b = a.i(785517),
            c = a.i(643766);
        let d = (0, c.createContext)(null);
        a.s(["D", 0, function() {
            let a = (0, c.useContext)(d);
            if (!a) throw Error("useBreadcrumbRegister must be used within an BreadcrumbItemNameProvider");
            return a
        }, "U", 0, function(a) {
            let {
                children: e
            } = a, f = (0, c.useRef)({}), g = (0, c.useRef)(new Set), h = (0, c.useCallback)(() => f.current, []), i = (0, c.useCallback)(a => (g.current.add(a), () => {
                g.current.delete(a)
            }), []), j = (0, c.useCallback)(() => {
                for (let a of g.current) a()
            }, []), k = (0, c.useCallback)((a, b) => {
                f.current[a] !== b && (f.current = {
                    ...f.current,
                    [a]: b
                }, j())
            }, [j]), l = (0, c.useCallback)(a => {
                if (a in f.current) {
                    let b = {
                        ...f.current
                    };
                    delete b[a], f.current = b, j()
                }
            }, [j]), m = (0, c.useMemo)(() => ({
                getSnapshot: h,
                subscribe: i,
                register: k,
                unregister: l
            }), [h, i, k, l]);
            return (0, b.jsx)(d.Provider, {
                value: m,
                children: e
            })
        }, "m", 0, function() {
            let a = (0, c.useContext)(d);
            if (!a) throw Error("useBreadcrumbItemNames must be used within an BreadcrumbItemNameProvider");
            return (0, c.useSyncExternalStore)(a.subscribe, a.getSnapshot, a.getSnapshot)
        }])
    }, 128106, a => {
        var b, c = ((b = c || {}).Creations = "creations", b.Games = "games", b.GamePass = "passes", b.Badge = "badges", b.Bundle = "bundle", b.DeveloperProduct = "developer-products", b.ExternalPurchaseSettings = "external-purchase-settings", b.Catalog = "catalog", b.AssociatedItems = "associated-items", b.Localization = "localization", b.ActivityHistory = "activity-history", b.Notifications = "notifications", b.SocialLinks = "social-links", b.Translation = "translation", b.Overview = "overview", b.ContributionReport = "contribution-report", b.Alerts = "alerts", b.AnalyticsMonetization = "analytics-monetization", b.AnalyticsRetention = "analytics-retention", b.AnalyticsEngagement = "analytics-engagement", b.AnalyticsAcquisition = "analytics-acquisition", b.AnalyticsPerformance = "analytics-performance", b.AnalyticsCrashes = "analytics-crashes", b.AnalyticsExploreMode = "analytics-explore-mode", b.AnalyticsCustomDashboards = "analytics-custom-dashboards", b.AnalyticsAudience = "analytics-audience", b.AnalyticsEconomy = "analytics-economy", b.AnalyticsFunnels = "analytics-funnels", b.AnalyticsErrorReport = "analytics-error-report", b.AnalyticsMemoryStores = "analytics-memory-stores", b.AnalyticsQueueService = "analytics-queue-service", b.AnalyticsDataStores = "analytics-data-stores", b.AnalyticsHttpServicce = "analytics-http-service", b.AnalyticsMessagingService = "analytics-messaging-service", b.AnalyticsSpeechToText = "analytics-speech-to-text", b.AnalyticsTextToSpeech = "analytics-text-to-speech", b.AnalyticsVideoService = "analytics-video-service", b.AnalyticsBadgeService = "analytics-badge-service", b.AnalyticsGenerativeAI = "analytics-generative-ai", b.AnalyticCustomEvents = "analytics-custom-events", b.ImmersiveAds = "immersive-ads", b.ImmersiveAdsCreatePlacement = "immersive-ads-create-placement", b.Questionnaire = "experience-questionnaire", b.Guidelines = "guidelines", b.Configure = "configure", b.CommunicationSettings = "communication-settings", b.Sales = "sales", b.Promotions = "promotions", b.Create = "create", b.ConfigCreate = "config-create", b.Updates = "updates", b.Places = "places", b.Manage = "manage", b.Icon = "icon", b.Event = "event", b.SelectEligibility = "selectEligibility", b.Thumbnails = "thumbnails", b.Videos = "videos", b.Access = "access", b.Secrets = "secrets", b.CreatorStore = "store", b.Settings = "settings", b.Permissions = "permissions", b.Webhooks = "webhooks", b.Community = "community", b.Category = "category", b.Experiences = "experiences", b.ExperienceSubscription = "experience-subscriptions", b.Commerce = "commerce", b.CreateProducts = "create-products", b.Preferences = "preferences", b.Advanced = "advanced", b.DataSharing = "data-collection", b.PricedAssets = "priced-assets", b.Eligibility = "eligibility", b.AgenticAccess = "agentic-access", b.AudioDistribution = "audio-distribution", b.PriceOptimization = "price-optimization", b.PriceCheck = "price-check", b.Bans = "bans", b.AntiCheat = "anti-cheat", b.IssuesAndAppeals = "issues-and-appeals", b.Add = "add", b.Reorder = "reorder", b.AvatarCreationTokens = "avatar-creation-tokens", b.CustomMatchmaking = "custom-matchmaking", b.CreateMatchmakingConfiguration = "create-configuration", b.CreateMatchmakingAttribute = "create-attribute", b.EditMatchmakingConfiguration = "edit-configuration", b.EditMatchmakingServerAttribute = "edit-server-attribute", b.EditMatchmakingPlayerAttribute = "edit-player-attribute", b.PaidAccess = "paid-access", b.ExtendedServices = "extended-services", b.PublicPublish = "public-publish", b.PublishingPermissions = "publishing-permissions", b.UsO18DevexRate = "us-o18-devex-rate", b.Feedback = "feedback", b.ApiSettings = "api-settings", b.Configs = "configs", b.ConfigsHistory = "configs-history", b.Experiments = "experiments", b.ExperimentCreate = "experiment-create", b.ExperimentDetails = "experiment-details", b.ReferralRewards = "referral-reward-details", b.Environments = "environments", b.Collaborators = "collaborators", b.Look = "look", b.AnalyticsJourneys = "analytics-journeys", b.AnalyticsJourneyDetail = "analytics-journey-detail", b.RecommendationService = "recommendation-service", b.Observability = "observability", b.ServerManagement = "server-management-service", b.ClientSessions = "client-sessions", b.ClientSession = "client-session", b.DataCaptures = "data-captures", b.ComputeFunctions = "compute-functions", b.CreateComputeFunction = "create-compute-function", b.ComputeFunction = "compute-function", b.ComputeFunctionInvocations = "compute-function-invocations", b.ComputeFunctionInvocation = "compute-function-invocation", b.ManagedPricing = "managed-pricing", b.HardCodedPrices = "hard-coded-prices", b.DeveloperProductPurchasesBlocked = "developer-product-purchases-blocked", b.Leaderboard = "leaderboard", b.PersonalizedShop = "personalized-shop", b.AudienceReach = "audience-reach", b.PlayerSupport = "player-support", b.PlayerSupportTicket = "player-support-ticket", b.GameDetails = "game-details", b.ContentRating = "content-rating", b.AdvancedSettings = "advanced-settings", b.GameJoin = "game-join", b.Publishing = "publishing", b.GameViolation = "game-violation", b);
        a.s(["f", 0, c])
    }, 509049, a => {
        var b = a.i(643766),
            c = a.i(128252),
            d = a.i(79187),
            e = a.i(692587),
            f = a.i(482979),
            g = a.i(663629),
            h = a.i(691450),
            i = a.i(914570),
            j = a.i(768243),
            k = a.i(199186),
            l = a.i(731815),
            m = a.i(105098),
            n = a.i(882221),
            o = a.i(967775),
            p = a.i(475360),
            q = a.i(759283),
            r = a.i(17829),
            s = a.i(251622),
            t = a.i(114209),
            u = a.i(943758),
            v = a.i(128106);
        a.s(["f", 0, function() {
            let {
                pathname: a,
                query: w
            } = (0, c.useRouter)(), {
                translate: x
            } = (0, d.A)(), {
                itemNameMapping: y,
                currentItemType: z,
                currentItemGroupId: A,
                isCurrentItemLoading: B,
                hasCurrentItemLoadError: C,
                id: D,
                badgeId: E,
                passId: F,
                groupId: G,
                assetId: H,
                bundleId: I,
                experienceSubscriptionId: J,
                lookId: K,
                developerItemDetails: L,
                experimentId: M,
                environmentId: N
            } = function() {
                var a, w, x, y, z, A, B, C, D, E, F, G;
                let {
                    translate: H
                } = (0, d.A)(), {
                    gameDetails: I,
                    isLoadingGame: J,
                    isErrorLoadingGame: K
                } = (0, t.i)(), {
                    isLoadingItem: L,
                    isErrorLoadingItem: M,
                    marketplaceItemDetails: N
                } = (0, l.f)(), {
                    badgeDetails: O
                } = (0, g.f)(), {
                    developerProductDetails: P
                } = (0, i.u)(), {
                    passDetails: Q
                } = (0, n.b)(), {
                    lookDetail: R,
                    isLoadingLook: S
                } = (0, m.f)(), {
                    placeDetails: T
                } = (0, o.f)(), {
                    eventDetails: U,
                    isLoading: V
                } = (0, j.f)(), {
                    developerItemDetails: W,
                    isLoadingDeveloperItem: X
                } = (0, h.x)(), {
                    experienceSubscriptionDetails: Y
                } = (0, k.f)(), Z = (0, u.m)(), {
                    query: $,
                    pathname: _
                } = (0, c.useRouter)(), {
                    id: aa,
                    badgeId: ab,
                    notificationCategory: ac,
                    activeTab: ad,
                    experimentId: ae,
                    environmentId: af
                } = (0, e.U)($), ag = (0, b.useMemo)(() => {
                    var a, b;
                    return (null == I || null == (a = I.creator) ? void 0 : a.type) === "Group" ? null == I || null == (b = I.creator) ? void 0 : b.id : void 0
                }, [I]), ah = (0, b.useMemo)(() => {
                    var a, b, c, d;
                    if (null == N || null == (b = N.item) || null == (a = b.marketplaceItemDetails) ? void 0 : a.assetDetails) return null == N || null == (d = N.item) || null == (c = d.id) ? void 0 : c.toString()
                }, [N]), ai = (0, b.useMemo)(() => {
                    var a;
                    return null == Q || null == (a = Q.gamePassId) ? void 0 : a.toString()
                }, [Q]), aj = (0, b.useMemo)(() => {
                    var a, b, c, d;
                    if (null == N || null == (b = N.item) || null == (a = b.marketplaceItemDetails) ? void 0 : a.bundleDetails) return null == N || null == (d = N.item) || null == (c = d.id) ? void 0 : c.toString()
                }, [N]), ak = (0, b.useMemo)(() => {
                    var a;
                    return null != (a = null == Y ? void 0 : Y.id) ? a : void 0
                }, [Y]), al = (0, b.useMemo)(() => {
                    var a, b, c, d, e;
                    return (null == N || null == (b = N.item) || null == (a = b.creator) ? void 0 : a.kindCase) === 2 ? null == N || null == (e = N.item) || null == (d = e.creator) || null == (c = d.group) ? void 0 : c.groupId : ag
                }, [ag, null == N || null == (x = N.item) || null == (w = x.creator) || null == (a = w.group) ? void 0 : a.groupId, null == N || null == (z = N.item) || null == (y = z.creator) ? void 0 : y.kindCase]), am = (0, b.useMemo)(() => null == R ? void 0 : R.lookId, [R]), an = (0, b.useMemo)(() => {
                    var a, b, c, d, e, f, g;
                    return {
                        [v.f.Bundle]: null == N || null == (f = N.item) ? void 0 : f.name,
                        [v.f.Games]: null == I ? void 0 : I.name,
                        [v.f.Badge]: null == O ? void 0 : O.name,
                        [v.f.DeveloperProduct]: null != (a = null == P ? void 0 : P.name) ? a : void 0,
                        [v.f.GamePass]: null != (b = null == Q ? void 0 : Q.name) ? b : void 0,
                        [v.f.Catalog]: null == N || null == (g = N.item) ? void 0 : g.name,
                        [v.f.Places]: null == T ? void 0 : T.name,
                        [v.f.Event]: null != (c = null == U ? void 0 : U.title) ? c : void 0,
                        [v.f.CreatorStore]: null == W ? void 0 : W.name,
                        [v.f.Category]: ac ? H("Label.Category".concat(ac)) : void 0,
                        [v.f.ExperienceSubscription]: null != (d = null == Y ? void 0 : Y.name) ? d : void 0,
                        [v.f.Look]: null != (e = null == R ? void 0 : R.name) ? e : void 0,
                        ...Z
                    }
                }, [null == N || null == (A = N.item) ? void 0 : A.name, null == I ? void 0 : I.name, null == O ? void 0 : O.name, null == P ? void 0 : P.name, null == Q ? void 0 : Q.name, null == T ? void 0 : T.name, null == U ? void 0 : U.title, null == W ? void 0 : W.name, ac, H, null == Y ? void 0 : Y.name, null == R ? void 0 : R.name, Z]), ao = (0, b.useMemo)(() => _.includes(v.f.ExperienceSubscription) ? p.f.ExperienceSubscription : _.includes(v.f.Badge) ? p.f.Badge : _.includes(v.f.ReferralRewards) ? p.f.ReferralRewards : _.includes(v.f.Bundle) ? p.f.Bundle : _.includes(v.f.GamePass) ? p.f.GamePass : _.includes(v.f.DeveloperProduct) ? p.f.DeveloperProduct : _.includes(v.f.Catalog) ? p.f.CatalogAsset : _.includes(v.f.CreatorStore) ? p.f.LibraryAsset : _.includes(v.f.Places) ? p.f.Places : _.includes(v.f.Environments) ? p.f.Environment : _.includes(v.f.Alerts) ? p.f.Alert : _.includes(v.f.Event) ? p.f.Event : _.includes(v.f.Notifications) ? p.f.Notifications : _.includes(v.f.AssociatedItems) && "string" == typeof ad && (0, s.T)(ad) ? ad : _.includes(v.f.AvatarCreationTokens) ? p.f.AvatarCreationToken : _.includes(q.e[p.f.Journey]) ? p.f.Journey : _.includes(q.e[p.f.DataCapture]) ? p.f.DataCapture : _.includes(v.f.Experiences) ? p.f.Game : _.includes(v.f.Advanced) ? p.f.Advanced : _.includes(v.f.Look) ? p.f.Look : void 0, [ad, _]), {
                    currentItemGroupId: ap,
                    isCurrentItemLoading: aq,
                    hasCurrentItemLoadError: ar
                } = (0, b.useMemo)(() => {
                    var a, b, c, d, e, g;
                    return ao === p.f.Bundle || ao === p.f.CatalogAsset ? {
                        currentItemGroupId: null != al ? al : ag,
                        isCurrentItemLoading: L,
                        hasCurrentItemLoadError: M
                    } : ao === p.f.DeveloperProduct || ao === p.f.LibraryAsset ? {
                        currentItemGroupId: (null == W || null == (a = W.creator) ? void 0 : a.type) === r.f.Group ? null == W || null == (b = W.creator) ? void 0 : b.id : ag,
                        isCurrentItemLoading: X,
                        hasCurrentItemLoadError: !1
                    } : ao === p.f.Event ? {
                        currentItemGroupId: (null == U || null == (c = U.host) ? void 0 : c.hostType) === f.T.Group ? null == U || null == (d = U.host) ? void 0 : d.hostId : ag,
                        isCurrentItemLoading: V,
                        hasCurrentItemLoadError: !1
                    } : ao === p.f.Look ? {
                        currentItemGroupId: (null == R || null == (e = R.curator) ? void 0 : e.type) === r.f.Group ? null == R || null == (g = R.curator) ? void 0 : g.id : ag,
                        isCurrentItemLoading: S,
                        hasCurrentItemLoadError: !1
                    } : {
                        currentItemGroupId: ag,
                        isCurrentItemLoading: J,
                        hasCurrentItemLoadError: null != K && K
                    }
                }, [ao, al, ag, L, M, null == W || null == (B = W.creator) ? void 0 : B.type, null == W || null == (C = W.creator) ? void 0 : C.id, X, null == U || null == (D = U.host) ? void 0 : D.hostType, null == U || null == (E = U.host) ? void 0 : E.hostId, V, J, K, null == R || null == (F = R.curator) ? void 0 : F.type, null == R || null == (G = R.curator) ? void 0 : G.id, S]);
                return {
                    itemNameMapping: an,
                    currentItemType: ao,
                    currentItemGroupId: ap,
                    isCurrentItemLoading: aq,
                    hasCurrentItemLoadError: ar,
                    pathname: _,
                    id: aa,
                    badgeId: ab,
                    passId: ai,
                    groupId: ag,
                    assetId: ah,
                    bundleId: aj,
                    experienceSubscriptionId: ak,
                    getMarketplaceItemGroupId: al,
                    lookId: am,
                    developerItemDetails: W,
                    experimentId: ae,
                    environmentId: af
                }
            }(), O = a.includes("/compute-functions/[assetId]") ? (0, e.d)(w.assetId) : void 0, P = (0, b.useMemo)(() => ({
                translate: x,
                itemType: z,
                pathname: a
            }), [z, a, x]);
            return {
                itemNameMapping: y,
                pathLinkParams: (0, b.useMemo)(() => {
                    var b, c;
                    return {
                        baseId: null == D ? void 0 : D.toString(),
                        badgeId: null == E ? void 0 : E.toString(),
                        passId: F,
                        groupId: null != (b = null == G ? void 0 : G.toString()) ? b : A ? A.toString() : void 0,
                        assetId: H,
                        bundleId: I,
                        developerItemId: null != (c = null == L ? void 0 : L.id) ? c : void 0,
                        associatedItemType: z,
                        experienceSubscriptionId: J,
                        environmentId: null != N ? N : void 0,
                        experimentId: null != M ? M : void 0,
                        lookId: null != K ? K : void 0,
                        computeFunctionAssetId: O,
                        pathname: a
                    }
                }, [D, E, F, G, A, H, I, null == L ? void 0 : L.id, z, J, N, M, K, O, a]),
                displayNameParam: P,
                currentItemType: z,
                currentItemGroupId: A,
                isCurrentItemLoading: B,
                hasCurrentItemLoadError: C
            }
        }], 509049)
    }]);
})()

//# debugId=0422d75a-bc7b-6241-7330-7da36423ef8f
//# sourceMappingURL=1nibuciuuk_9b.js.map