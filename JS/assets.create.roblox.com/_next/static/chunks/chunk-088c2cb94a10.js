;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "3aa8860e-7ee1-d795-8d20-266114f5bd46")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 317143, a => {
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
    "function" == typeof SuppressedError && SuppressedError;

    function g(a, c) {
        var d;
        return null == a ? a : {
            creator: (0, b.u)(a, "creator") ? null == (d = a.creator) ? d : {
                userId: (0, b.u)(d, "userId") ? d.userId : void 0,
                groupId: (0, b.u)(d, "groupId") ? d.groupId : void 0,
                experienceId: (0, b.u)(d, "experienceId") ? d.experienceId : void 0
            } : void 0,
            expectedPrice: (0, b.u)(a, "expectedPrice") ? a.expectedPrice : void 0,
            creatingUniverseId: (0, b.u)(a, "creatingUniverseId") ? a.creatingUniverseId : void 0,
            assetPrivacy: (0, b.u)(a, "assetPrivacy") ? a.assetPrivacy : void 0,
            accessScope: (0, b.u)(a, "accessScope") ? a.accessScope : void 0,
            intendedVersionState: (0, b.u)(a, "intendedVersionState") ? a.intendedVersionState : void 0,
            hasIntendedVersionState: (0, b.u)(a, "hasIntendedVersionState") ? a.hasIntendedVersionState : void 0
        }
    }

    function h(a, c) {
        return null == a ? a : {
            moderationState: (0, b.u)(a, "moderationState") ? a.moderationState : void 0
        }
    }

    function i(a) {
        var c;
        return null == (c = a) ? c : {
            asset: (0, b.u)(c, "asset") ? c.asset : void 0,
            altText: (0, b.u)(c, "altText") ? c.altText : void 0
        }
    }

    function j(a) {
        if (void 0 !== a) return null === a ? null : {
            asset: a.asset,
            altText: a.altText
        }
    }

    function k(a, c) {
        return null == a ? a : {
            title: (0, b.u)(a, "title") ? a.title : void 0,
            uri: (0, b.u)(a, "uri") ? a.uri : void 0
        }
    }

    function l(a) {
        if (void 0 !== a) return null === a ? null : {
            title: a.title,
            uri: a.uri
        }
    }

    function m(a, c) {
        return null == a ? a : {
            path: (0, b.u)(a, "path") ? a.path : void 0,
            revisionId: (0, b.u)(a, "revisionId") ? a.revisionId : void 0,
            revisionCreateTime: (0, b.u)(a, "revisionCreateTime") ? null === a.revisionCreateTime ? null : new Date(a.revisionCreateTime) : void 0,
            assetId: (0, b.u)(a, "assetId") ? a.assetId : void 0,
            displayName: (0, b.u)(a, "displayName") ? a.displayName : void 0,
            description: (0, b.u)(a, "description") ? a.description : void 0,
            assetType: (0, b.u)(a, "assetType") ? a.assetType : void 0,
            creationContext: (0, b.u)(a, "creationContext") ? g(a.creationContext) : void 0,
            moderationResult: (0, b.u)(a, "moderationResult") ? h(a.moderationResult) : void 0,
            published: (0, b.u)(a, "published") ? a.published : void 0,
            hasPublished: (0, b.u)(a, "hasPublished") ? a.hasPublished : void 0,
            icon: (0, b.u)(a, "icon") ? a.icon : void 0,
            previews: (0, b.u)(a, "previews") ? null === a.previews ? null : a.previews.map(i) : void 0,
            state: (0, b.u)(a, "state") ? a.state : void 0,
            facebookSocialLink: (0, b.u)(a, "facebookSocialLink") ? k(a.facebookSocialLink) : void 0,
            twitterSocialLink: (0, b.u)(a, "twitterSocialLink") ? k(a.twitterSocialLink) : void 0,
            youtubeSocialLink: (0, b.u)(a, "youtubeSocialLink") ? k(a.youtubeSocialLink) : void 0,
            twitchSocialLink: (0, b.u)(a, "twitchSocialLink") ? k(a.twitchSocialLink) : void 0,
            discordSocialLink: (0, b.u)(a, "discordSocialLink") ? k(a.discordSocialLink) : void 0,
            githubSocialLink: (0, b.u)(a, "githubSocialLink") ? k(a.githubSocialLink) : void 0,
            robloxSocialLink: (0, b.u)(a, "robloxSocialLink") ? k(a.robloxSocialLink) : void 0,
            guildedSocialLink: (0, b.u)(a, "guildedSocialLink") ? k(a.guildedSocialLink) : void 0,
            devForumSocialLink: (0, b.u)(a, "devForumSocialLink") ? k(a.devForumSocialLink) : void 0,
            tryAssetSocialLink: (0, b.u)(a, "tryAssetSocialLink") ? k(a.tryAssetSocialLink) : void 0
        }
    }

    function n(a) {
        if (void 0 !== a) return null === a ? null : {
            path: a.path,
            revisionId: a.revisionId,
            revisionCreateTime: void 0 === a.revisionCreateTime ? void 0 : null === a.revisionCreateTime ? null : a.revisionCreateTime.toISOString(),
            assetId: a.assetId,
            displayName: a.displayName,
            description: a.description,
            assetType: a.assetType,
            creationContext: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    creator: function(a) {
                        if (void 0 !== a) return null === a ? null : {
                            userId: a.userId,
                            groupId: a.groupId,
                            experienceId: a.experienceId
                        }
                    }(a.creator),
                    expectedPrice: a.expectedPrice,
                    creatingUniverseId: a.creatingUniverseId,
                    assetPrivacy: a.assetPrivacy,
                    accessScope: a.accessScope,
                    intendedVersionState: a.intendedVersionState
                }
            }(a.creationContext),
            moderationResult: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    moderationState: a.moderationState
                }
            }(a.moderationResult),
            published: a.published,
            icon: a.icon,
            previews: void 0 === a.previews ? void 0 : null === a.previews ? null : a.previews.map(j),
            state: a.state,
            facebookSocialLink: l(a.facebookSocialLink),
            twitterSocialLink: l(a.twitterSocialLink),
            youtubeSocialLink: l(a.youtubeSocialLink),
            twitchSocialLink: l(a.twitchSocialLink),
            discordSocialLink: l(a.discordSocialLink),
            githubSocialLink: l(a.githubSocialLink),
            robloxSocialLink: l(a.robloxSocialLink),
            guildedSocialLink: l(a.guildedSocialLink),
            devForumSocialLink: l(a.devForumSocialLink),
            tryAssetSocialLink: l(a.tryAssetSocialLink)
        }
    }

    function o(a) {
        var c;
        return null == (c = a) ? c : {
            path: (0, b.u)(c, "path") ? c.path : void 0,
            quotaType: (0, b.u)(c, "quotaType") ? c.quotaType : void 0,
            assetType: (0, b.u)(c, "assetType") ? c.assetType : void 0,
            usage: (0, b.u)(c, "usage") ? c.usage : void 0,
            capacity: (0, b.u)(c, "capacity") ? c.capacity : void 0,
            period: (0, b.u)(c, "period") ? c.period : void 0,
            usageResetTime: (0, b.u)(c, "usageResetTime") ? null === c.usageResetTime ? null : new Date(c.usageResetTime) : void 0
        }
    }

    function p(a) {
        var c;
        return null == (c = a) ? c : {
            path: (0, b.u)(c, "path") ? c.path : void 0,
            createTime: (0, b.u)(c, "createTime") ? null === c.createTime ? null : new Date(c.createTime) : void 0,
            creationContext: (0, b.u)(c, "creationContext") ? g(c.creationContext) : void 0,
            moderationResult: (0, b.u)(c, "moderationResult") ? h(c.moderationResult) : void 0,
            published: (0, b.u)(c, "published") ? c.published : void 0,
            versionState: (0, b.u)(c, "versionState") ? c.versionState : void 0
        }
    }

    function q(a) {
        var c;
        return null == (c = a) ? c : {
            reason: (0, b.u)(c, "reason") ? c.reason : void 0,
            domain: (0, b.u)(c, "domain") ? c.domain : void 0,
            metadata: (0, b.u)(c, "metadata") ? c.metadata : void 0
        }
    }

    function r(a) {
        if (void 0 !== a) return null === a ? null : {
            asset: n(a.asset),
            file: a.file,
            additionalParameters: a.additionalParameters
        }
    }

    function s(a) {
        var c;
        return null == (c = a) ? c : {
            httpVerb: (0, b.u)(c, "httpVerb") ? c.httpVerb : void 0,
            url: (0, b.u)(c, "url") ? c.url : void 0,
            expirationTimeMs: (0, b.u)(c, "expirationTimeMs") ? c.expirationTimeMs : void 0,
            chunkNum: (0, b.u)(c, "chunkNum") ? c.chunkNum : void 0,
            contentStart: (0, b.u)(c, "contentStart") ? c.contentStart : void 0,
            contentLength: (0, b.u)(c, "contentLength") ? c.contentLength : void 0
        }
    }

    function t(a, c) {
        return null == a ? a : {
            operationPath: (0, b.u)(a, "operationPath") ? a.operationPath : void 0,
            uploadUrls: (0, b.u)(a, "uploadUrls") ? null === a.uploadUrls ? null : a.uploadUrls.map(s) : void 0
        }
    }

    function u(a, c) {
        var d;
        return null == a ? a : {
            path: (0, b.u)(a, "path") ? a.path : void 0,
            operationId: (0, b.u)(a, "operationId") ? a.operationId : void 0,
            done: (0, b.u)(a, "done") ? a.done : void 0,
            error: (0, b.u)(a, "error") ? null == (d = a.error) ? d : {
                code: (0, b.u)(d, "code") ? d.code : void 0,
                message: (0, b.u)(d, "message") ? d.message : void 0,
                details: (0, b.u)(d, "details") ? d.details.map(q) : void 0
            } : void 0,
            response: (0, b.u)(a, "response") ? m(a.response) : void 0
        }
    }
    var v = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.assetsArchiveAssetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsArchiveAsset.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}:archive".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}:archive",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return m(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsArchiveAsset = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsArchiveAssetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsChangeAssetVersionStateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsChangeAssetVersionState.");
                                if (null === a.versionNumber || void 0 === a.versionNumber) throw new b.w("versionNumber", "Required parameter requestParameters.versionNumber was null or undefined when calling assetsChangeAssetVersionState.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/{assetId}/versions/{versionNumber}:changeState".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))).replace("{".concat("versionNumber", "}"), encodeURIComponent(String(a.versionNumber))),
                                    schemaPath: "/v1/assets/{assetId}/versions/{versionNumber}:changeState",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            intendedVersionState: a.intendedVersionState,
                                            childAssetsMode: a.childAssetsMode
                                        }
                                    }(a.changeAssetVersionStateRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsChangeAssetVersionState = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsChangeAssetVersionStateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsCreateAssetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.fileContent || void 0 === a.fileContent) throw new b.w("fileContent", "Required parameter requestParameters.fileContent was null or undefined when calling assetsCreateAsset.");
                                return d = {}, e = {}, g = (0, b.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, void 0 !== a.fileContent && g.append("fileContent", a.fileContent), void 0 !== a.request && g.append("request", JSON.stringify(n(a.request))), [4, this.request({
                                    path: "/v1/assets",
                                    schemaPath: "/v1/assets",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: g
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsCreateAsset = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsCreateAssetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsGetAssetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsGetAsset.");
                                return d = {}, a.readMask && (d.readMask = a.readMask.join(b.G.csv)), e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return m(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsGetAsset = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsGetAssetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsRestoreAssetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsRestoreAsset.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}:restore".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}:restore",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return m(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsRestoreAsset = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsRestoreAssetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsUpdateAssetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsUpdateAsset.");
                                return d = {}, a.updateMask && (d.updateMask = a.updateMask.join(b.G.csv)), e = {}, g = (0, b.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, void 0 !== a.fileContent && g.append("fileContent", a.fileContent), void 0 !== a.request && g.append("request", JSON.stringify(n(a.request))), [4, this.request({
                                    path: "/v1/assets/{assetId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: g
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsUpdateAsset = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsUpdateAssetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        w = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.assetsGetAssetVersionRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsGetAssetVersion.");
                                if (null === a.revisionId || void 0 === a.revisionId) throw new b.w("revisionId", "Required parameter requestParameters.revisionId was null or undefined when calling assetsGetAssetVersion.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/versions/{revisionId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))).replace("{".concat("revisionId", "}"), encodeURIComponent(String(a.revisionId))),
                                    schemaPath: "/v1/assets/{assetId}/versions/{revisionId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return p(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsGetAssetVersion = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsGetAssetVersionRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsListAssetVersionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsListAssetVersions.");
                                return d = {}, void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/versions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/versions",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        assetVersions: (0, b.u)(a, "assetVersions") ? null === a.assetVersions ? null : a.assetVersions.map(p) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetsListAssetVersions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsListAssetVersionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsRollbackAssetVersionRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsRollbackAssetVersion.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/{assetId}/versions:rollback".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/versions:rollback",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assetVersion: a.assetVersion
                                        }
                                    }(a.rollbackAssetVersionRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return p(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsRollbackAssetVersion = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsRollbackAssetVersionRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        x = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.assetsCreateAssetWithMultipartUploadRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/assets:multipartUpload",
                                    schemaPath: "/v1/assets:multipartUpload",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: r(a.multipartUploadStartRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return t(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsCreateAssetWithMultipartUpload = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsCreateAssetWithMultipartUploadRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsMultipartUploadAbortRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.operationId || void 0 === a.operationId) throw new b.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling assetsMultipartUploadAbort.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}:multipartUpload".replace("{".concat("operationId", "}"), encodeURIComponent(String(a.operationId))),
                                    schemaPath: "/v1/operations/{operationId}:multipartUpload",
                                    method: "DELETE",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.assetsMultipartUploadAbort = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsMultipartUploadAbortRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.assetsMultipartUploadChunkCompleteRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.operationId || void 0 === a.operationId) throw new b.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling assetsMultipartUploadChunkComplete.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/operations/{operationId}:multipartUploadChunkComplete".replace("{".concat("operationId", "}"), encodeURIComponent(String(a.operationId))),
                                    schemaPath: "/v1/operations/{operationId}:multipartUploadChunkComplete",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            chunkNum: a.chunkNum,
                                            eTag: a.eTag
                                        }
                                    }(a.multipartUploadChunkCompleteRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.assetsMultipartUploadChunkComplete = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsMultipartUploadChunkCompleteRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.assetsMultipartUploadCompleteRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.operationId || void 0 === a.operationId) throw new b.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling assetsMultipartUploadComplete.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}:multipartUploadComplete".replace("{".concat("operationId", "}"), encodeURIComponent(String(a.operationId))),
                                    schemaPath: "/v1/operations/{operationId}:multipartUploadComplete",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsMultipartUploadComplete = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsMultipartUploadCompleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetsUpdateAssetWithMultipartUploadRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetsUpdateAssetWithMultipartUpload.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/assets/{assetId}:multipartUpload".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}:multipartUpload",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: r(a.multipartUploadStartRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return t(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsUpdateAssetWithMultipartUpload = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsUpdateAssetWithMultipartUploadRaw(a, b)];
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
            return d(c, a), c.prototype.assetsGetOperationRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.operationId || void 0 === a.operationId) throw new b.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling assetsGetOperation.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}".replace("{".concat("operationId", "}"), encodeURIComponent(String(a.operationId))),
                                    schemaPath: "/v1/operations/{operationId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return u(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetsGetOperation = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetsGetOperationRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._);
    (function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        d(c, a), c.prototype.usersListAssetQuotasRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling usersListAssetQuotas.");
                            return d = {}, void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                path: "/v2/users/{userId}/asset-quotas".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                schemaPath: "/v2/users/{userId}/asset-quotas",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    assetQuotas: (0, b.u)(a, "assetQuotas") ? null === a.assetQuotas ? null : a.assetQuotas.map(o) : void 0,
                                    nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.usersListAssetQuotas = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.usersListAssetQuotasRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }
    })(b._), a.s(["N", 0, {
        Unspecified: "Unspecified",
        Reviewing: "Reviewing",
        Rejected: "Rejected",
        Approved: "Approved"
    }, "a", 0, x, "k", 0, v, "l", 0, w, "m", 0, i, "n", 0, {
        Unspecified: "ASSET_VERSION_STATE_UNSPECIFIED",
        Draft: "ASSET_VERSION_STATE_DRAFT",
        Published: "ASSET_VERSION_STATE_PUBLISHED",
        Rejected: "ASSET_VERSION_STATE_REJECTED"
    }, "o", 0, {
        Unspecified: "Unspecified",
        Default: "Default",
        OpenUse: "OpenUse",
        Restricted: "Restricted"
    }, "s", 0, {
        Unspecified: "Unspecified",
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
        EyeMakeup: "EyeMakeup",
        VoxelFragment: "VoxelFragment",
        AvatarBackground: "AvatarBackground",
        TextDocument: "TextDocument",
        Post: "Post",
        AnimatedImage: "AnimatedImage",
        ComputeFunction: "ComputeFunction"
    }, "x", 0, {
        Unspecified: "Unspecified",
        Draft: "Draft",
        Published: "Published",
        Rejected: "Rejected"
    }, "y", 0, y])
}]);

//# debugId=3aa8860e-7ee1-d795-8d20-266114f5bd46
//# sourceMappingURL=1cqmrq_r9i8a4.js.map