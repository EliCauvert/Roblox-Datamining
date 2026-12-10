;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "02f075bc-d3b5-300b-aa08-ffdfc5923e37")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 182853, a => {
        var b = a.i(195520);
        a.s(["f", () => b.W])
    }, 791540, a => {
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

        function d(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function d() {
                this.constructor = a
            }
            c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
        }

        function e(a, b, c, d) {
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

        function f(a, b) {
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
        "function" == typeof SuppressedError && SuppressedError;

        function g(a, c) {
            var d, e, f;
            return null == a ? a : {
                version: (0, b.u)(a, "version") ? a.version : void 0,
                order: (0, b.u)(a, "order") ? a.order : void 0,
                puffiness: (0, b.u)(a, "puffiness") ? a.puffiness : void 0,
                position: (0, b.u)(a, "position") ? null == (d = a.position) ? d : {
                    x: (0, b.u)(d, "x") ? d.x : void 0,
                    y: (0, b.u)(d, "y") ? d.y : void 0,
                    z: (0, b.u)(d, "z") ? d.z : void 0
                } : void 0,
                rotation: (0, b.u)(a, "rotation") ? null == (e = a.rotation) ? e : {
                    x: (0, b.u)(e, "x") ? e.x : void 0,
                    y: (0, b.u)(e, "y") ? e.y : void 0,
                    z: (0, b.u)(e, "z") ? e.z : void 0
                } : void 0,
                scale: (0, b.u)(a, "scale") ? null == (f = a.scale) ? f : {
                    scale: (0, b.u)(f, "scale") ? f.scale : void 0,
                    x: (0, b.u)(f, "x") ? f.x : void 0,
                    y: (0, b.u)(f, "y") ? f.y : void 0,
                    z: (0, b.u)(f, "z") ? f.z : void 0
                } : void 0,
                headShape: (0, b.u)(a, "headShape") ? a.headShape : void 0
            }
        }

        function h(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                bundleId: (0, b.u)(c, "bundleId") ? c.bundleId : void 0,
                meta: (0, b.u)(c, "meta") ? g(c.meta) : void 0
            }
        }

        function i(a) {
            if (void 0 !== a) return null === a ? null : {
                id: a.id,
                bundleId: a.bundleId,
                meta: function(a) {
                    if (void 0 !== a) return null === a ? null : {
                        version: a.version,
                        order: a.order,
                        puffiness: a.puffiness,
                        position: function(a) {
                            if (void 0 !== a) return null === a ? null : {
                                x: a.x,
                                y: a.y,
                                z: a.z
                            }
                        }(a.position),
                        rotation: function(a) {
                            if (void 0 !== a) return null === a ? null : {
                                x: a.x,
                                y: a.y,
                                z: a.z
                            }
                        }(a.rotation),
                        scale: function(a) {
                            if (void 0 !== a) return null === a ? null : {
                                scale: a.scale,
                                x: a.x,
                                y: a.y,
                                z: a.z
                            }
                        }(a.scale),
                        headShape: a.headShape
                    }
                }(a.meta)
            }
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                lookId: (0, b.u)(c, "lookId") ? c.lookId : void 0,
                success: (0, b.u)(c, "success") ? c.success : void 0,
                errorMessage: (0, b.u)(c, "errorMessage") ? c.errorMessage : void 0
            }
        }

        function k(a) {
            return a
        }

        function l(a, c) {
            return null == a ? a : {
                backgroundType: (0, b.u)(a, "backgroundType") ? a.backgroundType : void 0,
                backgroundValue: (0, b.u)(a, "backgroundValue") ? a.backgroundValue : void 0,
                emoteAssetId: (0, b.u)(a, "emoteAssetId") ? a.emoteAssetId : void 0
            }
        }

        function m(a) {
            var c;
            return null == (c = a) ? c : {
                errorCode: (0, b.u)(c, "errorCode") ? c.errorCode : void 0,
                errorDescription: (0, b.u)(c, "errorDescription") ? c.errorDescription : void 0,
                warnings: (0, b.u)(c, "warnings") ? null === c.warnings ? null : c.warnings.map(m) : void 0
            }
        }

        function n(a, c) {
            return null == a ? a : {
                type: (0, b.u)(a, "type") ? a.type : void 0,
                id: (0, b.u)(a, "id") ? a.id : void 0,
                name: (0, b.u)(a, "name") ? a.name : void 0,
                hasVerifiedBadge: (0, b.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0
            }
        }

        function o(a) {
            var c;
            return null == (c = a) ? c : {
                discountCampaign: (0, b.u)(c, "discountCampaign") ? c.discountCampaign : void 0,
                robuxDiscountPercentage: (0, b.u)(c, "robuxDiscountPercentage") ? c.robuxDiscountPercentage : void 0,
                robuxDiscountAmount: (0, b.u)(c, "robuxDiscountAmount") ? c.robuxDiscountAmount : void 0,
                localizedDiscountAttribution: (0, b.u)(c, "localizedDiscountAttribution") ? c.localizedDiscountAttribution : void 0
            }
        }

        function p(a, c) {
            return null == a ? a : {
                originalPrice: (0, b.u)(a, "originalPrice") ? a.originalPrice : void 0,
                totalAmountSaved: (0, b.u)(a, "totalAmountSaved") ? a.totalAmountSaved : void 0,
                discounts: (0, b.u)(a, "discounts") ? null === a.discounts ? null : a.discounts.map(o) : void 0
            }
        }

        function q(a) {
            var c;
            return null == (c = a) ? c : {
                sellerUserId: (0, b.u)(c, "sellerUserId") ? c.sellerUserId : void 0,
                collectibleItemInstanceId: (0, b.u)(c, "collectibleItemInstanceId") ? c.collectibleItemInstanceId : void 0,
                collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
                price: (0, b.u)(c, "price") ? c.price : void 0,
                userAssetId: (0, b.u)(c, "userAssetId") ? c.userAssetId : void 0,
                isOriginalSeller: (0, b.u)(c, "isOriginalSeller") ? c.isOriginalSeller : void 0
            }
        }

        function r(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                priceInRobux: (0, b.u)(c, "priceInRobux") ? c.priceInRobux : void 0,
                collectibleItemId: (0, b.u)(c, "collectibleItemId") ? c.collectibleItemId : void 0,
                collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
                bundleIdToPurchaseFrom: (0, b.u)(c, "bundleIdToPurchaseFrom") ? c.bundleIdToPurchaseFrom : void 0,
                isPurchasable: (0, b.u)(c, "isPurchasable") ? c.isPurchasable : void 0,
                quantityOwned: (0, b.u)(c, "quantityOwned") ? c.quantityOwned : void 0,
                shouldPurchaseFromOriginalStock: (0, b.u)(c, "shouldPurchaseFromOriginalStock") ? c.shouldPurchaseFromOriginalStock : void 0,
                assetType: (0, b.u)(c, "assetType") ? c.assetType : void 0,
                order: (0, b.u)(c, "order") ? c.order : void 0,
                premiumPriceInRobux: (0, b.u)(c, "premiumPriceInRobux") ? c.premiumPriceInRobux : void 0,
                resellers: (0, b.u)(c, "resellers") ? null === c.resellers ? null : c.resellers.map(q) : void 0,
                catalogItemRestrictions: (0, b.u)(c, "catalogItemRestrictions") ? null === c.catalogItemRestrictions ? null : c.catalogItemRestrictions.map(k) : void 0
            }
        }

        function s(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                assetType: (0, b.u)(c, "assetType") ? c.assetType : void 0,
                isIncluded: (0, b.u)(c, "isIncluded") ? c.isIncluded : void 0,
                meta: (0, b.u)(c, "meta") ? g(c.meta) : void 0,
                supportsHeadShapes: (0, b.u)(c, "supportsHeadShapes") ? c.supportsHeadShapes : void 0
            }
        }

        function t(a) {
            var c;
            return null == (c = a) ? c : {
                days: (0, b.u)(c, "days") ? c.days : void 0,
                price: (0, b.u)(c, "price") ? c.price : void 0,
                discountInformation: (0, b.u)(c, "discountInformation") ? p(c.discountInformation) : void 0
            }
        }

        function u(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                priceInRobux: (0, b.u)(c, "priceInRobux") ? c.priceInRobux : void 0,
                discountInformation: (0, b.u)(c, "discountInformation") ? p(c.discountInformation) : void 0,
                collectibleItemId: (0, b.u)(c, "collectibleItemId") ? c.collectibleItemId : void 0,
                collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
                isPurchasable: (0, b.u)(c, "isPurchasable") ? c.isPurchasable : void 0,
                quantityOwned: (0, b.u)(c, "quantityOwned") ? c.quantityOwned : void 0,
                assetType: (0, b.u)(c, "assetType") ? c.assetType : void 0,
                bundleType: (0, b.u)(c, "bundleType") ? c.bundleType : void 0,
                creator: (0, b.u)(c, "creator") ? n(c.creator) : void 0,
                assetsInBundle: (0, b.u)(c, "assetsInBundle") ? null === c.assetsInBundle ? null : c.assetsInBundle.map(s) : void 0,
                noPriceStatus: (0, b.u)(c, "noPriceStatus") ? c.noPriceStatus : void 0,
                itemRestrictions: (0, b.u)(c, "itemRestrictions") ? null === c.itemRestrictions ? null : c.itemRestrictions.map(k) : void 0,
                itemType: (0, b.u)(c, "itemType") ? c.itemType : void 0,
                meta: (0, b.u)(c, "meta") ? g(c.meta) : void 0,
                supportsHeadShapes: (0, b.u)(c, "supportsHeadShapes") ? c.supportsHeadShapes : void 0,
                timedOptions: (0, b.u)(c, "timedOptions") ? null === c.timedOptions ? null : c.timedOptions.map(t) : void 0
            }
        }

        function v(a, c) {
            var d, e, f, g;
            return null == a ? a : {
                look: (0, b.u)(a, "look") ? null == (d = a.look) ? d : {
                    lookId: (0, b.u)(d, "lookId") ? d.lookId : void 0,
                    items: (0, b.u)(d, "items") ? null === d.items ? null : d.items.map(u) : void 0,
                    curator: (0, b.u)(d, "curator") ? n(d.curator) : void 0,
                    totalValue: (0, b.u)(d, "totalValue") ? d.totalValue : void 0,
                    totalPrice: (0, b.u)(d, "totalPrice") ? d.totalPrice : void 0,
                    favoriteCount: (0, b.u)(d, "favoriteCount") ? d.favoriteCount : void 0,
                    avatarProperties: (0, b.u)(d, "avatarProperties") ? null == (e = d.avatarProperties) ? e : {
                        playerAvatarType: (0, b.u)(e, "playerAvatarType") ? e.playerAvatarType : void 0,
                        bodyColor3s: (0, b.u)(e, "bodyColor3s") ? null == (f = e.bodyColor3s) ? f : {
                            headColor3: (0, b.u)(f, "headColor3") ? f.headColor3 : void 0,
                            leftArmColor3: (0, b.u)(f, "leftArmColor3") ? f.leftArmColor3 : void 0,
                            leftLegColor3: (0, b.u)(f, "leftLegColor3") ? f.leftLegColor3 : void 0,
                            rightArmColor3: (0, b.u)(f, "rightArmColor3") ? f.rightArmColor3 : void 0,
                            rightLegColor3: (0, b.u)(f, "rightLegColor3") ? f.rightLegColor3 : void 0,
                            torsoColor3: (0, b.u)(f, "torsoColor3") ? f.torsoColor3 : void 0
                        } : void 0,
                        scale: (0, b.u)(e, "scale") ? null == (g = e.scale) ? g : {
                            height: (0, b.u)(g, "height") ? g.height : void 0,
                            width: (0, b.u)(g, "width") ? g.width : void 0,
                            head: (0, b.u)(g, "head") ? g.head : void 0,
                            proportion: (0, b.u)(g, "proportion") ? g.proportion : void 0,
                            bodyType: (0, b.u)(g, "bodyType") ? g.bodyType : void 0,
                            depth: (0, b.u)(g, "depth") ? g.depth : void 0
                        } : void 0
                    } : void 0,
                    createdTime: (0, b.u)(d, "createdTime") ? new Date(d.createdTime) : void 0,
                    updatedTime: (0, b.u)(d, "updatedTime") ? new Date(d.updatedTime) : void 0,
                    lookType: (0, b.u)(d, "lookType") ? d.lookType : void 0,
                    moderationStatus: (0, b.u)(d, "moderationStatus") ? d.moderationStatus : void 0,
                    name: (0, b.u)(d, "name") ? d.name : void 0,
                    description: (0, b.u)(d, "description") ? d.description : void 0,
                    displayProperties: (0, b.u)(d, "displayProperties") ? l(d.displayProperties) : void 0,
                    creatingUniverseId: (0, b.u)(d, "creatingUniverseId") ? d.creatingUniverseId : void 0,
                    rootPlaceId: (0, b.u)(d, "rootPlaceId") ? d.rootPlaceId : void 0,
                    universeName: (0, b.u)(d, "universeName") ? d.universeName : void 0,
                    outfitId: (0, b.u)(d, "outfitId") ? d.outfitId : void 0
                } : void 0,
                errorCode: (0, b.u)(a, "errorCode") ? a.errorCode : void 0,
                errorDescription: (0, b.u)(a, "errorDescription") ? a.errorDescription : void 0,
                warnings: (0, b.u)(a, "warnings") ? null === a.warnings ? null : a.warnings.map(m) : void 0
            }
        }

        function w(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0
            }
        }

        function x(a) {
            var c;
            return null == (c = a) ? c : {
                lookId: (0, b.u)(c, "lookId") ? c.lookId : void 0,
                moderationStatus: (0, b.u)(c, "moderationStatus") ? c.moderationStatus : void 0,
                displayProperties: (0, b.u)(c, "displayProperties") ? l(c.displayProperties) : void 0,
                lookType: (0, b.u)(c, "lookType") ? c.lookType : void 0,
                assets: (0, b.u)(c, "assets") ? null === c.assets ? null : c.assets.map(w) : void 0,
                bundles: (0, b.u)(c, "bundles") ? null === c.bundles ? null : c.bundles.map(w) : void 0,
                totalValue: (0, b.u)(c, "totalValue") ? c.totalValue : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                createdTime: (0, b.u)(c, "createdTime") ? new Date(c.createdTime) : void 0,
                updatedTime: (0, b.u)(c, "updatedTime") ? new Date(c.updatedTime) : void 0,
                outfitId: (0, b.u)(c, "outfitId") ? c.outfitId : void 0,
                eligibleForFreeAvatar: (0, b.u)(c, "eligibleForFreeAvatar") ? c.eligibleForFreeAvatar : void 0
            }
        }

        function y(a, c) {
            return null == a ? a : {
                data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(x) : void 0,
                nextCursor: (0, b.u)(a, "nextCursor") ? a.nextCursor : void 0,
                previousCursor: (0, b.u)(a, "previousCursor") ? a.previousCursor : void 0
            }
        }

        function z(a) {
            if (void 0 !== a) return null === a ? null : {
                id: a.id,
                lookType: a.lookType
            }
        }

        function A(a, c) {
            return null == a ? a : {
                isFavorited: (0, b.u)(a, "isFavorited") ? a.isFavorited : void 0
            }
        }

        function B(a) {
            if (void 0 !== a) return null === a ? null : {
                itemType: a.itemType,
                itemId: a.itemId,
                days: a.days
            }
        }

        function C(a) {
            return a
        }
        var D = b._;

        function E() {
            return null !== D && D.apply(this, arguments) || this
        }
        d(E, D), E.prototype.avatarUniverseLinkGetLinkedAvatarsByUniverseRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling avatarUniverseLinkGetLinkedAvatarsByUniverse.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/universes/{universeId}/avatars".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/universes/{universeId}/avatars",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    lookIds: (0, b.u)(a, "lookIds") ? a.lookIds : void 0
                                }
                            })]
                    }
                })
            })
        }, E.prototype.avatarUniverseLinkGetLinkedAvatarsByUniverse = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.avatarUniverseLinkGetLinkedAvatarsByUniverseRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, E.prototype.avatarUniverseLinkLinkAvatarsToUniverseRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling avatarUniverseLinkLinkAvatarsToUniverse.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universes/{universeId}/avatars/link".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/universes/{universeId}/avatars/link",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        lookIds: a.lookIds
                                    }
                                }(a.avatarUniverseLinkLinkAvatarsToUniverseRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    success: (0, b.u)(a, "success") ? a.success : void 0,
                                    errorMessage: (0, b.u)(a, "errorMessage") ? a.errorMessage : void 0,
                                    results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(j) : void 0
                                }
                            })]
                    }
                })
            })
        }, E.prototype.avatarUniverseLinkLinkAvatarsToUniverse = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.avatarUniverseLinkLinkAvatarsToUniverseRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, E.prototype.avatarUniverseLinkUnlinkAvatarsFromUniverseRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling avatarUniverseLinkUnlinkAvatarsFromUniverse.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universes/{universeId}/avatars/unlink".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/universes/{universeId}/avatars/unlink",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        lookIds: a.lookIds
                                    }
                                }(a.avatarUniverseLinkUnlinkAvatarsFromUniverseRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    success: (0, b.u)(a, "success") ? a.success : void 0,
                                    errorMessage: (0, b.u)(a, "errorMessage") ? a.errorMessage : void 0,
                                    results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(j) : void 0
                                }
                            })]
                    }
                })
            })
        }, E.prototype.avatarUniverseLinkUnlinkAvatarsFromUniverse = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.avatarUniverseLinkUnlinkAvatarsFromUniverseRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        };
        var F = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.lookCreateLookRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/looks/create",
                                    schemaPath: "/v1/looks/create",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description,
                                            displayProperties: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    backgroundType: a.backgroundType,
                                                    backgroundValue: a.backgroundValue,
                                                    emoteAssetId: a.emoteAssetId
                                                }
                                            }(a.displayProperties),
                                            avatarProperties: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    playerAvatarType: a.playerAvatarType,
                                                    bodyColor3s: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            headColor3: a.headColor3,
                                                            leftArmColor3: a.leftArmColor3,
                                                            leftLegColor3: a.leftLegColor3,
                                                            rightArmColor3: a.rightArmColor3,
                                                            rightLegColor3: a.rightLegColor3,
                                                            torsoColor3: a.torsoColor3
                                                        }
                                                    }(a.bodyColor3s),
                                                    scale: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            height: a.height,
                                                            width: a.width,
                                                            head: a.head,
                                                            proportion: a.proportion,
                                                            bodyType: a.bodyType,
                                                            depth: a.depth
                                                        }
                                                    }(a.scale)
                                                }
                                            }(a.avatarProperties),
                                            assets: void 0 === a.assets ? void 0 : null === a.assets ? null : a.assets.map(i),
                                            lookType: a.lookType,
                                            validationType: a.validationType,
                                            groupId: a.groupId
                                        }
                                    }(a.lookCreateLookRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        id: (0, b.u)(a, "id") ? a.id : void 0,
                                        errorCode: (0, b.u)(a, "errorCode") ? a.errorCode : void 0,
                                        errorDescription: (0, b.u)(a, "errorDescription") ? a.errorDescription : void 0,
                                        warnings: (0, b.u)(a, "warnings") ? null === a.warnings ? null : a.warnings.map(m) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookCreateLook = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookCreateLookRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookCreateLookFavoriteRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/looks/favorite/create",
                                    schemaPath: "/v1/looks/favorite/create",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: z(a.lookCreateLookFavoriteRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return A(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookCreateLookFavorite = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookCreateLookFavoriteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookDeleteAvatarRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.lookId || void 0 === a.lookId) throw new b.w("lookId", "Required parameter requestParameters.lookId was null or undefined when calling lookDeleteAvatar.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/looks/{lookId}".replace("{".concat("lookId", "}"), encodeURIComponent(String(a.lookId))),
                                    schemaPath: "/v1/looks/{lookId}",
                                    method: "DELETE",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.lookDeleteAvatar = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookDeleteAvatarRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.lookDeleteLookFavoriteRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/looks/favorite/delete",
                                    schemaPath: "/v1/looks/favorite/delete",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: z(a.lookCreateLookFavoriteRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return A(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookDeleteLookFavorite = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookDeleteLookFavoriteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetFavoriteLookRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.lookId || void 0 === a.lookId) throw new b.w("lookId", "Required parameter requestParameters.lookId was null or undefined when calling lookGetFavoriteLook.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/looks/{lookId}/favorite".replace("{".concat("lookId", "}"), encodeURIComponent(String(a.lookId))),
                                    schemaPath: "/v1/looks/{lookId}/favorite",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return A(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetFavoriteLook = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookGetFavoriteLookRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetFavoritedLooksPagedRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.userId && (d.userId = a.userId), void 0 !== a.lookType && (d.lookType = a.lookType), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.isPrevious && (d.isPrevious = a.isPrevious), e = {}, [4, this.request({
                                    path: "/v1/looks/favorites",
                                    schemaPath: "/v1/looks/favorites",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        lookIds: (0, b.u)(a, "lookIds") ? a.lookIds : void 0,
                                        previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetFavoritedLooksPaged = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookGetFavoritedLooksPagedRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetFeaturesEnabledRaw = function(a) {
                return e(this, void 0, void 0, function() {
                    var c, d, e;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/me/features",
                                    schemaPath: "/v1/me/features",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, a)];
                            case 1:
                                return e = f.sent(), [2, new b.H(e, function(a) {
                                    return null == a ? a : {
                                        makeupLookStudioCreation: (0, b.u)(a, "makeupLookStudioCreation") ? a.makeupLookStudioCreation : void 0,
                                        avatarLookStudioCreation: (0, b.u)(a, "avatarLookStudioCreation") ? a.avatarLookStudioCreation : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetFeaturesEnabled = function(a) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.lookGetFeaturesEnabledRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetLookDetailRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.lookId || void 0 === a.lookId) throw new b.w("lookId", "Required parameter requestParameters.lookId was null or undefined when calling lookGetLookDetail.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/looks/{LookId}".replace("{".concat("lookId", "}"), encodeURIComponent(String(a.lookId))),
                                    schemaPath: "/v1/looks/{LookId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    var c;
                                    return null == a ? a : {
                                        look: (0, b.u)(a, "look") ? null == (c = a.look) ? c : {
                                            lookId: (0, b.u)(c, "lookId") ? c.lookId : void 0,
                                            items: (0, b.u)(c, "items") ? null === c.items ? null : c.items.map(r) : void 0,
                                            totalPrice: (0, b.u)(c, "totalPrice") ? c.totalPrice : void 0,
                                            totalPremiumPrice: (0, b.u)(c, "totalPremiumPrice") ? c.totalPremiumPrice : void 0,
                                            createdTime: (0, b.u)(c, "createdTime") ? new Date(c.createdTime) : void 0,
                                            updatedTime: (0, b.u)(c, "updatedTime") ? new Date(c.updatedTime) : void 0
                                        } : void 0,
                                        errorCode: (0, b.u)(a, "errorCode") ? a.errorCode : void 0,
                                        errorDescription: (0, b.u)(a, "errorDescription") ? a.errorDescription : void 0,
                                        warnings: (0, b.u)(a, "warnings") ? null === a.warnings ? null : a.warnings.map(m) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetLookDetail = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookGetLookDetailRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetLooksByCuratorRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.curatorUserIdString || void 0 === a.curatorUserIdString) throw new b.w("curatorUserIdString", "Required parameter requestParameters.curatorUserIdString was null or undefined when calling lookGetLooksByCurator.");
                                return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.isPrevious && (d.isPrevious = a.isPrevious), e = {}, [4, this.request({
                                    path: "/v1/users/{curatorUserIdString}/looks".replace("{".concat("curatorUserIdString", "}"), encodeURIComponent(String(a.curatorUserIdString))),
                                    schemaPath: "/v1/users/{curatorUserIdString}/looks",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetLooksByCurator = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookGetLooksByCuratorRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetLooksByCuratorAndTypeRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.curatorUserIdString || void 0 === a.curatorUserIdString) throw new b.w("curatorUserIdString", "Required parameter requestParameters.curatorUserIdString was null or undefined when calling lookGetLooksByCuratorAndType.");
                                if (null === a.lookType || void 0 === a.lookType) throw new b.w("lookType", "Required parameter requestParameters.lookType was null or undefined when calling lookGetLooksByCuratorAndType.");
                                return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.isPrevious && (d.isPrevious = a.isPrevious), void 0 !== a.universeId && (d.universeId = a.universeId), e = {}, [4, this.request({
                                    path: "/v1/users/{curatorUserIdString}/looks/{lookType}".replace("{".concat("curatorUserIdString", "}"), encodeURIComponent(String(a.curatorUserIdString))).replace("{".concat("lookType", "}"), encodeURIComponent(String(a.lookType))),
                                    schemaPath: "/v1/users/{curatorUserIdString}/looks/{lookType}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetLooksByCuratorAndType = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookGetLooksByCuratorAndTypeRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookGetLooksByGroupCuratorAndTypeRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.curatorGroupIdString || void 0 === a.curatorGroupIdString) throw new b.w("curatorGroupIdString", "Required parameter requestParameters.curatorGroupIdString was null or undefined when calling lookGetLooksByGroupCuratorAndType.");
                                if (null === a.lookType || void 0 === a.lookType) throw new b.w("lookType", "Required parameter requestParameters.lookType was null or undefined when calling lookGetLooksByGroupCuratorAndType.");
                                return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.isPrevious && (d.isPrevious = a.isPrevious), void 0 !== a.universeId && (d.universeId = a.universeId), e = {}, [4, this.request({
                                    path: "/v1/groups/{curatorGroupIdString}/looks/{lookType}".replace("{".concat("curatorGroupIdString", "}"), encodeURIComponent(String(a.curatorGroupIdString))).replace("{".concat("lookType", "}"), encodeURIComponent(String(a.lookType))),
                                    schemaPath: "/v1/groups/{curatorGroupIdString}/looks/{lookType}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookGetLooksByGroupCuratorAndType = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookGetLooksByGroupCuratorAndTypeRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookPreviewLookRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/looks/preview",
                                    schemaPath: "/v1/looks/preview",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assets: void 0 === a.assets ? void 0 : null === a.assets ? null : a.assets.map(i),
                                            lookType: a.lookType,
                                            validationType: a.validationType,
                                            groupId: a.groupId
                                        }
                                    }(a.lookPreviewLookRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    var c;
                                    return null == a ? a : {
                                        look: (0, b.u)(a, "look") ? null == (c = a.look) ? c : {
                                            totalValue: (0, b.u)(c, "totalValue") ? c.totalValue : void 0,
                                            totalPrice: (0, b.u)(c, "totalPrice") ? c.totalPrice : void 0,
                                            items: (0, b.u)(c, "items") ? null === c.items ? null : c.items.map(u) : void 0
                                        } : void 0,
                                        errorCode: (0, b.u)(a, "errorCode") ? a.errorCode : void 0,
                                        errorDescription: (0, b.u)(a, "errorDescription") ? a.errorDescription : void 0,
                                        warnings: (0, b.u)(a, "warnings") ? null === a.warnings ? null : a.warnings.map(m) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookPreviewLook = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookPreviewLookRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookPurchaseDetailsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/looks/purchase-details",
                                    schemaPath: "/v1/looks/purchase-details",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assets: void 0 === a.assets ? void 0 : null === a.assets ? null : a.assets.map(i)
                                        }
                                    }(a.lookPurchaseDetailsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        assets: (0, b.u)(a, "assets") ? null === a.assets ? null : a.assets.map(h) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookPurchaseDetails = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookPurchaseDetailsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookUpdateLookRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.lookId || void 0 === a.lookId) throw new b.w("lookId", "Required parameter requestParameters.lookId was null or undefined when calling lookUpdateLook.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/looks/{lookId}".replace("{".concat("lookId", "}"), encodeURIComponent(String(a.lookId))),
                                    schemaPath: "/v1/looks/{lookId}",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description
                                        }
                                    }(a.lookUpdateLookRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.lookUpdateLook = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookUpdateLookRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c
        }(b._);
        (function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            d(c, a), c.prototype.lookV2GetLookDetailByOutfitIdV2Raw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.outfitId || void 0 === a.outfitId) throw new b.w("outfitId", "Required parameter requestParameters.outfitId was null or undefined when calling lookV2GetLookDetailByOutfitIdV2.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/looks/by-outfit/{outfitId}".replace("{".concat("outfitId", "}"), encodeURIComponent(String(a.outfitId))),
                                    schemaPath: "/v2/looks/by-outfit/{outfitId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return v(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookV2GetLookDetailByOutfitIdV2 = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookV2GetLookDetailByOutfitIdV2Raw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookV2GetLookDetailV2Raw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.lookId || void 0 === a.lookId) throw new b.w("lookId", "Required parameter requestParameters.lookId was null or undefined when calling lookV2GetLookDetailV2.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/looks/{LookId}".replace("{".concat("lookId", "}"), encodeURIComponent(String(a.lookId))),
                                    schemaPath: "/v2/looks/{LookId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return v(a)
                                })]
                        }
                    })
                })
            }, c.prototype.lookV2GetLookDetailV2 = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookV2GetLookDetailV2Raw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.lookV2PurchaseLookV2Raw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.lookId || void 0 === a.lookId) throw new b.w("lookId", "Required parameter requestParameters.lookId was null or undefined when calling lookV2PurchaseLookV2.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/looks/{LookId}/purchase".replace("{".concat("lookId", "}"), encodeURIComponent(String(a.lookId))),
                                    schemaPath: "/v2/looks/{LookId}/purchase",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            id: a.id,
                                            idempotencyKey: a.idempotencyKey,
                                            expectedPrice: a.expectedPrice,
                                            excludedAssets: void 0 === a.excludedAssets ? void 0 : null === a.excludedAssets ? null : Array.from(a.excludedAssets),
                                            excludedBundles: void 0 === a.excludedBundles ? void 0 : null === a.excludedBundles ? null : Array.from(a.excludedBundles),
                                            timedOptions: void 0 === a.timedOptions ? void 0 : null === a.timedOptions ? null : a.timedOptions.map(B)
                                        }
                                    }(a.lookV2PurchaseLookV2Request)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        purchaseLookStatus: (0, b.u)(a, "purchaseLookStatus") ? a.purchaseLookStatus : void 0,
                                        assetPurchaseStatus: (0, b.u)(a, "assetPurchaseStatus") ? null === a.assetPurchaseStatus ? null : (0, b.A)(a.assetPurchaseStatus, C) : void 0,
                                        bundlePurchaseStatus: (0, b.u)(a, "bundlePurchaseStatus") ? null === a.bundlePurchaseStatus ? null : (0, b.A)(a.bundlePurchaseStatus, C) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lookV2PurchaseLookV2 = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lookV2PurchaseLookV2Raw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        })(b._), a.s(["B", 0, F, "L", 0, {
            Free: "Free",
            OffSale: "OffSale",
            NoResellers: "NoResellers",
            InExperience: "InExperience",
            ContentDeleted: "ContentDeleted"
        }, "V", 0, {
            Invalid: "Invalid",
            User: "User",
            Group: "Group"
        }, "W", 0, function(a) {
            return !0
        }])
    }, 322489, a => {
        var b = a.i(776203),
            c = a.i(791540),
            d = a.i(415858),
            e = a.i(272593),
            f = a.i(185915);
        class g extends d._ {
            getLookDetail(a) {
                return this.request({
                    path: "/v2/looks/".concat(a),
                    schemaPath: "/v2/looks/{LookId}",
                    method: "GET",
                    headers: {}
                }).then(a => a.json())
            }
            getLooksByCuratorAndType(a, b, c, d, e) {
                return this.looksV1Api.lookGetLooksByCuratorAndType({
                    curatorUserIdString: a,
                    lookType: b,
                    limit: c,
                    cursor: d,
                    isPrevious: e
                })
            }
            getLooksByGroupAndType(a, b, c, d, e) {
                return this.looksV1Api.lookGetLooksByGroupCuratorAndType({
                    curatorGroupIdString: a,
                    lookType: b,
                    limit: c,
                    cursor: d,
                    isPrevious: e
                })
            }
            deleteLook(a) {
                return this.looksV1Api.lookDeleteAvatar({
                    lookId: a
                })
            }
            updateLook(a, b, c) {
                return this.looksV1Api.lookUpdateLook({
                    lookId: a,
                    lookUpdateLookRequest: {
                        name: b,
                        description: c
                    }
                })
            }
            constructor() {
                let a = (0, e.f)("look-api", "bedev2");
                super(a), (0, b._)(this, "looksV1Api", void 0), this.looksV1Api = new c.B(a)
            }
        }
        let h = new g;
        a.s(["U", 0, h, "W", 0, async function(a) {
            let b = (0, f.f)(a);
            if (b) try {
                var d;
                let a = await b.clone().json();
                return "object" == typeof a && null !== a && (0, c.W)(a) && null != (d = a.errorCode) ? d : void 0
            } catch (a) {
                return
            }
        }, "q", 0, {
            ModeratedText: 8
        }])
    }]);
})()

//# debugId=02f075bc-d3b5-300b-aa08-ffdfc5923e37
//# sourceMappingURL=00y62t025ylxg.js.map