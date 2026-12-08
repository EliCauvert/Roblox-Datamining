;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "2c607d75-e6ea-5eab-31f5-7236497a3e59")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 392782, 73927, a => {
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

    function g(a) {
        var c;
        return null == (c = a) ? c : {
            playerToken: (0, b.u)(c, "playerToken") ? c.playerToken : void 0,
            id: (0, b.u)(c, "id") ? c.id : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0
        }
    }

    function h(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            title: (0, b.u)(c, "title") ? c.title : void 0,
            url: (0, b.u)(c, "url") ? c.url : void 0,
            type: (0, b.u)(c, "type") ? c.type : void 0
        }
    }

    function i(a) {
        var c, d, e;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            rootPlaceId: (0, b.u)(c, "rootPlaceId") ? c.rootPlaceId : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            sourceName: (0, b.u)(c, "sourceName") ? c.sourceName : void 0,
            sourceDescription: (0, b.u)(c, "sourceDescription") ? c.sourceDescription : void 0,
            creator: (0, b.u)(c, "creator") ? null == (d = c.creator) ? d : {
                id: (0, b.u)(d, "id") ? d.id : void 0,
                name: (0, b.u)(d, "name") ? d.name : void 0,
                type: (0, b.u)(d, "type") ? d.type : void 0,
                isRNVAccount: (0, b.u)(d, "isRNVAccount") ? d.isRNVAccount : void 0,
                hasVerifiedBadge: (0, b.u)(d, "hasVerifiedBadge") ? d.hasVerifiedBadge : void 0
            } : void 0,
            price: (0, b.u)(c, "price") ? c.price : void 0,
            allowedGearGenres: (0, b.u)(c, "allowedGearGenres") ? c.allowedGearGenres : void 0,
            allowedGearCategories: (0, b.u)(c, "allowedGearCategories") ? c.allowedGearCategories : void 0,
            isGenreEnforced: (0, b.u)(c, "isGenreEnforced") ? c.isGenreEnforced : void 0,
            copyingAllowed: (0, b.u)(c, "copyingAllowed") ? c.copyingAllowed : void 0,
            playing: (0, b.u)(c, "playing") ? c.playing : void 0,
            visits: (0, b.u)(c, "visits") ? c.visits : void 0,
            maxPlayers: (0, b.u)(c, "maxPlayers") ? c.maxPlayers : void 0,
            created: (0, b.u)(c, "created") ? new Date(c.created) : void 0,
            updated: (0, b.u)(c, "updated") ? new Date(c.updated) : void 0,
            studioAccessToApisAllowed: (0, b.u)(c, "studioAccessToApisAllowed") ? c.studioAccessToApisAllowed : void 0,
            createVipServersAllowed: (0, b.u)(c, "createVipServersAllowed") ? c.createVipServersAllowed : void 0,
            universeAvatarType: (0, b.u)(c, "universeAvatarType") ? c.universeAvatarType : void 0,
            genre: (0, b.u)(c, "genre") ? c.genre : void 0,
            genreL1: (0, b.u)(c, "genre_l1") ? c.genre_l1 : void 0,
            genreL2: (0, b.u)(c, "genre_l2") ? c.genre_l2 : void 0,
            isAllGenre: (0, b.u)(c, "isAllGenre") ? c.isAllGenre : void 0,
            isFavoritedByUser: (0, b.u)(c, "isFavoritedByUser") ? c.isFavoritedByUser : void 0,
            favoritedCount: (0, b.u)(c, "favoritedCount") ? c.favoritedCount : void 0,
            licenseDescription: (0, b.u)(c, "licenseDescription") ? c.licenseDescription : void 0,
            refundLink: (0, b.u)(c, "refundLink") ? c.refundLink : void 0,
            localizedFiatPrice: (0, b.u)(c, "localizedFiatPrice") ? c.localizedFiatPrice : void 0,
            refundPolicy: (0, b.u)(c, "refundPolicy") ? null == (e = c.refundPolicy) ? e : {
                policyText: (0, b.u)(e, "policyText") ? e.policyText : void 0,
                learnMoreBaseUrl: (0, b.u)(e, "learnMoreBaseUrl") ? e.learnMoreBaseUrl : void 0,
                locale: (0, b.u)(e, "locale") ? e.locale : void 0,
                articleId: (0, b.u)(e, "articleId") ? e.articleId : void 0
            } : void 0
        }
    }

    function j(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            assetTypeId: (0, b.u)(c, "assetTypeId") ? c.assetTypeId : void 0,
            assetType: (0, b.u)(c, "assetType") ? c.assetType : void 0,
            imageId: (0, b.u)(c, "imageId") ? c.imageId : void 0,
            videoHash: (0, b.u)(c, "videoHash") ? c.videoHash : void 0,
            videoTitle: (0, b.u)(c, "videoTitle") ? c.videoTitle : void 0,
            approved: (0, b.u)(c, "approved") ? c.approved : void 0,
            altText: (0, b.u)(c, "altText") ? c.altText : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function k(a, c) {
        return null == a ? a : {
            localizedFiatPrice: (0, b.u)(a, "localizedFiatPrice") ? a.localizedFiatPrice : void 0,
            basePriceId: (0, b.u)(a, "basePriceId") ? a.basePriceId : void 0
        }
    }

    function l(a) {
        var c;
        return null == (c = a) ? c : {
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            isForSale: (0, b.u)(c, "isForSale") ? c.isForSale : void 0,
            productId: (0, b.u)(c, "productId") ? c.productId : void 0,
            price: (0, b.u)(c, "price") ? c.price : void 0,
            sellerId: (0, b.u)(c, "sellerId") ? c.sellerId : void 0,
            fiatPurchaseData: (0, b.u)(c, "fiatPurchaseData") ? k(c.fiatPurchaseData) : void 0
        }
    }

    function m(a) {
        var c;
        return null == (c = a) ? c : {
            creatorId: (0, b.u)(c, "creatorId") ? c.creatorId : void 0,
            creatorName: (0, b.u)(c, "creatorName") ? c.creatorName : void 0,
            creatorType: (0, b.u)(c, "creatorType") ? c.creatorType : void 0,
            creatorHasVerifiedBadge: (0, b.u)(c, "creatorHasVerifiedBadge") ? c.creatorHasVerifiedBadge : void 0,
            totalUpVotes: (0, b.u)(c, "totalUpVotes") ? c.totalUpVotes : void 0,
            totalDownVotes: (0, b.u)(c, "totalDownVotes") ? c.totalDownVotes : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            placeId: (0, b.u)(c, "placeId") ? c.placeId : void 0,
            playerCount: (0, b.u)(c, "playerCount") ? c.playerCount : void 0,
            imageToken: (0, b.u)(c, "imageToken") ? c.imageToken : void 0,
            isSponsored: (0, b.u)(c, "isSponsored") ? c.isSponsored : void 0,
            nativeAdData: (0, b.u)(c, "nativeAdData") ? c.nativeAdData : void 0,
            isShowSponsoredLabel: (0, b.u)(c, "isShowSponsoredLabel") ? c.isShowSponsoredLabel : void 0,
            price: (0, b.u)(c, "price") ? c.price : void 0,
            analyticsIdentifier: (0, b.u)(c, "analyticsIdentifier") ? c.analyticsIdentifier : void 0,
            gameDescription: (0, b.u)(c, "gameDescription") ? c.gameDescription : void 0,
            genre: (0, b.u)(c, "genre") ? c.genre : void 0,
            minimumAge: (0, b.u)(c, "minimumAge") ? c.minimumAge : void 0,
            ageRecommendationDisplayName: (0, b.u)(c, "ageRecommendationDisplayName") ? c.ageRecommendationDisplayName : void 0
        }
    }

    function n(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            upVotes: (0, b.u)(c, "upVotes") ? c.upVotes : void 0,
            downVotes: (0, b.u)(c, "downVotes") ? c.downVotes : void 0
        }
    }

    function o(a) {
        var c, d;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            maxPlayers: (0, b.u)(c, "maxPlayers") ? c.maxPlayers : void 0,
            playing: (0, b.u)(c, "playing") ? c.playing : void 0,
            playerTokens: (0, b.u)(c, "playerTokens") ? c.playerTokens : void 0,
            players: (0, b.u)(c, "players") ? c.players.map(g) : void 0,
            fps: (0, b.u)(c, "fps") ? c.fps : void 0,
            ping: (0, b.u)(c, "ping") ? c.ping : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            vipServerId: (0, b.u)(c, "vipServerId") ? c.vipServerId : void 0,
            accessCode: (0, b.u)(c, "accessCode") ? c.accessCode : void 0,
            owner: (0, b.u)(c, "owner") ? null == (d = c.owner) ? d : {
                hasVerifiedBadge: (0, b.u)(d, "hasVerifiedBadge") ? d.hasVerifiedBadge : void 0,
                id: (0, b.u)(d, "id") ? d.id : void 0,
                name: (0, b.u)(d, "name") ? d.name : void 0,
                displayName: (0, b.u)(d, "displayName") ? d.displayName : void 0
            } : void 0
        }
    }

    function p(a) {
        var c;
        return null == (c = a) ? c : {
            active: (0, b.u)(c, "active") ? c.active : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            placeId: (0, b.u)(c, "placeId") ? c.placeId : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            ownerId: (0, b.u)(c, "ownerId") ? c.ownerId : void 0,
            ownerName: (0, b.u)(c, "ownerName") ? c.ownerName : void 0,
            priceInRobux: (0, b.u)(c, "priceInRobux") ? c.priceInRobux : void 0,
            privateServerId: (0, b.u)(c, "privateServerId") ? c.privateServerId : void 0,
            expirationDate: (0, b.u)(c, "expirationDate") ? new Date(c.expirationDate) : void 0,
            willRenew: (0, b.u)(c, "willRenew") ? c.willRenew : void 0,
            universeName: (0, b.u)(c, "universeName") ? c.universeName : void 0
        }
    }

    function q(a) {
        var c;
        return null == (c = a) ? c : {
            placeId: (0, b.u)(c, "placeId") ? c.placeId : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            sourceName: (0, b.u)(c, "sourceName") ? c.sourceName : void 0,
            sourceDescription: (0, b.u)(c, "sourceDescription") ? c.sourceDescription : void 0,
            url: (0, b.u)(c, "url") ? c.url : void 0,
            builder: (0, b.u)(c, "builder") ? c.builder : void 0,
            builderId: (0, b.u)(c, "builderId") ? c.builderId : void 0,
            hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
            isPlayable: (0, b.u)(c, "isPlayable") ? c.isPlayable : void 0,
            reasonProhibited: (0, b.u)(c, "reasonProhibited") ? c.reasonProhibited : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            universeRootPlaceId: (0, b.u)(c, "universeRootPlaceId") ? c.universeRootPlaceId : void 0,
            price: (0, b.u)(c, "price") ? c.price : void 0,
            imageToken: (0, b.u)(c, "imageToken") ? c.imageToken : void 0,
            fiatPurchaseData: (0, b.u)(c, "fiatPurchaseData") ? k(c.fiatPurchaseData) : void 0
        }
    }

    function r(a) {
        var c;
        return null == (c = a) ? c : {
            playabilityStatus: (0, b.u)(c, "playabilityStatus") ? c.playabilityStatus : void 0,
            isPlayable: (0, b.u)(c, "isPlayable") ? c.isPlayable : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            unplayableDisplayText: (0, b.u)(c, "unplayableDisplayText") ? c.unplayableDisplayText : void 0
        }
    }

    function s(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0
        }
    }

    function t(a, c) {
        return null == a ? a : {
            clanAllowed: (0, b.u)(a, "clanAllowed") ? a.clanAllowed : void 0,
            enemyClanId: (0, b.u)(a, "enemyClanId") ? a.enemyClanId : void 0,
            friendsAllowed: (0, b.u)(a, "friendsAllowed") ? a.friendsAllowed : void 0,
            users: (0, b.u)(a, "users") ? a.users.map(s) : void 0
        }
    }

    function u(a, c) {
        return null == a ? a : {
            active: (0, b.u)(a, "active") ? a.active : void 0,
            expired: (0, b.u)(a, "expired") ? a.expired : void 0,
            expirationDate: (0, b.u)(a, "expirationDate") ? new Date(a.expirationDate) : void 0,
            price: (0, b.u)(a, "price") ? a.price : void 0,
            canRenew: (0, b.u)(a, "canRenew") ? a.canRenew : void 0,
            hasInsufficientFunds: (0, b.u)(a, "hasInsufficientFunds") ? a.hasInsufficientFunds : void 0,
            hasRecurringProfile: (0, b.u)(a, "hasRecurringProfile") ? a.hasRecurringProfile : void 0,
            hasPriceChanged: (0, b.u)(a, "hasPriceChanged") ? a.hasPriceChanged : void 0
        }
    }

    function v(a, c) {
        return null == a ? a : {
            enabled: (0, b.u)(a, "enabled") ? a.enabled : void 0
        }
    }

    function w(a, c) {
        var d, e;
        return null == a ? a : {
            id: (0, b.u)(a, "id") ? a.id : void 0,
            name: (0, b.u)(a, "name") ? a.name : void 0,
            game: (0, b.u)(a, "game") ? null == (d = a.game) ? d : {
                id: (0, b.u)(d, "id") ? d.id : void 0,
                name: (0, b.u)(d, "name") ? d.name : void 0,
                rootPlace: (0, b.u)(d, "rootPlace") ? null == (e = d.rootPlace) ? e : {
                    id: (0, b.u)(e, "id") ? e.id : void 0,
                    name: (0, b.u)(e, "name") ? e.name : void 0
                } : void 0
            } : void 0,
            joinCode: (0, b.u)(a, "joinCode") ? a.joinCode : void 0,
            active: (0, b.u)(a, "active") ? a.active : void 0,
            subscription: (0, b.u)(a, "subscription") ? u(a.subscription) : void 0,
            permissions: (0, b.u)(a, "permissions") ? t(a.permissions) : void 0,
            voiceSettings: (0, b.u)(a, "voiceSettings") ? v(a.voiceSettings) : void 0,
            link: (0, b.u)(a, "link") ? a.link : void 0
        }
    }(function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        d(c, a), c.prototype.v1GamesUniverseIdFavoritesCountGetRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdFavoritesCountGet.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/games/{universeId}/favorites/count".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/games/{universeId}/favorites/count",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    favoritesCount: (0, b.u)(a, "favoritesCount") ? a.favoritesCount : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.v1GamesUniverseIdFavoritesCountGet = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1GamesUniverseIdFavoritesCountGetRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.v1GamesUniverseIdFavoritesGetRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdFavoritesGet.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/games/{universeId}/favorites".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/games/{universeId}/favorites",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    isFavorited: (0, b.u)(a, "isFavorited") ? a.isFavorited : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.v1GamesUniverseIdFavoritesGet = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1GamesUniverseIdFavoritesGetRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.v1GamesUniverseIdFavoritesPostRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdFavoritesPost.");
                            if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GamesUniverseIdFavoritesPost.");
                            return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/games/{universeId}/favorites".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/games/{universeId}/favorites",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        isFavorited: a.isFavorited
                                    }
                                }(a.request)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g)]
                    }
                })
            })
        }, c.prototype.v1GamesUniverseIdFavoritesPost = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1GamesUniverseIdFavoritesPostRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }
    })(b._),
    function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        d(c, a), c.prototype.v1GamesPlaceIdPrivateServersGetRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1GamesPlaceIdPrivateServersGet.");
                            return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), e = {}, [4, this.request({
                                path: "/v1/games/{placeId}/private-servers".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                schemaPath: "/v1/games/{placeId}/private-servers",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    gameJoinRestricted: (0, b.u)(a, "gameJoinRestricted") ? a.gameJoinRestricted : void 0,
                                    previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                    nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                    data: (0, b.u)(a, "data") ? a.data.map(o) : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.v1GamesPlaceIdPrivateServersGet = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1GamesPlaceIdPrivateServersGetRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.v1GamesPlaceIdServersServerTypeGetRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1GamesPlaceIdServersServerTypeGet.");
                            if (null === a.serverType || void 0 === a.serverType) throw new b.w("serverType", "Required parameter requestParameters.serverType was null or undefined when calling v1GamesPlaceIdServersServerTypeGet.");
                            return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.excludeFullGames && (d.excludeFullGames = a.excludeFullGames), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                path: "/v1/games/{placeId}/servers/{serverType}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))).replace("{".concat("serverType", "}"), encodeURIComponent(String(a.serverType))),
                                schemaPath: "/v1/games/{placeId}/servers/{serverType}",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                    nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                    data: (0, b.u)(a, "data") ? a.data.map(o) : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.v1GamesPlaceIdServersServerTypeGet = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1GamesPlaceIdServersServerTypeGetRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }
    }(b._);
    var x = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.v1GamesGamesProductInfoGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeIds || void 0 === a.universeIds) throw new b.w("universeIds", "Required parameter requestParameters.universeIds was null or undefined when calling v1GamesGamesProductInfoGet.");
                                return d = {}, a.universeIds && (d.universeIds = a.universeIds.join(b.G.csv)), e = {}, [4, this.request({
                                    path: "/v1/games/games-product-info",
                                    schemaPath: "/v1/games/games-product-info",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? a.data.map(l) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesGamesProductInfoGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesGamesProductInfoGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeIds || void 0 === a.universeIds) throw new b.w("universeIds", "Required parameter requestParameters.universeIds was null or undefined when calling v1GamesGet.");
                                return d = {}, a.universeIds && (d.universeIds = a.universeIds.join(b.G.csv)), e = {}, [4, this.request({
                                    path: "/v1/games",
                                    schemaPath: "/v1/games",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? a.data.map(i) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesMultigetPlaceDetailsGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeIds || void 0 === a.placeIds) throw new b.w("placeIds", "Required parameter requestParameters.placeIds was null or undefined when calling v1GamesMultigetPlaceDetailsGet.");
                                return d = {}, a.placeIds && (d.placeIds = a.placeIds), e = {}, [4, this.request({
                                    path: "/v1/games/multiget-place-details",
                                    schemaPath: "/v1/games/multiget-place-details",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return a.map(q)
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesMultigetPlaceDetailsGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesMultigetPlaceDetailsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesMultigetPlayabilityStatusGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeIds || void 0 === a.universeIds) throw new b.w("universeIds", "Required parameter requestParameters.universeIds was null or undefined when calling v1GamesMultigetPlayabilityStatusGet.");
                                return d = {}, a.universeIds && (d.universeIds = a.universeIds.join(b.G.csv)), e = {}, [4, this.request({
                                    path: "/v1/games/multiget-playability-status",
                                    schemaPath: "/v1/games/multiget-playability-status",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return a.map(r)
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesMultigetPlayabilityStatusGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesMultigetPlayabilityStatusGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesRecommendationsGameUniverseIdGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesRecommendationsGameUniverseIdGet.");
                                if (null === a.paginationKey || void 0 === a.paginationKey) throw new b.w("paginationKey", "Required parameter requestParameters.paginationKey was null or undefined when calling v1GamesRecommendationsGameUniverseIdGet.");
                                if (null === a.maxRows || void 0 === a.maxRows) throw new b.w("maxRows", "Required parameter requestParameters.maxRows was null or undefined when calling v1GamesRecommendationsGameUniverseIdGet.");
                                if (null === a.isTruncatedResultsEnabled || void 0 === a.isTruncatedResultsEnabled) throw new b.w("isTruncatedResultsEnabled", "Required parameter requestParameters.isTruncatedResultsEnabled was null or undefined when calling v1GamesRecommendationsGameUniverseIdGet.");
                                return d = {}, void 0 !== a.paginationKey && (d.PaginationKey = a.paginationKey), void 0 !== a.maxRows && (d.MaxRows = a.maxRows), void 0 !== a.isTruncatedResultsEnabled && (d.IsTruncatedResultsEnabled = a.isTruncatedResultsEnabled), e = {}, [4, this.request({
                                    path: "/v1/games/recommendations/game/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/recommendations/game/{universeId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        games: (0, b.u)(a, "games") ? a.games.map(m) : void 0,
                                        nextPaginationKey: (0, b.u)(a, "nextPaginationKey") ? a.nextPaginationKey : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesRecommendationsGameUniverseIdGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesRecommendationsGameUniverseIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdIconGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdIconGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/games/{universeId}/icon".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/{universeId}/icon",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        imageId: (0, b.u)(a, "imageId") ? a.imageId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdIconGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesUniverseIdIconGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdMediaGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdMediaGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/games/{universeId}/media".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/{universeId}/media",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? a.data.map(j) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdMediaGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesUniverseIdMediaGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        y = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.v1GamesUniverseIdSocialLinksListGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdSocialLinksListGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/games/{universeId}/social-links/list".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/{universeId}/social-links/list",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? a.data.map(h) : void 0,
                                        socialLinksVerificationStatus: (0, b.u)(a, "socialLinksVerificationStatus") ? a.socialLinksVerificationStatus : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdSocialLinksListGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesUniverseIdSocialLinksListGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        z = (function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            d(c, a), c.prototype.v1GamesVipServersUniverseIdPostRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesVipServersUniverseIdPost.");
                                if (null === a.requestBody || void 0 === a.requestBody) throw new b.w("requestBody", "Required parameter requestParameters.requestBody was null or undefined when calling v1GamesVipServersUniverseIdPost.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/games/vip-servers/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/vip-servers/{universeId}",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            expectedPrice: a.expectedPrice,
                                            isPurchaseConfirmed: a.isPurchaseConfirmed
                                        }
                                    }(a.requestBody)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return o(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesVipServersUniverseIdPost = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesVipServersUniverseIdPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1PrivateServersEnabledInUniverseUniverseIdGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1PrivateServersEnabledInUniverseUniverseIdGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/private-servers/enabled-in-universe/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/private-servers/enabled-in-universe/{universeId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        privateServersEnabled: (0, b.u)(a, "privateServersEnabled") ? a.privateServersEnabled : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1PrivateServersEnabledInUniverseUniverseIdGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PrivateServersEnabledInUniverseUniverseIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1PrivateServersGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.privateServerIds || void 0 === a.privateServerIds) throw new b.w("privateServerIds", "Required parameter requestParameters.privateServerIds was null or undefined when calling v1PrivateServersGet.");
                                return d = {}, a.privateServerIds && (d.privateServerIds = a.privateServerIds.join(b.G.csv)), e = {}, [4, this.request({
                                    path: "/v1/private-servers",
                                    schemaPath: "/v1/private-servers",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        privateServerResponses: (0, b.u)(a, "privateServerResponses") ? a.privateServerResponses.map(o) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1PrivateServersGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PrivateServersGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1PrivateServersMyPrivateServersGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.privateServersTab && (d.privateServersTab = a.privateServersTab), void 0 !== a.itemsPerPage && (d.itemsPerPage = a.itemsPerPage), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                    path: "/v1/private-servers/my-private-servers",
                                    schemaPath: "/v1/private-servers/my-private-servers",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        data: (0, b.u)(a, "data") ? a.data.map(p) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1PrivateServersMyPrivateServersGet = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PrivateServersMyPrivateServersGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1VipServerCanInviteUserIdGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1VipServerCanInviteUserIdGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/vip-server/can-invite/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v1/vip-server/can-invite/{userId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        canInvite: (0, b.u)(a, "canInvite") ? a.canInvite : void 0,
                                        doesOwnerPrivacyRestrictJoins: (0, b.u)(a, "doesOwnerPrivacyRestrictJoins") ? a.doesOwnerPrivacyRestrictJoins : void 0,
                                        inviteResponseType: (0, b.u)(a, "inviteResponseType") ? a.inviteResponseType : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1VipServerCanInviteUserIdGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1VipServerCanInviteUserIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling v1VipServersIdGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/vip-servers/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                    schemaPath: "/v1/vip-servers/{id}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return w(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1VipServersIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdPatchRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling v1VipServersIdPatch.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1VipServersIdPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/vip-servers/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                    schemaPath: "/v1/vip-servers/{id}",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            newJoinCode: a.newJoinCode,
                                            active: a.active
                                        }
                                    }(a.request)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return w(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdPatch = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1VipServersIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdPermissionsPatchRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling v1VipServersIdPermissionsPatch.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1VipServersIdPermissionsPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/vip-servers/{id}/permissions".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                    schemaPath: "/v1/vip-servers/{id}/permissions",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            clanAllowed: a.clanAllowed,
                                            enemyClanId: a.enemyClanId,
                                            friendsAllowed: a.friendsAllowed,
                                            usersToAdd: a.usersToAdd,
                                            usersToRemove: a.usersToRemove
                                        }
                                    }(a.request)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return t(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdPermissionsPatch = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1VipServersIdPermissionsPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdSubscriptionPatchRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling v1VipServersIdSubscriptionPatch.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1VipServersIdSubscriptionPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/vip-servers/{id}/subscription".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                    schemaPath: "/v1/vip-servers/{id}/subscription",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            active: a.active,
                                            price: a.price
                                        }
                                    }(a.request)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdSubscriptionPatch = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1VipServersIdSubscriptionPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdVoicesettingsPatchRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling v1VipServersIdVoicesettingsPatch.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1VipServersIdVoicesettingsPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/vip-servers/{id}/voicesettings".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                    schemaPath: "/v1/vip-servers/{id}/voicesettings",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            enabled: a.enabled
                                        }
                                    }(a.request)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return v(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1VipServersIdVoicesettingsPatch = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1VipServersIdVoicesettingsPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(b._), function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.v1GamesUniverseIdUserVotesPatchRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdUserVotesPatch.");
                                if (null === a.requestBody || void 0 === a.requestBody) throw new b.w("requestBody", "Required parameter requestParameters.requestBody was null or undefined when calling v1GamesUniverseIdUserVotesPatch.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/games/{universeId}/user-votes".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/{universeId}/user-votes",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            vote: a.vote
                                        }
                                    }(a.requestBody)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdUserVotesPatch = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesUniverseIdUserVotesPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdVotesGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdVotesGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/games/{universeId}/votes".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/{universeId}/votes",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return n(a)
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdVotesGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesUniverseIdVotesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdVotesUserGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdVotesUserGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/games/{universeId}/votes/user".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/games/{universeId}/votes/user",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        canVote: (0, b.u)(a, "canVote") ? a.canVote : void 0,
                                        userVote: (0, b.u)(a, "userVote") ? a.userVote : void 0,
                                        reasonForNotVoteable: (0, b.u)(a, "reasonForNotVoteable") ? a.reasonForNotVoteable : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesUniverseIdVotesUserGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesUniverseIdVotesUserGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v1GamesVotesGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeIds || void 0 === a.universeIds) throw new b.w("universeIds", "Required parameter requestParameters.universeIds was null or undefined when calling v1GamesVotesGet.");
                                return d = {}, a.universeIds && (d.universeIds = a.universeIds.join(b.G.csv)), e = {}, [4, this.request({
                                    path: "/v1/games/votes",
                                    schemaPath: "/v1/games/votes",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? a.data.map(n) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v1GamesVotesGet = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GamesVotesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._));
    a.s(["O", 0, y, "o", 0, x, "u", 0, z, "z", 0, {
        Facebook: "Facebook",
        Twitter: "Twitter",
        YouTube: "YouTube",
        Twitch: "Twitch",
        GooglePlus: "GooglePlus",
        Discord: "Discord",
        RobloxGroup: "RobloxGroup",
        Amazon: "Amazon"
    }], 73927);
    let A = (0, a.i(272593).f)("games", "bedev1"),
        B = new x(A),
        C = new y(A),
        D = new z(A);
    a.s(["f", 0, {
        async getDetails(a) {
            let b = [];
            for (let c = 0; c < a.length; c += 50) b.push(a.slice(c, c + 50));
            return {
                data: (await Promise.all(b.map(a => B.v1GamesGet({
                    universeIds: a
                })))).flatMap(a => {
                    var b;
                    return null != (b = a.data) ? b : []
                })
            }
        },
        async getSocialLinks(a) {
            var b, c, d;
            let e = await C.v1GamesUniverseIdSocialLinksListGet({
                universeId: a
            });
            return {
                ...e,
                socialLinksVerificationStatus: Number(null != (b = e.socialLinksVerificationStatus) ? b : 0),
                data: null != (c = null == (d = e.data) ? void 0 : d.filter(a => ![a.id, a.title, a.type, a.url].includes(void 0)).map(a => ({
                    linkId: a.id,
                    title: a.title,
                    url: a.url,
                    linkType: a.type
                }))) ? c : []
            }
        },
        getGameMedia: a => B.v1GamesUniverseIdMediaGet({
            universeId: a
        }),
        multigetPlaceDetails: a => B.v1GamesMultigetPlaceDetailsGet({
            placeIds: a
        }),
        multigetGameVotes: a => D.v1GamesVotesGet({
            universeIds: a
        }),
        getGameRecommendations: (a, b) => B.v1GamesRecommendationsGameUniverseIdGet({
            universeId: a,
            paginationKey: null != b ? b : "",
            maxRows: 18,
            isTruncatedResultsEnabled: !1
        })
    }], 392782)
}]);

//# debugId=2c607d75-e6ea-5eab-31f5-7236497a3e59
//# sourceMappingURL=3288q5rep8p-i.js.map