;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "707754d4-0cbc-ccc0-a77f-bd795eaa87aa")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 678863, 434925, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(179183),
            g = a.i(433659);
        a.i(357159);
        var h = a.i(365434),
            i = a.i(266062),
            j = a.i(785517),
            k = a.i(927828),
            l = a.i(677484),
            m = a.i(422166),
            n = a.i(268953),
            o = a.i(908257);
        a.i(59129);
        var p = (0, i.c)((0, j.jsx)("path", {
            d: "M6 10c-1.1 0-2 .9-2 2s.9 2 2 2 2-.9 2-2-.9-2-2-2zm12 0c-1.1 0-2 .9-2 2s.9 2 2 2 2-.9 2-2-.9-2-2-2zm-6 0c-1.1 0-2 .9-2 2s.9 2 2 2 2-.9 2-2-.9-2-2-2z"
        }), "MoreHoriz");
        let q = ["slots", "slotProps"],
            r = (0, h.s)(k.B, {
                name: "MuiBreadcrumbCollapsed"
            })(a => {
                let {
                    theme: b
                } = a;
                return (0, f._)({
                    display: "flex",
                    marginLeft: "calc(".concat(b.spacing(1), " * 0.5)"),
                    marginRight: "calc(".concat(b.spacing(1), " * 0.5)")
                }, "light" === b.palette.mode ? {
                    backgroundColor: b.palette.grey[100],
                    color: b.palette.grey[700]
                } : {
                    backgroundColor: b.palette.grey[700],
                    color: b.palette.grey[100]
                }, {
                    borderRadius: 2,
                    "&:hover, &:focus": (0, f._)({}, "light" === b.palette.mode ? {
                        backgroundColor: b.palette.grey[200]
                    } : {
                        backgroundColor: b.palette.grey[600]
                    }),
                    "&:active": (0, f._)({
                        boxShadow: b.shadows[0]
                    }, "light" === b.palette.mode ? {
                        backgroundColor: (0, g.n)(b.palette.grey[200], .12)
                    } : {
                        backgroundColor: (0, g.n)(b.palette.grey[600], .12)
                    })
                })
            }),
            s = (0, h.s)(p)({
                width: 24,
                height: 16
            });

        function t(a) {
            let {
                slots: b = {},
                slotProps: c = {}
            } = a, d = (0, g._)(a, q);
            return (0, j.jsx)("li", {
                children: (0, j.jsx)(r, (0, f._)({
                    focusRipple: !0
                }, d, {
                    ownerState: a,
                    children: (0, j.jsx)(s, (0, f._)({
                        as: b.CollapsedIcon,
                        ownerState: a
                    }, c.collapsedIcon))
                }))
            })
        }

        function u(a) {
            return (0, g.g)("MuiBreadcrumbs", a)
        }
        var v = (0, l.g)("MuiBreadcrumbs", ["root", "ol", "li", "separator"]);
        let w = ["children", "className", "component", "slots", "slotProps", "expandText", "itemsAfterCollapse", "itemsBeforeCollapse", "maxItems", "separator"],
            x = (0, h.s)(m.T, {
                name: "MuiBreadcrumbs",
                slot: "Root",
                overridesResolver: (a, b) => [{
                    ["& .".concat(v.li)]: b.li
                }, b.root]
            })({}),
            y = (0, h.s)("ol", {
                name: "MuiBreadcrumbs",
                slot: "Ol",
                overridesResolver: (a, b) => b.ol
            })({
                display: "flex",
                flexWrap: "wrap",
                alignItems: "center",
                padding: 0,
                margin: 0,
                listStyle: "none"
            }),
            z = (0, h.s)("li", {
                name: "MuiBreadcrumbs",
                slot: "Separator",
                overridesResolver: (a, b) => b.separator
            })({
                display: "flex",
                userSelect: "none",
                marginLeft: 8,
                marginRight: 8
            }),
            A = c.forwardRef(function(a, b) {
                var d, e;
                let i = (0, n.u)({
                        props: a,
                        name: "MuiBreadcrumbs"
                    }),
                    {
                        children: k,
                        className: l,
                        component: m = "nav",
                        slots: p = {},
                        slotProps: q = {},
                        expandText: r = "Show path",
                        itemsAfterCollapse: s = 1,
                        itemsBeforeCollapse: v = 1,
                        maxItems: A = 8,
                        separator: B = "/"
                    } = i,
                    C = (0, g._)(i, w),
                    [D, E] = c.useState(!1),
                    F = (0, f._)({}, i, {
                        component: m,
                        expanded: D,
                        expandText: r,
                        itemsAfterCollapse: s,
                        itemsBeforeCollapse: v,
                        maxItems: A,
                        separator: B
                    }),
                    G = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, h.a)({
                            root: ["root"],
                            li: ["li"],
                            ol: ["ol"],
                            separator: ["separator"]
                        }, u, b)
                    })(F),
                    H = (0, o.u)({
                        elementType: p.CollapsedIcon,
                        externalSlotProps: q.collapsedIcon,
                        ownerState: F
                    }),
                    I = c.useRef(null),
                    J = c.Children.toArray(k).filter(a => c.isValidElement(a)).map((a, b) => (0, j.jsx)("li", {
                        className: G.li,
                        children: a
                    }, "child-".concat(b)));
                return (0, j.jsx)(x, (0, f._)({
                    ref: b,
                    component: m,
                    color: "text.secondary",
                    className: (0, h.c)(G.root, l),
                    ownerState: F
                }, C, {
                    children: (0, j.jsx)(y, {
                        className: G.ol,
                        ref: I,
                        ownerState: F,
                        children: (d = D || A && J.length <= A || v + s >= J.length ? J : [...J.slice(0, v), (0, j.jsx)(t, {
                            "aria-label": r,
                            slots: {
                                CollapsedIcon: p.CollapsedIcon
                            },
                            slotProps: {
                                collapsedIcon: H
                            },
                            onClick: () => {
                                E(!0);
                                let a = I.current.querySelector("a[href],button,[tabindex]");
                                a && a.focus()
                            }
                        }, "ellipsis"), ...J.slice(J.length - s, J.length)], e = G.separator, d.reduce((a, b, c) => (c < d.length - 1 ? a = a.concat(b, (0, j.jsx)(z, {
                            "aria-hidden": !0,
                            className: e,
                            ownerState: F,
                            children: B
                        }, "separator-".concat(c))) : a.push(b), a), []))
                    })
                }))
            });
        var B = (0, d.f)({
                name: "Breadcrumbs"
            })(function(a) {
                return {
                    root: (0, b._)((0, b._)({}, a.typography.body1), {
                        color: a.palette.content.muted
                    })
                }
            }),
            C = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.className,
                    h = (0, b.a)(a, ["classes", "className"]),
                    i = B(void 0, {
                        props: {
                            classes: (0, e.f)(f, g)
                        }
                    });
                return c.default.createElement(A, (0, b._)({
                    classes: i.classes
                }, h, {
                    ref: d
                }))
            });
        a.s(["f", 0, C], 678863);
        var D = a.i(97782),
            E = a.i(475360),
            F = a.i(759283),
            G = a.i(767112),
            H = a.i(726474),
            I = a.i(86027),
            J = a.i(128106);
        let K = (a, b) => a.args && a.args.value ? b(a.key, {
                [a.args.param]: b(a.args.value)
            }) : b(a.key),
            L = a => {
                var b;
                let c = parseInt(null != (b = a.developerItemId) ? b : "", 10);
                return Number.isNaN(c) ? H.dashboard.configureCreatorStoreItemBasePath : H.dashboard.getConfigureCreatorStoreItemUrl(c)
            },
            M = {
                analytics: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Analytics"
                        }, b)
                    },
                    breadcrumbType: J.f.Catalog
                },
                observability: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Observability"
                        }, b) || "Observability"
                    },
                    breadcrumbType: J.f.Observability
                },
                creations: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Creations"
                        }, b)
                    },
                    breadcrumbType: J.f.Creations,
                    getLinkPath: a => (null == a ? void 0 : a.groupId) ? "/dashboard/creations?groupId=".concat(null == a ? void 0 : a.groupId) : "/dashboard/creations"
                },
                experiences: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Games"
                        }, b)
                    },
                    breadcrumbType: J.f.Games,
                    withId: !0,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/overview")
                },
                collaborators: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Tab.Collaborators"
                        }, b)
                    },
                    breadcrumbType: J.f.Collaborators,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/collaborators")
                },
                badges: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Badges"
                        }, b)
                    },
                    breadcrumbType: J.f.Badge,
                    parentItemTypeName: "associated-items",
                    withId: !0,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/badges/").concat(a.badgeId, "/overview")
                },
                "referral-reward-details": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ReferralRewards"
                        }, b)
                    },
                    breadcrumbType: J.f.ReferralRewards,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/referral-reward-details"),
                    parentItemTypeName: "referral-reward-details",
                    withId: !0
                },
                bundle: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Creations"
                        }, b)
                    },
                    breadcrumbType: J.f.Bundle,
                    getLinkPath: a => "/dashboard/creations/bundle/".concat(a.bundleId, "/configure"),
                    withId: !0
                },
                "experience-subscriptions": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Subscriptions"
                        }, b)
                    },
                    breadcrumbType: J.f.ExperienceSubscription,
                    parentItemTypeName: "associated-items",
                    withId: !0
                },
                "associated-items": {
                    displayName: a => {
                        let {
                            translate: b,
                            itemType: c
                        } = a;
                        return c ? K({
                            key: F.w[c]
                        }, b) : K({
                            key: "Heading.AssociatedItems"
                        }, b)
                    },
                    breadcrumbType: J.f.AssociatedItems,
                    getLinkPath: a => (null == a ? void 0 : a.associatedItemType) === E.f.DeveloperProduct ? "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/developer-products") : (null == a ? void 0 : a.associatedItemType) === E.f.ExperienceSubscription ? "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/subscriptions") : (null == a ? void 0 : a.associatedItemType) === E.f.GamePass ? "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/passes") : (null == a ? void 0 : a.associatedItemType) ? "/dashboard/creations/experiences/".concat(a.baseId, "/associated-items?activeTab=").concat(a.associatedItemType) : "/dashboard/creations/experiences/".concat(a.baseId, "/associated-items")
                },
                catalog: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Creations"
                        }, b)
                    },
                    breadcrumbType: J.f.Catalog,
                    getLinkPath: a => "/dashboard/creations/catalog/".concat(a.assetId, "/configure"),
                    withId: !0
                },
                store: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Creations"
                        }, b)
                    },
                    breadcrumbType: J.f.CreatorStore,
                    getLinkPath: L,
                    withId: !0
                },
                "version-history": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.VersionHistory"
                        }, b)
                    },
                    breadcrumbType: J.f.CreatorStore,
                    getLinkPath: L,
                    withId: !1
                },
                dependencies: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Dependencies"
                        }, b)
                    },
                    breadcrumbType: J.f.CreatorStore,
                    getLinkPath: L,
                    withId: !1
                },
                localization: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Localization"
                        }, b)
                    },
                    breadcrumbType: J.f.Localization,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/localization")
                },
                "activity-history": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ActivityFeed"
                        }, b)
                    },
                    breadcrumbType: J.f.ActivityHistory,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/activity-history")
                },
                activityFeed: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ActivityFeed"
                        }, b)
                    },
                    breadcrumbType: J.f.ActivityHistory,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/activity-history")
                },
                notifications: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Notifications"
                        }, b)
                    },
                    breadcrumbType: J.f.Notifications,
                    getLinkPath: a => a.baseId ? "/dashboard/creations/experiences/".concat(a.baseId, "/notifications") : "/settings/notifications"
                },
                update: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Notifications.UpdateContent"
                        }, b)
                    },
                    breadcrumbType: J.f.Notifications
                },
                "social-links": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.SocialLinks"
                        }, b)
                    },
                    breadcrumbType: J.f.SocialLinks,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/social-links")
                },
                updates: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Updates"
                        }, b)
                    },
                    breadcrumbType: J.f.Updates,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/updates")
                },
                translation: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Translation"
                        }, b)
                    },
                    breadcrumbType: J.f.Translation,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/associated-items")
                },
                overview: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Overview"
                        }, b)
                    },
                    breadcrumbType: J.f.Overview
                },
                passes: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.GamePass"
                        }, b)
                    },
                    breadcrumbType: J.f.GamePass,
                    parentItemTypeName: "associated-items",
                    withId: !0
                },
                "developer-products": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.DeveloperProduct"
                        }, b)
                    },
                    breadcrumbType: J.f.DeveloperProduct,
                    withId: !0,
                    parentItemTypeName: "associated-items"
                },
                "external-purchase-settings": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ExternalPurchaseSettings"
                        }, b)
                    },
                    breadcrumbType: J.f.ExternalPurchaseSettings
                },
                "avatar-items": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Label.ThirdPartyAvatarItemCommissions"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMonetization
                },
                "avatar-creation-tokens": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AvatarCreationTokens"
                        }, b)
                    },
                    getLinkPath: a => G.f.dashboard.getMonetizationAvatarCreationTokensUrl(Number(a.baseId)),
                    breadcrumbType: J.f.AnalyticsMonetization
                },
                subscriptions: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Label.Subscriptions"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMonetization
                },
                commerce: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Commerce"
                        }, b)
                    },
                    getLinkPath: a => G.f.dashboard.getMonetizationCommerceUrl(Number(a.baseId)),
                    breadcrumbType: J.f.Commerce
                },
                "create-products": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CreateProduct"
                        }, b)
                    },
                    getLinkPath: a => G.f.dashboard.getMonetizationCommerceCreateProductUrl(Number(a.baseId)),
                    breadcrumbType: J.f.CreateProducts
                },
                eligibility: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Eligibility"
                        }, b)
                    },
                    getLinkPath: () => "/settings/eligibility",
                    breadcrumbType: J.f.Eligibility
                },
                "priced-assets": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PricedAssets"
                        }, b)
                    },
                    breadcrumbType: J.f.PricedAssets
                },
                "agentic-access": {
                    displayName: () => "",
                    breadcrumbType: J.f.AgenticAccess
                },
                "audio-distribution": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AudioDistribution"
                        }, b)
                    },
                    breadcrumbType: J.f.AudioDistribution
                },
                "paid-access": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PaidAccess"
                        }, b)
                    },
                    breadcrumbType: J.f.PaidAccess
                },
                "extended-services": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ExtendedServices"
                        }, b)
                    },
                    breadcrumbType: J.f.ExtendedServices
                },
                "public-publish": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PublicPublish"
                        }, b)
                    },
                    breadcrumbType: J.f.PublicPublish
                },
                "publishing-permissions": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PublishingPermissions"
                        }, b)
                    },
                    breadcrumbType: J.f.PublishingPermissions
                },
                "us-o18-devex-rate": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.DevExO18UsSettingsNav"
                        }, b)
                    },
                    breadcrumbType: J.f.UsO18DevexRate
                },
                "contribution-report": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ContributionReports"
                        }, b)
                    },
                    breadcrumbType: J.f.ContributionReport
                },
                acquisition: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Acquisition"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsAcquisition
                },
                engagement: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Engagement"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsEngagement
                },
                retention: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Retention"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsRetention
                },
                monetization: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Monetization"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMonetization,
                    getLinkPath: a => G.f.dashboard.getMonetizationOverviewUrl(Number(a.baseId))
                },
                performance: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Xe.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsPerformance
                },
                crashes: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.aQ.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsCrashes
                },
                audience: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.gX.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsAudience
                },
                economy: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.vH.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsEconomy
                },
                funnels: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Ya.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsFunnels
                },
                journeys: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.rS.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsJourneys,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/analytics/journeys")
                },
                view: {
                    displayName: () => "",
                    withId: !0,
                    breadcrumbType: J.f.AnalyticsJourneyDetail
                },
                edit: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Action.Edit"
                        }, b)
                    },
                    breadcrumbType: J.f.Create
                },
                preview: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Action.CustomDashboards.Preview"
                        }, b)
                    },
                    breadcrumbType: J.f.Create
                },
                errors: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Pu.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsErrorReport
                },
                "memory-stores": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Bt.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMemoryStores
                },
                "queue-service": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.IQ.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsQueueService
                },
                "data-stores": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.jc.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsDataStores
                },
                leaderboard: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Leaderboard"
                        }, b)
                    },
                    breadcrumbType: J.f.Leaderboard
                },
                "http-service": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.jY.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsHttpServicce
                },
                "messaging-service": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Vs.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMessagingService
                },
                "speech-to-text": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.k7.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsSpeechToText
                },
                "text-to-speech": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Cu.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsTextToSpeech
                },
                "video-service": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.D2.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsVideoService
                },
                "badge-service": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.md.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsBadgeService
                },
                "generative-ai": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.p_.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsGenerativeAI
                },
                custom: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Np.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticCustomEvents
                },
                explore: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.Iv.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsExploreMode
                },
                dashboards: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.dX.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsCustomDashboards,
                    parentItemTypeName: "dashboards",
                    withId: !0,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/analytics/dashboards")
                },
                "managed-pricing": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ManagedPricing"
                        }, b)
                    },
                    breadcrumbType: J.f.ManagedPricing,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/managed-pricing")
                },
                shop: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PersonalizedShop"
                        }, b)
                    },
                    breadcrumbType: J.f.PersonalizedShop,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/shop")
                },
                "developer-product-purchases-blocked": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.DeveloperProductPurchasesBlocked"
                        }, b)
                    },
                    breadcrumbType: J.f.DeveloperProductPurchasesBlocked,
                    getLinkPath: a => H.dashboard.getDeveloperProductPurchasesBlockedUrl(Number(a.baseId))
                },
                "hard-coded-prices": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.HardCodedPrices"
                        }, b)
                    },
                    breadcrumbType: J.f.HardCodedPrices,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/hard-coded-prices")
                },
                "price-optimization": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PriceOptimization"
                        }, b)
                    },
                    breadcrumbType: J.f.PriceOptimization,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/price-optimization")
                },
                "price-check": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.DynamicPriceCheck"
                        }, b)
                    },
                    breadcrumbType: J.f.PriceCheck
                },
                "immersive-ads": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Ads"
                        }, b)
                    },
                    breadcrumbType: J.f.ImmersiveAds,
                    getLinkPath: a => G.f.dashboard.getMonetizationImmersiveAdsUrl(Number(a.baseId))
                },
                "create-placement": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AdsCreatePlacement"
                        }, b)
                    },
                    breadcrumbType: J.f.ImmersiveAdsCreatePlacement
                },
                "creator-rewards": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CreatorRewards"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMonetization,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/creator-rewards")
                },
                "roblox-plus": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.RobloxPlusDeveloperProgram"
                        }, b)
                    },
                    breadcrumbType: J.f.AnalyticsMonetization,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/monetization/roblox-plus")
                },
                "experience-questionnaire": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ContentRating"
                        }, b)
                    },
                    breadcrumbType: J.f.Questionnaire
                },
                guidelines: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Guidelines"
                        }, b)
                    },
                    breadcrumbType: J.f.Questionnaire
                },
                configure: {
                    displayName: a => {
                        let {
                            translate: b,
                            itemType: c
                        } = a;
                        return c === E.f.CatalogAsset || c === E.f.LibraryAsset || c === E.f.Bundle || c === E.f.Event || c === E.f.AvatarCreationToken || c === E.f.Environment || c === E.f.Look ? K({
                            key: "Heading.Configure"
                        }, b) : c === E.f.Game ? K({
                            key: "Heading.ContentSettings"
                        }, b) : c === E.f.ExperienceSubscription ? K({
                            key: "Heading.UpdateSubscription"
                        }, b) : c === E.f.Alert ? K({
                            key: "Heading.ConfigureAlert"
                        }, b) : K({
                            key: "Heading.BasicSettings"
                        }, b)
                    },
                    breadcrumbType: J.f.Configure
                },
                "communication-settings": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CommunicationSettings"
                        }, b)
                    },
                    breadcrumbType: J.f.CommunicationSettings,
                    getLinkPath: a => "/creations/experiences/".concat(a.baseId, "/communication-settings")
                },
                sales: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Sales"
                        }, b)
                    },
                    breadcrumbType: J.f.Sales
                },
                promotions: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Promotions"
                        }, b)
                    },
                    breadcrumbType: J.f.Promotions
                },
                create: {
                    displayName: a => {
                        let {
                            translate: b,
                            itemType: c
                        } = a;
                        return c ? K({
                            key: "Heading.Create",
                            args: {
                                param: "itemType",
                                value: F.x[c]
                            }
                        }, b) : K({
                            key: "Heading.Create"
                        }, b)
                    },
                    breadcrumbType: J.f.Create
                },
                places: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Places"
                        }, b)
                    },
                    breadcrumbType: J.f.Places,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/places"),
                    parentItemTypeName: "places",
                    withId: !0
                },
                environments: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Environments"
                        }, b)
                    },
                    breadcrumbType: J.f.Environments,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/environments"),
                    parentItemTypeName: "environments",
                    withId: !0
                },
                new_environment: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Action.CreateEnvironment"
                        }, b)
                    },
                    breadcrumbType: J.f.Environments,
                    parentItemTypeName: "environments"
                },
                manage: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Manage"
                        }, b)
                    },
                    breadcrumbType: J.f.Manage
                },
                icon: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Icon"
                        }, b)
                    },
                    breadcrumbType: J.f.Icon
                },
                events: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Events"
                        }, b)
                    },
                    breadcrumbType: J.f.Event,
                    withId: !0,
                    parentItemTypeName: "events",
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/events")
                },
                "select-eligibility": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Title.SelectEligibility"
                        }, b)
                    },
                    breadcrumbType: J.f.SelectEligibility
                },
                thumbnails: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PlaceThumbnails"
                        }, b)
                    },
                    breadcrumbType: J.f.Thumbnails
                },
                videos: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PlaceVideos"
                        }, b)
                    },
                    breadcrumbType: J.f.Videos
                },
                access: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AccessSettings"
                        }, b)
                    },
                    breadcrumbType: J.f.Access
                },
                secrets: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Secrets"
                        }, b)
                    },
                    breadcrumbType: J.f.Secrets
                },
                matchmaking: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CustomMatchmaking"
                        }, b)
                    },
                    breadcrumbType: J.f.CustomMatchmaking,
                    getLinkPath: a => H.dashboard.getCustomMatchmakingDashboardUrl(Number(a.baseId))
                },
                "server-management": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ServerManagement"
                        }, b)
                    },
                    breadcrumbType: J.f.ServerManagement,
                    getLinkPath: a => {
                        var b;
                        return H.dashboard.getServerManagementUrl(Number(a.baseId), (0, I.Y)(null != (b = a.pathname) ? b : ""))
                    }
                },
                "client-sessions": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ClientSessions"
                        }, b)
                    },
                    breadcrumbType: J.f.ClientSessions,
                    getLinkPath: a => H.dashboard.getClientSessionsUrl(Number(a.baseId))
                },
                "[sessionId]": {
                    displayName: () => "",
                    breadcrumbType: J.f.ClientSession,
                    withId: !0
                },
                "compute-functions": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ComputeFunctions"
                        }, b) || "Compute Functions"
                    },
                    breadcrumbType: J.f.ComputeFunctions,
                    getLinkPath: a => H.dashboard.getComputeFunctionsUrl(Number(a.baseId))
                },
                "create-compute-function": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CreateComputeFunction"
                        }, b) || "Create Compute Function"
                    },
                    breadcrumbType: J.f.CreateComputeFunction
                },
                "[assetId]": {
                    displayName: () => "",
                    breadcrumbType: J.f.ComputeFunction,
                    withId: !0,
                    getLinkPath: a => {
                        let b = Number(a.computeFunctionAssetId);
                        return H.dashboard.getComputeFunctionsUrl(Number(a.baseId), Number.isInteger(b) ? b : void 0)
                    }
                },
                invocations: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ComputeFunctionInvocations"
                        }, b) || "Invocations"
                    },
                    breadcrumbType: J.f.ComputeFunctionInvocations,
                    getLinkPath: a => H.dashboard.getComputeFunctionInvocationsUrl(Number(a.baseId), Number(a.computeFunctionAssetId))
                },
                "[jobId]": {
                    displayName: () => "",
                    breadcrumbType: J.f.ComputeFunctionInvocation,
                    withId: !0
                },
                "data-captures": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.DataCaptures"
                        }, b)
                    },
                    breadcrumbType: J.f.DataCaptures,
                    getLinkPath: a => H.dashboard.getObservabilityDataCapturesUrl(Number(a.baseId)),
                    parentItemTypeName: "data-captures",
                    withId: !0
                },
                "create-configuration": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CreateConfiguration"
                        }, b)
                    },
                    breadcrumbType: J.f.CreateMatchmakingConfiguration
                },
                "edit-configuration": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.EditConfiguration"
                        }, b)
                    },
                    breadcrumbType: J.f.EditMatchmakingConfiguration
                },
                "create-attribute": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.CreateAttribute"
                        }, b)
                    },
                    breadcrumbType: J.f.CreateMatchmakingAttribute,
                    getLinkPath: a => H.dashboard.getCustomMatchmakingAttributeCreationUrl(Number(a.baseId))
                },
                "edit-player-attribute": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.EditPlayerAttribute"
                        }, b)
                    },
                    breadcrumbType: J.f.EditMatchmakingPlayerAttribute
                },
                "edit-server-attribute": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.EditServerAttribute"
                        }, b)
                    },
                    breadcrumbType: J.f.EditMatchmakingServerAttribute
                },
                settings: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Settings"
                        }, b)
                    },
                    breadcrumbType: J.f.Settings
                },
                permissions: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Permissions"
                        }, b)
                    },
                    breadcrumbType: J.f.Permissions
                },
                webhooks: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Webhooks"
                        }, b)
                    },
                    breadcrumbType: J.f.Webhooks
                },
                "data-collection": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.DataSharing"
                        }, b)
                    },
                    breadcrumbType: J.f.DataSharing
                },
                "[notificationCategory]": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Notifications"
                        }, b)
                    },
                    withId: !0,
                    breadcrumbType: J.f.Category
                },
                preferences: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Preferences"
                        }, b)
                    },
                    breadcrumbType: J.f.Preferences
                },
                advanced: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Header.Title"
                        }, b)
                    },
                    breadcrumbType: J.f.Advanced
                },
                bans: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Moderation"
                        }, b)
                    },
                    breadcrumbType: J.f.Bans,
                    getLinkPath: a => G.f.dashboard.getUserBansUrl(Number(a.baseId))
                },
                "anti-cheat": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AntiCheat"
                        }, b)
                    },
                    breadcrumbType: J.f.AntiCheat,
                    getLinkPath: a => G.f.dashboard.getAntiCheatUrl(Number(a.baseId))
                },
                "issues-and-appeals": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.IssuesAndAppeals"
                        }, b)
                    },
                    breadcrumbType: J.f.IssuesAndAppeals,
                    getLinkPath: a => G.f.dashboard.getIssuesAndAppealsUrl(Number(a.baseId))
                },
                "[violationId]": {
                    displayName: () => "",
                    breadcrumbType: J.f.GameViolation,
                    withId: !0
                },
                add: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AddUsersToBan"
                        }, b)
                    },
                    breadcrumbType: J.f.Add
                },
                reorder: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Reorder"
                        }, b)
                    },
                    breadcrumbType: J.f.Reorder
                },
                feedback: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Feedback"
                        }, b)
                    },
                    breadcrumbType: J.f.Feedback
                },
                "api-settings": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.APISettings"
                        }, b)
                    },
                    breadcrumbType: J.f.ApiSettings
                },
                configs: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Configs"
                        }, b)
                    },
                    breadcrumbType: J.f.Configs,
                    getLinkPath: a => G.f.dashboard.getAnalyticsConfigsUrl(Number(a.baseId))
                },
                experiments: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Experiments"
                        }, b)
                    },
                    breadcrumbType: J.f.Experiments,
                    getLinkPath: a => G.f.dashboard.getExperimentsUrl(Number(a.baseId))
                },
                "experiment-create": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ExperimentCreate"
                        }, b)
                    },
                    breadcrumbType: J.f.ExperimentCreate
                },
                "experiment-details": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ExperimentDetails"
                        }, b)
                    },
                    breadcrumbType: J.f.ExperimentDetails,
                    withId: !0
                },
                alerts: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Alerts"
                        }, b)
                    },
                    breadcrumbType: J.f.Alerts,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/alerts"),
                    parentItemTypeName: "alerts",
                    withId: !0
                },
                history: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ConfigsHistory"
                        }, b)
                    },
                    breadcrumbType: J.f.ConfigsHistory
                },
                "config-create": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ConfigCreate"
                        }, b)
                    },
                    breadcrumbType: J.f.ConfigCreate
                },
                variants: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Variants"
                        }, b)
                    },
                    getLinkPath: a => "/dashboard/creations/catalog/".concat(a.assetId, "/variants"),
                    breadcrumbType: J.f.Catalog
                },
                look: {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.Creations"
                        }, b)
                    },
                    breadcrumbType: J.f.Look,
                    getLinkPath: a => "/dashboard/creations/look/".concat(a.lookId, "/configure"),
                    withId: !0
                },
                "audience-reach": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AudienceReach"
                        }, b)
                    },
                    breadcrumbType: J.f.AudienceReach,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/audience-reach")
                },
                "game-details": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.GameDetails"
                        }, b)
                    },
                    breadcrumbType: J.f.GameDetails
                },
                "content-rating": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ContentRating"
                        }, b)
                    },
                    breadcrumbType: J.f.ContentRating
                },
                "advanced-settings": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AdvancedSettings"
                        }, b)
                    },
                    breadcrumbType: J.f.AdvancedSettings
                },
                "game-join": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.AdvancedSettings"
                        }, b)
                    },
                    breadcrumbType: J.f.GameJoin
                },
                "manage-audience": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.ManageAudience"
                        }, b)
                    },
                    breadcrumbType: J.f.Publishing
                },
                "player-support": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: "Heading.PlayerSupport"
                        }, b)
                    },
                    breadcrumbType: J.f.PlayerSupport,
                    getLinkPath: a => "/dashboard/creations/experiences/".concat(a.baseId, "/player-support")
                },
                "[ticketId]": {
                    displayName: () => "",
                    breadcrumbType: J.f.PlayerSupportTicket
                },
                "recommendation-service": {
                    displayName: a => {
                        let {
                            translate: b
                        } = a;
                        return K({
                            key: D.pj.title.key
                        }, b)
                    },
                    breadcrumbType: J.f.RecommendationService
                }
            };
        a.s(["f", 0, M], 434925)
    }, 177608, 966501, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(37819),
            e = a.i(602635),
            f = a.i(79187),
            g = a.i(649499),
            h = a.i(637181),
            i = a.i(260241),
            j = a.i(887545),
            k = a.i(47277),
            l = a.i(870999),
            m = a.i(581577),
            n = a.i(894854),
            o = a.i(881670),
            p = a.i(174528),
            q = a.i(220100),
            r = a.i(128252),
            s = a.i(678863),
            t = a.i(446475),
            u = a.i(350898),
            v = a.i(114209),
            w = a.i(434925),
            x = a.i(128106),
            y = a.i(509049),
            z = a.i(634877);
        let A = (0, a.i(67243).f)()(a => ({
                linkStyle: {
                    fontWeight: a.typography.fontWeightRegular,
                    color: a.palette.content.muted
                },
                compactBreadCrumbLinkStyle: {
                    textDecoration: "none"
                },
                breadcrumb: {
                    [a.breakpoints.down("Medium")]: {
                        display: "none"
                    }
                },
                breadcrumbBottomSpace: {
                    marginBottom: 48
                },
                compactBreadCrumb: {
                    paddingLeft: 12,
                    paddingRight: 12,
                    paddingBottom: 24,
                    paddingTop: 12
                }
            })),
            B = (a, b) => b && a.replaceAll(/\[[^\]]*?\]/g, "") === (null == b ? void 0 : b.replaceAll(/\d+/g, "")) ? void 0 : b,
            C = (0, f.K)(a => {
                let {
                    inLayoutHeader: f = !1
                } = a, {
                    pathname: g,
                    query: h
                } = (0, r.useRouter)(), {
                    classes: {
                        linkStyle: i,
                        compactBreadCrumbLinkStyle: j,
                        breadcrumb: m,
                        breadcrumbBottomSpace: n,
                        compactBreadCrumb: o
                    }
                } = A(), {
                    insideTopNavigationDrawer: p
                } = (0, z.f)(), C = (0, u.f)(a => a.breakpoints.down("Medium")), {
                    gameDetails: D
                } = (0, v.i)(), E = (0, c.useMemo)(() => {
                    let a = g.includes("/analytics/dashboards/");
                    return g.split("/").filter(a => !!a).filter(b => "analytics" !== b || !a)
                }, [g]), {
                    itemNameMapping: F,
                    pathLinkParams: G,
                    displayNameParam: H
                } = (0, y.f)(), I = "string" == typeof h.dashboardId ? h.dashboardId : void 0, J = "string" == typeof h.id ? h.id : void 0, K = g.endsWith("/analytics/dashboards/[dashboardId]/edit") && J && I ? "/dashboard/creations/experiences/".concat(J, "/analytics/dashboards/").concat(I) : void 0, L = (0, c.useCallback)((a, c) => p ? c ? (0, b.jsx)(q.default, {
                    href: c,
                    passHref: !0,
                    legacyBehavior: !0,
                    children: (0, b.jsx)(t.f, {
                        underline: "always",
                        color: "inherit",
                        children: (0, b.jsx)(k.f, {
                            color: "primary",
                            variant: "largeLabel1",
                            children: a
                        })
                    })
                }, a) : (0, b.jsx)(k.f, {
                    color: "primary",
                    variant: "largeLabel1",
                    children: a
                }, a) : c ? (0, b.jsx)(q.default, {
                    href: c,
                    passHref: !0,
                    legacyBehavior: !0,
                    children: (0, b.jsx)(t.f, {
                        classes: {
                            root: i
                        },
                        children: a
                    })
                }, a) : (0, b.jsx)(k.f, {
                    color: "secondary",
                    children: a
                }, a), [p, i]), M = (0, c.useCallback)(a => {
                    var b, c;
                    let d = a.parentItemTypeName ? w.f[a.parentItemTypeName] : null,
                        e = F[a.breadcrumbType],
                        f = a.breadcrumbType === x.f.AnalyticsCustomDashboards && K ? K : void 0,
                        h = null != f ? f : null == (b = a.getLinkPath) ? void 0 : b.call(a, G),
                        i = void 0 !== f || null === d || a.breadcrumbType !== d.breadcrumbType;
                    return [d ? L(d.displayName(H), B(g, null == (c = d.getLinkPath) ? void 0 : c.call(d, G))) : null, e ? L(e, i ? B(g, h) : void 0) : null]
                }, [F, G, L, H, g, K]), N = (0, c.useMemo)(() => {
                    var a;
                    let b;
                    return a = w.f, b = [], E.filter(b => a[b]).forEach(c => {
                        let d = a[c],
                            e = d.displayName(H) || !d.withId && F[d.breadcrumbType];
                        if (e && b.push(e), d.withId) {
                            let a = F[d.breadcrumbType];
                            a && b.push(a)
                        }
                    }), b
                }, [E, H, F]), O = (0, c.useMemo)(() => (function(a) {
                    if (a.length < 2) return;
                    let b = a[a.length - 1],
                        c = a[a.length - 2];
                    if (b && c) return "".concat(c, " / ").concat(b)
                })(N), [N]), P = (0, c.useMemo)(() => {
                    var a, b;
                    return g.includes("/experiences/") ? {
                        description: null == D ? void 0 : D.name,
                        author: null == D || null == (a = D.creator) ? void 0 : a.name,
                        entityName: null == D ? void 0 : D.name,
                        entityId: null == D || null == (b = D.id) ? void 0 : b.toString(),
                        type: "experience"
                    } : {}
                }, [g, D]), {
                    breadcrumbsContents: Q,
                    breadcrumbNames: R
                } = (0, c.useMemo)(() => {
                    let a = a => {
                            let b = a.displayName(H),
                                c = F[a.breadcrumbType];
                            return a.withId ? null != c ? c : b : b || c || ""
                        },
                        c = E.map(a => ({
                            key: a,
                            breadcrumbDetails: w.f[a]
                        })).filter(a => a.breadcrumbDetails);
                    if (f && C) {
                        var d;
                        if (0 === c.length) return {
                            breadcrumbsContents: [],
                            breadcrumbNames: []
                        };
                        let {
                            key: e,
                            breadcrumbDetails: g
                        } = c[0], h = c.map(b => {
                            let {
                                breadcrumbDetails: c
                            } = b;
                            return a(c)
                        }), i = null == (d = g.getLinkPath) ? void 0 : d.call(g, G), l = (0, b.jsx)(k.f, {
                            color: "primary",
                            "aria-current": "page",
                            variant: C && f ? "h3" : void 0,
                            children: a(g)
                        }, e);
                        return i ? {
                            breadcrumbsContents: [(0, b.jsx)(q.default, {
                                href: i,
                                className: j,
                                children: l
                            }, e)],
                            breadcrumbNames: h
                        } : {
                            breadcrumbsContents: [l],
                            breadcrumbNames: h
                        }
                    }
                    let {
                        contents: e,
                        names: h
                    } = c.reduce((d, e, h) => {
                        var i, j;
                        let {
                            key: l,
                            breadcrumbDetails: m
                        } = e;
                        if (!m) return d;
                        if (h === c.length - 1) {
                            let c = a(m);
                            if (!c) return d;
                            let e = m.parentItemTypeName ? w.f[m.parentItemTypeName] : null,
                                h = F[m.breadcrumbType];
                            if (m.withId && m.breadcrumbType === x.f.AnalyticsCustomDashboards && null !== e && void 0 !== h) {
                                let a = e.displayName(H);
                                return {
                                    contents: [...d.contents, L(a, B(g, null == (j = e.getLinkPath) ? void 0 : j.call(e, G))), L(h, K)],
                                    names: [...d.names, a, h]
                                }
                            }
                            return {
                                contents: [...d.contents, (0, b.jsx)(k.f, {
                                    color: "primary",
                                    "aria-current": "page",
                                    variant: C && f ? "h3" : void 0,
                                    children: c
                                }, l)],
                                names: [...d.names, c]
                            }
                        }
                        if (m.withId) {
                            let a = m.parentItemTypeName ? w.f[m.parentItemTypeName] : null,
                                b = F[m.breadcrumbType];
                            return {
                                contents: d.contents.concat(M(m)),
                                names: [...d.names, ...a ? [a.displayName(H)] : [], ...b ? [b] : []]
                            }
                        }
                        let n = m.displayName(H);
                        return n ? {
                            contents: [...d.contents, L(n, null == (i = m.getLinkPath) ? void 0 : i.call(m, G))],
                            names: [...d.names, n]
                        } : d
                    }, {
                        contents: [],
                        names: []
                    });
                    return {
                        breadcrumbsContents: e,
                        breadcrumbNames: h
                    }
                }, [E, f, C, H, F, G, j, L, K, M, g]), S = (0, c.useMemo)(() => R[R.length - 1], [R]), T = (0, c.useMemo)(() => (0, d.A)(...R), [R]), U = O && (0, b.jsx)(d.i, {
                    title: S,
                    breadcrumb: T,
                    seoTitle: O,
                    ...P
                });
                return C ? (0, b.jsxs)(l.f, {
                    className: f ? void 0 : o,
                    children: [U, (0, b.jsx)(s.f, {
                        id: "navigation-breadcrumbs",
                        maxItems: 3,
                        "aria-label": "breadcrumb",
                        children: (f || Q.length > 1) && Q
                    })]
                }) : p ? (0, b.jsxs)(l.f, {
                    children: [U, (0, b.jsxs)(s.f, {
                        maxItems: 3,
                        "aria-label": "breadcrumb",
                        children: [(0, b.jsx)(k.f, {
                            color: "primary",
                            variant: "largeLabel1",
                            children: (0, b.jsx)(e.$, {})
                        }, "product-name"), Q.slice(0, -1)]
                    })]
                }) : (0, b.jsxs)(l.f, {
                    className: "".concat(m, " ").concat(Q.length > 1 && !f ? n : ""),
                    children: [U, (0, b.jsx)(s.f, {
                        id: "navigation-breadcrumbs",
                        maxItems: 8,
                        "aria-label": "breadcrumb",
                        children: Q.length > 1 && Q
                    }), " "]
                })
            }, [o.f.Creations, o.f.AudienceReach, o.f.Features, o.f.AssetTypes, o.f.SendrNotificationPreferences, o.f.Advanced, o.f.OpenCloud, o.f.Error, o.f.DataCollectionSettings, o.f.UnifiedNavigation, o.f.Payouts, o.f.Matchmaking, o.f.Environments, o.f.Navigation, o.f.MarketplaceOnboarding, o.f.PublicPublish, o.f.ExperienceAlerts, o.f.PlayerFeedback, o.f.DevEx, o.f.Publishing]),
            D = () => {
                let {
                    currentItemType: a,
                    isCurrentItemLoading: b,
                    currentItemGroupId: d,
                    hasCurrentItemLoadError: f
                } = (0, y.f)(), {
                    isLoading: g,
                    setWorkspaceByGroupId: h
                } = (0, e.y)();
                return (0, c.useEffect)(() => {
                    !a || b || f || g || h(null != d ? d : null)
                }, [d, a, f, b, g, h]), null
            },
            E = "applayout-scroll-container",
            F = (0, h.default)(() => Promise.resolve(p.default), {
                ssr: !1
            }),
            G = (0, f.K)(a => {
                var d;
                let {
                    title: g,
                    beta: h = !1,
                    secondaryRail: o,
                    pageBanner: p,
                    useBreadcrumbs: q = !1,
                    secondarySize: r = "small",
                    omitPageTitle: s = !1,
                    PageProvider: t = c.Fragment,
                    children: u
                } = a, {
                    open: v,
                    dialog: w
                } = (0, n.f)(), {
                    translate: x
                } = (0, f.A)(), y = (0, c.useCallback)(() => {
                    v({
                        task: m.e.Default
                    })
                }, [v]), z = c.default.isValidElement(g) && g.type === f.c, A = "string" == typeof g ? (0, b.jsx)("h1", {
                    className: "text-heading-large margin-none",
                    children: x(g)
                }) : z ? (0, b.jsx)("h1", {
                    className: "text-heading-large margin-none",
                    children: g
                }) : null != g ? g : null;
                return (0, b.jsxs)(e.p, {
                    children: [(0, b.jsx)(D, {}), w, (0, b.jsx)(e.p.Header, {
                        children: q ? (0, b.jsx)(C, {
                            inLayoutHeader: !0
                        }) : (0, b.jsxs)(l.f, {
                            container: !0,
                            alignItems: "center",
                            gap: "8px",
                            children: [A, h && (0, b.jsx)(k.f, {
                                children: (0, b.jsx)(j.f, {
                                    labelText: x("Label.Beta")
                                })
                            })]
                        })
                    }), (0, b.jsxs)(t, {
                        children: [(0, b.jsx)(e.p.Rail, {
                            openStudio: y,
                            secondarySize: r,
                            children: o
                        }), (0, b.jsx)(e.p.PageContent, {
                            id: E,
                            banner: p,
                            additionalLinks: (0, b.jsx)(F, {
                                inline: !0
                            }),
                            children: (0, b.jsxs)("div", {
                                className: "width-full height-full",
                                children: [q && (null != (d = !s && A) ? d : h) && (0, b.jsxs)("div", {
                                    className: "flex items-center gap-small padding-bottom-large",
                                    children: [!s && A, h && (0, b.jsx)(k.f, {
                                        children: (0, b.jsx)(j.f, {
                                            labelText: x("Label.Beta")
                                        })
                                    })]
                                }), u]
                            })
                        })]
                    }), (0, b.jsx)(i.n, {})]
                })
            }, [...e.d, o.f.RightsPortal, o.f.DeveloperProducts, o.f.Passes, o.f.Creations, o.f.PageTitles, o.f.Features, o.f.Privacy, o.f.Error, o.f.Analytics, o.f.TalentHubV2, o.f.Licenses, o.f.PlayerFeedback, o.f.RevenueShareAgreements, o.f.TaxDocumentation]);
        a.s(["U", 0, G, "X", 0, E], 966501), a.s(["f", 0, a => {
            let {
                product: h,
                children: i,
                beta: j,
                title: k,
                secondarySize: l = "large",
                secondaryRail: m,
                pageBanner: n,
                omitPageTitle: o,
                PageProvider: p,
                analyticsAssistantChatHref: q,
                analyticsAssistantChatUniverseId: r,
                ...s
            } = a, {
                noBreadCrumbs: t,
                leftNavigationContents: u
            } = s, {
                translate: v
            } = (0, f.A)(), w = "string" == typeof k ? v(k) : c.default.isValidElement(k) && k.type === f.c ? v(k.props.translationKey, k.props.args) : void 0;
            return (0, b.jsxs)(g.f, {
                children: [t && w && (0, b.jsx)(d.i, {
                    title: w
                }), (0, b.jsx)(e.G, {
                    currentProduct: null != h ? h : "CreatorDashboard",
                    drawerVariant: "belowAppBar",
                    analyticsAssistantChatHref: q,
                    analyticsAssistantChatUniverseId: r,
                    children: (0, b.jsx)(G, {
                        beta: j,
                        title: k,
                        secondaryRail: null != m ? m : u,
                        pageBanner: n,
                        useBreadcrumbs: !t,
                        secondarySize: l,
                        omitPageTitle: o,
                        PageProvider: p,
                        children: i
                    })
                })]
            })
        }], 177608)
    }, 634877, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            insideTopNavigationDrawer: !1
        });
        c.displayName = "TopNavigationSidebarDrawerContext", a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 634877)
    }]);
})()

//# debugId=707754d4-0cbc-ccc0-a77f-bd795eaa87aa
//# sourceMappingURL=3f0g5j64p5rl3.js.map