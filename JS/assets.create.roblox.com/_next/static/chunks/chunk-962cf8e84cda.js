;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "466d6026-eac6-c600-0ec2-6d38d9df6ef5")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 820722, e => {
    "use strict";
    var t = e.i(483789);
    e.s(["f", () => t.w])
}, 110149, e => {
    "use strict";
    var t = e.i(415858),
        s = function(e, t) {
            return (s = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var s in t) Object.prototype.hasOwnProperty.call(t, s) && (e[s] = t[s])
            })(e, t)
        };

    function a(e, t, s, a) {
        return new(s || (s = Promise))(function(n, i) {
            function r(e) {
                try {
                    l(a.next(e))
                } catch (e) {
                    i(e)
                }
            }

            function o(e) {
                try {
                    l(a.throw(e))
                } catch (e) {
                    i(e)
                }
            }

            function l(e) {
                var t;
                e.done ? n(e.value) : ((t = e.value) instanceof s ? t : new s(function(e) {
                    e(t)
                })).then(r, o)
            }
            l((a = a.apply(e, t || [])).next())
        })
    }

    function n(e, t) {
        var s, a, n, i = {
                label: 0,
                sent: function() {
                    if (1 & n[0]) throw n[1];
                    return n[1]
                },
                trys: [],
                ops: []
            },
            r = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return r.next = o(0), r.throw = o(1), r.return = o(2), "function" == typeof Symbol && (r[Symbol.iterator] = function() {
            return this
        }), r;

        function o(o) {
            return function(l) {
                var c = [o, l];
                if (s) throw TypeError("Generator is already executing.");
                for (; r && (r = 0, c[0] && (i = 0)), i;) try {
                    if (s = 1, a && (n = 2 & c[0] ? a.return : c[0] ? a.throw || ((n = a.return) && n.call(a), 0) : a.next) && !(n = n.call(a, c[1])).done) return n;
                    switch (a = 0, n && (c = [2 & c[0], n.value]), c[0]) {
                        case 0:
                        case 1:
                            n = c;
                            break;
                        case 4:
                            return i.label++, {
                                value: c[1],
                                done: !1
                            };
                        case 5:
                            i.label++, a = c[1], c = [0];
                            continue;
                        case 7:
                            c = i.ops.pop(), i.trys.pop();
                            continue;
                        default:
                            if (!(n = (n = i.trys).length > 0 && n[n.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                i = 0;
                                continue
                            }
                            if (3 === c[0] && (!n || c[1] > n[0] && c[1] < n[3])) {
                                i.label = c[1];
                                break
                            }
                            if (6 === c[0] && i.label < n[1]) {
                                i.label = n[1], n = c;
                                break
                            }
                            if (n && i.label < n[2]) {
                                i.label = n[2], i.ops.push(c);
                                break
                            }
                            n[2] && i.ops.pop(), i.trys.pop();
                            continue
                    }
                    c = t.call(e, i)
                } catch (e) {
                    c = [6, e], a = 0
                } finally {
                    s = n = 0
                }
                if (5 & c[0]) throw c[1];
                return {
                    value: c[0] ? c[1] : void 0,
                    done: !0
                }
            }
        }
    }

    function i(e) {
        return e
    }

    function r(e) {
        var s;
        return null == (s = e) ? s : {
            robuxDiscountAmount: (0, t.u)(s, "robuxDiscountAmount") ? s.robuxDiscountAmount : void 0,
            robuxDiscountPercentage: (0, t.u)(s, "robuxDiscountPercentage") ? s.robuxDiscountPercentage : void 0,
            discountCampaign: (0, t.u)(s, "discountCampaign") ? s.discountCampaign : void 0,
            localizedDiscountAttribution: (0, t.u)(s, "localizedDiscountAttribution") ? s.localizedDiscountAttribution : void 0
        }
    }

    function o(e) {
        var s;
        return null == (s = e) ? s : {
            id: (0, t.u)(s, "id") ? s.id : void 0,
            name: (0, t.u)(s, "name") ? s.name : void 0,
            detailPageLink: (0, t.u)(s, "detailPageLink") ? s.detailPageLink : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function l(e, s) {
        return null == e ? e : {
            seconds: (0, t.u)(e, "seconds") ? e.seconds : void 0,
            nanos: (0, t.u)(e, "nanos") ? e.nanos : void 0
        }
    }

    function c(e) {
        var s, a, n;
        return null == (s = e) ? s : {
            collectibleItemId: (0, t.u)(s, "collectibleItemId") ? s.collectibleItemId : void 0,
            name: (0, t.u)(s, "name") ? s.name : void 0,
            description: (0, t.u)(s, "description") ? s.description : void 0,
            collectibleProductId: (0, t.u)(s, "collectibleProductId") ? s.collectibleProductId : void 0,
            itemType: (0, t.u)(s, "itemType") ? s.itemType : void 0,
            itemRestrictions: (0, t.u)(s, "itemRestrictions") ? s.itemRestrictions : void 0,
            creatorHasVerifiedBadge: (0, t.u)(s, "creatorHasVerifiedBadge") ? s.creatorHasVerifiedBadge : void 0,
            creatorType: (0, t.u)(s, "creatorType") ? s.creatorType : void 0,
            itemTargetId: (0, t.u)(s, "itemTargetId") ? s.itemTargetId : void 0,
            itemTargetType: (0, t.u)(s, "itemTargetType") ? s.itemTargetType : void 0,
            creatorId: (0, t.u)(s, "creatorId") ? s.creatorId : void 0,
            creatorName: (0, t.u)(s, "creatorName") ? s.creatorName : void 0,
            price: (0, t.u)(s, "price") ? s.price : void 0,
            lowestPrice: (0, t.u)(s, "lowestPrice") ? s.lowestPrice : void 0,
            hasResellers: (0, t.u)(s, "hasResellers") ? s.hasResellers : void 0,
            unitsAvailableForConsumption: (0, t.u)(s, "unitsAvailableForConsumption") ? s.unitsAvailableForConsumption : void 0,
            offSaleDeadline: (0, t.u)(s, "offSaleDeadline") ? new Date(s.offSaleDeadline) : void 0,
            assetStock: (0, t.u)(s, "assetStock") ? s.assetStock : void 0,
            errorCode: (0, t.u)(s, "errorCode") ? s.errorCode : void 0,
            saleLocationType: (0, t.u)(s, "saleLocationType") ? s.saleLocationType : void 0,
            universeIds: (0, t.u)(s, "universeIds") ? s.universeIds : void 0,
            experiences: (0, t.u)(s, "experiences") ? null === s.experiences ? null : s.experiences.map(o) : void 0,
            sales: (0, t.u)(s, "sales") ? s.sales : void 0,
            lowestResalePrice: (0, t.u)(s, "lowestResalePrice") ? s.lowestResalePrice : void 0,
            quantityLimitPerUser: (0, t.u)(s, "quantityLimitPerUser") ? s.quantityLimitPerUser : void 0,
            lowestAvailableResaleProductId: (0, t.u)(s, "lowestAvailableResaleProductId") ? s.lowestAvailableResaleProductId : void 0,
            lowestAvailableResaleItemInstanceId: (0, t.u)(s, "lowestAvailableResaleItemInstanceId") ? s.lowestAvailableResaleItemInstanceId : void 0,
            resaleRestriction: (0, t.u)(s, "resaleRestriction") ? s.resaleRestriction : void 0,
            productSaleStatus: (0, t.u)(s, "productSaleStatus") ? s.productSaleStatus : void 0,
            productTargetId: (0, t.u)(s, "productTargetId") ? s.productTargetId : void 0,
            scheduledRelease: (0, t.u)(s, "scheduledRelease") ? null == (a = s.scheduledRelease) ? a : {
                onSaleTime: (0, t.u)(a, "onSaleTime") ? l(a.onSaleTime) : void 0,
                offSaleTime: (0, t.u)(a, "offSaleTime") ? l(a.offSaleTime) : void 0
            } : void 0,
            discountInformation: (0, t.u)(s, "discountInformation") ? null == (n = s.discountInformation) ? n : {
                originalPrice: (0, t.u)(n, "originalPrice") ? n.originalPrice : void 0,
                totalDiscountPercentage: (0, t.u)(n, "totalDiscountPercentage") ? n.totalDiscountPercentage : void 0,
                totalDiscountAmount: (0, t.u)(n, "totalDiscountAmount") ? n.totalDiscountAmount : void 0,
                discounts: (0, t.u)(n, "discounts") ? null === n.discounts ? null : n.discounts.map(r) : void 0
            } : void 0,
            itemStatus: (0, t.u)(s, "itemStatus") ? null === s.itemStatus ? null : s.itemStatus.map(i) : void 0,
            totalRestockedQuantity: (0, t.u)(s, "totalRestockedQuantity") ? s.totalRestockedQuantity : void 0,
            lastRestockedTime: (0, t.u)(s, "lastRestockedTime") ? s.lastRestockedTime : void 0
        }
    }
    var u = function(e) {
        function i() {
            return null !== e && e.apply(this, arguments) || this
        }
        return function(e, t) {
            if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

            function a() {
                this.constructor = e
            }
            s(e, t), e.prototype = null === t ? Object.create(t) : (a.prototype = t.prototype, new a)
        }(i, e), i.prototype.marketplaceItemsGetCollectibleItemsDetailsRaw = function(e, s) {
            return a(this, void 0, void 0, function() {
                var a, i, r;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.marketplaceItemsGetCollectibleItemsDetailsRequest || void 0 === e.marketplaceItemsGetCollectibleItemsDetailsRequest) throw new t.w("marketplaceItemsGetCollectibleItemsDetailsRequest", "Required parameter requestParameters.marketplaceItemsGetCollectibleItemsDetailsRequest was null or undefined when calling marketplaceItemsGetCollectibleItemsDetails.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/items/details",
                                schemaPath: "/v1/items/details",
                                method: "POST",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        itemIds: e.itemIds
                                    }
                                }(e.marketplaceItemsGetCollectibleItemsDetailsRequest)
                            }, s)];
                        case 1:
                            return r = n.sent(), [2, new t.H(r, function(e) {
                                return e.map(c)
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceItemsGetCollectibleItemsDetails = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(s) {
                    switch (s.label) {
                        case 0:
                            return [4, this.marketplaceItemsGetCollectibleItemsDetailsRaw(e, t)];
                        case 1:
                            return [4, s.sent().value()];
                        case 2:
                            return [2, s.sent()]
                    }
                })
            })
        }, i
    }(t._);
    e.s(["C", 0, {
        NUMBER_1: 1,
        NUMBER_2: 2
    }, "A", 0, {
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3
    }, "n", 0, u, "q", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2,
        NUMBER_3: 3,
        NUMBER_4: 4
    }, "Q", 0, {
        NUMBER_0: 0,
        NUMBER_1: 1,
        NUMBER_2: 2
    }])
}, 799972, e => {
    "use strict";
    var t = e.i(317143),
        s = e.i(671376);
    let {
        docs: a
    } = e.i(829425).f, n = {
        [s.f.Decal]: t.s.Decal,
        [s.f.Audio]: t.s.Audio,
        [s.f.Video]: t.s.Video,
        [s.f.TShirt]: t.s.Tshirt,
        [s.f.Shirt]: t.s.Shirt,
        [s.f.Pants]: t.s.Pants,
        [s.f.AvatarBackground]: t.s.AvatarBackground,
        [s.f.TextDocument]: t.s.TextDocument
    }, i = {
        [s.f.Decal]: "Message.DecalResolutionLimits",
        [s.f.Audio]: "Message.AudioLimits",
        [s.f.AvatarBackground]: "Message.AvatarBackgroundUploadRequirements"
    }, r = [s.f.Shirt, s.f.Pants, s.f.Video, s.f.TShirt, s.f.AvatarBackground], o = [s.f.Audio, s.f.Video];
    e.s(["l", 0, e => {
        switch (e) {
            case s.f.Decal:
            case s.f.TShirt:
            case s.f.Shirt:
            case s.f.Pants:
            case s.f.AvatarBackground:
                return ["jpg", "png", "tga", "bmp"];
            case s.f.Audio:
                return ["mp3", "ogg", "flac", "wav"];
            case s.f.Video:
                return ["mp4", "mov"];
            case s.f.TextDocument:
                return ["md", "txt"];
            default:
                return []
        }
    }, "g", 0, i, "r", 0, n, "z", 0, e => {
        switch (e) {
            case s.f.Decal:
                return a.getDecalReferenceUrl();
            case s.f.TShirt:
            case s.f.Shirt:
            case s.f.Pants:
                return a.getClassicClothingUrl();
            case s.f.Audio:
                return a.getAudioAssetsUrl();
            case s.f.Video:
                return a.getAssetsUrl();
            case s.f.AvatarBackground:
                return a.getAvatarItemsUrl();
            case s.f.TextDocument:
                return a.getAssetsUrl();
            default:
                return ""
        }
    }, "j", 0, e => {
        switch (e) {
            case s.f.TShirt:
            case s.f.Shirt:
            case s.f.Pants:
                return !0;
            default:
                return !1
        }
    }, "S", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
        switch (e) {
            case s.f.Audio:
            case s.f.Decal:
            case s.f.Video:
            case s.f.TShirt:
            case s.f.Shirt:
            case s.f.Pants:
            case s.f.AvatarBackground:
                return !0;
            case s.f.TextDocument:
                return t;
            default:
                return !1
        }
    }, "_", 0, e => e === s.f.Video ? 300 : null, "D", 0, e => {
        switch (e) {
            case s.f.Decal:
            case s.f.TShirt:
            case s.f.Shirt:
            case s.f.Pants:
            case s.f.Audio:
            case s.f.AvatarBackground:
            case s.f.TextDocument:
                return 20;
            case s.f.Video:
                return 30;
            default:
                return 0
        }
    }, "t", 0, e => e === s.f.Video ? "4096x2160" : null, "k", 0, r, "b", 0, o])
}, 877109, e => {
    "use strict";
    var t, s = e.i(483789),
        a = e.i(110149),
        n = e.i(913893),
        i = e.i(820722),
        r = e.i(6827),
        o = e.i(322489),
        l = e.i(671376),
        c = e.i(759283),
        u = e.i(475360),
        d = e.i(927868),
        f = e.i(427149),
        y = e.i(696564),
        p = e.i(418162),
        m = e.i(949599),
        v = ((t = v || {}).Unknown = "Unknown", t.Body = "Body", t.DynamicHead = "DynamicHead", t.Shoes = "Shoes", t.AvatarAnimations = "AvatarAnimations", t);
    let A = e => e === i.f.NUMBER_1 || e === i.f.NUMBER_2 || e === i.f.NUMBER_4;

    function b(e) {
        return e && e.seconds ? new Date(1e3 * e.seconds) : null
    }
    let T = {
        [m.i.Unknown]: "Unknown",
        [m.i.Body]: "Body",
        [m.i.DynamicHead]: "DynamicHead",
        [m.i.Shoes]: "Shoes",
        [m.i.AvatarAnimations]: "AvatarAnimations"
    };

    function h(e) {
        var t;
        return void 0 === e ? "Unknown" : null != (t = T[e]) ? t : "Unknown"
    }

    function B(e) {
        if (void 0 === e) return;
        let t = (0, y.V)(e);
        return (0, d.s)(l.f, t) ? t : void 0
    }

    function M(e, t) {
        if (t === s.U.NUMBER_2) return r.f.Moderated;
        switch (e) {
            case s.k.NUMBER_0:
                return r.f.OnSale;
            case s.k.NUMBER_1:
                return r.f.OffSale;
            case s.k.NUMBER_2:
                return r.f.Free;
            default:
                return r.f.OffSale
        }
    }
    async function S(e, t) {
        var s, i, r, o;
        let l, {
                taxonomy: v,
                isRecents: T = !1
            } = null != (s = e.avatarItem) ? s : {},
            S = void 0 !== v || T,
            E = (null == (i = e.avatarItem) ? void 0 : i.bundleType) !== void 0,
            R = h(null == (r = e.avatarItem) ? void 0 : r.bundleType),
            U = e.avatarItem.assetType,
            g = E ? u.f.Bundle : c.K[U],
            {
                isArchived: I
            } = e,
            k = [];
        try {
            let {
                items: s,
                nextCursor: i
            } = await n.f.getItemsByCreator(m.l, e.cursor, e.groupId, !S && E ? null == (o = e.avatarItem) ? void 0 : o.bundleType : void 0, !S && !E ? (0, p.k)(U) : void 0, v);
            if (l = "" === i ? void 0 : i, !s) return {
                nextPageCursor: void 0,
                items: []
            };
            let r = !E && !!U && f.f.isAssetTypeDirectlyArchivable(U);
            k = s.filter(e => {
                var t;
                return (null == (t = e.delistingStatus) ? void 0 : t.status) === (I ? 1 : 2)
            }).map(s => {
                var n, i, o, l, p, v, T, I, k, N, _;
                let D = null == (l = s.marketplaceItemDetails) || null == (o = l.assetDetails) ? void 0 : o.assetType,
                    w = null == (v = s.marketplaceItemDetails) || null == (p = v.bundleDetails) ? void 0 : p.bundleType,
                    P = S ? void 0 !== w && void 0 === D : E,
                    L = S ? B(D) : U,
                    C = S ? h(void 0 !== w && (0, d.s)(m.i, w) ? w : void 0) : R,
                    x = S ? P ? u.f.Bundle : null != (n = L ? c.K[L] : void 0) ? n : u.f.CatalogAsset : g,
                    F = S ? !P && !!L && f.f.isAssetTypeDirectlyArchivable(L) : !E && r;
                return {
                    itemType: x,
                    assetType: P ? void 0 : L,
                    assetId: P ? void 0 : s.id,
                    bundleType: C,
                    bundleId: P ? s.id : void 0,
                    name: s.name,
                    price: null != (i = s.price) ? i : null,
                    isDirectlyArchivable: F,
                    isArchived: e.isArchived,
                    isClickable: e.isClickable,
                    created: s.createdTime,
                    status: M(s.saleStatus, s.moderationStatus),
                    isLimited2: s.collectibleItemType === a.C.NUMBER_1,
                    isDelisted: (null == (T = s.delistingStatus) ? void 0 : T.status) === 1,
                    saleLocationType: null == (I = s.saleLocation) ? void 0 : I.saleLocationType,
                    isCreatedForBundle: 3 === s.cannotBePublishedReason,
                    scheduledStartDate: b(null == (k = s.scheduledRelease) ? void 0 : k.onSaleTime),
                    scheduledEndDate: b(null == (N = s.scheduledRelease) ? void 0 : N.offSaleTime),
                    bundleModerationStatus: s.moderationStatus,
                    isUpdating: s.isUpdating,
                    hidePricingInfo: A(s.moderationStatus),
                    isSellable: 0 === s.cannotBePublishedReason,
                    isCollectible: 0 !== s.collectibleItemType,
                    collectibleItemId: null == (_ = s.collectibleDetails) ? void 0 : _.collectibleItemId,
                    wearTime: y.h.Permanent,
                    userId: t
                }
            })
        } catch (e) {
            k = []
        }
        return {
            nextPageCursor: l,
            items: k
        }
    }
    async function E(e, t) {
        let s, {
                avatarItem: a
            } = t,
            {
                lookType: n
            } = a;
        if (void 0 === n) return {
            items: [],
            nextPageCursor: void 0
        };
        let i = [],
            {
                cursor: r
            } = t;
        try {
            let {
                data: t,
                nextCursor: a
            } = await o.U.getLooksByCuratorAndType(e.toString(), n, m.l, r);
            if (s = null != a ? a : void 0, !t) return {
                items: [],
                nextPageCursor: void 0
            };
            i = t.map(t => {
                var s, a, n, i;
                return {
                    itemType: u.f.Look,
                    lookId: null != (s = t.lookId) ? s : void 0,
                    lookModerationStatus: t.moderationStatus,
                    lookType: t.lookType,
                    lookAssets: null != (a = t.assets) ? a : void 0,
                    lookBundles: null != (n = t.bundles) ? n : void 0,
                    lookDisplayProperties: t.displayProperties,
                    isClickable: !0,
                    userId: e,
                    name: null != (i = t.name) ? i : void 0,
                    created: t.createdTime,
                    price: t.totalValue
                }
            })
        } catch (e) {
            i = []
        }
        return {
            nextPageCursor: s,
            items: i
        }
    }
    async function R(e, t) {
        let s, {
                avatarItem: a
            } = t,
            {
                lookType: n
            } = a;
        if (void 0 === n) return {
            items: [],
            nextPageCursor: void 0
        };
        let i = [],
            {
                cursor: r
            } = t;
        try {
            let {
                data: t,
                nextCursor: a
            } = await o.U.getLooksByGroupAndType(e.toString(), n, m.l, r);
            if (s = null != a ? a : void 0, !t) return {
                items: [],
                nextPageCursor: void 0
            };
            i = t.map(e => {
                var t, s, a, n;
                return {
                    itemType: u.f.Look,
                    lookId: null != (t = e.lookId) ? t : void 0,
                    lookModerationStatus: e.moderationStatus,
                    lookType: e.lookType,
                    lookAssets: null != (s = e.assets) ? s : void 0,
                    lookBundles: null != (a = e.bundles) ? a : void 0,
                    lookDisplayProperties: e.displayProperties,
                    isClickable: !0,
                    userId: void 0,
                    name: null != (n = e.name) ? n : void 0,
                    created: e.createdTime,
                    price: e.totalValue
                }
            })
        } catch (e) {
            i = []
        }
        return {
            nextPageCursor: s,
            items: i
        }
    }
    async function U(e, t) {
        let s, {
                avatarItem: i
            } = e,
            r = [];
        if (i.folderId) {
            let o = await n.f.getFolderItems(i.folderId, e.cursor, m.t);
            if (s = "" === o.nextCursor ? void 0 : o.nextCursor, !o.items) return {
                items: [],
                nextPageCursor: void 0
            };
            r = o.items.map(s => {
                var n, r, o, l, c, d, y, p;
                let {
                    marketplaceItem: m
                } = s, v = (null == m || null == (n = m.marketplaceItemDetails) ? void 0 : n.assetDetails) !== void 0, T = v ? B(null == m || null == (o = m.marketplaceItemDetails) || null == (r = o.assetDetails) ? void 0 : r.assetType) : void 0, h = !!v && void 0 !== T && f.f.isAssetTypeDirectlyArchivable(T);
                return {
                    itemType: v ? u.f.CatalogAsset : u.f.Bundle,
                    assetType: T,
                    assetId: v ? s.id : void 0,
                    bundleId: v ? void 0 : s.id,
                    name: null == m ? void 0 : m.name,
                    price: null == m ? void 0 : m.price,
                    isDirectlyArchivable: !!v && h,
                    isArchived: e.isArchived,
                    isClickable: e.isClickable,
                    created: null == m ? void 0 : m.createdTime,
                    status: M(null == m ? void 0 : m.saleStatus, null == m ? void 0 : m.moderationStatus),
                    isLimited2: (null == m ? void 0 : m.collectibleItemType) === a.C.NUMBER_1,
                    isDelisted: (null == m || null == (l = m.delistingStatus) ? void 0 : l.status) === 1,
                    saleLocationType: null == m || null == (c = m.saleLocation) ? void 0 : c.saleLocationType,
                    isCreatedForBundle: (null == m ? void 0 : m.cannotBePublishedReason) === 3,
                    scheduledStartDate: b(null == m || null == (d = m.scheduledRelease) ? void 0 : d.onSaleTime),
                    scheduledEndDate: b(null == m || null == (y = m.scheduledRelease) ? void 0 : y.offSaleTime),
                    bundleModerationStatus: null == m ? void 0 : m.moderationStatus,
                    isUpdating: null == m ? void 0 : m.isUpdating,
                    hidePricingInfo: A(null == m ? void 0 : m.moderationStatus),
                    isSellable: (null == m ? void 0 : m.cannotBePublishedReason) === 0,
                    isCollectible: (null == m ? void 0 : m.collectibleItemType) !== 0,
                    collectibleItemId: null == m || null == (p = m.collectibleDetails) ? void 0 : p.collectibleItemId,
                    containingFolderId: i.folderId,
                    userId: t
                }
            })
        }
        return {
            nextPageCursor: s,
            items: r
        }
    }
    e.s(["O", 0, b, "i", 0, S, "H", 0, U, "N", 0, E, "x", 0, R, "$", 0, function(e) {
        if (void 0 !== e && (0, d.s)(s.t, e)) return B(e)
    }, "P", 0, function(e) {
        var t, s;
        let a = null != (t = null == e || null == (s = e.folders) ? void 0 : s.map(e => {
            var t;
            return {
                nameKey: null != (t = e.name) ? t : "",
                folderId: e.folderId,
                isFolder: !0,
                skipTranslation: !0
            }
        }).filter(e => "" !== e.nameKey)) ? t : [];
        return [m.V, ...a]
    }, "f", 0, A, "v", 0, M])
}, 427149, e => {
    "use strict";
    var t = e.i(799972),
        s = e.i(671376),
        a = e.i(759283),
        n = e.i(475360),
        i = e.i(117236);
    let r = i.U.reduce((e, t) => {
            var s;
            return t.submenuItems || e.set(t.type, {
                menuItem: t
            }), null == (s = t.submenuItems) || s.forEach(s => {
                if (s.submenuItems) {
                    var a;
                    null == (a = s.submenuItems) || a.forEach(a => {
                        e.set(a.type, {
                            menuItem: t,
                            submenuItem: s
                        })
                    })
                } else e.set(s.type, {
                    menuItem: t,
                    submenuItem: s
                })
            }), e
        }, new Map),
        o = {
            menuItem: i.U[0]
        },
        l = s.f.EyeMakeup,
        c = s.f.AvatarLooks,
        u = s.f.AvatarBackground,
        d = s.f.Showcase;
    e.s(["f", 0, {
        isMenuItemEnabled(e, a, i, r, o, f, y) {
            var p, m;
            return ((null == e ? void 0 : e.type) !== s.f.TextDocument || !!y) && ((null == e ? void 0 : e.type) === s.f.AllCatalogAsset || ((null == e ? void 0 : e.type) === s.f.SharedExperiences ? null == a : (null == e ? void 0 : e.type) === s.f.Moments ? null != o && o : (null == e ? void 0 : e.itemType) === n.f.Bundle || (null == e ? void 0 : e.type) === c || ((null == e ? void 0 : e.type) === u ? null != (p = null == r ? void 0 : r.has(e.type)) && p : (null == e ? void 0 : e.type) === d ? null != f && f : (null == e ? void 0 : e.type) === l ? null != (m = null == r ? void 0 : r.has(null == e ? void 0 : e.type)) && m : (null == e ? void 0 : e.type) === void 0 || !!(0, t.j)(null == e ? void 0 : e.type) || (null == e ? void 0 : e.type) !== void 0 && void 0 === i || null != i && i)))
        },
        getValidMenuState(e, t, s, a, n, i, r, o) {
            var c, d, f, y, p, m;
            let v, A, b = (null == (c = t.submenuItem) ? void 0 : c.type) !== l && (null == (d = t.submenuItem) ? void 0 : d.type) !== u || void 0 !== n;
            if (void 0 === t.menuItem || this.isMenuItemEnabled(t.menuItem, s, a, n, i, r, o)) {
                if (void 0 !== t.submenuItem && b && !this.isMenuItemEnabled(t.submenuItem, s, a, n, i, r, o))
                    if (void 0 !== t.menuItem.submenuItems) {
                        let e = 0,
                            l = 0;
                        for (; l < (null == (y = t.menuItem.submenuItems) ? void 0 : y.length);) {
                            if (this.isMenuItemEnabled(t.menuItem.submenuItems[l], s, a, n, i, r, o)) {
                                e = l;
                                break
                            }
                            l += 1
                        }
                        v = t.menuItem, A = null == (p = t.menuItem.submenuItems) ? void 0 : p[e]
                    } else v = t.menuItem, A = null == (m = t.menuItem.submenuItems) ? void 0 : m[0]
            } else [v] = e, A = null == (f = e[0].submenuItems) ? void 0 : f[0];
            return v ? {
                menuItem: v,
                submenuItem: A
            } : t
        },
        isAssetTypeDirectlyArchivable: e => i.t.has(e),
        isAssetTypeArchivable: e => i.w.has(e),
        isAssetTypeSortable: e => i.l.has(e),
        isItemTypeUploadable: e => i.H.has(e),
        getAssetFullNameKey: e => a.M[e],
        getItemFullNameKey: e => a.w[e],
        getAssetType: e => e.submenuItem ? e.submenuItem.type : e.menuItem.type,
        getItemType(e) {
            return e.submenuItem && e.submenuItem.itemType ? e.submenuItem.itemType : e.menuItem.itemType ? e.menuItem.itemType : a.K[this.getAssetType(e)]
        },
        getMenuState(e, t) {
            var s;
            return e && t.includes(e) ? o : e && null != (s = r.get(e)) ? s : o
        }
    }])
}, 696564, e => {
    "use strict";
    var t, s, a, n = e.i(483789),
        i = e.i(913893),
        r = e.i(671376),
        o = e.i(814768),
        l = ((t = {})[t.Invalid = 0] = "Invalid", t[t.MarketplaceAndAllExperiences = 1] = "MarketplaceAndAllExperiences", t[t.ExperiencesAndDevAPIOnly = 2] = "ExperiencesAndDevAPIOnly", t[t.MarketplaceOnly = 3] = "MarketplaceOnly", t[t.MarketplaceAndExperiencesById = 4] = "MarketplaceAndExperiencesById", t),
        c = ((s = {})[s.Invalid = 0] = "Invalid", s[s.Marketplace = 1] = "Marketplace", s[s.InExperience = 2] = "InExperience", s),
        u = ((a = {}).Days3 = "Days3", a.Days7 = "Days7", a.Days14 = "Days14", a.Permanent = "Permanent", a);
    let d = Object.values(u),
        f = [],
        y = [];
    async function p() {
        if (f.length > 0 && y.length > 0) return;
        let e = await i.f.getAllowedAssetTypes(n.j.NUMBER_4, [n.d.NUMBER_0, n.d.NUMBER_1]);
        e.allowedAssetTypes && e.allowedAssetTypes.forEach(e => {
            f.push(e)
        }), e.allowedBundleTypes && e.allowedBundleTypes.forEach(e => {
            y.push((0, o.f)(e))
        })
    }
    e.s(["N", 0, 0x3b9ac9ff, "P", 0, d, "h", () => u, "T", 0, .3, "O", () => c, "Q", () => l, "Y", 0, f, "R", 0, y, "s", 0, p, "V", 0, function(e) {
        switch (e) {
            case n.t.NUMBER_1:
                return r.f.Image.toString();
            case n.t.NUMBER_2:
                return r.f.TShirt.toString();
            case n.t.NUMBER_3:
                return r.f.Audio.toString();
            case n.t.NUMBER_4:
                return r.f.Mesh.toString();
            case n.t.NUMBER_8:
                return r.f.Hat.toString();
            case n.t.NUMBER_9:
                return r.f.Place.toString();
            case n.t.NUMBER_10:
                return r.f.Model.toString();
            case n.t.NUMBER_11:
                return r.f.Shirt.toString();
            case n.t.NUMBER_12:
                return r.f.Pants.toString();
            case n.t.NUMBER_13:
                return r.f.Decal.toString();
            case n.t.NUMBER_24:
                return r.f.Animation.toString();
            case n.t.NUMBER_38:
                return r.f.Plugin.toString();
            case n.t.NUMBER_40:
                return r.f.MeshPart.toString();
            case n.t.NUMBER_41:
                return r.f.HairAccessory.toString();
            case n.t.NUMBER_42:
                return r.f.FaceAccessory.toString();
            case n.t.NUMBER_43:
                return r.f.NeckAccessory.toString();
            case n.t.NUMBER_44:
                return r.f.ShoulderAccessory.toString();
            case n.t.NUMBER_45:
                return r.f.FrontAccessory.toString();
            case n.t.NUMBER_46:
                return r.f.BackAccessory.toString();
            case n.t.NUMBER_47:
                return r.f.WaistAccessory.toString();
            case n.t.NUMBER_61:
                return r.f.EmoteAnimation.toString();
            case n.t.NUMBER_62:
                return r.f.Video.toString();
            case n.t.NUMBER_64:
                return r.f.TShirtAccessory.toString();
            case n.t.NUMBER_65:
                return r.f.ShirtAccessory.toString();
            case n.t.NUMBER_66:
                return r.f.PantsAccessory.toString();
            case n.t.NUMBER_67:
                return r.f.JacketAccessory.toString();
            case n.t.NUMBER_68:
                return r.f.SweaterAccessory.toString();
            case n.t.NUMBER_69:
                return r.f.ShortsAccessory.toString();
            case n.t.NUMBER_72:
                return r.f.DressSkirtAccessory.toString();
            case n.t.NUMBER_73:
                return r.f.FontFamily.toString();
            case n.t.NUMBER_76:
                return r.f.EyebrowAccessory.toString();
            case n.t.NUMBER_77:
                return r.f.EyelashAccessory.toString();
            case n.t.NUMBER_88:
                return r.f.FaceMakeup.toString();
            case n.t.NUMBER_89:
                return r.f.LipMakeup.toString();
            case n.t.NUMBER_90:
                return r.f.EyeMakeup.toString();
            case n.t.NUMBER_92:
                return r.f.AvatarBackground.toString();
            default:
                return "Invalid"
        }
    }, "x", 0, function(e) {
        switch (e) {
            case n.z.NUMBER_1:
                return "Body";
            case n.z.NUMBER_2:
                return "DynamicHead";
            case n.z.NUMBER_3:
                return "Shoes";
            case n.z.NUMBER_4:
                return "AvatarAnimations";
            default:
                return "Invalid"
        }
    }, "S", 0, function(e) {
        switch (e) {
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
    }, "W", 0, function(e) {
        switch (e) {
            case 1:
                return n.p.NUMBER_1;
            case 2:
                return n.p.NUMBER_2;
            case 3:
                return n.p.NUMBER_3;
            case 4:
                return n.p.NUMBER_4;
            default:
                return n.p.NUMBER_0
        }
    }])
}, 418162, e => {
    "use strict";
    var t = e.i(549643),
        s = e.i(483789),
        a = e.i(671376),
        n = e.i(759283),
        i = e.i(927868),
        r = e.i(949599),
        o = e.i(696564);
    let l = {
            [a.f.Place]: {
                asset: a.f.Place,
                apiType: s.b.NUMBER_9
            },
            [a.f.TShirt]: {
                asset: a.f.TShirt,
                apiType: s.b.NUMBER_2
            },
            [a.f.Shirt]: {
                asset: a.f.Shirt,
                apiType: s.b.NUMBER_11
            },
            [a.f.Pants]: {
                asset: a.f.Pants,
                apiType: s.b.NUMBER_12
            },
            [a.f.Hat]: {
                asset: a.f.Hat,
                apiType: s.b.NUMBER_8
            },
            [a.f.HairAccessory]: {
                asset: a.f.HairAccessory,
                apiType: s.b.NUMBER_41
            },
            [a.f.FaceAccessory]: {
                asset: a.f.FaceAccessory,
                apiType: s.b.NUMBER_42
            },
            [a.f.NeckAccessory]: {
                asset: a.f.NeckAccessory,
                apiType: s.b.NUMBER_43
            },
            [a.f.ShoulderAccessory]: {
                asset: a.f.ShoulderAccessory,
                apiType: s.b.NUMBER_44
            },
            [a.f.FrontAccessory]: {
                asset: a.f.FrontAccessory,
                apiType: s.b.NUMBER_45
            },
            [a.f.BackAccessory]: {
                asset: a.f.BackAccessory,
                apiType: s.b.NUMBER_46
            },
            [a.f.WaistAccessory]: {
                asset: a.f.WaistAccessory,
                apiType: s.b.NUMBER_47
            },
            [a.f.TShirtAccessory]: {
                asset: a.f.TShirtAccessory,
                apiType: s.b.NUMBER_64
            },
            [a.f.ShirtAccessory]: {
                asset: a.f.ShirtAccessory,
                apiType: s.b.NUMBER_65
            },
            [a.f.PantsAccessory]: {
                asset: a.f.PantsAccessory,
                apiType: s.b.NUMBER_66
            },
            [a.f.JacketAccessory]: {
                asset: a.f.JacketAccessory,
                apiType: s.b.NUMBER_67
            },
            [a.f.SweaterAccessory]: {
                asset: a.f.SweaterAccessory,
                apiType: s.b.NUMBER_68
            },
            [a.f.ShortsAccessory]: {
                asset: a.f.ShortsAccessory,
                apiType: s.b.NUMBER_69
            },
            [a.f.DressSkirtAccessory]: {
                asset: a.f.DressSkirtAccessory,
                apiType: s.b.NUMBER_72
            },
            [a.f.EmoteAnimation]: {
                asset: a.f.EmoteAnimation,
                apiType: s.b.NUMBER_61
            },
            [a.f.AllCatalogAsset]: {
                asset: a.f.AllCatalogAsset,
                apiType: s.b.NUMBER_0
            },
            [a.f.AvatarLooks]: {
                asset: a.f.AvatarLooks,
                apiType: s.b.NUMBER_0
            },
            [a.f.Showcase]: {
                asset: a.f.Showcase,
                apiType: s.b.NUMBER_0
            },
            [a.f.Decal]: {
                asset: a.f.Decal,
                apiType: s.b.NUMBER_13
            },
            [a.f.Image]: {
                asset: a.f.Image,
                apiType: s.b.NUMBER_1
            },
            [a.f.Audio]: {
                asset: a.f.Audio,
                apiType: s.b.NUMBER_3
            },
            [a.f.Model]: {
                asset: a.f.Model,
                apiType: s.b.NUMBER_10
            },
            [a.f.Mesh]: {
                asset: a.f.Mesh,
                apiType: s.b.NUMBER_4
            },
            [a.f.MeshPart]: {
                asset: a.f.MeshPart,
                apiType: s.b.NUMBER_40
            },
            [a.f.Plugin]: {
                asset: a.f.Plugin,
                apiType: s.b.NUMBER_38
            },
            [a.f.Animation]: {
                asset: a.f.Animation,
                apiType: s.b.NUMBER_24
            },
            [a.f.Video]: {
                asset: a.f.Video,
                apiType: s.b.NUMBER_62
            },
            [a.f.FontFamily]: {
                asset: a.f.FontFamily,
                apiType: s.b.NUMBER_73
            },
            [a.f.StorePreviewVideo]: {
                asset: a.f.StorePreviewVideo,
                apiType: s.b.NUMBER_0
            },
            [a.f.GamePreviewVideo]: {
                asset: a.f.GamePreviewVideo,
                apiType: s.b.NUMBER_0
            },
            [a.f.MyExperiences]: {
                asset: a.f.MyExperiences,
                apiType: s.b.NUMBER_0
            },
            [a.f.SharedExperiences]: {
                asset: a.f.SharedExperiences,
                apiType: s.b.NUMBER_0
            },
            [a.f.ShareLink]: {
                asset: a.f.ShareLink,
                apiType: s.b.NUMBER_0
            },
            [a.f.Moments]: {
                asset: a.f.Moments,
                apiType: s.b.NUMBER_0
            },
            [a.f.Event]: {
                asset: a.f.Event,
                apiType: s.b.NUMBER_0
            },
            [a.f.UpcomingEvent]: {
                asset: a.f.UpcomingEvent,
                apiType: s.b.NUMBER_0
            },
            [a.f.DraftEvent]: {
                asset: a.f.DraftEvent,
                apiType: s.b.NUMBER_0
            },
            [a.f.PastEvent]: {
                asset: a.f.PastEvent,
                apiType: s.b.NUMBER_0
            },
            [a.f.EyebrowAccessory]: {
                asset: a.f.EyebrowAccessory,
                apiType: s.b.NUMBER_76
            },
            [a.f.EyelashAccessory]: {
                asset: a.f.EyelashAccessory,
                apiType: s.b.NUMBER_77
            },
            [a.f.FaceMakeup]: {
                asset: a.f.FaceMakeup,
                apiType: s.b.NUMBER_88
            },
            [a.f.LipMakeup]: {
                asset: a.f.LipMakeup,
                apiType: s.b.NUMBER_89
            },
            [a.f.EyeMakeup]: {
                asset: a.f.EyeMakeup,
                apiType: s.b.NUMBER_90
            },
            [a.f.AvatarBackground]: {
                asset: a.f.AvatarBackground,
                apiType: s.b.NUMBER_92
            },
            [a.f.TextDocument]: {
                asset: a.f.TextDocument,
                apiType: s.b.NUMBER_0
            },
            [a.f.AssetPermissionRequests]: {
                asset: a.f.AssetPermissionRequests,
                apiType: s.b.NUMBER_0
            }
        },
        c = e => {
            let t = Object.values(l).find(t => t.apiType === e);
            return null == t ? void 0 : t.asset
        },
        u = e => {
            switch (e) {
                case s.e.Unknown:
                    return r.i.Unknown;
                case s.e.Body:
                    return r.i.Body;
                case s.e.DynamicHead:
                    return r.i.DynamicHead;
                case s.e.Shoes:
                    return r.i.Shoes;
                case s.e.AvatarAnimations:
                    return r.i.AvatarAnimations;
                default:
                    return r.i.Unknown
            }
        },
        d = new Set([a.f.TShirt, a.f.Pants, a.f.Shirt].map(e => e.toLowerCase())),
        f = (e, s) => {
            if (null == e) return !1;
            let a = e.status !== t.Y.Active && e.status !== t.Y.Accepted,
                n = null != e.endTime && e.endTime.getTime() <= s.getTime();
            return a || n
        };
    e.s(["X", 0, e => {
        var t, s, a, n, i, r;
        return null != (t = null != (s = null != (a = null == e || null == (n = e.license) ? void 0 : n.name) ? a : null == e || null == (i = e.listing) ? void 0 : i.name) ? s : null == e || null == (r = e.license) ? void 0 : r.listingName) ? t : void 0
    }, "z", 0, e => {
        var t, s;
        let a = null != (t = null == e ? void 0 : e.endTime) ? t : null;
        if (null != a) return {
            startTime: null != (s = null == e ? void 0 : e.startTime) ? s : null,
            endTime: a
        }
    }, "D", 0, function(e, t) {
        return "/dashboard/creations/".concat(n.e[e], "/").concat(t, "/configure")
    }, "u", 0, (e, t) => e ? {
        startTime: null != e.startTime ? new Date(Math.max(e.startTime.getTime(), t.getTime())) : null,
        endTime: e.endTime
    } : void 0, "E", 0, function(e, t) {
        if (void 0 !== e) {
            if ("number" == typeof e) {
                let t = c(e);
                return !!t && o.Y.includes(t)
            }
            return o.Y.includes(e)
        }
        if (void 0 !== t) {
            if ((0, i.s)(s.z, t)) return o.R.includes((e => {
                switch (e) {
                    case s.z.NUMBER_0:
                        return r.i.Unknown;
                    case s.z.NUMBER_1:
                        return r.i.Body;
                    case s.z.NUMBER_2:
                        return r.i.DynamicHead;
                    case s.z.NUMBER_3:
                        return r.i.Shoes;
                    case s.z.NUMBER_4:
                        return r.i.AvatarAnimations;
                    default:
                        return r.i.Unknown
                }
            })(t));
            if ((0, i.s)(s.e, t)) return o.R.includes(u(t));
            if ((0, i.s)(r.i, t)) return o.R.includes(t)
        }
        return !1
    }, "q", 0, function(e, t) {
        let s = e.toLowerCase(),
            a = d.has(s) ? "".concat(s, "accessory") : s;
        return "".concat("".concat("https://assets.create.roblox.com/dcb3a23f9feb4ce9ef8bd851bdd04aede637042c/assets", "/unifiedFeeSystem"), "/").concat(t ? "".concat(a, ".svg") : "".concat(a, "_black.svg"))
    }, "U", 0, function(e, t) {
        return "/dashboard/creations/".concat(n.e[e], "/").concat(t, "/publish")
    }, "h", 0, function(e, t) {
        let s, a = t((s = e.replaceAll(/[^a-zA-Z0-9]/g, ""), "Label.Taxonomy".concat(s)));
        return null == a || "" === a ? e : a
    }, "v", 0, e => (null == e ? void 0 : e.revenueTargetsCount) != null && null != e.maxRevenueTargets && e.revenueTargetsCount >= e.maxRevenueTargets, "y", 0, f, "l", 0, (e, s) => null == e || e.status === t.Y.Active && !f(e, s), "k", 0, e => {
        var t, a;
        return null != (t = null == (a = l[e]) ? void 0 : a.apiType) ? t : s.b.NUMBER_0
    }, "Y", 0, c, "F", 0, e => {
        switch (e) {
            case s.z.NUMBER_0:
                return s.e.Unknown;
            case s.z.NUMBER_1:
                return s.e.Body;
            case s.z.NUMBER_2:
                return s.e.DynamicHead;
            case s.z.NUMBER_3:
                return s.e.Shoes;
            case s.z.NUMBER_4:
                return s.e.AvatarAnimations;
            default:
                return s.e.Unknown
        }
    }, "n", 0, u, "G", 0, e => {
        switch (e) {
            case r.i.Body:
                return "Body";
            case r.i.DynamicHead:
                return "DynamicHead";
            case r.i.Shoes:
                return "Shoes";
            case r.i.AvatarAnimations:
                return "AvatarAnimations";
            case r.i.Unknown:
            default:
                return "Unknown"
        }
    }])
}, 814768, 266213, 949599, e => {
    "use strict";
    var t, s, a = e.i(671376),
        n = e.i(475360),
        i = ((t = i || {}).Makeup = "Makeup", t.Avatar = "Avatar", t);
    e.s(["f", 0, i], 266213);
    var r = ((s = {})[s.Unknown = 0] = "Unknown", s[s.Body = 1] = "Body", s[s.DynamicHead = 2] = "DynamicHead", s[s.Shoes = 3] = "Shoes", s[s.AvatarAnimations = 4] = "AvatarAnimations", s);
    let o = {
            [a.f.HairAccessory]: [{
                assetType: a.f.HairAccessory,
                nameKey: "Label.HairAccessories"
            }, {
                itemType: n.f.Bundle,
                id: 2,
                nameKey: "Label.Bodies",
                bundleType: 1
            }, {
                itemType: n.f.Bundle,
                id: 2,
                nameKey: "Label.DynamicHeads",
                bundleType: 2
            }],
            [a.f.TShirt]: [{
                assetType: a.f.TShirt,
                nameKey: "Label.ClassicTShirts"
            }, {
                assetType: a.f.Shirt,
                nameKey: "Label.ClassicShirts"
            }, {
                assetType: a.f.Pants,
                nameKey: "Label.ClassicPants"
            }],
            [a.f.Hat]: [{
                assetType: a.f.Hat,
                nameKey: "Label.Hats"
            }, {
                assetType: a.f.HairAccessory,
                nameKey: "Label.HairAccessories"
            }, {
                assetType: a.f.FaceAccessory,
                nameKey: "Label.FaceAccessories"
            }, {
                assetType: a.f.NeckAccessory,
                nameKey: "Label.NeckAccessories"
            }, {
                assetType: a.f.ShoulderAccessory,
                nameKey: "Label.ShoulderAccessories"
            }, {
                assetType: a.f.FrontAccessory,
                nameKey: "Label.FrontAccessories"
            }, {
                assetType: a.f.BackAccessory,
                nameKey: "Label.BackAccessories"
            }, {
                assetType: a.f.WaistAccessory,
                nameKey: "Label.WaistAccessories"
            }],
            [a.f.TShirtAccessory]: [{
                assetType: a.f.TShirtAccessory,
                nameKey: "Label.TShirts"
            }, {
                assetType: a.f.ShirtAccessory,
                nameKey: "Label.Shirts"
            }, {
                assetType: a.f.PantsAccessory,
                nameKey: "Label.Pants"
            }, {
                assetType: a.f.JacketAccessory,
                nameKey: "Label.Jackets"
            }, {
                assetType: a.f.SweaterAccessory,
                nameKey: "Label.Sweaters"
            }, {
                assetType: a.f.ShortsAccessory,
                nameKey: "Label.ShortsAccessories"
            }, {
                assetType: a.f.DressSkirtAccessory,
                nameKey: "Label.Skirts"
            }, {
                itemType: n.f.Bundle,
                nameKey: "Label.Shoes",
                bundleType: 3
            }],
            [a.f.EmoteAnimation]: [{
                assetType: a.f.EmoteAnimation,
                nameKey: "Label.Emote"
            }, {
                itemType: n.f.Bundle,
                nameKey: "Label.AvatarAnimations",
                bundleType: 4
            }],
            [a.f.EyeMakeup]: [{
                assetType: a.f.EyeMakeup,
                nameKey: "Label.EyeMakeupAccessories"
            }, {
                assetType: a.f.LipMakeup,
                nameKey: "Label.LipMakeupAccessories"
            }, {
                assetType: a.f.FaceMakeup,
                nameKey: "Label.FaceMakeupAccessories"
            }, {
                assetType: a.f.EyebrowAccessory,
                nameKey: "Label.EyebrowAccessories"
            }, {
                assetType: a.f.EyelashAccessory,
                nameKey: "Label.EyelashAccessories"
            }, {
                lookType: i.Makeup,
                nameKey: "Label.Looks"
            }],
            [a.f.AvatarBackground]: [{
                assetType: a.f.AvatarBackground,
                nameKey: "Label.Backgrounds"
            }]
        },
        l = [a.f.TShirtAccessory, a.f.ShirtAccessory, a.f.PantsAccessory, a.f.JacketAccessory, a.f.SweaterAccessory, a.f.ShortsAccessory, a.f.DressSkirtAccessory],
        c = [a.f.EyeMakeup, a.f.LipMakeup, a.f.FaceMakeup, a.f.EyebrowAccessory, a.f.EyelashAccessory],
        u = [a.f.Hat, a.f.HairAccessory, a.f.FaceAccessory, a.f.NeckAccessory, a.f.ShoulderAccessory, a.f.FrontAccessory, a.f.BackAccessory, a.f.WaistAccessory];
    e.s(["U", 0, u, "w", 0, o, "i", () => r, "o", 0, l, "t", 0, 30, "l", 0, 30, "n", 0, c, "B", 0, 50, "S", 0, 50, "V", 0, {
        nameKey: "Label.Recents",
        isRecents: !0
    }], 949599), e.s(["f", 0, e => {
        switch (e) {
            case "Body":
                return r.Body;
            case "DynamicHead":
                return r.DynamicHead;
            case "Shoes":
                return r.Shoes;
            case "AvatarAnimations":
                return r.AvatarAnimations;
            default:
                return r.Unknown
        }
    }], 814768)
}, 812141, e => {
    "use strict";
    var t = e.i(60584),
        s = e.i(910272);
    let a = {},
        n = e => ["folders", null != e ? e : null];
    e.s(["U", 0, function(e) {
        return (0, s.f)({
            queryKey: ["metadata"],
            queryFn: async () => {
                try {
                    let t = await e.getCollectiblesMetadata();
                    return null != t ? t : a
                } catch (e) {
                    return a
                }
            }
        })
    }, "o", 0, n, "Q", 0, function(e, s) {
        let {
            onSuccess: a,
            onError: n
        } = s;
        return (0, t.f)({
            mutationFn: t => e.addItemToFolder(t.itemId, t.itemType, t.folderId),
            onSuccess: a,
            onError: n
        })
    }, "P", 0, function(e, s) {
        let {
            onSuccess: a,
            onError: n
        } = s;
        return (0, t.f)({
            mutationFn: t => e.createFolder(t.name, void 0, t.groupId),
            onSuccess: e => {
                var t;
                return a(null != (t = e.folderId) ? t : "")
            },
            onError: n
        })
    }, "s", 0, function(e, t) {
        let a = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2];
        return (0, s.f)({
            queryKey: n(t),
            queryFn: () => e.getFolders(t),
            enabled: a
        })
    }, "y", 0, function(e, s) {
        let {
            onSuccess: a,
            onError: n
        } = s;
        return (0, t.f)({
            mutationFn: t => e.updateFolder(t.folderId, t.name),
            onSuccess: a,
            onError: n
        })
    }])
}]);

//# debugId=466d6026-eac6-c600-0ec2-6d38d9df6ef5
//# sourceMappingURL=0kp47nxoo3yf4.js.map