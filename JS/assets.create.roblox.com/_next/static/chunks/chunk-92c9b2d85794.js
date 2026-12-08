;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "447bc4ad-a919-c7bb-f0f1-c84e68e1dbb2")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 773057, 550631, 989616, 324562, 368851, 269780, 858832, 570006, a => {
    "use strict";
    var b, c, d, e, f, g, h, i, j = a.i(776203),
        k = a.i(415858),
        l = function(a, b) {
            return (l = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(a, b) {
                a.__proto__ = b
            } || function(a, b) {
                for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
            })(a, b)
        };

    function m(a, b) {
        if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

        function c() {
            this.constructor = a
        }
        l(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
    }

    function n(a, b, c, d) {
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

    function o(a, b) {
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

    function p(a) {
        var b, c;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "id") ? b.id : void 0,
            type: (0, k.u)(b, "type") ? b.type : void 0,
            typeId: (0, k.u)(b, "typeId") ? b.typeId : void 0,
            name: (0, k.u)(b, "name") ? b.name : void 0,
            description: (0, k.u)(b, "description") ? b.description : void 0,
            creator: (0, k.u)(b, "creator") ? null == (c = b.creator) ? c : {
                type: (0, k.u)(c, "type") ? c.type : void 0,
                typeId: (0, k.u)(c, "typeId") ? c.typeId : void 0,
                targetId: (0, k.u)(c, "targetId") ? c.targetId : void 0
            } : void 0,
            genres: (0, k.u)(b, "genres") ? b.genres : void 0,
            created: (0, k.u)(b, "created") ? new Date(b.created) : void 0,
            updated: (0, k.u)(b, "updated") ? new Date(b.updated) : void 0,
            enableComments: (0, k.u)(b, "enableComments") ? b.enableComments : void 0,
            isCopyingAllowed: (0, k.u)(b, "isCopyingAllowed") ? b.isCopyingAllowed : void 0,
            isPublicDomainEnabled: (0, k.u)(b, "isPublicDomainEnabled") ? b.isPublicDomainEnabled : void 0,
            locale: (0, k.u)(b, "locale") ? b.locale : void 0,
            localName: (0, k.u)(b, "localName") ? b.localName : void 0,
            localDescription: (0, k.u)(b, "localDescription") ? b.localDescription : void 0,
            moderationStatus: (0, k.u)(b, "moderationStatus") ? b.moderationStatus : void 0,
            isModerated: (0, k.u)(b, "isModerated") ? b.isModerated : void 0,
            reviewStatus: (0, k.u)(b, "reviewStatus") ? b.reviewStatus : void 0,
            isVersioningEnabled: (0, k.u)(b, "isVersioningEnabled") ? b.isVersioningEnabled : void 0,
            isArchivable: (0, k.u)(b, "isArchivable") ? b.isArchivable : void 0,
            canHaveThumbnail: (0, k.u)(b, "canHaveThumbnail") ? b.canHaveThumbnail : void 0
        }
    }

    function q(a) {
        var b;
        return null == (b = a) ? b : {
            assetId: (0, k.u)(b, "assetId") ? b.assetId : void 0,
            assetVersionNumber: (0, k.u)(b, "assetVersionNumber") ? b.assetVersionNumber : void 0,
            creatorType: (0, k.u)(b, "creatorType") ? b.creatorType : void 0,
            creatorTargetId: (0, k.u)(b, "creatorTargetId") ? b.creatorTargetId : void 0,
            creatingUniverseId: (0, k.u)(b, "creatingUniverseId") ? b.creatingUniverseId : void 0,
            created: (0, k.u)(b, "created") ? new Date(b.created) : void 0,
            isEqualToCurrentPublishedVersion: (0, k.u)(b, "isEqualToCurrentPublishedVersion") ? b.isEqualToCurrentPublishedVersion : void 0,
            isPublished: (0, k.u)(b, "isPublished") ? b.isPublished : void 0
        }
    }

    function r(a) {
        var b;
        return null == (b = a) ? b : {
            assetId: (0, k.u)(b, "assetId") ? b.assetId : void 0,
            versionNumber: (0, k.u)(b, "versionNumber") ? b.versionNumber : void 0,
            status: (0, k.u)(b, "status") ? b.status : void 0
        }
    }

    function s(a) {
        if (void 0 !== a) return null === a ? null : {
            name: a.name,
            type: a.type,
            targetId: a.targetId
        }
    }

    function t(a) {
        var b;
        return null == (b = a) ? b : {
            developerProductName: (0, k.u)(b, "developerProductName") ? b.developerProductName : void 0,
            revenueAmount: (0, k.u)(b, "revenueAmount") ? b.revenueAmount : void 0
        }
    }

    function u(a) {
        var b;
        return null == (b = a) ? b : {
            universeId: (0, k.u)(b, "universeId") ? b.universeId : void 0,
            yearDashMonth: (0, k.u)(b, "yearDashMonth") ? b.yearDashMonth : void 0,
            status: (0, k.u)(b, "status") ? b.status : void 0,
            spreadsheetId: (0, k.u)(b, "spreadsheetId") ? b.spreadsheetId : void 0
        }
    }

    function v(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "id") ? b.id : void 0,
            name: (0, k.u)(b, "name") ? b.name : void 0,
            description: (0, k.u)(b, "description") ? b.description : void 0,
            isArchived: (0, k.u)(b, "isArchived") ? b.isArchived : void 0,
            rootPlaceId: (0, k.u)(b, "rootPlaceId") ? b.rootPlaceId : void 0,
            isActive: (0, k.u)(b, "isActive") ? b.isActive : void 0,
            privacyType: (0, k.u)(b, "privacyType") ? b.privacyType : void 0,
            creatorType: (0, k.u)(b, "creatorType") ? b.creatorType : void 0,
            creatorTargetId: (0, k.u)(b, "creatorTargetId") ? b.creatorTargetId : void 0,
            creatorName: (0, k.u)(b, "creatorName") ? b.creatorName : void 0,
            created: (0, k.u)(b, "created") ? new Date(b.created) : void 0,
            updated: (0, k.u)(b, "updated") ? new Date(b.updated) : void 0,
            audiences: (0, k.u)(b, "audiences") ? b.audiences : void 0
        }
    }

    function w(a) {
        var b;
        return null == (b = a) ? b : {
            gameTemplateType: (0, k.u)(b, "gameTemplateType") ? b.gameTemplateType : void 0,
            hasTutorials: (0, k.u)(b, "hasTutorials") ? b.hasTutorials : void 0,
            universe: (0, k.u)(b, "universe") ? v(b.universe) : void 0
        }
    }

    function x(a) {
        var b;
        return null == (b = a) ? b : {
            universeId: (0, k.u)(b, "universeId") ? b.universeId : void 0,
            createdOn: (0, k.u)(b, "createdOn") ? new Date(b.createdOn) : void 0,
            createdOnKey: (0, k.u)(b, "createdOnKey") ? b.createdOnKey : void 0,
            creatorType: (0, k.u)(b, "creatorType") ? b.creatorType : void 0,
            creatorId: (0, k.u)(b, "creatorId") ? b.creatorId : void 0,
            creatorName: (0, k.u)(b, "creatorName") ? b.creatorName : void 0,
            expiredOn: (0, k.u)(b, "expiredOn") ? new Date(b.expiredOn) : void 0,
            content: (0, k.u)(b, "content") ? b.content : void 0,
            impressions: (0, k.u)(b, "impressions") ? b.impressions : void 0,
            plays: (0, k.u)(b, "plays") ? b.plays : void 0,
            unfollows: (0, k.u)(b, "unfollows") ? b.unfollows : void 0
        }
    }

    function y(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "id") ? b.id : void 0,
            name: (0, k.u)(b, "name") ? b.name : void 0
        }
    }

    function z(a) {
        var b;
        return null == (b = a) ? b : {
            month: (0, k.u)(b, "month") ? b.month : void 0,
            year: (0, k.u)(b, "year") ? b.year : void 0,
            revenueReportStatus: (0, k.u)(b, "RevenueReportStatus") ? b.RevenueReportStatus : void 0
        }
    }

    function A(a) {
        var b;
        return null == (b = a) ? b : {
            status: (0, k.u)(b, "status") ? b.status : void 0,
            platformName: (0, k.u)(b, "platformName") ? b.platformName : void 0,
            crashRatePercentage: (0, k.u)(b, "crashRatePercentage") ? b.crashRatePercentage : void 0
        }
    }

    function B(a) {
        if (void 0 !== a) return null === a ? null : {
            name: a.name,
            description: a.description
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function C(a, b) {
        return null == a ? a : {
            id: (0, k.u)(a, "id") ? a.id : void 0,
            universeId: (0, k.u)(a, "universeId") ? a.universeId : void 0,
            name: (0, k.u)(a, "name") ? a.name : void 0,
            description: (0, k.u)(a, "description") ? a.description : void 0
        }
    }

    function D(a) {
        var b;
        return null == (b = a) ? b : {
            userId: (0, k.u)(b, "userId") ? b.userId : void 0,
            isEligible: (0, k.u)(b, "isEligible") ? b.isEligible : void 0
        }
    }

    function E(a) {
        if (void 0 !== a) return null === a ? null : {
            playtesters: a.playtesters
        }
    }

    function F(a, b) {
        return null == a ? a : {
            playtesters: (0, k.u)(a, "playtesters") ? a.playtesters : void 0
        }
    }

    function G(a) {
        var b;
        return null == (b = a) ? b : {
            assetId: (0, k.u)(b, "assetId") ? b.assetId : void 0,
            hasUserVoted: (0, k.u)(b, "hasUserVoted") ? b.hasUserVoted : void 0,
            canUserVote: (0, k.u)(b, "canUserVote") ? b.canUserVote : void 0,
            shouldShowVotes: (0, k.u)(b, "shouldShowVotes") ? b.shouldShowVotes : void 0,
            upVotes: (0, k.u)(b, "upVotes") ? b.upVotes : void 0,
            downVotes: (0, k.u)(b, "downVotes") ? b.downVotes : void 0,
            reasonForNotAbleToVote: (0, k.u)(b, "reasonForNotAbleToVote") ? b.reasonForNotAbleToVote : void 0
        }
    }

    function H(a) {
        var b;
        return null == (b = a) ? b : {
            assetId: (0, k.u)(b, "assetId") ? b.assetId : void 0,
            isEndorsed: (0, k.u)(b, "isEndorsed") ? b.isEndorsed : void 0
        }
    }

    function I(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "id") ? b.id : void 0,
            assetTypeId: (0, k.u)(b, "assetTypeId") ? b.assetTypeId : void 0,
            videoAssetId: (0, k.u)(b, "videoAssetId") ? b.videoAssetId : void 0,
            assetType: (0, k.u)(b, "assetType") ? b.assetType : void 0,
            imageId: (0, k.u)(b, "imageId") ? b.imageId : void 0,
            videoHash: (0, k.u)(b, "videoHash") ? b.videoHash : void 0,
            videoTitle: (0, k.u)(b, "videoTitle") ? b.videoTitle : void 0,
            altText: (0, k.u)(b, "altText") ? b.altText : void 0
        }
    }

    function J(a) {
        var b;
        return null == (b = a) ? b : {
            type: (0, k.u)(b, "type") ? b.type : void 0,
            data: (0, k.u)(b, "data") ? b.data : void 0
        }
    }

    function K(a) {
        if (void 0 !== a) return null === a ? null : {
            userId: a.userId
        }
    }

    function L(a) {
        var b;
        return null == (b = a) ? b : {
            universeId: (0, k.u)(b, "universeId") ? b.universeId : void 0,
            canManage: (0, k.u)(b, "canManage") ? b.canManage : void 0,
            canCloudEdit: (0, k.u)(b, "canCloudEdit") ? b.canCloudEdit : void 0
        }
    }

    function M(a, b) {
        return null == a ? a : {
            canManage: (0, k.u)(a, "canManage") ? a.canManage : void 0,
            canCloudEdit: (0, k.u)(a, "canCloudEdit") ? a.canCloudEdit : void 0
        }
    }

    function N(a, b) {
        return null == a ? a : {
            allowPrivateServers: (0, k.u)(a, "allowPrivateServers") ? a.allowPrivateServers : void 0,
            privateServerPrice: (0, k.u)(a, "privateServerPrice") ? a.privateServerPrice : void 0,
            isMeshTextureApiAccessAllowed: (0, k.u)(a, "isMeshTextureApiAccessAllowed") ? a.isMeshTextureApiAccessAllowed : void 0,
            id: (0, k.u)(a, "id") ? a.id : void 0,
            name: (0, k.u)(a, "name") ? a.name : void 0,
            promotionalText: (0, k.u)(a, "promotionalText") ? a.promotionalText : void 0,
            universeAvatarType: (0, k.u)(a, "universeAvatarType") ? a.universeAvatarType : void 0,
            universeScaleType: (0, k.u)(a, "universeScaleType") ? a.universeScaleType : void 0,
            universeAnimationType: (0, k.u)(a, "universeAnimationType") ? a.universeAnimationType : void 0,
            universeCollisionType: (0, k.u)(a, "universeCollisionType") ? a.universeCollisionType : void 0,
            universeBodyType: (0, k.u)(a, "universeBodyType") ? a.universeBodyType : void 0,
            universeJointPositioningType: (0, k.u)(a, "universeJointPositioningType") ? a.universeJointPositioningType : void 0,
            isArchived: (0, k.u)(a, "isArchived") ? a.isArchived : void 0,
            isFriendsOnly: (0, k.u)(a, "isFriendsOnly") ? a.isFriendsOnly : void 0,
            genre: (0, k.u)(a, "genre") ? a.genre : void 0,
            playableDevices: (0, k.u)(a, "playableDevices") ? a.playableDevices : void 0,
            isForSale: (0, k.u)(a, "isForSale") ? a.isForSale : void 0,
            price: (0, k.u)(a, "price") ? a.price : void 0,
            isStudioAccessToApisAllowed: (0, k.u)(a, "isStudioAccessToApisAllowed") ? a.isStudioAccessToApisAllowed : void 0,
            privacyType: (0, k.u)(a, "privacyType") ? a.privacyType : void 0,
            isForSaleInFiat: (0, k.u)(a, "isForSaleInFiat") ? a.isForSaleInFiat : void 0,
            fiatBasePriceId: (0, k.u)(a, "fiatBasePriceId") ? a.fiatBasePriceId : void 0,
            fiatModerationStatus: (0, k.u)(a, "fiatModerationStatus") ? a.fiatModerationStatus : void 0,
            audiences: (0, k.u)(a, "audiences") ? a.audiences : void 0,
            demoModeEnabled: (0, k.u)(a, "demoModeEnabled") ? a.demoModeEnabled : void 0,
            demoModeChangeableAfter: (0, k.u)(a, "demoModeChangeableAfter") ? new Date(a.demoModeChangeableAfter) : void 0
        }
    }

    function O(a) {
        if (void 0 !== a) return null === a ? null : {
            isEnabled: a.isEnabled
        }
    }

    function P(a) {
        var b;
        return null == (b = a) ? b : {
            buildersClubMembershipType: (0, k.u)(b, "buildersClubMembershipType") ? b.buildersClubMembershipType : void 0,
            userId: (0, k.u)(b, "userId") ? b.userId : void 0,
            username: (0, k.u)(b, "username") ? b.username : void 0,
            displayName: (0, k.u)(b, "displayName") ? b.displayName : void 0
        }
    }

    function Q(a) {
        if (void 0 !== a) return null === a ? null : {
            type: a.type,
            url: a.url,
            title: a.title
        }
    }

    function R(a) {
        var b;
        return null == (b = a) ? b : {
            userId: (0, k.u)(b, "UserId") ? b.UserId : void 0,
            universeId: (0, k.u)(b, "UniverseId") ? b.UniverseId : void 0,
            expires: (0, k.u)(b, "Expires") ? b.Expires : void 0,
            rootPlaceId: (0, k.u)(b, "RootPlaceId") ? b.RootPlaceId : void 0,
            gameName: (0, k.u)(b, "GameName") ? b.GameName : void 0
        }
    }

    function S(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "id") ? b.id : void 0,
            name: (0, k.u)(b, "name") ? b.name : void 0,
            description: (0, k.u)(b, "description") ? b.description : void 0,
            commentsEnabled: (0, k.u)(b, "commentsEnabled") ? b.commentsEnabled : void 0,
            versionId: (0, k.u)(b, "versionId") ? b.versionId : void 0,
            created: (0, k.u)(b, "created") ? new Date(b.created) : void 0,
            updated: (0, k.u)(b, "updated") ? new Date(b.updated) : void 0
        }
    }

    function T(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "id") ? b.id : void 0,
            name: (0, k.u)(b, "name") ? b.name : void 0,
            displayName: (0, k.u)(b, "displayName") ? b.displayName : void 0
        }
    }

    function U(a, b) {
        return null == a ? a : {
            data: (0, k.u)(a, "data") ? a.data.map(y) : void 0
        }
    }

    function V(a, b) {
        return null == a ? a : {
            previousPageCursor: (0, k.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
            nextPageCursor: (0, k.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
            data: (0, k.u)(a, "data") ? a.data.map(q) : void 0
        }
    }

    function W(a, b) {
        return null == a ? a : {
            previousPageCursor: (0, k.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
            nextPageCursor: (0, k.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
            data: (0, k.u)(a, "data") ? a.data.map(v) : void 0
        }
    }
    var X = k._;

    function Y() {
        return null !== X && X.apply(this, arguments) || this
    }
    m(Y, X), Y.prototype.v1UniversesUniverseIdAliasesNameDeleteRaw = function(a, b) {
        return n(this, void 0, void 0, function() {
            var c, d, e;
            return o(this, function(f) {
                switch (f.label) {
                    case 0:
                        if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdAliasesNameDelete.");
                        if (null === a.name || void 0 === a.name) throw new k.w("name", "Required parameter requestParameters.name was null or undefined when calling v1UniversesUniverseIdAliasesNameDelete.");
                        return c = {}, d = {}, [4, this.request({
                            path: "/v1/universes/{universeId}/aliases/{name}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("name", "}"), encodeURIComponent(String(a.name))),
                            schemaPath: "/v1/universes/{universeId}/aliases/{name}",
                            method: "DELETE",
                            headers: d,
                            query: c
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new k.H(e)]
                }
            })
        })
    }, Y.prototype.v1UniversesUniverseIdAliasesNameDelete = function(a, b) {
        return n(this, void 0, void 0, function() {
            return o(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v1UniversesUniverseIdAliasesNameDeleteRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    }, Y.prototype.v1UniversesUniverseIdAliasesNamePatchRaw = function(a, b) {
        return n(this, void 0, void 0, function() {
            var c, d, e;
            return o(this, function(f) {
                switch (f.label) {
                    case 0:
                        if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdAliasesNamePatch.");
                        if (null === a.name || void 0 === a.name) throw new k.w("name", "Required parameter requestParameters.name was null or undefined when calling v1UniversesUniverseIdAliasesNamePatch.");
                        if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdAliasesNamePatch.");
                        return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/universes/{universeId}/aliases/{name}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("name", "}"), encodeURIComponent(String(a.name))),
                            schemaPath: "/v1/universes/{universeId}/aliases/{name}",
                            method: "PATCH",
                            headers: d,
                            query: c,
                            body: s(a.request)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new k.H(e)]
                }
            })
        })
    }, Y.prototype.v1UniversesUniverseIdAliasesNamePatch = function(a, b) {
        return n(this, void 0, void 0, function() {
            return o(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v1UniversesUniverseIdAliasesNamePatchRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    }, Y.prototype.v1UniversesUniverseIdAliasesPostRaw = function(a, b) {
        return n(this, void 0, void 0, function() {
            var c, d, e;
            return o(this, function(f) {
                switch (f.label) {
                    case 0:
                        if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdAliasesPost.");
                        if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdAliasesPost.");
                        return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/universes/{universeId}/aliases".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                            schemaPath: "/v1/universes/{universeId}/aliases",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: s(a.request)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new k.H(e)]
                }
            })
        })
    }, Y.prototype.v1UniversesUniverseIdAliasesPost = function(a, b) {
        return n(this, void 0, void 0, function() {
            return o(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v1UniversesUniverseIdAliasesPostRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    };
    var Z = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1AssetsAssetIdArchivePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdArchivePost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/archive".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/archive",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdArchivePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdArchivePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdLatestSavedVersionGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdLatestSavedVersionGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/latest-saved-version".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/latest-saved-version",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return q(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdLatestSavedVersionGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdLatestSavedVersionGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdPatch.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1AssetsAssetIdPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/assets/{assetId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description,
                                            genres: a.genres,
                                            enableComments: a.enableComments,
                                            isCopyingAllowed: a.isCopyingAllowed,
                                            locale: a.locale,
                                            localName: a.localName,
                                            localDescription: a.localDescription
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdPublishedVersionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdPublishedVersionsGet.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/published-versions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/published-versions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return V(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdPublishedVersionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdPublishedVersionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdRestorePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdRestorePost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/restore".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/restore",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdRestorePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdRestorePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdRevertVersionPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdRevertVersionPost.");
                                if (null === a.assetVersionNumber || void 0 === a.assetVersionNumber) throw new k.w("assetVersionNumber", "Required parameter requestParameters.assetVersionNumber was null or undefined when calling v1AssetsAssetIdRevertVersionPost.");
                                return c = {}, void 0 !== a.assetVersionNumber && (c.assetVersionNumber = a.assetVersionNumber), d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/revert-version".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/revert-version",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdRevertVersionPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdRevertVersionPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdSavedVersionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdSavedVersionsGet.");
                                return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/saved-versions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/saved-versions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return V(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdSavedVersionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdSavedVersionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdVersionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdVersionsGet.");
                                return c = {}, void 0 !== a.page && (c.page = a.page), d = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                    path: "/v1/assets/{assetId}/versions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/versions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdVersionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdVersionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdVersionsVersionNumberGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsAssetIdVersionsVersionNumberGet.");
                                if (null === a.versionNumber || void 0 === a.versionNumber) throw new k.w("versionNumber", "Required parameter requestParameters.versionNumber was null or undefined when calling v1AssetsAssetIdVersionsVersionNumberGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/versions/{versionNumber}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))).replace("{".concat("versionNumber", "}"), encodeURIComponent(String(a.versionNumber))),
                                    schemaPath: "/v1/assets/{assetId}/versions/{versionNumber}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return q(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsAssetIdVersionsVersionNumberGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsAssetIdVersionsVersionNumberGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsEndorsedGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetIds || void 0 === a.assetIds) throw new k.w("assetIds", "Required parameter requestParameters.assetIds was null or undefined when calling v1AssetsEndorsedGet.");
                                return c = {}, a.assetIds && (c.assetIds = a.assetIds.join(k.G.csv)), d = {}, [4, this.request({
                                    path: "/v1/assets/endorsed",
                                    schemaPath: "/v1/assets/endorsed",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(H) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsEndorsedGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsEndorsedGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsGenresGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/assets/genres",
                                    schemaPath: "/v1/assets/genres",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsGenresGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1AssetsGenresGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetIds || void 0 === a.assetIds) throw new k.w("assetIds", "Required parameter requestParameters.assetIds was null or undefined when calling v1AssetsGet.");
                                return c = {}, a.assetIds && (c.assetIds = a.assetIds.join(k.G.csv)), d = {}, [4, this.request({
                                    path: "/v1/assets",
                                    schemaPath: "/v1/assets",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(p) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsLatestVersionsPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1AssetsLatestVersionsPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/assets/latest-versions",
                                    schemaPath: "/v1/assets/latest-versions",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assetIds: a.assetIds,
                                            versionStatus: a.versionStatus
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        results: (0, k.u)(a, "results") ? a.results.map(r) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsLatestVersionsPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsLatestVersionsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1AssetsVotingGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetIds || void 0 === a.assetIds) throw new k.w("assetIds", "Required parameter requestParameters.assetIds was null or undefined when calling v1AssetsVotingGet.");
                                return c = {}, a.assetIds && (c.assetIds = a.assetIds.join(k.G.csv)), d = {}, [4, this.request({
                                    path: "/v1/assets/voting",
                                    schemaPath: "/v1/assets/voting",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(G) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1AssetsVotingGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1AssetsVotingGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        $ = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            m(b, a), b.prototype.v1GametemplatesGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/gametemplates",
                                    schemaPath: "/v1/gametemplates",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(w) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1GametemplatesGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1GametemplatesGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }
        }(k._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            m(b, a), b.prototype.v1GameUpdateNotificationsFilterPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.gameUpdateText || void 0 === a.gameUpdateText) throw new k.w("gameUpdateText", "Required parameter requestParameters.gameUpdateText was null or undefined when calling v1GameUpdateNotificationsFilterPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/gameUpdateNotifications/filter",
                                    schemaPath: "/v1/gameUpdateNotifications/filter",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: a.gameUpdateText
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        filteredGameUpdateText: (0, k.u)(a, "filteredGameUpdateText") ? a.filteredGameUpdateText : void 0,
                                        isFiltered: (0, k.u)(a, "isFiltered") ? a.isFiltered : void 0,
                                        moderationLevel: (0, k.u)(a, "moderationLevel") ? a.moderationLevel : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1GameUpdateNotificationsFilterPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GameUpdateNotificationsFilterPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1GameUpdateNotificationsUniverseIdGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GameUpdateNotificationsUniverseIdGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/gameUpdateNotifications/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/gameUpdateNotifications/{universeId}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return a.map(x)
                                })]
                        }
                    })
                })
            }, b.prototype.v1GameUpdateNotificationsUniverseIdGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GameUpdateNotificationsUniverseIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1GameUpdateNotificationsUniverseIdPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GameUpdateNotificationsUniverseIdPost.");
                                if (null === a.gameUpdateText || void 0 === a.gameUpdateText) throw new k.w("gameUpdateText", "Required parameter requestParameters.gameUpdateText was null or undefined when calling v1GameUpdateNotificationsUniverseIdPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/gameUpdateNotifications/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/gameUpdateNotifications/{universeId}",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: a.gameUpdateText
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return x(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1GameUpdateNotificationsUniverseIdPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GameUpdateNotificationsUniverseIdPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(k._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1GroupsGroupIdUniversesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new k.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdUniversesGet.");
                                return c = {}, void 0 !== a.isArchived && (c.isArchived = a.isArchived), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/universes".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/universes",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return W(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1GroupsGroupIdUniversesGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdUniversesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._)),
        _ = {
            Asc: "Asc",
            Desc: "Desc"
        },
        aa = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1UniversesUniverseIdIconGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdIconGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/icon".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/icon",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        imageId: (0, k.u)(a, "imageId") ? a.imageId : void 0,
                                        isApproved: (0, k.u)(a, "isApproved") ? a.isApproved : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdIconGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdIconGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdIconPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdIconPost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdIconPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/icon".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/icon",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            iconType: a.iconType
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdIconPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdIconPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        ab = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1PlacesPlaceIdCompatibilitiesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdCompatibilitiesGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/compatibilities".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/compatibilities",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        compatibilities: (0, k.u)(a, "Compatibilities") ? a.Compatibilities.map(A) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdCompatibilitiesGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdCompatibilitiesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdMediaGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdMediaGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/media".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/media",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(I) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdMediaGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdMediaGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdPatch.");
                                if (null === a._configuration || void 0 === a._configuration) throw new k.w("_configuration", "Required parameter requestParameters._configuration was null or undefined when calling v1PlacesPlaceIdPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/places/{placeId}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: B(a._configuration)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return C(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdPost.");
                                if (null === a._configuration || void 0 === a._configuration) throw new k.w("_configuration", "Required parameter requestParameters._configuration was null or undefined when calling v1PlacesPlaceIdPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/places/{placeId}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: B(a._configuration)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return C(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        ac = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            m(b, a), b.prototype.v1PluginsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.pluginIds || void 0 === a.pluginIds) throw new k.w("pluginIds", "Required parameter requestParameters.pluginIds was null or undefined when calling v1PluginsGet.");
                                return c = {}, a.pluginIds && (c.pluginIds = a.pluginIds.join(k.G.csv)), d = {}, [4, this.request({
                                    path: "/v1/plugins",
                                    schemaPath: "/v1/plugins",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(S) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PluginsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PluginsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PluginsPluginIdIncrementInstallCountPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.pluginId || void 0 === a.pluginId) throw new k.w("pluginId", "Required parameter requestParameters.pluginId was null or undefined when calling v1PluginsPluginIdIncrementInstallCountPost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/plugins/{pluginId}/increment-install-count".replace("{".concat("pluginId", "}"), encodeURIComponent(String(a.pluginId))),
                                    schemaPath: "/v1/plugins/{pluginId}/increment-install-count",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1PluginsPluginIdIncrementInstallCountPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PluginsPluginIdIncrementInstallCountPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PluginsPluginIdInstallCountGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.pluginId || void 0 === a.pluginId) throw new k.w("pluginId", "Required parameter requestParameters.pluginId was null or undefined when calling v1PluginsPluginIdInstallCountGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/plugins/{pluginId}/install-count".replace("{".concat("pluginId", "}"), encodeURIComponent(String(a.pluginId))),
                                    schemaPath: "/v1/plugins/{pluginId}/install-count",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        installCount: (0, k.u)(a, "installCount") ? a.installCount : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PluginsPluginIdInstallCountGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PluginsPluginIdInstallCountGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PluginsPluginIdPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.pluginId || void 0 === a.pluginId) throw new k.w("pluginId", "Required parameter requestParameters.pluginId was null or undefined when calling v1PluginsPluginIdPatch.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1PluginsPluginIdPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/plugins/{pluginId}".replace("{".concat("pluginId", "}"), encodeURIComponent(String(a.pluginId))),
                                    schemaPath: "/v1/plugins/{pluginId}",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description,
                                            commentsEnabled: a.commentsEnabled
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1PluginsPluginIdPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PluginsPluginIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(k._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1SearchUniversesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.q && (c.q = a.q), a.sort && (c.sort = a.sort.join(k.G.csv)), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/search/universes",
                                    schemaPath: "/v1/search/universes",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return W(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1SearchUniversesGet = function() {
                return n(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SearchUniversesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._)),
        ad = {
            Asc: "Asc",
            Desc: "Desc"
        },
        ae = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1UniversesUniverseIdSocialLinksMetadataGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdSocialLinksMetadataGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/social-links/metadata".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/social-links/metadata",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        amazonStoreLinksEnabledForUser: (0, k.u)(a, "AmazonStoreLinksEnabledForUser") ? a.AmazonStoreLinksEnabledForUser : void 0,
                                        guildedLinksEnabledForUser: (0, k.u)(a, "GuildedLinksEnabledForUser") ? a.GuildedLinksEnabledForUser : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksMetadataGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdSocialLinksMetadataGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdSocialLinksPost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdSocialLinksPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/social-links".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/social-links",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: Q(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        id: (0, k.u)(a, "Id") ? a.Id : void 0,
                                        type: (0, k.u)(a, "Type") ? a.Type : void 0,
                                        url: (0, k.u)(a, "Url") ? a.Url : void 0,
                                        title: (0, k.u)(a, "Title") ? a.Title : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdSocialLinksPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksSocialLinkIdDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdSocialLinksSocialLinkIdDelete.");
                                if (null === a.socialLinkId || void 0 === a.socialLinkId) throw new k.w("socialLinkId", "Required parameter requestParameters.socialLinkId was null or undefined when calling v1UniversesUniverseIdSocialLinksSocialLinkIdDelete.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/social-links/{socialLinkId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("socialLinkId", "}"), encodeURIComponent(String(a.socialLinkId))),
                                    schemaPath: "/v1/universes/{universeId}/social-links/{socialLinkId}",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksSocialLinkIdDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdSocialLinksSocialLinkIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksSocialLinkIdPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdSocialLinksSocialLinkIdPatch.");
                                if (null === a.socialLinkId || void 0 === a.socialLinkId) throw new k.w("socialLinkId", "Required parameter requestParameters.socialLinkId was null or undefined when calling v1UniversesUniverseIdSocialLinksSocialLinkIdPatch.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdSocialLinksSocialLinkIdPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/social-links/{socialLinkId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("socialLinkId", "}"), encodeURIComponent(String(a.socialLinkId))),
                                    schemaPath: "/v1/universes/{universeId}/social-links/{socialLinkId}",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: Q(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdSocialLinksSocialLinkIdPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdSocialLinksSocialLinkIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        af = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1PlacesPlaceIdStatsDeveloperProductAggregationGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdStatsDeveloperProductAggregationGet.");
                                if (null === a.timeFrame || void 0 === a.timeFrame) throw new k.w("timeFrame", "Required parameter requestParameters.timeFrame was null or undefined when calling v1PlacesPlaceIdStatsDeveloperProductAggregationGet.");
                                return c = {}, void 0 !== a.timeFrame && (c.timeFrame = a.timeFrame), d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/stats/developer-product-aggregation".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/stats/developer-product-aggregation",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        allDevicesDeveloperProductRevenue: (0, k.u)(a, "allDevicesDeveloperProductRevenue") ? a.allDevicesDeveloperProductRevenue.map(t) : void 0,
                                        developerProductRevenueByDevice: (0, k.u)(a, "developerProductRevenueByDevice") ? null == (b = a.developerProductRevenueByDevice) ? b : {
                                            computer: (0, k.u)(b, "Computer") ? b.Computer.map(t) : void 0,
                                            phone: (0, k.u)(b, "Phone") ? b.Phone.map(t) : void 0,
                                            tablet: (0, k.u)(b, "Tablet") ? b.Tablet.map(t) : void 0,
                                            console: (0, k.u)(b, "Console") ? b.Console.map(t) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsDeveloperProductAggregationGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdStatsDeveloperProductAggregationGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsIsAgeDataAvailableGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdStatsIsAgeDataAvailableGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/stats/is-age-data-available".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/stats/is-age-data-available",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        isAgeDataAvailable: (0, k.u)(a, "isAgeDataAvailable") ? a.isAgeDataAvailable : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsIsAgeDataAvailableGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdStatsIsAgeDataAvailableGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsTypeGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdStatsTypeGet.");
                                if (null === a.type || void 0 === a.type) throw new k.w("type", "Required parameter requestParameters.type was null or undefined when calling v1PlacesPlaceIdStatsTypeGet.");
                                if (null === a.granularity || void 0 === a.granularity) throw new k.w("granularity", "Required parameter requestParameters.granularity was null or undefined when calling v1PlacesPlaceIdStatsTypeGet.");
                                return c = {}, void 0 !== a.granularity && (c.granularity = a.granularity), void 0 !== a.divisionType && (c.divisionType = a.divisionType), void 0 !== a.startTime && (c.startTime = a.startTime), void 0 !== a.endTime && (c.endTime = a.endTime), d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/stats/{type}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))).replace("{".concat("type", "}"), encodeURIComponent(String(a.type))),
                                    schemaPath: "/v1/places/{placeId}/stats/{type}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        placeId: (0, k.u)(a, "placeId") ? a.placeId : void 0,
                                        dataType: (0, k.u)(a, "dataType") ? a.dataType : void 0,
                                        dataGranularity: (0, k.u)(a, "dataGranularity") ? a.dataGranularity : void 0,
                                        startTime: (0, k.u)(a, "startTime") ? new Date(a.startTime) : void 0,
                                        endTime: (0, k.u)(a, "endTime") ? new Date(a.endTime) : void 0,
                                        data: (0, k.u)(a, "data") ? (0, k.A)(a.data, J) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsTypeGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdStatsTypeGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsTypeLegacyFlotGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdStatsTypeLegacyFlotGet.");
                                if (null === a.type || void 0 === a.type) throw new k.w("type", "Required parameter requestParameters.type was null or undefined when calling v1PlacesPlaceIdStatsTypeLegacyFlotGet.");
                                if (null === a.timeFrame || void 0 === a.timeFrame) throw new k.w("timeFrame", "Required parameter requestParameters.timeFrame was null or undefined when calling v1PlacesPlaceIdStatsTypeLegacyFlotGet.");
                                return c = {}, void 0 !== a.timeFrame && (c.timeFrame = a.timeFrame), void 0 !== a.divisionType && (c.divisionType = a.divisionType), void 0 !== a.startTime && (c.startTime = a.startTime), void 0 !== a.endTime && (c.endTime = a.endTime), d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/stats/{type}/legacy/flot".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))).replace("{".concat("type", "}"), encodeURIComponent(String(a.type))),
                                    schemaPath: "/v1/places/{placeId}/stats/{type}/legacy/flot",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdStatsTypeLegacyFlotGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdStatsTypeLegacyFlotGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1StatsCreatorDashboardMetadataGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/stats/creator-dashboard-metadata",
                                    schemaPath: "/v1/stats/creator-dashboard-metadata",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return null == a ? a : {
                                        isPlayFabDataSourceChartsEnabled: (0, k.u)(a, "isPlayFabDataSourceChartsEnabled") ? a.isPlayFabDataSourceChartsEnabled : void 0,
                                        playFabDataSourceChartsAvailableByKPITypes: (0, k.u)(a, "playFabDataSourceChartsAvailableByKPITypes") ? a.playFabDataSourceChartsAvailableByKPITypes : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1StatsCreatorDashboardMetadataGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1StatsCreatorDashboardMetadataGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        ag = {
            Hourly: "Hourly",
            Daily: "Daily",
            Monthly: "Monthly"
        },
        ah = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1PlacesPlaceIdTeamcreateActiveSessionMembersGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1PlacesPlaceIdTeamcreateActiveSessionMembersGet.");
                                return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/teamcreate/active_session/members".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/teamcreate/active_session/members",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(T) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1PlacesPlaceIdTeamcreateActiveSessionMembersGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1PlacesPlaceIdTeamcreateActiveSessionMembersGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdTeamcreateGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/teamcreate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/teamcreate",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        isEnabled: (0, k.u)(a, "isEnabled") ? a.isEnabled : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdTeamcreateGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateMembershipsDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdTeamcreateMembershipsDelete.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdTeamcreateMembershipsDelete.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/teamcreate/memberships".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/teamcreate/memberships",
                                    method: "DELETE",
                                    headers: d,
                                    query: c,
                                    body: K(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateMembershipsDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdTeamcreateMembershipsDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateMembershipsDeletePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdTeamcreateMembershipsDeletePost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdTeamcreateMembershipsDeletePost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/teamcreate/memberships/delete".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/teamcreate/memberships/delete",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: K(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateMembershipsDeletePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdTeamcreateMembershipsDeletePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateMembershipsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdTeamcreateMembershipsGet.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/teamcreate/memberships".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/teamcreate/memberships",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        previousPageCursor: (0, k.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, k.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, k.u)(a, "data") ? a.data.map(P) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreateMembershipsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdTeamcreateMembershipsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreatePatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdTeamcreatePatch.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdTeamcreatePatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/teamcreate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/teamcreate",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: O(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreatePatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdTeamcreatePatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreatePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdTeamcreatePost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdTeamcreatePost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/teamcreate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/teamcreate",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: O(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdTeamcreatePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdTeamcreatePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserTeamcreateMembershipsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/user/teamcreate/memberships",
                                    schemaPath: "/v1/user/teamcreate/memberships",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return W(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserTeamcreateMembershipsGet = function() {
                return n(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UserTeamcreateMembershipsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        ai = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            m(b, a), b.prototype.v1TeamtestPlaceIdDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1TeamtestPlaceIdDelete.");
                                if (null === a.gameId || void 0 === a.gameId) throw new k.w("gameId", "Required parameter requestParameters.gameId was null or undefined when calling v1TeamtestPlaceIdDelete.");
                                return c = {}, void 0 !== a.gameId && (c.gameId = a.gameId), d = {}, [4, this.request({
                                    path: "/v1/teamtest/{placeId}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/teamtest/{placeId}",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1TeamtestPlaceIdDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1TeamtestPlaceIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1TeamtestPlacesPlaceIdRunninggamesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v1TeamtestPlacesPlaceIdRunninggamesGet.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/teamtest/places/{placeId}/runninggames".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/teamtest/places/{placeId}/runninggames",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.V(e)]
                        }
                    })
                })
            }, b.prototype.v1TeamtestPlacesPlaceIdRunninggamesGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1TeamtestPlacesPlaceIdRunninggamesGetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }
        }(k._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1UniversesUniverseIdThumbnailsAltTextPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdThumbnailsAltTextPost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdThumbnailsAltTextPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/thumbnails/alt-text".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/thumbnails/alt-text",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            MediaAssetId: a.mediaAssetId,
                                            MediaAssetAltText: a.mediaAssetAltText
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        mediaAssetId: (0, k.u)(a, "MediaAssetId") ? a.MediaAssetId : void 0,
                                        mediaAssetAltText: (0, k.u)(a, "MediaAssetAltText") ? a.MediaAssetAltText : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsAltTextPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdThumbnailsAltTextPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsAutoGeneratedPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdThumbnailsAutoGeneratedPost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/thumbnails/auto-generated".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/thumbnails/auto-generated",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsAutoGeneratedPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdThumbnailsAutoGeneratedPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsOrderPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdThumbnailsOrderPost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdThumbnailsOrderPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/thumbnails/order".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/thumbnails/order",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            thumbnailIds: a.thumbnailIds
                                        }
                                    }(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsOrderPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdThumbnailsOrderPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsThumbnailIdDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdThumbnailsThumbnailIdDelete.");
                                if (null === a.thumbnailId || void 0 === a.thumbnailId) throw new k.w("thumbnailId", "Required parameter requestParameters.thumbnailId was null or undefined when calling v1UniversesUniverseIdThumbnailsThumbnailIdDelete.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/thumbnails/{thumbnailId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("thumbnailId", "}"), encodeURIComponent(String(a.thumbnailId))),
                                    schemaPath: "/v1/universes/{universeId}/thumbnails/{thumbnailId}",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdThumbnailsThumbnailIdDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdThumbnailsThumbnailIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._)),
        aj = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1UniversesUniverseIdConfigurationGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return N(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationPatch.");
                                if (null === a.model || void 0 === a.model) throw new k.w("model", "Required parameter requestParameters.model was null or undefined when calling v1UniversesUniverseIdConfigurationPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            universeAvatarType: a.universeAvatarType,
                                            universeScaleType: a.universeScaleType,
                                            universeAnimationType: a.universeAnimationType,
                                            universeCollisionType: a.universeCollisionType,
                                            universeBodyType: a.universeBodyType,
                                            universeJointPositioningType: a.universeJointPositioningType,
                                            isArchived: a.isArchived,
                                            isFriendsOnly: a.isFriendsOnly,
                                            genre: a.genre,
                                            playableDevices: a.playableDevices,
                                            isForSale: a.isForSale,
                                            price: a.price,
                                            isMeshTextureApiAccessAllowed: a.isMeshTextureApiAccessAllowed
                                        }
                                    }(a.model)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return N(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersDelete.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersDelete.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration/playtesters".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration/playtesters",
                                    method: "DELETE",
                                    headers: d,
                                    query: c,
                                    body: E(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return F(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationPlaytestersDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersEligibilityPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersEligibilityPost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersEligibilityPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration/playtesters/eligibility".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration/playtesters/eligibility",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: E(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        playtesters: (0, k.u)(a, "playtesters") ? a.playtesters.map(D) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersEligibilityPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationPlaytestersEligibilityPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration/playtesters".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration/playtesters",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return F(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationPlaytestersGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersPost.");
                                if (null === a.request || void 0 === a.request) throw new k.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UniversesUniverseIdConfigurationPlaytestersPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration/playtesters".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration/playtesters",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: E(a.request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return F(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationPlaytestersPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationPlaytestersPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationVipServersGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdConfigurationVipServersGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/configuration/vip-servers".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/configuration/vip-servers",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        isEnabled: (0, k.u)(a, "isEnabled") ? a.isEnabled : void 0,
                                        price: (0, k.u)(a, "price") ? a.price : void 0,
                                        activeServersCount: (0, k.u)(a, "activeServersCount") ? a.activeServersCount : void 0,
                                        activeSubscriptionsCount: (0, k.u)(a, "activeSubscriptionsCount") ? a.activeSubscriptionsCount : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdConfigurationVipServersGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdConfigurationVipServersGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        ak = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1UniversesMultigetGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.ids || void 0 === a.ids) throw new k.w("ids", "Required parameter requestParameters.ids was null or undefined when calling v1UniversesMultigetGet.");
                                return c = {}, a.ids && (c.ids = a.ids), d = {}, [4, this.request({
                                    path: "/v1/universes/multiget",
                                    schemaPath: "/v1/universes/multiget",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(v) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesMultigetGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesMultigetGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesMultigetPermissionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.ids || void 0 === a.ids) throw new k.w("ids", "Required parameter requestParameters.ids was null or undefined when calling v1UniversesMultigetPermissionsGet.");
                                return c = {}, a.ids && (c.ids = a.ids), d = {}, [4, this.request({
                                    path: "/v1/universes/multiget/permissions",
                                    schemaPath: "/v1/universes/multiget/permissions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(L) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesMultigetPermissionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesMultigetPermissionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdActivatePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdActivatePost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/activate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/activate",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdActivatePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdActivatePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdActivationEligibilityGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdActivationEligibilityGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/activation-eligibility".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/activation-eligibility",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        isEligible: (0, k.u)(a, "isEligible") ? a.isEligible : void 0,
                                        maturityRated: (0, k.u)(a, "maturityRated") ? a.maturityRated : void 0,
                                        isUserEligibleForPublicPublish: (0, k.u)(a, "isUserEligibleForPublicPublish") ? a.isUserEligibleForPublicPublish : void 0,
                                        remainingPublicPublishCount: (0, k.u)(a, "remainingPublicPublishCount") ? a.remainingPublicPublishCount : void 0,
                                        isPublicPublish: (0, k.u)(a, "isPublicPublish") ? a.isPublicPublish : void 0,
                                        isPublishToExistingUniverse: (0, k.u)(a, "isPublishToExistingUniverse") ? a.isPublishToExistingUniverse : void 0,
                                        isUniverseSelect: (0, k.u)(a, "isUniverseSelect") ? a.isUniverseSelect : void 0,
                                        creatorTier: (0, k.u)(a, "creatorTier") ? a.creatorTier : void 0,
                                        allowedAudiences: (0, k.u)(a, "allowedAudiences") ? a.allowedAudiences : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdActivationEligibilityGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdActivationEligibilityGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdContextPermissionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdContextPermissionsGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/context-permissions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/context-permissions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return M(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdContextPermissionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdContextPermissionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdDeactivatePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdDeactivatePost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/deactivate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/deactivate",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdDeactivatePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdDeactivatePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return v(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdLiveStatsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdLiveStatsGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/live-stats".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/live-stats",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        totalPlayerCount: (0, k.u)(a, "totalPlayerCount") ? a.totalPlayerCount : void 0,
                                        playerCountsByDeviceType: (0, k.u)(a, "playerCountsByDeviceType") ? a.playerCountsByDeviceType : void 0,
                                        gameCount: (0, k.u)(a, "gameCount") ? a.gameCount : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdLiveStatsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdLiveStatsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdPermissionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdPermissionsGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/permissions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/permissions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return M(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdPermissionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdPermissionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdPlacesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdPlacesGet.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.isUniverseCreation && (c.isUniverseCreation = a.isUniverseCreation), d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/places".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/places",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        previousPageCursor: (0, k.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, k.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, k.u)(a, "data") ? a.data : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdPlacesGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdPlacesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdRevenueReportsGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/revenue-reports".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/revenue-reports",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        monthlyRevenueReportStatusList: (0, k.u)(a, "monthlyRevenueReportStatusList") ? a.monthlyRevenueReportStatusList.map(z) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdRevenueReportsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsYearDashMonthDownloadGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdRevenueReportsYearDashMonthDownloadGet.");
                                if (null === a.yearDashMonth || void 0 === a.yearDashMonth) throw new k.w("yearDashMonth", "Required parameter requestParameters.yearDashMonth was null or undefined when calling v1UniversesUniverseIdRevenueReportsYearDashMonthDownloadGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/revenue-reports/{yearDashMonth}/download".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("yearDashMonth", "}"), encodeURIComponent(String(a.yearDashMonth))),
                                    schemaPath: "/v1/universes/{universeId}/revenue-reports/{yearDashMonth}/download",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsYearDashMonthDownloadGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdRevenueReportsYearDashMonthDownloadGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsYearDashMonthGeneratePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdRevenueReportsYearDashMonthGeneratePost.");
                                if (null === a.yearDashMonth || void 0 === a.yearDashMonth) throw new k.w("yearDashMonth", "Required parameter requestParameters.yearDashMonth was null or undefined when calling v1UniversesUniverseIdRevenueReportsYearDashMonthGeneratePost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/revenue-reports/{yearDashMonth}/generate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("yearDashMonth", "}"), encodeURIComponent(String(a.yearDashMonth))),
                                    schemaPath: "/v1/universes/{universeId}/revenue-reports/{yearDashMonth}/generate",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        revenueReportStatus: (0, k.u)(a, "revenueReportStatus") ? a.revenueReportStatus : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsYearDashMonthGeneratePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdRevenueReportsYearDashMonthGeneratePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsYearDashMonthGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdRevenueReportsYearDashMonthGet.");
                                if (null === a.yearDashMonth || void 0 === a.yearDashMonth) throw new k.w("yearDashMonth", "Required parameter requestParameters.yearDashMonth was null or undefined when calling v1UniversesUniverseIdRevenueReportsYearDashMonthGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/revenue-reports/{yearDashMonth}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("yearDashMonth", "}"), encodeURIComponent(String(a.yearDashMonth))),
                                    schemaPath: "/v1/universes/{universeId}/revenue-reports/{yearDashMonth}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdRevenueReportsYearDashMonthGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdRevenueReportsYearDashMonthGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdStatisticReportsGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/statistic-reports".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/statistic-reports",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        reports: (0, k.u)(a, "reports") ? a.reports.map(u) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdStatisticReportsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsYearDashMonthDownloadGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdStatisticReportsYearDashMonthDownloadGet.");
                                if (null === a.yearDashMonth || void 0 === a.yearDashMonth) throw new k.w("yearDashMonth", "Required parameter requestParameters.yearDashMonth was null or undefined when calling v1UniversesUniverseIdStatisticReportsYearDashMonthDownloadGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/statistic-reports/{yearDashMonth}/download".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("yearDashMonth", "}"), encodeURIComponent(String(a.yearDashMonth))),
                                    schemaPath: "/v1/universes/{universeId}/statistic-reports/{yearDashMonth}/download",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsYearDashMonthDownloadGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdStatisticReportsYearDashMonthDownloadGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsYearDashMonthGeneratePostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdStatisticReportsYearDashMonthGeneratePost.");
                                if (null === a.yearDashMonth || void 0 === a.yearDashMonth) throw new k.w("yearDashMonth", "Required parameter requestParameters.yearDashMonth was null or undefined when calling v1UniversesUniverseIdStatisticReportsYearDashMonthGeneratePost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/statistic-reports/{yearDashMonth}/generate".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("yearDashMonth", "}"), encodeURIComponent(String(a.yearDashMonth))),
                                    schemaPath: "/v1/universes/{universeId}/statistic-reports/{yearDashMonth}/generate",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsYearDashMonthGeneratePost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdStatisticReportsYearDashMonthGeneratePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsYearDashMonthGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1UniversesUniverseIdStatisticReportsYearDashMonthGet.");
                                if (null === a.yearDashMonth || void 0 === a.yearDashMonth) throw new k.w("yearDashMonth", "Required parameter requestParameters.yearDashMonth was null or undefined when calling v1UniversesUniverseIdStatisticReportsYearDashMonthGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/statistic-reports/{yearDashMonth}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("yearDashMonth", "}"), encodeURIComponent(String(a.yearDashMonth))),
                                    schemaPath: "/v1/universes/{universeId}/statistic-reports/{yearDashMonth}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUniverseIdStatisticReportsYearDashMonthGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UniversesUniverseIdStatisticReportsYearDashMonthGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UniversesUserPublicPublishEligibilityGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/universes/user-public-publish-eligibility",
                                    schemaPath: "/v1/universes/user-public-publish-eligibility",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return null == a ? a : {
                                        isEligible: (0, k.u)(a, "isEligible") ? a.isEligible : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UniversesUserPublicPublishEligibilityGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1UniversesUserPublicPublishEligibilityGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        al = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v1UserGroupsCanmanageGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/user/groups/canmanage",
                                    schemaPath: "/v1/user/groups/canmanage",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return U(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserGroupsCanmanageGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1UserGroupsCanmanageGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserGroupsCanmanagegamesoritemsGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/user/groups/canmanagegamesoritems",
                                    schemaPath: "/v1/user/groups/canmanagegamesoritems",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return U(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserGroupsCanmanagegamesoritemsGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1UserGroupsCanmanagegamesoritemsGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserIsVerifiedCreatorGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/user/is-verified-creator",
                                    schemaPath: "/v1/user/is-verified-creator",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return null == a ? a : {
                                        isVerifiedCreator: (0, k.u)(a, "isVerifiedCreator") ? a.isVerifiedCreator : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserIsVerifiedCreatorGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1UserIsVerifiedCreatorGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserNotificationsStatisticReportsGetRaw = function(a) {
                return n(this, void 0, void 0, function() {
                    var b, c, d;
                    return o(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/user/notifications/statistic-reports",
                                    schemaPath: "/v1/user/notifications/statistic-reports",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new k.H(d, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(R) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserNotificationsStatisticReportsGet = function(a) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1UserNotificationsStatisticReportsGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserUniversesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.isArchived && (c.isArchived = a.isArchived), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v1/user/universes",
                                    schemaPath: "/v1/user/universes",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return W(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserUniversesGet = function() {
                return n(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UserUniversesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserUserIdCanmanageAssetIdGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new k.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UserUserIdCanmanageAssetIdGet.");
                                if (null === a.assetId || void 0 === a.assetId) throw new k.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1UserUserIdCanmanageAssetIdGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/user/{userId}/canmanage/{assetId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/user/{userId}/canmanage/{assetId}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        success: (0, k.u)(a, "Success") ? a.Success : void 0,
                                        canManage: (0, k.u)(a, "CanManage") ? a.CanManage : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserUserIdCanmanageAssetIdGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UserUserIdCanmanageAssetIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v1UserUserIdIsAdminDeveloperConsoleEnabledGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new k.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UserUserIdIsAdminDeveloperConsoleEnabledGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/user/{userId}/is-admin-developer-console-enabled".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v1/user/{userId}/is-admin-developer-console-enabled",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        isAdminDeveloperConsoleEnabled: (0, k.u)(a, "isAdminDeveloperConsoleEnabled") ? a.isAdminDeveloperConsoleEnabled : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v1UserUserIdIsAdminDeveloperConsoleEnabledGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UserUserIdIsAdminDeveloperConsoleEnabledGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        am = {
            Asc: "Asc",
            Desc: "Desc"
        };

    function an(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, k.u)(b, "Id") ? b.Id : void 0,
            assetId: (0, k.u)(b, "assetId") ? b.assetId : void 0,
            assetVersionNumber: (0, k.u)(b, "assetVersionNumber") ? b.assetVersionNumber : void 0,
            creatorType: (0, k.u)(b, "creatorType") ? b.creatorType : void 0,
            creatorTargetId: (0, k.u)(b, "creatorTargetId") ? b.creatorTargetId : void 0,
            creatingUniverseId: (0, k.u)(b, "creatingUniverseId") ? b.creatingUniverseId : void 0,
            created: (0, k.u)(b, "created") ? new Date(b.created) : void 0,
            isEqualToCurrentPublishedVersion: (0, k.u)(b, "isEqualToCurrentPublishedVersion") ? b.isEqualToCurrentPublishedVersion : void 0,
            isPublished: (0, k.u)(b, "isPublished") ? b.isPublished : void 0
        }
    }
    a.s(["$", 0, {
        NUMBER_10: 10,
        NUMBER_25: 25,
        NUMBER_50: 50,
        NUMBER_100: 100
    }, "G", 0, ak, "H", 0, {
        User: "User",
        Group: "Group",
        Experience: "Experience"
    }, "J", 0, {
        NUMBER_10: 10,
        NUMBER_25: 25,
        NUMBER_50: 50,
        NUMBER_100: 100
    }, "O", 0, ae, "P", 0, af, "S", 0, _, "U", 0, al, "V", 0, {
        Invalid: "Invalid",
        NotModerated: "NotModerated",
        Pending: "Pending",
        Approved: "Approved",
        Rejected: "Rejected"
    }, "W", 0, {
        Asc: "Asc",
        Desc: "Desc"
    }, "Y", 0, {
        Computer: "Computer",
        Phone: "Phone",
        Tablet: "Tablet",
        Console: "Console",
        Vr: "VR",
        Tv: "TV"
    }, "_", 0, {
        NUMBER_10: 10,
        NUMBER_25: 25,
        NUMBER_50: 50,
        NUMBER_100: 100
    }, "e", 0, am, "f", 0, ag, "g", 0, {
        Pending: "Pending",
        Finished: "Finished",
        DoesNotRequire: "DoesNotRequire"
    }, "i", 0, {
        Image: "Image",
        TShirt: "TShirt",
        Audio: "Audio",
        Mesh: "Mesh",
        Lua: "Lua",
        Html: "HTML",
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
        YouTubeVideo: "YouTubeVideo",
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
        TShirtAccessory: "TShirtAccessory",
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
        MeshHiddenSurfaceRemoval: "MeshHiddenSurfaceRemoval"
    }, "j", 0, ah, "k", 0, $, "l", 0, aj, "t", 0, ad, "u", 0, ai, "v", 0, {
        NUMBER_10: 10,
        NUMBER_25: 25,
        NUMBER_50: 50,
        NUMBER_100: 100
    }, "w", 0, Z, "x", 0, ab, "y", 0, ac, "z", 0, aa], 550631);

    function ao(a, b) {
        return null == a ? a : {
            maxPlayerCount: (0, k.u)(a, "maxPlayerCount") ? a.maxPlayerCount : void 0,
            socialSlotType: (0, k.u)(a, "socialSlotType") ? a.socialSlotType : void 0,
            customSocialSlotsCount: (0, k.u)(a, "customSocialSlotsCount") ? a.customSocialSlotsCount : void 0,
            allowCopying: (0, k.u)(a, "allowCopying") ? a.allowCopying : void 0,
            currentSavedVersion: (0, k.u)(a, "currentSavedVersion") ? a.currentSavedVersion : void 0,
            isAllGenresAllowed: (0, k.u)(a, "isAllGenresAllowed") ? a.isAllGenresAllowed : void 0,
            allowedGearTypes: (0, k.u)(a, "allowedGearTypes") ? a.allowedGearTypes : void 0,
            maxPlayersAllowed: (0, k.u)(a, "maxPlayersAllowed") ? a.maxPlayersAllowed : void 0,
            id: (0, k.u)(a, "id") ? a.id : void 0,
            universeId: (0, k.u)(a, "universeId") ? a.universeId : void 0,
            name: (0, k.u)(a, "name") ? a.name : void 0,
            description: (0, k.u)(a, "description") ? a.description : void 0,
            isRootPlace: (0, k.u)(a, "isRootPlace") ? a.isRootPlace : void 0
        }
    }

    function ap(a) {
        var b;
        return null == (b = a) ? b : {
            region: (0, k.u)(b, "region") ? b.region : void 0,
            status: (0, k.u)(b, "status") ? b.status : void 0
        }
    }

    function aq(a) {
        if (void 0 !== a) return null === a ? null : {
            Action: a.action,
            SubjectType: a.subjectType,
            SubjectId: a.subjectId
        }
    }

    function ar(a) {
        var b;
        return null == (b = a) ? b : {
            assetID: (0, k.u)(b, "assetID") ? b.assetID : void 0,
            assetTypeID: (0, k.u)(b, "assetTypeID") ? b.assetTypeID : void 0,
            isPlayerChoice: (0, k.u)(b, "isPlayerChoice") ? b.isPlayerChoice : void 0
        }
    }

    function as(a) {
        if (void 0 !== a) return null === a ? null : {
            assetID: a.assetID,
            assetTypeID: a.assetTypeID,
            isPlayerChoice: a.isPlayerChoice
        }
    }

    function at(a, b) {
        return null == a ? a : {
            height: (0, k.u)(a, "height") ? a.height : void 0,
            width: (0, k.u)(a, "width") ? a.width : void 0,
            head: (0, k.u)(a, "head") ? a.head : void 0,
            depth: (0, k.u)(a, "depth") ? a.depth : void 0,
            proportion: (0, k.u)(a, "proportion") ? a.proportion : void 0,
            bodyType: (0, k.u)(a, "bodyType") ? a.bodyType : void 0
        }
    }

    function au(a) {
        if (void 0 !== a) return null === a ? null : {
            height: a.height,
            width: a.width,
            head: a.head,
            depth: a.depth,
            proportion: a.proportion,
            bodyType: a.bodyType
        }
    }

    function av(a, b) {
        var c;
        return null == a ? a : {
            allowPrivateServers: (0, k.u)(a, "allowPrivateServers") ? a.allowPrivateServers : void 0,
            privateServerPrice: (0, k.u)(a, "privateServerPrice") ? a.privateServerPrice : void 0,
            optInRegions: (0, k.u)(a, "optInRegions") ? a.optInRegions.map(ap) : void 0,
            isMeshTextureApiAccessAllowed: (0, k.u)(a, "isMeshTextureApiAccessAllowed") ? a.isMeshTextureApiAccessAllowed : void 0,
            id: (0, k.u)(a, "id") ? a.id : void 0,
            name: (0, k.u)(a, "name") ? a.name : void 0,
            description: (0, k.u)(a, "description") ? a.description : void 0,
            promotionalText: (0, k.u)(a, "promotionalText") ? a.promotionalText : void 0,
            universeAvatarType: (0, k.u)(a, "universeAvatarType") ? a.universeAvatarType : void 0,
            universeAnimationType: (0, k.u)(a, "universeAnimationType") ? a.universeAnimationType : void 0,
            universeCollisionType: (0, k.u)(a, "universeCollisionType") ? a.universeCollisionType : void 0,
            universeJointPositioningType: (0, k.u)(a, "universeJointPositioningType") ? a.universeJointPositioningType : void 0,
            isArchived: (0, k.u)(a, "isArchived") ? a.isArchived : void 0,
            isFriendsOnly: (0, k.u)(a, "isFriendsOnly") ? a.isFriendsOnly : void 0,
            genre: (0, k.u)(a, "genre") ? a.genre : void 0,
            playableDevices: (0, k.u)(a, "playableDevices") ? a.playableDevices : void 0,
            isForSale: (0, k.u)(a, "isForSale") ? a.isForSale : void 0,
            price: (0, k.u)(a, "price") ? a.price : void 0,
            universeAvatarAssetOverrides: (0, k.u)(a, "universeAvatarAssetOverrides") ? a.universeAvatarAssetOverrides.map(ar) : void 0,
            universeAvatarMinScales: (0, k.u)(a, "universeAvatarMinScales") ? at(a.universeAvatarMinScales) : void 0,
            universeAvatarMaxScales: (0, k.u)(a, "universeAvatarMaxScales") ? at(a.universeAvatarMaxScales) : void 0,
            studioAccessToApisAllowed: (0, k.u)(a, "studioAccessToApisAllowed") ? a.studioAccessToApisAllowed : void 0,
            permissions: (0, k.u)(a, "permissions") ? null == (c = a.permissions) ? c : {
                isThirdPartyTeleportAllowed: (0, k.u)(c, "IsThirdPartyTeleportAllowed") ? c.IsThirdPartyTeleportAllowed : void 0,
                isThirdPartyAssetAllowed: (0, k.u)(c, "IsThirdPartyAssetAllowed") ? c.IsThirdPartyAssetAllowed : void 0,
                isThirdPartyPurchaseAllowed: (0, k.u)(c, "IsThirdPartyPurchaseAllowed") ? c.IsThirdPartyPurchaseAllowed : void 0
            } : void 0,
            isForSaleInFiat: (0, k.u)(a, "isForSaleInFiat") ? a.isForSaleInFiat : void 0,
            fiatBasePriceId: (0, k.u)(a, "fiatBasePriceId") ? a.fiatBasePriceId : void 0,
            fiatModerationStatus: (0, k.u)(a, "fiatModerationStatus") ? a.fiatModerationStatus : void 0,
            audiences: (0, k.u)(a, "audiences") ? a.audiences : void 0,
            demoModeEnabled: (0, k.u)(a, "demoModeEnabled") ? a.demoModeEnabled : void 0,
            demoModeChangeableAfter: (0, k.u)(a, "demoModeChangeableAfter") ? new Date(a.demoModeChangeableAfter) : void 0
        }
    }

    function aw(a) {
        var b;
        return null == (b = a) ? b : {
            userId: (0, k.u)(b, "userId") ? b.userId : void 0,
            userHasPermission: (0, k.u)(b, "userHasPermission") ? b.userHasPermission : void 0
        }
    }

    function ax(a, b) {
        return null == a ? a : {
            data: (0, k.u)(a, "data") ? a.data : void 0
        }
    }
    var ay = k._;

    function az() {
        return null !== ay && ay.apply(this, arguments) || this
    }
    m(az, ay), az.prototype.v2AssetsIdVersionsGetRaw = function(a, b) {
        return n(this, void 0, void 0, function() {
            var c, d, e;
            return o(this, function(f) {
                switch (f.label) {
                    case 0:
                        if (null === a.id || void 0 === a.id) throw new k.w("id", "Required parameter requestParameters.id was null or undefined when calling v2AssetsIdVersionsGet.");
                        return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                            path: "/v2/assets/{id}/versions".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                            schemaPath: "/v2/assets/{id}/versions",
                            method: "GET",
                            headers: d,
                            query: c
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new k.H(e, function(a) {
                            return null == a ? a : {
                                previousPageCursor: (0, k.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                nextPageCursor: (0, k.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                data: (0, k.u)(a, "data") ? a.data.map(an) : void 0
                            }
                        })]
                }
            })
        })
    }, az.prototype.v2AssetsIdVersionsGet = function(a, b) {
        return n(this, void 0, void 0, function() {
            return o(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.v2AssetsIdVersionsGetRaw(a, b)];
                    case 1:
                        return [4, c.sent().value()];
                    case 2:
                        return [2, c.sent()]
                }
            })
        })
    };
    var aA = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v2UniversesUniverseIdPermissionsBatchedDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsBatchedDelete.");
                                if (null === a.permissions || void 0 === a.permissions) throw new k.w("permissions", "Required parameter requestParameters.permissions was null or undefined when calling v2UniversesUniverseIdPermissionsBatchedDelete.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/universes/{universeId}/permissions_batched".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/permissions_batched",
                                    method: "DELETE",
                                    headers: d,
                                    query: c,
                                    body: a.permissions.map(aq)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return ax(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsBatchedDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdPermissionsBatchedDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsBatchedPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsBatchedPost.");
                                if (null === a.permissions || void 0 === a.permissions) throw new k.w("permissions", "Required parameter requestParameters.permissions was null or undefined when calling v2UniversesUniverseIdPermissionsBatchedPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/universes/{universeId}/permissions_batched".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/permissions_batched",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: a.permissions.map(aq)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return ax(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsBatchedPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdPermissionsBatchedPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsDelete.");
                                if (null === a.permissions || void 0 === a.permissions) throw new k.w("permissions", "Required parameter requestParameters.permissions was null or undefined when calling v2UniversesUniverseIdPermissionsDelete.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/universes/{universeId}/permissions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/permissions",
                                    method: "DELETE",
                                    headers: d,
                                    query: c,
                                    body: a.permissions.map(aq)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdPermissionsDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/universes/{universeId}/permissions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/permissions",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdPermissionsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsPost.");
                                if (null === a.permissions || void 0 === a.permissions) throw new k.w("permissions", "Required parameter requestParameters.permissions was null or undefined when calling v2UniversesUniverseIdPermissionsPost.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/universes/{universeId}/permissions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/permissions",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: a.permissions.map(aq)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPermissionsPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdPermissionsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdUsersHavePermissionPermissionActionGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdUsersHavePermissionPermissionActionGet.");
                                if (null === a.permissionAction || void 0 === a.permissionAction) throw new k.w("permissionAction", "Required parameter requestParameters.permissionAction was null or undefined when calling v2UniversesUniverseIdUsersHavePermissionPermissionActionGet.");
                                if (null === a.userIds || void 0 === a.userIds) throw new k.w("userIds", "Required parameter requestParameters.userIds was null or undefined when calling v2UniversesUniverseIdUsersHavePermissionPermissionActionGet.");
                                return c = {}, a.userIds && (c.userIds = a.userIds.join(k.G.csv)), d = {}, [4, this.request({
                                    path: "/v2/universes/{universeId}/users-have-permission/{permissionAction}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("permissionAction", "}"), encodeURIComponent(String(a.permissionAction))),
                                    schemaPath: "/v2/universes/{universeId}/users-have-permission/{permissionAction}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, k.u)(a, "data") ? a.data.map(aw) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdUsersHavePermissionPermissionActionGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdUsersHavePermissionPermissionActionGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        aB = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v2PlacesPlaceIdGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v2PlacesPlaceIdGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/places/{placeId}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v2/places/{placeId}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return ao(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2PlacesPlaceIdGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2PlacesPlaceIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2PlacesPlaceIdPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v2PlacesPlaceIdPatch.");
                                if (null === a._configuration || void 0 === a._configuration) throw new k.w("_configuration", "Required parameter requestParameters._configuration was null or undefined when calling v2PlacesPlaceIdPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/places/{placeId}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v2/places/{placeId}",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description,
                                            maxPlayerCount: a.maxPlayerCount,
                                            socialSlotType: a.socialSlotType,
                                            customSocialSlotsCount: a.customSocialSlotsCount,
                                            allowCopying: a.allowCopying,
                                            allowedGearTypes: a.allowedGearTypes,
                                            isAllGenresAllowed: a.isAllGenresAllowed
                                        }
                                    }(a._configuration)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return ao(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2PlacesPlaceIdPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2PlacesPlaceIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._),
        aC = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            m(b, a), b.prototype.v2TeamtestPlaceIdDeleteRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new k.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling v2TeamtestPlaceIdDelete.");
                                if (null === a.gameId || void 0 === a.gameId) throw new k.w("gameId", "Required parameter requestParameters.gameId was null or undefined when calling v2TeamtestPlaceIdDelete.");
                                return c = {}, void 0 !== a.gameId && (c.gameId = a.gameId), d = {}, [4, this.request({
                                    path: "/v2/teamtest/{placeId}".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v2/teamtest/{placeId}",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v2TeamtestPlaceIdDelete = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2TeamtestPlaceIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(k._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v2UniversesUniverseIdConfigurationGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdConfigurationGet.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/universes/{universeId}/configuration".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/configuration",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return av(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdConfigurationGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdConfigurationGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdConfigurationPatchRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdConfigurationPatch.");
                                if (null === a.model || void 0 === a.model) throw new k.w("model", "Required parameter requestParameters.model was null or undefined when calling v2UniversesUniverseIdConfigurationPatch.");
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/universes/{universeId}/configuration".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/configuration",
                                    method: "PATCH",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            allowPrivateServers: a.allowPrivateServers,
                                            privateServerPrice: a.privateServerPrice,
                                            name: a.name,
                                            description: a.description,
                                            promotionalText: a.promotionalText,
                                            universeAvatarType: a.universeAvatarType,
                                            universeAnimationType: a.universeAnimationType,
                                            universeCollisionType: a.universeCollisionType,
                                            universeJointPositioningType: a.universeJointPositioningType,
                                            isArchived: a.isArchived,
                                            isFriendsOnly: a.isFriendsOnly,
                                            genre: a.genre,
                                            playableDevices: a.playableDevices,
                                            isForSale: a.isForSale,
                                            price: a.price,
                                            universeAvatarAssetOverrides: void 0 === a.universeAvatarAssetOverrides ? void 0 : a.universeAvatarAssetOverrides.map(as),
                                            universeAvatarMinScales: au(a.universeAvatarMinScales),
                                            universeAvatarMaxScales: au(a.universeAvatarMaxScales),
                                            studioAccessToApisAllowed: a.studioAccessToApisAllowed,
                                            permissions: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    IsThirdPartyTeleportAllowed: a.isThirdPartyTeleportAllowed,
                                                    IsThirdPartyAssetAllowed: a.isThirdPartyAssetAllowed,
                                                    IsThirdPartyPurchaseAllowed: a.isThirdPartyPurchaseAllowed
                                                }
                                            }(a.permissions),
                                            optInRegions: a.optInRegions,
                                            optOutRegions: a.optOutRegions,
                                            isMeshTextureApiAccessAllowed: a.isMeshTextureApiAccessAllowed,
                                            fiatBasePriceId: a.fiatBasePriceId,
                                            fiatProductChangeType: a.fiatProductChangeType,
                                            audiences: a.audiences,
                                            demoModeEnabled: a.demoModeEnabled
                                        }
                                    }(a.model)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return av(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdConfigurationPatch = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdConfigurationPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._)),
        aD = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return m(b, a), b.prototype.v2UniversesUniverseIdPlacesGetRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPlacesGet.");
                                return c = {}, void 0 !== a.extendedSettings && (c.extendedSettings = a.extendedSettings), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, [4, this.request({
                                    path: "/v2/universes/{universeId}/places".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/places",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e, function(a) {
                                    return null == a ? a : {
                                        previousPageCursor: (0, k.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, k.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, k.u)(a, "data") ? a.data : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdPlacesGet = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdPlacesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdShutdownPostRaw = function(a, b) {
                return n(this, void 0, void 0, function() {
                    var c, d, e;
                    return o(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new k.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdShutdownPost.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/universes/{universeId}/shutdown".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v2/universes/{universeId}/shutdown",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new k.H(e)]
                        }
                    })
                })
            }, b.prototype.v2UniversesUniverseIdShutdownPost = function(a, b) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UniversesUniverseIdShutdownPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(k._);
    a.s(["G", 0, aD, "K", 0, {
        None: "None",
        Activate: "Activate",
        Update: "Update",
        Deactivate: "Deactivate"
    }, "S", 0, aA, "j", 0, aC, "x", 0, aB], 989616);
    var aE = a.i(213067),
        aF = a.i(272593),
        aG = a.i(227987),
        aH = ((b = aH || {})[b.UnknownError = 0] = "UnknownError", b[b.InvalidUniverse = 1] = "InvalidUniverse", b[b.NoRootPlace = 2] = "NoRootPlace", b[b.InvalidUniversePermissions = 3] = "InvalidUniversePermissions", b[b.InvalidRootPlace = 6] = "InvalidRootPlace", b[b.MaxPlacesReached = 7] = "MaxPlacesReached", b[b.CreatorAccountTooYoung = 16] = "CreatorAccountTooYoung", b);
    a.s(["f", 0, aH], 324562);
    var aI = ((c = {})[c.UnauthorizedRequest = 0] = "UnauthorizedRequest", c[c.NoPermission = 5] = "NoPermission", c[c.InvalidFormat = 1] = "InvalidFormat", c[c.FileNotPresent = 2] = "FileNotPresent", c[c.TargetItemInvalid = 4] = "TargetItemInvalid", c[c.UploadTooOften = 3] = "UploadTooOften", c),
        aJ = ((d = {})[d.NoRootPlace = 5] = "NoRootPlace", d[d.UnauthorizedRequest = 0] = "UnauthorizedRequest", d[d.UnauthorizedToConfigureUniverse = 4] = "UnauthorizedToConfigureUniverse", d[d.UniverseDoesNotExist = 3] = "UniverseDoesNotExist", d);
    a.s(["D", 0, aJ, "N", 0, aI], 368851);
    var aK = ((e = aK || {})[e.Unauthorized = 0] = "Unauthorized", e[e.NoPermission = 1] = "NoPermission", e[e.TitleTooLong = 2] = "TitleTooLong", e[e.TitleEmpty = 3] = "TitleEmpty", e[e.UrlEmpty = 4] = "UrlEmpty", e[e.UrlWrongFormat = 5] = "UrlWrongFormat", e[e.MalformedRequest = 6] = "MalformedRequest", e[e.LinkNotFound = 7] = "LinkNotFound", e[e.TypeInvalid = 8] = "TypeInvalid", e[e.RequestCannotBeProcessed = 10] = "RequestCannotBeProcessed", e[e.TitleModerated = 11] = "TitleModerated", e[e.InsufficientGroupPermission = 18] = "InsufficientGroupPermission", e);
    a.s(["f", 0, aK], 269780);
    var aL = ((f = aL || {})[f.UnknownError = 0] = "UnknownError", f[f.InvalidUniverse = 1] = "InvalidUniverse", f[f.InvalidUniversePermissions = 2] = "InvalidUniversePermissions", f[f.NameOrDescriptionRejected = 7] = "NameOrDescriptionRejected", f[f.NameTooLong = 8] = "NameTooLong", f[f.NoRootPlace = 12] = "NoRootPlace", f[f.MissingLuobuTerms = 29] = "MissingLuobuTerms", f[f.CreatorAccountTooYoung = 40] = "CreatorAccountTooYoung", f[f.PromotionalTextRejected = 52] = "PromotionalTextRejected", f[f.PromotionalTextSafetyUnavailable = 53] = "PromotionalTextSafetyUnavailable", f);
    a.s(["f", 0, aL], 858832);
    var aM = ((g = aM || {})[g.UnknownError = 0] = "UnknownError", g[g.InvalidUniverse = 2] = "InvalidUniverse", g[g.NoRootPlace = 3] = "NoRootPlace", g[g.UpdatedTooOften = 5] = "UpdatedTooOften", g);
    a.s(["f", 0, aM], 570006);
    var aN = ((h = aN || {}).User = "User", h.Group = "Group", h.Team = "Team", h),
        aO = ((i = aO || {}).GameName = "GameName", i.GameCreated = "GameCreated", i.LastUpdated = "LastUpdated", i);
    let aP = new class {
        async isUserEmailVerified() {
            return !!(await this.userApi.v1UserIsVerifiedCreatorGet()).isVerifiedCreator
        }
        getGroups() {
            return this.userApi.v1UserGroupsCanmanageGet()
        }
        getGroupsPlusManageItems() {
            return this.userApi.v1UserGroupsCanmanagegamesoritemsGet()
        }
        getGroupUniverses(a, b, c, d, e) {
            let f = {
                groupId: a,
                isArchived: b,
                sortOrder: c && _[c],
                limit: d,
                cursor: e
            };
            return this.groupsApi.v1GroupsGroupIdUniversesGet(f)
        }
        getUserUniverses(a, b, c, d) {
            let e = {
                isArchived: a,
                sortOrder: b && am[b],
                limit: c,
                cursor: d
            };
            return this.userApi.v1UserUniversesGet(e)
        }
        getStatMetadata() {
            return this.statisticsApi.v1StatsCreatorDashboardMetadataGet()
        }
        getUniverseDetails(a) {
            return this.universesApi.v1UniversesUniverseIdGet({
                universeId: a
            })
        }
        async getUniversesDetails(a) {
            var b;
            return 0 === a.length ? {
                data: []
            } : {
                data: null != (b = (await this.universesApi.v1UniversesMultigetGet({
                    ids: a
                })).data) ? b : []
            }
        }
        getUniversePermissions(a) {
            return this.universesApi.v1UniversesUniverseIdPermissionsGet({
                universeId: a
            })
        }
        getPlaceMedia(a) {
            return this.placesApi.v1PlacesPlaceIdMediaGet({
                placeId: a
            })
        }
        getPlacesOfUniverse(a, b, c, d) {
            let e = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
            return this.universesApi.v1UniversesUniverseIdPlacesGet({
                universeId: a,
                sortOrder: b,
                limit: c,
                cursor: d,
                isUniverseCreation: e
            })
        }
        async getActivationEligibilityForUniverse(a) {
            return this.universesApi.v1UniversesUniverseIdActivationEligibilityGet({
                universeId: a
            })
        }
        async getActivationEligibilityForUser() {
            return this.universesApi.v1UniversesUserPublicPublishEligibilityGet()
        }
        getFilteredDevices(a) {
            return this.placesApi.v1PlacesPlaceIdCompatibilitiesGet({
                placeId: a
            })
        }
        getLiveStats(a) {
            return this.universesApi.v1UniversesUniverseIdLiveStatsGet({
                universeId: a
            })
        }
        getHistoricalData(a, b, c, d) {
            return this.statisticsApi.v1PlacesPlaceIdStatsTypeGet({
                placeId: a,
                type: b,
                granularity: c,
                divisionType: d
            })
        }
        getHistoricalDataAgeAvailable(a) {
            return this.statisticsApi.v1PlacesPlaceIdStatsIsAgeDataAvailableGet({
                placeId: a
            })
        }
        getUniverseConfiguration(a) {
            return this.universeSettingsApi.v1UniversesUniverseIdConfigurationGet({
                universeId: a
            })
        }
        getUniverseConfigurationV2(a) {
            return this.universeSettingsApi.v1UniversesUniverseIdConfigurationGet({
                universeId: a
            })
        }
        getPlaytesters(a) {
            return this.universeSettingsApi.v1UniversesUniverseIdConfigurationPlaytestersGet({
                universeId: a
            })
        }
        removePlaytesters(a, b) {
            return this.universeSettingsApi.v1UniversesUniverseIdConfigurationPlaytestersDelete({
                universeId: a,
                request: {
                    playtesters: b
                }
            })
        }
        setUniverseConfiguration(a, b) {
            return this.universeSettingsApi.v1UniversesUniverseIdConfigurationPatch({
                universeId: a,
                model: {
                    isArchived: b
                }
            })
        }
        setUniverseConfigurationV2(a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p) {
            return this.universeSettingsApiV2.v2UniversesUniverseIdConfigurationPatch({
                universeId: a,
                model: {
                    name: b,
                    description: c,
                    studioAccessToApisAllowed: d,
                    isMeshTextureApiAccessAllowed: e,
                    allowPrivateServers: f,
                    privateServerPrice: g,
                    isFriendsOnly: h,
                    playableDevices: i,
                    isForSale: j,
                    price: k,
                    fiatBasePriceId: l,
                    fiatProductChangeType: m,
                    audiences: n,
                    demoModeEnabled: o,
                    promotionalText: p
                }
            })
        }
        async shutDownAllServers(a) {
            try {
                await this.universesApiV2.v2UniversesUniverseIdShutdownPost({
                    universeId: a
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async archiveAsset(a) {
            await this.assetsApi.v1AssetsAssetIdArchivePost({
                assetId: a
            })
        }
        async restoreAsset(a) {
            await this.assetsApi.v1AssetsAssetIdRestorePost({
                assetId: a
            })
        }
        async activateGame(a) {
            await this.universesApi.v1UniversesUniverseIdActivatePost({
                universeId: a
            })
        }
        async deactivateGame(a) {
            await this.universesApi.v1UniversesUniverseIdDeactivatePost({
                universeId: a
            })
        }
        getDeveloperProductAggregationByTimeFrame(a, b) {
            return this.statisticsApi.v1PlacesPlaceIdStatsDeveloperProductAggregationGet({
                placeId: a,
                timeFrame: ag[b]
            })
        }
        searchUniverses(a, b, c, d, e, f, g, h, i) {
            let j = "";
            void 0 !== b && (j += b), void 0 !== d && (j += " archived:".concat(d ? "True" : "False")), void 0 !== e && (j += " active:".concat(e ? "True" : "False")), j += " creator:".concat(a), a === aN.Group && void 0 !== c && (j += " groups:".concat(c));
            let k = [];
            if (void 0 !== f) {
                let a = g === ad.Desc ? "-" : "+";
                k.push(a + f)
            }
            return this.searchApi.v1SearchUniversesGet({
                q: j,
                sort: k,
                sortOrder: g && ad[g],
                limit: h,
                cursor: i
            })
        }
        async getAssetDetails(a) {
            return 0 === a.length ? {
                data: []
            } : this.assetsApi.v1AssetsGet({
                assetIds: a
            })
        }
        async updateAsset(a, b) {
            try {
                await this.assetsApi.v1AssetsAssetIdPatch({
                    assetId: a,
                    request: b
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        getSocialLinkMetadata(a) {
            return this.socialLinksApi.v1UniversesUniverseIdSocialLinksMetadataGet({
                universeId: a
            })
        }
        deleteSocialLink(a, b) {
            return this.socialLinksApi.v1UniversesUniverseIdSocialLinksSocialLinkIdDelete({
                universeId: a,
                socialLinkId: b
            })
        }
        saveSocialLink(a, b, c, d) {
            return this.socialLinksApi.v1UniversesUniverseIdSocialLinksPost({
                universeId: a,
                request: {
                    type: b,
                    url: c,
                    title: d
                }
            })
        }
        updateSocialLink(a, b, c, d, e) {
            return this.socialLinksApi.v1UniversesUniverseIdSocialLinksSocialLinkIdPatch({
                universeId: a,
                socialLinkId: b,
                request: {
                    type: c,
                    url: d,
                    title: e
                }
            })
        }
        async getPlaceDetailInfo(a, b) {
            try {
                return await this.placesApiV2.v2PlacesPlaceIdGet(a, b)
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async patchPlaceConfigurationInfo(a, b) {
            try {
                return await this.placesApiV2.v2PlacesPlaceIdPatch(a, b)
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async uploadAutoGeneratedThumbnail(a) {
            return this.thumbnailsApi.v1UniversesUniverseIdThumbnailsAutoGeneratedPost({
                universeId: a
            })
        }
        async updateThumbnailAltText(a, b, c) {
            return this.thumbnailsApi.v1UniversesUniverseIdThumbnailsAltTextPost({
                universeId: a,
                request: {
                    mediaAssetId: b,
                    mediaAssetAltText: c
                }
            })
        }
        async getGenresList(a) {
            try {
                return await this.assetsApi.v1AssetsGenresGet(a)
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async setUniverseIcon(a, b) {
            try {
                await this.iconApi.v1UniversesUniverseIdIconPost({
                    universeId: a,
                    request: {
                        iconType: b
                    }
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async reorderThumbnails(a, b) {
            return this.thumbnailsApi.v1UniversesUniverseIdThumbnailsOrderPost({
                universeId: a,
                request: {
                    thumbnailIds: b
                }
            })
        }
        async deleteThumbnail(a, b) {
            return this.thumbnailsApi.v1UniversesUniverseIdThumbnailsThumbnailIdDelete({
                universeId: a,
                thumbnailId: b
            })
        }
        async getUniverseConfigurationVIPServer(a, b) {
            try {
                return await this.universeSettingsApi.v1UniversesUniverseIdConfigurationVipServersGet({
                    universeId: a
                }, b)
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async getAssetPublishedVersions(a, b, c, d) {
            try {
                return await this.assetsApi.v1AssetsAssetIdPublishedVersionsGet({
                    assetId: a,
                    sortOrder: b,
                    limit: c,
                    cursor: d
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async postAssetPublishedVersions(a, b) {
            try {
                return await this.assetsApi.v1AssetsAssetIdRevertVersionPost({
                    assetId: a,
                    assetVersionNumber: b
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async patchAssetConfiguration(a, b) {
            try {
                return await this.assetsApi.v1AssetsAssetIdPatch({
                    assetId: a,
                    request: b
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async getAssetSavedVersions(a, b, c, d) {
            try {
                return await this.assetsApi.v1AssetsAssetIdSavedVersionsGet({
                    assetId: a,
                    sortOrder: b,
                    limit: c,
                    cursor: d
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async postAssetRevertVersion(a, b) {
            try {
                return await this.assetsApi.v1AssetsAssetIdRevertVersionPost({
                    assetId: a,
                    assetVersionNumber: b
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        async getUserUniversePermissions(a) {
            return this.universesApi.v1UniversesMultigetPermissionsGet({
                ids: a
            })
        }
        async toggleTeamCreate(a, b) {
            try {
                await this.teamCreateApi.v1UniversesUniverseIdTeamcreatePatch({
                    universeId: a,
                    request: {
                        isEnabled: b
                    }
                })
            } catch (b) {
                let a = await (0, aG.f)(b);
                if (a) throw new aE.f(a.code, a.message);
                throw b
            }
        }
        constructor() {
            (0, j._)(this, "assetsApi", void 0), (0, j._)(this, "groupsApi", void 0), (0, j._)(this, "placesApi", void 0), (0, j._)(this, "searchApi", void 0), (0, j._)(this, "statisticsApi", void 0), (0, j._)(this, "universesApi", void 0), (0, j._)(this, "universesApiV2", void 0), (0, j._)(this, "universeSettingsApi", void 0), (0, j._)(this, "universeSettingsApiV2", void 0), (0, j._)(this, "userApi", void 0), (0, j._)(this, "socialLinksApi", void 0), (0, j._)(this, "placesApiV2", void 0), (0, j._)(this, "thumbnailsApi", void 0), (0, j._)(this, "iconApi", void 0), (0, j._)(this, "teamCreateApi", void 0);
            let a = (0, aF.f)("develop", "bedev1");
            this.assetsApi = new Z(a), this.groupsApi = new $(a), this.placesApi = new ab(a), this.searchApi = new ac(a), this.statisticsApi = new af(a), this.universesApi = new ak(a), this.universesApiV2 = new aD(a), this.universeSettingsApi = new aj(a), this.universeSettingsApiV2 = new aC(a), this.userApi = new al(a), this.socialLinksApi = new ae(a), this.placesApiV2 = new aB(a), this.thumbnailsApi = new ai(a), this.iconApi = new aa(a), this.teamCreateApi = new ah(a)
        }
    };
    a.s(["f", 0, aP], 773057)
}]);

//# debugId=447bc4ad-a919-c7bb-f0f1-c84e68e1dbb2
//# sourceMappingURL=03x699vnusl97.js.map