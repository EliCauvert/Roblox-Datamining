;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "0d947aa4-e1f4-ee3f-57d6-81fc9e2f2ebb")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 894432, a => {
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
        var e = function() {
            return (e = Object.assign || function(a) {
                for (var b, c = 1, d = arguments.length; c < d; c++)
                    for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                return a
            }).apply(this, arguments)
        };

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

        function h(a, c) {
            return null == a ? a : {
                imagePreviewAssets: (0, b.u)(a, "imagePreviewAssets") ? a.imagePreviewAssets : void 0,
                videoPreviewAssets: (0, b.u)(a, "videoPreviewAssets") ? a.videoPreviewAssets : void 0
            }
        }

        function i(a) {
            var c;
            return null == (c = a) ? c : {
                linkType: (0, b.u)(c, "linkType") ? c.linkType : void 0,
                url: (0, b.u)(c, "url") ? c.url : void 0,
                title: (0, b.u)(c, "title") ? c.title : void 0
            }
        }

        function j(a) {
            return a
        }

        function k(a) {
            return a
        }

        function l(a) {
            return a
        }

        function m(a) {
            if (void 0 !== a) return null === a ? null : {
                targetType: a.targetType,
                targetId: a.targetId,
                collectionName: a.collectionName
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function n(a) {
            var c;
            return null == (c = a) ? c : {
                searchTerm: (0, b.u)(c, "searchTerm") ? c.searchTerm : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0,
                searchVolumeBracket: (0, b.u)(c, "searchVolumeBracket") ? c.searchVolumeBracket : void 0,
                adoptionBracket: (0, b.u)(c, "adoptionBracket") ? c.adoptionBracket : void 0
            }
        }

        function o(a) {
            return a
        }

        function p(a) {
            return a
        }

        function q(a, c) {
            var d, f, g, j, k, l, m, n, p, q, r;
            return null == a ? a : e(e(e(e(e(e(e(e({}, null == (d = a) ? d : {
                id: (0, b.u)(d, "id") ? d.id : void 0,
                name: (0, b.u)(d, "name") ? d.name : void 0,
                description: (0, b.u)(d, "description") ? d.description : void 0,
                assetTypeId: (0, b.u)(d, "assetTypeId") ? d.assetTypeId : void 0,
                socialLinks: (0, b.u)(d, "socialLinks") ? null === d.socialLinks ? null : d.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(d, "previewAssets") ? h(d.previewAssets) : void 0,
                createTime: (0, b.u)(d, "createTime") ? null === d.createTime ? null : new Date(d.createTime) : void 0,
                updateTime: (0, b.u)(d, "updateTime") ? null === d.updateTime ? null : new Date(d.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(d, "creatingUniverseId") ? d.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(d, "categoryPath") ? d.categoryPath : void 0
            }), null == (f = a) ? f : {
                durationSeconds: (0, b.u)(f, "durationSeconds") ? f.durationSeconds : void 0,
                audioType: (0, b.u)(f, "audioType") ? f.audioType : void 0,
                artist: (0, b.u)(f, "artist") ? f.artist : void 0,
                title: (0, b.u)(f, "title") ? f.title : void 0,
                id: (0, b.u)(f, "id") ? f.id : void 0,
                name: (0, b.u)(f, "name") ? f.name : void 0,
                description: (0, b.u)(f, "description") ? f.description : void 0,
                assetTypeId: (0, b.u)(f, "assetTypeId") ? f.assetTypeId : void 0,
                socialLinks: (0, b.u)(f, "socialLinks") ? null === f.socialLinks ? null : f.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(f, "previewAssets") ? h(f.previewAssets) : void 0,
                createTime: (0, b.u)(f, "createTime") ? null === f.createTime ? null : new Date(f.createTime) : void 0,
                updateTime: (0, b.u)(f, "updateTime") ? null === f.updateTime ? null : new Date(f.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(f, "creatingUniverseId") ? f.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(f, "categoryPath") ? f.categoryPath : void 0
            }), null == (g = a) ? g : {
                textureId: (0, b.u)(g, "textureId") ? g.textureId : void 0,
                id: (0, b.u)(g, "id") ? g.id : void 0,
                name: (0, b.u)(g, "name") ? g.name : void 0,
                description: (0, b.u)(g, "description") ? g.description : void 0,
                assetTypeId: (0, b.u)(g, "assetTypeId") ? g.assetTypeId : void 0,
                socialLinks: (0, b.u)(g, "socialLinks") ? null === g.socialLinks ? null : g.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(g, "previewAssets") ? h(g.previewAssets) : void 0,
                createTime: (0, b.u)(g, "createTime") ? null === g.createTime ? null : new Date(g.createTime) : void 0,
                updateTime: (0, b.u)(g, "updateTime") ? null === g.updateTime ? null : new Date(g.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(g, "creatingUniverseId") ? g.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(g, "categoryPath") ? g.categoryPath : void 0
            }), null == (j = a) ? j : {
                meshId: (0, b.u)(j, "meshId") ? j.meshId : void 0,
                textureId: (0, b.u)(j, "textureId") ? j.textureId : void 0,
                id: (0, b.u)(j, "id") ? j.id : void 0,
                name: (0, b.u)(j, "name") ? j.name : void 0,
                description: (0, b.u)(j, "description") ? j.description : void 0,
                assetTypeId: (0, b.u)(j, "assetTypeId") ? j.assetTypeId : void 0,
                socialLinks: (0, b.u)(j, "socialLinks") ? null === j.socialLinks ? null : j.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(j, "previewAssets") ? h(j.previewAssets) : void 0,
                createTime: (0, b.u)(j, "createTime") ? null === j.createTime ? null : new Date(j.createTime) : void 0,
                updateTime: (0, b.u)(j, "updateTime") ? null === j.updateTime ? null : new Date(j.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(j, "creatingUniverseId") ? j.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(j, "categoryPath") ? j.categoryPath : void 0
            }), null == (k = a) ? k : {
                subTypes: (0, b.u)(k, "subTypes") ? null === k.subTypes ? null : k.subTypes.map(o) : void 0,
                hasScripts: (0, b.u)(k, "hasScripts") ? k.hasScripts : void 0,
                scriptCount: (0, b.u)(k, "scriptCount") ? k.scriptCount : void 0,
                objectMeshSummary: (0, b.u)(k, "objectMeshSummary") ? null == (l = k.objectMeshSummary) ? l : {
                    triangles: (0, b.u)(l, "triangles") ? l.triangles : void 0,
                    vertices: (0, b.u)(l, "vertices") ? l.vertices : void 0
                } : void 0,
                instanceCounts: (0, b.u)(k, "instanceCounts") ? null == (m = k.instanceCounts) ? m : {
                    script: (0, b.u)(m, "script") ? m.script : void 0,
                    meshPart: (0, b.u)(m, "meshPart") ? m.meshPart : void 0,
                    animation: (0, b.u)(m, "animation") ? m.animation : void 0,
                    decal: (0, b.u)(m, "decal") ? m.decal : void 0,
                    audio: (0, b.u)(m, "audio") ? m.audio : void 0,
                    tool: (0, b.u)(m, "tool") ? m.tool : void 0
                } : void 0,
                capabilities: (0, b.u)(k, "capabilities") ? null == (n = k.capabilities) ? n : {
                    shouldSandbox: (0, b.u)(n, "shouldSandbox") ? n.shouldSandbox : void 0
                } : void 0,
                id: (0, b.u)(k, "id") ? k.id : void 0,
                name: (0, b.u)(k, "name") ? k.name : void 0,
                description: (0, b.u)(k, "description") ? k.description : void 0,
                assetTypeId: (0, b.u)(k, "assetTypeId") ? k.assetTypeId : void 0,
                socialLinks: (0, b.u)(k, "socialLinks") ? null === k.socialLinks ? null : k.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(k, "previewAssets") ? h(k.previewAssets) : void 0,
                createTime: (0, b.u)(k, "createTime") ? null === k.createTime ? null : new Date(k.createTime) : void 0,
                updateTime: (0, b.u)(k, "updateTime") ? null === k.updateTime ? null : new Date(k.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(k, "creatingUniverseId") ? k.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(k, "categoryPath") ? k.categoryPath : void 0
            }), null == (p = a) ? p : {
                album: (0, b.u)(p, "album") ? p.album : void 0,
                genre: (0, b.u)(p, "genre") ? p.genre : void 0,
                id: (0, b.u)(p, "id") ? p.id : void 0,
                name: (0, b.u)(p, "name") ? p.name : void 0,
                description: (0, b.u)(p, "description") ? p.description : void 0,
                assetTypeId: (0, b.u)(p, "assetTypeId") ? p.assetTypeId : void 0,
                socialLinks: (0, b.u)(p, "socialLinks") ? null === p.socialLinks ? null : p.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(p, "previewAssets") ? h(p.previewAssets) : void 0,
                createTime: (0, b.u)(p, "createTime") ? null === p.createTime ? null : new Date(p.createTime) : void 0,
                updateTime: (0, b.u)(p, "updateTime") ? null === p.updateTime ? null : new Date(p.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(p, "creatingUniverseId") ? p.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(p, "categoryPath") ? p.categoryPath : void 0
            }), null == (q = a) ? q : {
                hasScripts: (0, b.u)(q, "hasScripts") ? q.hasScripts : void 0,
                scriptCount: (0, b.u)(q, "scriptCount") ? q.scriptCount : void 0,
                id: (0, b.u)(q, "id") ? q.id : void 0,
                name: (0, b.u)(q, "name") ? q.name : void 0,
                description: (0, b.u)(q, "description") ? q.description : void 0,
                assetTypeId: (0, b.u)(q, "assetTypeId") ? q.assetTypeId : void 0,
                socialLinks: (0, b.u)(q, "socialLinks") ? null === q.socialLinks ? null : q.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(q, "previewAssets") ? h(q.previewAssets) : void 0,
                createTime: (0, b.u)(q, "createTime") ? null === q.createTime ? null : new Date(q.createTime) : void 0,
                updateTime: (0, b.u)(q, "updateTime") ? null === q.updateTime ? null : new Date(q.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(q, "creatingUniverseId") ? q.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(q, "categoryPath") ? q.categoryPath : void 0
            }), null == (r = a) ? r : {
                category: (0, b.u)(r, "category") ? r.category : void 0,
                subcategory: (0, b.u)(r, "subcategory") ? r.subcategory : void 0,
                id: (0, b.u)(r, "id") ? r.id : void 0,
                name: (0, b.u)(r, "name") ? r.name : void 0,
                description: (0, b.u)(r, "description") ? r.description : void 0,
                assetTypeId: (0, b.u)(r, "assetTypeId") ? r.assetTypeId : void 0,
                socialLinks: (0, b.u)(r, "socialLinks") ? null === r.socialLinks ? null : r.socialLinks.map(i) : void 0,
                previewAssets: (0, b.u)(r, "previewAssets") ? h(r.previewAssets) : void 0,
                createTime: (0, b.u)(r, "createTime") ? null === r.createTime ? null : new Date(r.createTime) : void 0,
                updateTime: (0, b.u)(r, "updateTime") ? null === r.updateTime ? null : new Date(r.updateTime) : void 0,
                creatingUniverseId: (0, b.u)(r, "creatingUniverseId") ? r.creatingUniverseId : void 0,
                categoryPath: (0, b.u)(r, "categoryPath") ? r.categoryPath : void 0
            })
        }

        function r(a, c) {
            return null == a ? a : {
                creator: (0, b.u)(a, "creator") ? a.creator : void 0,
                userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                groupId: (0, b.u)(a, "groupId") ? a.groupId : void 0,
                name: (0, b.u)(a, "name") ? a.name : void 0,
                verified: (0, b.u)(a, "verified") ? a.verified : void 0,
                latestGroupUpdaterUserId: (0, b.u)(a, "latestGroupUpdaterUserId") ? a.latestGroupUpdaterUserId : void 0,
                latestGroupUpdaterUserName: (0, b.u)(a, "latestGroupUpdaterUserName") ? a.latestGroupUpdaterUserName : void 0
            }
        }

        function s(a, c) {
            return null == a ? a : {
                significand: (0, b.u)(a, "significand") ? a.significand : void 0,
                exponent: (0, b.u)(a, "exponent") ? a.exponent : void 0
            }
        }

        function t(a, c) {
            var d;
            return null == a ? a : {
                purchasePrice: (0, b.u)(a, "purchasePrice") ? null == (d = a.purchasePrice) ? d : {
                    currencyCode: (0, b.u)(d, "currencyCode") ? d.currencyCode : void 0,
                    quantity: (0, b.u)(d, "quantity") ? s(d.quantity) : void 0
                } : void 0,
                purchasable: (0, b.u)(a, "purchasable") ? a.purchasable : void 0
            }
        }

        function u(a, c) {
            return null == a ? a : {
                showVotes: (0, b.u)(a, "showVotes") ? a.showVotes : void 0,
                upVotes: (0, b.u)(a, "upVotes") ? a.upVotes : void 0,
                downVotes: (0, b.u)(a, "downVotes") ? a.downVotes : void 0,
                canVote: (0, b.u)(a, "canVote") ? a.canVote : void 0,
                userVote: (0, b.u)(a, "userVote") ? a.userVote : void 0,
                hasVoted: (0, b.u)(a, "hasVoted") ? a.hasVoted : void 0,
                voteCount: (0, b.u)(a, "voteCount") ? a.voteCount : void 0,
                upVotePercent: (0, b.u)(a, "upVotePercent") ? a.upVotePercent : void 0
            }
        }

        function v(a) {
            var c;
            return null == (c = a) ? c : {
                voting: (0, b.u)(c, "voting") ? u(c.voting) : void 0,
                creator: (0, b.u)(c, "creator") ? r(c.creator) : void 0,
                creatorStoreProduct: (0, b.u)(c, "creatorStoreProduct") ? t(c.creatorStoreProduct) : void 0,
                asset: (0, b.u)(c, "asset") ? q(c.asset) : void 0
            }
        }

        function w(a) {
            var c, d;
            return null == (c = a) ? c : {
                owned: (0, b.u)(c, "owned") ? c.owned : void 0,
                dateSaved: (0, b.u)(c, "dateSaved") ? new Date(c.dateSaved) : void 0,
                creatorStoreAsset: (0, b.u)(c, "creatorStoreAsset") ? null == (d = c.creatorStoreAsset) ? d : {
                    voting: (0, b.u)(d, "voting") ? u(d.voting) : void 0,
                    creator: (0, b.u)(d, "creator") ? r(d.creator) : void 0,
                    creatorStoreProduct: (0, b.u)(d, "creatorStoreProduct") ? t(d.creatorStoreProduct) : void 0,
                    asset: (0, b.u)(d, "asset") ? q(d.asset) : void 0
                } : void 0
            }
        }

        function x(a, c) {
            var d;
            return null == a ? a : {
                rankingType: (0, b.u)(a, "rankingType") ? a.rankingType : void 0,
                sortRange: (0, b.u)(a, "sortRange") ? null == (d = a.sortRange) ? d : {
                    ascending: (0, b.u)(d, "ascending") ? d.ascending : void 0,
                    minA: (0, b.u)(d, "minA") ? d.minA : void 0,
                    minB: (0, b.u)(d, "minB") ? d.minB : void 0,
                    maxA: (0, b.u)(d, "maxA") ? d.maxA : void 0,
                    maxB: (0, b.u)(d, "maxB") ? d.maxB : void 0,
                    keyword: (0, b.u)(d, "keyword") ? d.keyword : void 0,
                    value: (0, b.u)(d, "value") ? d.value : void 0,
                    byteValue: (0, b.u)(d, "byteValue") ? d.byteValue : void 0,
                    startDateTime: (0, b.u)(d, "startDateTime") ? new Date(d.startDateTime) : void 0,
                    endDateTime: (0, b.u)(d, "endDateTime") ? new Date(d.endDateTime) : void 0
                } : void 0,
                sortableAudienceType: (0, b.u)(a, "sortableAudienceType") ? a.sortableAudienceType : void 0,
                audienceName: (0, b.u)(a, "audienceName") ? a.audienceName : void 0
            }
        }

        function y(a) {
            var c;
            return null == (c = a) ? c : {
                min: (0, b.u)(c, "min") ? c.min : void 0,
                max: (0, b.u)(c, "max") ? c.max : void 0,
                fallbackField: (0, b.u)(c, "fallbackField") ? c.fallbackField : void 0,
                fallbackMin: (0, b.u)(c, "fallbackMin") ? c.fallbackMin : void 0,
                fallbackMax: (0, b.u)(c, "fallbackMax") ? c.fallbackMax : void 0
            }
        }

        function z(a, c) {
            var d, f, g, h;
            return null == a ? a : {
                libraryQueryOptions: (0, b.u)(a, "libraryQueryOptions") ? null == (d = a.libraryQueryOptions) ? d : e(e({}, null == (f = d) ? f : {
                    contextMatch: (0, b.u)(f, "contextMatch") ? f.contextMatch : void 0,
                    isMultiplicativeSearchEnabled: (0, b.u)(f, "isMultiplicativeSearchEnabled") ? f.isMultiplicativeSearchEnabled : void 0,
                    sortByRankingScore: (0, b.u)(f, "sortByRankingScore") ? x(f.sortByRankingScore) : void 0,
                    customRankingScriptName: (0, b.u)(f, "customRankingScriptName") ? f.customRankingScriptName : void 0,
                    assetAnalysisScores: (0, b.u)(f, "assetAnalysisScores") ? null === f.assetAnalysisScores ? null : (0, b.A)(f.assetAnalysisScores, y) : void 0,
                    assetStats: (0, b.u)(f, "assetStats") ? null === f.assetStats ? null : (0, b.A)(f.assetStats, y) : void 0,
                    excludeModeratedAssets: (0, b.u)(f, "excludeModeratedAssets") ? f.excludeModeratedAssets : void 0,
                    includeOnlyValidCreators: (0, b.u)(f, "includeOnlyValidCreators") ? f.includeOnlyValidCreators : void 0,
                    filterForVisibleAssets: (0, b.u)(f, "filterForVisibleAssets") ? f.filterForVisibleAssets : void 0,
                    includeHumanEvaluationVerifiedOnly: (0, b.u)(f, "includeHumanEvaluationVerifiedOnly") ? f.includeHumanEvaluationVerifiedOnly : void 0,
                    filterOutHumanEvaluationVerifiedMalicious: (0, b.u)(f, "filterOutHumanEvaluationVerifiedMalicious") ? f.filterOutHumanEvaluationVerifiedMalicious : void 0,
                    filterOutLowQualityThumbnails: (0, b.u)(f, "filterOutLowQualityThumbnails") ? f.filterOutLowQualityThumbnails : void 0
                }), null == (g = d) ? g : {
                    contextMatch: (0, b.u)(g, "contextMatch") ? g.contextMatch : void 0,
                    isMultiplicativeSearchEnabled: (0, b.u)(g, "isMultiplicativeSearchEnabled") ? g.isMultiplicativeSearchEnabled : void 0,
                    sortByRankingScore: (0, b.u)(g, "sortByRankingScore") ? x(g.sortByRankingScore) : void 0,
                    customRankingScriptName: (0, b.u)(g, "customRankingScriptName") ? g.customRankingScriptName : void 0,
                    assetAnalysisScores: (0, b.u)(g, "assetAnalysisScores") ? null === g.assetAnalysisScores ? null : (0, b.A)(g.assetAnalysisScores, y) : void 0,
                    assetStats: (0, b.u)(g, "assetStats") ? null === g.assetStats ? null : (0, b.A)(g.assetStats, y) : void 0,
                    excludeModeratedAssets: (0, b.u)(g, "excludeModeratedAssets") ? g.excludeModeratedAssets : void 0,
                    includeOnlyValidCreators: (0, b.u)(g, "includeOnlyValidCreators") ? g.includeOnlyValidCreators : void 0,
                    filterForVisibleAssets: (0, b.u)(g, "filterForVisibleAssets") ? g.filterForVisibleAssets : void 0,
                    includeHumanEvaluationVerifiedOnly: (0, b.u)(g, "includeHumanEvaluationVerifiedOnly") ? g.includeHumanEvaluationVerifiedOnly : void 0,
                    filterOutHumanEvaluationVerifiedMalicious: (0, b.u)(g, "filterOutHumanEvaluationVerifiedMalicious") ? g.filterOutHumanEvaluationVerifiedMalicious : void 0,
                    filterOutLowQualityThumbnails: (0, b.u)(g, "filterOutLowQualityThumbnails") ? g.filterOutLowQualityThumbnails : void 0
                }) : void 0,
                serializedCcsSearchResponseDebugInfo: (0, b.u)(a, "serializedCcsSearchResponseDebugInfo") ? a.serializedCcsSearchResponseDebugInfo : void 0,
                additionalImplData: (0, b.u)(a, "additionalImplData") ? null == (h = a.additionalImplData) ? h : {
                    sNDINFRAALGORITHMNAME: (0, b.u)(h, "SND_INFRA_ALGORITHM_NAME") ? h.SND_INFRA_ALGORITHM_NAME : void 0,
                    sNDINFRABLENDERS: (0, b.u)(h, "SND_INFRA_BLENDERS") ? h.SND_INFRA_BLENDERS : void 0,
                    eLASTICSEARCHEXPLANATIONS: (0, b.u)(h, "ELASTIC_SEARCH_EXPLANATIONS") ? h.ELASTIC_SEARCH_EXPLANATIONS : void 0,
                    eLASTICSEARCHDOCUMENTS: (0, b.u)(h, "ELASTIC_SEARCH_DOCUMENTS") ? h.ELASTIC_SEARCH_DOCUMENTS : void 0
                } : void 0
            }
        }

        function A(a) {
            var c, d;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                debugInfo: (0, b.u)(c, "debugInfo") ? null == (d = c.debugInfo) ? d : {
                    sNDINFRAALGORITHMNAME: (0, b.u)(d, "SND_INFRA_ALGORITHM_NAME") ? d.SND_INFRA_ALGORITHM_NAME : void 0,
                    sNDINFRABLENDERS: (0, b.u)(d, "SND_INFRA_BLENDERS") ? d.SND_INFRA_BLENDERS : void 0,
                    eLASTICSEARCHEXPLANATIONS: (0, b.u)(d, "ELASTIC_SEARCH_EXPLANATIONS") ? d.ELASTIC_SEARCH_EXPLANATIONS : void 0,
                    eLASTICSEARCHDOCUMENTS: (0, b.u)(d, "ELASTIC_SEARCH_DOCUMENTS") ? d.ELASTIC_SEARCH_DOCUMENTS : void 0
                } : void 0,
                searchResultSource: (0, b.u)(c, "searchResultSource") ? c.searchResultSource : void 0
            }
        }

        function B(a, c) {
            return null == a ? a : {
                keyword: (0, b.u)(a, "keyword") ? a.keyword : void 0,
                assetSubTypes: (0, b.u)(a, "assetSubTypes") ? null === a.assetSubTypes ? null : a.assetSubTypes.map(k) : void 0,
                creatorTargetId: (0, b.u)(a, "creatorTargetId") ? a.creatorTargetId : void 0,
                creatorType: (0, b.u)(a, "creatorType") ? a.creatorType : void 0,
                excludeAssetSubTypes: (0, b.u)(a, "excludeAssetSubTypes") ? null === a.excludeAssetSubTypes ? null : a.excludeAssetSubTypes.map(k) : void 0,
                audioTypes: (0, b.u)(a, "audioTypes") ? null === a.audioTypes ? null : a.audioTypes.map(j) : void 0,
                uiSortIntent: (0, b.u)(a, "uiSortIntent") ? a.uiSortIntent : void 0,
                sortDirection: (0, b.u)(a, "sortDirection") ? a.sortDirection : void 0,
                musicChartType: (0, b.u)(a, "musicChartType") ? a.musicChartType : void 0,
                categoryPath: (0, b.u)(a, "categoryPath") ? a.categoryPath : void 0
            }
        }

        function C(a, c) {
            return null == a ? a : {
                assetId: (0, b.u)(a, "assetId") ? a.assetId : void 0,
                backgroundColor: (0, b.u)(a, "backgroundColor") ? a.backgroundColor : void 0
            }
        }

        function D(a) {
            var c;
            return null == (c = a) ? c : {
                name: (0, b.u)(c, "name") ? c.name : void 0,
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0,
                hidden: (0, b.u)(c, "hidden") ? c.hidden : void 0,
                searchKeywords: (0, b.u)(c, "searchKeywords") ? c.searchKeywords : void 0,
                queryParams: (0, b.u)(c, "queryParams") ? B(c.queryParams) : void 0,
                path: (0, b.u)(c, "path") ? c.path : void 0,
                index: (0, b.u)(c, "index") ? c.index : void 0,
                children: (0, b.u)(c, "children") ? null === c.children ? null : (0, b.A)(c.children, D) : void 0,
                childCount: (0, b.u)(c, "childCount") ? c.childCount : void 0,
                thumbnail: (0, b.u)(c, "thumbnail") ? C(c.thumbnail) : void 0,
                categoryPath: (0, b.u)(c, "categoryPath") ? c.categoryPath : void 0
            }
        }

        function E(a) {
            var c, d;
            return null == (c = a) ? c : {
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                subcategory: (0, b.u)(c, "subcategory") ? null == (d = c.subcategory) ? d : {
                    name: (0, b.u)(d, "name") ? d.name : void 0,
                    displayName: (0, b.u)(d, "displayName") ? d.displayName : void 0,
                    hidden: (0, b.u)(d, "hidden") ? d.hidden : void 0,
                    searchKeywords: (0, b.u)(d, "searchKeywords") ? d.searchKeywords : void 0,
                    queryParams: (0, b.u)(d, "queryParams") ? B(d.queryParams) : void 0,
                    path: (0, b.u)(d, "path") ? d.path : void 0,
                    index: (0, b.u)(d, "index") ? d.index : void 0,
                    children: (0, b.u)(d, "children") ? null === d.children ? null : (0, b.A)(d.children, D) : void 0,
                    childCount: (0, b.u)(d, "childCount") ? d.childCount : void 0,
                    thumbnail: (0, b.u)(d, "thumbnail") ? C(d.thumbnail) : void 0,
                    categoryPath: (0, b.u)(d, "categoryPath") ? d.categoryPath : void 0
                } : void 0
            }
        }

        function F(a) {
            var c;
            return null == (c = a) ? c : {
                name: (0, b.u)(c, "name") ? c.name : void 0,
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0,
                overrideCategoryPath: (0, b.u)(c, "overrideCategoryPath") ? c.overrideCategoryPath : void 0,
                categoryPath: (0, b.u)(c, "categoryPath") ? c.categoryPath : void 0
            }
        }

        function G(a) {
            var c;
            return null == (c = a) ? c : {
                name: (0, b.u)(c, "Name") ? c.Name : void 0,
                assetId: (0, b.u)(c, "AssetId") ? c.AssetId : void 0,
                assetVersionId: (0, b.u)(c, "AssetVersionId") ? c.AssetVersionId : void 0,
                creatorName: (0, b.u)(c, "CreatorName") ? c.CreatorName : void 0,
                objectTypes: (0, b.u)(c, "ObjectTypes") ? c.ObjectTypes : void 0
            }
        }

        function H(a) {
            return a
        }

        function I(a, c) {
            var d, e;
            return null == a ? a : {
                nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
                queryFacets: (0, b.u)(a, "queryFacets") ? null == (d = a.queryFacets) ? d : {
                    appliedFacets: (0, b.u)(d, "appliedFacets") ? d.appliedFacets : void 0,
                    availableFacets: (0, b.u)(d, "availableFacets") ? d.availableFacets : void 0
                } : void 0,
                creatorStoreAssets: (0, b.u)(a, "creatorStoreAssets") ? null === a.creatorStoreAssets ? null : a.creatorStoreAssets.map(v) : void 0,
                totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0,
                queryCorrection: (0, b.u)(a, "queryCorrection") ? null == (e = a.queryCorrection) ? e : {
                    suggestedQuery: (0, b.u)(e, "suggestedQuery") ? e.suggestedQuery : void 0
                } : void 0,
                filteredKeyword: (0, b.u)(a, "filteredKeyword") ? a.filteredKeyword : void 0
            }
        }

        function J(a) {
            var c, d, e, f, g, l, m, n, o, p, q, r;
            return null == (c = a) ? c : {
                asset: (0, b.u)(c, "asset") ? null == (d = c.asset) ? d : {
                    audioDetails: (0, b.u)(d, "audioDetails") ? null == (e = d.audioDetails) ? e : {
                        audioType: (0, b.u)(e, "audioType") ? j(e.audioType) : void 0,
                        artist: (0, b.u)(e, "artist") ? e.artist : void 0,
                        title: (0, b.u)(e, "title") ? e.title : void 0,
                        musicAlbum: (0, b.u)(e, "musicAlbum") ? e.musicAlbum : void 0,
                        musicGenre: (0, b.u)(e, "musicGenre") ? e.musicGenre : void 0,
                        soundEffectCategory: (0, b.u)(e, "soundEffectCategory") ? e.soundEffectCategory : void 0,
                        soundEffectSubcategory: (0, b.u)(e, "soundEffectSubcategory") ? e.soundEffectSubcategory : void 0,
                        tags: (0, b.u)(e, "tags") ? e.tags : void 0
                    } : void 0,
                    id: (0, b.u)(d, "id") ? d.id : void 0,
                    name: (0, b.u)(d, "name") ? d.name : void 0,
                    typeId: (0, b.u)(d, "typeId") ? d.typeId : void 0,
                    assetSubTypes: (0, b.u)(d, "assetSubTypes") ? null === d.assetSubTypes ? null : d.assetSubTypes.map(k) : void 0,
                    assetGenres: (0, b.u)(d, "assetGenres") ? d.assetGenres : void 0,
                    isEndorsed: (0, b.u)(d, "isEndorsed") ? d.isEndorsed : void 0,
                    description: (0, b.u)(d, "description") ? d.description : void 0,
                    duration: (0, b.u)(d, "duration") ? d.duration : void 0,
                    hasScripts: (0, b.u)(d, "hasScripts") ? d.hasScripts : void 0,
                    scriptCount: (0, b.u)(d, "scriptCount") ? d.scriptCount : void 0,
                    createdUtc: (0, b.u)(d, "createdUtc") ? null === d.createdUtc ? null : new Date(d.createdUtc) : void 0,
                    updatedUtc: (0, b.u)(d, "updatedUtc") ? null === d.updatedUtc ? null : new Date(d.updatedUtc) : void 0,
                    creatingUniverseId: (0, b.u)(d, "creatingUniverseId") ? d.creatingUniverseId : void 0,
                    isAssetHashApproved: (0, b.u)(d, "isAssetHashApproved") ? d.isAssetHashApproved : void 0,
                    visibilityStatus: (0, b.u)(d, "visibilityStatus") ? d.visibilityStatus : void 0,
                    socialLinks: (0, b.u)(d, "socialLinks") ? null === d.socialLinks ? null : d.socialLinks.map(i) : void 0,
                    meshId: (0, b.u)(d, "meshId") ? d.meshId : void 0,
                    textureId: (0, b.u)(d, "textureId") ? d.textureId : void 0,
                    modelTechnicalDetails: (0, b.u)(d, "modelTechnicalDetails") ? null == (f = d.modelTechnicalDetails) ? f : {
                        objectMeshSummary: (0, b.u)(f, "objectMeshSummary") ? null == (g = f.objectMeshSummary) ? g : {
                            triangles: (0, b.u)(g, "triangles") ? g.triangles : void 0,
                            vertices: (0, b.u)(g, "vertices") ? g.vertices : void 0
                        } : void 0,
                        instanceCounts: (0, b.u)(f, "instanceCounts") ? null == (l = f.instanceCounts) ? l : {
                            script: (0, b.u)(l, "script") ? l.script : void 0,
                            meshPart: (0, b.u)(l, "meshPart") ? l.meshPart : void 0,
                            animation: (0, b.u)(l, "animation") ? l.animation : void 0,
                            decal: (0, b.u)(l, "decal") ? l.decal : void 0,
                            audio: (0, b.u)(l, "audio") ? l.audio : void 0,
                            tool: (0, b.u)(l, "tool") ? l.tool : void 0
                        } : void 0
                    } : void 0,
                    previewAssets: (0, b.u)(d, "previewAssets") ? h(d.previewAssets) : void 0,
                    categoryPath: (0, b.u)(d, "categoryPath") ? d.categoryPath : void 0,
                    capabilities: (0, b.u)(d, "capabilities") ? null == (m = d.capabilities) ? m : {
                        shouldSandbox: (0, b.u)(m, "shouldSandbox") ? m.shouldSandbox : void 0
                    } : void 0,
                    objectTypes: (0, b.u)(d, "objectTypes") ? d.objectTypes : void 0
                } : void 0,
                creator: (0, b.u)(c, "creator") ? null == (n = c.creator) ? n : {
                    id: (0, b.u)(n, "id") ? n.id : void 0,
                    name: (0, b.u)(n, "name") ? n.name : void 0,
                    type: (0, b.u)(n, "type") ? n.type : void 0,
                    isVerifiedCreator: (0, b.u)(n, "isVerifiedCreator") ? n.isVerifiedCreator : void 0,
                    latestGroupUpdaterUserId: (0, b.u)(n, "latestGroupUpdaterUserId") ? n.latestGroupUpdaterUserId : void 0,
                    latestGroupUpdaterUserName: (0, b.u)(n, "latestGroupUpdaterUserName") ? n.latestGroupUpdaterUserName : void 0
                } : void 0,
                voting: (0, b.u)(c, "voting") ? null == (o = c.voting) ? o : {
                    showVotes: (0, b.u)(o, "showVotes") ? o.showVotes : void 0,
                    upVotes: (0, b.u)(o, "upVotes") ? o.upVotes : void 0,
                    downVotes: (0, b.u)(o, "downVotes") ? o.downVotes : void 0,
                    canVote: (0, b.u)(o, "canVote") ? o.canVote : void 0,
                    userVote: (0, b.u)(o, "userVote") ? o.userVote : void 0,
                    hasVoted: (0, b.u)(o, "hasVoted") ? o.hasVoted : void 0,
                    voteCount: (0, b.u)(o, "voteCount") ? o.voteCount : void 0,
                    upVotePercent: (0, b.u)(o, "upVotePercent") ? o.upVotePercent : void 0
                } : void 0,
                product: (0, b.u)(c, "product") ? null == (p = c.product) ? p : {
                    productId: (0, b.u)(p, "productId") ? p.productId : void 0,
                    price: (0, b.u)(p, "price") ? p.price : void 0,
                    isForSaleOrIsPublicDomain: (0, b.u)(p, "isForSaleOrIsPublicDomain") ? p.isForSaleOrIsPublicDomain : void 0
                } : void 0,
                fiatProduct: (0, b.u)(c, "fiatProduct") ? null == (q = c.fiatProduct) ? q : {
                    purchasePrice: (0, b.u)(q, "purchasePrice") ? null == (r = q.purchasePrice) ? r : {
                        currencyCode: (0, b.u)(r, "currencyCode") ? r.currencyCode : void 0,
                        quantity: (0, b.u)(r, "quantity") ? s(r.quantity) : void 0
                    } : void 0,
                    published: (0, b.u)(q, "published") ? q.published : void 0,
                    purchasable: (0, b.u)(q, "purchasable") ? q.purchasable : void 0,
                    isFree: (0, b.u)(q, "isFree") ? q.isFree : void 0
                } : void 0
            }
        }

        function K(a, c) {
            var d, e;
            return null == a ? a : {
                totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0,
                filteredKeyword: (0, b.u)(a, "filteredKeyword") ? a.filteredKeyword : void 0,
                searchDebugInfo: (0, b.u)(a, "searchDebugInfo") ? z(a.searchDebugInfo) : void 0,
                spellCheckerResult: (0, b.u)(a, "spellCheckerResult") ? null == (d = a.spellCheckerResult) ? d : {
                    correctionState: (0, b.u)(d, "correctionState") ? d.correctionState : void 0,
                    correctedQuery: (0, b.u)(d, "correctedQuery") ? d.correctedQuery : void 0,
                    userQuery: (0, b.u)(d, "userQuery") ? d.userQuery : void 0
                } : void 0,
                queryFacets: (0, b.u)(a, "queryFacets") ? null == (e = a.queryFacets) ? e : {
                    appliedFacets: (0, b.u)(e, "appliedFacets") ? e.appliedFacets : void 0,
                    availableFacets: (0, b.u)(e, "availableFacets") ? e.availableFacets : void 0
                } : void 0,
                imageSearchStatus: (0, b.u)(a, "imageSearchStatus") ? a.imageSearchStatus : void 0,
                previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(A) : void 0
            }
        }
        var L = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.frontendFlagsGetAllUserSettingsRaw = function(a) {
                    return f(this, void 0, void 0, function() {
                        var c, d, e;
                        return g(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/frontend-flags/user-settings",
                                        schemaPath: "/v1/frontend-flags/user-settings",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, a)];
                                case 1:
                                    return e = f.sent(), [2, new b.H(e, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsGetAllUserSettings = function(a) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.frontendFlagsGetAllUserSettingsRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsGetUserSettingRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.featureKey || void 0 === a.featureKey) throw new b.w("featureKey", "Required parameter requestParameters.featureKey was null or undefined when calling frontendFlagsGetUserSetting.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/frontend-flags/user-settings/{featureKey}".replace("{".concat("featureKey", "}"), encodeURIComponent(String(a.featureKey))),
                                        schemaPath: "/v1/frontend-flags/user-settings/{featureKey}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            featureKey: (0, b.u)(a, "featureKey") ? a.featureKey : void 0,
                                            value: (0, b.u)(a, "value") ? a.value : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsGetUserSetting = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.frontendFlagsGetUserSettingRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsGetValuesRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, a.flags && (d.flags = a.flags), e = {}, [4, this.request({
                                        path: "/v1/frontend-flags/values",
                                        schemaPath: "/v1/frontend-flags/values",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsGetValues = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.frontendFlagsGetValuesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsSetUserSettingRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.featureKey || void 0 === a.featureKey) throw new b.w("featureKey", "Required parameter requestParameters.featureKey was null or undefined when calling frontendFlagsSetUserSetting.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/frontend-flags/user-settings/{featureKey}".replace("{".concat("featureKey", "}"), encodeURIComponent(String(a.featureKey))),
                                        schemaPath: "/v1/frontend-flags/user-settings/{featureKey}",
                                        method: "PUT",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                value: a.value
                                            }
                                        }(a.updateUserSettingRequest)
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.V(f)]
                            }
                        })
                    })
                }, c.prototype.frontendFlagsSetUserSetting = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.frontendFlagsSetUserSettingRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, c
            }(b._),
            M = (function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                d(c, a), c.prototype.homeGetAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling homeGetAssets.");
                                    if (null === a.section || void 0 === a.section) throw new b.w("section", "Required parameter requestParameters.section was null or undefined when calling homeGetAssets.");
                                    return d = {}, void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.locale && (d.locale = a.locale), void 0 !== a.placeId && (d.placeId = a.placeId), void 0 !== a.assetsInCameraVicinity && (d.assetsInCameraVicinity = a.assetsInCameraVicinity), void 0 !== a.assetsInCameraViewport && (d.assetsInCameraViewport = a.assetsInCameraViewport), void 0 !== a.minPriceInCents && (d.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (d.maxPriceInCents = a.maxPriceInCents), a.includedInstanceTypes && (d.includedInstanceTypes = a.includedInstanceTypes), e = {}, [4, this.request({
                                        path: "/v1/home/{assetType}/section/{section}/assets".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))).replace("{".concat("section", "}"), encodeURIComponent(String(a.section))),
                                        schemaPath: "/v1/home/{assetType}/section/{section}/assets",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0,
                                            searchDebugInfo: (0, b.u)(a, "searchDebugInfo") ? z(a.searchDebugInfo) : void 0,
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(A) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.homeGetAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.homeGetAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.homeGetAssetsV2Raw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling homeGetAssetsV2.");
                                    if (null === a.section || void 0 === a.section) throw new b.w("section", "Required parameter requestParameters.section was null or undefined when calling homeGetAssetsV2.");
                                    return d = {}, void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.locale && (d.locale = a.locale), void 0 !== a.placeId && (d.placeId = a.placeId), void 0 !== a.assetsInCameraVicinity && (d.assetsInCameraVicinity = a.assetsInCameraVicinity), void 0 !== a.assetsInCameraViewport && (d.assetsInCameraViewport = a.assetsInCameraViewport), void 0 !== a.minPriceInCents && (d.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (d.maxPriceInCents = a.maxPriceInCents), a.includedInstanceTypes && (d.includedInstanceTypes = a.includedInstanceTypes), e = {}, [4, this.request({
                                        path: "/v2/home/{assetType}/section/{section}/assets".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))).replace("{".concat("section", "}"), encodeURIComponent(String(a.section))),
                                        schemaPath: "/v2/home/{assetType}/section/{section}/assets",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
                                            creatorStoreAssets: (0, b.u)(a, "creatorStoreAssets") ? null === a.creatorStoreAssets ? null : a.creatorStoreAssets.map(v) : void 0,
                                            totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.homeGetAssetsV2 = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.homeGetAssetsV2Raw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.homeGetConfigurationRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling homeGetConfiguration.");
                                    return d = {}, void 0 !== a.locale && (d.locale = a.locale), void 0 !== a.placeId && (d.placeId = a.placeId), e = {}, [4, this.request({
                                        path: "/v1/home/{assetType}/configuration".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/home/{assetType}/configuration",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            sections: (0, b.u)(a, "sections") ? null === a.sections ? null : a.sections.map(E) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.homeGetConfiguration = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.homeGetConfigurationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.homeGetConfigurationV2Raw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.locale && (d.locale = a.locale), void 0 !== a.placeId && (d.placeId = a.placeId), e = {}, [4, this.request({
                                        path: "/v2/home/configuration",
                                        schemaPath: "/v2/home/configuration",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return function a(c) {
                                            var d, e, f, g;
                                            return null == (d = c) ? d : {
                                                displayName: (0, b.u)(d, "displayName") ? d.displayName : void 0,
                                                categoryPath: (0, b.u)(d, "categoryPath") ? d.categoryPath : void 0,
                                                layout: (0, b.u)(d, "layout") ? d.layout : void 0,
                                                showChildCategoryRow: (0, b.u)(d, "showChildCategoryRow") ? d.showChildCategoryRow : void 0,
                                                swimlanes: (0, b.u)(d, "swimlanes") ? null === d.swimlanes ? null : d.swimlanes.map(F) : void 0,
                                                defaultGrid: (0, b.u)(d, "defaultGrid") ? null == (e = d.defaultGrid) ? e : {
                                                    swimlane: (0, b.u)(e, "swimlane") ? null == (f = e.swimlane) ? f : {
                                                        name: (0, b.u)(f, "name") ? f.name : void 0,
                                                        displayName: (0, b.u)(f, "displayName") ? f.displayName : void 0,
                                                        overrideCategoryPath: (0, b.u)(f, "overrideCategoryPath") ? f.overrideCategoryPath : void 0,
                                                        categoryPath: (0, b.u)(f, "categoryPath") ? f.categoryPath : void 0
                                                    } : void 0,
                                                    categoryPath: (0, b.u)(e, "categoryPath") ? e.categoryPath : void 0
                                                } : void 0,
                                                children: (0, b.u)(d, "children") ? null === d.children ? null : d.children.map(a) : void 0,
                                                thumbnail: (0, b.u)(d, "thumbnail") ? null == (g = d.thumbnail) ? g : {
                                                    assetId: (0, b.u)(g, "assetId") ? g.assetId : void 0,
                                                    backgroundColor: (0, b.u)(g, "backgroundColor") ? g.backgroundColor : void 0
                                                } : void 0
                                            }
                                        }(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.homeGetConfigurationV2 = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.homeGetConfigurationV2Raw(a, b)];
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
                d(c, a), c.prototype.savesBulkDeleteSavesRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/saves:bulkDelete",
                                        schemaPath: "/v1/saves:bulkDelete",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                targets: null === a.targets ? null : a.targets.map(m)
                                            }
                                        }(a.bulkDeleteSavesRequest)
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            deletedCount: (0, b.u)(a, "deletedCount") ? a.deletedCount : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.savesBulkDeleteSaves = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.savesBulkDeleteSavesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.savesCreateSaveRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/saves",
                                        schemaPath: "/v1/saves",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                targetType: a.targetType,
                                                targetId: a.targetId,
                                                collectionName: a.collectionName
                                            }
                                        }(a.createSaveRequest)
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.V(f)]
                            }
                        })
                    })
                }, c.prototype.savesCreateSave = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.savesCreateSaveRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, c.prototype.savesDeleteSaveRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.targetType && (d.targetType = a.targetType), void 0 !== a.targetId && (d.targetId = a.targetId), void 0 !== a.collectionName && (d.collectionName = a.collectionName), e = {}, [4, this.request({
                                        path: "/v1/saves",
                                        schemaPath: "/v1/saves",
                                        method: "DELETE",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.V(f)]
                            }
                        })
                    })
                }, c.prototype.savesDeleteSave = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.savesDeleteSaveRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, c.prototype.savesGetSavesRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.targetType && (d.targetType = a.targetType), void 0 !== a.targetId && (d.targetId = a.targetId), void 0 !== a.collectionName && (d.collectionName = a.collectionName), void 0 !== a.sortBy && (d.sortBy = a.sortBy), void 0 !== a.sortDirection && (d.sortDirection = a.sortDirection), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.page && (d.page = a.page), void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.hideOwnedAssets && (d.hideOwnedAssets = a.hideOwnedAssets), e = {}, [4, this.request({
                                        path: "/v1/saves",
                                        schemaPath: "/v1/saves",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            totalCount: a.totalCount,
                                            saves: null === a.saves ? null : a.saves.map(w)
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.savesGetSaves = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.savesGetSavesRaw(a, b)];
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
                return d(c, a), c.prototype.toolboxGetAssetDetailsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling toolboxGetAssetDetails.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v2/assets/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v2/assets/{id}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return v(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetAssetDetails = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetAssetDetailsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetAudioRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.minDuration && (d.minDuration = a.minDuration), void 0 !== a.maxDuration && (d.maxDuration = a.maxDuration), void 0 !== a.sortDirection && (d.sortDirection = a.sortDirection), void 0 !== a.artist && (d.artist = a.artist), void 0 !== a.album && (d.album = a.album), a.audioTypes && (d.audioTypes = a.audioTypes), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), e = {}, [4, this.request({
                                        path: "/v1/audio",
                                        schemaPath: "/v1/audio",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetAudio = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetAudioRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetCreationAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.ownerId || void 0 === a.ownerId) throw new b.w("ownerId", "Required parameter requestParameters.ownerId was null or undefined when calling toolboxGetCreationAssets.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetCreationAssets.");
                                    return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.separateModelsAndPackages && (d.separateModelsAndPackages = a.separateModelsAndPackages), void 0 !== a.includeSharedAssets && (d.includeSharedAssets = a.includeSharedAssets), e = {}, [4, this.request({
                                        path: "/v1/creations/group/{ownerId}/{assetType}".replace("{".concat("ownerId", "}"), encodeURIComponent(String(a.ownerId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/creations/group/{ownerId}/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetCreationAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetCreationAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetCreatorInsightsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetCreatorInsights.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/insights/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/insights/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return a.map(n)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetCreatorInsights = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetCreatorInsightsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetDecalsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), e = {}, [4, this.request({
                                        path: "/v1/decals",
                                        schemaPath: "/v1/decals",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetDecals = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetDecalsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetInventoryAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetInventoryAssets.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetInventoryAssets.");
                                    return d = {}, void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), a.creatorTargetIds && (d.creatorTargetIds = a.creatorTargetIds), a.groupTargetIds && (d.groupTargetIds = a.groupTargetIds), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.excludeGroupCreations && (d.excludeGroupCreations = a.excludeGroupCreations), void 0 !== a.allPackagesAndModels && (d.allPackagesAndModels = a.allPackagesAndModels), e = {}, [4, this.request({
                                        path: "/v1/inventory/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/inventory/user/{userId}/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetInventoryAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetInventoryAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetItemsDetailsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.assetIds && (d.assetIds = a.assetIds), e = {}, [4, this.request({
                                        path: "/v1/items/details",
                                        schemaPath: "/v1/items/details",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(J) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetItemsDetails = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetItemsDetailsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetLegacyInsertServiceFreeAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetLegacyInsertServiceFreeAssets.");
                                    return d = {}, void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), e = {}, [4, this.request({
                                        path: "/v1/legacy-insert-service/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/legacy-insert-service/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            totalCount: (0, b.u)(a, "TotalCount") ? a.TotalCount : void 0,
                                            currentStartIndex: (0, b.u)(a, "CurrentStartIndex") ? a.CurrentStartIndex : void 0,
                                            results: (0, b.u)(a, "Results") ? null === a.Results ? null : a.Results.map(G) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetLegacyInsertServiceFreeAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetLegacyInsertServiceFreeAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetMarketplaceAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetMarketplaceAssets.");
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), a.assetSubTypes && (d.assetSubTypes = a.assetSubTypes), a.excludeAssetSubTypes && (d.excludeAssetSubTypes = a.excludeAssetSubTypes), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.minDuration && (d.minDuration = a.minDuration), void 0 !== a.maxDuration && (d.maxDuration = a.maxDuration), void 0 !== a.sortDirection && (d.sortDirection = a.sortDirection), void 0 !== a.artist && (d.artist = a.artist), void 0 !== a.album && (d.album = a.album), a.audioTypes && (d.audioTypes = a.audioTypes), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (d.searchSource = a.searchSource), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), void 0 !== a.categoryPath && (d.categoryPath = a.categoryPath), void 0 !== a.minPriceInCents && (d.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (d.maxPriceInCents = a.maxPriceInCents), a.includedInstanceTypes && (d.includedInstanceTypes = a.includedInstanceTypes), void 0 !== a.includeAllPublishedAssets && (d.includeAllPublishedAssets = a.includeAllPublishedAssets), void 0 !== a.musicChartType && (d.musicChartType = a.musicChartType), e = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                        path: "/v1/marketplace/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/marketplace/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetMarketplaceAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetMarketplaceAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetMarketplaceAssetsV2Raw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f, h;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetMarketplaceAssetsV2.");
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), a.assetSubTypes && (d.assetSubTypes = a.assetSubTypes), a.excludeAssetSubTypes && (d.excludeAssetSubTypes = a.excludeAssetSubTypes), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.minDuration && (d.minDuration = a.minDuration), void 0 !== a.maxDuration && (d.maxDuration = a.maxDuration), void 0 !== a.sortDirection && (d.sortDirection = a.sortDirection), void 0 !== a.artist && (d.artist = a.artist), void 0 !== a.album && (d.album = a.album), a.audioTypes && (d.audioTypes = a.audioTypes), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (d.searchSource = a.searchSource), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), e = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), f = (0, b.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.image && f.append("image", a.image), [4, this.request({
                                        path: "/v1/marketplace/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/marketplace/{assetType}",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: f
                                    }, c)];
                                case 1:
                                    return h = g.sent(), [2, new b.H(h, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetMarketplaceAssetsV2 = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetMarketplaceAssetsV2Raw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetMeshesRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), e = {}, [4, this.request({
                                        path: "/v1/meshes",
                                        schemaPath: "/v1/meshes",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetMeshes = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetMeshesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetModelsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), a.assetSubTypes && (d.assetSubTypes = a.assetSubTypes), a.excludeAssetSubTypes && (d.excludeAssetSubTypes = a.excludeAssetSubTypes), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (d.searchSource = a.searchSource), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), void 0 !== a.minPriceInCents && (d.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (d.maxPriceInCents = a.maxPriceInCents), a.modelInstanceTypeFilter && (d.modelInstanceTypeFilter = a.modelInstanceTypeFilter), e = {}, [4, this.request({
                                        path: "/v1/models",
                                        schemaPath: "/v1/models",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetModels = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetModelsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetPluginsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (d.searchSource = a.searchSource), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), void 0 !== a.minPriceInCents && (d.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (d.maxPriceInCents = a.maxPriceInCents), e = {}, [4, this.request({
                                        path: "/v1/plugins",
                                        schemaPath: "/v1/plugins",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetPlugins = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetPluginsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetRecentAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetRecentAssets.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetRecentAssets.");
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), e = {}, [4, this.request({
                                        path: "/v1/recent/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/recent/user/{userId}/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetRecentAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetRecentAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetUserCreationAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetUserCreationAssets.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetUserCreationAssets.");
                                    return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.separateModelsAndPackages && (d.separateModelsAndPackages = a.separateModelsAndPackages), e = {}, [4, this.request({
                                        path: "/v1/creations/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/creations/user/{userId}/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetUserCreationAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetUserCreationAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetUserFavoriteAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetUserFavoriteAssets.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetUserFavoriteAssets.");
                                    return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.isPrevious && (d.isPrevious = a.isPrevious), e = {}, [4, this.request({
                                        path: "/v1/favorites/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                        schemaPath: "/v1/favorites/user/{userId}/{assetType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(v) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetUserFavoriteAssets = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetUserFavoriteAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetVideosRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (d.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (d.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (d.querySource = a.querySource), void 0 !== a.originalUserQuery && (d.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (d.originalCorrection = a.originalCorrection), a.facets && (d.facets = a.facets), e = {}, [4, this.request({
                                        path: "/v1/videos",
                                        schemaPath: "/v1/videos",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return K(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetVideos = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetVideosRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxGetVoteRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling toolboxGetVote.");
                                    if (null === a.assetType || void 0 === a.assetType) throw new b.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetVote.");
                                    return d = {}, void 0 !== a.assetId && (d.assetId = a.assetId), void 0 !== a.assetType && (d.assetType = a.assetType), e = {}, [4, this.request({
                                        path: "/v1/voting/vote",
                                        schemaPath: "/v1/voting/vote",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return null == a ? a : {
                                            userVote: (0, b.u)(a, "userVote") ? a.userVote : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxGetVote = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxGetVoteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxInsertAssetRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling toolboxInsertAsset.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/insert/asset/{assetId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/insert/asset/{assetId}",
                                        method: "POST",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.V(f)]
                            }
                        })
                    })
                }, c.prototype.toolboxInsertAsset = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxInsertAssetRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, c.prototype.toolboxSearchCreatorStoreAssetsRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v2/assets:search",
                                        schemaPath: "/v2/assets:search",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                searchCategoryType: a.searchCategoryType,
                                                query: a.query,
                                                image: a.image,
                                                userId: a.userId,
                                                groupId: a.groupId,
                                                pageToken: a.pageToken,
                                                pageNumber: a.pageNumber,
                                                maxPageSize: a.maxPageSize,
                                                sortDirection: a.sortDirection,
                                                sortCategory: a.sortCategory,
                                                includeOnlyVerifiedCreators: a.includeOnlyVerifiedCreators,
                                                minPriceCents: a.minPriceCents,
                                                maxPriceCents: a.maxPriceCents,
                                                facets: a.facets,
                                                tags: a.tags,
                                                categoryPath: a.categoryPath,
                                                swimlane: a.swimlane,
                                                searchView: a.searchView,
                                                audioSearchFilters: function(a) {
                                                    if (void 0 !== a) return null === a ? null : {
                                                        audioTypes: void 0 === a.audioTypes ? void 0 : null === a.audioTypes ? null : a.audioTypes.map(l),
                                                        minDurationSeconds: a.minDurationSeconds,
                                                        maxDurationSeconds: a.maxDurationSeconds,
                                                        artist: a.artist,
                                                        album: a.album,
                                                        musicChartType: a.musicChartType
                                                    }
                                                }(a.audioSearchFilters),
                                                modelSearchFilters: function(a) {
                                                    if (void 0 !== a) return null === a ? null : {
                                                        includedSubTypes: void 0 === a.includedSubTypes ? void 0 : null === a.includedSubTypes ? null : a.includedSubTypes.map(p),
                                                        excludedSubTypes: void 0 === a.excludedSubTypes ? void 0 : null === a.excludedSubTypes ? null : a.excludedSubTypes.map(p),
                                                        includedInstanceTypes: void 0 === a.includedInstanceTypes ? void 0 : null === a.includedInstanceTypes ? null : a.includedInstanceTypes.map(H)
                                                    }
                                                }(a.modelSearchFilters)
                                            }
                                        }(a.searchCreatorStoreAssetsRequest)
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return I(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxSearchCreatorStoreAssets = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxSearchCreatorStoreAssetsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.toolboxSearchCreatorStoreAssetsDeprecatedRaw = function(a, c) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.searchCategoryType && (d.searchCategoryType = a.searchCategoryType), void 0 !== a.query && (d.query = a.query), a.modelSubTypes && (d.modelSubTypes = a.modelSubTypes), a.excludedModelSubTypes && (d.excludedModelSubTypes = a.excludedModelSubTypes), void 0 !== a.creator && (d.creator = a.creator), void 0 !== a.userId && (d.userId = a.userId), void 0 !== a.groupId && (d.groupId = a.groupId), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.pageNumber && (d.pageNumber = a.pageNumber), void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.sortDirection && (d.sortDirection = a.sortDirection), void 0 !== a.sortCategory && (d.sortCategory = a.sortCategory), void 0 !== a.audioMinDurationSeconds && (d.audioMinDurationSeconds = a.audioMinDurationSeconds), void 0 !== a.audioMaxDurationSeconds && (d.audioMaxDurationSeconds = a.audioMaxDurationSeconds), void 0 !== a.audioArtist && (d.audioArtist = a.audioArtist), void 0 !== a.audioAlbum && (d.audioAlbum = a.audioAlbum), a.audioTypes && (d.audioTypes = a.audioTypes), a.includedInstanceTypes && (d.includedInstanceTypes = a.includedInstanceTypes), void 0 !== a.includeOnlyVerifiedCreators && (d.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.minPriceCents && (d.minPriceCents = a.minPriceCents), void 0 !== a.maxPriceCents && (d.maxPriceCents = a.maxPriceCents), a.facets && (d.facets = a.facets), a.tags && (d.tags = a.tags), void 0 !== a.categoryPath && (d.categoryPath = a.categoryPath), void 0 !== a.searchView && (d.searchView = a.searchView), void 0 !== a.musicChartType && (d.musicChartType = a.musicChartType), void 0 !== a.swimlane && (d.swimlane = a.swimlane), e = {}, [4, this.request({
                                        path: "/v2/assets:search",
                                        schemaPath: "/v2/assets:search",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return f = g.sent(), [2, new b.H(f, function(a) {
                                        return I(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.toolboxSearchCreatorStoreAssetsDeprecated = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.toolboxSearchCreatorStoreAssetsDeprecatedRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._));
        a.s(["C", 0, {
            Audio: 3,
            Model: 10,
            Decal: 13,
            Animation: 24,
            Plugin: 38,
            MeshPart: 40,
            Video: 62,
            FontFamily: 73,
            Music: 300,
            SoundEffect: 301,
            UnknownAudio: 302,
            Package: 1001,
            SharedPackage: 1002
        }, "U", 0, {
            Music: "Music",
            SoundEffect: "SoundEffect",
            Unknown: "Unknown"
        }, "e", 0, M, "g", 0, {
            Invalid: "Invalid",
            Ad: "Ad",
            MaterialPack: "MaterialPack",
            Package: "Package"
        }, "k", 0, L, "o", 0, {
            Unavailable: 0,
            Visible: 1,
            Hidden: 2,
            Unlisted: 3
        }, "v", 0, {
            LOW: 0,
            MEDIUM: 1,
            HIGH: 2
        }])
    }, 119172, 130778, a => {
        var b, c = a.i(307529),
            d = a.i(927868),
            e = a.i(692587);
        let f = "AvatarItems",
            g = "".concat(f, "-"),
            h = c.f.HairAccessory;

        function i(a) {
            var b;
            let c = (0, e.d)(a);
            return c === f || null != (b = null == c ? void 0 : c.startsWith(g)) && b
        }

        function j(a) {
            let b = (0, e.d)(a);
            if (void 0 === b || !b.startsWith(g)) return;
            let c = b.slice(g.length);
            return c.length > 0 ? c : void 0
        }

        function k(a) {
            if (!i(a)) return !1;
            let b = j(a);
            return void 0 === b || "all" === b
        }

        function l(a) {
            return "Recents" === (0, e.d)(a) || "recents" === j(a)
        }
        let m = "looks";
        a.s(["C", 0, j, "K", 0, h, "X", 0, "all", "Y", 0, k, "Z", 0, function(a) {
            return j(a) === m
        }, "a", 0, f, "c", 0, function(a) {
            return a ? "".concat(g).concat(a) : f
        }, "e", 0, function(a) {
            return k(a) ? c.f.AllCatalogAsset : h
        }, "q", 0, l, "w", 0, m, "z", 0, i], 130778);
        var n = ((b = {}).Experiences = "experiences", b.ShareLinks = "share-links", b.AvatarItems = "avatar-items", b.DevelopmentItems = "development-items", b.Moments = "moments", b.Requests = "requests", b);
        let o = "/dashboard/creations",
            p = {
                experiences: o,
                "share-links": "".concat(o, "/share-links"),
                "avatar-items": "".concat(o, "/avatar-items"),
                "development-items": "".concat(o, "/development-items"),
                moments: "".concat(o, "/moments"),
                requests: "".concat(o, "/requests")
            };
        Object.values(p);
        let q = {
                experiences: c.f.Place,
                "share-links": c.f.ShareLink,
                "avatar-items": c.f.TShirt,
                "development-items": c.f.Decal,
                moments: c.f.Moments,
                requests: c.f.AssetPermissionRequests
            },
            r = Object.values(n),
            s = new Map(r.map(a => [q[a], a])),
            t = {
                experiences: [c.f.Place, c.f.MyExperiences, c.f.SharedExperiences],
                "share-links": [c.f.ShareLink],
                "avatar-items": [c.f.TShirt, c.f.Hat, c.f.HairAccessory, c.f.TShirtAccessory, c.f.EyeMakeup, c.f.AvatarBackground, c.f.AvatarLooks, c.f.Showcase, c.f.EmoteAnimation, c.f.AllCatalogAsset],
                "development-items": [c.f.Decal, c.f.Image, c.f.Audio, c.f.Model, c.f.Mesh, c.f.MeshPart, c.f.Plugin, c.f.Animation, c.f.Video, c.f.TextDocument, c.f.Voice],
                moments: [c.f.Moments],
                requests: [c.f.AssetPermissionRequests]
            },
            u = new Map(r.flatMap(a => t[a].map(b => [b, a])));

        function v(a) {
            let b = (0, e.d)(a);
            if (void 0 !== b) return i(b) || l(b) ? "avatar-items" : (0, d.s)(c.f, b) ? u.get(b) : void 0
        }
        let w = {
            experiences: {},
            "share-links": {},
            "avatar-items": {
                activeTab: f,
                filterIndex: 0
            },
            "development-items": {
                activeTab: c.f.Model,
                inventoryAssetTypes: "All"
            },
            moments: {},
            requests: {}
        };

        function x(a) {
            return w[a]
        }
        let y = a => {
            let b = new URLSearchParams;
            return Object.entries(a).forEach(a => {
                let [c, d] = a;
                void 0 !== d && "" !== d && b.set(c, String(d))
            }), b.toString()
        };
        a.s(["C", 0, function(a, b) {
            let c = y({
                    groupId: b,
                    ...x(a)
                }),
                d = p[a];
            return c ? "".concat(d, "?").concat(c) : d
        }, "O", 0, function(a) {
            let b = x(a).activeTab;
            return void 0 !== b ? String(b) : "experiences" === a ? void 0 : q[a]
        }, "R", 0, n, "_", 0, function(a) {
            var b;
            return null != (b = s.get(a)) ? b : "experiences"
        }, "b", 0, p, "f", 0, x, "h", 0, function(a) {
            let b = a && a.length > 1 && a.endsWith("/") ? a.slice(0, -1) : a;
            return r.find(a => p[a] === b)
        }, "i", 0, q, "n", 0, v, "p", 0, o, "q", 0, function() {
            var a;
            let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                c = void 0 === b.activeTab ? void 0 : String(b.activeTab),
                d = null != (a = v(c)) ? a : "experiences",
                e = y("experiences" !== d && void 0 === x(d).activeTab && c === q[d] ? {
                    ...b,
                    activeTab: void 0
                } : b),
                f = p[d];
            return e ? "".concat(f, "?").concat(e) : f
        }], 119172)
    }, 726474, a => {
        var b = a.i(894432),
            c = a.i(119172),
            d = a.i(307529),
            e = a.i(251622);
        let f = "".concat("https://create.roblox.com", "/store"),
            g = "".concat("https://create.roblox.com", "/docs"),
            h = {
                [b.C.Model]: "models",
                [b.C.Plugin]: "plugins",
                [b.C.Audio]: "audio",
                [b.C.FontFamily]: "fonts",
                [b.C.Decal]: "decals",
                [b.C.MeshPart]: "meshParts",
                [b.C.Video]: "videos",
                [b.C.Animation]: "",
                [b.C.Music]: "",
                [b.C.SoundEffect]: "",
                [b.C.UnknownAudio]: "",
                [b.C.Package]: "",
                [b.C.SharedPackage]: ""
            },
            i = (a, b) => "/dashboard/creations/experiences/".concat(a).concat(b ? "/observability" : "", "/server-management"),
            j = /^\.{1,2}$/,
            k = /^(?:%2E){1,2}$/i,
            l = a => j.test(a) ? a.replaceAll(".", "%252E") : encodeURIComponent(a),
            m = {
                getUrl: (a, b, d) => (0, c.q)({
                    groupId: a || void 0,
                    assetType: b,
                    activeTab: d || void 0
                }),
                getConfigureItemUrl: (a, b) => {
                    switch (b) {
                        case e.U.Game:
                            return m.getConfigureExperienceUrl(a);
                        case e.U.Bundle:
                            return m.getConfigureBundlePath(a);
                        case e.U.CatalogAsset:
                            return m.getConfigureAvatarItemsUrl(a);
                        default:
                            throw Error("Unsupported item type ".concat(String(b)))
                    }
                },
                getExperienceOverviewUrl: a => "/dashboard/creations/experiences/".concat(a, "/overview"),
                getConfigureBundlePath: a => "/dashboard/creations/bundle/".concat(a, "/configure"),
                getConfigureExperienceUrl: a => "/dashboard/creations/experiences/".concat(a, "/configure"),
                getExperienceEventsUrl: a => "/dashboard/creations/experiences/".concat(a, "/events"),
                configureCreatorStoreItemBasePath: "/dashboard/creations/store/",
                getConfigureCreatorStoreItemUrl: a => "".concat(m.configureCreatorStoreItemBasePath).concat(a, "/configure"),
                getConfigureAvatarItemsUrl: a => "/dashboard/creations/catalog/".concat(a, "/configure"),
                getConfigureDeveloperProductUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/developer-products/").concat(b, "/configure"),
                getCreateDeveloperProductUrl: a => "/dashboard/creations/experiences/".concat(a, "/developer-products/create"),
                getConfigurePassUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/passes/").concat(b, "/configure"),
                getConfigurePassSalesUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/passes/").concat(b, "/sales"),
                getCreatePassUrl: a => "/dashboard/creations/experiences/".concat(a, "/passes/create"),
                getConfigureExperienceSubscriptionUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/experience-subscriptions/").concat(b, "/configure"),
                getCreateExperienceSubscriptionUrl: a => "/dashboard/creations/experiences/".concat(a, "/experience-subscriptions/create"),
                getUserBansUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/bans"),
                getAddUsersToBanUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/bans/add"),
                getAntiCheatUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/anti-cheat"),
                getIssuesAndAppealsUrl: a => "/dashboard/creations/experiences/".concat(a, "/safety/issues-and-appeals"),
                getGameViolationUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/safety/issues-and-appeals/").concat(encodeURIComponent(b)),
                getAnalyticsOverviewUrl: () => "/dashboard/analytics",
                getAnalyticsUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics"),
                getAnalyticsPerformanceUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/performance"),
                getAnalyticsPerformanceClientUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/performance?tab=client"),
                getAnalyticsEngagementUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/engagement"),
                getAnalyticsFunnelsUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/funnels"),
                getAnalyticsEconomyUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/economy"),
                getAnalyticAcquisitionUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/acquisition"),
                getAnalyticAcquisitionHomeRecommendationsUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/acquisition?tab=homeRecommendations"),
                getAnalyticsConfigsUrl: a => "/dashboard/creations/experiences/".concat(a, "/configs"),
                getAnalyticsConfigsCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/configs/config-create"),
                getAnalyticsErrorsUrls: a => "/dashboard/creations/experiences/".concat(a, "/analytics/errors"),
                getAnalyticsExploreUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/explore"),
                getAnalyticsAgentUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/agent"),
                getAnalyticsJourneysUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys"),
                getAnalyticsJourneysCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys/create"),
                getAnalyticsJourneysEditUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys/edit?journeyName=").concat(encodeURIComponent(b)),
                getAnalyticsJourneysViewUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/analytics/journeys/view?filter_JourneyName=").concat(encodeURIComponent(b)),
                getBundleAnalyticsUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Last7Days";
                    return "/dashboard/creations/bundle/".concat(a, "/analytics?rangeType=").concat(b)
                },
                getCatalogAnalyticsUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Last7Days";
                    return "/dashboard/creations/catalog/".concat(a, "/analytics?rangeType=").concat(b)
                },
                getPlaceThumbnailsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/places/").concat(b, "/thumbnails"),
                getPlaceVideosUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/places/").concat(b, "/videos"),
                getPlaceIconUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/places/").concat(b, "/icon"),
                getExperienceAlertCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/alerts/create"),
                getExperienceAlertConfigureUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/alerts/").concat(b, "/configure"),
                getExperienceAlertsUrl: a => "/dashboard/creations/experiences/".concat(a, "/alerts"),
                getExperienceWebhooksUrl: a => "/dashboard/creations/experiences/".concat(a, "/webhooks"),
                getExperimentsUrl: a => "/dashboard/creations/experiences/".concat(a, "/experiments"),
                getUploadUrl: function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : d.f.TShirt;
                    return "/dashboard/creations/upload?assetType=".concat(a)
                },
                getDevexUrl: () => "/dashboard/devex",
                getBillingStatementUrl: a => "/dashboard/summary/".concat(a),
                getGroupPayoutsUrl: () => "/dashboard/group/payouts",
                getServiceActivityUrl: () => "/dashboard/billing",
                getMonetizationOverviewUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/overview"),
                getMonetizationDeveloperProductsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/developer-products"),
                getMonetizationDeveloperProductsAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/developer-products?tab=Analytics"),
                getMonetizationDeveloperProductsExternalPurchaseSettingsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/developer-products/external-purchase-settings"),
                getMonetizationPassesUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/passes"),
                getMonetizationPassesAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/passes?tab=Analytics"),
                getMonetizationAvatarItemsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/avatar-items"),
                getMonetizationAvatarItemsAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/avatar-items?tab=Analytics"),
                getMonetizationSubscriptionsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/subscriptions"),
                getMonetizationSubscriptionsAnalyticsTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/subscriptions?tab=Analytics"),
                getMonetizationSubscriptionsHistoryTabUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/subscriptions?tab=History"),
                getMonetizationCommerceUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/commerce"),
                getMonetizationCommerceCreateProductUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/commerce/create-products"),
                getMonetizationImmersiveAdsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/immersive-ads"),
                getMonetizationImmersiveAdsCreatePlacementUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/immersive-ads/create-placement"),
                getMonetizationImmersiveAdsEditPlacementUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/immersive-ads/placements/").concat(b, "/edit"),
                getMonetizationCreatorRewardsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/creator-rewards"),
                getMonetizationBountyPayoutsUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/roblox-plus"),
                getMonetizationAvatarCreationTokensUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/avatar-creation-tokens"),
                getConfigureAvatarCreationTokenUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/avatar-creation-tokens/").concat(b, "/configure"),
                getMonetizationPriceOptimizationUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/price-optimization"),
                getMonetizationDynamicPriceCheckUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        c = new URLSearchParams(b).toString();
                    return "/dashboard/creations/experiences/".concat(a, "/monetization/price-check").concat(c.length > 0 ? "?".concat(c) : "")
                },
                getManagedPricingUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/managed-pricing").concat(b ? "?tab=".concat(b) : ""),
                getManagedPricingEventDetailsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/managed-pricing/events/").concat(b, "/details"),
                getMonetizationHardCodedPricesUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/hard-coded-prices"),
                getPersonalizedShopsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/monetization/shop").concat(b ? "?tab=".concat(b) : ""),
                getDeveloperProductPurchasesBlockedUrl: a => "/dashboard/creations/experiences/".concat(a, "/monetization/shop/developer-product-purchases-blocked"),
                getSellerOnboardingUrl: () => "/settings/eligibility/priced-assets",
                getTranslatorPortalUrl: () => "/dashboard/translator-portal",
                getAudioDistributionOnboardingUrl: () => "/settings/eligibility/audio-distribution",
                getCreateGroupUrl: () => "/dashboard/group/create",
                getGroupProfileUrl: a => {
                    let b = new URLSearchParams({
                        groupId: a
                    }).toString();
                    return "/dashboard/group/profile".concat(b.length > 0 ? "?" : "").concat(b)
                },
                getRightsManagerAssetUrl: a => "/dashboard/rights-manager/accounts/contents/asset/".concat(a),
                getCustomMatchmakingDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking"),
                getCustomMatchmakingConfigurationDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking?activeTab=Configuration"),
                getCustomMatchmakingAttributesDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking?activeTab=Attributes"),
                getCustomMatchmakingAnalyticsDashboardUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking?activeTab=Analytics"),
                getCustomMatchmakingConfigurationCreationUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/create-configuration/").concat(b),
                getCustomMatchmakingEditConfigurationUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/edit-configuration/").concat(b),
                getCustomMatchmakingAttributeCreationUrl: a => "/dashboard/creations/experiences/".concat(a, "/matchmaking/create-attribute"),
                getCustomMatchmakingEditServerAttributeUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/edit-server-attribute/").concat(b),
                getCustomMatchmakingEditPlayerAttributeUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/matchmaking/edit-player-attribute/").concat(b),
                getLocalizationUrl: a => "/dashboard/creations/experiences/".concat(a, "/localization"),
                getDataStoresManagerUrl: a => "/dashboard/creations/experiences/".concat(a, "/analytics/data-stores"),
                getExtendedServicesUnlock: a => "/dashboard/creations/experiences/".concat(a, "/extended-services"),
                getPaymentsUrl: () => "/dashboard/payments",
                getServerManagementUrl: function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    return i(a, b)
                },
                getServerManagementServersUrl: function(a, b) {
                    let c = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                        d = arguments.length > 3 ? arguments[3] : void 0,
                        e = "".concat(i(a, c), "/").concat(b, "/servers");
                    if (!d || 0 === d.length) return e;
                    let f = new URLSearchParams;
                    return f.set("serverStatus", d.join(",")), "".concat(e, "?").concat(f.toString())
                },
                getServerManagementDetailsUrl: function(a, b, c) {
                    let d = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                        e = arguments.length > 4 ? arguments[4] : void 0,
                        f = arguments.length > 5 ? arguments[5] : void 0,
                        g = new URLSearchParams;
                    (null != e || null != f) && g.set("logRange", "custom"), null != e && g.set("logStart", String(e)), null != f && g.set("logEnd", String(f));
                    let h = g.toString();
                    return "".concat(i(a, d), "/").concat(b, "/servers/").concat(c, "/details").concat(h ? "?".concat(h) : "")
                },
                getClientSessionsUrl: (a, b) => {
                    let c = "/dashboard/creations/experiences/".concat(a, "/observability/client-sessions");
                    return void 0 === b ? c : "".concat(c, "?filter_ExitReason=").concat(encodeURIComponent(b))
                },
                getClientSessionDetailsUrl: (a, b, c) => {
                    let d = "/dashboard/creations/experiences/".concat(a, "/observability/client-sessions/").concat(b);
                    return void 0 === c ? d : "".concat(d, "?timestamp=").concat(c)
                },
                getObservabilityServerJobUrl: (a, b, c) => {
                    let d = "/dashboard/creations/experiences/".concat(a, "/observability/server-jobs/").concat(b);
                    return void 0 === c ? d : "".concat(d, "?timestamp=").concat(c)
                },
                getObservabilityDataCapturesUrl: a => "/dashboard/creations/experiences/".concat(a, "/observability/data-captures"),
                getObservabilityDataCaptureCreateUrl: a => "/dashboard/creations/experiences/".concat(a, "/observability/data-captures/create"),
                getObservabilityDataCaptureEditUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/observability/data-captures/").concat(l(b), "/edit"),
                getPlayerSupportUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/player-support").concat(b ? "/".concat(b) : ""),
                getComputeFunctionsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/compute-functions").concat(null != b ? "?assetId=".concat(b) : ""),
                getCreateComputeFunctionUrl: a => "/dashboard/creations/experiences/".concat(a, "/compute-functions/create-compute-function"),
                getComputeFunctionInvocationsUrl: (a, b) => "/dashboard/creations/experiences/".concat(a, "/compute-functions/").concat(b, "/invocations"),
                getComputeFunctionInvocationLogsUrl: (a, b, c) => "/dashboard/creations/experiences/".concat(a, "/compute-functions/").concat(b, "/invocations/").concat(encodeURIComponent(c))
            };
        a.s(["creatorStore", 0, {
            getUrl: () => f,
            getAssetUrl: function(a) {
                let {
                    version: b
                } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return "".concat(f, "/asset/").concat(a).concat(null == b ? "" : "?version=".concat(b))
            },
            getSearchUrl: (a, b) => {
                if ("" !== h[a]) return "".concat(f, "/").concat(h[a], "?keyword=").concat(encodeURIComponent(b));
                throw Error("Unsupported search asset type ".concat(a))
            }
        }, "dashboard", 0, m, "decodeDataCaptureKeyPathSegment", 0, a => k.test(a) ? a.replaceAll(/%2E/gi, ".") : a, "developerForum", 0, {
            getBaseUrl: () => "https://devforum.roblox.com",
            getPublicSfxAnnouncementPath: () => "/t/public-sound-effects-upload-are-now-available-for-creators/2980704"
        }, "docs", 0, {
            getUrl: () => g,
            getAiDataSharingUrl: () => "".concat(g, "/ai-data-sharing"),
            getBadgesPublishingUrl: () => "".concat(g, "/production/publishing/badges"),
            getExperiencesPublishingUrl: () => "".concat(g, "/production/publishing/publishing-experiences-and-places"),
            getCrossServerChatUrl: () => "".concat(g, "/chat/cross-server-chat"),
            getStrongLanguageUrl: () => "".concat(g, "/projects/configure-games#allow-strong-language"),
            getSellingOnCreatorStoreUrl: () => "".concat(g, "/production/creator-store#distribute-and-sell-assets"),
            getPassesMonetizationUrl: () => "".concat(g, "/production/monetization/game-passes"),
            getDeveloperProductsMonetizationUrl: () => "".concat(g, "/production/monetization/developer-products"),
            getDeveloperProductsExternalPurchaseSettingsMonetizationUrl: () => "".concat(g, "/production/monetization/developer-products#outside-your-experience"),
            getExternalEligibilityReferenceUrl: () => "".concat(g, "/reference/engine/classes/MarketplaceService#ProcessReceipt"),
            getSubscriptionsMonetizationUrl: () => "".concat(g, "/production/monetization/subscriptions"),
            getSubscriptionsMonetizationAnalyticsUrl: () => "".concat(g, "/production/monetization/subscriptions#subscription-analytics"),
            getPriceOptimizationMonetizationUrl: () => "".concat(g, "/production/monetization/price-optimization"),
            getDynamicPriceCheckMonetizationUrl: () => "".concat(g, "/production/monetization/price-optimization#using-the-dynamic-price-check-tool"),
            getRegionalPricingMonetizationUrl: () => "".concat(g, "/production/monetization/regional-pricing"),
            getPriceLevelsApiMonetizationUrl: () => "".concat(g, "/production/monetization/regional-pricing#protect-your-trades-and-gifts"),
            getManagedPricingMonetizationUrl: () => "".concat(g, "/production/monetization/managed-pricing"),
            getPersonalizedShopsMonetizationUrl: () => "".concat(g, "/production/monetization/shop"),
            getImmersiveAdsMonetizationUrl: () => "".concat(g, "/production/monetization/immersive-ads"),
            getRewardedVideoUrl: () => "".concat(g, "/production/promotion/rewarded-video-ads"),
            getRewardedVideoHudsPreviewUrl: () => "".concat(g, "/production/promotion/rewarded-video-huds-preview"),
            getKidsAndSelectPublishingUrl: () => "".concat(g, "/production/publishing/kids-and-select"),
            getExperienceDetailsPageRewardedAdsUrl: () => "".concat(g, "/production/monetization/immersive-ads"),
            getCreatorStorePublishingUrl: () => "".concat(g, "/production/creator-store#distribute-and-sell-assets"),
            getDecalReferenceUrl: () => "".concat(g, "/reference/engine/classes/Decal"),
            getIntegrityServiceReferenceUrl: () => "".concat(g, "/reference/engine/classes/IntegrityService"),
            getOpenCloudReferenceUrl: () => "".concat(g, "/reference/cloud"),
            getAudioAssetsUrl: () => "".concat(g, "/building-and-visuals/audio/audio-assets"),
            getAssetsUrl: () => "".concat(g, "/projects/assets"),
            getClassicClothingUrl: () => "".concat(g, "/avatar/accessories/classic-clothing"),
            getEarningOnRobloxUrl: () => "".concat(g, "/production/earning-on-roblox"),
            getSettingUpStudioUrl: () => "".concat(g, "/studio/setup"),
            getStudioUrl: () => "".concat(g, "/studio"),
            getPlatformUrl: () => "".concat(g, "/platform"),
            getAnalyticsUrl: () => "".concat(g, "/production/analytics"),
            getAnalyticsErrorReportUrl: () => "".concat(g, "/production/analytics/error-report"),
            getAnalyticsJourneyEventsUrl: () => "".concat(g, "/production/analytics/journey-events"),
            getUnityGuideUrl: () => "".concat(g, "/unity"),
            getUnrealGuideUrl: () => "".concat(g, "/unreal"),
            getEventsPlatformUrl: () => "".concat(g, "/production/promotion/events-platform"),
            getAvatarItemsUrl: () => "".concat(g, "/avatar"),
            getClassicAccessoriesUrl: () => "".concat(g, "/art/accessories/classic-clothing"),
            getModelsUrl: () => "".concat(g, "/parts/models"),
            getMakeupLooksUrl: () => "".concat(g, "/avatar/makeup-looks"),
            getPluginsReferenceUrl: () => "".concat(g, "/reference/engine/classes/Plugin"),
            getVideoFrameReferenceUrl: () => "".concat(g, "/reference/engine/classes/VideoFrame#Video"),
            getMeshPartReferenceUrl: () => "".concat(g, "/reference/engine/classes/MeshPart"),
            getAnimationReferenceUrl: () => "".concat(g, "/reference/engine/classes/Animation"),
            getLocalizationGuideUrl: () => "".concat(g, "/production/localization"),
            getAssistantUrl: () => "".concat(g, "/assistant"),
            getAnalyticsRetentionGuideUrl: () => "".concat(g, "/production/analytics/retention#improve-day-1-retention"),
            getMonetizationNewUserExperienceGuideUrl: () => "".concat(g, "/production/monetization/improve-new-user-experience"),
            getAnalyticsEngagementGuideUrl: () => "".concat(g, "/production/analytics/engagement#improving-average-session-time"),
            getAnalyticsRetentionD7GuideUrl: () => "".concat(g, "/production/analytics/retention#improve-day-7-retention"),
            getAnalyticsRetentionD30GuideUrl: () => "".concat(g, "/production/analytics/retention#improve-day-30-retention"),
            getAnalyticsMonetizationPayerConversionRateGuideUrl: () => "".concat(g, "/production/analytics/monetization#improving-payer-conversion-rate"),
            getAnalyticsMonetizationARPPUGuideUrl: () => "".concat(g, "/production/analytics/monetization#improving-average-revenue-per-paying-user-arppu"),
            getAnalyticsFilterByMetricsGuideUrl: () => "".concat(g, "/production/analytics/analytics-dashboard#filter-by-metrics"),
            getAnalyticsEventTypesUrl: () => "".concat(g, "/production/analytics/event-types"),
            getTemporaryLimitsUrl: () => "".concat(g, "/ui/temporary-limits"),
            getDiscoveryUrl: () => "".concat(g, "/discovery"),
            getDiscoveryBestPracticesUrl: () => "".concat(g, "/discovery#best-practices-for-discovery"),
            getDiscoveryRecommendationUrl: () => "".concat(g, "/discovery#how-recommendation-works"),
            getDiscoveryKeySignalsUrl: () => "".concat(g, "/discovery#key-signals"),
            getDiscoveryGetDiscoveredUrl: () => "".concat(g, "/discovery#how-you-can-get-discovered-via-recommendations"),
            getCreatorStoreAssetModerationUrl: () => "".concat(g, "/production/creator-store#asset-requirements"),
            getCreatorStoreAccountRequirementsUrl: () => "".concat(g, "/production/creator-store#account-requirements"),
            getPerformanceOptimizationUrl: () => "".concat(g, "/performance-optimization"),
            getPromotionalThumbnailsUrl: () => "".concat(g, "/production/promotion/promotional-thumbnails"),
            getExperienceGenresUrl: () => "".concat(g, "/production/publishing/experience-genres"),
            getGenreDefinitionsUrl: () => "".concat(g, "/production/publishing/experience-genres#genre-and-subgenre-descriptions"),
            getExperienceGenresAppealUrl: () => "".concat(g, "/production/publishing/experience-genres#genre-accuracy"),
            getMakeExperiencePublicUrl: () => "".concat(g, "/production/publishing/publish-experiences-and-places#make-experience-public"),
            getPublishGamesUrl: () => "".concat(g, "/production/publishing/publish-games-and-places#publish-games"),
            getOwnershipTransferUrl: () => "".concat(g, "/projects/experience-ownership-transfer"),
            getStreamingUrl: () => "".concat(g, "/workspace/streaming"),
            getAnimationTransferUrl: () => "".concat(g, "/projects/transferring-animations"),
            getGameDesignMissionsUrl: () => "".concat(g, "/production/game-design/introduction-to-quest-design"),
            getGameDesignStarterPackUrl: () => "".concat(g, "/production/game-design/starter-pack-design"),
            getGameDesignBundlesUrl: () => "".concat(g, "/production/game-design/monetization-foundations#bundles"),
            getGameDesignSeasonPassUrl: () => "".concat(g, "/production/game-design/season-pass-design"),
            getGameDesignEngagementRewardsUrl: () => "".concat(g, "/production/game-design/analytics-essentials#engagement-metrics\n"),
            getCloudServicesMemoryStoresAPIRequestsUrl: () => "".concat(g, "/cloud-services/memory-stores/observability#api-request-alerts"),
            getCloudServicesMemoryStoresMemoryUsageUrl: () => "".concat(g, "/cloud-services/memory-stores/observability#memory-usage-alerts"),
            getExperimentationUrl: () => "".concat(g, "/production/experiments"),
            getExperimentationBestPracticesUrl: () => "".concat(g, "/production/experiments#best-practices-for-experiments"),
            getExperimentationDailyResultsUrl: () => "".concat(g, "/production/experiments#daily-results"),
            getExperimentationEarlyHarmMetricsUrl: () => "".concat(g, "/production/experiments#early-harm-metrics"),
            getExperimentationEarlyHarmThresholdsUrl: () => "".concat(g, "/production/experiments#early-harm-thresholds"),
            getExperimentationSrmUrl: () => "".concat(g, "/production/experiments#sample-ratio-mismatch"),
            getExperimentationTargetedValuesUrl: () => "".concat(g, "/production/experiments#how-roblox-resolves-targeted-values"),
            getReleaseNotesUrl: a => "".concat(g, "/release-notes/release-notes-").concat(a),
            getProductIntelligenceApisUrl: () => "".concat(g, "/production/monetization/developer-products#personalize-your-in-experience-store")
        }, "encodeDataCaptureKeyPathSegment", 0, l, "getDataCollectionSettingsUrl", 0, function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "",
                d = new URLSearchParams({
                    ...a ? {
                        roblox: "true"
                    } : {},
                    ...b ? {
                        public: "true"
                    } : {},
                    ...c ? {
                        tab: c
                    } : {}
                }).toString();
            return "/settings/data-collection".concat(d.length > 0 ? "?" : "").concat(d)
        }, "getGroupRoleUrl", 0, a => "/dashboard/group/roles/".concat(a), "getRoadmapUrl", 0, () => "/roadmap", "getUrl", 0, () => "/"])
    }, 692587, a => {
        a.s(["U", 0, function(a) {
            return Object.entries(a).reduce((a, b) => {
                let [c, d] = b;
                return Array.isArray(d) ? a[c] = d.at(0) : a[c] = d, a
            }, {})
        }, "d", 0, function(a) {
            if (null != a) return Array.isArray(a) ? a.at(0) : a
        }])
    }]);
})()

//# debugId=0d947aa4-e1f4-ee3f-57d6-81fc9e2f2ebb
//# sourceMappingURL=3o28l968v453-.js.map