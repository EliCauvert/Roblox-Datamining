;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "2512180e-6474-379b-7a55-ccc84960f0a5")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 913893, 195520, a => {
    "use strict";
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

    function h(a, b) {
        return null == a ? a : {
            seconds: (0, c.u)(a, "Seconds") ? a.Seconds : void 0,
            nanos: (0, c.u)(a, "Nanos") ? a.Nanos : void 0
        }
    }

    function i(a) {
        var b;
        return null == (b = a) ? b : {
            type: (0, c.u)(b, "type") ? b.type : void 0,
            id: (0, c.u)(b, "id") ? b.id : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0
        }
    }

    function j(a) {
        var b, d, e;
        return null == (b = a) ? b : {
            assetId: (0, c.u)(b, "assetId") ? b.assetId : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0,
            status: (0, c.u)(b, "status") ? b.status : void 0,
            description: (0, c.u)(b, "description") ? b.description : void 0,
            creatorType: (0, c.u)(b, "creatorType") ? b.creatorType : void 0,
            creatorTargetId: (0, c.u)(b, "creatorTargetId") ? b.creatorTargetId : void 0,
            price: (0, c.u)(b, "price") ? b.price : void 0,
            priceConfiguration: (0, c.u)(b, "priceConfiguration") ? null == (d = b.priceConfiguration) ? d : {
                priceInRobux: (0, c.u)(d, "priceInRobux") ? d.priceInRobux : void 0,
                premiumDiscountPercentage: (0, c.u)(d, "premiumDiscountPercentage") ? d.premiumDiscountPercentage : void 0,
                premiumPriceInRobux: (0, c.u)(d, "premiumPriceInRobux") ? d.premiumPriceInRobux : void 0,
                priceOffset: (0, c.u)(d, "priceOffset") ? d.priceOffset : void 0
            } : void 0,
            isArchived: (0, c.u)(b, "isArchived") ? b.isArchived : void 0,
            assetType: (0, c.u)(b, "assetType") ? b.assetType : void 0,
            releaseConfiguration: (0, c.u)(b, "releaseConfiguration") ? null == (e = b.releaseConfiguration) ? e : {
                saleAvailabilityLocations: (0, c.u)(e, "saleAvailabilityLocations") ? e.saleAvailabilityLocations : void 0
            } : void 0,
            created: (0, c.u)(b, "created") ? new Date(b.created) : void 0,
            updated: (0, c.u)(b, "updated") ? new Date(b.updated) : void 0,
            isDelisted: (0, c.u)(b, "isDelisted") ? b.isDelisted : void 0,
            isCreatedForBundle: (0, c.u)(b, "isCreatedForBundle") ? b.isCreatedForBundle : void 0
        }
    }

    function k(a) {
        var b;
        return null == (b = a) ? b : {
            assetId: (0, c.u)(b, "assetId") ? b.assetId : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function l(a, b) {
        return null == a ? a : {
            creatorSplitPercentage: (0, c.u)(a, "creatorSplitPercentage") ? a.creatorSplitPercentage : void 0,
            sellerSplitPercentage: (0, c.u)(a, "sellerSplitPercentage") ? a.sellerSplitPercentage : void 0,
            marketplaceSplitPercentage: (0, c.u)(a, "marketplaceSplitPercentage") ? a.marketplaceSplitPercentage : void 0,
            resellerSplitPercentage: (0, c.u)(a, "resellerSplitPercentage") ? a.resellerSplitPercentage : void 0,
            ipHolderSplitPercentage: (0, c.u)(a, "ipHolderSplitPercentage") ? a.ipHolderSplitPercentage : void 0,
            pricingModel: (0, c.u)(a, "pricingModel") ? a.pricingModel : void 0,
            unitCost: (0, c.u)(a, "unitCost") ? a.unitCost : void 0,
            creatorRevenueAmount: (0, c.u)(a, "creatorRevenueAmount") ? a.creatorRevenueAmount : void 0,
            sellerRevenueAmount: (0, c.u)(a, "sellerRevenueAmount") ? a.sellerRevenueAmount : void 0,
            marketplaceRevenueAmount: (0, c.u)(a, "marketplaceRevenueAmount") ? a.marketplaceRevenueAmount : void 0,
            resellerRevenueAmount: (0, c.u)(a, "resellerRevenueAmount") ? a.resellerRevenueAmount : void 0,
            ipHolderRevenueAmount: (0, c.u)(a, "ipHolderRevenueAmount") ? a.ipHolderRevenueAmount : void 0
        }
    }

    function m(a) {
        var b;
        return null == (b = a) ? b : {
            priceFloorMultiplierLowerBound: (0, c.u)(b, "priceFloorMultiplierLowerBound") ? b.priceFloorMultiplierLowerBound : void 0,
            priceFloorMultiplierUpperBound: (0, c.u)(b, "priceFloorMultiplierUpperBound") ? b.priceFloorMultiplierUpperBound : void 0,
            revenueSplits: (0, c.u)(b, "revenueSplits") ? l(b.revenueSplits) : void 0
        }
    }

    function n(a) {
        var b, d, e;
        return null == (b = a) ? b : {
            itemTypeDetails: (0, c.u)(b, "itemTypeDetails") ? null == (d = b.itemTypeDetails) ? d : {
                itemType: (0, c.u)(d, "itemType") ? d.itemType : void 0
            } : void 0,
            commissionRates: (0, c.u)(b, "commissionRates") ? null == (e = b.commissionRates) ? e : {
                marketplaceFeesPercentage: (0, c.u)(e, "marketplaceFeesPercentage") ? e.marketplaceFeesPercentage : void 0,
                creatorFeesPercentage: (0, c.u)(e, "creatorFeesPercentage") ? e.creatorFeesPercentage : void 0,
                affiliateFeesPercentage: (0, c.u)(e, "affiliateFeesPercentage") ? e.affiliateFeesPercentage : void 0
            } : void 0
        }
    }

    function o(a) {
        var b;
        return null == (b = a) ? b : {
            rentalDays: (0, c.u)(b, "rentalDays") ? b.rentalDays : void 0,
            priceInRobux: (0, c.u)(b, "priceInRobux") ? b.priceInRobux : void 0
        }
    }

    function p(a) {
        var b, d, e, f, g, i, j, k, l, m, n, p, q, r, s, t;
        return null == (b = a) ? b : {
            id: (0, c.u)(b, "id") ? b.id : void 0,
            marketplaceItemDetails: (0, c.u)(b, "marketplaceItemDetails") ? null == (d = b.marketplaceItemDetails) ? d : {
                assetDetails: (0, c.u)(d, "assetDetails") ? null == (e = d.assetDetails) ? e : {
                    assetType: (0, c.u)(e, "assetType") ? e.assetType : void 0
                } : void 0,
                bundleDetails: (0, c.u)(d, "bundleDetails") ? null == (f = d.bundleDetails) ? f : {
                    bundleType: (0, c.u)(f, "bundleType") ? f.bundleType : void 0
                } : void 0
            } : void 0,
            createdTime: (0, c.u)(b, "createdTime") ? new Date(b.createdTime) : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0,
            description: (0, c.u)(b, "description") ? b.description : void 0,
            creator: (0, c.u)(b, "creator") ? null == (g = b.creator) ? g : {
                user: (0, c.u)(g, "User") ? null == (i = g.User) ? i : {
                    userId: (0, c.u)(i, "UserId") ? i.UserId : void 0
                } : void 0,
                group: (0, c.u)(g, "Group") ? null == (j = g.Group) ? j : {
                    groupId: (0, c.u)(j, "GroupId") ? j.GroupId : void 0
                } : void 0,
                kindCase: (0, c.u)(g, "KindCase") ? g.KindCase : void 0
            } : void 0,
            moderationStatus: (0, c.u)(b, "moderationStatus") ? b.moderationStatus : void 0,
            isUpdating: (0, c.u)(b, "isUpdating") ? b.isUpdating : void 0,
            price: (0, c.u)(b, "price") ? b.price : void 0,
            saleStatus: (0, c.u)(b, "saleStatus") ? b.saleStatus : void 0,
            collectibleItemType: (0, c.u)(b, "collectibleItemType") ? b.collectibleItemType : void 0,
            creationUniverseId: (0, c.u)(b, "creationUniverseId") ? b.creationUniverseId : void 0,
            delistingStatus: (0, c.u)(b, "delistingStatus") ? null == (k = b.delistingStatus) ? k : {
                target: (0, c.u)(k, "Target") ? null == (l = k.Target) ? l : {
                    targetType: (0, c.u)(l, "TargetType") ? l.TargetType : void 0,
                    id: (0, c.u)(l, "Id") ? l.Id : void 0
                } : void 0,
                status: (0, c.u)(k, "Status") ? k.Status : void 0
            } : void 0,
            scheduledRelease: (0, c.u)(b, "scheduledRelease") ? null == (m = b.scheduledRelease) ? m : {
                onSaleTime: (0, c.u)(m, "OnSaleTime") ? h(m.OnSaleTime) : void 0,
                offSaleTime: (0, c.u)(m, "OffSaleTime") ? h(m.OffSaleTime) : void 0
            } : void 0,
            cannotBePublishedReason: (0, c.u)(b, "cannotBePublishedReason") ? b.cannotBePublishedReason : void 0,
            dynamicPriceConfiguration: (0, c.u)(b, "dynamicPriceConfiguration") ? null == (n = b.dynamicPriceConfiguration) ? n : {
                minimumPrice: (0, c.u)(n, "MinimumPrice") ? n.MinimumPrice : void 0,
                priceOffset: (0, c.u)(n, "PriceOffset") ? n.PriceOffset : void 0,
                isOptOutRegionalPricing: (0, c.u)(n, "IsOptOutRegionalPricing") ? n.IsOptOutRegionalPricing : void 0
            } : void 0,
            isRentalOptIn: (0, c.u)(b, "isRentalOptIn") ? b.isRentalOptIn : void 0,
            rentalOptions: (0, c.u)(b, "rentalOptions") ? b.rentalOptions.map(o) : void 0,
            taxonomyDetails: (0, c.u)(b, "taxonomyDetails") ? null == (p = b.taxonomyDetails) ? p : {
                dpfTaxonomyName: (0, c.u)(p, "dpfTaxonomyName") ? p.dpfTaxonomyName : void 0,
                dpfTaxonomyId: (0, c.u)(p, "dpfTaxonomyId") ? p.dpfTaxonomyId : void 0,
                dpfTaxonomyIsDefaultTaxonomy: (0, c.u)(p, "dpfTaxonomyIsDefaultTaxonomy") ? p.dpfTaxonomyIsDefaultTaxonomy : void 0
            } : void 0,
            isHD: (0, c.u)(b, "isHD") ? b.isHD : void 0,
            discoverabilityDetails: (0, c.u)(b, "discoverabilityDetails") ? null == (q = b.discoverabilityDetails) ? q : {
                isDiscoverabilityReduced: (0, c.u)(q, "isDiscoverabilityReduced") ? q.isDiscoverabilityReduced : void 0,
                isCoreContentGated: (0, c.u)(q, "isCoreContentGated") ? q.isCoreContentGated : void 0
            } : void 0,
            isEmissive: (0, c.u)(b, "isEmissive") ? b.isEmissive : void 0,
            isCollectible: (0, c.u)(b, "isCollectible") ? b.isCollectible : void 0,
            saleLocation: (0, c.u)(b, "saleLocation") ? null == (r = b.saleLocation) ? r : {
                saleLocationType: (0, c.u)(r, "saleLocationType") ? r.saleLocationType : void 0,
                universeIds: (0, c.u)(r, "universeIds") ? r.universeIds : void 0
            } : void 0,
            collectibleDetails: (0, c.u)(b, "collectibleDetails") ? null == (s = b.collectibleDetails) ? s : {
                collectibleItemId: (0, c.u)(s, "collectibleItemId") ? s.collectibleItemId : void 0,
                quantityLimitPerUser: (0, c.u)(s, "quantityLimitPerUser") ? s.quantityLimitPerUser : void 0,
                totalRestockedQuantity: (0, c.u)(s, "totalRestockedQuantity") ? s.totalRestockedQuantity : void 0,
                lastRestockedTime: (0, c.u)(s, "lastRestockedTime") ? new Date(s.lastRestockedTime) : void 0,
                isResellable: (0, c.u)(s, "isResellable") ? s.isResellable : void 0,
                totalQuantity: (0, c.u)(s, "totalQuantity") ? s.totalQuantity : void 0,
                licensingInfo: (0, c.u)(s, "licensingInfo") ? null == (t = s.licensingInfo) ? t : {
                    state: (0, c.u)(t, "state") ? t.state : void 0,
                    licenseId: (0, c.u)(t, "licenseId") ? t.licenseId : void 0,
                    agreementId: (0, c.u)(t, "agreementId") ? t.agreementId : void 0
                } : void 0
            } : void 0
        }
    }

    function q(a) {
        var b;
        return null == (b = a) ? b : {
            priceInRobux: (0, c.u)(b, "priceInRobux") ? b.priceInRobux : void 0,
            countryIso2Code: (0, c.u)(b, "countryIso2Code") ? b.countryIso2Code : void 0
        }
    }

    function r(a) {
        var b;
        return null == (b = a) ? b : {
            folderId: (0, c.u)(b, "folderId") ? b.folderId : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0,
            parentFolderId: (0, c.u)(b, "parentFolderId") ? b.parentFolderId : void 0
        }
    }

    function s(a) {
        if (void 0 !== a) return null === a ? null : {
            id: a.id,
            itemType: a.itemType
        }
    }

    function t(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, c.u)(b, "id") ? b.id : void 0,
            marketplaceItem: (0, c.u)(b, "marketplaceItem") ? p(b.marketplaceItem) : void 0,
            folder: (0, c.u)(b, "folder") ? r(b.folder) : void 0
        }
    }

    function u(a) {
        var b;
        return null == (b = a) ? b : {
            countryIso2Code: (0, c.u)(b, "countryIso2Code") ? b.countryIso2Code : void 0,
            rentalPrices: (0, c.u)(b, "rentalPrices") ? b.rentalPrices.map(o) : void 0
        }
    }

    function v(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, c.u)(b, "id") ? b.id : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0
        }
    }
    var w = {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3
    };

    function x(a) {
        if (void 0 !== a) return null === a ? null : {
            targetType: a.targetType,
            targetId: a.targetId
        }
    }

    function y(a) {
        if (void 0 !== a) return null === a ? null : {
            saleLocationType: a.saleLocationType,
            places: a.places
        }
    }
    var z = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        },
        A = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        B = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        C = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        D = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        E = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        };

    function F(a) {
        var b;
        return null == (b = a) ? b : {
            webStableId: (0, c.u)(b, "webStableId") ? b.webStableId : void 0,
            id: (0, c.u)(b, "id") ? b.id : void 0,
            name: (0, c.u)(b, "name") ? b.name : void 0,
            isPublishable: (0, c.u)(b, "isPublishable") ? b.isPublishable : void 0,
            assetTypeIds: (0, c.u)(b, "assetTypeIds") ? b.assetTypeIds : void 0,
            bundleTypeIds: (0, c.u)(b, "bundleTypeIds") ? b.bundleTypeIds : void 0,
            children: (0, c.u)(b, "children") ? b.children.map(F) : void 0
        }
    }

    function G(a) {
        var b, d;
        return null == (b = a) ? b : {
            target: (0, c.u)(b, "target") ? null == (d = b.target) ? d : {
                targetType: (0, c.u)(d, "targetType") ? d.targetType : void 0,
                targetId: (0, c.u)(d, "targetId") ? d.targetId : void 0
            } : void 0,
            category: (0, c.u)(b, "category") ? F(b.category) : void 0
        }
    }

    function H(a) {
        var b;
        return null == (b = a) ? b : {
            minimumQuantity: (0, c.u)(b, "minimumQuantity") ? b.minimumQuantity : void 0,
            maximumQuantity: (0, c.u)(b, "maximumQuantity") ? b.maximumQuantity : void 0,
            isEligibleForUpload: (0, c.u)(b, "isEligibleForUpload") ? b.isEligibleForUpload : void 0,
            allowedFileExtensions: (0, c.u)(b, "allowedFileExtensions") ? b.allowedFileExtensions : void 0
        }
    }

    function I(a) {
        var b, d;
        return null == (b = a) ? b : {
            allowedAssetTypeSettings: (0, c.u)(b, "allowedAssetTypeSettings") ? (0, c.A)(b.allowedAssetTypeSettings, H) : void 0,
            marketplaceFeePercentage: (0, c.u)(b, "marketplaceFeePercentage") ? b.marketplaceFeePercentage : void 0,
            allowedPriceRange: (0, c.u)(b, "allowedPriceRange") ? null == (d = b.allowedPriceRange) ? d : {
                minimumPrice: (0, c.u)(d, "minimumPrice") ? d.minimumPrice : void 0,
                maximumPrice: (0, c.u)(d, "maximumPrice") ? d.maximumPrice : void 0
            } : void 0
        }
    }

    function J(a, b) {
        return null == a ? a : {
            publishingFeeInRobux: (0, c.u)(a, "publishingFeeInRobux") ? a.publishingFeeInRobux : void 0,
            publishingFeeType: (0, c.u)(a, "publishingFeeType") ? a.publishingFeeType : void 0,
            displayName: (0, c.u)(a, "displayName") ? a.displayName : void 0
        }
    }

    function K(a, b) {
        return null == a ? a : {
            id: (0, c.u)(a, "id") ? a.id : void 0,
            creatorUserId: (0, c.u)(a, "creatorUserId") ? a.creatorUserId : void 0,
            creatorGroupId: (0, c.u)(a, "creatorGroupId") ? a.creatorGroupId : void 0,
            publishingType: (0, c.u)(a, "publishingType") ? a.publishingType : void 0,
            saleLocationType: (0, c.u)(a, "saleLocationType") ? a.saleLocationType : void 0,
            places: (0, c.u)(a, "places") ? a.places : void 0,
            priceInRobux: (0, c.u)(a, "priceInRobux") ? a.priceInRobux : void 0,
            priceOffset: (0, c.u)(a, "priceOffset") ? a.priceOffset : void 0,
            isFree: (0, c.u)(a, "isFree") ? a.isFree : void 0,
            enableRegionalPricing: (0, c.u)(a, "enableRegionalPricing") ? a.enableRegionalPricing : void 0,
            isRentalOptIn: (0, c.u)(a, "isRentalOptIn") ? a.isRentalOptIn : void 0,
            autoPublishEnabled: (0, c.u)(a, "autoPublishEnabled") ? a.autoPublishEnabled : void 0,
            created: (0, c.u)(a, "created") ? new Date(a.created) : void 0,
            updated: (0, c.u)(a, "updated") ? new Date(a.updated) : void 0
        }
    }
    var L = c._;

    function M() {
        return null !== L && L.apply(this, arguments) || this
    }
    e(M, L), M.prototype.v1BundlesCreateContextPostRaw = function(a, b) {
        return f(this, void 0, void 0, function() {
            var d, e, f;
            return g(this, function(g) {
                switch (g.label) {
                    case 0:
                        if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1BundlesCreateContextPost.");
                        return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/bundles/create-context",
                            schemaPath: "/v1/bundles/create-context",
                            method: "POST",
                            headers: e,
                            query: d,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    assetQuantities: a.assetQuantities,
                                    bundleDescription: a.bundleDescription,
                                    bundleName: a.bundleName,
                                    bundleType: a.bundleType,
                                    bodyScale: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            height: a.height,
                                            width: a.width,
                                            head: a.head,
                                            bodyType: a.bodyType,
                                            proportion: a.proportion
                                        }
                                    }(a.bodyScale),
                                    bodyColorSet: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            headColor3: a.headColor3,
                                            torsoColor3: a.torsoColor3,
                                            leftArmColor3: a.leftArmColor3,
                                            rightArmColor3: a.rightArmColor3,
                                            leftLegColor3: a.leftLegColor3,
                                            rightLegColor3: a.rightLegColor3
                                        }
                                    }(a.bodyColorSet),
                                    groupId: a.groupId
                                }
                            }(a.request)
                        }, b)];
                    case 1:
                        return f = g.sent(), [2, new c.H(f, function(a) {
                            return null == a ? a : {
                                operationId: (0, c.u)(a, "operationId") ? a.operationId : void 0
                            }
                        })]
                }
            })
        })
    }, M.prototype.v1BundlesCreateContextPost = function(a, b) {
        return f(this, void 0, void 0, function() {
            return g(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v1BundlesCreateContextPostRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    }, M.prototype.v1BundlesMetadataGetRaw = function(a) {
        return f(this, void 0, void 0, function() {
            var b, d, e;
            return g(this, function(f) {
                switch (f.label) {
                    case 0:
                        return b = {}, d = {}, [4, this.request({
                            path: "/v1/bundles/metadata",
                            schemaPath: "/v1/bundles/metadata",
                            method: "GET",
                            headers: d,
                            query: b
                        }, a)];
                    case 1:
                        return e = f.sent(), [2, new c.H(e, function(a) {
                            return null == a ? a : {
                                isBundlesControllerEnabled: (0, c.u)(a, "isBundlesControllerEnabled") ? a.isBundlesControllerEnabled : void 0,
                                isBundlesCreationEnabled: (0, c.u)(a, "isBundlesCreationEnabled") ? a.isBundlesCreationEnabled : void 0,
                                isBundlesPublishingEnabled: (0, c.u)(a, "isBundlesPublishingEnabled") ? a.isBundlesPublishingEnabled : void 0,
                                allowedBundleTypeSettings: (0, c.u)(a, "allowedBundleTypeSettings") ? (0, c.A)(a.allowedBundleTypeSettings, I) : void 0,
                                isGroupBundlesUploadEnabled: (0, c.u)(a, "isGroupBundlesUploadEnabled") ? a.isGroupBundlesUploadEnabled : void 0
                            }
                        })]
                }
            })
        })
    }, M.prototype.v1BundlesMetadataGet = function(a) {
        return f(this, void 0, void 0, function() {
            return g(this, function(b) {
                switch (b.label) {
                    case 0:
                        return [4, this.v1BundlesMetadataGetRaw(a)];
                    case 1:
                        return [4, b.sent().value()];
                    case 2:
                        return [2, b.sent()]
                }
            })
        })
    }, M.prototype.v1BundlesPostRaw = function(a, b) {
        return f(this, void 0, void 0, function() {
            var d, e, f;
            return g(this, function(g) {
                switch (g.label) {
                    case 0:
                        if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1BundlesPost.");
                        return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/bundles",
                            schemaPath: "/v1/bundles",
                            method: "POST",
                            headers: e,
                            query: d,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    bundleType: a.bundleType,
                                    name: a.name,
                                    description: a.description,
                                    assetIds: a.assetIds,
                                    operationId: a.operationId,
                                    agreedCreationFee: a.agreedCreationFee
                                }
                            }(a.request)
                        }, b)];
                    case 1:
                        return f = g.sent(), [2, new c.H(f, function(a) {
                            return null == a ? a : {
                                creationStatusId: (0, c.u)(a, "creationStatusId") ? a.creationStatusId : void 0
                            }
                        })]
                }
            })
        })
    }, M.prototype.v1BundlesPost = function(a, b) {
        return f(this, void 0, void 0, function() {
            return g(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v1BundlesPostRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    }, M.prototype.v1BundlesStatusCreationStatusIdGetRaw = function(a, b) {
        return f(this, void 0, void 0, function() {
            var d, e, f;
            return g(this, function(g) {
                switch (g.label) {
                    case 0:
                        if (null === a.creationStatusId || void 0 === a.creationStatusId) throw new c.w("creationStatusId", "Required parameter requestParameters.creationStatusId was null or undefined when calling v1BundlesStatusCreationStatusIdGet.");
                        return d = {}, e = {}, [4, this.request({
                            path: "/v1/bundles/status/{creationStatusId}".replace("{".concat("creationStatusId", "}"), encodeURIComponent(String(a.creationStatusId))),
                            schemaPath: "/v1/bundles/status/{creationStatusId}",
                            method: "GET",
                            headers: e,
                            query: d
                        }, b)];
                    case 1:
                        return f = g.sent(), [2, new c.H(f, function(a) {
                            return null == a ? a : {
                                bundleId: (0, c.u)(a, "bundleId") ? a.bundleId : void 0,
                                status: (0, c.u)(a, "status") ? a.status : void 0
                            }
                        })]
                }
            })
        })
    }, M.prototype.v1BundlesStatusCreationStatusIdGet = function(a, b) {
        return f(this, void 0, void 0, function() {
            return g(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v1BundlesStatusCreationStatusIdGetRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    };
    var N = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v1CollectiblesBulkUpdatePatchRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1CollectiblesBulkUpdatePatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/collectibles/bulk-update",
                                    schemaPath: "/v1/collectibles/bulk-update",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            idempotencyKey: a.idempotencyKey,
                                            groupId: a.groupId,
                                            updateTargets: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    assetType: a.assetType,
                                                    target: void 0 === a.target ? void 0 : a.target.map(x)
                                                }
                                            }(a.updateTargets),
                                            updatePayload: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    rentalOptIn: a.rentalOptIn
                                                }
                                            }(a.updatePayload)
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesBulkUpdatePatch = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesBulkUpdatePatchRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCheckItemConfigurationAccessGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesCheckItemConfigurationAccessGet.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1CollectiblesCheckItemConfigurationAccessGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), e = {}, [4, this.request({
                                    path: "/v1/collectibles/check-item-configuration-access",
                                    schemaPath: "/v1/collectibles/check-item-configuration-access",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        isAllowed: (0, c.u)(a, "isAllowed") ? a.isAllowed : void 0,
                                        deniedReason: (0, c.u)(a, "deniedReason") ? a.deniedReason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCheckItemConfigurationAccessGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCheckItemConfigurationAccessGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCheckItemPublishAccessGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesCheckItemPublishAccessGet.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1CollectiblesCheckItemPublishAccessGet.");
                                if (null === a.publishingType || void 0 === a.publishingType) throw new c.w("publishingType", "Required parameter requestParameters.publishingType was null or undefined when calling v1CollectiblesCheckItemPublishAccessGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), void 0 !== a.publishingType && (d.PublishingType = a.publishingType), e = {}, [4, this.request({
                                    path: "/v1/collectibles/check-item-publish-access",
                                    schemaPath: "/v1/collectibles/check-item-publish-access",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        isAllowed: (0, c.u)(a, "isAllowed") ? a.isAllowed : void 0,
                                        deniedReason: (0, c.u)(a, "deniedReason") ? a.deniedReason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCheckItemPublishAccessGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCheckItemPublishAccessGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCheckItemUploadAccessGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesCheckItemUploadAccessGet.");
                                return d = {}, void 0 !== a.targetType && (d.targetType = a.targetType), void 0 !== a.groupId && (d.groupId = a.groupId), e = {}, [4, this.request({
                                    path: "/v1/collectibles/check-item-upload-access",
                                    schemaPath: "/v1/collectibles/check-item-upload-access",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        isAllowed: (0, c.u)(a, "isAllowed") ? a.isAllowed : void 0,
                                        deniedReason: (0, c.u)(a, "deniedReason") ? a.deniedReason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCheckItemUploadAccessGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCheckItemUploadAccessGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdPatchRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.collectibleItemId || void 0 === a.collectibleItemId) throw new c.w("collectibleItemId", "Required parameter requestParameters.collectibleItemId was null or undefined when calling v1CollectiblesCollectibleItemIdPatch.");
                                if (null === a.updateCollectibleItemRequest || void 0 === a.updateCollectibleItemRequest) throw new c.w("updateCollectibleItemRequest", "Required parameter requestParameters.updateCollectibleItemRequest was null or undefined when calling v1CollectiblesCollectibleItemIdPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/collectibles/{collectibleItemId}".replace("{".concat("collectibleItemId", "}"), encodeURIComponent(String(a.collectibleItemId))),
                                    schemaPath: "/v1/collectibles/{collectibleItemId}",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            saleLocationConfiguration: y(a.saleLocationConfiguration),
                                            isRentalOptIn: a.isRentalOptIn,
                                            saleStatus: a.saleStatus,
                                            quantityLimitPerUser: a.quantityLimitPerUser,
                                            resaleRestriction: a.resaleRestriction,
                                            priceInRobux: a.priceInRobux,
                                            priceOffset: a.priceOffset,
                                            optOutFromRegionalPricing: a.optOutFromRegionalPricing,
                                            isFree: a.isFree,
                                            onSaleTime: void 0 === a.onSaleTime ? void 0 : a.onSaleTime.toISOString(),
                                            offSaleTime: void 0 === a.offSaleTime ? void 0 : a.offSaleTime.toISOString()
                                        }
                                    }(a.updateCollectibleItemRequest)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdPatch = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCollectibleItemIdPatchRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdRestockEligibilityGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.collectibleItemId || void 0 === a.collectibleItemId) throw new c.w("collectibleItemId", "Required parameter requestParameters.collectibleItemId was null or undefined when calling v1CollectiblesCollectibleItemIdRestockEligibilityGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/collectibles/{collectibleItemId}/restock-eligibility".replace("{".concat("collectibleItemId", "}"), encodeURIComponent(String(a.collectibleItemId))),
                                    schemaPath: "/v1/collectibles/{collectibleItemId}/restock-eligibility",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        isRestockingEnabled: (0, c.u)(a, "isRestockingEnabled") ? a.isRestockingEnabled : void 0,
                                        isEligible: (0, c.u)(a, "isEligible") ? a.isEligible : void 0,
                                        ineligibilityReason: (0, c.u)(a, "ineligibilityReason") ? a.ineligibilityReason : void 0,
                                        hasBeenRestocked: (0, c.u)(a, "hasBeenRestocked") ? a.hasBeenRestocked : void 0,
                                        totalRestockedQuantity: (0, c.u)(a, "totalRestockedQuantity") ? a.totalRestockedQuantity : void 0,
                                        maxRestockQuantityPerOperation: (0, c.u)(a, "maxRestockQuantityPerOperation") ? a.maxRestockQuantityPerOperation : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdRestockEligibilityGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCollectibleItemIdRestockEligibilityGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdRestockPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.collectibleItemId || void 0 === a.collectibleItemId) throw new c.w("collectibleItemId", "Required parameter requestParameters.collectibleItemId was null or undefined when calling v1CollectiblesCollectibleItemIdRestockPost.");
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1CollectiblesCollectibleItemIdRestockPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/collectibles/{collectibleItemId}/restock".replace("{".concat("collectibleItemId", "}"), encodeURIComponent(String(a.collectibleItemId))),
                                    schemaPath: "/v1/collectibles/{collectibleItemId}/restock",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            newTotalQuantity: a.newTotalQuantity,
                                            agreedRestockingFee: a.agreedRestockingFee
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        newTotalQuantity: (0, c.u)(a, "newTotalQuantity") ? a.newTotalQuantity : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdRestockPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCollectibleItemIdRestockPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdRestockingFeesGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.collectibleItemId || void 0 === a.collectibleItemId) throw new c.w("collectibleItemId", "Required parameter requestParameters.collectibleItemId was null or undefined when calling v1CollectiblesCollectibleItemIdRestockingFeesGet.");
                                if (null === a.additionalQuantity || void 0 === a.additionalQuantity) throw new c.w("additionalQuantity", "Required parameter requestParameters.additionalQuantity was null or undefined when calling v1CollectiblesCollectibleItemIdRestockingFeesGet.");
                                return d = {}, void 0 !== a.additionalQuantity && (d.additionalQuantity = a.additionalQuantity), e = {}, [4, this.request({
                                    path: "/v1/collectibles/{collectibleItemId}/restocking-fees".replace("{".concat("collectibleItemId", "}"), encodeURIComponent(String(a.collectibleItemId))),
                                    schemaPath: "/v1/collectibles/{collectibleItemId}/restocking-fees",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        restockingFeeInRobux: (0, c.u)(a, "restockingFeeInRobux") ? a.restockingFeeInRobux : void 0,
                                        unitRestockingFeeInRobux: (0, c.u)(a, "unitRestockingFeeInRobux") ? a.unitRestockingFeeInRobux : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdRestockingFeesGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCollectibleItemIdRestockingFeesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdSaleScheduleDeleteRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.collectibleItemId || void 0 === a.collectibleItemId) throw new c.w("collectibleItemId", "Required parameter requestParameters.collectibleItemId was null or undefined when calling v1CollectiblesCollectibleItemIdSaleScheduleDelete.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/collectibles/{collectibleItemId}/sale-schedule".replace("{".concat("collectibleItemId", "}"), encodeURIComponent(String(a.collectibleItemId))),
                                    schemaPath: "/v1/collectibles/{collectibleItemId}/sale-schedule",
                                    method: "DELETE",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f)]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCollectibleItemIdSaleScheduleDelete = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesCollectibleItemIdSaleScheduleDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCommissionRatesGetRaw = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return b = {}, d = {}, [4, this.request({
                                    path: "/v1/collectibles/commission-rates",
                                    schemaPath: "/v1/collectibles/commission-rates",
                                    method: "GET",
                                    headers: d,
                                    query: b
                                }, a)];
                            case 1:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        creatorFeesPercentage: (0, c.u)(a, "creatorFeesPercentage") ? a.creatorFeesPercentage : void 0,
                                        marketplaceFeesPercentage: (0, c.u)(a, "marketplaceFeesPercentage") ? a.marketplaceFeesPercentage : void 0,
                                        resellerFeesPercentage: (0, c.u)(a, "resellerFeesPercentage") ? a.resellerFeesPercentage : void 0,
                                        sellerFeesPercentage: (0, c.u)(a, "sellerFeesPercentage") ? a.sellerFeesPercentage : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesCommissionRatesGet = function(a) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1CollectiblesCommissionRatesGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesMetadataGetRaw = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return b = {}, d = {}, [4, this.request({
                                    path: "/v1/collectibles/metadata",
                                    schemaPath: "/v1/collectibles/metadata",
                                    method: "GET",
                                    headers: d,
                                    query: b
                                }, a)];
                            case 1:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        isAvatarItemLicensingEnabled: (0, c.u)(a, "isAvatarItemLicensingEnabled") ? a.isAvatarItemLicensingEnabled : void 0,
                                        isLicenseApprovalEnabled: (0, c.u)(a, "isLicenseApprovalEnabled") ? a.isLicenseApprovalEnabled : void 0,
                                        isMarketplaceAffiliateLinkUiEnabled: (0, c.u)(a, "isMarketplaceAffiliateLinkUiEnabled") ? a.isMarketplaceAffiliateLinkUiEnabled : void 0,
                                        isCollectiblesControllerEnabled: (0, c.u)(a, "isCollectiblesControllerEnabled") ? a.isCollectiblesControllerEnabled : void 0,
                                        isCollectiblesPublishingEnabled: (0, c.u)(a, "isCollectiblesPublishingEnabled") ? a.isCollectiblesPublishingEnabled : void 0,
                                        isCollectiblesPublishingLocationTypeEnabled: (0, c.u)(a, "isCollectiblesPublishingLocationTypeEnabled") ? a.isCollectiblesPublishingLocationTypeEnabled : void 0,
                                        allowedCollectibleSaleLocations: (0, c.u)(a, "allowedCollectibleSaleLocations") ? a.allowedCollectibleSaleLocations : void 0,
                                        isCollectibleFreeItemPublishingAvailable: (0, c.u)(a, "IsCollectibleFreeItemPublishingAvailable") ? a.IsCollectibleFreeItemPublishingAvailable : void 0,
                                        isCollectibleGroupPublishingAvailable: (0, c.u)(a, "isCollectibleGroupPublishingAvailable") ? a.isCollectibleGroupPublishingAvailable : void 0,
                                        isCollectibleResaleRestrictionsEnabled: (0, c.u)(a, "isCollectibleResaleRestrictionsEnabled") ? a.isCollectibleResaleRestrictionsEnabled : void 0,
                                        isCollectiblePublishMinQuantityEnabled: (0, c.u)(a, "isCollectiblePublishMinQuantityEnabled") ? a.isCollectiblePublishMinQuantityEnabled : void 0,
                                        isUgc4AllUIEnabled: (0, c.u)(a, "IsUgc4AllUIEnabled") ? a.IsUgc4AllUIEnabled : void 0,
                                        limitedMaxQuantity: (0, c.u)(a, "LimitedMaxQuantity") ? a.LimitedMaxQuantity : void 0,
                                        isLimitedCollectibleBundlesPublishingEnabled: (0, c.u)(a, "IsLimitedCollectibleBundlesPublishingEnabled") ? a.IsLimitedCollectibleBundlesPublishingEnabled : void 0,
                                        isResellabilityEnabled: (0, c.u)(a, "IsResellabilityEnabled") ? a.IsResellabilityEnabled : void 0,
                                        isNewBundleUIEnabled: (0, c.u)(a, "IsNewBundleUIEnabled") ? a.IsNewBundleUIEnabled : void 0,
                                        isCollectible2DPublishingEnabled: (0, c.u)(a, "IsCollectible2DPublishingEnabled") ? a.IsCollectible2DPublishingEnabled : void 0,
                                        isAvatarCreationTokensUIEnabled: (0, c.u)(a, "IsAvatarCreationTokensUIEnabled") ? a.IsAvatarCreationTokensUIEnabled : void 0,
                                        isScheduledPublishingEnabled: (0, c.u)(a, "IsScheduledPublishingEnabled") ? a.IsScheduledPublishingEnabled : void 0,
                                        scheduledPublishingSettings: (0, c.u)(a, "ScheduledPublishingSettings") ? null == (b = a.ScheduledPublishingSettings) ? b : {
                                            scheduledPublishMaxTimeInAdvanceTimeSpan: (0, c.u)(b, "scheduledPublishMaxTimeInAdvanceTimeSpan") ? b.scheduledPublishMaxTimeInAdvanceTimeSpan : void 0,
                                            scheduledPublishMinDurationTimeSpan: (0, c.u)(b, "scheduledPublishMinDurationTimeSpan") ? b.scheduledPublishMinDurationTimeSpan : void 0
                                        } : void 0,
                                        isGetPriceFloorEnabled: (0, c.u)(a, "isGetPriceFloorEnabled") ? a.isGetPriceFloorEnabled : void 0,
                                        isRegionalPricingEnabled: (0, c.u)(a, "isRegionalPricingEnabled") ? a.isRegionalPricingEnabled : void 0,
                                        isRevenueSplitEnabled: (0, c.u)(a, "isRevenueSplitEnabled") ? a.isRevenueSplitEnabled : void 0,
                                        revenueSplitTiersForPurchase: (0, c.u)(a, "revenueSplitTiersForPurchase") ? a.revenueSplitTiersForPurchase.map(m) : void 0,
                                        isContentMetadataAppealEnabled: (0, c.u)(a, "isContentMetadataAppealEnabled") ? a.isContentMetadataAppealEnabled : void 0,
                                        bodysuitEligibleAssetTypes: (0, c.u)(a, "bodysuitEligibleAssetTypes") ? a.bodysuitEligibleAssetTypes : void 0,
                                        unifyConfigureUI: (0, c.u)(a, "unifyConfigureUI") ? a.unifyConfigureUI : void 0,
                                        maxCollectiblePrice: (0, c.u)(a, "MaxCollectiblePrice") ? a.MaxCollectiblePrice : void 0,
                                        isRestockingEnabled: (0, c.u)(a, "isRestockingEnabled") ? a.isRestockingEnabled : void 0,
                                        restockResaleLockDurationSeconds: (0, c.u)(a, "restockResaleLockDurationSeconds") ? a.restockResaleLockDurationSeconds : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesMetadataGet = function(a) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1CollectiblesMetadataGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1CollectiblesPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/collectibles",
                                    schemaPath: "/v1/collectibles",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            isRentalOptIn: a.isRentalOptIn,
                                            idempotencyToken: a.idempotencyToken,
                                            targetId: a.targetId,
                                            targetType: a.targetType,
                                            publishingType: a.publishingType,
                                            agreedPublishingFee: a.agreedPublishingFee,
                                            creatorUserId: a.creatorUserId,
                                            creatorGroupId: a.creatorGroupId,
                                            publisherUserId: a.publisherUserId,
                                            quantity: a.quantity,
                                            quantityLimitPerUser: a.quantityLimitPerUser,
                                            resaleRestriction: a.resaleRestriction,
                                            priceInRobux: a.priceInRobux,
                                            priceOffset: a.priceOffset,
                                            optOutFromRegionalPricing: a.optOutFromRegionalPricing,
                                            isFree: a.isFree,
                                            saleLocationConfiguration: y(a.saleLocationConfiguration),
                                            name: a.name,
                                            description: a.description,
                                            onSaleTime: void 0 === a.onSaleTime ? void 0 : a.onSaleTime.toISOString(),
                                            offSaleTime: void 0 === a.offSaleTime ? void 0 : a.offSaleTime.toISOString(),
                                            agreementId: a.agreementId
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        status: (0, c.u)(a, "status") ? a.status : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPriceFloorGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesPriceFloorGet.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1CollectiblesPriceFloorGet.");
                                if (null === a.publishingType || void 0 === a.publishingType) throw new c.w("publishingType", "Required parameter requestParameters.publishingType was null or undefined when calling v1CollectiblesPriceFloorGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), void 0 !== a.publishingType && (d.PublishingType = a.publishingType), e = {}, [4, this.request({
                                    path: "/v1/collectibles/price-floor",
                                    schemaPath: "/v1/collectibles/price-floor",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        priceFloorInRobux: (0, c.u)(a, "priceFloorInRobux") ? a.priceFloorInRobux : void 0,
                                        displayName: (0, c.u)(a, "displayName") ? a.displayName : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPriceFloorGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesPriceFloorGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPriceModelDetailsGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesPriceModelDetailsGet.");
                                if (null === a.targetID || void 0 === a.targetID) throw new c.w("targetID", "Required parameter requestParameters.targetID was null or undefined when calling v1CollectiblesPriceModelDetailsGet.");
                                if (null === a.collectibleItemType || void 0 === a.collectibleItemType) throw new c.w("collectibleItemType", "Required parameter requestParameters.collectibleItemType was null or undefined when calling v1CollectiblesPriceModelDetailsGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetID && (d.TargetID = a.targetID), void 0 !== a.collectibleItemType && (d.CollectibleItemType = a.collectibleItemType), e = {}, [4, this.request({
                                    path: "/v1/collectibles/price-model-details",
                                    schemaPath: "/v1/collectibles/price-model-details",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        pricingModel: (0, c.u)(a, "pricingModel") ? a.pricingModel : void 0,
                                        unitCost: (0, c.u)(a, "unitCost") ? a.unitCost : void 0,
                                        priceFloor: (0, c.u)(a, "priceFloor") ? a.priceFloor : void 0,
                                        displayName: (0, c.u)(a, "displayName") ? a.displayName : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPriceModelDetailsGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesPriceModelDetailsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPublishingFeesGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                if (null === a.targetID || void 0 === a.targetID) throw new c.w("targetID", "Required parameter requestParameters.targetID was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                if (null === a.quantity || void 0 === a.quantity) throw new c.w("quantity", "Required parameter requestParameters.quantity was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                if (null === a.saleLocation || void 0 === a.saleLocation) throw new c.w("saleLocation", "Required parameter requestParameters.saleLocation was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                if (null === a.resaleRestriction || void 0 === a.resaleRestriction) throw new c.w("resaleRestriction", "Required parameter requestParameters.resaleRestriction was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                if (null === a.isFree || void 0 === a.isFree) throw new c.w("isFree", "Required parameter requestParameters.isFree was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                if (null === a.publishingType || void 0 === a.publishingType) throw new c.w("publishingType", "Required parameter requestParameters.publishingType was null or undefined when calling v1CollectiblesPublishingFeesGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetID && (d.TargetID = a.targetID), void 0 !== a.quantity && (d.Quantity = a.quantity), void 0 !== a.saleLocation && (d.SaleLocation = a.saleLocation), void 0 !== a.resaleRestriction && (d.ResaleRestriction = a.resaleRestriction), void 0 !== a.isFree && (d.IsFree = a.isFree), void 0 !== a.publishingType && (d.PublishingType = a.publishingType), e = {}, [4, this.request({
                                    path: "/v1/collectibles/publishing-fees",
                                    schemaPath: "/v1/collectibles/publishing-fees",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        publishingFeeInRobux: (0, c.u)(a, "publishingFeeInRobux") ? a.publishingFeeInRobux : void 0,
                                        unitPublishingFeeInRobux: (0, c.u)(a, "unitPublishingFeeInRobux") ? a.unitPublishingFeeInRobux : void 0,
                                        isDynamicFeeEnabled: (0, c.u)(a, "isDynamicFeeEnabled") ? a.isDynamicFeeEnabled : void 0,
                                        publishingFeeType: (0, c.u)(a, "publishingFeeType") ? a.publishingFeeType : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesPublishingFeesGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesPublishingFeesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRegionalPricingPreviewGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesRegionalPricingPreviewGet.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1CollectiblesRegionalPricingPreviewGet.");
                                if (null === a.publishingType || void 0 === a.publishingType) throw new c.w("publishingType", "Required parameter requestParameters.publishingType was null or undefined when calling v1CollectiblesRegionalPricingPreviewGet.");
                                if (null === a.minimumPrice || void 0 === a.minimumPrice) throw new c.w("minimumPrice", "Required parameter requestParameters.minimumPrice was null or undefined when calling v1CollectiblesRegionalPricingPreviewGet.");
                                if (null === a.priceOffset || void 0 === a.priceOffset) throw new c.w("priceOffset", "Required parameter requestParameters.priceOffset was null or undefined when calling v1CollectiblesRegionalPricingPreviewGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), void 0 !== a.publishingType && (d.PublishingType = a.publishingType), void 0 !== a.minimumPrice && (d.MinimumPrice = a.minimumPrice), void 0 !== a.priceOffset && (d.PriceOffset = a.priceOffset), e = {}, [4, this.request({
                                    path: "/v1/collectibles/regional-pricing/preview",
                                    schemaPath: "/v1/collectibles/regional-pricing/preview",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        regionalPrices: (0, c.u)(a, "regionalPrices") ? a.regionalPrices.map(q) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRegionalPricingPreviewGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesRegionalPricingPreviewGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRegionalPricingRepresentativeCountriesGetRaw = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return b = {}, d = {}, [4, this.request({
                                    path: "/v1/collectibles/regional-pricing/representative-countries",
                                    schemaPath: "/v1/collectibles/regional-pricing/representative-countries",
                                    method: "GET",
                                    headers: d,
                                    query: b
                                }, a)];
                            case 1:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return null == a ? a : {
                                        countryIso2Codes: (0, c.u)(a, "countryIso2Codes") ? a.countryIso2Codes : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRegionalPricingRepresentativeCountriesGet = function(a) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1CollectiblesRegionalPricingRepresentativeCountriesGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRentalPricingPreviewGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesRentalPricingPreviewGet.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1CollectiblesRentalPricingPreviewGet.");
                                if (null === a.publishingType || void 0 === a.publishingType) throw new c.w("publishingType", "Required parameter requestParameters.publishingType was null or undefined when calling v1CollectiblesRentalPricingPreviewGet.");
                                if (null === a.minimumPrice || void 0 === a.minimumPrice) throw new c.w("minimumPrice", "Required parameter requestParameters.minimumPrice was null or undefined when calling v1CollectiblesRentalPricingPreviewGet.");
                                if (null === a.priceOffset || void 0 === a.priceOffset) throw new c.w("priceOffset", "Required parameter requestParameters.priceOffset was null or undefined when calling v1CollectiblesRentalPricingPreviewGet.");
                                if (null === a.includeRegionalPricing || void 0 === a.includeRegionalPricing) throw new c.w("includeRegionalPricing", "Required parameter requestParameters.includeRegionalPricing was null or undefined when calling v1CollectiblesRentalPricingPreviewGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), void 0 !== a.publishingType && (d.PublishingType = a.publishingType), void 0 !== a.minimumPrice && (d.MinimumPrice = a.minimumPrice), void 0 !== a.priceOffset && (d.PriceOffset = a.priceOffset), void 0 !== a.includeRegionalPricing && (d.IncludeRegionalPricing = a.includeRegionalPricing), e = {}, [4, this.request({
                                    path: "/v1/collectibles/rental-pricing/preview",
                                    schemaPath: "/v1/collectibles/rental-pricing/preview",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        rentalPrices: (0, c.u)(a, "rentalPrices") ? a.rentalPrices.map(o) : void 0,
                                        regionalRentalPrices: (0, c.u)(a, "regionalRentalPrices") ? a.regionalRentalPrices.map(u) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRentalPricingPreviewGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesRentalPricingPreviewGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRevenueSplitGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1CollectiblesRevenueSplitGet.");
                                if (null === a.targetID || void 0 === a.targetID) throw new c.w("targetID", "Required parameter requestParameters.targetID was null or undefined when calling v1CollectiblesRevenueSplitGet.");
                                if (null === a.collectibleItemType || void 0 === a.collectibleItemType) throw new c.w("collectibleItemType", "Required parameter requestParameters.collectibleItemType was null or undefined when calling v1CollectiblesRevenueSplitGet.");
                                if (null === a.minimumPrice || void 0 === a.minimumPrice) throw new c.w("minimumPrice", "Required parameter requestParameters.minimumPrice was null or undefined when calling v1CollectiblesRevenueSplitGet.");
                                if (null === a.priceOffset || void 0 === a.priceOffset) throw new c.w("priceOffset", "Required parameter requestParameters.priceOffset was null or undefined when calling v1CollectiblesRevenueSplitGet.");
                                if (null === a.purchasePlatform || void 0 === a.purchasePlatform) throw new c.w("purchasePlatform", "Required parameter requestParameters.purchasePlatform was null or undefined when calling v1CollectiblesRevenueSplitGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetID && (d.TargetID = a.targetID), void 0 !== a.collectibleItemType && (d.CollectibleItemType = a.collectibleItemType), void 0 !== a.minimumPrice && (d.MinimumPrice = a.minimumPrice), void 0 !== a.priceOffset && (d.PriceOffset = a.priceOffset), void 0 !== a.purchasePlatform && (d.PurchasePlatform = a.purchasePlatform), void 0 !== a.licenseId && (d.LicenseId = a.licenseId), void 0 !== a.collectibleItemProductTargetId && (d.CollectibleItemProductTargetId = a.collectibleItemProductTargetId), void 0 !== a.creatorPrice && (d.CreatorPrice = a.creatorPrice), void 0 !== a.costPlusPriceMode && (d.CostPlusPriceMode = a.costPlusPriceMode), e = {}, [4, this.request({
                                    path: "/v1/collectibles/revenue-split",
                                    schemaPath: "/v1/collectibles/revenue-split",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        revenueSplit: (0, c.u)(a, "RevenueSplit") ? l(a.RevenueSplit) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesRevenueSplitGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesRevenueSplitGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesUpdateItemDisplayInformationPatchRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1CollectiblesUpdateItemDisplayInformationPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/collectibles/update-item-display-information",
                                    schemaPath: "/v1/collectibles/update-item-display-information",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            targetType: a.targetType,
                                            targetId: a.targetId,
                                            name: a.name,
                                            description: a.description
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f)]
                        }
                    })
                })
            }, b.prototype.v1CollectiblesUpdateItemDisplayInformationPatch = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CollectiblesUpdateItemDisplayInformationPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._),
        O = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        },
        P = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        },
        Q = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        R = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        },
        S = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        T = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        },
        U = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        V = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        W = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            e(b, a), b.prototype.v1ContentMetadataAppealPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1ContentMetadataAppealPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/content-metadata/appeal",
                                    schemaPath: "/v1/content-metadata/appeal",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            targetType: a.targetType,
                                            targetId: a.targetId,
                                            appealType: a.appealType
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        success: (0, c.u)(a, "success") ? a.success : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ContentMetadataAppealPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ContentMetadataAppealPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ContentMetadataAppealStatusGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1ContentMetadataAppealStatusGet.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1ContentMetadataAppealStatusGet.");
                                if (null === a.appealType || void 0 === a.appealType) throw new c.w("appealType", "Required parameter requestParameters.appealType was null or undefined when calling v1ContentMetadataAppealStatusGet.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), void 0 !== a.appealType && (d.AppealType = a.appealType), e = {}, [4, this.request({
                                    path: "/v1/content-metadata/appeal-status",
                                    schemaPath: "/v1/content-metadata/appeal-status",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        appealStatus: (0, c.u)(a, "appealStatus") ? a.appealStatus : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ContentMetadataAppealStatusGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ContentMetadataAppealStatusGetRaw(a, b)];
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
            return e(b, a), b.prototype.v1DelistItemPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.targetType || void 0 === a.targetType) throw new c.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling v1DelistItemPost.");
                                if (null === a.targetId || void 0 === a.targetId) throw new c.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling v1DelistItemPost.");
                                return d = {}, void 0 !== a.targetType && (d.TargetType = a.targetType), void 0 !== a.targetId && (d.TargetId = a.targetId), e = {}, [4, this.request({
                                    path: "/v1/delist-item",
                                    schemaPath: "/v1/delist-item",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f)]
                        }
                    })
                })
            }, b.prototype.v1DelistItemPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1DelistItemPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._)),
        X = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        },
        Y = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v1FoldersFolderIdDeleteRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.folderId || void 0 === a.folderId) throw new c.w("folderId", "Required parameter requestParameters.folderId was null or undefined when calling v1FoldersFolderIdDelete.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/folders/{folderId}".replace("{".concat("folderId", "}"), encodeURIComponent(String(a.folderId))),
                                    schemaPath: "/v1/folders/{folderId}",
                                    method: "DELETE",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdDelete = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersFolderIdDeleteRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.folderId || void 0 === a.folderId) throw new c.w("folderId", "Required parameter requestParameters.folderId was null or undefined when calling v1FoldersFolderIdGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/folders/{folderId}".replace("{".concat("folderId", "}"), encodeURIComponent(String(a.folderId))),
                                    schemaPath: "/v1/folders/{folderId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return r(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersFolderIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdItemsDeleteRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.folderId || void 0 === a.folderId) throw new c.w("folderId", "Required parameter requestParameters.folderId was null or undefined when calling v1FoldersFolderIdItemsDelete.");
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1FoldersFolderIdItemsDelete.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/folders/{folderId}/items".replace("{".concat("folderId", "}"), encodeURIComponent(String(a.folderId))),
                                    schemaPath: "/v1/folders/{folderId}/items",
                                    method: "DELETE",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            items: void 0 === a.items ? void 0 : a.items.map(s)
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdItemsDelete = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersFolderIdItemsDeleteRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdItemsGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.folderId || void 0 === a.folderId) throw new c.w("folderId", "Required parameter requestParameters.folderId was null or undefined when calling v1FoldersFolderIdItemsGet.");
                                return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                    path: "/v1/folders/{folderId}/items".replace("{".concat("folderId", "}"), encodeURIComponent(String(a.folderId))),
                                    schemaPath: "/v1/folders/{folderId}/items",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        items: (0, c.u)(a, "items") ? a.items.map(t) : void 0,
                                        nextCursor: (0, c.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                        prevCursor: (0, c.u)(a, "prevCursor") ? a.prevCursor : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdItemsGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersFolderIdItemsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdItemsPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.folderId || void 0 === a.folderId) throw new c.w("folderId", "Required parameter requestParameters.folderId was null or undefined when calling v1FoldersFolderIdItemsPost.");
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1FoldersFolderIdItemsPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/folders/{folderId}/items".replace("{".concat("folderId", "}"), encodeURIComponent(String(a.folderId))),
                                    schemaPath: "/v1/folders/{folderId}/items",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            items: void 0 === a.items ? void 0 : a.items.map(s)
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdItemsPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersFolderIdItemsPostRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdPatchRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.folderId || void 0 === a.folderId) throw new c.w("folderId", "Required parameter requestParameters.folderId was null or undefined when calling v1FoldersFolderIdPatch.");
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1FoldersFolderIdPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/folders/{folderId}".replace("{".concat("folderId", "}"), encodeURIComponent(String(a.folderId))),
                                    schemaPath: "/v1/folders/{folderId}",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1FoldersFolderIdPatch = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersFolderIdPatchRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1FoldersGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.groupId && (d.groupId = a.groupId), e = {}, [4, this.request({
                                    path: "/v1/folders",
                                    schemaPath: "/v1/folders",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        folders: (0, c.u)(a, "folders") ? a.folders.map(r) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1FoldersGet = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1FoldersPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1FoldersPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/folders",
                                    schemaPath: "/v1/folders",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            parentFolderId: a.parentFolderId,
                                            groupId: a.groupId
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        folderId: (0, c.u)(a, "folderId") ? a.folderId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1FoldersPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FoldersPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._),
        Z = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v1CreationsGetAssetDetailsPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1CreationsGetAssetDetailsPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/creations/get-asset-details",
                                    schemaPath: "/v1/creations/get-asset-details",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            AssetIds: a.assetIds
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return a.map(j)
                                })]
                        }
                    })
                })
            }, b.prototype.v1CreationsGetAssetDetailsPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CreationsGetAssetDetailsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1CreationsGetAssetsGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new c.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling v1CreationsGetAssetsGet.");
                                return d = {}, void 0 !== a.assetType && (d.assetType = a.assetType), void 0 !== a.isArchived && (d.isArchived = a.isArchived), void 0 !== a.groupId && (d.groupId = a.groupId), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                    path: "/v1/creations/get-assets",
                                    schemaPath: "/v1/creations/get-assets",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        previousPageCursor: (0, c.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, c.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, c.u)(a, "data") ? a.data.map(k) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1CreationsGetAssetsGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1CreationsGetAssetsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1GetCommissionRatesGetRaw = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return b = {}, d = {}, [4, this.request({
                                    path: "/v1/get-commission-rates",
                                    schemaPath: "/v1/get-commission-rates",
                                    method: "GET",
                                    headers: d,
                                    query: b
                                }, a)];
                            case 1:
                                return e = f.sent(), [2, new c.H(e, function(a) {
                                    return a.map(n)
                                })]
                        }
                    })
                })
            }, b.prototype.v1GetCommissionRatesGet = function(a) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1GetCommissionRatesGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b
        }(c._),
        $ = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v1ItemsByCreatorGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.bundleType && (d.bundleType = a.bundleType), void 0 !== a.assetType && (d.assetType = a.assetType), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.groupId && (d.groupId = a.groupId), void 0 !== a.taxonomy && (d.taxonomy = a.taxonomy), e = {}, [4, this.request({
                                    path: "/v1/items/by-creator",
                                    schemaPath: "/v1/items/by-creator",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        items: (0, c.u)(a, "items") ? a.items.map(p) : void 0,
                                        nextCursor: (0, c.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                        prevCursor: (0, c.u)(a, "prevCursor") ? a.prevCursor : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsByCreatorGet = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsByCreatorGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsByTokenGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.tokenId || void 0 === a.tokenId) throw new c.w("tokenId", "Required parameter requestParameters.tokenId was null or undefined when calling v1ItemsByTokenGet.");
                                if (null === a.limit || void 0 === a.limit) throw new c.w("limit", "Required parameter requestParameters.limit was null or undefined when calling v1ItemsByTokenGet.");
                                return d = {}, void 0 !== a.tokenId && (d.tokenId = a.tokenId), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                    path: "/v1/items/by-token",
                                    schemaPath: "/v1/items/by-token",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        items: (0, c.u)(a, "items") ? a.items.map(p) : void 0,
                                        nextCursor: (0, c.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                        prevCursor: (0, c.u)(a, "prevCursor") ? a.prevCursor : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsByTokenGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsByTokenGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsCategoriesBatchPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1ItemsCategoriesBatchPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/items/categories/batch",
                                    schemaPath: "/v1/items/categories/batch",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            targets: void 0 === a.targets ? void 0 : a.targets.map(x)
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        itemCategories: (0, c.u)(a, "itemCategories") ? a.itemCategories.map(G) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsCategoriesBatchPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsCategoriesBatchPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsCategoriesGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.categoryDomain && (d.categoryDomain = a.categoryDomain), e = {}, [4, this.request({
                                    path: "/v1/items/categories",
                                    schemaPath: "/v1/items/categories",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        categoriesVersionId: (0, c.u)(a, "categoriesVersionId") ? a.categoriesVersionId : void 0,
                                        categories: (0, c.u)(a, "categories") ? a.categories.map(F) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsCategoriesGet = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsCategoriesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.itemType || void 0 === a.itemType) throw new c.w("itemType", "Required parameter requestParameters.itemType was null or undefined when calling v1ItemsGet.");
                                if (null === a.itemId || void 0 === a.itemId) throw new c.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling v1ItemsGet.");
                                return d = {}, void 0 !== a.itemType && (d.itemType = a.itemType), void 0 !== a.itemId && (d.itemId = a.itemId), e = {}, [4, this.request({
                                    path: "/v1/items",
                                    schemaPath: "/v1/items",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        item: (0, c.u)(a, "item") ? p(a.item) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsPriceFloorGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.collectibleItemType || void 0 === a.collectibleItemType) throw new c.w("collectibleItemType", "Required parameter requestParameters.collectibleItemType was null or undefined when calling v1ItemsPriceFloorGet.");
                                if (null === a.creationType || void 0 === a.creationType) throw new c.w("creationType", "Required parameter requestParameters.creationType was null or undefined when calling v1ItemsPriceFloorGet.");
                                if (null === a.isPbr || void 0 === a.isPbr) throw new c.w("isPbr", "Required parameter requestParameters.isPbr was null or undefined when calling v1ItemsPriceFloorGet.");
                                if (null === a.isEmissive || void 0 === a.isEmissive) throw new c.w("isEmissive", "Required parameter requestParameters.isEmissive was null or undefined when calling v1ItemsPriceFloorGet.");
                                return d = {}, void 0 !== a.collectibleItemType && (d.collectibleItemType = a.collectibleItemType), void 0 !== a.creationType && (d.creationType = a.creationType), void 0 !== a.isPbr && (d.isPbr = a.isPbr), void 0 !== a.isEmissive && (d.isEmissive = a.isEmissive), void 0 !== a.assetType && (d.assetType = a.assetType), void 0 !== a.bundleType && (d.bundleType = a.bundleType), void 0 !== a.categoryId && (d.categoryId = a.categoryId), e = {}, [4, this.request({
                                    path: "/v1/items/price-floor",
                                    schemaPath: "/v1/items/price-floor",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        priceFloor: (0, c.u)(a, "priceFloor") ? a.priceFloor : void 0,
                                        paidItemPublishingFee: (0, c.u)(a, "paidItemPublishingFee") ? J(a.paidItemPublishingFee) : void 0,
                                        freeItemPublishingFee: (0, c.u)(a, "freeItemPublishingFee") ? J(a.freeItemPublishingFee) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsPriceFloorGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsPriceFloorGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsSearchPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1ItemsSearchPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/items/search",
                                    schemaPath: "/v1/items/search",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            query: a.query,
                                            groupId: a.groupId,
                                            assetTypes: a.assetTypes,
                                            isArchived: a.isArchived,
                                            cursor: a.cursor,
                                            limit: a.limit
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        items: (0, c.u)(a, "items") ? a.items.map(p) : void 0,
                                        totalResults: (0, c.u)(a, "totalResults") ? a.totalResults : void 0,
                                        nextCursor: (0, c.u)(a, "nextCursor") ? a.nextCursor : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsSearchPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsSearchPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1ItemsUploadFeeGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.bundleType && (d.bundleType = a.bundleType), void 0 !== a.assetType && (d.assetType = a.assetType), e = {}, [4, this.request({
                                    path: "/v1/items/upload-fee",
                                    schemaPath: "/v1/items/upload-fee",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        canAfford: (0, c.u)(a, "canAfford") ? a.canAfford : void 0,
                                        price: (0, c.u)(a, "price") ? a.price : void 0,
                                        balance: (0, c.u)(a, "balance") ? a.balance : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1ItemsUploadFeeGet = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1ItemsUploadFeeGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._),
        _ = {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        },
        aa = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v1AssetTypesAssetTypeAgentsGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new c.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling v1AssetTypesAssetTypeAgentsGet.");
                                if (null === a.actionType || void 0 === a.actionType) throw new c.w("actionType", "Required parameter requestParameters.actionType was null or undefined when calling v1AssetTypesAssetTypeAgentsGet.");
                                if (null === a.agentType || void 0 === a.agentType) throw new c.w("agentType", "Required parameter requestParameters.agentType was null or undefined when calling v1AssetTypesAssetTypeAgentsGet.");
                                return d = {}, void 0 !== a.actionType && (d.ActionType = a.actionType), void 0 !== a.agentType && (d.AgentType = a.agentType), e = {}, [4, this.request({
                                    path: "/v1/asset-types/{assetType}/agents".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/asset-types/{assetType}/agents",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        agents: (0, c.u)(a, "agents") ? a.agents.map(i) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetTypesAssetTypeAgentsGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetTypesAssetTypeAgentsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PermissionsActionAllowedForItemTypeGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.action || void 0 === a.action) throw new c.w("action", "Required parameter requestParameters.action was null or undefined when calling v1PermissionsActionAllowedForItemTypeGet.");
                                return d = {}, void 0 !== a.action && (d.action = a.action), void 0 !== a.groupId && (d.groupId = a.groupId), void 0 !== a.assetType && (d.assetType = a.assetType), void 0 !== a.bundleType && (d.bundleType = a.bundleType), void 0 !== a.lookType && (d.lookType = a.lookType), void 0 !== a.trustedCreatorCheck && (d.trustedCreatorCheck = a.trustedCreatorCheck), e = {}, [4, this.request({
                                    path: "/v1/permissions/action-allowed-for-item-type",
                                    schemaPath: "/v1/permissions/action-allowed-for-item-type",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        isActionAllowed: (0, c.u)(a, "isActionAllowed") ? a.isActionAllowed : void 0,
                                        metadataPermissions: (0, c.u)(a, "metadataPermissions") ? a.metadataPermissions : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PermissionsActionAllowedForItemTypeGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PermissionsActionAllowedForItemTypeGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PermissionsGroupsGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.action || void 0 === a.action) throw new c.w("action", "Required parameter requestParameters.action was null or undefined when calling v1PermissionsGroupsGet.");
                                return d = {}, void 0 !== a.action && (d.action = a.action), e = {}, [4, this.request({
                                    path: "/v1/permissions/groups",
                                    schemaPath: "/v1/permissions/groups",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        allowedGroups: (0, c.u)(a, "allowedGroups") ? a.allowedGroups.map(v) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PermissionsGroupsGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PermissionsGroupsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PermissionsItemTypesGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.action || void 0 === a.action) throw new c.w("action", "Required parameter requestParameters.action was null or undefined when calling v1PermissionsItemTypesGet.");
                                if (null === a.targetTypes || void 0 === a.targetTypes) throw new c.w("targetTypes", "Required parameter requestParameters.targetTypes was null or undefined when calling v1PermissionsItemTypesGet.");
                                return d = {}, void 0 !== a.action && (d.action = a.action), a.targetTypes && (d.targetTypes = a.targetTypes), e = {}, [4, this.request({
                                    path: "/v1/permissions/item-types",
                                    schemaPath: "/v1/permissions/item-types",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return null == a ? a : {
                                        allowedAssetTypes: (0, c.u)(a, "allowedAssetTypes") ? a.allowedAssetTypes : void 0,
                                        allowedBundleTypes: (0, c.u)(a, "allowedBundleTypes") ? a.allowedBundleTypes : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PermissionsItemTypesGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PermissionsItemTypesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._),
        ab = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v1PreferencesPublishingDeleteRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.groupId && (d.groupId = a.groupId), e = {}, [4, this.request({
                                    path: "/v1/preferences/publishing",
                                    schemaPath: "/v1/preferences/publishing",
                                    method: "DELETE",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingDelete = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PreferencesPublishingDeleteRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.groupId && (d.groupId = a.groupId), e = {}, [4, this.request({
                                    path: "/v1/preferences/publishing",
                                    schemaPath: "/v1/preferences/publishing",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return K(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingGet = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PreferencesPublishingGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingPatchRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1PreferencesPublishingPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/preferences/publishing",
                                    schemaPath: "/v1/preferences/publishing",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorUserId: a.creatorUserId,
                                            creatorGroupId: a.creatorGroupId,
                                            publishingType: a.publishingType,
                                            saleLocationType: a.saleLocationType,
                                            places: a.places,
                                            priceInRobux: a.priceInRobux,
                                            priceOffset: a.priceOffset,
                                            isFree: a.isFree,
                                            enableRegionalPricing: a.enableRegionalPricing,
                                            isRentalOptIn: a.isRentalOptIn,
                                            autoPublishEnabled: a.autoPublishEnabled
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return K(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingPatch = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PreferencesPublishingPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingPostRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new c.w("request", "Required parameter requestParameters.request was null or undefined when calling v1PreferencesPublishingPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/preferences/publishing",
                                    schemaPath: "/v1/preferences/publishing",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorUserId: a.creatorUserId,
                                            creatorGroupId: a.creatorGroupId,
                                            publishingType: a.publishingType,
                                            saleLocationType: a.saleLocationType,
                                            places: a.places,
                                            priceInRobux: a.priceInRobux,
                                            priceOffset: a.priceOffset,
                                            isFree: a.isFree,
                                            enableRegionalPricing: a.enableRegionalPricing,
                                            isRentalOptIn: a.isRentalOptIn,
                                            autoPublishEnabled: a.autoPublishEnabled
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return K(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1PreferencesPublishingPost = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PreferencesPublishingPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._);
    a.s(["$", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2
    }, "A", 0, {
        NUMBER_10: 10,
        NUMBER_25: 25,
        NUMBER_50: 50,
        NUMBER_100: 100
    }, "B", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3
    }, "C", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5,
        NUMBER_6: 6,
        NUMBER_7: 7,
        NUMBER_8: 8,
        NUMBER_9: 9,
        NUMBER_10: 10,
        NUMBER_11: 11,
        NUMBER_12: 12,
        NUMBER_13: 13,
        NUMBER_16: 16,
        NUMBER_17: 17,
        NUMBER_18: 18,
        NUMBER_19: 19,
        NUMBER_21: 21,
        NUMBER_22: 22,
        NUMBER_24: 24,
        NUMBER_25: 25,
        NUMBER_26: 26,
        NUMBER_27: 27,
        NUMBER_28: 28,
        NUMBER_29: 29,
        NUMBER_30: 30,
        NUMBER_31: 31,
        NUMBER_32: 32,
        NUMBER_33: 33,
        NUMBER_34: 34,
        NUMBER_35: 35,
        NUMBER_37: 37,
        NUMBER_38: 38,
        NUMBER_39: 39,
        NUMBER_40: 40,
        NUMBER_41: 41,
        NUMBER_42: 42,
        NUMBER_43: 43,
        NUMBER_44: 44,
        NUMBER_45: 45,
        NUMBER_46: 46,
        NUMBER_47: 47,
        NUMBER_48: 48,
        NUMBER_49: 49,
        NUMBER_50: 50,
        NUMBER_51: 51,
        NUMBER_52: 52,
        NUMBER_53: 53,
        NUMBER_54: 54,
        NUMBER_55: 55,
        NUMBER_56: 56,
        NUMBER_59: 59,
        NUMBER_60: 60,
        NUMBER_61: 61,
        NUMBER_62: 62,
        NUMBER_63: 63,
        NUMBER_64: 64,
        NUMBER_65: 65,
        NUMBER_66: 66,
        NUMBER_67: 67,
        NUMBER_68: 68,
        NUMBER_69: 69,
        NUMBER_70: 70,
        NUMBER_71: 71,
        NUMBER_72: 72,
        NUMBER_73: 73,
        NUMBER_74: 74,
        NUMBER_75: 75,
        NUMBER_76: 76,
        NUMBER_77: 77,
        NUMBER_78: 78,
        NUMBER_79: 79,
        NUMBER_80: 80,
        NUMBER_81: 81,
        NUMBER_82: 82,
        NUMBER_83: 83,
        NUMBER_84: 84,
        NUMBER_85: 85,
        NUMBER_86: 86,
        NUMBER_87: 87,
        NUMBER_88: 88,
        NUMBER_89: 89,
        NUMBER_90: 90,
        NUMBER_91: 91,
        NUMBER_92: 92,
        NUMBER_93: 93,
        NUMBER_94: 94
    }, "D", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }, "E", 0, Z, "G", 0, U, "H", 0, V, "J", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }, "K", 0, B, "L", 0, Y, "M", 0, ab, "N", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2
    }, "O", 0, C, "R", 0, W, "S", 0, N, "T", 0, aa, "U", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }, "V", 0, D, "W", 0, {
        Unknown: "Unknown",
        ReviewPending: "ReviewPending",
        Moderated: "Moderated",
        ReviewApproved: "ReviewApproved",
        OnSale: "OnSale",
        OffSale: "OffSale",
        DelayedRelease: "DelayedRelease",
        Free: "Free"
    }, "X", 0, {
        Unknown: "Unknown",
        Asset: "Asset",
        Bundle: "Bundle",
        IecToken: "IECToken",
        Folder: "Folder"
    }, "Y", 0, w, "Z", 0, O, "_", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5,
        NUMBER_6: 6
    }, "a", 0, S, "b", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5,
        NUMBER_6: 6,
        NUMBER_7: 7,
        NUMBER_8: 8,
        NUMBER_9: 9,
        NUMBER_10: 10,
        NUMBER_11: 11,
        NUMBER_12: 12,
        NUMBER_13: 13,
        NUMBER_16: 16,
        NUMBER_17: 17,
        NUMBER_18: 18,
        NUMBER_19: 19,
        NUMBER_21: 21,
        NUMBER_22: 22,
        NUMBER_24: 24,
        NUMBER_25: 25,
        NUMBER_26: 26,
        NUMBER_27: 27,
        NUMBER_28: 28,
        NUMBER_29: 29,
        NUMBER_30: 30,
        NUMBER_31: 31,
        NUMBER_32: 32,
        NUMBER_33: 33,
        NUMBER_34: 34,
        NUMBER_35: 35,
        NUMBER_37: 37,
        NUMBER_38: 38,
        NUMBER_39: 39,
        NUMBER_40: 40,
        NUMBER_41: 41,
        NUMBER_42: 42,
        NUMBER_43: 43,
        NUMBER_44: 44,
        NUMBER_45: 45,
        NUMBER_46: 46,
        NUMBER_47: 47,
        NUMBER_48: 48,
        NUMBER_49: 49,
        NUMBER_50: 50,
        NUMBER_51: 51,
        NUMBER_52: 52,
        NUMBER_53: 53,
        NUMBER_54: 54,
        NUMBER_55: 55,
        NUMBER_56: 56,
        NUMBER_59: 59,
        NUMBER_60: 60,
        NUMBER_61: 61,
        NUMBER_62: 62,
        NUMBER_63: 63,
        NUMBER_64: 64,
        NUMBER_65: 65,
        NUMBER_66: 66,
        NUMBER_67: 67,
        NUMBER_68: 68,
        NUMBER_69: 69,
        NUMBER_70: 70,
        NUMBER_71: 71,
        NUMBER_72: 72,
        NUMBER_73: 73,
        NUMBER_74: 74,
        NUMBER_75: 75,
        NUMBER_76: 76,
        NUMBER_77: 77,
        NUMBER_78: 78,
        NUMBER_79: 79,
        NUMBER_80: 80,
        NUMBER_81: 81,
        NUMBER_82: 82,
        NUMBER_83: 83,
        NUMBER_84: 84,
        NUMBER_85: 85,
        NUMBER_86: 86,
        NUMBER_87: 87,
        NUMBER_88: 88,
        NUMBER_89: 89,
        NUMBER_90: 90,
        NUMBER_91: 91,
        NUMBER_92: 92
    }, "c", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2
    }, "d", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3
    }, "e", 0, {
        Unknown: "Unknown",
        Body: "Body",
        DynamicHead: "DynamicHead",
        Shoes: "Shoes",
        AvatarAnimations: "AvatarAnimations"
    }, "f", 0, Q, "g", 0, P, "h", 0, T, "j", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5,
        NUMBER_6: 6
    }, "k", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2
    }, "l", 0, $, "m", 0, R, "o", 0, z, "p", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }, "q", 0, A, "r", 0, _, "s", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2
    }, "t", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5,
        NUMBER_6: 6,
        NUMBER_7: 7,
        NUMBER_8: 8,
        NUMBER_9: 9,
        NUMBER_10: 10,
        NUMBER_11: 11,
        NUMBER_12: 12,
        NUMBER_13: 13,
        NUMBER_16: 16,
        NUMBER_17: 17,
        NUMBER_18: 18,
        NUMBER_19: 19,
        NUMBER_21: 21,
        NUMBER_22: 22,
        NUMBER_24: 24,
        NUMBER_25: 25,
        NUMBER_26: 26,
        NUMBER_27: 27,
        NUMBER_28: 28,
        NUMBER_29: 29,
        NUMBER_30: 30,
        NUMBER_31: 31,
        NUMBER_32: 32,
        NUMBER_33: 33,
        NUMBER_34: 34,
        NUMBER_35: 35,
        NUMBER_37: 37,
        NUMBER_38: 38,
        NUMBER_39: 39,
        NUMBER_40: 40,
        NUMBER_41: 41,
        NUMBER_42: 42,
        NUMBER_43: 43,
        NUMBER_44: 44,
        NUMBER_45: 45,
        NUMBER_46: 46,
        NUMBER_47: 47,
        NUMBER_48: 48,
        NUMBER_49: 49,
        NUMBER_50: 50,
        NUMBER_51: 51,
        NUMBER_52: 52,
        NUMBER_53: 53,
        NUMBER_54: 54,
        NUMBER_55: 55,
        NUMBER_56: 56,
        NUMBER_59: 59,
        NUMBER_60: 60,
        NUMBER_61: 61,
        NUMBER_62: 62,
        NUMBER_63: 63,
        NUMBER_64: 64,
        NUMBER_65: 65,
        NUMBER_66: 66,
        NUMBER_67: 67,
        NUMBER_68: 68,
        NUMBER_69: 69,
        NUMBER_70: 70,
        NUMBER_71: 71,
        NUMBER_72: 72,
        NUMBER_73: 73,
        NUMBER_74: 74,
        NUMBER_75: 75,
        NUMBER_76: 76,
        NUMBER_77: 77,
        NUMBER_78: 78,
        NUMBER_79: 79,
        NUMBER_80: 80,
        NUMBER_81: 81,
        NUMBER_82: 82,
        NUMBER_83: 83,
        NUMBER_84: 84,
        NUMBER_85: 85,
        NUMBER_86: 86,
        NUMBER_87: 87,
        NUMBER_88: 88,
        NUMBER_89: 89,
        NUMBER_90: 90,
        NUMBER_91: 91,
        NUMBER_92: 92
    }, "u", 0, X, "v", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5,
        NUMBER_6: 6,
        NUMBER_7: 7,
        NUMBER_8: 8,
        NUMBER_9: 9,
        NUMBER_10: 10,
        NUMBER_11: 11,
        NUMBER_12: 12,
        NUMBER_13: 13,
        NUMBER_16: 16,
        NUMBER_17: 17,
        NUMBER_18: 18,
        NUMBER_19: 19,
        NUMBER_21: 21,
        NUMBER_22: 22,
        NUMBER_24: 24,
        NUMBER_25: 25,
        NUMBER_26: 26,
        NUMBER_27: 27,
        NUMBER_28: 28,
        NUMBER_29: 29,
        NUMBER_30: 30,
        NUMBER_31: 31,
        NUMBER_32: 32,
        NUMBER_33: 33,
        NUMBER_34: 34,
        NUMBER_35: 35,
        NUMBER_37: 37,
        NUMBER_38: 38,
        NUMBER_39: 39,
        NUMBER_40: 40,
        NUMBER_41: 41,
        NUMBER_42: 42,
        NUMBER_43: 43,
        NUMBER_44: 44,
        NUMBER_45: 45,
        NUMBER_46: 46,
        NUMBER_47: 47,
        NUMBER_48: 48,
        NUMBER_49: 49,
        NUMBER_50: 50,
        NUMBER_51: 51,
        NUMBER_52: 52,
        NUMBER_53: 53,
        NUMBER_54: 54,
        NUMBER_55: 55,
        NUMBER_56: 56,
        NUMBER_59: 59,
        NUMBER_60: 60,
        NUMBER_61: 61,
        NUMBER_62: 62,
        NUMBER_63: 63,
        NUMBER_64: 64,
        NUMBER_65: 65,
        NUMBER_66: 66,
        NUMBER_67: 67,
        NUMBER_68: 68,
        NUMBER_69: 69,
        NUMBER_70: 70,
        NUMBER_71: 71,
        NUMBER_72: 72,
        NUMBER_73: 73,
        NUMBER_74: 74,
        NUMBER_75: 75,
        NUMBER_76: 76,
        NUMBER_77: 77,
        NUMBER_78: 78,
        NUMBER_79: 79,
        NUMBER_80: 80,
        NUMBER_81: 81,
        NUMBER_82: 82,
        NUMBER_83: 83,
        NUMBER_84: 84,
        NUMBER_85: 85,
        NUMBER_86: 86,
        NUMBER_87: 87,
        NUMBER_88: 88,
        NUMBER_89: 89,
        NUMBER_90: 90,
        NUMBER_91: 91,
        NUMBER_92: 92
    }, "w", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }, "x", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4,
        NUMBER_5: 5
    }, "y", 0, E, "z", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }], 195520);
    var ac = a.i(272593);
    let ad = new class {
        checkItemConfigurationAccess(a, b) {
            let c = {
                targetType: a ? O.NUMBER_1 : O.NUMBER_0,
                targetId: b
            };
            return this.collectiblesApi.v1CollectiblesCheckItemConfigurationAccessGet(c)
        }
        checkItemPublishAccess(a, b, c) {
            let d = {
                targetType: a ? P.NUMBER_1 : P.NUMBER_0,
                targetId: b,
                publishingType: c ? Q.NUMBER_1 : Q.NUMBER_2
            };
            return this.collectiblesApi.v1CollectiblesCheckItemPublishAccessGet(d)
        }
        delistItem(a, b) {
            let c = {
                targetType: a ? X.NUMBER_1 : X.NUMBER_0,
                targetId: b
            };
            return this.delistingApi.v1DelistItemPost(c)
        }
        getCollectiblesMetadata() {
            return this.collectiblesApi.v1CollectiblesMetadataGet()
        }
        getCollectibleCommissionRates() {
            return this.collectiblesApi.v1CollectiblesCommissionRatesGet()
        }
        getCollectiblePublishingFees(a, b, c, d, e, f, g) {
            let h = {
                targetType: a ? T.NUMBER_1 : T.NUMBER_0,
                targetID: b,
                quantity: c,
                publishingType: 1 === d ? V.NUMBER_1 : V.NUMBER_2,
                saleLocation: e,
                resaleRestriction: f ? U.NUMBER_1 : U.NUMBER_2,
                isFree: g
            };
            return this.collectiblesApi.v1CollectiblesPublishingFeesGet(h)
        }
        getPriceFloor(a, b, c) {
            let d = {
                targetType: b ? R.NUMBER_1 : R.NUMBER_0,
                targetId: a,
                publishingType: c ? S.NUMBER_1 : S.NUMBER_2
            };
            return this.collectiblesApi.v1CollectiblesPriceFloorGet(d)
        }
        updateCollectibleItemDisplayInfo(a, b, c, d) {
            let e = {
                targetType: a ? E.NUMBER_1 : E.NUMBER_0,
                targetId: b.toString(),
                name: c,
                description: d
            };
            return this.collectiblesApi.v1CollectiblesUpdateItemDisplayInformationPatch({
                request: e
            })
        }
        bulkUpdateCollectible(a, b, c, d) {
            return this.collectiblesApi.v1CollectiblesBulkUpdatePatch({
                request: {
                    idempotencyKey: a,
                    groupId: b,
                    updateTargets: {
                        assetType: c
                    },
                    updatePayload: {
                        rentalOptIn: d
                    }
                }
            })
        }
        publishCollectible(a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u) {
            let v = {
                idempotencyToken: a,
                targetId: b,
                targetType: c ? z.NUMBER_1 : z.NUMBER_0,
                publishingType: d ? A.NUMBER_1 : A.NUMBER_2,
                agreedPublishingFee: e,
                creatorUserId: f,
                creatorGroupId: g,
                publisherUserId: h,
                quantity: i,
                quantityLimitPerUser: j,
                resaleRestriction: k ? B.NUMBER_1 : B.NUMBER_2,
                priceInRobux: l,
                priceOffset: m,
                isFree: n,
                saleLocationConfiguration: o,
                name: p,
                description: q,
                onSaleTime: null != r ? r : void 0,
                offSaleTime: null != s ? s : void 0,
                optOutFromRegionalPricing: null != t && t,
                agreementId: u
            };
            return this.collectiblesApi.v1CollectiblesPost({
                request: v
            })
        }
        updateCollectibleInformation(a, b, c, d, e, f, g, h, i, j, k) {
            let l = {
                saleLocationConfiguration: b,
                saleStatus: c ? C.NUMBER_0 : C.NUMBER_1,
                quantityLimitPerUser: d,
                resaleRestriction: e ? D.NUMBER_1 : D.NUMBER_2,
                priceInRobux: f,
                priceOffset: g,
                isFree: h,
                onSaleTime: null != i ? i : void 0,
                offSaleTime: null != j ? j : void 0,
                optOutFromRegionalPricing: null != k && k
            };
            return this.collectiblesApi.v1CollectiblesCollectibleItemIdPatch({
                collectibleItemId: a,
                updateCollectibleItemRequest: l
            })
        }
        cancelScheduledSaleStatus(a) {
            return this.collectiblesApi.v1CollectiblesCollectibleItemIdSaleScheduleDelete({
                collectibleItemId: a
            })
        }
        getCreations(a, b, c, d, e) {
            return this.itemConfigurationApi.v1CreationsGetAssetsGet({
                assetType: a,
                isArchived: b,
                groupId: c,
                limit: d,
                cursor: e
            })
        }
        getAllowedAssetTypes(a, b) {
            return this.permissionsApi.v1PermissionsItemTypesGet({
                action: a,
                targetTypes: b
            })
        }
        isActionAllowedForItemType(a, b, c, d, e) {
            return this.permissionsApi.v1PermissionsActionAllowedForItemTypeGet({
                action: a,
                groupId: b,
                assetType: c,
                bundleType: d,
                trustedCreatorCheck: e
            })
        }
        async getItemUploadFee(a, b) {
            return this.marketplaceItemApi.v1ItemsUploadFeeGet({
                assetType: a,
                bundleType: b
            })
        }
        async getPriceFloorFromVariables(a, b, c, d, e, f) {
            let g = arguments.length > 6 && void 0 !== arguments[6] && arguments[6];
            return this.marketplaceItemApi.v1ItemsPriceFloorGet({
                collectibleItemType: a,
                creationType: b,
                isPbr: c,
                isEmissive: g,
                assetType: d,
                bundleType: e,
                categoryId: f
            })
        }
        getItem(a, b) {
            let c = {
                itemType: a ? _.NUMBER_1 : _.NUMBER_0,
                itemId: b
            };
            return this.marketplaceItemApi.v1ItemsGet(c)
        }
        getItemsByCreator(a, b, c, d, e, f) {
            return this.marketplaceItemApi.v1ItemsByCreatorGet({
                limit: a,
                cursor: b,
                groupId: c,
                bundleType: d,
                assetType: e,
                taxonomy: f
            })
        }
        getItemCategories(a) {
            return this.marketplaceItemApi.v1ItemsCategoriesGet({
                categoryDomain: a
            })
        }
        batchGetItemCategories(a) {
            let b = {
                request: {
                    targets: a.map(a => {
                        let {
                            isBundle: b,
                            itemId: c
                        } = a;
                        return {
                            targetType: b ? w.NUMBER_1 : w.NUMBER_0,
                            targetId: c.toString()
                        }
                    })
                }
            };
            return this.marketplaceItemApi.v1ItemsCategoriesBatchPost(b)
        }
        getItemsByToken(a, b, c) {
            return this.marketplaceItemApi.v1ItemsByTokenGet({
                tokenId: a,
                limit: b,
                cursor: c
            })
        }
        getRepresentativeCountries() {
            return this.collectiblesApi.v1CollectiblesRegionalPricingRepresentativeCountriesGet()
        }
        getRegionalPricingPreview(a, b, c, d, e) {
            let f = {
                targetType: a ? O.NUMBER_1 : O.NUMBER_0,
                targetId: b,
                publishingType: c ? V.NUMBER_1 : V.NUMBER_2,
                minimumPrice: d,
                priceOffset: e
            };
            return this.collectiblesApi.v1CollectiblesRegionalPricingPreviewGet(f)
        }
        getRentalPricingPreview(a, b, c, d, e, f) {
            let g = {
                targetType: a ? O.NUMBER_1 : O.NUMBER_0,
                targetId: b,
                publishingType: c ? V.NUMBER_1 : V.NUMBER_2,
                minimumPrice: d,
                priceOffset: e,
                includeRegionalPricing: f
            };
            return this.collectiblesApi.v1CollectiblesRentalPricingPreviewGet(g)
        }
        getRevenueSplit(a, b, c, d, e, f, g) {
            let h = {
                targetType: a ? O.NUMBER_1 : O.NUMBER_0,
                targetID: b,
                collectibleItemType: c ? V.NUMBER_1 : V.NUMBER_2,
                minimumPrice: d,
                priceOffset: e,
                purchasePlatform: f,
                licenseId: g
            };
            return this.collectiblesApi.v1CollectiblesRevenueSplitGet(h)
        }
        getFolder(a) {
            return this.foldersApi.v1FoldersFolderIdGet({
                folderId: a
            })
        }
        getFolders(a) {
            return this.foldersApi.v1FoldersGet({
                groupId: a
            })
        }
        getFolderItems(a, b, c) {
            return this.foldersApi.v1FoldersFolderIdItemsGet({
                folderId: a,
                cursor: b,
                limit: c
            })
        }
        createFolder(a, b, c) {
            return this.foldersApi.v1FoldersPost({
                request: {
                    name: a,
                    parentFolderId: b,
                    groupId: c
                }
            })
        }
        addItemToFolder(a, b, c) {
            return this.addItemsToFolder([a], b, c)
        }
        addItemsToFolder(a, b, c) {
            let d = {
                items: a.map(a => ({
                    id: a,
                    itemType: b
                }))
            };
            return this.foldersApi.v1FoldersFolderIdItemsPost({
                folderId: c,
                request: d
            })
        }
        removeItemFromFolder(a, b, c) {
            return this.foldersApi.v1FoldersFolderIdItemsDelete({
                folderId: c,
                request: {
                    items: [{
                        id: a,
                        itemType: b
                    }]
                }
            })
        }
        updateFolder(a, b) {
            return this.foldersApi.v1FoldersFolderIdPatch({
                folderId: a,
                request: {
                    name: b
                }
            })
        }
        deleteFolder(a) {
            return this.foldersApi.v1FoldersFolderIdDelete({
                folderId: a
            })
        }
        restockCollectible(a, b, c) {
            return this.collectiblesApi.v1CollectiblesCollectibleItemIdRestockPost({
                collectibleItemId: a,
                request: {
                    newTotalQuantity: b,
                    agreedRestockingFee: c
                }
            })
        }
        getRestockingFees(a, b) {
            return this.collectiblesApi.v1CollectiblesCollectibleItemIdRestockingFeesGet({
                collectibleItemId: a,
                additionalQuantity: b
            })
        }
        getRestockEligibility(a) {
            return this.collectiblesApi.v1CollectiblesCollectibleItemIdRestockEligibilityGet({
                collectibleItemId: a
            })
        }
        getPublishingPreferences(a) {
            return this.publishingPreferencesApi.v1PreferencesPublishingGet({
                groupId: a
            })
        }
        createPublishingPreferences(a) {
            return this.publishingPreferencesApi.v1PreferencesPublishingPost({
                request: a
            })
        }
        updatePublishingPreferences(a) {
            return this.publishingPreferencesApi.v1PreferencesPublishingPatch({
                request: a
            })
        }
        deletePublishingPreferences(a) {
            return this.publishingPreferencesApi.v1PreferencesPublishingDelete({
                groupId: a
            })
        }
        constructor() {
            (0, b._)(this, "collectiblesApi", void 0), (0, b._)(this, "delistingApi", void 0), (0, b._)(this, "itemConfigurationApi", void 0), (0, b._)(this, "marketplaceItemApi", void 0), (0, b._)(this, "permissionsApi", void 0), (0, b._)(this, "foldersApi", void 0), (0, b._)(this, "publishingPreferencesApi", void 0);
            let a = (0, ac.f)("itemconfiguration", "bedev1");
            this.collectiblesApi = new N(a), this.delistingApi = new W(a), this.itemConfigurationApi = new Z(a), this.marketplaceItemApi = new $(a), this.permissionsApi = new aa(a), this.foldersApi = new Y(a), this.publishingPreferencesApi = new ab(a)
        }
    };
    a.s(["f", 0, ad], 913893)
}]);

//# debugId=2512180e-6474-379b-7a55-ccc84960f0a5
//# sourceMappingURL=1byy_1ozqq9uu.js.map