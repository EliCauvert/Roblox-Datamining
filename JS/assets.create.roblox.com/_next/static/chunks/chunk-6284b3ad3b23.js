;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "c903b25a-85c6-9373-cee9-b8f7817291f8")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 145541, a => {
        var b = a.i(195520);
        a.s(["f", () => b.w])
    }, 110149, a => {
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
            var c;
            return null == (c = a) ? c : {
                robuxDiscountAmount: (0, b.u)(c, "robuxDiscountAmount") ? c.robuxDiscountAmount : void 0,
                robuxDiscountPercentage: (0, b.u)(c, "robuxDiscountPercentage") ? c.robuxDiscountPercentage : void 0,
                discountCampaign: (0, b.u)(c, "discountCampaign") ? c.discountCampaign : void 0,
                localizedDiscountAttribution: (0, b.u)(c, "localizedDiscountAttribution") ? c.localizedDiscountAttribution : void 0
            }
        }

        function h(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                detailPageLink: (0, b.u)(c, "detailPageLink") ? c.detailPageLink : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function i(a, c) {
            return null == a ? a : {
                seconds: (0, b.u)(a, "seconds") ? a.seconds : void 0,
                nanos: (0, b.u)(a, "nanos") ? a.nanos : void 0
            }
        }

        function j(a) {
            var c, d, e;
            return null == (c = a) ? c : {
                collectibleItemId: (0, b.u)(c, "collectibleItemId") ? c.collectibleItemId : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
                itemType: (0, b.u)(c, "itemType") ? c.itemType : void 0,
                itemRestrictions: (0, b.u)(c, "itemRestrictions") ? c.itemRestrictions : void 0,
                creatorHasVerifiedBadge: (0, b.u)(c, "creatorHasVerifiedBadge") ? c.creatorHasVerifiedBadge : void 0,
                creatorType: (0, b.u)(c, "creatorType") ? c.creatorType : void 0,
                itemTargetId: (0, b.u)(c, "itemTargetId") ? c.itemTargetId : void 0,
                itemTargetType: (0, b.u)(c, "itemTargetType") ? c.itemTargetType : void 0,
                creatorId: (0, b.u)(c, "creatorId") ? c.creatorId : void 0,
                creatorName: (0, b.u)(c, "creatorName") ? c.creatorName : void 0,
                price: (0, b.u)(c, "price") ? c.price : void 0,
                lowestPrice: (0, b.u)(c, "lowestPrice") ? c.lowestPrice : void 0,
                hasResellers: (0, b.u)(c, "hasResellers") ? c.hasResellers : void 0,
                unitsAvailableForConsumption: (0, b.u)(c, "unitsAvailableForConsumption") ? c.unitsAvailableForConsumption : void 0,
                offSaleDeadline: (0, b.u)(c, "offSaleDeadline") ? new Date(c.offSaleDeadline) : void 0,
                assetStock: (0, b.u)(c, "assetStock") ? c.assetStock : void 0,
                errorCode: (0, b.u)(c, "errorCode") ? c.errorCode : void 0,
                saleLocationType: (0, b.u)(c, "saleLocationType") ? c.saleLocationType : void 0,
                universeIds: (0, b.u)(c, "universeIds") ? c.universeIds : void 0,
                experiences: (0, b.u)(c, "experiences") ? null === c.experiences ? null : c.experiences.map(h) : void 0,
                sales: (0, b.u)(c, "sales") ? c.sales : void 0,
                lowestResalePrice: (0, b.u)(c, "lowestResalePrice") ? c.lowestResalePrice : void 0,
                quantityLimitPerUser: (0, b.u)(c, "quantityLimitPerUser") ? c.quantityLimitPerUser : void 0,
                lowestAvailableResaleProductId: (0, b.u)(c, "lowestAvailableResaleProductId") ? c.lowestAvailableResaleProductId : void 0,
                lowestAvailableResaleItemInstanceId: (0, b.u)(c, "lowestAvailableResaleItemInstanceId") ? c.lowestAvailableResaleItemInstanceId : void 0,
                resaleRestriction: (0, b.u)(c, "resaleRestriction") ? c.resaleRestriction : void 0,
                productSaleStatus: (0, b.u)(c, "productSaleStatus") ? c.productSaleStatus : void 0,
                productTargetId: (0, b.u)(c, "productTargetId") ? c.productTargetId : void 0,
                scheduledRelease: (0, b.u)(c, "scheduledRelease") ? null == (d = c.scheduledRelease) ? d : {
                    onSaleTime: (0, b.u)(d, "onSaleTime") ? i(d.onSaleTime) : void 0,
                    offSaleTime: (0, b.u)(d, "offSaleTime") ? i(d.offSaleTime) : void 0
                } : void 0,
                discountInformation: (0, b.u)(c, "discountInformation") ? null == (e = c.discountInformation) ? e : {
                    originalPrice: (0, b.u)(e, "originalPrice") ? e.originalPrice : void 0,
                    totalDiscountPercentage: (0, b.u)(e, "totalDiscountPercentage") ? e.totalDiscountPercentage : void 0,
                    totalDiscountAmount: (0, b.u)(e, "totalDiscountAmount") ? e.totalDiscountAmount : void 0,
                    discounts: (0, b.u)(e, "discounts") ? null === e.discounts ? null : e.discounts.map(g) : void 0
                } : void 0,
                itemStatus: (0, b.u)(c, "itemStatus") ? null === c.itemStatus ? null : c.itemStatus.map(f) : void 0,
                totalRestockedQuantity: (0, b.u)(c, "totalRestockedQuantity") ? c.totalRestockedQuantity : void 0,
                lastRestockedTime: (0, b.u)(c, "lastRestockedTime") ? c.lastRestockedTime : void 0
            }
        }
        var k = function(a) {
            function f() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function d() {
                    this.constructor = a
                }
                c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
            }(f, a), f.prototype.marketplaceItemsGetCollectibleItemsDetailsRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.marketplaceItemsGetCollectibleItemsDetailsRequest || void 0 === a.marketplaceItemsGetCollectibleItemsDetailsRequest) throw new b.w("marketplaceItemsGetCollectibleItemsDetailsRequest", "Required parameter requestParameters.marketplaceItemsGetCollectibleItemsDetailsRequest was null or undefined when calling marketplaceItemsGetCollectibleItemsDetails.");
                                return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/items/details",
                                    schemaPath: "/v1/items/details",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            itemIds: a.itemIds
                                        }
                                    }(a.marketplaceItemsGetCollectibleItemsDetailsRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return a.map(j)
                                })]
                        }
                    })
                })
            }, f.prototype.marketplaceItemsGetCollectibleItemsDetails = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.marketplaceItemsGetCollectibleItemsDetailsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f
        }(b._);
        a.s(["A", 0, {
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3
        }, "C", 0, {
            NUMBER_1: 1,
            NUMBER_2: 2
        }, "Q", 0, {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        }, "n", 0, k, "q", 0, {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3,
            NUMBER_4: 4
        }])
    }, 799972, a => {
        var b = a.i(317143),
            c = a.i(671376);
        let {
            docs: d
        } = a.i(829425).f, e = {
            [c.f.Decal]: b.s.Decal,
            [c.f.Audio]: b.s.Audio,
            [c.f.Video]: b.s.Video,
            [c.f.TShirt]: b.s.Tshirt,
            [c.f.Shirt]: b.s.Shirt,
            [c.f.Pants]: b.s.Pants,
            [c.f.AvatarBackground]: b.s.AvatarBackground,
            [c.f.TextDocument]: b.s.TextDocument
        }, f = {
            [c.f.Decal]: "Message.DecalResolutionLimits",
            [c.f.Audio]: "Message.AudioLimits",
            [c.f.AvatarBackground]: "Message.AvatarBackgroundUploadRequirements"
        }, g = [c.f.Shirt, c.f.Pants, c.f.Video, c.f.TShirt, c.f.AvatarBackground], h = [c.f.Audio, c.f.Video];
        a.s(["D", 0, a => {
            switch (a) {
                case c.f.Decal:
                case c.f.TShirt:
                case c.f.Shirt:
                case c.f.Pants:
                case c.f.Audio:
                case c.f.AvatarBackground:
                case c.f.TextDocument:
                    return 20;
                case c.f.Video:
                    return 30;
                default:
                    return 0
            }
        }, "S", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            switch (a) {
                case c.f.Audio:
                case c.f.Decal:
                case c.f.Video:
                case c.f.TShirt:
                case c.f.Shirt:
                case c.f.Pants:
                case c.f.AvatarBackground:
                    return !0;
                case c.f.TextDocument:
                    return b;
                default:
                    return !1
            }
        }, "_", 0, a => a === c.f.Video ? 300 : null, "b", 0, h, "g", 0, f, "j", 0, a => {
            switch (a) {
                case c.f.TShirt:
                case c.f.Shirt:
                case c.f.Pants:
                    return !0;
                default:
                    return !1
            }
        }, "k", 0, g, "l", 0, a => {
            switch (a) {
                case c.f.Decal:
                case c.f.TShirt:
                case c.f.Shirt:
                case c.f.Pants:
                case c.f.AvatarBackground:
                    return ["jpg", "png", "tga", "bmp"];
                case c.f.Audio:
                    return ["mp3", "ogg", "flac", "wav"];
                case c.f.Video:
                    return ["mp4", "mov"];
                case c.f.TextDocument:
                    return ["md", "txt"];
                default:
                    return []
            }
        }, "r", 0, e, "t", 0, a => a === c.f.Video ? "4096x2160" : null, "z", 0, a => {
            switch (a) {
                case c.f.Decal:
                    return d.getDecalReferenceUrl();
                case c.f.TShirt:
                case c.f.Shirt:
                case c.f.Pants:
                    return d.getClassicClothingUrl();
                case c.f.Audio:
                    return d.getAudioAssetsUrl();
                case c.f.Video:
                    return d.getAssetsUrl();
                case c.f.AvatarBackground:
                    return d.getAvatarItemsUrl();
                case c.f.TextDocument:
                    return d.getAssetsUrl();
                default:
                    return ""
            }
        }])
    }, 877109, a => {
        var b, c = a.i(195520),
            d = a.i(110149),
            e = a.i(913893),
            f = a.i(145541),
            g = a.i(182853),
            h = a.i(322489),
            i = a.i(671376),
            j = a.i(759283),
            k = a.i(475360),
            l = a.i(927868),
            m = a.i(427149),
            n = a.i(696564),
            o = a.i(418162),
            p = a.i(949599),
            q = ((b = q || {}).Unknown = "Unknown", b.Body = "Body", b.DynamicHead = "DynamicHead", b.Shoes = "Shoes", b.AvatarAnimations = "AvatarAnimations", b);
        let r = a => a === f.f.NUMBER_1 || a === f.f.NUMBER_2 || a === f.f.NUMBER_4;

        function s(a) {
            return a && a.seconds ? new Date(1e3 * a.seconds) : null
        }
        let t = {
            [p.i.Unknown]: "Unknown",
            [p.i.Body]: "Body",
            [p.i.DynamicHead]: "DynamicHead",
            [p.i.Shoes]: "Shoes",
            [p.i.AvatarAnimations]: "AvatarAnimations"
        };

        function u(a) {
            var b;
            return void 0 === a ? "Unknown" : null != (b = t[a]) ? b : "Unknown"
        }

        function v(a) {
            if (void 0 === a) return;
            let b = (0, n.V)(a);
            return (0, l.s)(i.f, b) ? b : void 0
        }

        function w(a, b) {
            if (b === c.U.NUMBER_2) return g.f.Moderated;
            switch (a) {
                case c.k.NUMBER_0:
                    return g.f.OnSale;
                case c.k.NUMBER_1:
                    return g.f.OffSale;
                case c.k.NUMBER_2:
                    return g.f.Free;
                default:
                    return g.f.OffSale
            }
        }
        a.s(["$", 0, function(a) {
            if (void 0 !== a && (0, l.s)(c.t, a)) return v(a)
        }, "H", 0, async function(a, b) {
            let c, {
                    avatarItem: f
                } = a,
                g = [];
            if (f.folderId) {
                let h = await e.f.getFolderItems(f.folderId, a.cursor, p.t);
                if (c = "" === h.nextCursor ? void 0 : h.nextCursor, !h.items) return {
                    items: [],
                    nextPageCursor: void 0
                };
                g = h.items.map(c => {
                    var e, g, h, i, j, l, n, o;
                    let {
                        marketplaceItem: p
                    } = c, q = (null == p || null == (e = p.marketplaceItemDetails) ? void 0 : e.assetDetails) !== void 0, t = q ? v(null == p || null == (h = p.marketplaceItemDetails) || null == (g = h.assetDetails) ? void 0 : g.assetType) : void 0, u = !!q && void 0 !== t && m.f.isAssetTypeDirectlyArchivable(t);
                    return {
                        itemType: q ? k.f.CatalogAsset : k.f.Bundle,
                        assetType: t,
                        assetId: q ? c.id : void 0,
                        bundleId: q ? void 0 : c.id,
                        name: null == p ? void 0 : p.name,
                        price: null == p ? void 0 : p.price,
                        isDirectlyArchivable: !!q && u,
                        isArchived: a.isArchived,
                        isClickable: a.isClickable,
                        created: null == p ? void 0 : p.createdTime,
                        status: w(null == p ? void 0 : p.saleStatus, null == p ? void 0 : p.moderationStatus),
                        isLimited2: (null == p ? void 0 : p.collectibleItemType) === d.C.NUMBER_1,
                        isDelisted: (null == p || null == (i = p.delistingStatus) ? void 0 : i.status) === 1,
                        saleLocationType: null == p || null == (j = p.saleLocation) ? void 0 : j.saleLocationType,
                        isCreatedForBundle: (null == p ? void 0 : p.cannotBePublishedReason) === 3,
                        scheduledStartDate: s(null == p || null == (l = p.scheduledRelease) ? void 0 : l.onSaleTime),
                        scheduledEndDate: s(null == p || null == (n = p.scheduledRelease) ? void 0 : n.offSaleTime),
                        bundleModerationStatus: null == p ? void 0 : p.moderationStatus,
                        isUpdating: null == p ? void 0 : p.isUpdating,
                        hidePricingInfo: r(null == p ? void 0 : p.moderationStatus),
                        isSellable: (null == p ? void 0 : p.cannotBePublishedReason) === 0,
                        isCollectible: (null == p ? void 0 : p.collectibleItemType) !== 0,
                        collectibleItemId: null == p || null == (o = p.collectibleDetails) ? void 0 : o.collectibleItemId,
                        containingFolderId: f.folderId,
                        userId: b
                    }
                })
            }
            return {
                nextPageCursor: c,
                items: g
            }
        }, "N", 0, async function(a, b) {
                let c, {
                        avatarItem: d
                    } = b,
                    {
                        lookType: e
                    } = d;
                if (void 0 === e) return {
                    items: [],
                    nextPageCursor: void 0
                };
                let f = [],
                    {
                        cursor: g
                    } = b;
                try {
                    let {
                        data: b,
                        nextCursor: d
                    } = await h.U.getLooksByCuratorAndType(a.toString(), e, p.l, g);
                    if (c = null != d ? d : void 0, !b) return {
                        items: [],
                        nextPageCursor: void 0
                    };
                    f = b.map(b => {
                        var c, d, e, f;
                        return {
                            itemType: k.f.Look,
                            lookId: null != (c = b.lookId) ? c : void 0,
                            lookModerationStatus: b.moderationStatus,
                            lookType: b.lookType,
                            lookAssets: null != (d = b.assets) ? d : void 0,
                            lookBundles: null != (e = b.bundles) ? e : void 0,
                            lookDisplayProperties: b.displayProperties,
                            isClickable: !0,
                            userId: a,
                            name: null != (f = b.name) ? f : void 0,
                            created: b.createdTime,
                            price: b.totalValue
                        }
                    })
                } catch (a) {
                    f = []
                }
                return {
                    nextPageCursor: c,
                    items: f
                }
            }, "O", 0, s, "P", 0,
            function(a) {
                var b, c;
                let d = null != (b = null == a || null == (c = a.folders) ? void 0 : c.map(a => {
                    var b;
                    return {
                        nameKey: null != (b = a.name) ? b : "",
                        folderId: a.folderId,
                        isFolder: !0,
                        skipTranslation: !0
                    }
                }).filter(a => "" !== a.nameKey)) ? b : [];
                return [p.V, ...d]
            }, "f", 0, r, "i", 0, async function(a, b) {
                var c, f, g, h;
                let i, {
                        taxonomy: q,
                        isRecents: t = !1
                    } = null != (c = a.avatarItem) ? c : {},
                    x = void 0 !== q || t,
                    y = (null == (f = a.avatarItem) ? void 0 : f.bundleType) !== void 0,
                    z = u(null == (g = a.avatarItem) ? void 0 : g.bundleType),
                    A = a.avatarItem.assetType,
                    B = y ? k.f.Bundle : j.K[A],
                    {
                        isArchived: C
                    } = a,
                    D = [];
                try {
                    let {
                        items: c,
                        nextCursor: f
                    } = await e.f.getItemsByCreator(p.l, a.cursor, a.groupId, !x && y ? null == (h = a.avatarItem) ? void 0 : h.bundleType : void 0, !x && !y ? (0, o.k)(A) : void 0, q);
                    if (i = "" === f ? void 0 : f, !c) return {
                        nextPageCursor: void 0,
                        items: []
                    };
                    let g = !y && !!A && m.f.isAssetTypeDirectlyArchivable(A);
                    D = c.filter(a => {
                        var b;
                        return (null == (b = a.delistingStatus) ? void 0 : b.status) === (C ? 1 : 2)
                    }).map(c => {
                        var e, f, h, i, o, q, t, C, D, E, F;
                        let G = null == (i = c.marketplaceItemDetails) || null == (h = i.assetDetails) ? void 0 : h.assetType,
                            H = null == (q = c.marketplaceItemDetails) || null == (o = q.bundleDetails) ? void 0 : o.bundleType,
                            I = x ? void 0 !== H && void 0 === G : y,
                            J = x ? v(G) : A,
                            K = x ? u(void 0 !== H && (0, l.s)(p.i, H) ? H : void 0) : z,
                            L = x ? I ? k.f.Bundle : null != (e = J ? j.K[J] : void 0) ? e : k.f.CatalogAsset : B,
                            M = x ? !I && !!J && m.f.isAssetTypeDirectlyArchivable(J) : !y && g;
                        return {
                            itemType: L,
                            assetType: I ? void 0 : J,
                            assetId: I ? void 0 : c.id,
                            bundleType: K,
                            bundleId: I ? c.id : void 0,
                            name: c.name,
                            price: null != (f = c.price) ? f : null,
                            isDirectlyArchivable: M,
                            isArchived: a.isArchived,
                            isClickable: a.isClickable,
                            created: c.createdTime,
                            status: w(c.saleStatus, c.moderationStatus),
                            isLimited2: c.collectibleItemType === d.C.NUMBER_1,
                            isDelisted: (null == (t = c.delistingStatus) ? void 0 : t.status) === 1,
                            saleLocationType: null == (C = c.saleLocation) ? void 0 : C.saleLocationType,
                            isCreatedForBundle: 3 === c.cannotBePublishedReason,
                            scheduledStartDate: s(null == (D = c.scheduledRelease) ? void 0 : D.onSaleTime),
                            scheduledEndDate: s(null == (E = c.scheduledRelease) ? void 0 : E.offSaleTime),
                            bundleModerationStatus: c.moderationStatus,
                            isUpdating: c.isUpdating,
                            hidePricingInfo: r(c.moderationStatus),
                            isSellable: 0 === c.cannotBePublishedReason,
                            isCollectible: 0 !== c.collectibleItemType,
                            collectibleItemId: null == (F = c.collectibleDetails) ? void 0 : F.collectibleItemId,
                            wearTime: n.h.Permanent,
                            userId: b
                        }
                    })
                } catch (a) {
                    D = []
                }
                return {
                    nextPageCursor: i,
                    items: D
                }
            }, "v", 0, w, "x", 0, async function(a, b) {
                let c, {
                        avatarItem: d
                    } = b,
                    {
                        lookType: e
                    } = d;
                if (void 0 === e) return {
                    items: [],
                    nextPageCursor: void 0
                };
                let f = [],
                    {
                        cursor: g
                    } = b;
                try {
                    let {
                        data: b,
                        nextCursor: d
                    } = await h.U.getLooksByGroupAndType(a.toString(), e, p.l, g);
                    if (c = null != d ? d : void 0, !b) return {
                        items: [],
                        nextPageCursor: void 0
                    };
                    f = b.map(a => {
                        var b, c, d, e;
                        return {
                            itemType: k.f.Look,
                            lookId: null != (b = a.lookId) ? b : void 0,
                            lookModerationStatus: a.moderationStatus,
                            lookType: a.lookType,
                            lookAssets: null != (c = a.assets) ? c : void 0,
                            lookBundles: null != (d = a.bundles) ? d : void 0,
                            lookDisplayProperties: a.displayProperties,
                            isClickable: !0,
                            userId: void 0,
                            name: null != (e = a.name) ? e : void 0,
                            created: a.createdTime,
                            price: a.totalValue
                        }
                    })
                } catch (a) {
                    f = []
                }
                return {
                    nextPageCursor: c,
                    items: f
                }
            }])
    }, 117236, a => {
        var b = a.i(195520),
            c = a.i(593430),
            d = a.i(482979),
            e = a.i(913893),
            f = a.i(671376),
            g = a.i(475360),
            h = a.i(927868),
            i = a.i(949599),
            j = a.i(814768);
        let k = new Set([f.f.MyExperiences, f.f.SharedExperiences, f.f.Audio, f.f.Decal, f.f.MeshPart, f.f.Video]),
            l = new Set([f.f.MyExperiences, f.f.SharedExperiences, f.f.Audio, f.f.Decal, f.f.Image, f.f.MeshPart, f.f.Video, f.f.Hat, f.f.HairAccessory, f.f.FaceAccessory, f.f.NeckAccessory, f.f.ShoulderAccessory, f.f.FrontAccessory, f.f.BackAccessory, f.f.WaistAccessory, f.f.Shirt, f.f.TShirt, f.f.Pants, f.f.TShirtAccessory, f.f.DressSkirtAccessory, f.f.JacketAccessory, f.f.PantsAccessory, f.f.ShirtAccessory, f.f.ShortsAccessory, f.f.SweaterAccessory, f.f.EmoteAnimation, f.f.EyebrowAccessory, f.f.EyelashAccessory, f.f.FaceMakeup, f.f.LipMakeup, f.f.EyeMakeup, f.f.AvatarBackground]),
            m = new Set([f.f.MyExperiences, f.f.SharedExperiences, f.f.UpcomingEvent, f.f.PastEvent, f.f.DraftEvent]),
            n = new Set([f.f.TShirt, f.f.Shirt, f.f.Pants, f.f.Hat, f.f.HairAccessory, f.f.FaceAccessory, f.f.NeckAccessory, f.f.ShoulderAccessory, f.f.FrontAccessory, f.f.BackAccessory, f.f.WaistAccessory, f.f.TShirtAccessory, f.f.ShirtAccessory, f.f.PantsAccessory, f.f.JacketAccessory, f.f.SweaterAccessory, f.f.ShortsAccessory, f.f.DressSkirtAccessory]),
            o = new Set([i.i.Body, i.i.DynamicHead, i.i.Shoes]),
            p = new Set,
            q = new Set,
            r = new Set,
            s = new Set,
            t = null,
            u = null;
        async function v(a, c, d) {
            try {
                var g, k;
                let l = await e.f.getAllowedAssetTypes(a, [b.d.NUMBER_0, b.d.NUMBER_1]);
                return null == (g = l.allowedAssetTypes) || g.forEach(a => {
                    let b = a;
                    "Tshirt" === b ? b = "TShirt" : "TshirtAccessory" === b && (b = "TShirtAccessory"), (0, h.s)(f.f, b) && c.add(b)
                }), null == (k = l.allowedBundleTypes) || k.forEach(a => {
                    let b = (0, j.f)(a);
                    b !== i.i.Unknown && d.add(b)
                }), {
                    assetTypes: c,
                    bundleTypes: d
                }
            } catch (a) {
                return {
                    assetTypes: new Set(n),
                    bundleTypes: new Set(o)
                }
            }
        }
        async function w() {
            return p.size > 0 ? {
                assetTypes: p,
                bundleTypes: q
            } : (null != t || (t = v(b.j.NUMBER_2, p, q).finally(() => {
                t = null
            })), t)
        }
        async function x() {
            return r.size > 0 ? {
                assetTypes: r,
                bundleTypes: s
            } : (null != u || (u = v(b.j.NUMBER_1, r, s).finally(() => {
                u = null
            })), u)
        }
        let y = new Set([]),
            z = {
                [c.V.GameCreated]: "Label.DateOfCreation",
                [c.V.GameName]: "Label.Alphabetical",
                [c.V.LastUpdated]: "Label.LastUpdatedDate"
            },
            A = {
                [d.W.CreatedUtc]: "Label.DateOfCreation",
                [d.W.StartUtc]: "Label.StartDate"
            },
            B = [{
                type: f.f.Place,
                nameKey: "Label.Experiences",
                submenuItems: [{
                    type: f.f.MyExperiences,
                    nameKey: "Label.MyExperiences"
                }, {
                    type: f.f.SharedExperiences,
                    nameKey: "Label.SharedExperiences"
                }]
            }, {
                type: f.f.ShareLink,
                nameKey: "Label.ShareLinks"
            }, {
                type: f.f.TShirt,
                nameKey: "Label.AvatarItems",
                submenuItems: [{
                    type: f.f.AvatarLooks,
                    nameKey: "Label.Avatars"
                }, {
                    type: f.f.AvatarBackground,
                    nameKey: "Label.Backgrounds"
                }, {
                    type: f.f.HairAccessory,
                    nameKey: "Label.Bodies",
                    itemType: g.f.Bundle
                }, {
                    type: f.f.EyeMakeup,
                    nameKey: "Label.Makeup"
                }, {
                    type: f.f.TShirtAccessory,
                    nameKey: "Label.Clothing"
                }, {
                    type: f.f.Hat,
                    nameKey: "Label.Accessories"
                }, {
                    type: f.f.TShirt,
                    nameKey: "Label.Classics"
                }, {
                    type: f.f.EmoteAnimation,
                    nameKey: "Label.Animations"
                }, {
                    type: f.f.Showcase,
                    nameKey: "Label.Showcases"
                }, {
                    type: f.f.AllCatalogAsset,
                    nameKey: "Label.AllAssetTypes"
                }]
            }, {
                type: f.f.Decal,
                nameKey: "Label.DevelopmentItems",
                submenuItems: [{
                    type: f.f.Model,
                    nameKey: "Label.ModelsAndPackages"
                }, {
                    type: f.f.Plugin,
                    nameKey: "Label.Plugins"
                }, {
                    type: f.f.Audio,
                    nameKey: "Label.Audios"
                }, {
                    type: f.f.Decal,
                    nameKey: "Label.Decals"
                }, {
                    type: f.f.Image,
                    nameKey: "Label.Images"
                }, {
                    type: f.f.Video,
                    nameKey: "Label.Videos"
                }, {
                    type: f.f.Mesh,
                    nameKey: "Label.Meshes"
                }, {
                    type: f.f.MeshPart,
                    nameKey: "Label.MeshParts"
                }, {
                    type: f.f.Animation,
                    nameKey: "Label.Animations"
                }, {
                    type: f.f.TextDocument,
                    nameKey: "Label.Text"
                }]
            }, {
                type: f.f.Moments,
                nameKey: "Label.Moments"
            }, {
                type: f.f.AssetPermissionRequests,
                nameKey: "Label.Requests"
            }];
        a.s(["H", 0, y, "I", 0, x, "Q", 0, p, "R", 0, A, "U", 0, B, "V", 0, w, "X", 0, async function() {
            let [a, b] = await Promise.all([w(), x()]), c = new Set(a.assetTypes);
            return b.assetTypes.has(f.f.AvatarBackground) && c.add(f.f.AvatarBackground), c
        }, "l", 0, m, "s", 0, z, "t", 0, k, "w", 0, l, "x", 0, q])
    }, 427149, a => {
        var b = a.i(799972),
            c = a.i(671376),
            d = a.i(759283),
            e = a.i(475360),
            f = a.i(117236);
        let g = f.U.reduce((a, b) => {
                var c;
                return b.submenuItems || a.set(b.type, {
                    menuItem: b
                }), null == (c = b.submenuItems) || c.forEach(c => {
                    if (c.submenuItems) {
                        var d;
                        null == (d = c.submenuItems) || d.forEach(d => {
                            a.set(d.type, {
                                menuItem: b,
                                submenuItem: c
                            })
                        })
                    } else a.set(c.type, {
                        menuItem: b,
                        submenuItem: c
                    })
                }), a
            }, new Map),
            h = {
                menuItem: f.U[0]
            },
            i = c.f.EyeMakeup,
            j = c.f.AvatarLooks,
            k = c.f.AvatarBackground,
            l = c.f.Showcase;
        a.s(["f", 0, {
            isMenuItemEnabled(a, d, f, g, h, m, n) {
                var o, p;
                return ((null == a ? void 0 : a.type) !== c.f.TextDocument || !!n) && ((null == a ? void 0 : a.type) === c.f.AllCatalogAsset || ((null == a ? void 0 : a.type) === c.f.SharedExperiences ? null == d : (null == a ? void 0 : a.type) === c.f.Moments ? null != h && h : (null == a ? void 0 : a.itemType) === e.f.Bundle || (null == a ? void 0 : a.type) === j || ((null == a ? void 0 : a.type) === k ? null != (o = null == g ? void 0 : g.has(a.type)) && o : (null == a ? void 0 : a.type) === l ? null != m && m : (null == a ? void 0 : a.type) === i ? null != (p = null == g ? void 0 : g.has(null == a ? void 0 : a.type)) && p : (null == a ? void 0 : a.type) === void 0 || !!(0, b.j)(null == a ? void 0 : a.type) || (null == a ? void 0 : a.type) !== void 0 && void 0 === f || null != f && f)))
            },
            getValidMenuState(a, b, c, d, e, f, g, h) {
                var j, l, m, n, o, p;
                let q, r, s = (null == (j = b.submenuItem) ? void 0 : j.type) !== i && (null == (l = b.submenuItem) ? void 0 : l.type) !== k || void 0 !== e;
                if (void 0 === b.menuItem || this.isMenuItemEnabled(b.menuItem, c, d, e, f, g, h)) {
                    if (void 0 !== b.submenuItem && s && !this.isMenuItemEnabled(b.submenuItem, c, d, e, f, g, h))
                        if (void 0 !== b.menuItem.submenuItems) {
                            let a = 0,
                                i = 0;
                            for (; i < (null == (n = b.menuItem.submenuItems) ? void 0 : n.length);) {
                                if (this.isMenuItemEnabled(b.menuItem.submenuItems[i], c, d, e, f, g, h)) {
                                    a = i;
                                    break
                                }
                                i += 1
                            }
                            q = b.menuItem, r = null == (o = b.menuItem.submenuItems) ? void 0 : o[a]
                        } else q = b.menuItem, r = null == (p = b.menuItem.submenuItems) ? void 0 : p[0]
                } else [q] = a, r = null == (m = a[0].submenuItems) ? void 0 : m[0];
                return q ? {
                    menuItem: q,
                    submenuItem: r
                } : b
            },
            isAssetTypeDirectlyArchivable: a => f.t.has(a),
            isAssetTypeArchivable: a => f.w.has(a),
            isAssetTypeSortable: a => f.l.has(a),
            isItemTypeUploadable: a => f.H.has(a),
            getAssetFullNameKey: a => d.M[a],
            getItemFullNameKey: a => d.w[a],
            getAssetType: a => a.submenuItem ? a.submenuItem.type : a.menuItem.type,
            getItemType(a) {
                return a.submenuItem && a.submenuItem.itemType ? a.submenuItem.itemType : a.menuItem.itemType ? a.menuItem.itemType : d.K[this.getAssetType(a)]
            },
            getMenuState(a, b) {
                var c;
                return a && b.includes(a) ? h : a && null != (c = g.get(a)) ? c : h
            }
        }])
    }, 696564, a => {
        var b, c, d, e = a.i(195520),
            f = a.i(913893),
            g = a.i(671376),
            h = a.i(814768),
            i = ((b = {})[b.Invalid = 0] = "Invalid", b[b.MarketplaceAndAllExperiences = 1] = "MarketplaceAndAllExperiences", b[b.ExperiencesAndDevAPIOnly = 2] = "ExperiencesAndDevAPIOnly", b[b.MarketplaceOnly = 3] = "MarketplaceOnly", b[b.MarketplaceAndExperiencesById = 4] = "MarketplaceAndExperiencesById", b),
            j = ((c = {})[c.Invalid = 0] = "Invalid", c[c.Marketplace = 1] = "Marketplace", c[c.InExperience = 2] = "InExperience", c),
            k = ((d = {}).Days3 = "Days3", d.Days7 = "Days7", d.Days14 = "Days14", d.Permanent = "Permanent", d);
        let l = Object.values(k),
            m = [],
            n = [];
        a.s(["N", 0, 0x3b9ac9ff, "O", 0, j, "P", 0, l, "Q", 0, i, "R", 0, n, "S", 0, function(a) {
            switch (a) {
                case "Permanent":
                    return "Permanent";
                case "Days14":
                    return "Days14";
                case "Days7":
                    return "Days7";
                case "Days3":
                    return "Days3";
                default:
                    return ""
            }
        }, "T", 0, .3, "V", 0, function(a) {
            switch (a) {
                case e.t.NUMBER_1:
                    return g.f.Image.toString();
                case e.t.NUMBER_2:
                    return g.f.TShirt.toString();
                case e.t.NUMBER_3:
                    return g.f.Audio.toString();
                case e.t.NUMBER_4:
                    return g.f.Mesh.toString();
                case e.t.NUMBER_8:
                    return g.f.Hat.toString();
                case e.t.NUMBER_9:
                    return g.f.Place.toString();
                case e.t.NUMBER_10:
                    return g.f.Model.toString();
                case e.t.NUMBER_11:
                    return g.f.Shirt.toString();
                case e.t.NUMBER_12:
                    return g.f.Pants.toString();
                case e.t.NUMBER_13:
                    return g.f.Decal.toString();
                case e.t.NUMBER_24:
                    return g.f.Animation.toString();
                case e.t.NUMBER_38:
                    return g.f.Plugin.toString();
                case e.t.NUMBER_40:
                    return g.f.MeshPart.toString();
                case e.t.NUMBER_41:
                    return g.f.HairAccessory.toString();
                case e.t.NUMBER_42:
                    return g.f.FaceAccessory.toString();
                case e.t.NUMBER_43:
                    return g.f.NeckAccessory.toString();
                case e.t.NUMBER_44:
                    return g.f.ShoulderAccessory.toString();
                case e.t.NUMBER_45:
                    return g.f.FrontAccessory.toString();
                case e.t.NUMBER_46:
                    return g.f.BackAccessory.toString();
                case e.t.NUMBER_47:
                    return g.f.WaistAccessory.toString();
                case e.t.NUMBER_61:
                    return g.f.EmoteAnimation.toString();
                case e.t.NUMBER_62:
                    return g.f.Video.toString();
                case e.t.NUMBER_64:
                    return g.f.TShirtAccessory.toString();
                case e.t.NUMBER_65:
                    return g.f.ShirtAccessory.toString();
                case e.t.NUMBER_66:
                    return g.f.PantsAccessory.toString();
                case e.t.NUMBER_67:
                    return g.f.JacketAccessory.toString();
                case e.t.NUMBER_68:
                    return g.f.SweaterAccessory.toString();
                case e.t.NUMBER_69:
                    return g.f.ShortsAccessory.toString();
                case e.t.NUMBER_72:
                    return g.f.DressSkirtAccessory.toString();
                case e.t.NUMBER_73:
                    return g.f.FontFamily.toString();
                case e.t.NUMBER_76:
                    return g.f.EyebrowAccessory.toString();
                case e.t.NUMBER_77:
                    return g.f.EyelashAccessory.toString();
                case e.t.NUMBER_88:
                    return g.f.FaceMakeup.toString();
                case e.t.NUMBER_89:
                    return g.f.LipMakeup.toString();
                case e.t.NUMBER_90:
                    return g.f.EyeMakeup.toString();
                case e.t.NUMBER_92:
                    return g.f.AvatarBackground.toString();
                default:
                    return "Invalid"
            }
        }, "W", 0, function(a) {
            switch (a) {
                case 1:
                    return e.p.NUMBER_1;
                case 2:
                    return e.p.NUMBER_2;
                case 3:
                    return e.p.NUMBER_3;
                case 4:
                    return e.p.NUMBER_4;
                default:
                    return e.p.NUMBER_0
            }
        }, "Y", 0, m, "h", 0, k, "s", 0, async function() {
                if (m.length > 0 && n.length > 0) return;
                let a = await f.f.getAllowedAssetTypes(e.j.NUMBER_4, [e.d.NUMBER_0, e.d.NUMBER_1]);
                a.allowedAssetTypes && a.allowedAssetTypes.forEach(a => {
                    m.push(a)
                }), a.allowedBundleTypes && a.allowedBundleTypes.forEach(a => {
                    n.push((0, h.f)(a))
                })
            }, "x", 0,
            function(a) {
                switch (a) {
                    case e.z.NUMBER_1:
                        return "Body";
                    case e.z.NUMBER_2:
                        return "DynamicHead";
                    case e.z.NUMBER_3:
                        return "Shoes";
                    case e.z.NUMBER_4:
                        return "AvatarAnimations";
                    default:
                        return "Invalid"
                }
            }])
    }, 418162, a => {
        var b = a.i(906768),
            c = a.i(195520),
            d = a.i(671376),
            e = a.i(759283),
            f = a.i(927868),
            g = a.i(949599),
            h = a.i(696564);
        let i = {
                [d.f.Place]: {
                    asset: d.f.Place,
                    apiType: c.b.NUMBER_9
                },
                [d.f.TShirt]: {
                    asset: d.f.TShirt,
                    apiType: c.b.NUMBER_2
                },
                [d.f.Shirt]: {
                    asset: d.f.Shirt,
                    apiType: c.b.NUMBER_11
                },
                [d.f.Pants]: {
                    asset: d.f.Pants,
                    apiType: c.b.NUMBER_12
                },
                [d.f.Hat]: {
                    asset: d.f.Hat,
                    apiType: c.b.NUMBER_8
                },
                [d.f.HairAccessory]: {
                    asset: d.f.HairAccessory,
                    apiType: c.b.NUMBER_41
                },
                [d.f.FaceAccessory]: {
                    asset: d.f.FaceAccessory,
                    apiType: c.b.NUMBER_42
                },
                [d.f.NeckAccessory]: {
                    asset: d.f.NeckAccessory,
                    apiType: c.b.NUMBER_43
                },
                [d.f.ShoulderAccessory]: {
                    asset: d.f.ShoulderAccessory,
                    apiType: c.b.NUMBER_44
                },
                [d.f.FrontAccessory]: {
                    asset: d.f.FrontAccessory,
                    apiType: c.b.NUMBER_45
                },
                [d.f.BackAccessory]: {
                    asset: d.f.BackAccessory,
                    apiType: c.b.NUMBER_46
                },
                [d.f.WaistAccessory]: {
                    asset: d.f.WaistAccessory,
                    apiType: c.b.NUMBER_47
                },
                [d.f.TShirtAccessory]: {
                    asset: d.f.TShirtAccessory,
                    apiType: c.b.NUMBER_64
                },
                [d.f.ShirtAccessory]: {
                    asset: d.f.ShirtAccessory,
                    apiType: c.b.NUMBER_65
                },
                [d.f.PantsAccessory]: {
                    asset: d.f.PantsAccessory,
                    apiType: c.b.NUMBER_66
                },
                [d.f.JacketAccessory]: {
                    asset: d.f.JacketAccessory,
                    apiType: c.b.NUMBER_67
                },
                [d.f.SweaterAccessory]: {
                    asset: d.f.SweaterAccessory,
                    apiType: c.b.NUMBER_68
                },
                [d.f.ShortsAccessory]: {
                    asset: d.f.ShortsAccessory,
                    apiType: c.b.NUMBER_69
                },
                [d.f.DressSkirtAccessory]: {
                    asset: d.f.DressSkirtAccessory,
                    apiType: c.b.NUMBER_72
                },
                [d.f.EmoteAnimation]: {
                    asset: d.f.EmoteAnimation,
                    apiType: c.b.NUMBER_61
                },
                [d.f.AllCatalogAsset]: {
                    asset: d.f.AllCatalogAsset,
                    apiType: c.b.NUMBER_0
                },
                [d.f.AvatarLooks]: {
                    asset: d.f.AvatarLooks,
                    apiType: c.b.NUMBER_0
                },
                [d.f.Showcase]: {
                    asset: d.f.Showcase,
                    apiType: c.b.NUMBER_0
                },
                [d.f.Decal]: {
                    asset: d.f.Decal,
                    apiType: c.b.NUMBER_13
                },
                [d.f.Image]: {
                    asset: d.f.Image,
                    apiType: c.b.NUMBER_1
                },
                [d.f.Audio]: {
                    asset: d.f.Audio,
                    apiType: c.b.NUMBER_3
                },
                [d.f.Model]: {
                    asset: d.f.Model,
                    apiType: c.b.NUMBER_10
                },
                [d.f.Mesh]: {
                    asset: d.f.Mesh,
                    apiType: c.b.NUMBER_4
                },
                [d.f.MeshPart]: {
                    asset: d.f.MeshPart,
                    apiType: c.b.NUMBER_40
                },
                [d.f.Plugin]: {
                    asset: d.f.Plugin,
                    apiType: c.b.NUMBER_38
                },
                [d.f.Animation]: {
                    asset: d.f.Animation,
                    apiType: c.b.NUMBER_24
                },
                [d.f.Video]: {
                    asset: d.f.Video,
                    apiType: c.b.NUMBER_62
                },
                [d.f.FontFamily]: {
                    asset: d.f.FontFamily,
                    apiType: c.b.NUMBER_73
                },
                [d.f.StorePreviewVideo]: {
                    asset: d.f.StorePreviewVideo,
                    apiType: c.b.NUMBER_0
                },
                [d.f.GamePreviewVideo]: {
                    asset: d.f.GamePreviewVideo,
                    apiType: c.b.NUMBER_0
                },
                [d.f.MyExperiences]: {
                    asset: d.f.MyExperiences,
                    apiType: c.b.NUMBER_0
                },
                [d.f.SharedExperiences]: {
                    asset: d.f.SharedExperiences,
                    apiType: c.b.NUMBER_0
                },
                [d.f.ShareLink]: {
                    asset: d.f.ShareLink,
                    apiType: c.b.NUMBER_0
                },
                [d.f.Moments]: {
                    asset: d.f.Moments,
                    apiType: c.b.NUMBER_0
                },
                [d.f.Event]: {
                    asset: d.f.Event,
                    apiType: c.b.NUMBER_0
                },
                [d.f.UpcomingEvent]: {
                    asset: d.f.UpcomingEvent,
                    apiType: c.b.NUMBER_0
                },
                [d.f.DraftEvent]: {
                    asset: d.f.DraftEvent,
                    apiType: c.b.NUMBER_0
                },
                [d.f.PastEvent]: {
                    asset: d.f.PastEvent,
                    apiType: c.b.NUMBER_0
                },
                [d.f.EyebrowAccessory]: {
                    asset: d.f.EyebrowAccessory,
                    apiType: c.b.NUMBER_76
                },
                [d.f.EyelashAccessory]: {
                    asset: d.f.EyelashAccessory,
                    apiType: c.b.NUMBER_77
                },
                [d.f.FaceMakeup]: {
                    asset: d.f.FaceMakeup,
                    apiType: c.b.NUMBER_88
                },
                [d.f.LipMakeup]: {
                    asset: d.f.LipMakeup,
                    apiType: c.b.NUMBER_89
                },
                [d.f.EyeMakeup]: {
                    asset: d.f.EyeMakeup,
                    apiType: c.b.NUMBER_90
                },
                [d.f.AvatarBackground]: {
                    asset: d.f.AvatarBackground,
                    apiType: c.b.NUMBER_92
                },
                [d.f.TextDocument]: {
                    asset: d.f.TextDocument,
                    apiType: c.b.NUMBER_0
                },
                [d.f.Voice]: {
                    asset: d.f.Voice,
                    apiType: c.b.NUMBER_0
                },
                [d.f.AssetPermissionRequests]: {
                    asset: d.f.AssetPermissionRequests,
                    apiType: c.b.NUMBER_0
                }
            },
            j = a => {
                let b = Object.values(i).find(b => b.apiType === a);
                return null == b ? void 0 : b.asset
            },
            k = a => {
                switch (a) {
                    case c.e.Unknown:
                        return g.i.Unknown;
                    case c.e.Body:
                        return g.i.Body;
                    case c.e.DynamicHead:
                        return g.i.DynamicHead;
                    case c.e.Shoes:
                        return g.i.Shoes;
                    case c.e.AvatarAnimations:
                        return g.i.AvatarAnimations;
                    default:
                        return g.i.Unknown
                }
            },
            l = new Set([d.f.TShirt, d.f.Pants, d.f.Shirt].map(a => a.toLowerCase())),
            m = (a, c) => {
                if (null == a) return !1;
                let d = a.status !== b.Y.Active && a.status !== b.Y.Accepted,
                    e = null != a.endTime && a.endTime.getTime() <= c.getTime();
                return d || e
            };
        a.s(["D", 0, function(a, b) {
            return "/dashboard/creations/".concat(e.e[a], "/").concat(b, "/configure")
        }, "E", 0, function(a, b) {
            if (void 0 !== a) {
                if ("number" == typeof a) {
                    let b = j(a);
                    return !!b && h.Y.includes(b)
                }
                return h.Y.includes(a)
            }
            if (void 0 !== b) {
                if ((0, f.s)(c.z, b)) return h.R.includes((a => {
                    switch (a) {
                        case c.z.NUMBER_0:
                            return g.i.Unknown;
                        case c.z.NUMBER_1:
                            return g.i.Body;
                        case c.z.NUMBER_2:
                            return g.i.DynamicHead;
                        case c.z.NUMBER_3:
                            return g.i.Shoes;
                        case c.z.NUMBER_4:
                            return g.i.AvatarAnimations;
                        default:
                            return g.i.Unknown
                    }
                })(b));
                if ((0, f.s)(c.e, b)) return h.R.includes(k(b));
                if ((0, f.s)(g.i, b)) return h.R.includes(b)
            }
            return !1
        }, "F", 0, a => {
            switch (a) {
                case c.z.NUMBER_0:
                    return c.e.Unknown;
                case c.z.NUMBER_1:
                    return c.e.Body;
                case c.z.NUMBER_2:
                    return c.e.DynamicHead;
                case c.z.NUMBER_3:
                    return c.e.Shoes;
                case c.z.NUMBER_4:
                    return c.e.AvatarAnimations;
                default:
                    return c.e.Unknown
            }
        }, "G", 0, a => {
            switch (a) {
                case g.i.Body:
                    return "Body";
                case g.i.DynamicHead:
                    return "DynamicHead";
                case g.i.Shoes:
                    return "Shoes";
                case g.i.AvatarAnimations:
                    return "AvatarAnimations";
                case g.i.Unknown:
                default:
                    return "Unknown"
            }
        }, "U", 0, function(a, b) {
            return "/dashboard/creations/".concat(e.e[a], "/").concat(b, "/publish")
        }, "X", 0, a => {
            var b, c, d, e, f, g;
            return null != (b = null != (c = null != (d = null == a || null == (e = a.license) ? void 0 : e.name) ? d : null == a || null == (f = a.listing) ? void 0 : f.name) ? c : null == a || null == (g = a.license) ? void 0 : g.listingName) ? b : void 0
        }, "Y", 0, j, "h", 0, function(a, b) {
            let c, d = b((c = a.replaceAll(/[^a-zA-Z0-9]/g, ""), "Label.Taxonomy".concat(c)));
            return null == d || "" === d ? a : d
        }, "k", 0, a => {
            var b, d;
            return null != (b = null == (d = i[a]) ? void 0 : d.apiType) ? b : c.b.NUMBER_0
        }, "l", 0, (a, c) => null == a || a.status === b.Y.Active && !m(a, c), "n", 0, k, "q", 0, function(a, b) {
            let c = a.toLowerCase(),
                d = l.has(c) ? "".concat(c, "accessory") : c;
            return "".concat("".concat("https://assets.create.roblox.com/5d4c762ad872bdd563bae7c6c01d4c4a8b314d49/assets", "/unifiedFeeSystem"), "/").concat(b ? "".concat(d, ".svg") : "".concat(d, "_black.svg"))
        }, "u", 0, (a, b) => a ? {
            startTime: null != a.startTime ? new Date(Math.max(a.startTime.getTime(), b.getTime())) : null,
            endTime: a.endTime
        } : void 0, "v", 0, a => (null == a ? void 0 : a.revenueTargetsCount) != null && null != a.maxRevenueTargets && a.revenueTargetsCount >= a.maxRevenueTargets, "y", 0, m, "z", 0, a => {
            var b, c;
            let d = null != (b = null == a ? void 0 : a.endTime) ? b : null;
            if (null != d) return {
                startTime: null != (c = null == a ? void 0 : a.startTime) ? c : null,
                endTime: d
            }
        }])
    }, 814768, 266213, 949599, a => {
        var b, c, d = a.i(671376),
            e = a.i(475360),
            f = ((b = f || {}).Makeup = "Makeup", b.Avatar = "Avatar", b);
        a.s(["f", 0, f], 266213);
        var g = ((c = {})[c.Unknown = 0] = "Unknown", c[c.Body = 1] = "Body", c[c.DynamicHead = 2] = "DynamicHead", c[c.Shoes = 3] = "Shoes", c[c.AvatarAnimations = 4] = "AvatarAnimations", c);
        let h = {
                [d.f.HairAccessory]: [{
                    assetType: d.f.HairAccessory,
                    nameKey: "Label.HairAccessories"
                }, {
                    itemType: e.f.Bundle,
                    id: 2,
                    nameKey: "Label.Bodies",
                    bundleType: 1
                }, {
                    itemType: e.f.Bundle,
                    id: 2,
                    nameKey: "Label.DynamicHeads",
                    bundleType: 2
                }],
                [d.f.TShirt]: [{
                    assetType: d.f.TShirt,
                    nameKey: "Label.ClassicTShirts"
                }, {
                    assetType: d.f.Shirt,
                    nameKey: "Label.ClassicShirts"
                }, {
                    assetType: d.f.Pants,
                    nameKey: "Label.ClassicPants"
                }],
                [d.f.Hat]: [{
                    assetType: d.f.Hat,
                    nameKey: "Label.Hats"
                }, {
                    assetType: d.f.HairAccessory,
                    nameKey: "Label.HairAccessories"
                }, {
                    assetType: d.f.FaceAccessory,
                    nameKey: "Label.FaceAccessories"
                }, {
                    assetType: d.f.NeckAccessory,
                    nameKey: "Label.NeckAccessories"
                }, {
                    assetType: d.f.ShoulderAccessory,
                    nameKey: "Label.ShoulderAccessories"
                }, {
                    assetType: d.f.FrontAccessory,
                    nameKey: "Label.FrontAccessories"
                }, {
                    assetType: d.f.BackAccessory,
                    nameKey: "Label.BackAccessories"
                }, {
                    assetType: d.f.WaistAccessory,
                    nameKey: "Label.WaistAccessories"
                }],
                [d.f.TShirtAccessory]: [{
                    assetType: d.f.TShirtAccessory,
                    nameKey: "Label.TShirts"
                }, {
                    assetType: d.f.ShirtAccessory,
                    nameKey: "Label.Shirts"
                }, {
                    assetType: d.f.PantsAccessory,
                    nameKey: "Label.Pants"
                }, {
                    assetType: d.f.JacketAccessory,
                    nameKey: "Label.Jackets"
                }, {
                    assetType: d.f.SweaterAccessory,
                    nameKey: "Label.Sweaters"
                }, {
                    assetType: d.f.ShortsAccessory,
                    nameKey: "Label.ShortsAccessories"
                }, {
                    assetType: d.f.DressSkirtAccessory,
                    nameKey: "Label.Skirts"
                }, {
                    itemType: e.f.Bundle,
                    nameKey: "Label.Shoes",
                    bundleType: 3
                }],
                [d.f.EmoteAnimation]: [{
                    assetType: d.f.EmoteAnimation,
                    nameKey: "Label.Emote"
                }, {
                    itemType: e.f.Bundle,
                    nameKey: "Label.AvatarAnimations",
                    bundleType: 4
                }],
                [d.f.EyeMakeup]: [{
                    assetType: d.f.EyeMakeup,
                    nameKey: "Label.EyeMakeupAccessories"
                }, {
                    assetType: d.f.LipMakeup,
                    nameKey: "Label.LipMakeupAccessories"
                }, {
                    assetType: d.f.FaceMakeup,
                    nameKey: "Label.FaceMakeupAccessories"
                }, {
                    assetType: d.f.EyebrowAccessory,
                    nameKey: "Label.EyebrowAccessories"
                }, {
                    assetType: d.f.EyelashAccessory,
                    nameKey: "Label.EyelashAccessories"
                }, {
                    lookType: f.Makeup,
                    nameKey: "Label.Looks"
                }],
                [d.f.AvatarBackground]: [{
                    assetType: d.f.AvatarBackground,
                    nameKey: "Label.Backgrounds"
                }]
            },
            i = [d.f.TShirtAccessory, d.f.ShirtAccessory, d.f.PantsAccessory, d.f.JacketAccessory, d.f.SweaterAccessory, d.f.ShortsAccessory, d.f.DressSkirtAccessory],
            j = [d.f.EyeMakeup, d.f.LipMakeup, d.f.FaceMakeup, d.f.EyebrowAccessory, d.f.EyelashAccessory],
            k = [d.f.Hat, d.f.HairAccessory, d.f.FaceAccessory, d.f.NeckAccessory, d.f.ShoulderAccessory, d.f.FrontAccessory, d.f.BackAccessory, d.f.WaistAccessory];
        a.s(["B", 0, 50, "S", 0, 50, "U", 0, k, "V", 0, {
            nameKey: "Label.Recents",
            isRecents: !0
        }, "i", 0, g, "l", 0, 30, "n", 0, j, "o", 0, i, "t", 0, 30, "w", 0, h], 949599), a.s(["f", 0, a => {
            switch (a) {
                case "Body":
                    return g.Body;
                case "DynamicHead":
                    return g.DynamicHead;
                case "Shoes":
                    return g.Shoes;
                case "AvatarAnimations":
                    return g.AvatarAnimations;
                default:
                    return g.Unknown
            }
        }], 814768)
    }, 812141, a => {
        var b = a.i(60584),
            c = a.i(910272);
        let d = {},
            e = a => ["folders", null != a ? a : null];
        a.s(["P", 0, function(a, c) {
            let {
                onSuccess: d,
                onError: e
            } = c;
            return (0, b.f)({
                mutationFn: b => a.createFolder(b.name, void 0, b.groupId),
                onSuccess: a => {
                    var b;
                    return d(null != (b = a.folderId) ? b : "")
                },
                onError: e
            })
        }, "Q", 0, function(a, c) {
            let {
                onSuccess: d,
                onError: e
            } = c;
            return (0, b.f)({
                mutationFn: b => a.addItemToFolder(b.itemId, b.itemType, b.folderId),
                onSuccess: d,
                onError: e
            })
        }, "U", 0, function(a) {
            return (0, c.f)({
                queryKey: ["metadata"],
                queryFn: async () => {
                    try {
                        let b = await a.getCollectiblesMetadata();
                        return null != b ? b : d
                    } catch (a) {
                        return d
                    }
                }
            })
        }, "o", 0, e, "s", 0, function(a, b) {
            let d = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2];
            return (0, c.f)({
                queryKey: e(b),
                queryFn: () => a.getFolders(b),
                enabled: d
            })
        }, "y", 0, function(a, c) {
            let {
                onSuccess: d,
                onError: e
            } = c;
            return (0, b.f)({
                mutationFn: b => a.updateFolder(b.folderId, b.name),
                onSuccess: d,
                onError: e
            })
        }])
    }]);
})()

//# debugId=c903b25a-85c6-9373-cee9-b8f7817291f8
//# sourceMappingURL=1d-h0r_lq9lh6.js.map