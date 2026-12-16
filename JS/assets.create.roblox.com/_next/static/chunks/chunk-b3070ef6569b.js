;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "8738230a-8c0e-b6d0-644d-621be39ef90a")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 350703, a => {
        var b = a.i(415858),
            c = a.i(518222);

        function d(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                keyword: (0, b.u)(c, "keyword") ? c.keyword : void 0,
                createdBy: (0, b.u)(c, "createdBy") ? c.createdBy : void 0,
                isPrivate: (0, b.u)(c, "isPrivate") ? c.isPrivate : void 0,
                createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
                updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
            }
        }

        function e(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                isOrgRole: (0, b.u)(c, "isOrgRole") ? c.isOrgRole : void 0,
                permissions: (0, b.u)(c, "permissions") ? c.permissions : void 0,
                color: (0, b.u)(c, "color") ? c.color : void 0
            }
        }

        function f(a) {
            var c;
            return null == (c = a) ? c : {
                type: (0, b.u)(c, "type") ? c.type : void 0,
                roles: (0, b.u)(c, "roles") ? c.roles.map(e) : void 0
            }
        }

        function g(a) {
            var c;
            return null == (c = a) ? c : {
                feature: (0, b.u)(c, "feature") ? c.feature : void 0,
                isFeatureBlocked: (0, b.u)(c, "isFeatureBlocked") ? c.isFeatureBlocked : void 0,
                expiration: (0, b.u)(c, "expiration") ? new Date(c.expiration) : void 0
            }
        }

        function h(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                type: (0, b.u)(c, "type") ? c.type : void 0,
                url: (0, b.u)(c, "url") ? c.url : void 0,
                title: (0, b.u)(c, "title") ? c.title : void 0
            }
        }

        function i(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                isBase: (0, b.u)(c, "isBase") ? c.isBase : void 0,
                color: (0, b.u)(c, "color") ? c.color : void 0,
                isPrivate: (0, b.u)(c, "isPrivate") ? c.isPrivate : void 0
            }
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                buildersClubMembershipType: (0, b.u)(c, "buildersClubMembershipType") ? c.buildersClubMembershipType : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
                userId: (0, b.u)(c, "userId") ? c.userId : void 0,
                username: (0, b.u)(c, "username") ? c.username : void 0,
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0
            }
        }

        function k(a) {
            var c;
            return null == (c = a) ? c : {
                user: (0, b.u)(c, "user") ? j(c.user) : void 0,
                role: (0, b.u)(c, "role") ? i(c.role) : void 0
            }
        }

        function l(a) {
            var c;
            return null == (c = a) ? c : {
                actor: (0, b.u)(c, "actor") ? k(c.actor) : void 0,
                actionType: (0, b.u)(c, "actionType") ? c.actionType : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0
            }
        }

        function m(a) {
            var c;
            return null == (c = a) ? c : {
                user: (0, b.u)(c, "user") ? j(c.user) : void 0,
                actingUser: (0, b.u)(c, "actingUser") ? k(c.actingUser) : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0
            }
        }

        function n(a, c) {
            return null == a ? a : {
                viewForums: (0, b.u)(a, "viewForums") ? a.viewForums : void 0,
                manageCategories: (0, b.u)(a, "manageCategories") ? a.manageCategories : void 0,
                createPosts: (0, b.u)(a, "createPosts") ? a.createPosts : void 0,
                removePosts: (0, b.u)(a, "removePosts") ? a.removePosts : void 0,
                lockPosts: (0, b.u)(a, "lockPosts") ? a.lockPosts : void 0,
                pinPosts: (0, b.u)(a, "pinPosts") ? a.pinPosts : void 0,
                createComments: (0, b.u)(a, "createComments") ? a.createComments : void 0,
                removeComments: (0, b.u)(a, "removeComments") ? a.removeComments : void 0
            }
        }

        function o(a) {
            var c;
            return null == (c = a) ? c : {
                channelId: (0, b.u)(c, "channelId") ? c.channelId : void 0,
                groupForumsPermissions: (0, b.u)(c, "groupForumsPermissions") ? n(c.groupForumsPermissions) : void 0
            }
        }

        function p(a, c) {
            return null == a ? a : {
                body: (0, b.u)(a, "body") ? a.body : void 0,
                poster: (0, b.u)(a, "poster") ? j(a.poster) : void 0,
                created: (0, b.u)(a, "created") ? new Date(a.created) : void 0,
                updated: (0, b.u)(a, "updated") ? new Date(a.updated) : void 0
            }
        }

        function q(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                owner: (0, b.u)(c, "owner") ? j(c.owner) : void 0,
                shout: (0, b.u)(c, "shout") ? p(c.shout) : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                isBuildersClubOnly: (0, b.u)(c, "isBuildersClubOnly") ? c.isBuildersClubOnly : void 0,
                publicEntryAllowed: (0, b.u)(c, "publicEntryAllowed") ? c.publicEntryAllowed : void 0,
                isLocked: (0, b.u)(c, "isLocked") ? c.isLocked : void 0,
                isDeactivated: (0, b.u)(c, "isDeactivated") ? c.isDeactivated : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
                hasSocialModules: (0, b.u)(c, "hasSocialModules") ? c.hasSocialModules : void 0
            }
        }

        function r(a) {
            var c;
            return null == (c = a) ? c : {
                requester: (0, b.u)(c, "requester") ? j(c.requester) : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0
            }
        }

        function s(a) {
            var c;
            return null == (c = a) ? c : {
                type: (0, b.u)(c, "type") ? c.type : void 0,
                enabled: (0, b.u)(c, "enabled") ? c.enabled : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0
            }
        }

        function t(a) {
            var c;
            return null == (c = a) ? c : {
                group: (0, b.u)(c, "group") ? q(c.group) : void 0,
                role: (0, b.u)(c, "role") ? i(c.role) : void 0,
                isPrimaryGroup: (0, b.u)(c, "isPrimaryGroup") ? c.isPrimaryGroup : void 0,
                isNotificationsEnabled: (0, b.u)(c, "isNotificationsEnabled") ? c.isNotificationsEnabled : void 0,
                notificationPreferences: (0, b.u)(c, "notificationPreferences") ? c.notificationPreferences.map(s) : void 0
            }
        }

        function u(a, c) {
            var d, e, f, g, h, i;
            return null == a ? a : {
                groupPostsPermissions: (0, b.u)(a, "groupPostsPermissions") ? null == (d = a.groupPostsPermissions) ? d : {
                    viewWall: (0, b.u)(d, "viewWall") ? d.viewWall : void 0,
                    postToWall: (0, b.u)(d, "postToWall") ? d.postToWall : void 0,
                    deleteFromWall: (0, b.u)(d, "deleteFromWall") ? d.deleteFromWall : void 0,
                    viewStatus: (0, b.u)(d, "viewStatus") ? d.viewStatus : void 0,
                    postToStatus: (0, b.u)(d, "postToStatus") ? d.postToStatus : void 0
                } : void 0,
                groupForumsPermissions: (0, b.u)(a, "groupForumsPermissions") ? n(a.groupForumsPermissions) : void 0,
                groupContentModerationPermissions: (0, b.u)(a, "groupContentModerationPermissions") ? null == (e = a.groupContentModerationPermissions) ? e : {
                    manageKeywordBlockList: (0, b.u)(e, "manageKeywordBlockList") ? e.manageKeywordBlockList : void 0,
                    viewKeywordBlockList: (0, b.u)(e, "viewKeywordBlockList") ? e.viewKeywordBlockList : void 0
                } : void 0,
                groupMembershipPermissions: (0, b.u)(a, "groupMembershipPermissions") ? null == (f = a.groupMembershipPermissions) ? f : {
                    changeRank: (0, b.u)(f, "changeRank") ? f.changeRank : void 0,
                    inviteMembers: (0, b.u)(f, "inviteMembers") ? f.inviteMembers : void 0,
                    removeMembers: (0, b.u)(f, "removeMembers") ? f.removeMembers : void 0,
                    banMembers: (0, b.u)(f, "banMembers") ? f.banMembers : void 0
                } : void 0,
                groupManagementPermissions: (0, b.u)(a, "groupManagementPermissions") ? null == (g = a.groupManagementPermissions) ? g : {
                    manageRelationships: (0, b.u)(g, "manageRelationships") ? g.manageRelationships : void 0,
                    manageClan: (0, b.u)(g, "manageClan") ? g.manageClan : void 0,
                    viewAuditLogs: (0, b.u)(g, "viewAuditLogs") ? g.viewAuditLogs : void 0,
                    bypassSlowmode: (0, b.u)(g, "bypassSlowmode") ? g.bypassSlowmode : void 0,
                    viewCommunityAnalytics: (0, b.u)(g, "viewCommunityAnalytics") ? g.viewCommunityAnalytics : void 0
                } : void 0,
                groupEconomyPermissions: (0, b.u)(a, "groupEconomyPermissions") ? null == (h = a.groupEconomyPermissions) ? h : {
                    spendGroupFunds: (0, b.u)(h, "spendGroupFunds") ? h.spendGroupFunds : void 0,
                    advertiseGroup: (0, b.u)(h, "advertiseGroup") ? h.advertiseGroup : void 0,
                    createItems: (0, b.u)(h, "createItems") ? h.createItems : void 0,
                    manageItems: (0, b.u)(h, "manageItems") ? h.manageItems : void 0,
                    addGroupPlaces: (0, b.u)(h, "addGroupPlaces") ? h.addGroupPlaces : void 0,
                    manageGroupGames: (0, b.u)(h, "manageGroupGames") ? h.manageGroupGames : void 0,
                    viewGroupPayouts: (0, b.u)(h, "viewGroupPayouts") ? h.viewGroupPayouts : void 0,
                    viewAnalytics: (0, b.u)(h, "viewAnalytics") ? h.viewAnalytics : void 0
                } : void 0,
                groupOpenCloudPermissions: (0, b.u)(a, "groupOpenCloudPermissions") ? null == (i = a.groupOpenCloudPermissions) ? i : {
                    useCloudAuthentication: (0, b.u)(i, "useCloudAuthentication") ? i.useCloudAuthentication : void 0,
                    administerCloudAuthentication: (0, b.u)(i, "administerCloudAuthentication") ? i.administerCloudAuthentication : void 0
                } : void 0
            }
        }

        function v(a) {
            var c;
            return null == (c = a) ? c : {
                user: (0, b.u)(c, "user") ? j(c.user) : void 0,
                percentage: (0, b.u)(c, "percentage") ? c.percentage : void 0
            }
        }

        function w(a) {
            var c;
            return null == (c = a) ? c : {
                groupId: (0, b.u)(c, "groupId") ? c.groupId : void 0,
                role: (0, b.u)(c, "role") ? i(c.role) : void 0,
                permissions: (0, b.u)(c, "permissions") ? u(c.permissions) : void 0
            }
        }

        function x(a) {
            var c;
            return null == (c = a) ? c : {
                canViewGroup: (0, b.u)(c, "canViewGroup") ? c.canViewGroup : void 0,
                groupId: (0, b.u)(c, "groupId") ? c.groupId : void 0
            }
        }

        function y(a, c) {
            return null == a ? a : {
                groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                relationshipType: (0, b.u)(a, "relationshipType") ? a.relationshipType : void 0,
                totalGroupCount: (0, b.u)(a, "totalGroupCount") ? a.totalGroupCount : void 0,
                relatedGroups: (0, b.u)(a, "relatedGroups") ? a.relatedGroups.map(q) : void 0,
                nextRowIndex: (0, b.u)(a, "nextRowIndex") ? a.nextRowIndex : void 0
            }
        }

        function z(a) {
            var c;
            return null == (c = a) ? c : {
                groupId: (0, b.u)(c, "groupId") ? c.groupId : void 0,
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                isBase: (0, b.u)(c, "isBase") ? c.isBase : void 0,
                color: (0, b.u)(c, "color") ? c.color : void 0,
                isPrivate: (0, b.u)(c, "isPrivate") ? c.isPrivate : void 0
            }
        }

        function A(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                previousName: (0, b.u)(c, "previousName") ? c.previousName : void 0,
                publicEntryAllowed: (0, b.u)(c, "publicEntryAllowed") ? c.publicEntryAllowed : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0,
                updated: (0, b.u)(c, "updated") ? new Date(c.updated) : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0
            }
        }

        function B(a) {
            if (void 0 !== a) return null === a ? null : {
                UserIds: a.userIds
            }
        }

        function C(a) {
            var c;
            return null == (c = a) ? c : {
                name: (0, b.u)(c, "name") ? c.name : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0
            }
        }

        function D(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                poster: (0, b.u)(c, "poster") ? j(c.poster) : void 0,
                body: (0, b.u)(c, "body") ? c.body : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0,
                updated: (0, b.u)(c, "updated") ? new Date(c.updated) : void 0
            }
        }

        function E(a) {
            if (void 0 !== a) return null === a ? null : {
                recipientId: a.recipientId,
                recipientType: a.recipientType,
                amount: a.amount
            }
        }

        function F(a) {
            if (void 0 !== a) return null === a ? null : {
                balanceKey: a.balanceKey,
                amount: a.amount
            }
        }

        function G(a) {
            if (void 0 !== a) return null === a ? null : {
                PayoutType: a.payoutType,
                Recipients: void 0 === a.recipients ? void 0 : a.recipients.map(E),
                IdempotencyKey: a.idempotencyKey,
                WatermarkContributions: void 0 === a.watermarkContributions ? void 0 : a.watermarkContributions.map(F)
            }
        }

        function H(a) {
            if (void 0 !== a) return null === a ? null : {
                GroupIds: a.groupIds
            }
        }

        function I(a) {
            if (void 0 !== a) return null === a ? null : {
                type: a.type,
                url: a.url,
                title: a.title
            }
        }

        function J(a) {
            var c;
            return null == (c = a) ? c : {
                user: (0, b.u)(c, "user") ? j(c.user) : void 0,
                groups: (0, b.u)(c, "groups") ? c.groups.map(t) : void 0
            }
        }

        function K(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0
            }
        }

        function L(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                emotes: (0, b.u)(c, "emotes") ? c.emotes.map(K) : void 0
            }
        }

        function M(a, c) {
            return null == a ? a : {
                groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                contentType: (0, b.u)(a, "contentType") ? a.contentType : void 0,
                contentId: (0, b.u)(a, "contentId") ? a.contentId : void 0
            }
        }

        function N(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0
            }
        }(function(a) {
            function e() {
                return null !== a && a.apply(this, arguments) || this
            }(0, c._)(e, a), e.prototype.v1GroupsGroupIdBlockedKeywordsGetRaw = function(a, e) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var f, g, h;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBlockedKeywordsGet.");
                                return f = {}, void 0 !== a.limit && (f.limit = a.limit), void 0 !== a.cursor && (f.cursor = a.cursor), void 0 !== a.sortOrder && (f.sortOrder = a.sortOrder), g = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/blocked-keywords".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/blocked-keywords",
                                    method: "GET",
                                    headers: g,
                                    query: f
                                }, e)];
                            case 1:
                                return h = c.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        totalActiveKeywordsCount: (0, b.u)(a, "totalActiveKeywordsCount") ? a.totalActiveKeywordsCount : void 0,
                                        previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, b.u)(a, "data") ? a.data.map(d) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsGet = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdBlockedKeywordsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsKeywordIdDeleteRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBlockedKeywordsKeywordIdDelete.");
                                if (null === a.keywordId || void 0 === a.keywordId) throw new b.w("keywordId", "Required parameter requestParameters.keywordId was null or undefined when calling v1GroupsGroupIdBlockedKeywordsKeywordIdDelete.");
                                return e = {}, f = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/blocked-keywords/{keywordId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("keywordId", "}"), encodeURIComponent(String(a.keywordId))),
                                    schemaPath: "/v1/groups/{groupId}/blocked-keywords/{keywordId}",
                                    method: "DELETE",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsKeywordIdDelete = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdBlockedKeywordsKeywordIdDeleteRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsKeywordIdPatchRaw = function(a, e) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var f, g, h;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBlockedKeywordsKeywordIdPatch.");
                                if (null === a.keywordId || void 0 === a.keywordId) throw new b.w("keywordId", "Required parameter requestParameters.keywordId was null or undefined when calling v1GroupsGroupIdBlockedKeywordsKeywordIdPatch.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdBlockedKeywordsKeywordIdPatch.");
                                return f = {}, (g = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/groups/{groupId}/blocked-keywords/{keywordId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("keywordId", "}"), encodeURIComponent(String(a.keywordId))),
                                    schemaPath: "/v1/groups/{groupId}/blocked-keywords/{keywordId}",
                                    method: "PATCH",
                                    headers: g,
                                    query: f,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            keyword: a.keyword,
                                            isPrivate: a.isPrivate
                                        }
                                    }(a.request)
                                }, e)];
                            case 1:
                                return h = c.sent(), [2, new b.H(h, function(a) {
                                    return d(a)
                                })]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsKeywordIdPatch = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdBlockedKeywordsKeywordIdPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsPostRaw = function(a, e) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var f, g, h;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBlockedKeywordsPost.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdBlockedKeywordsPost.");
                                return f = {}, (g = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/groups/{groupId}/blocked-keywords".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/blocked-keywords",
                                    method: "POST",
                                    headers: g,
                                    query: f,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            keywords: a.keywords,
                                            isPrivate: a.isPrivate
                                        }
                                    }(a.request)
                                }, e)];
                            case 1:
                                return h = c.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        createdKeywords: (0, b.u)(a, "createdKeywords") ? a.createdKeywords.map(d) : void 0,
                                        hadModeratedKeywords: (0, b.u)(a, "hadModeratedKeywords") ? a.hadModeratedKeywords : void 0,
                                        hadDuplicateKeywords: (0, b.u)(a, "hadDuplicateKeywords") ? a.hadDuplicateKeywords : void 0
                                    }
                                })]
                        }
                    })
                })
            }, e.prototype.v1GroupsGroupIdBlockedKeywordsPost = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdBlockedKeywordsPostRaw(a, b)];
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
            function d() {
                return null !== a && a.apply(this, arguments) || this
            }(0, c._)(d, a), d.prototype.v1GroupsGroupIdEmotesGetRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdEmotesGet.");
                                return e = {}, f = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/emotes".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/emotes",
                                    method: "GET",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        emoteSets: (0, b.u)(a, "emoteSets") ? a.emoteSets.map(L) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdEmotesGet = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdEmotesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(b._),
        function(a) {
            function d() {
                return null !== a && a.apply(this, arguments) || this
            }(0, c._)(d, a), d.prototype.v1FeaturedContentEventDeleteRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1FeaturedContentEventDelete.");
                                if (null === a.eventId || void 0 === a.eventId) throw new b.w("eventId", "Required parameter requestParameters.eventId was null or undefined when calling v1FeaturedContentEventDelete.");
                                return e = {}, void 0 !== a.groupId && (e.groupId = a.groupId), void 0 !== a.eventId && (e.eventId = a.eventId), f = {}, [4, this.request({
                                    path: "/v1/featured-content/event",
                                    schemaPath: "/v1/featured-content/event",
                                    method: "DELETE",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, d.prototype.v1FeaturedContentEventDelete = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FeaturedContentEventDeleteRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, d.prototype.v1FeaturedContentEventGetRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1FeaturedContentEventGet.");
                                return e = {}, void 0 !== a.groupId && (e.groupId = a.groupId), f = {}, [4, this.request({
                                    path: "/v1/featured-content/event",
                                    schemaPath: "/v1/featured-content/event",
                                    method: "GET",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g, function(a) {
                                    return M(a)
                                })]
                        }
                    })
                })
            }, d.prototype.v1FeaturedContentEventGet = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FeaturedContentEventGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, d.prototype.v1FeaturedContentEventPostRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1FeaturedContentEventPost.");
                                if (null === a.eventId || void 0 === a.eventId) throw new b.w("eventId", "Required parameter requestParameters.eventId was null or undefined when calling v1FeaturedContentEventPost.");
                                return e = {}, void 0 !== a.groupId && (e.groupId = a.groupId), void 0 !== a.eventId && (e.eventId = a.eventId), f = {}, [4, this.request({
                                    path: "/v1/featured-content/event",
                                    schemaPath: "/v1/featured-content/event",
                                    method: "POST",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g, function(a) {
                                    return M(a)
                                })]
                        }
                    })
                })
            }, d.prototype.v1FeaturedContentEventPost = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1FeaturedContentEventPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(b._);
        var O = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsGroupIdFeaturesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, h;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdFeaturesGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/features".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/features",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return h = c.sent(), [2, new b.H(h, function(a) {
                                        return null == a ? a : {
                                            isLocked: (0, b.u)(a, "isLocked") ? a.isLocked : void 0,
                                            features: (0, b.u)(a, "features") ? a.features.map(g) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdFeaturesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdFeaturesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdFeaturesPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdFeaturesPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdFeaturesPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/features".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/features",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                Features: function(a) {
                                                    if (void 0 !== a) return null === a ? null : {
                                                        Payouts: a.payouts,
                                                        ContentUpload: a.contentUpload,
                                                        GroupOwnershipTransfer: a.groupOwnershipTransfer,
                                                        GameOwnershipTransfer: a.gameOwnershipTransfer
                                                    }
                                                }(a.features)
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            updated: a.Updated
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdFeaturesPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdFeaturesPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdFeaturesStatusGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdFeaturesStatusGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/features/status".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/features/status",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            hasFeaturesBlocked: (0, b.u)(a, "hasFeaturesBlocked") ? a.hasFeaturesBlocked : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdFeaturesStatusGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdFeaturesStatusGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            P = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsSearchGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.keyword || void 0 === a.keyword) throw new b.w("keyword", "Required parameter requestParameters.keyword was null or undefined when calling v1GroupsSearchGet.");
                                    return e = {}, void 0 !== a.keyword && (e.keyword = a.keyword), void 0 !== a.prioritizeExactMatch && (e.prioritizeExactMatch = a.prioritizeExactMatch), void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), f = {}, [4, this.request({
                                        path: "/v1/groups/search",
                                        schemaPath: "/v1/groups/search",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            keyword: (0, b.u)(a, "keyword") ? a.keyword : void 0,
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(A) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsSearchGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsSearchGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsSearchLookupGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupName || void 0 === a.groupName) throw new b.w("groupName", "Required parameter requestParameters.groupName was null or undefined when calling v1GroupsSearchLookupGet.");
                                    return e = {}, void 0 !== a.groupName && (e.groupName = a.groupName), f = {}, [4, this.request({
                                        path: "/v1/groups/search/lookup",
                                        schemaPath: "/v1/groups/search/lookup",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(N) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsSearchLookupGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsSearchLookupGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsSearchMetadataGetRaw = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var d, e, f;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/groups/search/metadata",
                                        schemaPath: "/v1/groups/search/metadata",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, a)];
                                case 1:
                                    return f = c.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            suggestedGroupKeywords: (0, b.u)(a, "SuggestedGroupKeywords") ? a.SuggestedGroupKeywords : void 0,
                                            showFriendsGroupsSort: (0, b.u)(a, "ShowFriendsGroupsSort") ? a.ShowFriendsGroupsSort : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsSearchMetadataGet = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1GroupsSearchMetadataGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            Q = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsConfigurationMetadataGetRaw = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var d, e, f;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/groups/configuration/metadata",
                                        schemaPath: "/v1/groups/configuration/metadata",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, a)];
                                case 1:
                                    return f = c.sent(), [2, new b.H(f, function(a) {
                                        var c, d, e, f;
                                        return null == a ? a : {
                                            groupConfiguration: (0, b.u)(a, "groupConfiguration") ? null == (c = a.groupConfiguration) ? c : {
                                                nameMaxLength: (0, b.u)(c, "nameMaxLength") ? c.nameMaxLength : void 0,
                                                descriptionMaxLength: (0, b.u)(c, "descriptionMaxLength") ? c.descriptionMaxLength : void 0,
                                                iconMaxFileSizeMb: (0, b.u)(c, "iconMaxFileSizeMb") ? c.iconMaxFileSizeMb : void 0,
                                                coverPhotoMaxFileSizeMb: (0, b.u)(c, "coverPhotoMaxFileSizeMb") ? c.coverPhotoMaxFileSizeMb : void 0,
                                                validCoverPhotoDimensions: (0, b.u)(c, "validCoverPhotoDimensions") ? c.validCoverPhotoDimensions : void 0,
                                                cost: (0, b.u)(c, "cost") ? c.cost : void 0,
                                                isUsingTwoStepWebviewComponent: (0, b.u)(c, "isUsingTwoStepWebviewComponent") ? c.isUsingTwoStepWebviewComponent : void 0
                                            } : void 0,
                                            recurringPayoutsConfiguration: (0, b.u)(a, "recurringPayoutsConfiguration") ? null == (d = a.recurringPayoutsConfiguration) ? d : {
                                                maxPayoutPartners: (0, b.u)(d, "maxPayoutPartners") ? d.maxPayoutPartners : void 0
                                            } : void 0,
                                            roleConfiguration: (0, b.u)(a, "roleConfiguration") ? null == (e = a.roleConfiguration) ? e : {
                                                nameMaxLength: (0, b.u)(e, "nameMaxLength") ? e.nameMaxLength : void 0,
                                                descriptionMaxLength: (0, b.u)(e, "descriptionMaxLength") ? e.descriptionMaxLength : void 0,
                                                limit: (0, b.u)(e, "limit") ? e.limit : void 0,
                                                cost: (0, b.u)(e, "cost") ? e.cost : void 0,
                                                minRank: (0, b.u)(e, "minRank") ? e.minRank : void 0,
                                                maxRank: (0, b.u)(e, "maxRank") ? e.maxRank : void 0
                                            } : void 0,
                                            groupNameChangeConfiguration: (0, b.u)(a, "groupNameChangeConfiguration") ? null == (f = a.groupNameChangeConfiguration) ? f : {
                                                cost: (0, b.u)(f, "cost") ? f.cost : void 0,
                                                cooldownInDays: (0, b.u)(f, "cooldownInDays") ? f.cooldownInDays : void 0,
                                                ownershipCooldownInDays: (0, b.u)(f, "ownershipCooldownInDays") ? f.ownershipCooldownInDays : void 0
                                            } : void 0,
                                            isPremiumPayoutsEnabled: (0, b.u)(a, "isPremiumPayoutsEnabled") ? a.isPremiumPayoutsEnabled : void 0,
                                            isDefaultEmblemPolicyEnabled: (0, b.u)(a, "isDefaultEmblemPolicyEnabled") ? a.isDefaultEmblemPolicyEnabled : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsConfigurationMetadataGet = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1GroupsConfigurationMetadataGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsCreatePostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g, h;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return e = {}, f = {}, g = (0, b.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.name && g.append("name", a.name), void 0 !== a.description && g.append("description", a.description), void 0 !== a.publicGroup && g.append("publicGroup", a.publicGroup), void 0 !== a.buildersClubMembersOnly && g.append("buildersClubMembersOnly", a.buildersClubMembersOnly), void 0 !== a.files && g.append("Files", a.files), [4, this.request({
                                        path: "/v1/groups/create",
                                        schemaPath: "/v1/groups/create",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: g
                                    }, d)];
                                case 1:
                                    return h = c.sent(), [2, new b.H(h, function(a) {
                                        var c;
                                        return null == a ? a : {
                                            id: (0, b.u)(a, "id") ? a.id : void 0,
                                            name: (0, b.u)(a, "name") ? a.name : void 0,
                                            description: (0, b.u)(a, "description") ? a.description : void 0,
                                            owner: (0, b.u)(a, "owner") ? null == (c = a.owner) ? c : {
                                                id: (0, b.u)(c, "id") ? c.id : void 0,
                                                type: (0, b.u)(c, "type") ? c.type : void 0,
                                                name: (0, b.u)(c, "name") ? c.name : void 0
                                            } : void 0,
                                            memberCount: (0, b.u)(a, "memberCount") ? a.memberCount : void 0,
                                            created: (0, b.u)(a, "created") ? new Date(a.created) : void 0,
                                            hasVerifiedBadge: (0, b.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsCreatePost = function() {
                    return (0, c.a)(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsCreatePostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdAuditLogGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdAuditLogGet.");
                                    return e = {}, void 0 !== a.actionType && (e.actionType = a.actionType), void 0 !== a.userId && (e.userId = a.userId), void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/audit-log".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/audit-log",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(l) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdAuditLogGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdAuditLogGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdConfigurationGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdConfigurationGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/configuration".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/configuration",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                                            emblemId: (0, b.u)(a, "emblemId") ? a.emblemId : void 0,
                                            coverPhotoId: (0, b.u)(a, "coverPhotoId") ? a.coverPhotoId : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdConfigurationGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdConfigurationGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdDescriptionPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdDescriptionPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdDescriptionPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/description".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/description",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                description: a.description
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            newDescription: (0, b.u)(a, "newDescription") ? a.newDescription : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdDescriptionPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdDescriptionPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return q(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdNameHistoryGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdNameHistoryGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/name-history".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/name-history",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(C) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdNameHistoryGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdNameHistoryGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdNamePatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdNamePatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdNamePatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/name".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/name",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            newName: (0, b.u)(a, "newName") ? a.newName : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdNamePatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdNamePatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdNotificationPreferencePatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdNotificationPreferencePatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdNotificationPreferencePatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/notification-preference".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/notification-preference",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                notificationsEnabled: a.notificationsEnabled,
                                                type: a.type
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdNotificationPreferencePatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdNotificationPreferencePatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdProductFeaturesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdProductFeaturesGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/product-features".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/product-features",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            forumsRichTextRead: (0, b.u)(a, "ForumsRichTextRead") ? a.ForumsRichTextRead : void 0,
                                            forumsRichTextWrite: (0, b.u)(a, "ForumsRichTextWrite") ? a.ForumsRichTextWrite : void 0,
                                            announcementsRichTextRead: (0, b.u)(a, "AnnouncementsRichTextRead") ? a.AnnouncementsRichTextRead : void 0,
                                            announcementsRichTextWrite: (0, b.u)(a, "AnnouncementsRichTextWrite") ? a.AnnouncementsRichTextWrite : void 0,
                                            forumsAgeCheck: (0, b.u)(a, "ForumsAgeCheck") ? a.ForumsAgeCheck : void 0,
                                            forumsRestrictedCategories: (0, b.u)(a, "ForumsRestrictedCategories") ? a.ForumsRestrictedCategories : void 0,
                                            creatorAnalytics: (0, b.u)(a, "CreatorAnalytics") ? a.CreatorAnalytics : void 0,
                                            realtimeMessaging: (0, b.u)(a, "RealtimeMessaging") ? a.RealtimeMessaging : void 0,
                                            announcementsUsingCommsPlat: (0, b.u)(a, "AnnouncementsUsingCommsPlat") ? a.AnnouncementsUsingCommsPlat : void 0,
                                            announcementPolls: (0, b.u)(a, "AnnouncementPolls") ? a.AnnouncementPolls : void 0,
                                            announcementAnalytics: (0, b.u)(a, "AnnouncementAnalytics") ? a.AnnouncementAnalytics : void 0,
                                            isOwnerRolesetDeprecated: (0, b.u)(a, "IsOwnerRolesetDeprecated") ? a.IsOwnerRolesetDeprecated : void 0,
                                            forumsAttachmentsCreate: (0, b.u)(a, "ForumsAttachmentsCreate") ? a.ForumsAttachmentsCreate : void 0,
                                            forumsAttachmentsView: (0, b.u)(a, "ForumsAttachmentsView") ? a.ForumsAttachmentsView : void 0,
                                            reactGroupAffiliates: (0, b.u)(a, "ReactGroupAffiliates") ? a.ReactGroupAffiliates : void 0,
                                            reactGroupAuditLog: (0, b.u)(a, "ReactGroupAuditLog") ? a.ReactGroupAuditLog : void 0,
                                            reactGroupSearch: (0, b.u)(a, "ReactGroupSearch") ? a.ReactGroupSearch : void 0,
                                            communityTiersDisclosureBanner: (0, b.u)(a, "CommunityTiersDisclosureBanner") ? a.CommunityTiersDisclosureBanner : void 0,
                                            isUnifiedUIEnabled: (0, b.u)(a, "IsUnifiedUIEnabled") ? a.IsUnifiedUIEnabled : void 0,
                                            forumConcealment: (0, b.u)(a, "ForumConcealment") ? a.ForumConcealment : void 0,
                                            forumPreventSimilar: (0, b.u)(a, "ForumPreventSimilar") ? a.ForumPreventSimilar : void 0,
                                            forumsSearch: (0, b.u)(a, "ForumsSearch") ? a.ForumsSearch : void 0,
                                            communityCompletionCarousel: (0, b.u)(a, "CommunityCompletionCarousel") ? a.CommunityCompletionCarousel : void 0,
                                            communityTiers: (0, b.u)(a, "CommunityTiers") ? a.CommunityTiers : void 0,
                                            hideRoleDescription: (0, b.u)(a, "HideRoleDescription") ? a.HideRoleDescription : void 0,
                                            isPrivateRolesEnabled: (0, b.u)(a, "IsPrivateRolesEnabled") ? a.IsPrivateRolesEnabled : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdProductFeaturesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdProductFeaturesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSettingsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdSettingsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/settings".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/settings",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            isApprovalRequired: (0, b.u)(a, "isApprovalRequired") ? a.isApprovalRequired : void 0,
                                            isBuildersClubRequired: (0, b.u)(a, "isBuildersClubRequired") ? a.isBuildersClubRequired : void 0,
                                            areEnemiesAllowed: (0, b.u)(a, "areEnemiesAllowed") ? a.areEnemiesAllowed : void 0,
                                            areGroupFundsVisible: (0, b.u)(a, "areGroupFundsVisible") ? a.areGroupFundsVisible : void 0,
                                            areGroupGamesVisible: (0, b.u)(a, "areGroupGamesVisible") ? a.areGroupGamesVisible : void 0,
                                            isGroupNameChangeEnabled: (0, b.u)(a, "isGroupNameChangeEnabled") ? a.isGroupNameChangeEnabled : void 0,
                                            verificationLevel: (0, b.u)(a, "verificationLevel") ? a.verificationLevel : void 0,
                                            accountTenureRequirement: (0, b.u)(a, "accountTenureRequirement") ? a.accountTenureRequirement : void 0,
                                            slowmode: (0, b.u)(a, "slowmode") ? a.slowmode : void 0,
                                            isMemberListVisibleToPublic: (0, b.u)(a, "isMemberListVisibleToPublic") ? a.isMemberListVisibleToPublic : void 0,
                                            isAutoAssignRoleDisabled: (0, b.u)(a, "isAutoAssignRoleDisabled") ? a.isAutoAssignRoleDisabled : void 0,
                                            hasLegacyAutoAssignRole: (0, b.u)(a, "hasLegacyAutoAssignRole") ? a.hasLegacyAutoAssignRole : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSettingsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdSettingsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSettingsPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdSettingsPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdSettingsPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/settings".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/settings",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                isApprovalRequired: a.isApprovalRequired,
                                                areEnemiesAllowed: a.areEnemiesAllowed,
                                                areGroupFundsVisible: a.areGroupFundsVisible,
                                                areGroupGamesVisible: a.areGroupGamesVisible,
                                                verificationLevel: a.verificationLevel,
                                                accountTenureRequirement: a.accountTenureRequirement,
                                                slowmode: a.slowmode,
                                                isMemberListVisibleToPublic: a.isMemberListVisibleToPublic
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSettingsPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdSettingsPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdStatusPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdStatusPatch.");
                                    if (null === a.statusRequest || void 0 === a.statusRequest) throw new b.w("statusRequest", "Required parameter requestParameters.statusRequest was null or undefined when calling v1GroupsGroupIdStatusPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/status".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/status",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                message: a.message
                                            }
                                        }(a.statusRequest)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return p(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdStatusPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdStatusPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsIconPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g, h;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsIconPatch.");
                                    return e = {}, void 0 !== a.groupId && (e.groupId = a.groupId), f = {}, g = (0, b.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.files && g.append("Files", a.files), [4, this.request({
                                        path: "/v1/groups/icon",
                                        schemaPath: "/v1/groups/icon",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: g
                                    }, d)];
                                case 1:
                                    return h = c.sent(), [2, new b.H(h)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsIconPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsIconPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsMetadataGetRaw = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var d, e, f;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/groups/metadata",
                                        schemaPath: "/v1/groups/metadata",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, a)];
                                case 1:
                                    return f = c.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            groupLimit: (0, b.u)(a, "groupLimit") ? a.groupLimit : void 0,
                                            currentGroupCount: (0, b.u)(a, "currentGroupCount") ? a.currentGroupCount : void 0,
                                            groupStatusMaxLength: (0, b.u)(a, "groupStatusMaxLength") ? a.groupStatusMaxLength : void 0,
                                            groupPostMaxLength: (0, b.u)(a, "groupPostMaxLength") ? a.groupPostMaxLength : void 0,
                                            isGroupWallNotificationsEnabled: (0, b.u)(a, "isGroupWallNotificationsEnabled") ? a.isGroupWallNotificationsEnabled : void 0,
                                            groupWallNotificationsSubscribeIntervalInMilliseconds: (0, b.u)(a, "groupWallNotificationsSubscribeIntervalInMilliseconds") ? a.groupWallNotificationsSubscribeIntervalInMilliseconds : void 0,
                                            areProfileGroupsHidden: (0, b.u)(a, "areProfileGroupsHidden") ? a.areProfileGroupsHidden : void 0,
                                            isGroupDetailsPolicyEnabled: (0, b.u)(a, "isGroupDetailsPolicyEnabled") ? a.isGroupDetailsPolicyEnabled : void 0,
                                            showPreviousGroupNames: (0, b.u)(a, "showPreviousGroupNames") ? a.showPreviousGroupNames : void 0,
                                            areGroupBansEnabled: (0, b.u)(a, "areGroupBansEnabled") ? a.areGroupBansEnabled : void 0,
                                            canEnableGroupNotifications: (0, b.u)(a, "canEnableGroupNotifications") ? a.canEnableGroupNotifications : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsMetadataGet = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1GroupsMetadataGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsPoliciesPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupPolicyRequest || void 0 === a.groupPolicyRequest) throw new b.w("groupPolicyRequest", "Required parameter requestParameters.groupPolicyRequest was null or undefined when calling v1GroupsPoliciesPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/policies",
                                        schemaPath: "/v1/groups/policies",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                groupIds: a.groupIds
                                            }
                                        }(a.groupPolicyRequest)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            groups: (0, b.u)(a, "groups") ? a.groups.map(x) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsPoliciesPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsPoliciesPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            R = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsGroupIdBansGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBansGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/bans".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/bans",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(m) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdBansGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansUserIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBansUserIdDelete.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdBansUserIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/bans/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/bans/{userId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansUserIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdBansUserIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansUserIdGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBansUserIdGet.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdBansUserIdGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/bans/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/bans/{userId}",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return m(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansUserIdGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdBansUserIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansUserIdPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdBansUserIdPost.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdBansUserIdPost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/bans/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/bans/{userId}",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return m(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdBansUserIdPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdBansUserIdPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdChangeOwnerPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdChangeOwnerPost.");
                                    if (null === a.changeOwnerRequest || void 0 === a.changeOwnerRequest) throw new b.w("changeOwnerRequest", "Required parameter requestParameters.changeOwnerRequest was null or undefined when calling v1GroupsGroupIdChangeOwnerPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/change-owner".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/change-owner",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                userId: a.userId
                                            }
                                        }(a.changeOwnerRequest)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdChangeOwnerPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdChangeOwnerPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdClaimOwnershipPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdClaimOwnershipPost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/claim-ownership".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/claim-ownership",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdClaimOwnershipPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdClaimOwnershipPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdDeactivatePostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdDeactivatePost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/deactivate".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/deactivate",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdDeactivatePost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdDeactivatePostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdDeactivationEligibilityGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdDeactivationEligibilityGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/deactivation-eligibility".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/deactivation-eligibility",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            isEligibleGroupFunds: (0, b.u)(a, "isEligibleGroupFunds") ? a.isEligibleGroupFunds : void 0,
                                            isEligibleExtendedServices: (0, b.u)(a, "isEligibleExtendedServices") ? a.isEligibleExtendedServices : void 0,
                                            isEligiblePaidAccessInLocalCurrency: (0, b.u)(a, "isEligiblePaidAccessInLocalCurrency") ? a.isEligiblePaidAccessInLocalCurrency : void 0,
                                            isEligibleCommerceProducts: (0, b.u)(a, "isEligibleCommerceProducts") ? a.isEligibleCommerceProducts : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdDeactivationEligibilityGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdDeactivationEligibilityGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdJoinRequestsDelete.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdJoinRequestsDelete.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/join-requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/join-requests",
                                        method: "DELETE",
                                        headers: f,
                                        query: e,
                                        body: B(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdJoinRequestsDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdJoinRequestsGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/join-requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/join-requests",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(r) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdJoinRequestsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdJoinRequestsPost.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdJoinRequestsPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/join-requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/join-requests",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: B(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdJoinRequestsPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsUsersUserIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdJoinRequestsUsersUserIdDelete.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdJoinRequestsUsersUserIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/join-requests/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/join-requests/users/{userId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsUsersUserIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdJoinRequestsUsersUserIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsUsersUserIdGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdJoinRequestsUsersUserIdGet.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdJoinRequestsUsersUserIdGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/join-requests/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/join-requests/users/{userId}",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsUsersUserIdGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdJoinRequestsUsersUserIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsUsersUserIdPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdJoinRequestsUsersUserIdPost.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdJoinRequestsUsersUserIdPost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/join-requests/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/join-requests/users/{userId}",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdJoinRequestsUsersUserIdPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdJoinRequestsUsersUserIdPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMembershipGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdMembershipGet.");
                                    if (null === a.includeNotificationPreferences || void 0 === a.includeNotificationPreferences) throw new b.w("includeNotificationPreferences", "Required parameter requestParameters.includeNotificationPreferences was null or undefined when calling v1GroupsGroupIdMembershipGet.");
                                    return e = {}, void 0 !== a.includeNotificationPreferences && (e.includeNotificationPreferences = a.includeNotificationPreferences), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/membership".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/membership",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                                            isPrimary: (0, b.u)(a, "isPrimary") ? a.isPrimary : void 0,
                                            isPendingJoin: (0, b.u)(a, "isPendingJoin") ? a.isPendingJoin : void 0,
                                            userRole: (0, b.u)(a, "userRole") ? k(a.userRole) : void 0,
                                            permissions: (0, b.u)(a, "permissions") ? u(a.permissions) : void 0,
                                            channelPermissions: (0, b.u)(a, "channelPermissions") ? a.channelPermissions.map(o) : void 0,
                                            areGroupGamesVisible: (0, b.u)(a, "areGroupGamesVisible") ? a.areGroupGamesVisible : void 0,
                                            areGroupFundsVisible: (0, b.u)(a, "areGroupFundsVisible") ? a.areGroupFundsVisible : void 0,
                                            areEnemiesAllowed: (0, b.u)(a, "areEnemiesAllowed") ? a.areEnemiesAllowed : void 0,
                                            canConfigure: (0, b.u)(a, "canConfigure") ? a.canConfigure : void 0,
                                            isNotificationsEnabled: (0, b.u)(a, "isNotificationsEnabled") ? a.isNotificationsEnabled : void 0,
                                            notificationPreferences: (0, b.u)(a, "notificationPreferences") ? a.notificationPreferences.map(s) : void 0,
                                            isBannedFromGroup: (0, b.u)(a, "isBannedFromGroup") ? a.isBannedFromGroup : void 0,
                                            canViewMemberList: (0, b.u)(a, "canViewMemberList") ? a.canViewMemberList : void 0,
                                            isOwner: (0, b.u)(a, "isOwner") ? a.isOwner : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMembershipGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdMembershipGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesGet.");
                                    return e = {}, void 0 !== a.includePrivate && (e.includePrivate = a.includePrivate), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/roles",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                                            roles: (0, b.u)(a, "roles") ? a.roles.map(i) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleIdUsersUserIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesRoleIdUsersUserIdDelete.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1GroupsGroupIdRolesRoleIdUsersUserIdDelete.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdRolesRoleIdUsersUserIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/{roleId}/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/{roleId}/users/{userId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleIdUsersUserIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesRoleIdUsersUserIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleIdUsersUserIdPutRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesRoleIdUsersUserIdPut.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1GroupsGroupIdRolesRoleIdUsersUserIdPut.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdRolesRoleIdUsersUserIdPut.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/{roleId}/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/{roleId}/users/{userId}",
                                        method: "PUT",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleIdUsersUserIdPut = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesRoleIdUsersUserIdPutRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleSetIdUsersGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdUsersGet.");
                                    if (null === a.roleSetId || void 0 === a.roleSetId) throw new b.w("roleSetId", "Required parameter requestParameters.roleSetId was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdUsersGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/{roleSetId}/users".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleSetId", "}"), encodeURIComponent(String(a.roleSetId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/{roleSetId}/users",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(j) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleSetIdUsersGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesRoleSetIdUsersGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdUsersGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/users".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/users",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(k) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdUsersGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdUsersPost.");
                                    if (null === a.joinGroupModel || void 0 === a.joinGroupModel) throw new b.w("joinGroupModel", "Required parameter requestParameters.joinGroupModel was null or undefined when calling v1GroupsGroupIdUsersPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (f["Roblox-Place-Id"] = String(a.robloxPlaceId)), void 0 !== a.robloxGameId && null !== a.robloxGameId && (f["Roblox-Game-Id"] = String(a.robloxGameId)), void 0 !== a.robloxSessionId && null !== a.robloxSessionId && (f["Roblox-Session-Id"] = String(a.robloxSessionId)), [4, this.request({
                                        path: "/v1/groups/{groupId}/users".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/users",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                sessionId: a.sessionId,
                                                redemptionToken: a.redemptionToken,
                                                captchaId: a.captchaId,
                                                captchaToken: a.captchaToken,
                                                captchaProvider: a.captchaProvider,
                                                challengeId: a.challengeId
                                            }
                                        }(a.joinGroupModel)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdUsersPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersUserIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdUsersUserIdDelete.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdUsersUserIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/users/{userId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersUserIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdUsersUserIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersUserIdPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdUsersUserIdPatch.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdUsersUserIdPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdUsersUserIdPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/users/{userId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/users/{userId}",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                roleId: a.roleId
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersUserIdPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdUsersUserIdPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1UserGroupsPendingGetRaw = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var d, e, f;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/user/groups/pending",
                                        schemaPath: "/v1/user/groups/pending",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, a)];
                                case 1:
                                    return f = c.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(q) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1UserGroupsPendingGet = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1UserGroupsPendingGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, d.prototype.v1UsersUserIdFriendsGroupsRolesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdFriendsGroupsRolesGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/users/{userId}/friends/groups/roles".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/friends/groups/roles",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(J) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1UsersUserIdFriendsGroupsRolesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdFriendsGroupsRolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1UsersUserIdGroupsRolesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdGroupsRolesGet.");
                                    return e = {}, void 0 !== a.includeLocked && (e.includeLocked = a.includeLocked), void 0 !== a.includeNotificationPreferences && (e.includeNotificationPreferences = a.includeNotificationPreferences), void 0 !== a.discoveryType && (e.discoveryType = a.discoveryType), f = {}, [4, this.request({
                                        path: "/v1/users/{userId}/groups/roles".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/groups/roles",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(t) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1UsersUserIdGroupsRolesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdGroupsRolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            S = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsGroupIdMigrationBreakingChangesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, g, h;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdMigrationBreakingChangesGet.");
                                    return e = {}, g = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/migration/breaking-changes".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/migration/breaking-changes",
                                        method: "GET",
                                        headers: g,
                                        query: e
                                    }, d)];
                                case 1:
                                    return h = c.sent(), [2, new b.H(h, function(a) {
                                        return null == a ? a : {
                                            breakingChanges: (0, b.u)(a, "breakingChanges") ? a.breakingChanges.map(f) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMigrationBreakingChangesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdMigrationBreakingChangesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMigrationGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdMigrationGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/migration".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/migration",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            status: (0, b.u)(a, "status") ? a.status : void 0,
                                            source: (0, b.u)(a, "source") ? a.source : void 0,
                                            migrationTime: (0, b.u)(a, "migrationTime") ? new Date(a.migrationTime) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMigrationGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdMigrationGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMigrationMigratePostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdMigrationMigratePost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/migration/migrate".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/migration/migrate",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.V(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdMigrationMigratePost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdMigrationMigratePostRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, d
            }(b._),
            T = (function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }(0, c._)(d, a), d.prototype.v1GroupsGroupIdRolesGuestPermissionsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesGuestPermissionsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/guest/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/guest/permissions",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return w(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesGuestPermissionsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesGuestPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesPermissionsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesPermissionsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/permissions",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(w) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesPermissionsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleSetIdPermissionsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdPermissionsGet.");
                                    if (null === a.roleSetId || void 0 === a.roleSetId) throw new b.w("roleSetId", "Required parameter requestParameters.roleSetId was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdPermissionsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/{roleSetId}/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleSetId", "}"), encodeURIComponent(String(a.roleSetId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/{roleSetId}/permissions",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return w(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleSetIdPermissionsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesRoleSetIdPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleSetIdPermissionsPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdPermissionsPatch.");
                                    if (null === a.roleSetId || void 0 === a.roleSetId) throw new b.w("roleSetId", "Required parameter requestParameters.roleSetId was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdPermissionsPatch.");
                                    if (null === a.updatePermissionsRequest || void 0 === a.updatePermissionsRequest) throw new b.w("updatePermissionsRequest", "Required parameter requestParameters.updatePermissionsRequest was null or undefined when calling v1GroupsGroupIdRolesRoleSetIdPermissionsPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/roles/{roleSetId}/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleSetId", "}"), encodeURIComponent(String(a.roleSetId))),
                                        schemaPath: "/v1/groups/{groupId}/roles/{roleSetId}/permissions",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                permissions: function(a) {
                                                    if (void 0 !== a) return null === a ? null : {
                                                        DeleteFromWall: a.deleteFromWall,
                                                        PostToWall: a.postToWall,
                                                        InviteMembers: a.inviteMembers,
                                                        PostToStatus: a.postToStatus,
                                                        RemoveMembers: a.removeMembers,
                                                        BanMembers: a.banMembers,
                                                        ViewStatus: a.viewStatus,
                                                        ViewWall: a.viewWall,
                                                        ChangeRank: a.changeRank,
                                                        AdvertiseGroup: a.advertiseGroup,
                                                        ManageRelationships: a.manageRelationships,
                                                        AddGroupPlaces: a.addGroupPlaces,
                                                        ViewAuditLogs: a.viewAuditLogs,
                                                        CreateItems: a.createItems,
                                                        ManageItems: a.manageItems,
                                                        SpendGroupFunds: a.spendGroupFunds,
                                                        ManageClan: a.manageClan,
                                                        ManageGroupGames: a.manageGroupGames,
                                                        UseCloudAuthentication: a.useCloudAuthentication,
                                                        AdministerCloudAuthentication: a.administerCloudAuthentication,
                                                        ViewAnalytics: a.viewAnalytics,
                                                        ViewForums: a.viewForums,
                                                        ManageCategories: a.manageCategories,
                                                        CreatePosts: a.createPosts,
                                                        RemovePosts: a.removePosts,
                                                        LockPosts: a.lockPosts,
                                                        PinPosts: a.pinPosts,
                                                        CreateComments: a.createComments,
                                                        RemoveComments: a.removeComments,
                                                        ManageKeywordBlockList: a.manageKeywordBlockList,
                                                        ViewKeywordBlockList: a.viewKeywordBlockList,
                                                        BypassSlowmode: a.bypassSlowmode,
                                                        ViewCommunityAnalytics: a.viewCommunityAnalytics
                                                    }
                                                }(a.permissions)
                                            }
                                        }(a.updatePermissionsRequest)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesRoleSetIdPermissionsPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesRoleSetIdPermissionsPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersUserIdPermissionsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdUsersUserIdPermissionsGet.");
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdUsersUserIdPermissionsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/users/{userId}/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/groups/{groupId}/users/{userId}/permissions",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return w(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdUsersUserIdPermissionsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdUsersUserIdPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(b._), function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }(0, c._)(d, a), d.prototype.v1UserGroupsPrimaryDeleteRaw = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var d, e, f;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/user/groups/primary",
                                        schemaPath: "/v1/user/groups/primary",
                                        method: "DELETE",
                                        headers: e,
                                        query: d
                                    }, a)];
                                case 1:
                                    return f = c.sent(), [2, new b.H(f)]
                            }
                        })
                    })
                }, d.prototype.v1UserGroupsPrimaryDelete = function(a) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1UserGroupsPrimaryDeleteRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, d.prototype.v1UserGroupsPrimaryPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UserGroupsPrimaryPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/user/groups/primary",
                                        schemaPath: "/v1/user/groups/primary",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                groupId: a.groupId
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1UserGroupsPrimaryPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UserGroupsPrimaryPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1UsersUserIdGroupsPrimaryRoleGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdGroupsPrimaryRoleGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/users/{userId}/groups/primary/role".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/groups/primary/role",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return t(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1UsersUserIdGroupsPrimaryRoleGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdGroupsPrimaryRoleGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(b._), function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }(0, c._)(d, a), d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeGet.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeGet.");
                                    if (null === a.startRowIndex || void 0 === a.startRowIndex) throw new b.w("startRowIndex", "Required parameter requestParameters.startRowIndex was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeGet.");
                                    if (null === a.maxRows || void 0 === a.maxRows) throw new b.w("maxRows", "Required parameter requestParameters.maxRows was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeGet.");
                                    return e = {}, void 0 !== a.startRowIndex && (e.StartRowIndex = a.startRowIndex), void 0 !== a.maxRows && (e.MaxRows = a.maxRows), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return y(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdDelete.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdDelete.");
                                    if (null === a.relatedGroupId || void 0 === a.relatedGroupId) throw new b.w("relatedGroupId", "Required parameter requestParameters.relatedGroupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/{relatedGroupId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))).replace("{".concat("relatedGroupId", "}"), encodeURIComponent(String(a.relatedGroupId))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/{relatedGroupId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdPost.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdPost.");
                                    if (null === a.relatedGroupId || void 0 === a.relatedGroupId) throw new b.w("relatedGroupId", "Required parameter requestParameters.relatedGroupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdPost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/{relatedGroupId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))).replace("{".concat("relatedGroupId", "}"), encodeURIComponent(String(a.relatedGroupId))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/{relatedGroupId}",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRelatedGroupIdPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsDelete.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsDelete.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsDelete.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests",
                                        method: "DELETE",
                                        headers: f,
                                        query: e,
                                        body: H(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet.");
                                    if (null === a.startRowIndex || void 0 === a.startRowIndex) throw new b.w("startRowIndex", "Required parameter requestParameters.startRowIndex was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet.");
                                    if (null === a.maxRows || void 0 === a.maxRows) throw new b.w("maxRows", "Required parameter requestParameters.maxRows was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet.");
                                    return e = {}, void 0 !== a.startRowIndex && (e.StartRowIndex = a.startRowIndex), void 0 !== a.maxRows && (e.MaxRows = a.maxRows), f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return y(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsPost.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsPost.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: H(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdDelete.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdDelete.");
                                    if (null === a.relatedGroupId || void 0 === a.relatedGroupId) throw new b.w("relatedGroupId", "Required parameter requestParameters.relatedGroupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests/{relatedGroupId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))).replace("{".concat("relatedGroupId", "}"), encodeURIComponent(String(a.relatedGroupId))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests/{relatedGroupId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdPost.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdPost.");
                                    if (null === a.relatedGroupId || void 0 === a.relatedGroupId) throw new b.w("relatedGroupId", "Required parameter requestParameters.relatedGroupId was null or undefined when calling v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdPost.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests/{relatedGroupId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))).replace("{".concat("relatedGroupId", "}"), encodeURIComponent(String(a.relatedGroupId))),
                                        schemaPath: "/v1/groups/{groupId}/relationships/{groupRelationshipType}/requests/{relatedGroupId}",
                                        method: "POST",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsRelatedGroupIdPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(b._), function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsGroupIdPayoutRestrictionGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdPayoutRestrictionGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/payout-restriction".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/payout-restriction",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            canUseRecurringPayout: (0, b.u)(a, "canUseRecurringPayout") ? a.canUseRecurringPayout : void 0,
                                            canUseOneTimePayout: (0, b.u)(a, "canUseOneTimePayout") ? a.canUseOneTimePayout : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutRestrictionGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdPayoutRestrictionGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdPayoutsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/payouts".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/payouts",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(v) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdPayoutsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutsPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdPayoutsPost.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdPayoutsPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/payouts".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/payouts",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: G(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            status: (0, b.u)(a, "status") ? a.status : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutsPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdPayoutsPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutsRecurringPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdPayoutsRecurringPost.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdPayoutsRecurringPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/payouts/recurring".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/payouts/recurring",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: G(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdPayoutsRecurringPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdPayoutsRecurringPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._)),
            U = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsGroupIdRolesetsCreatePostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesetsCreatePost.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdRolesetsCreatePost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/rolesets/create".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/rolesets/create",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name,
                                                description: a.description,
                                                rank: a.rank,
                                                usingGroupFunds: a.usingGroupFunds,
                                                isPrivate: a.isPrivate
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesetsCreatePost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesetsCreatePostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesetsRolesetIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesetsRolesetIdDelete.");
                                    if (null === a.rolesetId || void 0 === a.rolesetId) throw new b.w("rolesetId", "Required parameter requestParameters.rolesetId was null or undefined when calling v1GroupsGroupIdRolesetsRolesetIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/rolesets/{rolesetId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("rolesetId", "}"), encodeURIComponent(String(a.rolesetId))),
                                        schemaPath: "/v1/groups/{groupId}/rolesets/{rolesetId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesetsRolesetIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesetsRolesetIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesetsRolesetIdPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdRolesetsRolesetIdPatch.");
                                    if (null === a.rolesetId || void 0 === a.rolesetId) throw new b.w("rolesetId", "Required parameter requestParameters.rolesetId was null or undefined when calling v1GroupsGroupIdRolesetsRolesetIdPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdRolesetsRolesetIdPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/rolesets/{rolesetId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("rolesetId", "}"), encodeURIComponent(String(a.rolesetId))),
                                        schemaPath: "/v1/groups/{groupId}/rolesets/{rolesetId}",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name,
                                                description: a.description,
                                                rank: a.rank,
                                                color: a.color,
                                                isPrivate: a.isPrivate
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdRolesetsRolesetIdPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdRolesetsRolesetIdPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            V = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1RolesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.ids || void 0 === a.ids) throw new b.w("ids", "Required parameter requestParameters.ids was null or undefined when calling v1RolesGet.");
                                    return e = {}, a.ids && (e.ids = a.ids.join(b.G.csv)), void 0 !== a.includePrivate && (e.includePrivate = a.includePrivate), f = {}, [4, this.request({
                                        path: "/v1/roles",
                                        schemaPath: "/v1/roles",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(z) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1RolesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1RolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            W = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v1GroupsGroupIdSocialLinksGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdSocialLinksGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/social-links".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/social-links",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(h) : void 0,
                                            socialLinksVerificationStatus: (0, b.u)(a, "socialLinksVerificationStatus") ? a.socialLinksVerificationStatus : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdSocialLinksGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksPostRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdSocialLinksPost.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdSocialLinksPost.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/social-links".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/social-links",
                                        method: "POST",
                                        headers: f,
                                        query: e,
                                        body: I(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return h(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksPost = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdSocialLinksPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksSocialLinkIdDeleteRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdSocialLinksSocialLinkIdDelete.");
                                    if (null === a.socialLinkId || void 0 === a.socialLinkId) throw new b.w("socialLinkId", "Required parameter requestParameters.socialLinkId was null or undefined when calling v1GroupsGroupIdSocialLinksSocialLinkIdDelete.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v1/groups/{groupId}/social-links/{socialLinkId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("socialLinkId", "}"), encodeURIComponent(String(a.socialLinkId))),
                                        schemaPath: "/v1/groups/{groupId}/social-links/{socialLinkId}",
                                        method: "DELETE",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksSocialLinkIdDelete = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdSocialLinksSocialLinkIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksSocialLinkIdPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdSocialLinksSocialLinkIdPatch.");
                                    if (null === a.socialLinkId || void 0 === a.socialLinkId) throw new b.w("socialLinkId", "Required parameter requestParameters.socialLinkId was null or undefined when calling v1GroupsGroupIdSocialLinksSocialLinkIdPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdSocialLinksSocialLinkIdPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/groups/{groupId}/social-links/{socialLinkId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("socialLinkId", "}"), encodeURIComponent(String(a.socialLinkId))),
                                        schemaPath: "/v1/groups/{groupId}/social-links/{socialLinkId}",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: I(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v1GroupsGroupIdSocialLinksSocialLinkIdPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsGroupIdSocialLinksSocialLinkIdPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._);
        (function(a) {
            function d() {
                return null !== a && a.apply(this, arguments) || this
            }(0, c._)(d, a), d.prototype.v1GroupsGroupIdWallPostsGetRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdWallPostsGet.");
                                return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/wall/posts".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/wall/posts",
                                    method: "GET",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, b.u)(a, "data") ? a.data.map(D) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallPostsGet = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdWallPostsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallPostsPostRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdWallPostsPost.");
                                if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GroupsGroupIdWallPostsPost.");
                                return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/groups/{groupId}/wall/posts".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/wall/posts",
                                    method: "POST",
                                    headers: f,
                                    query: e,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            body: a.body,
                                            captchaId: a.captchaId,
                                            captchaToken: a.captchaToken,
                                            captchaProvider: a.captchaProvider,
                                            challengeId: a.challengeId
                                        }
                                    }(a.request)
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g, function(a) {
                                    return D(a)
                                })]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallPostsPost = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdWallPostsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallPostsPostIdDeleteRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdWallPostsPostIdDelete.");
                                if (null === a.postId || void 0 === a.postId) throw new b.w("postId", "Required parameter requestParameters.postId was null or undefined when calling v1GroupsGroupIdWallPostsPostIdDelete.");
                                return e = {}, f = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/wall/posts/{postId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("postId", "}"), encodeURIComponent(String(a.postId))),
                                    schemaPath: "/v1/groups/{groupId}/wall/posts/{postId}",
                                    method: "DELETE",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallPostsPostIdDelete = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdWallPostsPostIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallSubscribePostRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdWallSubscribePost.");
                                return e = {}, f = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/wall/subscribe".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/wall/subscribe",
                                    method: "POST",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallSubscribePost = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdWallSubscribePostRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallUsersUserIdPostsDeleteRaw = function(a, d) {
                return (0, c.a)(this, void 0, void 0, function() {
                    var e, f, g;
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1GroupsGroupIdWallUsersUserIdPostsDelete.");
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1GroupsGroupIdWallUsersUserIdPostsDelete.");
                                return e = {}, f = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/wall/users/{userId}/posts".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v1/groups/{groupId}/wall/users/{userId}/posts",
                                    method: "DELETE",
                                    headers: f,
                                    query: e
                                }, d)];
                            case 1:
                                return g = c.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, d.prototype.v1GroupsGroupIdWallUsersUserIdPostsDelete = function(a, b) {
                return (0, c.a)(this, void 0, void 0, function() {
                    return (0, c.b)(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupsGroupIdWallUsersUserIdPostsDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        })(b._), a.s(["C", 0, {
            Payouts: "Payouts",
            ContentUpload: "ContentUpload",
            GroupOwnershipTransfer: "GroupOwnershipTransfer",
            GameOwnershipTransfer: "GameOwnershipTransfer"
        }, "F", 0, {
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
            NUMBER_14: 14,
            NUMBER_15: 15,
            NUMBER_16: 16
        }, "G", 0, {
            NUMBER_1: 1,
            NUMBER_2: 2
        }, "H", 0, T, "M", 0, {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3,
            NUMBER_4: 4,
            NUMBER_5: 5,
            NUMBER_6: 6,
            NUMBER_7: 7,
            NUMBER_8: 8
        }, "N", 0, {
            NUMBER_1: 1,
            NUMBER_2: 2
        }, "O", 0, P, "P", 0, W, "W", 0, {
            NUMBER_0: 0,
            NUMBER_1: 1
        }, "X", 0, {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2,
            NUMBER_3: 3,
            NUMBER_4: 4,
            NUMBER_5: 5,
            NUMBER_6: 6,
            NUMBER_7: 7,
            NUMBER_8: 8
        }, "Y", 0, {
            DeletePost: "DeletePost",
            RemoveMember: "RemoveMember",
            AcceptJoinRequest: "AcceptJoinRequest",
            DeclineJoinRequest: "DeclineJoinRequest",
            PostStatus: "PostStatus",
            ChangeRank: "ChangeRank",
            BuyAd: "BuyAd",
            SendAllyRequest: "SendAllyRequest",
            CreateEnemy: "CreateEnemy",
            AcceptAllyRequest: "AcceptAllyRequest",
            DeclineAllyRequest: "DeclineAllyRequest",
            DeleteAlly: "DeleteAlly",
            DeleteEnemy: "DeleteEnemy",
            AddGroupPlace: "AddGroupPlace",
            RemoveGroupPlace: "RemoveGroupPlace",
            CreateItems: "CreateItems",
            ConfigureItems: "ConfigureItems",
            SpendGroupFunds: "SpendGroupFunds",
            ChangeOwner: "ChangeOwner",
            Delete: "Delete",
            AdjustCurrencyAmounts: "AdjustCurrencyAmounts",
            Abandon: "Abandon",
            Claim: "Claim",
            Rename: "Rename",
            ChangeDescription: "ChangeDescription",
            InviteToClan: "InviteToClan",
            KickFromClan: "KickFromClan",
            CancelClanInvite: "CancelClanInvite",
            BuyClan: "BuyClan",
            CreateGroupAsset: "CreateGroupAsset",
            UpdateGroupAsset: "UpdateGroupAsset",
            ConfigureGroupAsset: "ConfigureGroupAsset",
            RevertGroupAsset: "RevertGroupAsset",
            CreateGroupDeveloperProduct: "CreateGroupDeveloperProduct",
            ConfigureGroupGame: "ConfigureGroupGame",
            CreateGroupDeveloperSubscriptionProduct: "CreateGroupDeveloperSubscriptionProduct",
            Lock: "Lock",
            Unlock: "Unlock",
            CreateGamePass: "CreateGamePass",
            CreateBadge: "CreateBadge",
            ConfigureBadge: "ConfigureBadge",
            SavePlace: "SavePlace",
            PublishPlace: "PublishPlace",
            UpdateRolesetRank: "UpdateRolesetRank",
            UpdateRolesetData: "UpdateRolesetData",
            BanMember: "BanMember",
            UnbanMember: "UnbanMember",
            CreateForumCategory: "CreateForumCategory",
            UpdateForumCategory: "UpdateForumCategory",
            ArchiveForumCategory: "ArchiveForumCategory",
            DeleteForumCategory: "DeleteForumCategory",
            DeleteForumPost: "DeleteForumPost",
            DeleteForumComment: "DeleteForumComment",
            PinForumPost: "PinForumPost",
            UnpinForumPost: "UnpinForumPost",
            LockForumPost: "LockForumPost",
            UnlockForumPost: "UnlockForumPost",
            CreateRoleset: "CreateRoleset",
            DeleteRoleset: "DeleteRoleset",
            CreateCommerceProduct: "CreateCommerceProduct",
            SetCommerceProductActive: "SetCommerceProductActive",
            ArchiveCommerceProduct: "ArchiveCommerceProduct",
            AcceptCommerceProductBundlingFee: "AcceptCommerceProductBundlingFee",
            SetCommerceProductInactive: "SetCommerceProductInactive",
            ConnectMerchant: "ConnectMerchant",
            DisconnectMerchant: "DisconnectMerchant",
            JoinGroup: "JoinGroup",
            LeaveGroup: "LeaveGroup",
            UpdateGroupIcon: "UpdateGroupIcon",
            UpdateGroupCoverPhoto: "UpdateGroupCoverPhoto",
            AssignRole: "AssignRole",
            UnassignRole: "UnassignRole",
            PublishAnnouncement: "PublishAnnouncement",
            DeleteAnnouncement: "DeleteAnnouncement",
            UpdateRoleSetPermissions: "UpdateRoleSetPermissions",
            UpdateRoleSetPosition: "UpdateRoleSetPosition"
        }, "a", 0, R, "b", 0, {
            NUMBER_10: 10,
            NUMBER_25: 25,
            NUMBER_50: 50,
            NUMBER_100: 100
        }, "e", 0, O, "h", 0, {
            NUMBER_10: 10,
            NUMBER_25: 25,
            NUMBER_50: 50,
            NUMBER_100: 100
        }, "k", 0, Q, "q", 0, S, "s", 0, {
            On: "On",
            Blocked: "Blocked"
        }, "t", 0, V, "z", 0, U])
    }, 453392, a => {
        var b = a.i(415858),
            c = a.i(518222);

        function d(a, c) {
            return null == a ? a : {
                id: (0, b.u)(a, "id") ? a.id : void 0,
                name: (0, b.u)(a, "name") ? a.name : void 0,
                description: (0, b.u)(a, "description") ? a.description : void 0,
                rank: (0, b.u)(a, "rank") ? a.rank : void 0,
                memberCount: (0, b.u)(a, "memberCount") ? a.memberCount : void 0,
                isBase: (0, b.u)(a, "isBase") ? a.isBase : void 0,
                color: (0, b.u)(a, "color") ? a.color : void 0,
                isPrivate: (0, b.u)(a, "isPrivate") ? a.isPrivate : void 0
            }
        }

        function e(a, c) {
            return null == a ? a : {
                groupRole: (0, b.u)(a, "groupRole") ? d(a.groupRole) : void 0,
                isAssignedAtAnyGroupUniverse: (0, b.u)(a, "isAssignedAtAnyGroupUniverse") ? a.isAssignedAtAnyGroupUniverse : void 0,
                universeRole: (0, b.u)(a, "universeRole") ? d(a.universeRole) : void 0
            }
        }

        function f(a, c) {
            return null == a ? a : {
                buildersClubMembershipType: (0, b.u)(a, "buildersClubMembershipType") ? a.buildersClubMembershipType : void 0,
                hasVerifiedBadge: (0, b.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0,
                userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                username: (0, b.u)(a, "username") ? a.username : void 0,
                displayName: (0, b.u)(a, "displayName") ? a.displayName : void 0
            }
        }

        function g(a) {
            var c;
            return null == (c = a) ? c : {
                key: (0, b.u)(c, "key") ? c.key : void 0,
                satisfied: (0, b.u)(c, "satisfied") ? c.satisfied : void 0
            }
        }

        function h(a) {
            var c, d, e;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                owner: (0, b.u)(c, "owner") ? f(c.owner) : void 0,
                shout: (0, b.u)(c, "shout") ? null == (d = c.shout) ? d : {
                    body: (0, b.u)(d, "body") ? d.body : void 0,
                    poster: (0, b.u)(d, "poster") ? f(d.poster) : void 0,
                    created: (0, b.u)(d, "created") ? new Date(d.created) : void 0,
                    updated: (0, b.u)(d, "updated") ? new Date(d.updated) : void 0
                } : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                isBuildersClubOnly: (0, b.u)(c, "isBuildersClubOnly") ? c.isBuildersClubOnly : void 0,
                publicEntryAllowed: (0, b.u)(c, "publicEntryAllowed") ? c.publicEntryAllowed : void 0,
                isLocked: (0, b.u)(c, "isLocked") ? c.isLocked : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
                hasSocialModules: (0, b.u)(c, "hasSocialModules") ? c.hasSocialModules : void 0,
                communityTier: (0, b.u)(c, "communityTier") ? null == (e = c.communityTier) ? e : {
                    groupId: (0, b.u)(e, "groupId") ? e.groupId : void 0,
                    currentTier: (0, b.u)(e, "currentTier") ? e.currentTier : void 0,
                    previousTier: (0, b.u)(e, "previousTier") ? e.previousTier : void 0,
                    tierUpdatedTime: (0, b.u)(e, "tierUpdatedTime") ? new Date(e.tierUpdatedTime) : void 0,
                    lastEvaluatedTime: (0, b.u)(e, "lastEvaluatedTime") ? new Date(e.lastEvaluatedTime) : void 0,
                    requirements: (0, b.u)(e, "requirements") ? e.requirements.map(g) : void 0
                } : void 0
            }
        }

        function i(a) {
            var c;
            return null == (c = a) ? c : {
                type: (0, b.u)(c, "type") ? c.type : void 0,
                enabled: (0, b.u)(c, "enabled") ? c.enabled : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0
            }
        }

        function j(a) {
            var c, d, e;
            return null == (c = a) ? c : {
                group: (0, b.u)(c, "group") ? null == (d = c.group) ? d : {
                    id: (0, b.u)(d, "id") ? d.id : void 0,
                    name: (0, b.u)(d, "name") ? d.name : void 0,
                    memberCount: (0, b.u)(d, "memberCount") ? d.memberCount : void 0,
                    hasVerifiedBadge: (0, b.u)(d, "hasVerifiedBadge") ? d.hasVerifiedBadge : void 0
                } : void 0,
                role: (0, b.u)(c, "role") ? null == (e = c.role) ? e : {
                    id: (0, b.u)(e, "id") ? e.id : void 0,
                    name: (0, b.u)(e, "name") ? e.name : void 0,
                    rank: (0, b.u)(e, "rank") ? e.rank : void 0
                } : void 0,
                isNotificationsEnabled: (0, b.u)(c, "isNotificationsEnabled") ? c.isNotificationsEnabled : void 0,
                notificationPreferences: (0, b.u)(c, "notificationPreferences") ? c.notificationPreferences.map(i) : void 0
            }
        }

        function k(a) {
            if (void 0 !== a) return null === a ? null : {
                permissions: a.permissions
            }
        }

        function l(a) {
            var c;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0,
                color: (0, b.u)(c, "color") ? c.color : void 0,
                isPrivate: (0, b.u)(c, "isPrivate") ? c.isPrivate : void 0
            }
        }

        function m(a) {
            var c;
            return null == (c = a) ? c : {
                user: (0, b.u)(c, "user") ? f(c.user) : void 0,
                roles: (0, b.u)(c, "roles") ? c.roles.map(l) : void 0
            }
        }

        function n(a) {
            var c, d, e;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                creator: (0, b.u)(c, "creator") ? null == (d = c.creator) ? d : {
                    id: (0, b.u)(d, "id") ? d.id : void 0,
                    type: (0, b.u)(d, "type") ? d.type : void 0,
                    name: (0, b.u)(d, "name") ? d.name : void 0
                } : void 0,
                rootPlace: (0, b.u)(c, "rootPlace") ? null == (e = c.rootPlace) ? e : {
                    id: (0, b.u)(e, "id") ? e.id : void 0,
                    type: (0, b.u)(e, "type") ? e.type : void 0,
                    name: (0, b.u)(e, "name") ? e.name : void 0
                } : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0,
                updated: (0, b.u)(c, "updated") ? new Date(c.updated) : void 0,
                placeVisits: (0, b.u)(c, "placeVisits") ? c.placeVisits : void 0
            }
        }

        function o(a, c) {
            var d;
            return null == a ? a : {
                groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                relationshipType: (0, b.u)(a, "relationshipType") ? a.relationshipType : void 0,
                groupResponses: (0, b.u)(a, "groupResponses") ? null == (d = a.groupResponses) ? d : {
                    previousPageCursor: (0, b.u)(d, "previousPageCursor") ? d.previousPageCursor : void 0,
                    nextPageCursor: (0, b.u)(d, "nextPageCursor") ? d.nextPageCursor : void 0,
                    data: (0, b.u)(d, "data") ? d.data.map(h) : void 0
                } : void 0
            }
        }

        function p(a) {
            var c;
            return null == (c = a) ? c : {
                entityId: (0, b.u)(c, "entityId") ? c.entityId : void 0,
                permissions: (0, b.u)(c, "permissions") ? c.permissions : void 0
            }
        }

        function q(a) {
            var c;
            return null == (c = a) ? c : {
                isGranted: (0, b.u)(c, "isGranted") ? c.isGranted : void 0,
                isGrantedByParentScope: (0, b.u)(c, "isGrantedByParentScope") ? c.isGrantedByParentScope : void 0,
                canEdit: (0, b.u)(c, "canEdit") ? c.canEdit : void 0
            }
        }

        function r(a, c) {
            return null == a ? a : {
                permissions: (0, b.u)(a, "permissions") ? a.permissions : void 0
            }
        }

        function s(a, c) {
            return null == a ? a : {
                permissions: (0, b.u)(a, "permissions") ? (0, b.A)(a.permissions, q) : void 0
            }
        }

        function t(a) {
            var c, d;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                owner: (0, b.u)(c, "owner") ? null == (d = c.owner) ? d : {
                    id: (0, b.u)(d, "id") ? d.id : void 0,
                    type: (0, b.u)(d, "type") ? d.type : void 0,
                    name: (0, b.u)(d, "name") ? d.name : void 0
                } : void 0,
                memberCount: (0, b.u)(c, "memberCount") ? c.memberCount : void 0,
                created: (0, b.u)(c, "created") ? new Date(c.created) : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0
            }
        }
        var u = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v2GroupsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupIds || void 0 === a.groupIds) throw new b.w("groupIds", "Required parameter requestParameters.groupIds was null or undefined when calling v2GroupsGet.");
                                    return e = {}, a.groupIds && (e.groupIds = a.groupIds.join(b.G.csv)), f = {}, [4, this.request({
                                        path: "/v2/groups",
                                        schemaPath: "/v2/groups",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(t) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdExperiencesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdExperiencesGet.");
                                    return e = {}, void 0 !== a.accessFilter && (e.accessFilter = a.accessFilter), void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/experiences".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v2/groups/{groupId}/experiences",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(n) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdExperiencesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdExperiencesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2UsersUserIdGroupsRolesGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2UsersUserIdGroupsRolesGet.");
                                    if (null === a.includeLocked || void 0 === a.includeLocked) throw new b.w("includeLocked", "Required parameter requestParameters.includeLocked was null or undefined when calling v2UsersUserIdGroupsRolesGet.");
                                    if (null === a.includeNotificationPreferences || void 0 === a.includeNotificationPreferences) throw new b.w("includeNotificationPreferences", "Required parameter requestParameters.includeNotificationPreferences was null or undefined when calling v2UsersUserIdGroupsRolesGet.");
                                    if (null === a.discoveryType || void 0 === a.discoveryType) throw new b.w("discoveryType", "Required parameter requestParameters.discoveryType was null or undefined when calling v2UsersUserIdGroupsRolesGet.");
                                    return e = {}, void 0 !== a.includeLocked && (e.includeLocked = a.includeLocked), void 0 !== a.includeNotificationPreferences && (e.includeNotificationPreferences = a.includeNotificationPreferences), void 0 !== a.discoveryType && (e.discoveryType = a.discoveryType), f = {}, [4, this.request({
                                        path: "/v2/users/{userId}/groups/roles".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v2/users/{userId}/groups/roles",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(j) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2UsersUserIdGroupsRolesGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2UsersUserIdGroupsRolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            v = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v2GroupsGroupIdUsersGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdUsersGet.");
                                    return e = {}, void 0 !== a.roleSetId && (e.roleSetId = a.roleSetId), a.userIds && (e.userIds = a.userIds), void 0 !== a.includePrivate && (e.includePrivate = a.includePrivate), void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/users".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v2/groups/{groupId}/users",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(m) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdUsersGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdUsersGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdUsersSearchGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdUsersSearchGet.");
                                    if (null === a.query || void 0 === a.query) throw new b.w("query", "Required parameter requestParameters.query was null or undefined when calling v2GroupsGroupIdUsersSearchGet.");
                                    if (null === a.limit || void 0 === a.limit) throw new b.w("limit", "Required parameter requestParameters.limit was null or undefined when calling v2GroupsGroupIdUsersSearchGet.");
                                    if (null === a.cursor || void 0 === a.cursor) throw new b.w("cursor", "Required parameter requestParameters.cursor was null or undefined when calling v2GroupsGroupIdUsersSearchGet.");
                                    return e = {}, void 0 !== a.query && (e.query = a.query), void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.includeRoles && (e.includeRoles = a.includeRoles), void 0 !== a.includePrivate && (e.includePrivate = a.includePrivate), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/users/search".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v2/groups/{groupId}/users/search",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0,
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(m) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdUsersSearchGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdUsersSearchGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            w = function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v2EntityTypeEntityIdPermissionsResolvedGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2EntityTypeEntityIdPermissionsResolvedGet.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2EntityTypeEntityIdPermissionsResolvedGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v2/{entityType}/{entityId}/permissions/resolved".replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/{entityType}/{entityId}/permissions/resolved",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2EntityTypeEntityIdPermissionsResolvedGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2EntityTypeEntityIdPermissionsResolvedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEarlyTesterGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var f, g, h;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdEarlyTesterGet.");
                                    return f = {}, void 0 !== a.entityType && (f.entityType = a.entityType), void 0 !== a.entityId && (f.entityId = a.entityId), g = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/early-tester".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v2/groups/{groupId}/early-tester",
                                        method: "GET",
                                        headers: g,
                                        query: f
                                    }, d)];
                                case 1:
                                    return h = c.sent(), [2, new b.H(h, function(a) {
                                        return e(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEarlyTesterGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdEarlyTesterGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEntityTypeEntityIdEarlyTesterGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var f, g, h;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdEntityTypeEntityIdEarlyTesterGet.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdEntityTypeEntityIdEarlyTesterGet.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2GroupsGroupIdEntityTypeEntityIdEarlyTesterGet.");
                                    return f = {}, g = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/{entityType}/{entityId}/early-tester".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/groups/{groupId}/{entityType}/{entityId}/early-tester",
                                        method: "GET",
                                        headers: g,
                                        query: f
                                    }, d)];
                                case 1:
                                    return h = c.sent(), [2, new b.H(h, function(a) {
                                        return e(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEntityTypeEntityIdEarlyTesterGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdEntityTypeEntityIdEarlyTesterGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGet.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGet.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/{entityType}/{entityId}/permissions/resolved".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/groups/{groupId}/{entityType}/{entityId}/permissions/resolved",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEntityTypePermissionsResolvedGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdEntityTypePermissionsResolvedGet.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdEntityTypePermissionsResolvedGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/{entityType}/permissions/resolved".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))),
                                        schemaPath: "/v2/groups/{groupId}/{entityType}/permissions/resolved",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(p) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdEntityTypePermissionsResolvedGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdEntityTypePermissionsResolvedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdPermissionsResolvedGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdPermissionsResolvedGet.");
                                    return e = {}, void 0 !== a.entityType && (e.entityType = a.entityType), void 0 !== a.entityId && (e.entityId = a.entityId), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/permissions/resolved".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v2/groups/{groupId}/permissions/resolved",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdPermissionsResolvedGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdPermissionsResolvedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGet.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGet.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/roles/{roleId}/permissions/{entityType}/{entityId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/groups/{groupId}/roles/{roleId}/permissions/{entityType}/{entityId}",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatch.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatch.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatch.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v2/groups/{groupId}/roles/{roleId}/permissions/{entityType}/{entityId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/groups/{groupId}/roles/{roleId}/permissions/{entityType}/{entityId}",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: k(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRolesRoleIdPermissionsEntityTypeEntityIdPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsGet.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsGet.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsGet.");
                                    return e = {}, f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/roles/{roleId}/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/groups/{groupId}/roles/{roleId}/permissions",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRolesRoleIdPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsPatch.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsPatch.");
                                    if (null === a.entityType || void 0 === a.entityType) throw new b.w("entityType", "Required parameter requestParameters.entityType was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsPatch.");
                                    if (null === a.entityId || void 0 === a.entityId) throw new b.w("entityId", "Required parameter requestParameters.entityId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v2GroupsGroupIdRolesRoleIdPermissionsPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v2/groups/{groupId}/roles/{roleId}/permissions".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("entityType", "}"), encodeURIComponent(String(a.entityType))).replace("{".concat("entityId", "}"), encodeURIComponent(String(a.entityId))),
                                        schemaPath: "/v2/groups/{groupId}/roles/{roleId}/permissions",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: k(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPermissionsPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRolesRoleIdPermissionsPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._),
            x = (function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }(0, c._)(d, a), d.prototype.v2GroupsGroupIdRelationshipsGroupRelationshipTypeGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRelationshipsGroupRelationshipTypeGet.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v2GroupsGroupIdRelationshipsGroupRelationshipTypeGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/relationships/{groupRelationshipType}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))),
                                        schemaPath: "/v2/groups/{groupId}/relationships/{groupRelationshipType}",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return o(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRelationshipsGroupRelationshipTypeGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRelationshipsGroupRelationshipTypeGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGetRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet.");
                                    if (null === a.groupRelationshipType || void 0 === a.groupRelationshipType) throw new b.w("groupRelationshipType", "Required parameter requestParameters.groupRelationshipType was null or undefined when calling v2GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet.");
                                    return e = {}, void 0 !== a.limit && (e.limit = a.limit), void 0 !== a.cursor && (e.cursor = a.cursor), void 0 !== a.sortOrder && (e.sortOrder = a.sortOrder), f = {}, [4, this.request({
                                        path: "/v2/groups/{groupId}/relationships/{groupRelationshipType}/requests".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("groupRelationshipType", "}"), encodeURIComponent(String(a.groupRelationshipType))),
                                        schemaPath: "/v2/groups/{groupId}/relationships/{groupRelationshipType}/requests",
                                        method: "GET",
                                        headers: f,
                                        query: e
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g, function(a) {
                                        return o(a)
                                    })]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGet = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRelationshipsGroupRelationshipTypeRequestsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(b._), function(a) {
                function d() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return (0, c._)(d, a), d.prototype.v2GroupsGroupIdRolesRoleIdPositionPatchRaw = function(a, d) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        var e, f, g;
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPositionPatch.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new b.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2GroupsGroupIdRolesRoleIdPositionPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v2GroupsGroupIdRolesRoleIdPositionPatch.");
                                    return e = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v2/groups/{groupId}/roles/{roleId}/position".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v2/groups/{groupId}/roles/{roleId}/position",
                                        method: "PATCH",
                                        headers: f,
                                        query: e,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                previousRoleId: a.previousRoleId,
                                                nextRoleId: a.nextRoleId
                                            }
                                        }(a.request)
                                    }, d)];
                                case 1:
                                    return g = c.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, d.prototype.v2GroupsGroupIdRolesRoleIdPositionPatch = function(a, b) {
                    return (0, c.a)(this, void 0, void 0, function() {
                        return (0, c.b)(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2GroupsGroupIdRolesRoleIdPositionPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, d
            }(b._));
        a.s(["A", 0, w, "I", 0, {
            NUMBER_0: 0,
            NUMBER_1: 1,
            NUMBER_2: 2
        }, "d", 0, u, "g", 0, {
            NUMBER_10: 10,
            NUMBER_25: 25,
            NUMBER_50: 50,
            NUMBER_100: 100
        }, "n", 0, {
            Granted: "granted",
            Denied: "denied"
        }, "o", 0, v, "p", 0, x, "q", 0, {
            Asc: "Asc",
            Desc: "Desc"
        }])
    }, 518222, a => {
        var b = function(a, c) {
            return (b = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(a, b) {
                a.__proto__ = b
            } || function(a, b) {
                for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
            })(a, c)
        };
        "function" == typeof SuppressedError && SuppressedError, a.s(["_", 0, function(a, c) {
            if ("function" != typeof c && null !== c) throw TypeError("Class extends value " + String(c) + " is not a constructor or null");

            function d() {
                this.constructor = a
            }
            b(a, c), a.prototype = null === c ? Object.create(c) : (d.prototype = c.prototype, new d)
        }, "a", 0, function(a, b, c, d) {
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
        }, "b", 0, function(a, b) {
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
        }])
    }, 156071, a => {
        var b = a.i(350703),
            c = a.i(453392),
            d = a.i(415858);
        let e = (0, a.i(272593).f)("groups", "bedev1");
        class f extends d._ {
            isAnnouncementEntry(a) {
                return !(null == a || "object" != typeof a || Array.isArray(a)) && "id" in a && "name" in a && "string" == typeof a.id && "string" == typeof a.name && a.id.length > 0 && a.name.length > 0
            }
            async getAnnouncementNames(a, b) {
                try {
                    let c = await this.request({
                            path: "/v1/groups/".concat(a, "/announcements"),
                            method: "GET",
                            headers: {},
                            query: {
                                announcementIds: b
                            },
                            schemaPath: "/v1/groups/{groupId}/announcements"
                        }),
                        d = await c.json();
                    if (null == d || "object" != typeof d || !("data" in d) || !Array.isArray(d.data)) return new Map;
                    let e = new Map;
                    for (let a of d.data) this.isAnnouncementEntry(a) && e.set(a.id, a.name);
                    return e
                } catch (a) {
                    return new Map
                }
            }
            constructor() {
                super(e)
            }
        }
        let g = new f,
            h = new b.O(e),
            i = new b.k(e),
            j = new c.d(e),
            k = new b.e(e),
            l = new b.t(e),
            m = new b.a(e),
            n = new c.o(e),
            o = new b.P(e),
            p = new b.H(e),
            q = {
                On: b.s.On,
                Blocked: b.s.Blocked
            },
            r = b.Y,
            s = b.h,
            t = b.C;
        a.s(["$", 0, t, "D", 0, r, "O", 0, s, "U", 0, {
            searchGroups: (a, b, c) => h.v1GroupsSearchGet({
                keyword: a,
                limit: b,
                cursor: c
            }),
            getGroupInfo: a => i.v1GroupsGroupIdGet({
                groupId: a
            }),
            getGroupIsDeactivated: async a => !!(await i.v1GroupsGroupIdGet({
                groupId: a
            })).isDeactivated,
            getGroupsInfo: a => 0 === a.length ? Promise.resolve({
                data: []
            }) : j.v2GroupsGet({
                groupIds: a
            }),
            getRolesInfo: a => l.v1RolesGet({
                ids: a
            }),
            getGroupRolesSetsInfo: a => m.v1GroupsGroupIdRolesGet({
                groupId: a
            }),
            getUsersGroupRoles(a) {
                let {
                    includeLocked: b
                } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return m.v1UsersUserIdGroupsRolesGet({
                    userId: a,
                    ...b ? {
                        includeLocked: b
                    } : {}
                })
            },
            getGroupUsersWithRoles: a => n.v2GroupsGroupIdUsersGet(a),
            getUsersGroupRolesV2(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    d = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    e = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : c.I.NUMBER_0;
                return j.v2UsersUserIdGroupsRolesGet({
                    userId: a,
                    includeLocked: b,
                    includeNotificationPreferences: d,
                    discoveryType: e
                })
            },
            getGroupMembershipMetadata: a => m.v1GroupsGroupIdMembershipGet(a),
            patchGroupIcon: a => i.v1GroupsIconPatch(a),
            patchGroupName: a => i.v1GroupsGroupIdNamePatch(a),
            patchGroupDescription: a => i.v1GroupsGroupIdDescriptionPatch(a),
            createGroup: a => i.v1GroupsCreatePost(a),
            postGroupOwner: a => m.v1GroupsGroupIdChangeOwnerPost(a),
            async getGroupDeactivationEligibility(a) {
                let b = await m.v1GroupsGroupIdDeactivationEligibilityGet({
                    groupId: a
                });
                if (!(!(null === b || "object" != typeof b || Array.isArray(b)) && "isEligibleGroupFunds" in b && "boolean" == typeof b.isEligibleGroupFunds && "isEligibleExtendedServices" in b && "boolean" == typeof b.isEligibleExtendedServices && "isEligiblePaidAccessInLocalCurrency" in b && "boolean" == typeof b.isEligiblePaidAccessInLocalCurrency && "isEligibleCommerceProducts" in b && "boolean" == typeof b.isEligibleCommerceProducts)) throw Error("Invalid deactivation eligibility response");
                return b
            },
            postGroupDeactivate: a => m.v1GroupsGroupIdDeactivatePost(a),
            getGroupSocialLinks: a => o.v1GroupsGroupIdSocialLinksGet({
                groupId: a
            }),
            patchGroupSocialLink: a => o.v1GroupsGroupIdSocialLinksSocialLinkIdPatch(a),
            postGroupSocialLink: a => o.v1GroupsGroupIdSocialLinksPost(a),
            deleteGroupSocialLink: a => o.v1GroupsGroupIdSocialLinksSocialLinkIdDelete(a),
            getGroupPayouts: a => p.v1GroupsGroupIdPayoutsGet({
                groupId: a
            }),
            updateGroupRecurringPayouts: (a, b) => p.v1GroupsGroupIdPayoutsRecurringPost({
                groupId: a,
                request: b
            }),
            updateGroupPayouts: (a, b) => p.v1GroupsGroupIdPayoutsPost({
                groupId: a,
                request: b
            }),
            getGroupPayoutRestriction: a => p.v1GroupsGroupIdPayoutRestrictionGet({
                groupId: a
            }),
            getGroupAuditLog: (a, b, c, d, e) => i.v1GroupsGroupIdAuditLogGet({
                groupId: a,
                actionType: b,
                userId: c,
                limit: d,
                cursor: e
            }),
            getGroupFeatures: a => k.v1GroupsGroupIdFeaturesGet({
                groupId: a
            }),
            getGroupFeaturesStatus: a => k.v1GroupsGroupIdFeaturesStatusGet({
                groupId: a
            }),
            setGroupFeatures: (a, b) => k.v1GroupsGroupIdFeaturesPatch({
                groupId: a,
                request: b
            }),
            getGroupSettings: a => i.v1GroupsGroupIdSettingsGet({
                groupId: a
            }),
            getAnnouncementNames: (a, b) => g.getAnnouncementNames(a, b)
        }, "o", 0, q])
    }]);
})()

//# debugId=8738230a-8c0e-b6d0-644d-621be39ef90a
//# sourceMappingURL=3-yxfbf1jljro.js.map