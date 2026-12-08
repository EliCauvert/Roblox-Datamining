;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "6d178f07-1cd3-9417-b50a-1fb9ba04ea80")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 28918, a => {
    "use strict";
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
        var c, d;
        return null == (c = a) ? c : {
            collectibleItemInstanceId: (0, b.u)(c, "collectibleItemInstanceId") ? c.collectibleItemInstanceId : void 0,
            renter: (0, b.u)(c, "renter") ? null == (d = c.renter) ? d : {
                id: (0, b.u)(d, "id") ? d.id : void 0,
                name: (0, b.u)(d, "name") ? d.name : void 0
            } : void 0,
            timeRemainingInSeconds: (0, b.u)(c, "timeRemainingInSeconds") ? c.timeRemainingInSeconds : void 0
        }
    }

    function g(a) {
        var c;
        return null == (c = a) ? c : {
            offerId: (0, b.u)(c, "offerId") ? c.offerId : void 0,
            localizedDescription: (0, b.u)(c, "localizedDescription") ? c.localizedDescription : void 0,
            selected: (0, b.u)(c, "selected") ? c.selected : void 0
        }
    }

    function h(a) {
        var c;
        return null == (c = a) ? c : {
            message: (0, b.u)(c, "message") ? c.message : void 0,
            code: (0, b.u)(c, "code") ? c.code : void 0
        }
    }

    function i(a) {
        var c;
        return null == (c = a) ? c : {
            robuxDiscountAmount: (0, b.u)(c, "robuxDiscountAmount") ? c.robuxDiscountAmount : void 0,
            robuxDiscountPercentage: (0, b.u)(c, "robuxDiscountPercentage") ? c.robuxDiscountPercentage : void 0,
            discountCampaign: (0, b.u)(c, "discountCampaign") ? c.discountCampaign : void 0,
            localizedDiscountAttribution: (0, b.u)(c, "localizedDiscountAttribution") ? c.localizedDiscountAttribution : void 0,
            discountType: (0, b.u)(c, "discountType") ? c.discountType : void 0,
            discountId: (0, b.u)(c, "discountId") ? c.discountId : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function j(a, c) {
        return null == a ? a : {
            originalPrice: (0, b.u)(a, "originalPrice") ? a.originalPrice : void 0,
            totalDiscountPercentage: (0, b.u)(a, "totalDiscountPercentage") ? a.totalDiscountPercentage : void 0,
            totalDiscountAmount: (0, b.u)(a, "totalDiscountAmount") ? a.totalDiscountAmount : void 0,
            discounts: (0, b.u)(a, "discounts") ? null === a.discounts ? null : a.discounts.map(i) : void 0
        }
    }

    function k(a) {
        var c;
        return null == (c = a) ? c : {
            collectibleItemId: (0, b.u)(c, "collectibleItemId") ? c.collectibleItemId : void 0,
            priceInRobux: (0, b.u)(c, "priceInRobux") ? c.priceInRobux : void 0,
            regularPriceInRobux: (0, b.u)(c, "regularPriceInRobux") ? c.regularPriceInRobux : void 0,
            discountInformation: (0, b.u)(c, "discountInformation") ? j(c.discountInformation) : void 0
        }
    }

    function l(a) {
        if (void 0 !== a) return null === a ? null : {
            collectibleItemId: a.collectibleItemId,
            isPermanent: a.isPermanent,
            rentalDays: a.rentalDays
        }
    }

    function m(a) {
        var c, d;
        return null == (c = a) ? c : {
            icon: (0, b.u)(c, "icon") ? c.icon : void 0,
            localizedText: (0, b.u)(c, "localizedText") ? c.localizedText : void 0,
            offerId: (0, b.u)(c, "offerId") ? c.offerId : void 0,
            offerStatus: (0, b.u)(c, "offerStatus") ? c.offerStatus : void 0,
            modal: (0, b.u)(c, "modal") ? null == (d = c.modal) ? d : {
                modalHeroIcon: (0, b.u)(d, "modalHeroIcon") ? d.modalHeroIcon : void 0,
                modalTitle: (0, b.u)(d, "modalTitle") ? d.modalTitle : void 0,
                offerBodyLinkText: (0, b.u)(d, "offerBodyLinkText") ? d.offerBodyLinkText : void 0,
                termsModalTitle: (0, b.u)(d, "termsModalTitle") ? d.termsModalTitle : void 0,
                termsBody: (0, b.u)(d, "termsBody") ? d.termsBody : void 0
            } : void 0
        }
    }

    function n(a) {
        var c;
        return null == (c = a) ? c : {
            collectibleItemId: (0, b.u)(c, "collectibleItemId") ? c.collectibleItemId : void 0,
            collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
            targetId: (0, b.u)(c, "targetId") ? c.targetId : void 0,
            targetType: (0, b.u)(c, "targetType") ? c.targetType : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0
        }
    }

    function o(a) {
        var c;
        return null == (c = a) ? c : {
            collectibleInstanceId: (0, b.u)(c, "collectibleInstanceId") ? c.collectibleInstanceId : void 0,
            collectibleItemId: (0, b.u)(c, "collectibleItemId") ? c.collectibleItemId : void 0,
            collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
            serialNumber: (0, b.u)(c, "serialNumber") ? c.serialNumber : void 0,
            isHeld: (0, b.u)(c, "isHeld") ? c.isHeld : void 0,
            saleState: (0, b.u)(c, "saleState") ? c.saleState : void 0,
            price: (0, b.u)(c, "price") ? c.price : void 0,
            discountInformation: (0, b.u)(c, "discountInformation") ? j(c.discountInformation) : void 0
        }
    }

    function p(a) {
        var c;
        return null == (c = a) ? c : {
            priceFloor: (0, b.u)(c, "priceFloor") ? c.priceFloor : void 0
        }
    }

    function q(a) {
        var c;
        return null == (c = a) ? c : {
            value: (0, b.u)(c, "value") ? c.value : void 0,
            date: (0, b.u)(c, "date") ? new Date(c.date) : void 0
        }
    }

    function r(a) {
        var c;
        return null == (c = a) ? c : {
            rentalDays: (0, b.u)(c, "rentalDays") ? c.rentalDays : void 0,
            priceInRobux: (0, b.u)(c, "priceInRobux") ? c.priceInRobux : void 0,
            discountInformation: (0, b.u)(c, "discountInformation") ? j(c.discountInformation) : void 0
        }
    }

    function s(a) {
        var c, d;
        return null == (c = a) ? c : {
            collectibleProductId: (0, b.u)(c, "collectibleProductId") ? c.collectibleProductId : void 0,
            collectibleItemInstanceId: (0, b.u)(c, "collectibleItemInstanceId") ? c.collectibleItemInstanceId : void 0,
            seller: (0, b.u)(c, "seller") ? null == (d = c.seller) ? d : {
                hasVerifiedBadge: (0, b.u)(d, "hasVerifiedBadge") ? d.hasVerifiedBadge : void 0,
                sellerId: (0, b.u)(d, "sellerId") ? d.sellerId : void 0,
                sellerType: (0, b.u)(d, "sellerType") ? d.sellerType : void 0,
                name: (0, b.u)(d, "name") ? d.name : void 0
            } : void 0,
            price: (0, b.u)(c, "price") ? c.price : void 0,
            serialNumber: (0, b.u)(c, "serialNumber") ? c.serialNumber : void 0,
            errorMessage: (0, b.u)(c, "errorMessage") ? c.errorMessage : void 0,
            discountInformation: (0, b.u)(c, "discountInformation") ? j(c.discountInformation) : void 0,
            rentalOptions: (0, b.u)(c, "rentalOptions") ? null === c.rentalOptions ? null : c.rentalOptions.map(r) : void 0
        }
    }

    function t(a, c) {
        return null == a ? a : {
            purchaseResult: (0, b.u)(a, "purchaseResult") ? a.purchaseResult : void 0,
            purchased: (0, b.u)(a, "purchased") ? a.purchased : void 0,
            pending: (0, b.u)(a, "pending") ? a.pending : void 0,
            errorMessage: (0, b.u)(a, "errorMessage") ? a.errorMessage : void 0,
            reason: (0, b.u)(a, "reason") ? a.reason : void 0
        }
    }
    let u = new(function(a) {
        function i() {
            return null !== a && a.apply(this, arguments) || this
        }
        return function(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function d() {
                this.constructor = a
            }
            c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
        }(i, a), i.prototype.marketplaceSalesCheckCreationAccessRaw = function(a) {
            return d(this, void 0, void 0, function() {
                var c, d, f;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/item/check-creation-access",
                                schemaPath: "/v1/item/check-creation-access",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return f = e.sent(), [2, new b.H(f, function(a) {
                                return null == a ? a : {
                                    accessAllowed: (0, b.u)(a, "accessAllowed") ? a.accessAllowed : void 0,
                                    daysToUnblock: (0, b.u)(a, "daysToUnblock") ? a.daysToUnblock : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesCheckCreationAccess = function(a) {
            return d(this, void 0, void 0, function() {
                return e(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.marketplaceSalesCheckCreationAccessRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGeneratePurchaseAuthTokenRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGeneratePurchaseAuthToken.");
                            if (null === a.marketplaceSalesGeneratePurchaseAuthTokenRequest || void 0 === a.marketplaceSalesGeneratePurchaseAuthTokenRequest) throw new b.w("marketplaceSalesGeneratePurchaseAuthTokenRequest", "Required parameter requestParameters.marketplaceSalesGeneratePurchaseAuthTokenRequest was null or undefined when calling marketplaceSalesGeneratePurchaseAuthToken.");
                            return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (f["Roblox-Place-Id"] = String(a.robloxPlaceId)), void 0 !== a.robloxGameId && null !== a.robloxGameId && (f["Roblox-Game-Id"] = String(a.robloxGameId)), [4, this.request({
                                path: "/v1/item/{itemId}/generate-purchase-auth-token".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/generate-purchase-auth-token",
                                method: "POST",
                                headers: f,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        purchaserId: a.purchaserId,
                                        purchaserType: a.purchaserType,
                                        idempotencyKey: a.idempotencyKey,
                                        collectibleProductId: a.collectibleProductId
                                    }
                                }(a.marketplaceSalesGeneratePurchaseAuthTokenRequest)
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    purchaseAuthToken: (0, b.u)(a, "purchaseAuthToken") ? a.purchaseAuthToken : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGeneratePurchaseAuthToken = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGeneratePurchaseAuthTokenRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetCartPricingRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, i;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.marketplaceSalesGetCartPricingRequest || void 0 === a.marketplaceSalesGetCartPricingRequest) throw new b.w("marketplaceSalesGetCartPricingRequest", "Required parameter requestParameters.marketplaceSalesGetCartPricingRequest was null or undefined when calling marketplaceSalesGetCartPricing.");
                            return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/cart-pricing",
                                schemaPath: "/v1/cart-pricing",
                                method: "POST",
                                headers: f,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        items: a.items.map(l),
                                        featureKey: a.featureKey,
                                        unselectedOffers: a.unselectedOffers
                                    }
                                }(a.marketplaceSalesGetCartPricingRequest)
                            }, c)];
                        case 1:
                            return i = e.sent(), [2, new b.H(i, function(a) {
                                return null == a ? a : {
                                    items: (0, b.u)(a, "items") ? null === a.items ? null : a.items.map(k) : void 0,
                                    savingsSummary: (0, b.u)(a, "savingsSummary") ? a.savingsSummary : void 0,
                                    availableOffers: (0, b.u)(a, "availableOffers") ? null === a.availableOffers ? null : a.availableOffers.map(g) : void 0,
                                    errors: (0, b.u)(a, "errors") ? null === a.errors ? null : a.errors.map(h) : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetCartPricing = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetCartPricingRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetItemResaleDataRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetItemResaleData.");
                            return d = {}, f = {}, [4, this.request({
                                path: "/v1/item/{itemId}/resale-data".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/resale-data",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    priceDataPoints: (0, b.u)(a, "priceDataPoints") ? null === a.priceDataPoints ? null : a.priceDataPoints.map(q) : void 0,
                                    volumeDataPoints: (0, b.u)(a, "volumeDataPoints") ? null === a.volumeDataPoints ? null : a.volumeDataPoints.map(q) : void 0,
                                    recentAveragePrice: (0, b.u)(a, "recentAveragePrice") ? a.recentAveragePrice : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetItemResaleData = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetItemResaleDataRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetItemResellableInstancesRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetItemResellableInstances.");
                            return d = {}, void 0 !== a.ownerId && (d.OwnerId = a.ownerId), void 0 !== a.ownerType && (d.OwnerType = a.ownerType), void 0 !== a.cursor && (d.Cursor = a.cursor), void 0 !== a.limit && (d.Limit = a.limit), f = {}, [4, this.request({
                                path: "/v1/item/{itemId}/resellable-instances".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/resellable-instances",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    itemInstances: (0, b.u)(a, "itemInstances") ? null === a.itemInstances ? null : a.itemInstances.map(o) : void 0,
                                    previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                    nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetItemResellableInstances = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetItemResellableInstancesRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetItemResellersRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetItemResellers.");
                            return d = {}, void 0 !== a.cursor && (d.Cursor = a.cursor), void 0 !== a.limit && (d.Limit = a.limit), f = {}, [4, this.request({
                                path: "/v1/item/{itemId}/resellers".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/resellers",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(s) : void 0,
                                    previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                    nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetItemResellers = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetItemResellersRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetOffersForUserRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling marketplaceSalesGetOffersForUser.");
                            if (null === a.featureKey || void 0 === a.featureKey) throw new b.w("featureKey", "Required parameter requestParameters.featureKey was null or undefined when calling marketplaceSalesGetOffersForUser.");
                            return d = {}, void 0 !== a.userId && (d.userId = a.userId), void 0 !== a.featureKey && (d.featureKey = a.featureKey), void 0 !== a.offerId && (d.offerId = a.offerId), f = {}, [4, this.request({
                                path: "/v1/offers",
                                schemaPath: "/v1/offers",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    offers: (0, b.u)(a, "offers") ? null === a.offers ? null : a.offers.map(m) : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetOffersForUser = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetOffersForUserRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetResaleParametersRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetResaleParameters.");
                            return d = {}, f = {}, [4, this.request({
                                path: "/v1/item/{itemId}/get-resale-parameters".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/get-resale-parameters",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    resalePercentageFee: (0, b.u)(a, "resalePercentageFee") ? a.resalePercentageFee : void 0,
                                    minimumFee: (0, b.u)(a, "minimumFee") ? a.minimumFee : void 0,
                                    resellableLimitedItemPriceFloors: (0, b.u)(a, "resellableLimitedItemPriceFloors") ? null === a.resellableLimitedItemPriceFloors ? null : (0, b.A)(a.resellableLimitedItemPriceFloors, p) : void 0,
                                    priceFloor: (0, b.u)(a, "priceFloor") ? a.priceFloor : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetResaleParameters = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetResaleParametersRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetResellerRentalStatusRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, g, h;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetResellerRentalStatus.");
                            return d = {}, g = {}, [4, this.request({
                                path: "/v1/item/{itemId}/reseller-rental-status".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/reseller-rental-status",
                                method: "GET",
                                headers: g,
                                query: d
                            }, c)];
                        case 1:
                            return h = e.sent(), [2, new b.H(h, function(a) {
                                return null == a ? a : {
                                    data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(f) : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetResellerRentalStatus = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetResellerRentalStatusRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetUniverseProductConfigurationRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling marketplaceSalesGetUniverseProductConfiguration.");
                            if (null === a.targetType || void 0 === a.targetType) throw new b.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling marketplaceSalesGetUniverseProductConfiguration.");
                            if (null === a.targetId || void 0 === a.targetId) throw new b.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling marketplaceSalesGetUniverseProductConfiguration.");
                            return d = {}, f = {}, [4, this.request({
                                path: "/v1/universe/{universeId}/targetType/{targetType}/targets/{targetId}/universe-product-configuration".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("targetType", "}"), encodeURIComponent(String(a.targetType))).replace("{".concat("targetId", "}"), encodeURIComponent(String(a.targetId))),
                                schemaPath: "/v1/universe/{universeId}/targetType/{targetType}/targets/{targetId}/universe-product-configuration",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    _configuration: (0, b.u)(a, "configuration") ? n(a.configuration) : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesGetUniverseProductConfiguration = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetUniverseProductConfigurationRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesListUniverseProductConfigurationsRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling marketplaceSalesListUniverseProductConfigurations.");
                            if (null === a.status || void 0 === a.status) throw new b.w("status", "Required parameter requestParameters.status was null or undefined when calling marketplaceSalesListUniverseProductConfigurations.");
                            return d = {}, void 0 !== a.cursor && (d.Cursor = a.cursor), void 0 !== a.limit && (d.Limit = a.limit), f = {}, [4, this.request({
                                path: "/v1/universe/{universeId}/status/{status}/universe-product-configurations".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("status", "}"), encodeURIComponent(String(a.status))),
                                schemaPath: "/v1/universe/{universeId}/status/{status}/universe-product-configurations",
                                method: "GET",
                                headers: f,
                                query: d
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(n) : void 0,
                                    previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                    nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                    hasMore: (0, b.u)(a, "hasMore") ? a.hasMore : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesListUniverseProductConfigurations = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesListUniverseProductConfigurationsRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesPurchaseItemRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesPurchaseItem.");
                            if (null === a.marketplaceSalesPurchaseItemRequest || void 0 === a.marketplaceSalesPurchaseItemRequest) throw new b.w("marketplaceSalesPurchaseItemRequest", "Required parameter requestParameters.marketplaceSalesPurchaseItemRequest was null or undefined when calling marketplaceSalesPurchaseItem.");
                            return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (f["Roblox-Place-Id"] = String(a.robloxPlaceId)), void 0 !== a.robloxGameId && null !== a.robloxGameId && (f["Roblox-Game-Id"] = String(a.robloxGameId)), [4, this.request({
                                path: "/v1/item/{itemId}/purchase-item".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/purchase-item",
                                method: "POST",
                                headers: f,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        expectedCurrency: a.expectedCurrency,
                                        expectedPrice: a.expectedPrice,
                                        expectedPurchaserId: a.expectedPurchaserId,
                                        expectedPurchaserType: a.expectedPurchaserType,
                                        collectibleProductId: a.collectibleProductId,
                                        placeId: a.placeId,
                                        idempotencyKey: a.idempotencyKey,
                                        purchaseAuthToken: a.purchaseAuthToken,
                                        rentalOptionDays: a.rentalOptionDays,
                                        offerIds: a.offerIds
                                    }
                                }(a.marketplaceSalesPurchaseItemRequest)
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesPurchaseItem = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesPurchaseItemRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesPurchaseResaleRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesPurchaseResale.");
                            if (null === a.marketplaceSalesPurchaseResaleRequest || void 0 === a.marketplaceSalesPurchaseResaleRequest) throw new b.w("marketplaceSalesPurchaseResaleRequest", "Required parameter requestParameters.marketplaceSalesPurchaseResaleRequest was null or undefined when calling marketplaceSalesPurchaseResale.");
                            return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (f["Roblox-Place-Id"] = String(a.robloxPlaceId)), void 0 !== a.robloxGameId && null !== a.robloxGameId && (f["Roblox-Game-Id"] = String(a.robloxGameId)), [4, this.request({
                                path: "/v1/item/{itemId}/purchase-resale".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))),
                                schemaPath: "/v1/item/{itemId}/purchase-resale",
                                method: "POST",
                                headers: f,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        expectedCurrency: a.expectedCurrency,
                                        expectedPrice: a.expectedPrice,
                                        expectedPurchaserId: a.expectedPurchaserId,
                                        expectedPurchaserType: a.expectedPurchaserType,
                                        collectibleProductId: a.collectibleProductId,
                                        collectibleItemInstanceId: a.collectibleItemInstanceId,
                                        idempotencyKey: a.idempotencyKey,
                                        purchaseAuthToken: a.purchaseAuthToken,
                                        rentalDays: a.rentalDays
                                    }
                                }(a.marketplaceSalesPurchaseResaleRequest)
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesPurchaseResale = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesPurchaseResaleRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesUpdateSaleRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.itemId || void 0 === a.itemId) throw new b.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesUpdateSale.");
                            if (null === a.itemInstanceId || void 0 === a.itemInstanceId) throw new b.w("itemInstanceId", "Required parameter requestParameters.itemInstanceId was null or undefined when calling marketplaceSalesUpdateSale.");
                            if (null === a.marketplaceSalesUpdateSaleRequest || void 0 === a.marketplaceSalesUpdateSaleRequest) throw new b.w("marketplaceSalesUpdateSaleRequest", "Required parameter requestParameters.marketplaceSalesUpdateSaleRequest was null or undefined when calling marketplaceSalesUpdateSale.");
                            return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/item/{itemId}/instance/{itemInstanceId}/resale".replace("{".concat("itemId", "}"), encodeURIComponent(String(a.itemId))).replace("{".concat("itemInstanceId", "}"), encodeURIComponent(String(a.itemInstanceId))),
                                schemaPath: "/v1/item/{itemId}/instance/{itemInstanceId}/resale",
                                method: "PATCH",
                                headers: f,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        price: a.price,
                                        sellerId: a.sellerId,
                                        sellerType: a.sellerType,
                                        isOnSale: a.isOnSale,
                                        collectibleProductId: a.collectibleProductId,
                                        isRentalOptIn: a.isRentalOptIn
                                    }
                                }(a.marketplaceSalesUpdateSaleRequest)
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    updateSaleResult: (0, b.u)(a, "updateSaleResult") ? a.updateSaleResult : void 0
                                }
                            })]
                    }
                })
            })
        }, i.prototype.marketplaceSalesUpdateSale = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesUpdateSaleRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i.prototype.marketplaceSalesUpdateUniverseProductConfigurationRaw = function(a, c) {
            return d(this, void 0, void 0, function() {
                var d, f, g;
                return e(this, function(e) {
                    switch (e.label) {
                        case 0:
                            if (null === a.marketplaceSalesUpdateUniverseProductConfigurationRequest || void 0 === a.marketplaceSalesUpdateUniverseProductConfigurationRequest) throw new b.w("marketplaceSalesUpdateUniverseProductConfigurationRequest", "Required parameter requestParameters.marketplaceSalesUpdateUniverseProductConfigurationRequest was null or undefined when calling marketplaceSalesUpdateUniverseProductConfiguration.");
                            return d = {}, (f = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universe-product-configuration",
                                schemaPath: "/v1/universe-product-configuration",
                                method: "POST",
                                headers: f,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        configuration: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                collectibleItemId: a.collectibleItemId,
                                                collectibleProductId: a.collectibleProductId,
                                                targetId: a.targetId,
                                                targetType: a.targetType,
                                                universeId: a.universeId,
                                                status: a.status
                                            }
                                        }(a._configuration)
                                    }
                                }(a.marketplaceSalesUpdateUniverseProductConfigurationRequest)
                            }, c)];
                        case 1:
                            return g = e.sent(), [2, new b.H(g)]
                    }
                })
            })
        }, i.prototype.marketplaceSalesUpdateUniverseProductConfiguration = function(a, b) {
            return d(this, void 0, void 0, function() {
                return e(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.marketplaceSalesUpdateUniverseProductConfigurationRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, i
    }(b._))((0, a.i(272593).f)("marketplace-sales", "bedev2"));
    a.s(["f", 0, {
        getUniverseProductConfiguration: async function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "Asset";
            return u.marketplaceSalesGetUniverseProductConfiguration({
                universeId: a,
                targetId: b,
                targetType: c
            })
        },
        listUniverseProductConfigurations: async (a, b, c, d) => u.marketplaceSalesListUniverseProductConfigurations({
            universeId: a,
            status: b,
            limit: null != c ? c : 0,
            cursor: d
        }),
        checkCreationAccess: async () => u.marketplaceSalesCheckCreationAccess(),
        updateUniverseProductConfiguration: async function(a, b, c, d, e) {
            let f = arguments.length > 5 && void 0 !== arguments[5] ? arguments[5] : "Asset";
            await u.marketplaceSalesUpdateUniverseProductConfiguration({
                marketplaceSalesUpdateUniverseProductConfigurationRequest: {
                    _configuration: {
                        universeId: a,
                        targetType: f,
                        targetId: b,
                        status: c,
                        collectibleItemId: d,
                        collectibleProductId: e
                    }
                }
            })
        }
    }], 28918)
}]);

//# debugId=6d178f07-1cd3-9417-b50a-1fb9ba04ea80
//# sourceMappingURL=20qu0oj8y0y81.js.map