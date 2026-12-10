;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d8e09609-ab58-605f-cd77-d8c4f1486d43")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [803087, a => {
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
    }, 505842, a => {
        var b = a.i(293021);
        a.s(["f", () => b.i])
    }, 721799, a => {
        var b = a.i(869702);
        a.s(["f", () => b.eQ])
    }, 927803, a => {
        var b = a.i(869702);
        a.s(["f", () => b.Ym])
    }, 533968, a => {
        var b = a.i(185915);
        a.s(["f", () => b.f])
    }, 105098, 995721, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            isLoadingLook: !1,
            refreshLookDetails: () => {
                throw Error("function is not implemented")
            },
            lookSalesData: void 0,
            lookDetail: void 0
        });
        c.displayName = "LookDetails", a.s(["f", 0, c], 995721), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 105098)
    }, 17829, a => {
        var b, c = ((b = c || {}).User = "User", b.Group = "Group", b);
        a.s(["f", 0, c])
    }, 627636, a => {
        var b = a.i(17829);
        a.s(["f", () => b.f])
    }, 776344, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(67243),
            e = a.i(982690);
        let f = (0, d.f)()((a, b) => {
                let {
                    gap: c
                } = b;
                return {
                    gap: {
                        gap: c
                    },
                    flex: {
                        display: "flex"
                    },
                    justifyContentCenter: {
                        justifyContent: "center"
                    },
                    justifyContentFlexStart: {
                        justifyContent: "flex-start"
                    },
                    justifyContentFlexEnd: {
                        justifyContent: "flex-end"
                    },
                    justifyContentSpaceBetween: {
                        justifyContent: "space-between"
                    },
                    justifyContentSpaceAround: {
                        justifyContent: "space-around"
                    },
                    justifyContentSpaceEvenly: {
                        justifyContent: "space-evenly"
                    },
                    alignItemsCenter: {
                        alignItems: "center"
                    },
                    alignItemsFlexStart: {
                        alignItems: "flex-start"
                    },
                    alignItemsFlexEnd: {
                        alignItems: "flex-end"
                    },
                    flexDirectionRow: {
                        flexDirection: "row"
                    },
                    flexDirectionRowReverse: {
                        flexDirection: "row-reverse"
                    },
                    flexDirectionColumn: {
                        flexDirection: "column"
                    },
                    flexDirectionColumnReverse: {
                        flexDirection: "column-reverse"
                    },
                    flexWrapWrap: {
                        flexWrap: "wrap"
                    },
                    flexWrapWrapReverse: {
                        flexWrap: "wrap-reverse"
                    },
                    flexWrapNoWrap: {
                        flexWrap: "nowrap"
                    }
                }
            }),
            g = (0, c.forwardRef)((a, c) => {
                let {
                    id: d,
                    className: g,
                    classes: h,
                    flexDirection: i,
                    flexWrap: j,
                    justifyContent: k,
                    alignItems: l,
                    gap: m = 0,
                    children: n
                } = a, {
                    classes: {
                        flex: o,
                        ...p
                    },
                    cx: q
                } = f({
                    gap: m
                });
                return (0, b.jsx)("div", {
                    ref: c,
                    id: d,
                    className: q(o, p.gap, g, null == h ? void 0 : h.root, p["flexDirection".concat((0, e.v)(null != i ? i : ""))], p["flexWrap".concat((0, e.v)(null != j ? j : ""))], p["alignItems".concat((0, e.v)(null != l ? l : ""))], p["justifyContent".concat((0, e.v)(null != k ? k : ""))]),
                    children: n
                })
            });
        g.displayName = "Flex", a.s(["U", 0, g, "f", 0, g])
    }, 462863, a => {
        var b = a.i(785517),
            c = a.i(921394);
        a.s(["f", 0, a => {
            let {
                lightSrc: d,
                darkSrc: e,
                alt: f,
                ...g
            } = a, {
                themeMode: h
            } = (0, c.g)();
            return (0, b.jsx)("img", {
                src: "dark" === h && null != e ? e : d,
                alt: f,
                ...g
            })
        }])
    }, 450639, 432556, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(79187),
            e = a.i(218701),
            f = a.i(505842),
            g = a.i(721799),
            h = a.i(870999),
            i = a.i(927803),
            j = a.i(869702);
        a.s(["f", () => j.E0], 432556);
        var j = j,
            k = a.i(646555),
            l = a.i(47277),
            m = a.i(67243);
        let n = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            return (0, m.f)()(b => ({
                imageStatusContainer: {
                    backgroundColor: a ? b.palette.surface.outline : b.palette.components.input.filled.enableFill,
                    color: a ? b.palette.content.inverse : b.palette.content.muted,
                    width: "100%",
                    height: "100%"
                },
                statusTextContainer: {
                    display: "block",
                    textAlign: "center",
                    whiteSpace: "nowrap",
                    color: a ? b.palette.content.inverse : b.palette.content.muted
                },
                imageContainer: {
                    width: "100%",
                    height: 0,
                    paddingTop: "100%",
                    position: "relative",
                    borderRadius: a ? 4 : 8,
                    overflow: "hidden",
                    backgroundColor: b.palette.components.input.filled.enableFill
                },
                imageWrapper: {
                    position: "absolute",
                    bottom: 0,
                    left: 0,
                    width: "100%",
                    height: "100%",
                    textAlign: "center"
                },
                image: {
                    width: "100%",
                    height: "100%",
                    position: "absolute",
                    left: "0",
                    bottom: "0",
                    objectFit: "contain"
                },
                bottomRightAdornmentContainer: {
                    position: "absolute",
                    bottom: 8,
                    right: 8,
                    padding: 4,
                    borderRadius: 4,
                    background: b.palette.surface[200],
                    display: "flex"
                },
                skeleton: {
                    height: "100%"
                }
            }))
        };
        a.s(["f", 0, a => {
            let {
                targetId: m,
                targetType: o,
                returnPolicy: p = e.X.AutoGenerated,
                size: q,
                isStatusTextShown: r = !1,
                alt: s,
                fontColor: t = "light",
                bottomRightAdornment: u
            } = a, {
                classes: {
                    imageStatusContainer: v,
                    statusTextContainer: w,
                    imageWrapper: x,
                    imageContainer: y,
                    image: z,
                    bottomRightAdornmentContainer: A,
                    skeleton: B
                }
            } = n("light" !== t)(), {
                translate: C
            } = (0, d.A)(), [D, E] = (0, c.useState)(!1), [F, G] = (0, c.useState)(), H = (0, c.useCallback)(async function(a, b, c) {
                let d = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                if (b && a) {
                    E(!0);
                    try {
                        let f = d ? e.O.reloadThumbnailImage : e.O.getThumbnailImage,
                            g = void 0 === q ? await f(a, b, c) : await f(a, b, c, e.f.webp, q);
                        G(g)
                    } catch (a) {
                        G({
                            state: f.f.TemporarilyUnavailable
                        })
                    } finally {
                        E(!1)
                    }
                }
            }, [q]), I = (0, c.useMemo)(() => {
                if (D) return (0, b.jsx)(k.f, {
                    classes: {
                        root: B
                    },
                    variant: "rectangular",
                    animate: !0
                });
                let a = "",
                    c = null;
                switch (null == F ? void 0 : F.state) {
                    case f.f.InReview:
                        a = C("Label.InReview"), c = (0, b.jsx)(i.f, {
                            fontSize: "large",
                            color: "dark" === t ? void 0 : "secondary"
                        });
                        break;
                    case f.f.Blocked:
                        a = C("Label.Moderated"), c = (0, b.jsx)(j.E0, {
                            fontSize: "large",
                            color: "dark" === t ? void 0 : "secondary"
                        });
                        break;
                    case f.f.Error:
                    case f.f.TemporarilyUnavailable:
                        a = C("Label.Unavailable"), c = (0, b.jsx)(g.f, {
                            fontSize: "large",
                            color: "dark" === t ? void 0 : "secondary"
                        });
                        break;
                    default:
                        return null
                }
                return (0, b.jsx)(h.f, {
                    container: !0,
                    classes: {
                        root: v
                    },
                    justifyContent: "center",
                    alignItems: "center",
                    children: r ? (0, b.jsxs)("div", {
                        children: [c, (0, b.jsx)(l.f, {
                            variant: "smallLabel1",
                            classes: {
                                root: w
                            },
                            children: a
                        })]
                    }) : c
                })
            }, [D, null == F ? void 0 : F.state, v, r, w, B, C, t]);
            return (0, c.useEffect)(() => {
                H(o, m, p)
            }, [m, o, p, H]), {
                thumbnailImage: (0, b.jsx)(h.f, {
                    item: !0,
                    container: !0,
                    XSmall: 12,
                    justifyContent: "center",
                    alignItems: "center",
                    children: (0, b.jsxs)("div", {
                        className: y,
                        children: [(null == F ? void 0 : F.state) === f.f.Completed ? (0, b.jsx)("img", {
                            className: z,
                            src: null == F ? void 0 : F.imageUrl,
                            alt: s
                        }) : (0, b.jsx)("div", {
                            className: x,
                            children: I
                        }), u ? (0, b.jsx)("div", {
                            className: A,
                            children: u
                        }) : null]
                    })
                }),
                thumbnailData: F,
                refreshThumbnail: (0, c.useCallback)(async () => H(o, m, p, !0), [H, o, m, p])
            }
        }], 450639)
    }, 191685, 875075, a => {
        var b = a.i(260022);
        let c = {
                create: async a => {
                    let {
                        userId: b
                    } = a;
                    return (await (async a => Array.from(new Uint8Array(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(a))), a => a.toString(16).padStart(2, "0")).join(""))("wasm-hash-v1:".concat(b))).slice(0, 16)
                },
                verify: async (a, b) => a === await c.create(b)
            },
            d = new Map([
                ["3f", c]
            ]),
            e = "wasmJoinId";
        a.s(["$", 0, async a => {
            let b = d.get("3f");
            if (!b) throw Error("No scheme registered for CURRENT_SCHEME_ID 3f");
            return "3f".concat(await b.create(a))
        }, "A", 0, e], 875075);
        var f = a.i(17829);
        let g = "https://www.".concat("roblox.com"),
            h = "https://advertise.".concat("roblox.com"),
            i = a => "".concat(g, "/groups/").concat(a),
            j = a => "".concat(g, "/users/").concat(a, "/profile");
        a.s(["AdsManagerUrl", 0, h, "BUY_ROBUX_CTX_CREATOR_HUB", 0, "creatorhub", "getAccountSecurityMethodUrl", 0, a => "".concat(g, "/my/account#!/security?display=").concat(a), "getAccountSecurityUrl", 0, () => "".concat(g, "/my/account#!/security"), "getAccountSettingsUrl", 0, () => "".concat(g, "/my/account#!/info"), "getAdsCampaignDetailsUrl", 0, (a, b) => {
            let c = new URLSearchParams({
                campaignId: a
            });
            return void 0 !== b && b > 0 && c.set("universeId", String(b)), "".concat(h, "/manage?").concat(c.toString())
        }, "getAppealsPortalUrl", 0, () => "".concat(g, "/report-appeals#"), "getBadgeUrl", 0, a => "".concat(g, "/badges/").concat(a), "getBundleUrl", 0, a => "".concat(g, "/bundles/").concat(a), "getBuyRobuxUrl", 0, a => "".concat(g, "/upgrades/robux?ctx=").concat(encodeURIComponent(a)), "getCatalogUrl", 0, a => "".concat(g, "/catalog/").concat(a), "getCommunitiesUrl", 0, a => "".concat(g, "/communities/").concat(a), "getConfigureGroupRevenueSalesUrl", 0, a => "".concat(g, "/groups/configure?id=").concat(a, "#!/revenue/sales"), "getConfigureGroupRolesUrl", 0, a => "".concat(g, "/groups/configure?id=").concat(a, "#!/roles"), "getCreatorUrl", 0, (a, b) => a === f.f.Group ? i(b) : j(b), "getDeveloperProductUrl", 0, (a, b) => "".concat(g, "/developer-product/").concat(a, "/product/").concat(b), "getEventUrl", 0, a => "".concat(g, "/events/").concat(a), "getGameDetailsUrl", 0, a => "".concat(g, "/games/").concat(a), "getGamePassUrl", 0, a => "".concat(g, "/game-pass/").concat(a), "getGroupUrl", 0, i, "getHomeUrl", 0, () => "".concat(g, "/home"), "getLegacyGroupTransactionsUrl", 0, a => "".concat(g, "/groups/configure?id=").concat(a, "#!/revenue/sales"), "getLegacyTransactionsUrl", 0, () => "".concat(g, "/transactions"), "getLookUrl", 0, a => "".concat(g, "/looks/").concat(a), "getPaymentMethodsUrl", 0, a => "".concat(g, "/upgrades/paymentmethods?ap=").concat(encodeURIComponent(a)), "getPlayOnWebUrl", 0, (a, c) => "".concat((0, b.h)("playRobloxUrl", "production", "global"), "/games/start?placeId=").concat(a, "&").concat(e, "=").concat(c), "getSponsorAvatarItemsUrl", 0, () => "".concat(g, "/sponsorships/list#!/avatar-items"), "getSponsorExperienceCreateUrl", 0, a => "".concat(h, "/create?universeId=").concat(a), "getSponsorExperienceUrl", 0, a => "".concat(h, "?universeId=").concat(a), "getSupportFormUrl", 0, () => "".concat(g, "/support"), "getTermsUrl", 0, () => "".concat(g, "/info/terms"), "getTransactionsUrl", 0, () => "".concat(g, "/transactions"), "getUrl", 0, () => g, "getUserUrl", 0, j], 191685)
    }, 982690, a => {
        var b = a.i(218281);
        a.i(252842);
        var c = void 0;
        a.s(["$", 0, a => "string" == typeof a && a.trim().length > 0, "A", 0, function(a) {
            let b, d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 300;
            return [function() {
                for (var e = arguments.length, f = Array(e), g = 0; g < e; g++) f[g] = arguments[g];
                clearTimeout(b), b = setTimeout(() => {
                    a.apply(c, f)
                }, d)
            }, () => {
                clearTimeout(b)
            }]
        }, "B", 0, a => Object.entries(a), "F", 0, (a, b) => 0 === b.length ? b : b.charAt(0).toLocaleUpperCase(a || "en-US") + b.slice(1).toLocaleLowerCase(a || "en-US"), "N", 0, function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "leading_and_trailing",
                d = null,
                e = null,
                f = null,
                g = () => !!e && (a.call(f, ...e), e = null, f = null, !0),
                h = () => {
                    d = null, ("trailing" === c || "leading_and_trailing" === c) && g() && (d = setTimeout(h, b))
                };
            return [function() {
                for (var a = arguments.length, i = Array(a), j = 0; j < a; j++) i[j] = arguments[j];
                e = i, f = this, d || (("leading" === c || "leading_and_trailing" === c) && g(), d = setTimeout(h, b))
            }, () => {
                d && (clearTimeout(d), d = null)
            }]
        }, "U", 0, (a, b) => {
            let c = [];
            for (let d = 0; d < a.length; d += b) {
                let e = a.slice(d, d + b);
                c.push(e)
            }
            return c
        }, "Z", 0, (a, c) => {
            let d = (0, b.default)(c),
                e = [...a],
                f = a.length;
            for (; f;) {
                let a = Math.floor(d() * f),
                    b = e[f -= 1];
                e[f] = e[a], e[a] = b
            }
            return e
        }, "_", 0, (a, b) => b < 16 ? "".concat(a, "0").concat(b.toString(16)) : "".concat(a).concat(b.toString(16)), "s", 0, a => 60 * a * 60 * 24 * 1e3, "v", 0, a => a.split("-").reduce((a, b) => {
            var c;
            return a + (null != (c = b[0]) ? c : "").toUpperCase() + b.slice(1)
        }, "")])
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
    }, 745873, 67262, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(458451),
            e = a.i(533414),
            f = a.i(910272),
            g = a.i(947024),
            h = a.i(602635),
            i = a.i(814975);
        let j = (0, a.i(272593).f)("creator-home-api", "bedev2"),
            k = new g._(j),
            l = new g.k(j),
            m = {
                groupsApi: l,
                userScreenApi: k,
                creatorHomeContentApi: new g.D(j),
                signalsApi: new g.f(j)
            };
        a.s(["f", 0, m], 67262);
        let n = function() {
            let {
                user: a
            } = (0, i.f)();
            return (0, f.f)({
                queryKey: h.E,
                enabled: !!a,
                queryFn: () => {
                    let a;
                    return a = {
                        surface: g.j.CreatorHub
                    }, m.groupsApi.groupsListGroups(a)
                }
            })
        };
        var o = a.i(809576);
        let p = (0, c.createContext)(null);
        a.s(["W", 0, () => {
            let a = (0, c.useContext)(p);
            if (null === a) throw Error("useCurrentGroup must be used within a GroupsProvider");
            return a.currentGroup
        }, "_", 0, () => {
            let a = (0, c.useContext)(p);
            if (null === a) throw Error("useGroups must be used within a GroupsProvider");
            return a
        }, "e", 0, a => {
            let {
                children: f
            } = a, {
                user: g
            } = (0, d.s)(), h = (0, o.h)(), {
                data: i,
                isLoading: j,
                isSuccess: k,
                refetch: l
            } = n(), [m, q] = (0, e.j)("creatorHubGroups.".concat(null == g ? void 0 : g.id), null), [r, s] = (0, e.j)("creatorHubGroup.".concat(null == g ? void 0 : g.id), null), [t, u] = (0, e.j)("creatorHubGroupData.".concat(null == g ? void 0 : g.id), {}), v = (0, c.useCallback)(a => {
                s(a);
                let b = null != a ? a : "user";
                u(a => {
                    let c = {
                        lastSelected: Date.now(),
                        priority: 1
                    };
                    if (a[b]) {
                        let {
                            priority: d,
                            lastSelected: e
                        } = a[b];
                        "number" != typeof d || Number.isNaN(d) || "number" != typeof e || Number.isNaN(e) || (c.priority = d * (1 + Math.log10(1 + 10 / Math.max(Date.now() - e, 864e5))))
                    }
                    return {
                        ...a,
                        [b]: c
                    }
                })
            }, [s, u]), w = (0, c.useMemo)(() => {
                if (null == i ? void 0 : i.groups) return null == i ? void 0 : i.groups;
                if (null === m) return [];
                try {
                    let a = "string" == typeof m ? JSON.parse(m) : m;
                    return Array.isArray(a) && a.every(a => "object" == typeof a && null !== a && "id" in a && "number" == typeof a.id && "name" in a && "string" == typeof a.name && "roleSetName" in a && "string" == typeof a.roleSetName) ? a : []
                } catch (a) {
                    return []
                }
            }, [m, null == i ? void 0 : i.groups]), x = (0, c.useMemo)(() => {
                var a;
                return r && null != (a = w.find(a => {
                    let {
                        id: b
                    } = a;
                    return b === r
                })) ? a : null
            }, [r, w]), y = null == x ? void 0 : x.id, z = null == g ? void 0 : g.id, A = k && Array.isArray(null == i ? void 0 : i.groups) && !!z, {
                data: B,
                error: C,
                isPending: D,
                refetch: E
            } = (0, o.$)(y, z), {
                data: F,
                isPending: G,
                refetch: H
            } = (0, o.V)(y, z), I = (0, c.useCallback)(() => null == y || null == z ? Promise.resolve() : Promise.all([E(), H()]), [H, E, y, z]);
            (0, c.useEffect)(() => {
                (null == g ? void 0 : g.id) && (null == i ? void 0 : i.groups) && !j && q(null == i ? void 0 : i.groups)
            }, [null == i ? void 0 : i.groups, w, j, q, null == g ? void 0 : g.id]);
            let J = (0, c.useMemo)(() => {
                var a;
                return {
                    groups: w,
                    currentGroup: x,
                    groupData: t,
                    isFetched: !j && !!z,
                    isGroupListAuthoritative: A,
                    refreshGroups: l,
                    setCurrentGroup: v,
                    ...h,
                    permissions: B,
                    isOwner: null != z && (null == F || null == (a = F.owner) ? void 0 : a.userId) === z,
                    isPermissionsLoading: null != x && (D || G),
                    permissionsError: C,
                    refreshPermissions: I
                }
            }, [x, t, w, A, j, G, D, F, h, B, C, l, I, v, z]);
            return (0, b.jsx)(p.Provider, {
                value: J,
                children: f
            })
        }], 745873)
    }, 809576, a => {
        var b = a.i(643766),
            c = a.i(463146),
            d = a.i(910272),
            e = a.i(228096),
            f = a.i(458451),
            g = a.i(93714),
            h = a.i(272593);
        let i = new g.A((0, h.f)("groups", "bedev1"));
        async function j(a) {
            return async function(a, b, c) {
                var d;
                return null != (d = (await i.v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGet({
                    groupId: a,
                    entityType: b,
                    entityId: c
                })).permissions) ? d : {}
            }(a, "groups", String(a))
        }
        async function k(a) {
            let b, c = [];
            do {
                var d, e;
                let f = await i.v2GroupsGroupIdEntityTypePermissionsResolvedGet({
                    groupId: a,
                    entityType: "roles",
                    cursor: b
                });
                c.push(...null != (d = f.data) ? d : []), b = null != (e = f.nextPageCursor) ? e : void 0
            } while (b) return c
        }
        var l = a.i(156071);
        let m = new g.A((0, h.f)("groups", "bedev1"));
        async function n(a) {
            var b;
            return null != (b = (await m.v2EntityTypeEntityIdPermissionsResolvedGet({
                entityType: "universes",
                entityId: String(a)
            })).permissions) ? b : {}
        }
        var o = a.i(759283);
        let p = (a, b) => ["groups", a, b, "resolved-permissions"],
            q = (a, b) => ["groups", a, b, "roles", "resolved-permissions"],
            r = (a, b) => ["universe-resolved-permissions", b, void 0 === a ? a : String(a)];
        a.s(["$", 0, function(a, b) {
            return (0, d.f)({
                queryKey: p(a, b),
                queryFn: a && b ? () => j(a) : c.V,
                staleTime: 6e4
            })
        }, "K", 0, function(a) {
            let {
                user: b
            } = (0, f.s)(), e = null == b ? void 0 : b.id;
            return (0, d.f)({
                queryKey: q(a, e),
                queryFn: a && e ? () => k(a) : c.V,
                staleTime: 6e4
            })
        }, "V", 0, function(a, b) {
            return (0, d.f)({
                queryKey: ["groups", a, b, "owner"],
                queryFn: a && b ? () => l.U.getGroupInfo(a) : c.V
            })
        }, "h", 0, function() {
            let {
                user: a
            } = (0, f.s)(), c = (0, e.d)(), d = null == a ? void 0 : a.id, g = (0, b.useCallback)(a => c.fetchQuery({
                queryKey: r(a, d),
                queryFn: () => n(a),
                staleTime: 6e4
            }), [c, d]), h = (0, b.useCallback)(a => c.fetchQuery({
                queryKey: p(a, d),
                queryFn: () => j(a),
                staleTime: 6e4
            }), [c, d]), i = (0, b.useCallback)(a => c.fetchQuery({
                queryKey: q(a, d),
                queryFn: () => k(a),
                staleTime: 6e4
            }), [c, d]);
            return (0, b.useMemo)(() => ({
                fetchGroupPermissions: h,
                fetchRolePermissions: i,
                fetchUniversePermissions: g
            }), [h, i, g])
        }, "u", 0, function(a) {
            return (0, d.f)({
                queryKey: ["groups", "users", a, "owns-any-group"],
                queryFn: a ? async () => {
                    try {
                        let {
                            data: b
                        } = await l.U.getUsersGroupRoles(a, {
                            includeLocked: !0
                        });
                        return (null != b ? b : []).some(b => {
                            var c;
                            let {
                                group: d
                            } = b;
                            return (null == d || null == (c = d.owner) ? void 0 : c.userId) === a
                        })
                    } catch (a) {
                        return null
                    }
                } : c.V,
                staleTime: 6e4
            })
        }, "v", 0, function(a) {
            let {
                user: b
            } = (0, f.s)(), e = null == b ? void 0 : b.id;
            return (0, d.f)({
                queryKey: r(a, e),
                queryFn: void 0 !== a && a !== o.h ? () => n(a) : c.V,
                staleTime: 6e4
            })
        }], 809576)
    }, 500758, a => {
        var b = a.i(643766),
            c = a.i(145724);
        let d = () => c.I,
            e = Symbol("unresolved-flag-context");
        a.s(["f", 0, function() {
            for (var a = arguments.length, f = Array(a), g = 0; g < a; g++) f[g] = arguments[g];
            let [h, i] = (0, b.useState)(!1), [j, k] = (0, b.useState)(null), [l, m] = (0, b.useState)(e), n = (0, b.useSyncExternalStore)(c.s, c.g, d), [o, p = {}] = f, q = Object.values(p).pop();
            return ((0, b.useEffect)(() => {
                let a = new AbortController;
                return async function() {
                    try {
                        let b;
                        if (2 === f.length) {
                            let [a, c] = f;
                            b = await a(c)
                        } else {
                            let [a] = f;
                            b = await a()
                        }
                        if (a.signal.aborted) return;
                        k(b), m(q), i(!0)
                    } catch (a) {}
                }(), () => {
                    a.abort()
                }
            }, [o, q, n]), h && Object.is(l, q)) ? {
                ready: h,
                value: j
            } : {
                ready: !1,
                value: null
            }
        }], 500758)
    }, 725924, a => {
        let b, c;
        var d, e, f = a.i(643766);
        let g = "u" > typeof Intl,
            h = !g || void 0 === Intl.Locale,
            i = !g || void 0 === Intl.RelativeTimeFormat,
            j = !g || void 0 === Intl.PluralRules,
            k = !g || void 0 === Intl.DisplayNames,
            l = "function" != typeof window.ResizeObserver,
            m = (d = h || i || j || k || l, e = function() {
                return Promise.all([(h ? a.A(361318).then(function(a) {
                    return a.p
                }) : Promise.resolve()).then(() => Promise.all([i ? a.A(950511).then(function(a) {
                    return a.p
                }).then(() => a.A(874521)) : null, j ? a.A(684498).then(function(a) {
                    return a.p
                }).then(() => a.A(104943)) : null, k ? a.A(951862).then(() => a.A(890267)) : null])), l ? a.A(956827) : null])
            }, b = !1, c = d ? e().catch(() => {}).then(() => {
                b = !0
            }) : null, function() {
                let [a, d] = (0, f.useState)(!c || b);
                return (0, f.useEffect)(() => {
                    c && !a && c.then(() => d(!0))
                }, [a]), a
            });
        a.s(["f", 0, m], 725924)
    }, 823062, a => {
        var b = a.i(643766),
            c = a.i(544761);
        let d = (0, b.createContext)(null),
            e = [],
            f = ["pageload", "click", "impression", "hover", "webvitals", "apivitals", "formvitals", "error", "session"],
            g = new Set(["TTFB", "FCP", "LCP", "FID", "CLS", "INP"]);

        function h() {
            let a = (0, b.useContext)(d);
            if (null === a) throw Error("useUnifiedLoggerProvider must be used within a UnifiedLoggerProvider");
            return a
        }
        let i = () => null;
        a.s(["G", 0, a => {
            let {
                unifiedLogger: c,
                pageContext: d
            } = h(), {
                path: e,
                url: f,
                isReady: g
            } = d, j = c.pageSettledTracker, k = (0, b.useSyncExternalStore)(j.subscribe, j.getSnapshot, i);
            (0, b.useEffect)(() => {
                if (!k || k.isNavigating || !g || !e || !f || !a || k.url.split(/[?#]/)[0] !== f.split(/[?#]/)[0]) return;
                let b = new URL(e, window.location.origin).pathname,
                    d = requestAnimationFrame(() => {
                        d = requestAnimationFrame(() => {
                            c.logPageSettledEvent({
                                navigationId: k.id,
                                page: b,
                                outcome: a
                            })
                        })
                    });
                return () => cancelAnimationFrame(d)
            }, [k, g, f, e, a, c])
        }, "W", 0, function() {
            return (0, b.useContext)(d)
        }, "X", 0, h, "d", 0, a => {
            var h;
            let {
                children: i,
                unifiedLogger: j,
                pageLoggerConfig: k,
                path: l,
                url: m,
                isReady: n = !0,
                getPageLoadPath: o
            } = a, p = null != (h = null == k ? void 0 : k.tags) ? h : e, q = null == k ? void 0 : k.rosId, r = (0, b.useMemo)(() => ({
                tags: p,
                rosId: q,
                path: l,
                url: m,
                isReady: n
            }), [p, q, l, m, n]), s = (0, b.useRef)(r), t = (0, b.useRef)(r), u = (0, b.useRef)(o);
            (0, b.useLayoutEffect)(() => {
                u.current = o
            }, [o]), (0, b.useLayoutEffect)(() => {
                t.current = r, void 0 === s.current.path && void 0 !== r.path && (s.current = {
                    ...s.current,
                    path: r.path
                })
            }, [r]), (0, b.useLayoutEffect)(() => {
                let a = a => {
                    var b;
                    let d;
                    if (a instanceof c.W && void 0 !== a.pageContext) return;
                    let e = (d = null == (b = a.parameters) ? void 0 : b.metricName, "webvitals" === a.eventType && void 0 !== d && g.has(d)) ? s.current : t.current,
                        f = "pageload" === a.eventType && u.current ? u.current() : e.path;
                    void 0 !== f && (a.parameters = {
                        ...a.parameters,
                        path: f
                    }), e.tags.forEach(b => a.addTag(b)), void 0 !== e.rosId && a.addTag("owner: ".concat(e.rosId))
                };
                return f.forEach(b => {
                    j.events.on(b, a)
                }), () => {
                    f.forEach(b => {
                        j.events.off(b, a)
                    })
                }
            }, [j]);
            let v = (0, b.useMemo)(() => ({
                unifiedLogger: j,
                pageContext: r
            }), [j, r]);
            return b.default.createElement(d.Provider, {
                value: v
            }, i)
        }])
    }]
})(), 218281, (a, b, c) => {
    var d = a.r(583421),
        e = a.r(555318),
        f = a.r(687405),
        g = a.r(147698),
        h = a.r(685795),
        i = a.r(118694),
        j = a.r(604323);
    j.alea = d, j.xor128 = e, j.xorwow = f, j.xorshift7 = g, j.xor4096 = h, j.tychei = i, b.exports = j
}, 583421, (a, b, c) => {
    ! function(a, b, c) {
        function d(a) {
            var b, c = this,
                d = (b = 0xefc8249d, function(a) {
                    a = String(a);
                    for (var c = 0; c < a.length; c++) {
                        var d = .02519603282416938 * (b += a.charCodeAt(c));
                        b = d >>> 0, d -= b, d *= b, b = d >>> 0, d -= b, b += 0x100000000 * d
                    }
                    return (b >>> 0) * 23283064365386963e-26
                });
            c.next = function() {
                var a = 2091639 * c.s0 + 23283064365386963e-26 * c.c;
                return c.s0 = c.s1, c.s1 = c.s2, c.s2 = a - (c.c = 0 | a)
            }, c.c = 1, c.s0 = d(" "), c.s1 = d(" "), c.s2 = d(" "), c.s0 -= d(a), c.s0 < 0 && (c.s0 += 1), c.s1 -= d(a), c.s1 < 0 && (c.s1 += 1), c.s2 -= d(a), c.s2 < 0 && (c.s2 += 1)
        }

        function e(a, b) {
            return b.c = a.c, b.s0 = a.s0, b.s1 = a.s1, b.s2 = a.s2, b
        }

        function f(a, b) {
            var c = new d(a),
                f = b && b.state,
                g = c.next;
            return g.int32 = function() {
                return 0x100000000 * c.next() | 0
            }, g.double = function() {
                return g() + (2097152 * g() | 0) * 11102230246251565e-32
            }, g.quick = g, f && ("object" == typeof f && e(f, c), g.state = function() {
                return e(c, {})
            }), g
        }
        b && b.exports ? b.exports = f : c && c.amd ? c(function() {
            return f
        }) : this.alea = f
    }(a.e, b, "function" == typeof define && define)
}, 118694, (a, b, c) => {
    ! function(a, b, c) {
        function d(a) {
            var b = this,
                c = "";
            b.next = function() {
                var a = b.b,
                    c = b.c,
                    d = b.d,
                    e = b.a;
                return a = a << 25 ^ a >>> 7 ^ c, c = c - d | 0, d = d << 24 ^ d >>> 8 ^ e, e = e - a | 0, b.b = a = a << 20 ^ a >>> 12 ^ c, b.c = c = c - d | 0, b.d = d << 16 ^ c >>> 16 ^ e, b.a = e - a | 0
            }, b.a = 0, b.b = 0, b.c = -0x61c88647, b.d = 0x517cc1b7, a === Math.floor(a) ? (b.a = a / 0x100000000 | 0, b.b = 0 | a) : c += a;
            for (var d = 0; d < c.length + 20; d++) b.b ^= c.charCodeAt(d), b.next()
        }

        function e(a, b) {
            return b.a = a.a, b.b = a.b, b.c = a.c, b.d = a.d, b
        }

        function f(a, b) {
            var c = new d(a),
                f = b && b.state,
                g = function() {
                    return (c.next() >>> 0) / 0x100000000
                };
            return g.double = function() {
                do var a = ((c.next() >>> 11) + (c.next() >>> 0) / 0x100000000) / 2097152; while (0 === a) return a
            }, g.int32 = c.next, g.quick = g, f && ("object" == typeof f && e(f, c), g.state = function() {
                return e(c, {})
            }), g
        }
        b && b.exports ? b.exports = f : c && c.amd ? c(function() {
            return f
        }) : this.tychei = f
    }(a.e, b, "function" == typeof define && define)
}, 555318, (a, b, c) => {
    ! function(a, b, c) {
        function d(a) {
            var b = this,
                c = "";
            b.x = 0, b.y = 0, b.z = 0, b.w = 0, b.next = function() {
                var a = b.x ^ b.x << 11;
                return b.x = b.y, b.y = b.z, b.z = b.w, b.w ^= b.w >>> 19 ^ a ^ a >>> 8
            }, a === (0 | a) ? b.x = a : c += a;
            for (var d = 0; d < c.length + 64; d++) b.x ^= c.charCodeAt(d), b.next()
        }

        function e(a, b) {
            return b.x = a.x, b.y = a.y, b.z = a.z, b.w = a.w, b
        }

        function f(a, b) {
            var c = new d(a),
                f = b && b.state,
                g = function() {
                    return (c.next() >>> 0) / 0x100000000
                };
            return g.double = function() {
                do var a = ((c.next() >>> 11) + (c.next() >>> 0) / 0x100000000) / 2097152; while (0 === a) return a
            }, g.int32 = c.next, g.quick = g, f && ("object" == typeof f && e(f, c), g.state = function() {
                return e(c, {})
            }), g
        }
        b && b.exports ? b.exports = f : c && c.amd ? c(function() {
            return f
        }) : this.xor128 = f
    }(a.e, b, "function" == typeof define && define)
}, 685795, (a, b, c) => {
    ! function(a, b, c) {
        function d(a) {
            var b = this;
            b.next = function() {
                var a, c, d = b.w,
                    e = b.X,
                    f = b.i;
                return b.w = d = d + 0x61c88647 | 0, c = e[f + 34 & 127], a = e[f = f + 1 & 127], c ^= c << 13, a ^= a << 17, c ^= c >>> 15, a ^= a >>> 12, c = e[f] = c ^ a, b.i = f, c + (d ^ d >>> 16) | 0
            }, ! function(a, b) {
                var c, d, e, f, g, h = [],
                    i = 128;
                for (b === (0 | b) ? (d = b, b = null) : (b += "\0", d = 0, i = Math.max(i, b.length)), e = 0, f = -32; f < i; ++f) b && (d ^= b.charCodeAt((f + 32) % b.length)), 0 === f && (g = d), d ^= d << 10, d ^= d >>> 15, d ^= d << 4, d ^= d >>> 13, f >= 0 && (g = g + 0x61c88647 | 0, e = 0 == (c = h[127 & f] ^= d + g) ? e + 1 : 0);
                for (e >= 128 && (h[127 & (b && b.length || 0)] = -1), e = 127, f = 512; f > 0; --f) d = h[e + 34 & 127], c = h[e = e + 1 & 127], d ^= d << 13, c ^= c << 17, d ^= d >>> 15, c ^= c >>> 12, h[e] = d ^ c;
                a.w = g, a.X = h, a.i = e
            }(b, a)
        }

        function e(a, b) {
            return b.i = a.i, b.w = a.w, b.X = a.X.slice(), b
        }

        function f(a, b) {
            null == a && (a = +new Date);
            var c = new d(a),
                f = b && b.state,
                g = function() {
                    return (c.next() >>> 0) / 0x100000000
                };
            return g.double = function() {
                do var a = ((c.next() >>> 11) + (c.next() >>> 0) / 0x100000000) / 2097152; while (0 === a) return a
            }, g.int32 = c.next, g.quick = g, f && (f.X && e(f, c), g.state = function() {
                return e(c, {})
            }), g
        }
        b && b.exports ? b.exports = f : c && c.amd ? c(function() {
            return f
        }) : this.xor4096 = f
    }(a.e, b, "function" == typeof define && define)
}, 147698, (a, b, c) => {
    ! function(a, b, c) {
        function d(a) {
            var b = this;
            b.next = function() {
                var a, c, d = b.x,
                    e = b.i;
                return a = d[e], a ^= a >>> 7, c = a ^ a << 24 ^ ((a = d[e + 1 & 7]) ^ a >>> 10) ^ ((a = d[e + 3 & 7]) ^ a >>> 3) ^ ((a = d[e + 4 & 7]) ^ a << 7), a = d[e + 7 & 7], a ^= a << 13, c ^= a ^ a << 9, d[e] = c, b.i = e + 1 & 7, c
            };
            var c, d = a,
                e = [];
            if (d === (0 | d)) e[0] = d;
            else
                for (c = 0, d = "" + d; c < d.length; ++c) e[7 & c] = e[7 & c] << 15 ^ d.charCodeAt(c) + e[c + 1 & 7] << 13;
            for (; e.length < 8;) e.push(0);
            for (c = 0; c < 8 && 0 === e[c]; ++c);
            for (8 == c ? e[7] = -1 : e[c], b.x = e, b.i = 0, c = 256; c > 0; --c) b.next()
        }

        function e(a, b) {
            return b.x = a.x.slice(), b.i = a.i, b
        }

        function f(a, b) {
            null == a && (a = +new Date);
            var c = new d(a),
                f = b && b.state,
                g = function() {
                    return (c.next() >>> 0) / 0x100000000
                };
            return g.double = function() {
                do var a = ((c.next() >>> 11) + (c.next() >>> 0) / 0x100000000) / 2097152; while (0 === a) return a
            }, g.int32 = c.next, g.quick = g, f && (f.x && e(f, c), g.state = function() {
                return e(c, {})
            }), g
        }
        b && b.exports ? b.exports = f : c && c.amd ? c(function() {
            return f
        }) : this.xorshift7 = f
    }(a.e, b, "function" == typeof define && define)
}, 687405, (a, b, c) => {
    ! function(a, b, c) {
        function d(a) {
            var b = this,
                c = "";
            b.next = function() {
                var a = b.x ^ b.x >>> 2;
                return b.x = b.y, b.y = b.z, b.z = b.w, b.w = b.v, (b.d = b.d + 362437 | 0) + (b.v = b.v ^ b.v << 4 ^ (a ^ a << 1)) | 0
            }, b.x = 0, b.y = 0, b.z = 0, b.w = 0, b.v = 0, a === (0 | a) ? b.x = a : c += a;
            for (var d = 0; d < c.length + 64; d++) b.x ^= c.charCodeAt(d), d == c.length && (b.d = b.x << 10 ^ b.x >>> 4), b.next()
        }

        function e(a, b) {
            return b.x = a.x, b.y = a.y, b.z = a.z, b.w = a.w, b.v = a.v, b.d = a.d, b
        }

        function f(a, b) {
            var c = new d(a),
                f = b && b.state,
                g = function() {
                    return (c.next() >>> 0) / 0x100000000
                };
            return g.double = function() {
                do var a = ((c.next() >>> 11) + (c.next() >>> 0) / 0x100000000) / 2097152; while (0 === a) return a
            }, g.int32 = c.next, g.quick = g, f && ("object" == typeof f && e(f, c), g.state = function() {
                return e(c, {})
            }), g
        }
        b && b.exports ? b.exports = f : c && c.amd ? c(function() {
            return f
        }) : this.xorwow = f
    }(a.e, b, "function" == typeof define && define)
}, 604323, (a, b, c) => {
    ! function(c, d, e) {
        var f, g = "random",
            h = e.pow(256, 6),
            i = e.pow(2, 52),
            j = 2 * i;

        function k(a, b, k) {
            var p = [],
                q = n(function a(b, c) {
                    var d, e = [],
                        f = typeof b;
                    if (c && "object" == f)
                        for (d in b) try {
                            e.push(a(b[d], c - 1))
                        } catch (a) {}
                    return e.length ? e : "string" == f ? b : b + "\0"
                }((b = !0 == b ? {
                    entropy: !0
                } : b || {}).entropy ? [a, o(d)] : null == a ? function() {
                    try {
                        var a;
                        return f && (a = f.randomBytes) ? a = a(256) : (a = new Uint8Array(256), (c.crypto || c.msCrypto).getRandomValues(a)), o(a)
                    } catch (a) {
                        var b = c.navigator,
                            e = b && b.plugins;
                        return [+new Date, c, e, c.screen, o(d)]
                    }
                }() : a, 3), p),
                r = new l(p),
                s = function() {
                    for (var a = r.g(6), b = h, c = 0; a < i;) a = (a + c) * 256, b *= 256, c = r.g(1);
                    for (; a >= j;) a /= 2, b /= 2, c >>>= 1;
                    return (a + c) / b
                };
            return s.int32 = function() {
                return 0 | r.g(4)
            }, s.quick = function() {
                return r.g(4) / 0x100000000
            }, s.double = s, n(o(r.S), d), (b.pass || k || function(a, b, c, d) {
                return (d && (d.S && m(d, r), a.state = function() {
                    return m(r, {})
                }), c) ? (e[g] = a, b) : a
            })(s, q, "global" in b ? b.global : this == e, b.state)
        }

        function l(a) {
            var b, c = a.length,
                d = this,
                e = 0,
                f = d.i = d.j = 0,
                g = d.S = [];
            for (c || (a = [c++]); e < 256;) g[e] = e++;
            for (e = 0; e < 256; e++) g[e] = g[f = 255 & f + a[e % c] + (b = g[e])], g[f] = b;
            (d.g = function(a) {
                for (var b, c = 0, e = d.i, f = d.j, g = d.S; a--;) b = g[e = 255 & e + 1], c = 256 * c + g[255 & (g[e] = g[f = 255 & f + b]) + (g[f] = b)];
                return d.i = e, d.j = f, c
            })(256)
        }

        function m(a, b) {
            return b.i = a.i, b.j = a.j, b.S = a.S.slice(), b
        }

        function n(a, b) {
            for (var c, d = a + "", e = 0; e < d.length;) b[255 & e] = 255 & (c ^= 19 * b[255 & e]) + d.charCodeAt(e++);
            return o(b)
        }

        function o(a) {
            return String.fromCharCode.apply(0, a)
        }
        if (n(e.random(), d), b.exports) {
            b.exports = k;
            try {
                f = {}
            } catch (a) {}
        } else if ("function" == typeof define && define.amd) a.r, void 0 !== k && a.v(k);
        else e["seed" + g] = k
    }("u" > typeof self ? self : a.e, [], Math)
}]);

//# debugId=d8e09609-ab58-605f-cd77-d8c4f1486d43
//# sourceMappingURL=3-c4o1nb7gjgs.js.map