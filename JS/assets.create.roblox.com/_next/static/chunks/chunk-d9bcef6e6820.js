;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "cce32028-3333-3250-8675-edbd50564c52")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 798731, 372617, a => {
    "use strict";
    var b = a.i(694612),
        c = a.i(776203),
        d = a.i(79187),
        e = a.i(643766),
        f = a.i(458451),
        g = a.i(37819),
        h = a.i(67243),
        i = a.i(446475),
        j = a.i(47277),
        k = a.i(882541),
        l = a.i(702467),
        m = a.i(304420),
        n = a.i(979688),
        o = a.i(597749),
        p = a.i(221644),
        q = a.i(263652),
        r = a.i(629380),
        s = a.i(909231),
        t = a.i(282206),
        u = a.i(85121),
        v = a.i(442621),
        w = a.i(474939),
        x = a.i(215680),
        y = a.i(324726),
        z = a.i(828200),
        A = a.i(47252),
        B = a.i(203252),
        C = a.i(785280),
        D = a.i(870999),
        E = a.i(646555),
        F = a.i(148792),
        G = a.i(8994),
        H = a.i(626890),
        I = a.i(235543),
        J = a.i(563947),
        K = a.i(350898),
        L = a.i(872334);
    a.i(433285);
    var M = a.i(663624),
        N = a.i(209754),
        O = a.i(425454),
        P = a.i(533414),
        Q = a.i(415858),
        R = function(a, b) {
            return (R = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(a, b) {
                a.__proto__ = b
            } || function(a, b) {
                for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
            })(a, b)
        };

    function S(a, b, c, d) {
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

    function T(a, b) {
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

    function U(a) {
        var b, c;
        return null == (b = a) ? b : {
            elasticsearchDocumentId: (0, Q.u)(b, "elasticsearchDocumentId") ? b.elasticsearchDocumentId : void 0,
            identifier: (0, Q.u)(b, "identifier") ? b.identifier : void 0,
            title: (0, Q.u)(b, "title") ? b.title : void 0,
            displayedSummary: (0, Q.u)(b, "displayedSummary") ? b.displayedSummary : void 0,
            documentationContentType: (0, Q.u)(b, "documentationContentType") ? b.documentationContentType : void 0,
            documentationSubType: (0, Q.u)(b, "documentationSubType") ? b.documentationSubType : void 0,
            documentationThirdType: (0, Q.u)(b, "documentationThirdType") ? b.documentationThirdType : void 0,
            resultTargetReference: (0, Q.u)(b, "resultTargetReference") ? b.resultTargetReference : void 0,
            reference: (0, Q.u)(b, "reference") ? b.reference : void 0,
            tags: (0, Q.u)(b, "tags") ? b.tags : void 0,
            labels: (0, Q.u)(b, "labels") ? b.labels : void 0,
            highlightedTitle: (0, Q.u)(b, "highlightedTitle") ? b.highlightedTitle : void 0,
            highlightedDisplayedSummary: (0, Q.u)(b, "highlightedDisplayedSummary") ? b.highlightedDisplayedSummary : void 0,
            createdAtUtc: (0, Q.u)(b, "createdAtUtc") ? b.createdAtUtc : void 0,
            updatedAtUtc: (0, Q.u)(b, "updatedAtUtc") ? b.updatedAtUtc : void 0,
            views: (0, Q.u)(b, "views") ? b.views : void 0,
            clicks: (0, Q.u)(b, "clicks") ? b.clicks : void 0,
            author: (0, Q.u)(b, "author") ? null == (c = b.author) ? c : {
                userId: (0, Q.u)(c, "userId") ? c.userId : void 0,
                name: (0, Q.u)(c, "name") ? c.name : void 0,
                displayName: (0, Q.u)(c, "displayName") ? c.displayName : void 0,
                avatarUrl: (0, Q.u)(c, "avatarUrl") ? c.avatarUrl : void 0
            } : void 0,
            locale: (0, Q.u)(b, "locale") ? b.locale : void 0
        }
    }

    function V(a) {
        var b, c;
        return null == (b = a) ? b : {
            elasticsearchDocumentId: (0, Q.u)(b, "elasticsearchDocumentId") ? b.elasticsearchDocumentId : void 0,
            identifier: (0, Q.u)(b, "identifier") ? b.identifier : void 0,
            title: (0, Q.u)(b, "title") ? b.title : void 0,
            displayedSummary: (0, Q.u)(b, "displayedSummary") ? b.displayedSummary : void 0,
            contentType: (0, Q.u)(b, "contentType") ? b.contentType : void 0,
            subType: (0, Q.u)(b, "subType") ? b.subType : void 0,
            thirdType: (0, Q.u)(b, "thirdType") ? b.thirdType : void 0,
            resultTargetReference: (0, Q.u)(b, "resultTargetReference") ? b.resultTargetReference : void 0,
            breadcrumb: (0, Q.u)(b, "breadcrumb") ? b.breadcrumb : void 0,
            entityId: (0, Q.u)(b, "entityId") ? b.entityId : void 0,
            entityName: (0, Q.u)(b, "entityName") ? b.entityName : void 0,
            creatorName: (0, Q.u)(b, "creatorName") ? b.creatorName : void 0,
            highlightedTitle: (0, Q.u)(b, "highlightedTitle") ? b.highlightedTitle : void 0,
            highlightedDisplayedSummary: (0, Q.u)(b, "highlightedDisplayedSummary") ? b.highlightedDisplayedSummary : void 0,
            highlightedBreadcrumb: (0, Q.u)(b, "highlightedBreadcrumb") ? b.highlightedBreadcrumb : void 0,
            tags: (0, Q.u)(b, "tags") ? b.tags : void 0,
            labels: (0, Q.u)(b, "labels") ? b.labels : void 0,
            deprecated: (0, Q.u)(b, "deprecated") ? b.deprecated : void 0,
            createdAtUtc: (0, Q.u)(b, "createdAtUtc") ? b.createdAtUtc : void 0,
            updatedAtUtc: (0, Q.u)(b, "updatedAtUtc") ? b.updatedAtUtc : void 0,
            views: (0, Q.u)(b, "views") ? b.views : void 0,
            clicks: (0, Q.u)(b, "clicks") ? b.clicks : void 0,
            author: (0, Q.u)(b, "author") ? null == (c = b.author) ? c : {
                userId: (0, Q.u)(c, "userId") ? c.userId : void 0,
                name: (0, Q.u)(c, "name") ? c.name : void 0,
                displayName: (0, Q.u)(c, "displayName") ? c.displayName : void 0,
                avatarUrl: (0, Q.u)(c, "avatarUrl") ? c.avatarUrl : void 0
            } : void 0,
            locale: (0, Q.u)(b, "locale") ? b.locale : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function W(a, b) {
        return null == a ? a : {
            seconds: (0, Q.u)(a, "seconds") ? a.seconds : void 0,
            nanos: (0, Q.u)(a, "nanos") ? a.nanos : void 0
        }
    }

    function X(a) {
        if (void 0 !== a) return null === a ? null : {
            seconds: a.seconds,
            nanos: a.nanos
        }
    }

    function Y(a) {
        var b;
        return null == (b = a) ? b : {
            userId: (0, Q.u)(b, "userId") ? b.userId : void 0,
            isOpenToWork: (0, Q.u)(b, "isOpenToWork") ? b.isOpenToWork : void 0,
            jobTypes: (0, Q.u)(b, "jobTypes") ? b.jobTypes : void 0,
            skillTypes: (0, Q.u)(b, "skillTypes") ? b.skillTypes : void 0,
            yearsOfExperience: (0, Q.u)(b, "yearsOfExperience") ? b.yearsOfExperience : void 0,
            latestJobRole: (0, Q.u)(b, "latestJobRole") ? b.latestJobRole : void 0,
            isVerified: (0, Q.u)(b, "isVerified") ? b.isVerified : void 0,
            createdUtc: (0, Q.u)(b, "createdUtc") ? W(b.createdUtc) : void 0,
            updatedUtc: (0, Q.u)(b, "updatedUtc") ? W(b.updatedUtc) : void 0
        }
    }

    function Z(a, b) {
        return null == a ? a : {
            searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
            totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
            results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(Y) : void 0,
            hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
            hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
            nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
            hasTotalHits: (0, Q.u)(a, "hasTotalHits") ? a.hasTotalHits : void 0,
            totalHits: (0, Q.u)(a, "totalHits") ? a.totalHits : void 0
        }
    }

    function $(a) {
        var b;
        return null == (b = a) ? b : {
            jobId: (0, Q.u)(b, "jobId") ? b.jobId : void 0,
            jobPosterId: (0, Q.u)(b, "jobPosterId") ? b.jobPosterId : void 0,
            title: (0, Q.u)(b, "title") ? b.title : void 0,
            description: (0, Q.u)(b, "description") ? b.description : void 0,
            requirements: (0, Q.u)(b, "requirements") ? b.requirements : void 0,
            paymentDescription: (0, Q.u)(b, "paymentDescription") ? b.paymentDescription : void 0,
            jobTypes: (0, Q.u)(b, "jobTypes") ? b.jobTypes : void 0,
            paymentTypes: (0, Q.u)(b, "paymentTypes") ? b.paymentTypes : void 0,
            skillTypes: (0, Q.u)(b, "skillTypes") ? b.skillTypes : void 0,
            publishedUtc: (0, Q.u)(b, "publishedUtc") ? W(b.publishedUtc) : void 0,
            expiresUtc: (0, Q.u)(b, "expiresUtc") ? W(b.expiresUtc) : void 0,
            minAgeRequirement: (0, Q.u)(b, "minAgeRequirement") ? b.minAgeRequirement : void 0,
            isVerifiedRequirement: (0, Q.u)(b, "isVerifiedRequirement") ? b.isVerifiedRequirement : void 0,
            isVerified: (0, Q.u)(b, "isVerified") ? b.isVerified : void 0,
            paymentAmount: (0, Q.u)(b, "paymentAmount") ? b.paymentAmount : void 0,
            paymentAmountType: (0, Q.u)(b, "paymentAmountType") ? b.paymentAmountType : void 0
        }
    }

    function _(a) {
        var b;
        return null == (b = a) ? b : {
            teamId: (0, Q.u)(b, "teamId") ? b.teamId : void 0,
            isPublic: (0, Q.u)(b, "isPublic") ? b.isPublic : void 0,
            name: (0, Q.u)(b, "name") ? b.name : void 0,
            description: (0, Q.u)(b, "description") ? b.description : void 0,
            isOpenToWork: (0, Q.u)(b, "isOpenToWork") ? b.isOpenToWork : void 0,
            isOpenToHire: (0, Q.u)(b, "isOpenToHire") ? b.isOpenToHire : void 0,
            interestDescriptionForWork: (0, Q.u)(b, "interestDescriptionForWork") ? b.interestDescriptionForWork : void 0,
            interestDescriptionForHire: (0, Q.u)(b, "interestDescriptionForHire") ? b.interestDescriptionForHire : void 0,
            jobTypes: (0, Q.u)(b, "jobTypes") ? b.jobTypes : void 0,
            skillTypes: (0, Q.u)(b, "skillTypes") ? b.skillTypes : void 0,
            isVerified: (0, Q.u)(b, "isVerified") ? b.isVerified : void 0,
            createdUtc: (0, Q.u)(b, "createdUtc") ? W(b.createdUtc) : void 0,
            updatedUtc: (0, Q.u)(b, "updatedUtc") ? W(b.updatedUtc) : void 0
        }
    }
    var aa = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function c() {
                    this.constructor = a
                }
                R(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
            }(b, a), b.prototype.searchSearchCreatorHubRaw = function(a, b) {
                return S(this, void 0, void 0, function() {
                    var c, d, e;
                    return T(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search",
                                    schemaPath: "/v1/search",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            query: a.query,
                                            contentType: a.contentType,
                                            subType: a.subType,
                                            thirdType: a.thirdType,
                                            entityId: a.entityId,
                                            isFuzzyMatch: a.isFuzzyMatch,
                                            locale: a.locale,
                                            limit: a.limit,
                                            cursor: a.cursor,
                                            searchSessionId: a.searchSessionId
                                        }
                                    }(a.searchSearchCreatorHubRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                        totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                        nextCursor: (0, Q.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                        results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(V) : void 0,
                                        isQueryUnderstandApplied: (0, Q.u)(a, "isQueryUnderstandApplied") ? a.isQueryUnderstandApplied : void 0,
                                        tookMs: (0, Q.u)(a, "tookMs") ? a.tookMs : void 0,
                                        locale: (0, Q.u)(a, "locale") ? a.locale : void 0,
                                        hubQueryVersion: (0, Q.u)(a, "hubQueryVersion") ? a.hubQueryVersion : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.searchSearchCreatorHub = function() {
                return S(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), T(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchCreatorHubRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.searchSearchDocSiteRaw = function(a, b) {
                return S(this, void 0, void 0, function() {
                    var c, d, e;
                    return T(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search/docsite",
                                    schemaPath: "/v1/search/docsite",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            keyword: a.keyword,
                                            isFuzzyMatch: a.isFuzzyMatch,
                                            documentationContentType: a.documentationContentType,
                                            documentationSubType: a.documentationSubType,
                                            documentationThirdType: a.documentationThirdType,
                                            searchSessionId: a.searchSessionId,
                                            tag: a.tag,
                                            locale: a.locale,
                                            labels: a.labels,
                                            pageIndex: a.pageIndex,
                                            pageSize: a.pageSize
                                        }
                                    }(a.searchSearchDocSiteRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                        totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                        results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(U) : void 0,
                                        hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                                        hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                                        nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                                        isSemantic: (0, Q.u)(a, "isSemantic") ? a.isSemantic : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.searchSearchDocSite = function() {
                return S(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), T(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchDocSiteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentApplicationsRaw = function(a, b) {
                return S(this, void 0, void 0, function() {
                    var c, d, e;
                    return T(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search/talent/applications",
                                    schemaPath: "/v1/search/talent/applications",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            searchSessionId: a.searchSessionId,
                                            pageIndex: a.pageIndex,
                                            pageSize: a.pageSize,
                                            keyword: a.keyword,
                                            jobId: a.jobId,
                                            hasIsInvited: a.hasIsInvited,
                                            isInvited: a.isInvited,
                                            hasIsArchived: a.hasIsArchived,
                                            isArchived: a.isArchived,
                                            jobApplicantName: a.jobApplicantName,
                                            jobPosterName: a.jobPosterName,
                                            hasIsApplicantVerified: a.hasIsApplicantVerified,
                                            isApplicantVerified: a.isApplicantVerified,
                                            jobPosterTalentType: a.jobPosterTalentType,
                                            jobApplicantTalentType: a.jobApplicantTalentType,
                                            experienceStartUtcFrom: X(a.experienceStartUtcFrom),
                                            experienceStartUtcTo: X(a.experienceStartUtcTo),
                                            jobPosterId: a.jobPosterId,
                                            jobApplicantId: a.jobApplicantId,
                                            sortByAttributeScore: a.sortByAttributeScore,
                                            sortByCreatedUtc: a.sortByCreatedUtc,
                                            sortByUpdatedUtc: a.sortByUpdatedUtc
                                        }
                                    }(a.searchSearchTalentApplicationsRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return Z(a)
                                })]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentApplications = function() {
                return S(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), T(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchTalentApplicationsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentCreatorsRaw = function(a, b) {
                return S(this, void 0, void 0, function() {
                    var c, d, e;
                    return T(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search/talent/creators",
                                    schemaPath: "/v1/search/talent/creators",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            searchSessionId: a.searchSessionId,
                                            pageIndex: a.pageIndex,
                                            pageSize: a.pageSize,
                                            keyword: a.keyword,
                                            hasIsOpenToWork: a.hasIsOpenToWork,
                                            isOpenToWork: a.isOpenToWork,
                                            hasIsPublic: a.hasIsPublic,
                                            isPublic: a.isPublic,
                                            hasIsVerified: a.hasIsVerified,
                                            isVerified: a.isVerified,
                                            sortUpdatedUtc: a.sortUpdatedUtc,
                                            experienceStartUtcFrom: X(a.experienceStartUtcFrom),
                                            experienceStartUtcTo: X(a.experienceStartUtcTo),
                                            sortByAttributeScore: a.sortByAttributeScore
                                        }
                                    }(a.searchSearchTalentCreatorsRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return Z(a)
                                })]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentCreators = function() {
                return S(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), T(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchTalentCreatorsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentJobsRaw = function(a, b) {
                return S(this, void 0, void 0, function() {
                    var c, d, e;
                    return T(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search/talent/jobs",
                                    schemaPath: "/v1/search/talent/jobs",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            searchSessionId: a.searchSessionId,
                                            pageIndex: a.pageIndex,
                                            pageSize: a.pageSize,
                                            keyword: a.keyword,
                                            hasIsVerified: a.hasIsVerified,
                                            isVerified: a.isVerified,
                                            hasIsVerifiedRequirement: a.hasIsVerifiedRequirement,
                                            isVerifiedRequirement: a.isVerifiedRequirement,
                                            minAgeRequirementLowerThreshold: a.minAgeRequirementLowerThreshold,
                                            minAgeRequirementHigherThreshold: a.minAgeRequirementHigherThreshold,
                                            paymentAmountType: a.paymentAmountType,
                                            paymentAmountMin: a.paymentAmountMin,
                                            paymentAmountMax: a.paymentAmountMax,
                                            sortPublishedUtc: a.sortPublishedUtc,
                                            jobPosterId: a.jobPosterId,
                                            sortByAttributeScore: a.sortByAttributeScore,
                                            filterExpiredJobs: a.filterExpiredJobs
                                        }
                                    }(a.searchSearchTalentJobsRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                        totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                        results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map($) : void 0,
                                        hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                                        hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                                        nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                                        hasTotalHits: (0, Q.u)(a, "hasTotalHits") ? a.hasTotalHits : void 0,
                                        totalHits: (0, Q.u)(a, "totalHits") ? a.totalHits : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentJobs = function() {
                return S(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), T(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchTalentJobsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentTeamsRaw = function(a, b) {
                return S(this, void 0, void 0, function() {
                    var c, d, e;
                    return T(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search/talent/team",
                                    schemaPath: "/v1/search/talent/team",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            searchSessionId: a.searchSessionId,
                                            pageIndex: a.pageIndex,
                                            pageSize: a.pageSize,
                                            keyword: a.keyword,
                                            hasIsOpenToWork: a.hasIsOpenToWork,
                                            isOpenToWork: a.isOpenToWork,
                                            hasIsOpenToHire: a.hasIsOpenToHire,
                                            isOpenToHire: a.isOpenToHire,
                                            hasIsPublic: a.hasIsPublic,
                                            isPublic: a.isPublic,
                                            hasIsVerified: a.hasIsVerified,
                                            isVerified: a.isVerified,
                                            sortUpdatedUtc: a.sortUpdatedUtc
                                        }
                                    }(a.searchSearchTalentTeamsRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                        totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                        results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(_) : void 0,
                                        hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                                        hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                                        nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                                        hasTotalHits: (0, Q.u)(a, "hasTotalHits") ? a.hasTotalHits : void 0,
                                        totalHits: (0, Q.u)(a, "totalHits") ? a.totalHits : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.searchSearchTalentTeams = function() {
                return S(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), T(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchTalentTeamsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(Q._),
        ab = function(a, b) {
            return (ab = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(a, b) {
                a.__proto__ = b
            } || function(a, b) {
                for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
            })(a, b)
        };

    function ac(a, b) {
        if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

        function c() {
            this.constructor = a
        }
        ab(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
    }
    var ad = function() {
        return (ad = Object.assign || function(a) {
            for (var b, c = 1, d = arguments.length; c < d; c++)
                for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
            return a
        }).apply(this, arguments)
    };

    function ae(a, b, c, d) {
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

    function af(a, b) {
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

    function ag(a, b) {
        return null == a ? a : {
            imagePreviewAssets: (0, Q.u)(a, "imagePreviewAssets") ? a.imagePreviewAssets : void 0,
            videoPreviewAssets: (0, Q.u)(a, "videoPreviewAssets") ? a.videoPreviewAssets : void 0
        }
    }

    function ah(a) {
        var b;
        return null == (b = a) ? b : {
            linkType: (0, Q.u)(b, "linkType") ? b.linkType : void 0,
            url: (0, Q.u)(b, "url") ? b.url : void 0,
            title: (0, Q.u)(b, "title") ? b.title : void 0
        }
    }

    function ai(a) {
        return a
    }

    function aj(a) {
        return a
    }

    function ak(a) {
        return a
    }
    "function" == typeof SuppressedError && SuppressedError;
    var al = "Model";

    function am(a) {
        if (void 0 !== a) return null === a ? null : {
            targetType: a.targetType,
            targetId: a.targetId,
            collectionName: a.collectionName
        }
    }

    function an(a) {
        var b;
        return null == (b = a) ? b : {
            searchTerm: (0, Q.u)(b, "searchTerm") ? b.searchTerm : void 0,
            rank: (0, Q.u)(b, "rank") ? b.rank : void 0,
            searchVolumeBracket: (0, Q.u)(b, "searchVolumeBracket") ? b.searchVolumeBracket : void 0,
            adoptionBracket: (0, Q.u)(b, "adoptionBracket") ? b.adoptionBracket : void 0
        }
    }

    function ao(a) {
        return a
    }

    function ap(a) {
        return a
    }

    function aq(a, b) {
        var c, d, e, f, g, h, i, j, k, l, m;
        return null == a ? a : ad(ad(ad(ad(ad(ad(ad(ad({}, null == (c = a) ? c : {
            id: (0, Q.u)(c, "id") ? c.id : void 0,
            name: (0, Q.u)(c, "name") ? c.name : void 0,
            description: (0, Q.u)(c, "description") ? c.description : void 0,
            assetTypeId: (0, Q.u)(c, "assetTypeId") ? c.assetTypeId : void 0,
            socialLinks: (0, Q.u)(c, "socialLinks") ? null === c.socialLinks ? null : c.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(c, "previewAssets") ? ag(c.previewAssets) : void 0,
            createTime: (0, Q.u)(c, "createTime") ? null === c.createTime ? null : new Date(c.createTime) : void 0,
            updateTime: (0, Q.u)(c, "updateTime") ? null === c.updateTime ? null : new Date(c.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(c, "creatingUniverseId") ? c.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(c, "categoryPath") ? c.categoryPath : void 0,
            revisionId: (0, Q.u)(c, "revisionId") ? c.revisionId : void 0
        }), null == (d = a) ? d : {
            durationSeconds: (0, Q.u)(d, "durationSeconds") ? d.durationSeconds : void 0,
            audioType: (0, Q.u)(d, "audioType") ? d.audioType : void 0,
            artist: (0, Q.u)(d, "artist") ? d.artist : void 0,
            title: (0, Q.u)(d, "title") ? d.title : void 0,
            id: (0, Q.u)(d, "id") ? d.id : void 0,
            name: (0, Q.u)(d, "name") ? d.name : void 0,
            description: (0, Q.u)(d, "description") ? d.description : void 0,
            assetTypeId: (0, Q.u)(d, "assetTypeId") ? d.assetTypeId : void 0,
            socialLinks: (0, Q.u)(d, "socialLinks") ? null === d.socialLinks ? null : d.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(d, "previewAssets") ? ag(d.previewAssets) : void 0,
            createTime: (0, Q.u)(d, "createTime") ? null === d.createTime ? null : new Date(d.createTime) : void 0,
            updateTime: (0, Q.u)(d, "updateTime") ? null === d.updateTime ? null : new Date(d.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(d, "creatingUniverseId") ? d.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(d, "categoryPath") ? d.categoryPath : void 0,
            revisionId: (0, Q.u)(d, "revisionId") ? d.revisionId : void 0
        }), null == (e = a) ? e : {
            textureId: (0, Q.u)(e, "textureId") ? e.textureId : void 0,
            textureRevisionId: (0, Q.u)(e, "textureRevisionId") ? e.textureRevisionId : void 0,
            id: (0, Q.u)(e, "id") ? e.id : void 0,
            name: (0, Q.u)(e, "name") ? e.name : void 0,
            description: (0, Q.u)(e, "description") ? e.description : void 0,
            assetTypeId: (0, Q.u)(e, "assetTypeId") ? e.assetTypeId : void 0,
            socialLinks: (0, Q.u)(e, "socialLinks") ? null === e.socialLinks ? null : e.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(e, "previewAssets") ? ag(e.previewAssets) : void 0,
            createTime: (0, Q.u)(e, "createTime") ? null === e.createTime ? null : new Date(e.createTime) : void 0,
            updateTime: (0, Q.u)(e, "updateTime") ? null === e.updateTime ? null : new Date(e.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(e, "creatingUniverseId") ? e.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(e, "categoryPath") ? e.categoryPath : void 0,
            revisionId: (0, Q.u)(e, "revisionId") ? e.revisionId : void 0
        }), null == (f = a) ? f : {
            meshId: (0, Q.u)(f, "meshId") ? f.meshId : void 0,
            textureId: (0, Q.u)(f, "textureId") ? f.textureId : void 0,
            meshRevisionId: (0, Q.u)(f, "meshRevisionId") ? f.meshRevisionId : void 0,
            textureRevisionId: (0, Q.u)(f, "textureRevisionId") ? f.textureRevisionId : void 0,
            id: (0, Q.u)(f, "id") ? f.id : void 0,
            name: (0, Q.u)(f, "name") ? f.name : void 0,
            description: (0, Q.u)(f, "description") ? f.description : void 0,
            assetTypeId: (0, Q.u)(f, "assetTypeId") ? f.assetTypeId : void 0,
            socialLinks: (0, Q.u)(f, "socialLinks") ? null === f.socialLinks ? null : f.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(f, "previewAssets") ? ag(f.previewAssets) : void 0,
            createTime: (0, Q.u)(f, "createTime") ? null === f.createTime ? null : new Date(f.createTime) : void 0,
            updateTime: (0, Q.u)(f, "updateTime") ? null === f.updateTime ? null : new Date(f.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(f, "creatingUniverseId") ? f.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(f, "categoryPath") ? f.categoryPath : void 0,
            revisionId: (0, Q.u)(f, "revisionId") ? f.revisionId : void 0
        }), null == (g = a) ? g : {
            subTypes: (0, Q.u)(g, "subTypes") ? null === g.subTypes ? null : g.subTypes.map(ao) : void 0,
            hasScripts: (0, Q.u)(g, "hasScripts") ? g.hasScripts : void 0,
            scriptCount: (0, Q.u)(g, "scriptCount") ? g.scriptCount : void 0,
            objectMeshSummary: (0, Q.u)(g, "objectMeshSummary") ? null == (h = g.objectMeshSummary) ? h : {
                triangles: (0, Q.u)(h, "triangles") ? h.triangles : void 0,
                vertices: (0, Q.u)(h, "vertices") ? h.vertices : void 0
            } : void 0,
            instanceCounts: (0, Q.u)(g, "instanceCounts") ? null == (i = g.instanceCounts) ? i : {
                script: (0, Q.u)(i, "script") ? i.script : void 0,
                meshPart: (0, Q.u)(i, "meshPart") ? i.meshPart : void 0,
                animation: (0, Q.u)(i, "animation") ? i.animation : void 0,
                decal: (0, Q.u)(i, "decal") ? i.decal : void 0,
                audio: (0, Q.u)(i, "audio") ? i.audio : void 0,
                tool: (0, Q.u)(i, "tool") ? i.tool : void 0
            } : void 0,
            capabilities: (0, Q.u)(g, "capabilities") ? null == (j = g.capabilities) ? j : {
                shouldSandbox: (0, Q.u)(j, "shouldSandbox") ? j.shouldSandbox : void 0
            } : void 0,
            id: (0, Q.u)(g, "id") ? g.id : void 0,
            name: (0, Q.u)(g, "name") ? g.name : void 0,
            description: (0, Q.u)(g, "description") ? g.description : void 0,
            assetTypeId: (0, Q.u)(g, "assetTypeId") ? g.assetTypeId : void 0,
            socialLinks: (0, Q.u)(g, "socialLinks") ? null === g.socialLinks ? null : g.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(g, "previewAssets") ? ag(g.previewAssets) : void 0,
            createTime: (0, Q.u)(g, "createTime") ? null === g.createTime ? null : new Date(g.createTime) : void 0,
            updateTime: (0, Q.u)(g, "updateTime") ? null === g.updateTime ? null : new Date(g.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(g, "creatingUniverseId") ? g.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(g, "categoryPath") ? g.categoryPath : void 0,
            revisionId: (0, Q.u)(g, "revisionId") ? g.revisionId : void 0
        }), null == (k = a) ? k : {
            album: (0, Q.u)(k, "album") ? k.album : void 0,
            genre: (0, Q.u)(k, "genre") ? k.genre : void 0,
            id: (0, Q.u)(k, "id") ? k.id : void 0,
            name: (0, Q.u)(k, "name") ? k.name : void 0,
            description: (0, Q.u)(k, "description") ? k.description : void 0,
            assetTypeId: (0, Q.u)(k, "assetTypeId") ? k.assetTypeId : void 0,
            socialLinks: (0, Q.u)(k, "socialLinks") ? null === k.socialLinks ? null : k.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(k, "previewAssets") ? ag(k.previewAssets) : void 0,
            createTime: (0, Q.u)(k, "createTime") ? null === k.createTime ? null : new Date(k.createTime) : void 0,
            updateTime: (0, Q.u)(k, "updateTime") ? null === k.updateTime ? null : new Date(k.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(k, "creatingUniverseId") ? k.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(k, "categoryPath") ? k.categoryPath : void 0,
            revisionId: (0, Q.u)(k, "revisionId") ? k.revisionId : void 0
        }), null == (l = a) ? l : {
            hasScripts: (0, Q.u)(l, "hasScripts") ? l.hasScripts : void 0,
            scriptCount: (0, Q.u)(l, "scriptCount") ? l.scriptCount : void 0,
            id: (0, Q.u)(l, "id") ? l.id : void 0,
            name: (0, Q.u)(l, "name") ? l.name : void 0,
            description: (0, Q.u)(l, "description") ? l.description : void 0,
            assetTypeId: (0, Q.u)(l, "assetTypeId") ? l.assetTypeId : void 0,
            socialLinks: (0, Q.u)(l, "socialLinks") ? null === l.socialLinks ? null : l.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(l, "previewAssets") ? ag(l.previewAssets) : void 0,
            createTime: (0, Q.u)(l, "createTime") ? null === l.createTime ? null : new Date(l.createTime) : void 0,
            updateTime: (0, Q.u)(l, "updateTime") ? null === l.updateTime ? null : new Date(l.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(l, "creatingUniverseId") ? l.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(l, "categoryPath") ? l.categoryPath : void 0,
            revisionId: (0, Q.u)(l, "revisionId") ? l.revisionId : void 0
        }), null == (m = a) ? m : {
            category: (0, Q.u)(m, "category") ? m.category : void 0,
            subcategory: (0, Q.u)(m, "subcategory") ? m.subcategory : void 0,
            id: (0, Q.u)(m, "id") ? m.id : void 0,
            name: (0, Q.u)(m, "name") ? m.name : void 0,
            description: (0, Q.u)(m, "description") ? m.description : void 0,
            assetTypeId: (0, Q.u)(m, "assetTypeId") ? m.assetTypeId : void 0,
            socialLinks: (0, Q.u)(m, "socialLinks") ? null === m.socialLinks ? null : m.socialLinks.map(ah) : void 0,
            previewAssets: (0, Q.u)(m, "previewAssets") ? ag(m.previewAssets) : void 0,
            createTime: (0, Q.u)(m, "createTime") ? null === m.createTime ? null : new Date(m.createTime) : void 0,
            updateTime: (0, Q.u)(m, "updateTime") ? null === m.updateTime ? null : new Date(m.updateTime) : void 0,
            creatingUniverseId: (0, Q.u)(m, "creatingUniverseId") ? m.creatingUniverseId : void 0,
            categoryPath: (0, Q.u)(m, "categoryPath") ? m.categoryPath : void 0,
            revisionId: (0, Q.u)(m, "revisionId") ? m.revisionId : void 0
        })
    }

    function ar(a, b) {
        return null == a ? a : {
            creator: a.creator,
            userId: (0, Q.u)(a, "userId") ? a.userId : void 0,
            groupId: (0, Q.u)(a, "groupId") ? a.groupId : void 0,
            name: (0, Q.u)(a, "name") ? a.name : void 0,
            verified: (0, Q.u)(a, "verified") ? a.verified : void 0,
            latestGroupUpdaterUserId: (0, Q.u)(a, "latestGroupUpdaterUserId") ? a.latestGroupUpdaterUserId : void 0,
            latestGroupUpdaterUserName: (0, Q.u)(a, "latestGroupUpdaterUserName") ? a.latestGroupUpdaterUserName : void 0
        }
    }

    function as(a, b) {
        return null == a ? a : {
            significand: (0, Q.u)(a, "significand") ? a.significand : void 0,
            exponent: (0, Q.u)(a, "exponent") ? a.exponent : void 0
        }
    }

    function at(a, b) {
        var c;
        return null == a ? a : {
            purchasePrice: null == (c = a.purchasePrice) ? c : {
                currencyCode: (0, Q.u)(c, "currencyCode") ? c.currencyCode : void 0,
                quantity: (0, Q.u)(c, "quantity") ? as(c.quantity) : void 0
            },
            purchasable: a.purchasable
        }
    }

    function au(a, b) {
        return null == a ? a : {
            showVotes: (0, Q.u)(a, "showVotes") ? a.showVotes : void 0,
            upVotes: (0, Q.u)(a, "upVotes") ? a.upVotes : void 0,
            downVotes: (0, Q.u)(a, "downVotes") ? a.downVotes : void 0,
            canVote: (0, Q.u)(a, "canVote") ? a.canVote : void 0,
            userVote: (0, Q.u)(a, "userVote") ? a.userVote : void 0,
            hasVoted: (0, Q.u)(a, "hasVoted") ? a.hasVoted : void 0,
            voteCount: (0, Q.u)(a, "voteCount") ? a.voteCount : void 0,
            upVotePercent: (0, Q.u)(a, "upVotePercent") ? a.upVotePercent : void 0
        }
    }

    function av(a) {
        var b;
        return null == (b = a) ? b : {
            voting: (0, Q.u)(b, "voting") ? au(b.voting) : void 0,
            creator: (0, Q.u)(b, "creator") ? ar(b.creator) : void 0,
            creatorStoreProduct: (0, Q.u)(b, "creatorStoreProduct") ? at(b.creatorStoreProduct) : void 0,
            asset: aq(b.asset)
        }
    }

    function aw(a) {
        var b, c;
        return null == (b = a) ? b : {
            owned: b.owned,
            dateSaved: new Date(b.dateSaved),
            creatorStoreAsset: null == (c = b.creatorStoreAsset) ? c : {
                voting: (0, Q.u)(c, "voting") ? au(c.voting) : void 0,
                creator: (0, Q.u)(c, "creator") ? ar(c.creator) : void 0,
                creatorStoreProduct: (0, Q.u)(c, "creatorStoreProduct") ? at(c.creatorStoreProduct) : void 0,
                asset: aq(c.asset)
            }
        }
    }

    function ax(a, b) {
        var c;
        return null == a ? a : {
            rankingType: (0, Q.u)(a, "rankingType") ? a.rankingType : void 0,
            sortRange: (0, Q.u)(a, "sortRange") ? null == (c = a.sortRange) ? c : {
                ascending: (0, Q.u)(c, "ascending") ? c.ascending : void 0,
                minA: (0, Q.u)(c, "minA") ? c.minA : void 0,
                minB: (0, Q.u)(c, "minB") ? c.minB : void 0,
                maxA: (0, Q.u)(c, "maxA") ? c.maxA : void 0,
                maxB: (0, Q.u)(c, "maxB") ? c.maxB : void 0,
                keyword: (0, Q.u)(c, "keyword") ? c.keyword : void 0,
                value: (0, Q.u)(c, "value") ? c.value : void 0,
                byteValue: (0, Q.u)(c, "byteValue") ? c.byteValue : void 0,
                startDateTime: (0, Q.u)(c, "startDateTime") ? new Date(c.startDateTime) : void 0,
                endDateTime: (0, Q.u)(c, "endDateTime") ? new Date(c.endDateTime) : void 0
            } : void 0,
            sortableAudienceType: (0, Q.u)(a, "sortableAudienceType") ? a.sortableAudienceType : void 0,
            audienceName: (0, Q.u)(a, "audienceName") ? a.audienceName : void 0
        }
    }

    function ay(a) {
        var b;
        return null == (b = a) ? b : {
            min: (0, Q.u)(b, "min") ? b.min : void 0,
            max: (0, Q.u)(b, "max") ? b.max : void 0,
            fallbackField: (0, Q.u)(b, "fallbackField") ? b.fallbackField : void 0,
            fallbackMin: (0, Q.u)(b, "fallbackMin") ? b.fallbackMin : void 0,
            fallbackMax: (0, Q.u)(b, "fallbackMax") ? b.fallbackMax : void 0
        }
    }

    function az(a, b) {
        var c, d, e, f;
        return null == a ? a : {
            libraryQueryOptions: (0, Q.u)(a, "libraryQueryOptions") ? null == (c = a.libraryQueryOptions) ? c : ad(ad({}, null == (d = c) ? d : {
                contextMatch: (0, Q.u)(d, "contextMatch") ? d.contextMatch : void 0,
                isMultiplicativeSearchEnabled: (0, Q.u)(d, "isMultiplicativeSearchEnabled") ? d.isMultiplicativeSearchEnabled : void 0,
                sortByRankingScore: (0, Q.u)(d, "sortByRankingScore") ? ax(d.sortByRankingScore) : void 0,
                customRankingScriptName: (0, Q.u)(d, "customRankingScriptName") ? d.customRankingScriptName : void 0,
                assetAnalysisScores: (0, Q.u)(d, "assetAnalysisScores") ? null === d.assetAnalysisScores ? null : (0, Q.A)(d.assetAnalysisScores, ay) : void 0,
                assetStats: (0, Q.u)(d, "assetStats") ? null === d.assetStats ? null : (0, Q.A)(d.assetStats, ay) : void 0,
                excludeModeratedAssets: (0, Q.u)(d, "excludeModeratedAssets") ? d.excludeModeratedAssets : void 0,
                includeOnlyValidCreators: (0, Q.u)(d, "includeOnlyValidCreators") ? d.includeOnlyValidCreators : void 0,
                filterForVisibleAssets: (0, Q.u)(d, "filterForVisibleAssets") ? d.filterForVisibleAssets : void 0,
                includeHumanEvaluationVerifiedOnly: (0, Q.u)(d, "includeHumanEvaluationVerifiedOnly") ? d.includeHumanEvaluationVerifiedOnly : void 0,
                filterOutHumanEvaluationVerifiedMalicious: (0, Q.u)(d, "filterOutHumanEvaluationVerifiedMalicious") ? d.filterOutHumanEvaluationVerifiedMalicious : void 0,
                filterOutLowQualityThumbnails: (0, Q.u)(d, "filterOutLowQualityThumbnails") ? d.filterOutLowQualityThumbnails : void 0
            }), null == (e = c) ? e : {
                contextMatch: (0, Q.u)(e, "contextMatch") ? e.contextMatch : void 0,
                isMultiplicativeSearchEnabled: (0, Q.u)(e, "isMultiplicativeSearchEnabled") ? e.isMultiplicativeSearchEnabled : void 0,
                sortByRankingScore: (0, Q.u)(e, "sortByRankingScore") ? ax(e.sortByRankingScore) : void 0,
                customRankingScriptName: (0, Q.u)(e, "customRankingScriptName") ? e.customRankingScriptName : void 0,
                assetAnalysisScores: (0, Q.u)(e, "assetAnalysisScores") ? null === e.assetAnalysisScores ? null : (0, Q.A)(e.assetAnalysisScores, ay) : void 0,
                assetStats: (0, Q.u)(e, "assetStats") ? null === e.assetStats ? null : (0, Q.A)(e.assetStats, ay) : void 0,
                excludeModeratedAssets: (0, Q.u)(e, "excludeModeratedAssets") ? e.excludeModeratedAssets : void 0,
                includeOnlyValidCreators: (0, Q.u)(e, "includeOnlyValidCreators") ? e.includeOnlyValidCreators : void 0,
                filterForVisibleAssets: (0, Q.u)(e, "filterForVisibleAssets") ? e.filterForVisibleAssets : void 0,
                includeHumanEvaluationVerifiedOnly: (0, Q.u)(e, "includeHumanEvaluationVerifiedOnly") ? e.includeHumanEvaluationVerifiedOnly : void 0,
                filterOutHumanEvaluationVerifiedMalicious: (0, Q.u)(e, "filterOutHumanEvaluationVerifiedMalicious") ? e.filterOutHumanEvaluationVerifiedMalicious : void 0,
                filterOutLowQualityThumbnails: (0, Q.u)(e, "filterOutLowQualityThumbnails") ? e.filterOutLowQualityThumbnails : void 0
            }) : void 0,
            serializedCcsSearchResponseDebugInfo: (0, Q.u)(a, "serializedCcsSearchResponseDebugInfo") ? a.serializedCcsSearchResponseDebugInfo : void 0,
            additionalImplData: (0, Q.u)(a, "additionalImplData") ? null == (f = a.additionalImplData) ? f : {
                sNDINFRAALGORITHMNAME: (0, Q.u)(f, "SND_INFRA_ALGORITHM_NAME") ? f.SND_INFRA_ALGORITHM_NAME : void 0,
                sNDINFRABLENDERS: (0, Q.u)(f, "SND_INFRA_BLENDERS") ? f.SND_INFRA_BLENDERS : void 0,
                eLASTICSEARCHEXPLANATIONS: (0, Q.u)(f, "ELASTIC_SEARCH_EXPLANATIONS") ? f.ELASTIC_SEARCH_EXPLANATIONS : void 0,
                eLASTICSEARCHDOCUMENTS: (0, Q.u)(f, "ELASTIC_SEARCH_DOCUMENTS") ? f.ELASTIC_SEARCH_DOCUMENTS : void 0
            } : void 0
        }
    }

    function aA(a) {
        var b, c;
        return null == (b = a) ? b : {
            id: (0, Q.u)(b, "id") ? b.id : void 0,
            name: (0, Q.u)(b, "name") ? b.name : void 0,
            debugInfo: (0, Q.u)(b, "debugInfo") ? null == (c = b.debugInfo) ? c : {
                sNDINFRAALGORITHMNAME: (0, Q.u)(c, "SND_INFRA_ALGORITHM_NAME") ? c.SND_INFRA_ALGORITHM_NAME : void 0,
                sNDINFRABLENDERS: (0, Q.u)(c, "SND_INFRA_BLENDERS") ? c.SND_INFRA_BLENDERS : void 0,
                eLASTICSEARCHEXPLANATIONS: (0, Q.u)(c, "ELASTIC_SEARCH_EXPLANATIONS") ? c.ELASTIC_SEARCH_EXPLANATIONS : void 0,
                eLASTICSEARCHDOCUMENTS: (0, Q.u)(c, "ELASTIC_SEARCH_DOCUMENTS") ? c.ELASTIC_SEARCH_DOCUMENTS : void 0
            } : void 0,
            searchResultSource: (0, Q.u)(b, "searchResultSource") ? b.searchResultSource : void 0
        }
    }

    function aB(a, b) {
        return null == a ? a : {
            keyword: (0, Q.u)(a, "keyword") ? a.keyword : void 0,
            assetSubTypes: (0, Q.u)(a, "assetSubTypes") ? null === a.assetSubTypes ? null : a.assetSubTypes.map(aj) : void 0,
            creatorTargetId: (0, Q.u)(a, "creatorTargetId") ? a.creatorTargetId : void 0,
            creatorType: (0, Q.u)(a, "creatorType") ? a.creatorType : void 0,
            excludeAssetSubTypes: (0, Q.u)(a, "excludeAssetSubTypes") ? null === a.excludeAssetSubTypes ? null : a.excludeAssetSubTypes.map(aj) : void 0,
            audioTypes: (0, Q.u)(a, "audioTypes") ? null === a.audioTypes ? null : a.audioTypes.map(ai) : void 0,
            uiSortIntent: (0, Q.u)(a, "uiSortIntent") ? a.uiSortIntent : void 0,
            sortDirection: (0, Q.u)(a, "sortDirection") ? a.sortDirection : void 0,
            musicChartType: (0, Q.u)(a, "musicChartType") ? a.musicChartType : void 0,
            categoryPath: (0, Q.u)(a, "categoryPath") ? a.categoryPath : void 0
        }
    }

    function aC(a, b) {
        return null == a ? a : {
            assetId: (0, Q.u)(a, "assetId") ? a.assetId : void 0,
            backgroundColor: (0, Q.u)(a, "backgroundColor") ? a.backgroundColor : void 0
        }
    }

    function aD(a) {
        var b;
        return null == (b = a) ? b : {
            name: (0, Q.u)(b, "name") ? b.name : void 0,
            displayName: (0, Q.u)(b, "displayName") ? b.displayName : void 0,
            hidden: (0, Q.u)(b, "hidden") ? b.hidden : void 0,
            searchKeywords: (0, Q.u)(b, "searchKeywords") ? b.searchKeywords : void 0,
            queryParams: (0, Q.u)(b, "queryParams") ? aB(b.queryParams) : void 0,
            path: (0, Q.u)(b, "path") ? b.path : void 0,
            index: (0, Q.u)(b, "index") ? b.index : void 0,
            children: (0, Q.u)(b, "children") ? null === b.children ? null : (0, Q.A)(b.children, aD) : void 0,
            childCount: (0, Q.u)(b, "childCount") ? b.childCount : void 0,
            thumbnail: (0, Q.u)(b, "thumbnail") ? aC(b.thumbnail) : void 0,
            categoryPath: (0, Q.u)(b, "categoryPath") ? b.categoryPath : void 0
        }
    }

    function aE(a) {
        var b, c;
        return null == (b = a) ? b : {
            displayName: (0, Q.u)(b, "displayName") ? b.displayName : void 0,
            name: (0, Q.u)(b, "name") ? b.name : void 0,
            subcategory: (0, Q.u)(b, "subcategory") ? null == (c = b.subcategory) ? c : {
                name: (0, Q.u)(c, "name") ? c.name : void 0,
                displayName: (0, Q.u)(c, "displayName") ? c.displayName : void 0,
                hidden: (0, Q.u)(c, "hidden") ? c.hidden : void 0,
                searchKeywords: (0, Q.u)(c, "searchKeywords") ? c.searchKeywords : void 0,
                queryParams: (0, Q.u)(c, "queryParams") ? aB(c.queryParams) : void 0,
                path: (0, Q.u)(c, "path") ? c.path : void 0,
                index: (0, Q.u)(c, "index") ? c.index : void 0,
                children: (0, Q.u)(c, "children") ? null === c.children ? null : (0, Q.A)(c.children, aD) : void 0,
                childCount: (0, Q.u)(c, "childCount") ? c.childCount : void 0,
                thumbnail: (0, Q.u)(c, "thumbnail") ? aC(c.thumbnail) : void 0,
                categoryPath: (0, Q.u)(c, "categoryPath") ? c.categoryPath : void 0
            } : void 0
        }
    }

    function aF(a) {
        var b;
        return null == (b = a) ? b : {
            name: (0, Q.u)(b, "name") ? b.name : void 0,
            displayName: (0, Q.u)(b, "displayName") ? b.displayName : void 0,
            overrideCategoryPath: (0, Q.u)(b, "overrideCategoryPath") ? b.overrideCategoryPath : void 0,
            categoryPath: (0, Q.u)(b, "categoryPath") ? b.categoryPath : void 0
        }
    }

    function aG(a) {
        var b;
        return null == (b = a) ? b : {
            name: (0, Q.u)(b, "Name") ? b.Name : void 0,
            assetId: (0, Q.u)(b, "AssetId") ? b.AssetId : void 0,
            assetVersionId: (0, Q.u)(b, "AssetVersionId") ? b.AssetVersionId : void 0,
            creatorName: (0, Q.u)(b, "CreatorName") ? b.CreatorName : void 0,
            objectTypes: (0, Q.u)(b, "ObjectTypes") ? b.ObjectTypes : void 0
        }
    }

    function aH(a) {
        return a
    }

    function aI(a, b) {
        var c, d;
        return null == a ? a : {
            nextPageToken: (0, Q.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
            queryFacets: (0, Q.u)(a, "queryFacets") ? null == (c = a.queryFacets) ? c : {
                appliedFacets: (0, Q.u)(c, "appliedFacets") ? c.appliedFacets : void 0,
                availableFacets: (0, Q.u)(c, "availableFacets") ? c.availableFacets : void 0
            } : void 0,
            creatorStoreAssets: null === a.creatorStoreAssets ? null : a.creatorStoreAssets.map(av),
            totalResults: a.totalResults,
            queryCorrection: (0, Q.u)(a, "queryCorrection") ? null == (d = a.queryCorrection) ? d : {
                suggestedQuery: (0, Q.u)(d, "suggestedQuery") ? d.suggestedQuery : void 0
            } : void 0,
            filteredKeyword: (0, Q.u)(a, "filteredKeyword") ? a.filteredKeyword : void 0
        }
    }

    function aJ(a) {
        var b, c, d, e, f, g, h, i, j, k, l, m;
        return null == (b = a) ? b : {
            asset: (0, Q.u)(b, "asset") ? null == (c = b.asset) ? c : {
                audioDetails: (0, Q.u)(c, "audioDetails") ? null == (d = c.audioDetails) ? d : {
                    audioType: (0, Q.u)(d, "audioType") ? ai(d.audioType) : void 0,
                    artist: (0, Q.u)(d, "artist") ? d.artist : void 0,
                    title: (0, Q.u)(d, "title") ? d.title : void 0,
                    musicAlbum: (0, Q.u)(d, "musicAlbum") ? d.musicAlbum : void 0,
                    musicGenre: (0, Q.u)(d, "musicGenre") ? d.musicGenre : void 0,
                    soundEffectCategory: (0, Q.u)(d, "soundEffectCategory") ? d.soundEffectCategory : void 0,
                    soundEffectSubcategory: (0, Q.u)(d, "soundEffectSubcategory") ? d.soundEffectSubcategory : void 0,
                    tags: (0, Q.u)(d, "tags") ? d.tags : void 0
                } : void 0,
                id: (0, Q.u)(c, "id") ? c.id : void 0,
                name: (0, Q.u)(c, "name") ? c.name : void 0,
                typeId: (0, Q.u)(c, "typeId") ? c.typeId : void 0,
                assetSubTypes: (0, Q.u)(c, "assetSubTypes") ? null === c.assetSubTypes ? null : c.assetSubTypes.map(aj) : void 0,
                assetGenres: (0, Q.u)(c, "assetGenres") ? c.assetGenres : void 0,
                isEndorsed: (0, Q.u)(c, "isEndorsed") ? c.isEndorsed : void 0,
                description: (0, Q.u)(c, "description") ? c.description : void 0,
                duration: (0, Q.u)(c, "duration") ? c.duration : void 0,
                hasScripts: (0, Q.u)(c, "hasScripts") ? c.hasScripts : void 0,
                scriptCount: (0, Q.u)(c, "scriptCount") ? c.scriptCount : void 0,
                createdUtc: (0, Q.u)(c, "createdUtc") ? null === c.createdUtc ? null : new Date(c.createdUtc) : void 0,
                updatedUtc: (0, Q.u)(c, "updatedUtc") ? null === c.updatedUtc ? null : new Date(c.updatedUtc) : void 0,
                creatingUniverseId: (0, Q.u)(c, "creatingUniverseId") ? c.creatingUniverseId : void 0,
                isAssetHashApproved: (0, Q.u)(c, "isAssetHashApproved") ? c.isAssetHashApproved : void 0,
                visibilityStatus: (0, Q.u)(c, "visibilityStatus") ? c.visibilityStatus : void 0,
                socialLinks: (0, Q.u)(c, "socialLinks") ? null === c.socialLinks ? null : c.socialLinks.map(ah) : void 0,
                meshId: (0, Q.u)(c, "meshId") ? c.meshId : void 0,
                textureId: (0, Q.u)(c, "textureId") ? c.textureId : void 0,
                modelTechnicalDetails: (0, Q.u)(c, "modelTechnicalDetails") ? null == (e = c.modelTechnicalDetails) ? e : {
                    objectMeshSummary: (0, Q.u)(e, "objectMeshSummary") ? null == (f = e.objectMeshSummary) ? f : {
                        triangles: (0, Q.u)(f, "triangles") ? f.triangles : void 0,
                        vertices: (0, Q.u)(f, "vertices") ? f.vertices : void 0
                    } : void 0,
                    instanceCounts: (0, Q.u)(e, "instanceCounts") ? null == (g = e.instanceCounts) ? g : {
                        script: (0, Q.u)(g, "script") ? g.script : void 0,
                        meshPart: (0, Q.u)(g, "meshPart") ? g.meshPart : void 0,
                        animation: (0, Q.u)(g, "animation") ? g.animation : void 0,
                        decal: (0, Q.u)(g, "decal") ? g.decal : void 0,
                        audio: (0, Q.u)(g, "audio") ? g.audio : void 0,
                        tool: (0, Q.u)(g, "tool") ? g.tool : void 0
                    } : void 0
                } : void 0,
                previewAssets: (0, Q.u)(c, "previewAssets") ? ag(c.previewAssets) : void 0,
                categoryPath: (0, Q.u)(c, "categoryPath") ? c.categoryPath : void 0,
                capabilities: (0, Q.u)(c, "capabilities") ? null == (h = c.capabilities) ? h : {
                    shouldSandbox: (0, Q.u)(h, "shouldSandbox") ? h.shouldSandbox : void 0
                } : void 0,
                objectTypes: (0, Q.u)(c, "objectTypes") ? c.objectTypes : void 0
            } : void 0,
            creator: (0, Q.u)(b, "creator") ? null == (i = b.creator) ? i : {
                id: (0, Q.u)(i, "id") ? i.id : void 0,
                name: (0, Q.u)(i, "name") ? i.name : void 0,
                type: (0, Q.u)(i, "type") ? i.type : void 0,
                isVerifiedCreator: (0, Q.u)(i, "isVerifiedCreator") ? i.isVerifiedCreator : void 0,
                latestGroupUpdaterUserId: (0, Q.u)(i, "latestGroupUpdaterUserId") ? i.latestGroupUpdaterUserId : void 0,
                latestGroupUpdaterUserName: (0, Q.u)(i, "latestGroupUpdaterUserName") ? i.latestGroupUpdaterUserName : void 0
            } : void 0,
            voting: (0, Q.u)(b, "voting") ? null == (j = b.voting) ? j : {
                showVotes: (0, Q.u)(j, "showVotes") ? j.showVotes : void 0,
                upVotes: (0, Q.u)(j, "upVotes") ? j.upVotes : void 0,
                downVotes: (0, Q.u)(j, "downVotes") ? j.downVotes : void 0,
                canVote: (0, Q.u)(j, "canVote") ? j.canVote : void 0,
                userVote: (0, Q.u)(j, "userVote") ? j.userVote : void 0,
                hasVoted: (0, Q.u)(j, "hasVoted") ? j.hasVoted : void 0,
                voteCount: (0, Q.u)(j, "voteCount") ? j.voteCount : void 0,
                upVotePercent: (0, Q.u)(j, "upVotePercent") ? j.upVotePercent : void 0
            } : void 0,
            product: (0, Q.u)(b, "product") ? null == (k = b.product) ? k : {
                productId: (0, Q.u)(k, "productId") ? k.productId : void 0,
                price: (0, Q.u)(k, "price") ? k.price : void 0,
                isForSaleOrIsPublicDomain: (0, Q.u)(k, "isForSaleOrIsPublicDomain") ? k.isForSaleOrIsPublicDomain : void 0
            } : void 0,
            fiatProduct: (0, Q.u)(b, "fiatProduct") ? null == (l = b.fiatProduct) ? l : {
                purchasePrice: (0, Q.u)(l, "purchasePrice") ? null == (m = l.purchasePrice) ? m : {
                    currencyCode: (0, Q.u)(m, "currencyCode") ? m.currencyCode : void 0,
                    quantity: (0, Q.u)(m, "quantity") ? as(m.quantity) : void 0
                } : void 0,
                published: (0, Q.u)(l, "published") ? l.published : void 0,
                purchasable: (0, Q.u)(l, "purchasable") ? l.purchasable : void 0,
                isFree: (0, Q.u)(l, "isFree") ? l.isFree : void 0
            } : void 0
        }
    }

    function aK(a, b) {
        var c, d;
        return null == a ? a : {
            totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
            filteredKeyword: (0, Q.u)(a, "filteredKeyword") ? a.filteredKeyword : void 0,
            searchDebugInfo: (0, Q.u)(a, "searchDebugInfo") ? az(a.searchDebugInfo) : void 0,
            spellCheckerResult: (0, Q.u)(a, "spellCheckerResult") ? null == (c = a.spellCheckerResult) ? c : {
                correctionState: (0, Q.u)(c, "correctionState") ? c.correctionState : void 0,
                correctedQuery: (0, Q.u)(c, "correctedQuery") ? c.correctedQuery : void 0,
                userQuery: (0, Q.u)(c, "userQuery") ? c.userQuery : void 0
            } : void 0,
            queryFacets: (0, Q.u)(a, "queryFacets") ? null == (d = a.queryFacets) ? d : {
                appliedFacets: (0, Q.u)(d, "appliedFacets") ? d.appliedFacets : void 0,
                availableFacets: (0, Q.u)(d, "availableFacets") ? d.availableFacets : void 0
            } : void 0,
            imageSearchStatus: (0, Q.u)(a, "imageSearchStatus") ? a.imageSearchStatus : void 0,
            previousPageCursor: (0, Q.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
            nextPageCursor: (0, Q.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
            data: (0, Q.u)(a, "data") ? null === a.data ? null : a.data.map(aA) : void 0
        }
    }
    var aL = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return ac(b, a), b.prototype.frontendFlagsGetAllUserSettingsRaw = function(a) {
                return ae(this, void 0, void 0, function() {
                    var b, c, d;
                    return af(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/frontend-flags/user-settings",
                                    schemaPath: "/v1/frontend-flags/user-settings",
                                    method: "GET",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new Q.H(d, function(a) {
                                    return null == a ? a : {
                                        data: (0, Q.u)(a, "data") ? a.data : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.frontendFlagsGetAllUserSettings = function(a) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(b) {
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
            }, b.prototype.frontendFlagsGetUserSettingRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.featureKey || void 0 === a.featureKey) throw new Q.w("featureKey", "Required parameter requestParameters.featureKey was null or undefined when calling frontendFlagsGetUserSetting.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/frontend-flags/user-settings/{featureKey}".replace("{".concat("featureKey", "}"), encodeURIComponent(String(a.featureKey))),
                                    schemaPath: "/v1/frontend-flags/user-settings/{featureKey}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        featureKey: a.featureKey,
                                        value: (0, Q.u)(a, "value") ? a.value : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.frontendFlagsGetUserSetting = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.frontendFlagsGetValuesRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, a.flags && (c.flags = a.flags), d = {}, [4, this.request({
                                    path: "/v1/frontend-flags/values",
                                    schemaPath: "/v1/frontend-flags/values",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, Q.u)(a, "data") ? a.data : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.frontendFlagsGetValues = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.frontendFlagsSetUserSettingRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.featureKey || void 0 === a.featureKey) throw new Q.w("featureKey", "Required parameter requestParameters.featureKey was null or undefined when calling frontendFlagsSetUserSetting.");
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/frontend-flags/user-settings/{featureKey}".replace("{".concat("featureKey", "}"), encodeURIComponent(String(a.featureKey))),
                                    schemaPath: "/v1/frontend-flags/user-settings/{featureKey}",
                                    method: "PUT",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            value: a.value
                                        }
                                    }(a.updateUserSettingRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.V(e)]
                        }
                    })
                })
            }, b.prototype.frontendFlagsSetUserSetting = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.frontendFlagsSetUserSettingRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b
        }(Q._),
        aM = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            ac(b, a), b.prototype.homeGetAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling homeGetAssets.");
                                if (null === a.section || void 0 === a.section) throw new Q.w("section", "Required parameter requestParameters.section was null or undefined when calling homeGetAssets.");
                                return c = {}, void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.locale && (c.locale = a.locale), void 0 !== a.placeId && (c.placeId = a.placeId), void 0 !== a.assetsInCameraVicinity && (c.assetsInCameraVicinity = a.assetsInCameraVicinity), void 0 !== a.assetsInCameraViewport && (c.assetsInCameraViewport = a.assetsInCameraViewport), void 0 !== a.minPriceInCents && (c.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (c.maxPriceInCents = a.maxPriceInCents), a.includedInstanceTypes && (c.includedInstanceTypes = a.includedInstanceTypes), d = {}, [4, this.request({
                                    path: "/v1/home/{assetType}/section/{section}/assets".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))).replace("{".concat("section", "}"), encodeURIComponent(String(a.section))),
                                    schemaPath: "/v1/home/{assetType}/section/{section}/assets",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                        searchDebugInfo: (0, Q.u)(a, "searchDebugInfo") ? az(a.searchDebugInfo) : void 0,
                                        previousPageCursor: (0, Q.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, Q.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, Q.u)(a, "data") ? null === a.data ? null : a.data.map(aA) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.homeGetAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.homeGetAssetsV2Raw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling homeGetAssetsV2.");
                                if (null === a.section || void 0 === a.section) throw new Q.w("section", "Required parameter requestParameters.section was null or undefined when calling homeGetAssetsV2.");
                                return c = {}, void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.locale && (c.locale = a.locale), void 0 !== a.placeId && (c.placeId = a.placeId), void 0 !== a.assetsInCameraVicinity && (c.assetsInCameraVicinity = a.assetsInCameraVicinity), void 0 !== a.assetsInCameraViewport && (c.assetsInCameraViewport = a.assetsInCameraViewport), void 0 !== a.minPriceInCents && (c.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (c.maxPriceInCents = a.maxPriceInCents), a.includedInstanceTypes && (c.includedInstanceTypes = a.includedInstanceTypes), d = {}, [4, this.request({
                                    path: "/v2/home/{assetType}/section/{section}/assets".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))).replace("{".concat("section", "}"), encodeURIComponent(String(a.section))),
                                    schemaPath: "/v2/home/{assetType}/section/{section}/assets",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        nextPageToken: (0, Q.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
                                        creatorStoreAssets: null === a.creatorStoreAssets ? null : a.creatorStoreAssets.map(av),
                                        totalResults: a.totalResults
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.homeGetAssetsV2 = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.homeGetConfigurationRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling homeGetConfiguration.");
                                return c = {}, void 0 !== a.locale && (c.locale = a.locale), void 0 !== a.placeId && (c.placeId = a.placeId), d = {}, [4, this.request({
                                    path: "/v1/home/{assetType}/configuration".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/home/{assetType}/configuration",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        sections: (0, Q.u)(a, "sections") ? null === a.sections ? null : a.sections.map(aE) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.homeGetConfiguration = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.homeGetConfigurationV2Raw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.locale && (c.locale = a.locale), void 0 !== a.placeId && (c.placeId = a.placeId), d = {}, [4, this.request({
                                    path: "/v2/home/configuration",
                                    schemaPath: "/v2/home/configuration",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return function a(b) {
                                        var c, d, e, f;
                                        return null == (c = b) ? c : {
                                            displayName: (0, Q.u)(c, "displayName") ? c.displayName : void 0,
                                            categoryPath: (0, Q.u)(c, "categoryPath") ? c.categoryPath : void 0,
                                            layout: (0, Q.u)(c, "layout") ? c.layout : void 0,
                                            showChildCategoryRow: (0, Q.u)(c, "showChildCategoryRow") ? c.showChildCategoryRow : void 0,
                                            swimlanes: (0, Q.u)(c, "swimlanes") ? null === c.swimlanes ? null : c.swimlanes.map(aF) : void 0,
                                            defaultGrid: (0, Q.u)(c, "defaultGrid") ? null == (d = c.defaultGrid) ? d : {
                                                swimlane: (0, Q.u)(d, "swimlane") ? null == (e = d.swimlane) ? e : {
                                                    name: (0, Q.u)(e, "name") ? e.name : void 0,
                                                    displayName: (0, Q.u)(e, "displayName") ? e.displayName : void 0,
                                                    overrideCategoryPath: (0, Q.u)(e, "overrideCategoryPath") ? e.overrideCategoryPath : void 0,
                                                    categoryPath: (0, Q.u)(e, "categoryPath") ? e.categoryPath : void 0
                                                } : void 0,
                                                categoryPath: (0, Q.u)(d, "categoryPath") ? d.categoryPath : void 0
                                            } : void 0,
                                            children: (0, Q.u)(c, "children") ? null === c.children ? null : c.children.map(a) : void 0,
                                            thumbnail: (0, Q.u)(c, "thumbnail") ? null == (f = c.thumbnail) ? f : {
                                                assetId: (0, Q.u)(f, "assetId") ? f.assetId : void 0,
                                                backgroundColor: (0, Q.u)(f, "backgroundColor") ? f.backgroundColor : void 0
                                            } : void 0
                                        }
                                    }(a)
                                })]
                        }
                    })
                })
            }, b.prototype.homeGetConfigurationV2 = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
        }(Q._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            ac(b, a), b.prototype.savesBulkDeleteSavesRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/saves:bulkDelete",
                                    schemaPath: "/v1/saves:bulkDelete",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            targets: null === a.targets ? null : a.targets.map(am)
                                        }
                                    }(a.bulkDeleteSavesRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        deletedCount: (0, Q.u)(a, "deletedCount") ? a.deletedCount : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.savesBulkDeleteSaves = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.savesCreateSaveRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/saves",
                                    schemaPath: "/v1/saves",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            targetType: a.targetType,
                                            targetId: a.targetId,
                                            collectionName: a.collectionName
                                        }
                                    }(a.createSaveRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.V(e)]
                        }
                    })
                })
            }, b.prototype.savesCreateSave = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.savesCreateSaveRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.savesDeleteSaveRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.targetType && (c.targetType = a.targetType), void 0 !== a.targetId && (c.targetId = a.targetId), void 0 !== a.collectionName && (c.collectionName = a.collectionName), d = {}, [4, this.request({
                                    path: "/v1/saves",
                                    schemaPath: "/v1/saves",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.V(e)]
                        }
                    })
                })
            }, b.prototype.savesDeleteSave = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.savesDeleteSaveRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.savesGetSavesRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.targetType && (c.targetType = a.targetType), void 0 !== a.targetId && (c.targetId = a.targetId), void 0 !== a.collectionName && (c.collectionName = a.collectionName), void 0 !== a.sortBy && (c.sortBy = a.sortBy), void 0 !== a.sortDirection && (c.sortDirection = a.sortDirection), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.page && (c.page = a.page), void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.hideOwnedAssets && (c.hideOwnedAssets = a.hideOwnedAssets), d = {}, [4, this.request({
                                    path: "/v1/saves",
                                    schemaPath: "/v1/saves",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        totalCount: a.totalCount,
                                        saves: null === a.saves ? null : a.saves.map(aw)
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.savesGetSaves = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
        }(Q._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return ac(b, a), b.prototype.toolboxGetAssetDetailsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.id || void 0 === a.id) throw new Q.w("id", "Required parameter requestParameters.id was null or undefined when calling toolboxGetAssetDetails.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/assets/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                    schemaPath: "/v2/assets/{id}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return av(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetAssetDetails = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetAudioRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.minDuration && (c.minDuration = a.minDuration), void 0 !== a.maxDuration && (c.maxDuration = a.maxDuration), void 0 !== a.sortDirection && (c.sortDirection = a.sortDirection), void 0 !== a.artist && (c.artist = a.artist), void 0 !== a.album && (c.album = a.album), a.audioTypes && (c.audioTypes = a.audioTypes), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), d = {}, [4, this.request({
                                    path: "/v1/audio",
                                    schemaPath: "/v1/audio",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetAudio = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetCreationAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.ownerId || void 0 === a.ownerId) throw new Q.w("ownerId", "Required parameter requestParameters.ownerId was null or undefined when calling toolboxGetCreationAssets.");
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetCreationAssets.");
                                return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.separateModelsAndPackages && (c.separateModelsAndPackages = a.separateModelsAndPackages), void 0 !== a.includeSharedAssets && (c.includeSharedAssets = a.includeSharedAssets), d = {}, [4, this.request({
                                    path: "/v1/creations/group/{ownerId}/{assetType}".replace("{".concat("ownerId", "}"), encodeURIComponent(String(a.ownerId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/creations/group/{ownerId}/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetCreationAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetCreatorInsightsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetCreatorInsights.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/insights/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/insights/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return a.map(an)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetCreatorInsights = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetDecalsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), d = {}, [4, this.request({
                                    path: "/v1/decals",
                                    schemaPath: "/v1/decals",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetDecals = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetInventoryAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new Q.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetInventoryAssets.");
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetInventoryAssets.");
                                return c = {}, void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), a.creatorTargetIds && (c.creatorTargetIds = a.creatorTargetIds), a.groupTargetIds && (c.groupTargetIds = a.groupTargetIds), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.excludeGroupCreations && (c.excludeGroupCreations = a.excludeGroupCreations), void 0 !== a.allPackagesAndModels && (c.allPackagesAndModels = a.allPackagesAndModels), d = {}, [4, this.request({
                                    path: "/v1/inventory/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/inventory/user/{userId}/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetInventoryAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetItemsDetailsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.assetIds && (c.assetIds = a.assetIds), d = {}, [4, this.request({
                                    path: "/v1/items/details",
                                    schemaPath: "/v1/items/details",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        data: (0, Q.u)(a, "data") ? null === a.data ? null : a.data.map(aJ) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetItemsDetails = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetLegacyInsertServiceFreeAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetLegacyInsertServiceFreeAssets.");
                                return c = {}, void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), d = {}, [4, this.request({
                                    path: "/v1/legacy-insert-service/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/legacy-insert-service/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        totalCount: (0, Q.u)(a, "TotalCount") ? a.TotalCount : void 0,
                                        currentStartIndex: (0, Q.u)(a, "CurrentStartIndex") ? a.CurrentStartIndex : void 0,
                                        results: (0, Q.u)(a, "Results") ? null === a.Results ? null : a.Results.map(aG) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetLegacyInsertServiceFreeAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetMarketplaceAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetMarketplaceAssets.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), a.assetSubTypes && (c.assetSubTypes = a.assetSubTypes), a.excludeAssetSubTypes && (c.excludeAssetSubTypes = a.excludeAssetSubTypes), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.minDuration && (c.minDuration = a.minDuration), void 0 !== a.maxDuration && (c.maxDuration = a.maxDuration), void 0 !== a.sortDirection && (c.sortDirection = a.sortDirection), void 0 !== a.artist && (c.artist = a.artist), void 0 !== a.album && (c.album = a.album), a.audioTypes && (c.audioTypes = a.audioTypes), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (c.searchSource = a.searchSource), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), void 0 !== a.categoryPath && (c.categoryPath = a.categoryPath), void 0 !== a.minPriceInCents && (c.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (c.maxPriceInCents = a.maxPriceInCents), a.includedInstanceTypes && (c.includedInstanceTypes = a.includedInstanceTypes), void 0 !== a.includeAllPublishedAssets && (c.includeAllPublishedAssets = a.includeAllPublishedAssets), void 0 !== a.musicChartType && (c.musicChartType = a.musicChartType), d = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                    path: "/v1/marketplace/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/marketplace/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetMarketplaceAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetMarketplaceAssetsV2Raw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return af(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetMarketplaceAssetsV2.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), a.assetSubTypes && (c.assetSubTypes = a.assetSubTypes), a.excludeAssetSubTypes && (c.excludeAssetSubTypes = a.excludeAssetSubTypes), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.minDuration && (c.minDuration = a.minDuration), void 0 !== a.maxDuration && (c.maxDuration = a.maxDuration), void 0 !== a.sortDirection && (c.sortDirection = a.sortDirection), void 0 !== a.artist && (c.artist = a.artist), void 0 !== a.album && (c.album = a.album), a.audioTypes && (c.audioTypes = a.audioTypes), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (c.searchSource = a.searchSource), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), d = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), e = (0, Q.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, void 0 !== a.image && e.append("image", a.image), [4, this.request({
                                    path: "/v1/marketplace/{assetType}".replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/marketplace/{assetType}",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new Q.H(f, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetMarketplaceAssetsV2 = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetMeshesRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), d = {}, [4, this.request({
                                    path: "/v1/meshes",
                                    schemaPath: "/v1/meshes",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetMeshes = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetModelsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), a.assetSubTypes && (c.assetSubTypes = a.assetSubTypes), a.excludeAssetSubTypes && (c.excludeAssetSubTypes = a.excludeAssetSubTypes), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (c.searchSource = a.searchSource), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), void 0 !== a.minPriceInCents && (c.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (c.maxPriceInCents = a.maxPriceInCents), a.modelInstanceTypeFilter && (c.modelInstanceTypeFilter = a.modelInstanceTypeFilter), d = {}, [4, this.request({
                                    path: "/v1/models",
                                    schemaPath: "/v1/models",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetModels = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetPluginsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.searchSource && (c.searchSource = a.searchSource), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), void 0 !== a.minPriceInCents && (c.minPriceInCents = a.minPriceInCents), void 0 !== a.maxPriceInCents && (c.maxPriceInCents = a.maxPriceInCents), d = {}, [4, this.request({
                                    path: "/v1/plugins",
                                    schemaPath: "/v1/plugins",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetPlugins = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetRecentAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new Q.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetRecentAssets.");
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetRecentAssets.");
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), d = {}, [4, this.request({
                                    path: "/v1/recent/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/recent/user/{userId}/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetRecentAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetUserCreationAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new Q.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetUserCreationAssets.");
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetUserCreationAssets.");
                                return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.separateModelsAndPackages && (c.separateModelsAndPackages = a.separateModelsAndPackages), d = {}, [4, this.request({
                                    path: "/v1/creations/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/creations/user/{userId}/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetUserCreationAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetUserFavoriteAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new Q.w("userId", "Required parameter requestParameters.userId was null or undefined when calling toolboxGetUserFavoriteAssets.");
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetUserFavoriteAssets.");
                                return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.isPrevious && (c.isPrevious = a.isPrevious), d = {}, [4, this.request({
                                    path: "/v1/favorites/user/{userId}/{assetType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("assetType", "}"), encodeURIComponent(String(a.assetType))),
                                    schemaPath: "/v1/favorites/user/{userId}/{assetType}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        previousPageCursor: (0, Q.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                        nextPageCursor: (0, Q.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                        data: (0, Q.u)(a, "data") ? null === a.data ? null : a.data.map(av) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetUserFavoriteAssets = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxGetVideosRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.keyword && (c.keyword = a.keyword), void 0 !== a.creatorType && (c.creatorType = a.creatorType), void 0 !== a.creatorTargetId && (c.creatorTargetId = a.creatorTargetId), void 0 !== a.uiSortIntent && (c.uiSortIntent = a.uiSortIntent), void 0 !== a.tags && (c.tags = a.tags), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.querySource && (c.querySource = a.querySource), void 0 !== a.originalUserQuery && (c.originalUserQuery = a.originalUserQuery), void 0 !== a.originalCorrection && (c.originalCorrection = a.originalCorrection), a.facets && (c.facets = a.facets), d = {}, [4, this.request({
                                    path: "/v1/videos",
                                    schemaPath: "/v1/videos",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aK(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetVideos = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxGetVoteRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new Q.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling toolboxGetVote.");
                                if (null === a.assetType || void 0 === a.assetType) throw new Q.w("assetType", "Required parameter requestParameters.assetType was null or undefined when calling toolboxGetVote.");
                                return c = {}, void 0 !== a.assetId && (c.assetId = a.assetId), void 0 !== a.assetType && (c.assetType = a.assetType), d = {}, [4, this.request({
                                    path: "/v1/voting/vote",
                                    schemaPath: "/v1/voting/vote",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return null == a ? a : {
                                        userVote: (0, Q.u)(a, "userVote") ? a.userVote : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxGetVote = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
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
            }, b.prototype.toolboxInsertAssetRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new Q.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling toolboxInsertAsset.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/insert/asset/{assetId}".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/insert/asset/{assetId}",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.V(e)]
                        }
                    })
                })
            }, b.prototype.toolboxInsertAsset = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    return af(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.toolboxInsertAssetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.toolboxSearchCreatorStoreAssetsRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/assets:search",
                                    schemaPath: "/v2/assets:search",
                                    method: "POST",
                                    headers: d,
                                    query: c,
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
                                                    audioTypes: void 0 === a.audioTypes ? void 0 : null === a.audioTypes ? null : a.audioTypes.map(ak),
                                                    minDurationSeconds: a.minDurationSeconds,
                                                    maxDurationSeconds: a.maxDurationSeconds,
                                                    artist: a.artist,
                                                    album: a.album,
                                                    musicChartType: a.musicChartType
                                                }
                                            }(a.audioSearchFilters),
                                            modelSearchFilters: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    includedSubTypes: void 0 === a.includedSubTypes ? void 0 : null === a.includedSubTypes ? null : a.includedSubTypes.map(ap),
                                                    excludedSubTypes: void 0 === a.excludedSubTypes ? void 0 : null === a.excludedSubTypes ? null : a.excludedSubTypes.map(ap),
                                                    includedInstanceTypes: void 0 === a.includedInstanceTypes ? void 0 : null === a.includedInstanceTypes ? null : a.includedInstanceTypes.map(aH)
                                                }
                                            }(a.modelSearchFilters)
                                        }
                                    }(a.searchCreatorStoreAssetsRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aI(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxSearchCreatorStoreAssets = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b.prototype.toolboxSearchCreatorStoreAssetsDeprecatedRaw = function(a, b) {
                return ae(this, void 0, void 0, function() {
                    var c, d, e;
                    return af(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.searchCategoryType && (c.searchCategoryType = a.searchCategoryType), void 0 !== a.query && (c.query = a.query), a.modelSubTypes && (c.modelSubTypes = a.modelSubTypes), a.excludedModelSubTypes && (c.excludedModelSubTypes = a.excludedModelSubTypes), void 0 !== a.creator && (c.creator = a.creator), void 0 !== a.userId && (c.userId = a.userId), void 0 !== a.groupId && (c.groupId = a.groupId), void 0 !== a.pageToken && (c.pageToken = a.pageToken), void 0 !== a.pageNumber && (c.pageNumber = a.pageNumber), void 0 !== a.maxPageSize && (c.maxPageSize = a.maxPageSize), void 0 !== a.sortDirection && (c.sortDirection = a.sortDirection), void 0 !== a.sortCategory && (c.sortCategory = a.sortCategory), void 0 !== a.audioMinDurationSeconds && (c.audioMinDurationSeconds = a.audioMinDurationSeconds), void 0 !== a.audioMaxDurationSeconds && (c.audioMaxDurationSeconds = a.audioMaxDurationSeconds), void 0 !== a.audioArtist && (c.audioArtist = a.audioArtist), void 0 !== a.audioAlbum && (c.audioAlbum = a.audioAlbum), a.audioTypes && (c.audioTypes = a.audioTypes), a.includedInstanceTypes && (c.includedInstanceTypes = a.includedInstanceTypes), void 0 !== a.includeOnlyVerifiedCreators && (c.includeOnlyVerifiedCreators = a.includeOnlyVerifiedCreators), void 0 !== a.minPriceCents && (c.minPriceCents = a.minPriceCents), void 0 !== a.maxPriceCents && (c.maxPriceCents = a.maxPriceCents), a.facets && (c.facets = a.facets), a.tags && (c.tags = a.tags), void 0 !== a.categoryPath && (c.categoryPath = a.categoryPath), void 0 !== a.searchView && (c.searchView = a.searchView), void 0 !== a.musicChartType && (c.musicChartType = a.musicChartType), void 0 !== a.swimlane && (c.swimlane = a.swimlane), d = {}, [4, this.request({
                                    path: "/v2/assets:search",
                                    schemaPath: "/v2/assets:search",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new Q.H(e, function(a) {
                                    return aI(a)
                                })]
                        }
                    })
                })
            }, b.prototype.toolboxSearchCreatorStoreAssetsDeprecated = function() {
                return ae(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), af(this, function(c) {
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
            }, b
        }(Q._)),
        aN = a.i(903351),
        aO = a.i(249024),
        aP = a.i(590404),
        aQ = a.i(307640),
        aR = a.i(220100),
        aS = a.i(252842),
        aT = a.i(532362);

    function aU(a, b) {
        (null == b || b > a.length) && (b = a.length);
        for (var c = 0, d = Array(b); c < b; c++) d[c] = a[c];
        return d
    }
    let aV = Object.entries,
        aW = Object.setPrototypeOf,
        aX = Object.isFrozen,
        aY = Object.getPrototypeOf,
        aZ = Object.getOwnPropertyDescriptor,
        a$ = Object.freeze,
        a_ = Object.seal,
        a0 = Object.create,
        a1 = "u" > typeof Reflect && Reflect,
        a2 = a1.apply,
        a3 = a1.construct;
    a$ || (a$ = function(a) {
        return a
    }), a_ || (a_ = function(a) {
        return a
    }), a2 || (a2 = function(a, b) {
        for (var c = arguments.length, d = Array(c > 2 ? c - 2 : 0), e = 2; e < c; e++) d[e - 2] = arguments[e];
        return a.apply(b, d)
    }), a3 || (a3 = function(a) {
        for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
        return new a(...c)
    });
    let a4 = bo(Array.prototype.forEach),
        a5 = bo(Array.prototype.lastIndexOf),
        a6 = bo(Array.prototype.pop),
        a7 = bo(Array.prototype.push),
        a8 = bo(Array.prototype.splice),
        a9 = Array.isArray,
        ba = bo(String.prototype.toLowerCase),
        bb = bo(String.prototype.toString),
        bc = bo(String.prototype.match),
        bd = bo(String.prototype.replace),
        be = bo(String.prototype.indexOf),
        bf = bo(String.prototype.trim),
        bg = bo(Number.prototype.toString),
        bh = bo(Boolean.prototype.toString),
        bi = "u" < typeof BigInt ? null : bo(BigInt.prototype.toString),
        bj = "u" < typeof Symbol ? null : bo(Symbol.prototype.toString),
        bk = bo(Object.prototype.hasOwnProperty),
        bl = bo(Object.prototype.toString),
        bm = bo(RegExp.prototype.test),
        bn = (bQ = TypeError, function() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return a3(bQ, b)
        });

    function bo(a) {
        return function(b) {
            b instanceof RegExp && (b.lastIndex = 0);
            for (var c = arguments.length, d = Array(c > 1 ? c - 1 : 0), e = 1; e < c; e++) d[e - 1] = arguments[e];
            return a2(a, b, d)
        }
    }

    function bp(a, b) {
        let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : ba;
        if (aW && aW(a, null), !a9(b)) return a;
        let d = b.length;
        for (; d--;) {
            let e = b[d];
            if ("string" == typeof e) {
                let a = c(e);
                a !== e && (aX(b) || (b[d] = a), e = a)
            }
            a[e] = !0
        }
        return a
    }

    function bq(a) {
        let b = a0(null);
        for (let d of aV(a)) {
            var c = function(a) {
                if (Array.isArray(a)) return a
            }(d) || function(a) {
                var b = null == a ? null : "u" > typeof Symbol && a[Symbol.iterator] || a["@@iterator"];
                if (null != b) {
                    var c, d, e, f, g = [],
                        h = !0,
                        i = !1;
                    try {
                        e = (b = b.call(a)).next, !1;
                        for (; !(h = (c = e.call(b)).done) && (g.push(c.value), 2 !== g.length); h = !0);
                    } catch (a) {
                        i = !0, d = a
                    } finally {
                        try {
                            if (!h && null != b.return && (f = b.return(), Object(f) !== f)) return
                        } finally {
                            if (i) throw d
                        }
                    }
                    return g
                }
            }(d) || function(a) {
                if (a) {
                    if ("string" == typeof a) return aU(a, 2);
                    var b = ({}).toString.call(a).slice(8, -1);
                    return "Object" === b && a.constructor && (b = a.constructor.name), "Map" === b || "Set" === b ? Array.from(a) : "Arguments" === b || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(b) ? aU(a, 2) : void 0
                }
            }(d) || function() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }();
            let e = c[0],
                f = c[1];
            bk(a, e) && (a9(f) ? b[e] = function(a) {
                for (let b = 0; b < a.length; b++) bk(a, b) || (a[b] = null);
                return a
            }(f) : f && "object" == typeof f && f.constructor === Object ? b[e] = bq(f) : b[e] = f)
        }
        return b
    }

    function br(a, b) {
        for (; null !== a;) {
            let c = aZ(a, b);
            if (c) {
                if (c.get) return bo(c.get);
                if ("function" == typeof c.value) return bo(c.value)
            }
            a = aY(a)
        }
        return function() {
            return null
        }
    }
    let bs = a$(["a", "abbr", "acronym", "address", "area", "article", "aside", "audio", "b", "bdi", "bdo", "big", "blink", "blockquote", "body", "br", "button", "canvas", "caption", "center", "cite", "code", "col", "colgroup", "content", "data", "datalist", "dd", "decorator", "del", "details", "dfn", "dialog", "dir", "div", "dl", "dt", "element", "em", "fieldset", "figcaption", "figure", "font", "footer", "form", "h1", "h2", "h3", "h4", "h5", "h6", "head", "header", "hgroup", "hr", "html", "i", "img", "input", "ins", "kbd", "label", "legend", "li", "main", "map", "mark", "marquee", "menu", "menuitem", "meter", "nav", "nobr", "ol", "optgroup", "option", "output", "p", "picture", "pre", "progress", "q", "rp", "rt", "ruby", "s", "samp", "search", "section", "select", "shadow", "slot", "small", "source", "spacer", "span", "strike", "strong", "style", "sub", "summary", "sup", "table", "tbody", "td", "template", "textarea", "tfoot", "th", "thead", "time", "tr", "track", "tt", "u", "ul", "var", "video", "wbr"]),
        bt = a$(["svg", "a", "altglyph", "altglyphdef", "altglyphitem", "animatecolor", "animatemotion", "animatetransform", "circle", "clippath", "defs", "desc", "ellipse", "enterkeyhint", "exportparts", "filter", "font", "g", "glyph", "glyphref", "hkern", "image", "inputmode", "line", "lineargradient", "marker", "mask", "metadata", "mpath", "part", "path", "pattern", "polygon", "polyline", "radialgradient", "rect", "stop", "style", "switch", "symbol", "text", "textpath", "title", "tref", "tspan", "view", "vkern"]),
        bu = a$(["feBlend", "feColorMatrix", "feComponentTransfer", "feComposite", "feConvolveMatrix", "feDiffuseLighting", "feDisplacementMap", "feDistantLight", "feDropShadow", "feFlood", "feFuncA", "feFuncB", "feFuncG", "feFuncR", "feGaussianBlur", "feImage", "feMerge", "feMergeNode", "feMorphology", "feOffset", "fePointLight", "feSpecularLighting", "feSpotLight", "feTile", "feTurbulence"]),
        bv = a$(["animate", "color-profile", "cursor", "discard", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "foreignobject", "hatch", "hatchpath", "mesh", "meshgradient", "meshpatch", "meshrow", "missing-glyph", "script", "set", "solidcolor", "unknown", "use"]),
        bw = a$(["math", "menclose", "merror", "mfenced", "mfrac", "mglyph", "mi", "mlabeledtr", "mmultiscripts", "mn", "mo", "mover", "mpadded", "mphantom", "mroot", "mrow", "ms", "mspace", "msqrt", "mstyle", "msub", "msup", "msubsup", "mtable", "mtd", "mtext", "mtr", "munder", "munderover", "mprescripts"]),
        bx = a$(["maction", "maligngroup", "malignmark", "mlongdiv", "mscarries", "mscarry", "msgroup", "mstack", "msline", "msrow", "semantics", "annotation", "annotation-xml", "mprescripts", "none"]),
        by = a$(["#text"]),
        bz = a$(["accept", "action", "align", "alt", "autocapitalize", "autocomplete", "autopictureinpicture", "autoplay", "background", "bgcolor", "border", "capture", "cellpadding", "cellspacing", "checked", "cite", "class", "clear", "color", "cols", "colspan", "command", "commandfor", "controls", "controlslist", "coords", "crossorigin", "datetime", "decoding", "default", "dir", "disabled", "disablepictureinpicture", "disableremoteplayback", "download", "draggable", "enctype", "enterkeyhint", "exportparts", "face", "for", "headers", "height", "hidden", "high", "href", "hreflang", "id", "inert", "inputmode", "integrity", "ismap", "kind", "label", "lang", "list", "loading", "loop", "low", "max", "maxlength", "media", "method", "min", "minlength", "multiple", "muted", "name", "nonce", "noshade", "novalidate", "nowrap", "open", "optimum", "part", "pattern", "placeholder", "playsinline", "popover", "popovertarget", "popovertargetaction", "poster", "preload", "pubdate", "radiogroup", "readonly", "rel", "required", "rev", "reversed", "role", "rows", "rowspan", "spellcheck", "scope", "selected", "shape", "size", "sizes", "slot", "span", "srclang", "start", "src", "srcset", "step", "style", "summary", "tabindex", "title", "translate", "type", "usemap", "valign", "value", "width", "wrap", "xmlns"]),
        bA = a$(["accent-height", "accumulate", "additive", "alignment-baseline", "amplitude", "ascent", "attributename", "attributetype", "azimuth", "basefrequency", "baseline-shift", "begin", "bias", "by", "class", "clip", "clippathunits", "clip-path", "clip-rule", "color", "color-interpolation", "color-interpolation-filters", "color-profile", "color-rendering", "cx", "cy", "d", "dx", "dy", "diffuseconstant", "direction", "display", "divisor", "dur", "edgemode", "elevation", "end", "exponent", "fill", "fill-opacity", "fill-rule", "filter", "filterunits", "flood-color", "flood-opacity", "font-family", "font-size", "font-size-adjust", "font-stretch", "font-style", "font-variant", "font-weight", "fx", "fy", "g1", "g2", "glyph-name", "glyphref", "gradientunits", "gradienttransform", "height", "href", "id", "image-rendering", "in", "in2", "intercept", "k", "k1", "k2", "k3", "k4", "kerning", "keypoints", "keysplines", "keytimes", "lang", "lengthadjust", "letter-spacing", "kernelmatrix", "kernelunitlength", "lighting-color", "local", "marker-end", "marker-mid", "marker-start", "markerheight", "markerunits", "markerwidth", "maskcontentunits", "maskunits", "max", "mask", "mask-type", "media", "method", "mode", "min", "name", "numoctaves", "offset", "operator", "opacity", "order", "orient", "orientation", "origin", "overflow", "paint-order", "path", "pathlength", "patterncontentunits", "patterntransform", "patternunits", "points", "preservealpha", "preserveaspectratio", "primitiveunits", "r", "rx", "ry", "radius", "refx", "refy", "repeatcount", "repeatdur", "restart", "result", "rotate", "scale", "seed", "shape-rendering", "slope", "specularconstant", "specularexponent", "spreadmethod", "startoffset", "stddeviation", "stitchtiles", "stop-color", "stop-opacity", "stroke-dasharray", "stroke-dashoffset", "stroke-linecap", "stroke-linejoin", "stroke-miterlimit", "stroke-opacity", "stroke", "stroke-width", "style", "surfacescale", "systemlanguage", "tabindex", "tablevalues", "targetx", "targety", "transform", "transform-origin", "text-anchor", "text-decoration", "text-rendering", "textlength", "type", "u1", "u2", "unicode", "values", "viewbox", "visibility", "version", "vert-adv-y", "vert-origin-x", "vert-origin-y", "width", "word-spacing", "wrap", "writing-mode", "xchannelselector", "ychannelselector", "x", "x1", "x2", "xmlns", "y", "y1", "y2", "z", "zoomandpan"]),
        bB = a$(["accent", "accentunder", "align", "bevelled", "close", "columnalign", "columnlines", "columnspacing", "columnspan", "denomalign", "depth", "dir", "display", "displaystyle", "encoding", "fence", "frame", "height", "href", "id", "largeop", "length", "linethickness", "lquote", "lspace", "mathbackground", "mathcolor", "mathsize", "mathvariant", "maxsize", "minsize", "movablelimits", "notation", "numalign", "open", "rowalign", "rowlines", "rowspacing", "rowspan", "rspace", "rquote", "scriptlevel", "scriptminsize", "scriptsizemultiplier", "selection", "separator", "separators", "stretchy", "subscriptshift", "supscriptshift", "symmetric", "voffset", "width", "xmlns"]),
        bC = a$(["xlink:href", "xml:id", "xlink:title", "xml:space", "xmlns:xlink"]),
        bD = a_(/{{[\w\W]*|^[\w\W]*}}/g),
        bE = a_(/<%[\w\W]*|^[\w\W]*%>/g),
        bF = a_(/\${[\w\W]*/g),
        bG = a_(/^data-[\-\w.\u00B7-\uFFFF]+$/),
        bH = a_(/^aria-[\-\w]+$/),
        bI = a_(/^(?:(?:(?:f|ht)tps?|mailto|tel|callto|sms|cid|xmpp|matrix):|[^a-z]|[a-z+.\-]+(?:[^a-z+.\-:]|$))/i),
        bJ = a_(/^(?:\w+script|data):/i),
        bK = a_(/[\u0000-\u0020\u00A0\u1680\u180E\u2000-\u2029\u205F\u3000]/g),
        bL = a_(/^html$/i),
        bM = a_(/^[a-z][.\w]*(-[.\w]+)+$/i),
        bN = function(a, b) {
            if ("object" != typeof a || "function" != typeof a.createPolicy) return null;
            let c = null,
                d = "data-tt-policy-suffix";
            b && b.hasAttribute(d) && (c = b.getAttribute(d));
            let e = "dompurify" + (c ? "#" + c : "");
            try {
                return a.createPolicy(e, {
                    createHTML: a => a,
                    createScriptURL: a => a
                })
            } catch (a) {
                return console.warn("TrustedTypes policy " + e + " could not be created."), null
            }
        },
        bO = function() {
            return {
                afterSanitizeAttributes: [],
                afterSanitizeElements: [],
                afterSanitizeShadowDOM: [],
                beforeSanitizeAttributes: [],
                beforeSanitizeElements: [],
                beforeSanitizeShadowDOM: [],
                uponSanitizeAttribute: [],
                uponSanitizeElement: [],
                uponSanitizeShadowNode: []
            }
        };
    var bP = function a() {
        let b, c = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "u" < typeof window ? null : window,
            d = b => a(b);
        if (d.version = "3.4.5", d.removed = [], !c || !c.document || 9 !== c.document.nodeType || !c.Element) return d.isSupported = !1, d;
        let e = c.document,
            f = e,
            g = f.currentScript,
            h = c.DocumentFragment,
            i = c.HTMLTemplateElement,
            j = c.Node,
            k = c.Element,
            l = c.NodeFilter,
            m = c.NamedNodeMap,
            n = void 0 === m ? c.NamedNodeMap || c.MozNamedAttrMap : m,
            o = c.HTMLFormElement,
            p = c.DOMParser,
            q = c.trustedTypes,
            r = k.prototype,
            s = br(r, "cloneNode"),
            t = br(r, "remove"),
            u = br(r, "nextSibling"),
            v = br(r, "childNodes"),
            w = br(r, "parentNode"),
            x = j && j.prototype ? br(j.prototype, "nodeType") : null;
        if ("function" == typeof i) {
            let a = e.createElement("template");
            a.content && a.content.ownerDocument && (e = a.content.ownerDocument)
        }
        let y = "",
            z = e,
            A = z.implementation,
            B = z.createNodeIterator,
            C = z.createDocumentFragment,
            D = z.getElementsByTagName,
            E = f.importNode,
            F = bO();
        d.isSupported = "function" == typeof aV && "function" == typeof w && A && void 0 !== A.createHTMLDocument;
        let G = bI,
            H = null,
            I = bp({}, [...bs, ...bt, ...bu, ...bw, ...by]),
            J = null,
            K = bp({}, [...bz, ...bA, ...bB, ...bC]),
            L = Object.seal(a0(null, {
                tagNameCheck: {
                    writable: !0,
                    configurable: !1,
                    enumerable: !0,
                    value: null
                },
                attributeNameCheck: {
                    writable: !0,
                    configurable: !1,
                    enumerable: !0,
                    value: null
                },
                allowCustomizedBuiltInElements: {
                    writable: !0,
                    configurable: !1,
                    enumerable: !0,
                    value: !1
                }
            })),
            M = null,
            N = null,
            O = Object.seal(a0(null, {
                tagCheck: {
                    writable: !0,
                    configurable: !1,
                    enumerable: !0,
                    value: null
                },
                attributeCheck: {
                    writable: !0,
                    configurable: !1,
                    enumerable: !0,
                    value: null
                }
            })),
            P = !0,
            Q = !0,
            R = !1,
            S = !0,
            T = !1,
            U = !0,
            V = !1,
            W = !1,
            X = !1,
            Y = !1,
            Z = !1,
            $ = !1,
            _ = !0,
            aa = !1,
            ab = "user-content-",
            ac = !0,
            ad = !1,
            ae = {},
            af = null,
            ag = bp({}, ["annotation-xml", "audio", "colgroup", "desc", "foreignobject", "head", "iframe", "math", "mi", "mn", "mo", "ms", "mtext", "noembed", "noframes", "noscript", "plaintext", "script", "style", "svg", "template", "thead", "title", "video", "xmp"]),
            ah = null,
            ai = bp({}, ["audio", "video", "img", "source", "image", "track"]),
            aj = null,
            ak = bp({}, ["alt", "class", "for", "id", "label", "name", "pattern", "placeholder", "role", "summary", "title", "value", "style", "xmlns"]),
            al = "http://www.w3.org/1998/Math/MathML",
            am = "http://www.w3.org/2000/svg",
            an = "http://www.w3.org/1999/xhtml",
            ao = an,
            ap = !1,
            aq = null,
            ar = bp({}, [al, am, an], bb),
            as = bp({}, ["mi", "mo", "mn", "ms", "mtext"]),
            at = bp({}, ["annotation-xml"]),
            au = bp({}, ["title", "style", "font", "a", "script"]),
            av = null,
            aw = ["application/xhtml+xml", "text/html"],
            ax = null,
            ay = null,
            az = e.createElement("form"),
            aA = function(a) {
                return a instanceof RegExp || a instanceof Function
            },
            aB = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                if (ay && ay === a) return;
                a && "object" == typeof a || (a = {}), a = bq(a), ax = "application/xhtml+xml" === (av = -1 === aw.indexOf(a.PARSER_MEDIA_TYPE) ? "text/html" : a.PARSER_MEDIA_TYPE) ? bb : ba, H = bk(a, "ALLOWED_TAGS") && a9(a.ALLOWED_TAGS) ? bp({}, a.ALLOWED_TAGS, ax) : I, J = bk(a, "ALLOWED_ATTR") && a9(a.ALLOWED_ATTR) ? bp({}, a.ALLOWED_ATTR, ax) : K, aq = bk(a, "ALLOWED_NAMESPACES") && a9(a.ALLOWED_NAMESPACES) ? bp({}, a.ALLOWED_NAMESPACES, bb) : ar, aj = bk(a, "ADD_URI_SAFE_ATTR") && a9(a.ADD_URI_SAFE_ATTR) ? bp(bq(ak), a.ADD_URI_SAFE_ATTR, ax) : ak, ah = bk(a, "ADD_DATA_URI_TAGS") && a9(a.ADD_DATA_URI_TAGS) ? bp(bq(ai), a.ADD_DATA_URI_TAGS, ax) : ai, af = bk(a, "FORBID_CONTENTS") && a9(a.FORBID_CONTENTS) ? bp({}, a.FORBID_CONTENTS, ax) : ag, M = bk(a, "FORBID_TAGS") && a9(a.FORBID_TAGS) ? bp({}, a.FORBID_TAGS, ax) : bq({}), N = bk(a, "FORBID_ATTR") && a9(a.FORBID_ATTR) ? bp({}, a.FORBID_ATTR, ax) : bq({}), ae = !!bk(a, "USE_PROFILES") && (a.USE_PROFILES && "object" == typeof a.USE_PROFILES ? bq(a.USE_PROFILES) : a.USE_PROFILES), P = !1 !== a.ALLOW_ARIA_ATTR, Q = !1 !== a.ALLOW_DATA_ATTR, R = a.ALLOW_UNKNOWN_PROTOCOLS || !1, S = !1 !== a.ALLOW_SELF_CLOSE_IN_ATTR, T = a.SAFE_FOR_TEMPLATES || !1, U = !1 !== a.SAFE_FOR_XML, V = a.WHOLE_DOCUMENT || !1, Y = a.RETURN_DOM || !1, Z = a.RETURN_DOM_FRAGMENT || !1, $ = a.RETURN_TRUSTED_TYPE || !1, X = a.FORCE_BODY || !1, _ = !1 !== a.SANITIZE_DOM, aa = a.SANITIZE_NAMED_PROPS || !1, ac = !1 !== a.KEEP_CONTENT, ad = a.IN_PLACE || !1, G = ! function(a) {
                    try {
                        return bm(a, ""), !0
                    } catch (a) {
                        return !1
                    }
                }(a.ALLOWED_URI_REGEXP) ? bI : a.ALLOWED_URI_REGEXP, ao = "string" == typeof a.NAMESPACE ? a.NAMESPACE : an, as = bk(a, "MATHML_TEXT_INTEGRATION_POINTS") && a.MATHML_TEXT_INTEGRATION_POINTS && "object" == typeof a.MATHML_TEXT_INTEGRATION_POINTS ? bq(a.MATHML_TEXT_INTEGRATION_POINTS) : bp({}, ["mi", "mo", "mn", "ms", "mtext"]), at = bk(a, "HTML_INTEGRATION_POINTS") && a.HTML_INTEGRATION_POINTS && "object" == typeof a.HTML_INTEGRATION_POINTS ? bq(a.HTML_INTEGRATION_POINTS) : bp({}, ["annotation-xml"]);
                let c = bk(a, "CUSTOM_ELEMENT_HANDLING") && a.CUSTOM_ELEMENT_HANDLING && "object" == typeof a.CUSTOM_ELEMENT_HANDLING ? bq(a.CUSTOM_ELEMENT_HANDLING) : a0(null);
                if (L = a0(null), bk(c, "tagNameCheck") && aA(c.tagNameCheck) && (L.tagNameCheck = c.tagNameCheck), bk(c, "attributeNameCheck") && aA(c.attributeNameCheck) && (L.attributeNameCheck = c.attributeNameCheck), bk(c, "allowCustomizedBuiltInElements") && "boolean" == typeof c.allowCustomizedBuiltInElements && (L.allowCustomizedBuiltInElements = c.allowCustomizedBuiltInElements), T && (Q = !1), Z && (Y = !0), ae && (H = bp({}, by), J = a0(null), !0 === ae.html && (bp(H, bs), bp(J, bz)), !0 === ae.svg && (bp(H, bt), bp(J, bA), bp(J, bC)), !0 === ae.svgFilters && (bp(H, bu), bp(J, bA), bp(J, bC)), !0 === ae.mathMl && (bp(H, bw), bp(J, bB), bp(J, bC))), O.tagCheck = null, O.attributeCheck = null, bk(a, "ADD_TAGS") && ("function" == typeof a.ADD_TAGS ? O.tagCheck = a.ADD_TAGS : a9(a.ADD_TAGS) && (H === I && (H = bq(H)), bp(H, a.ADD_TAGS, ax))), bk(a, "ADD_ATTR") && ("function" == typeof a.ADD_ATTR ? O.attributeCheck = a.ADD_ATTR : a9(a.ADD_ATTR) && (J === K && (J = bq(J)), bp(J, a.ADD_ATTR, ax))), bk(a, "ADD_URI_SAFE_ATTR") && a9(a.ADD_URI_SAFE_ATTR) && bp(aj, a.ADD_URI_SAFE_ATTR, ax), bk(a, "FORBID_CONTENTS") && a9(a.FORBID_CONTENTS) && (af === ag && (af = bq(af)), bp(af, a.FORBID_CONTENTS, ax)), bk(a, "ADD_FORBID_CONTENTS") && a9(a.ADD_FORBID_CONTENTS) && (af === ag && (af = bq(af)), bp(af, a.ADD_FORBID_CONTENTS, ax)), ac && (H["#text"] = !0), V && bp(H, ["html", "head", "body"]), H.table && (bp(H, ["tbody"]), delete M.tbody), a.TRUSTED_TYPES_POLICY) {
                    if ("function" != typeof a.TRUSTED_TYPES_POLICY.createHTML) throw bn('TRUSTED_TYPES_POLICY configuration option must provide a "createHTML" hook.');
                    if ("function" != typeof a.TRUSTED_TYPES_POLICY.createScriptURL) throw bn('TRUSTED_TYPES_POLICY configuration option must provide a "createScriptURL" hook.');
                    y = (b = a.TRUSTED_TYPES_POLICY).createHTML("")
                } else void 0 === b && (b = bN(q, g)), null !== b && "string" == typeof y && (y = b.createHTML(""));
                a$ && a$(a), ay = a
            },
            aC = bp({}, [...bt, ...bu, ...bv]),
            aD = bp({}, [...bw, ...bx]),
            aE = function(a) {
                let b = w(a);
                b && b.tagName || (b = {
                    namespaceURI: ao,
                    tagName: "template"
                });
                let c = ba(a.tagName),
                    d = ba(b.tagName);
                return !!aq[a.namespaceURI] && (a.namespaceURI === am ? b.namespaceURI === an ? "svg" === c : b.namespaceURI === al ? "svg" === c && ("annotation-xml" === d || as[d]) : !!aC[c] : a.namespaceURI === al ? b.namespaceURI === an ? "math" === c : b.namespaceURI === am ? "math" === c && at[d] : !!aD[c] : a.namespaceURI === an ? (b.namespaceURI !== am || !!at[d]) && (b.namespaceURI !== al || !!as[d]) && !aD[c] && (au[c] || !aC[c]) : "application/xhtml+xml" === av && !!aq[a.namespaceURI])
            },
            aF = function(a) {
                a7(d.removed, {
                    element: a
                });
                try {
                    w(a).removeChild(a)
                } catch (b) {
                    t(a)
                }
            },
            aG = function(a, b) {
                try {
                    a7(d.removed, {
                        attribute: b.getAttributeNode(a),
                        from: b
                    })
                } catch (a) {
                    a7(d.removed, {
                        attribute: null,
                        from: b
                    })
                }
                if (b.removeAttribute(a), "is" === a)
                    if (Y || Z) try {
                        aF(b)
                    } catch (a) {} else try {
                        b.setAttribute(a, "")
                    } catch (a) {}
            },
            aH = function(a) {
                let c = null,
                    d = null;
                if (X) a = "<remove></remove>" + a;
                else {
                    let b = bc(a, /^[\r\n\t ]+/);
                    d = b && b[0]
                }
                "application/xhtml+xml" === av && ao === an && (a = '<html xmlns="http://www.w3.org/1999/xhtml"><head></head><body>' + a + "</body></html>");
                let f = b ? b.createHTML(a) : a;
                if (ao === an) try {
                    c = new p().parseFromString(f, av)
                } catch (a) {}
                if (!c || !c.documentElement) {
                    c = A.createDocument(ao, "template", null);
                    try {
                        c.documentElement.innerHTML = ap ? y : f
                    } catch (a) {}
                }
                let g = c.body || c.documentElement;
                return (a && d && g.insertBefore(e.createTextNode(d), g.childNodes[0] || null), ao === an) ? D.call(c, V ? "html" : "body")[0] : V ? c.documentElement : g
            },
            aI = function(a) {
                return B.call(a.ownerDocument || a, a, l.SHOW_ELEMENT | l.SHOW_COMMENT | l.SHOW_TEXT | l.SHOW_PROCESSING_INSTRUCTION | l.SHOW_CDATA_SECTION, null)
            },
            aJ = function(a) {
                a.normalize();
                let b = B.call(a.ownerDocument || a, a, l.SHOW_TEXT | l.SHOW_COMMENT | l.SHOW_CDATA_SECTION | l.SHOW_PROCESSING_INSTRUCTION, null),
                    c = b.nextNode();
                for (; c;) {
                    let a = c.data;
                    a4([bD, bE, bF], b => {
                        a = bd(a, b, " ")
                    }), c.data = a, c = b.nextNode()
                }
            },
            aK = function(a) {
                return a instanceof o && ("string" != typeof a.nodeName || "string" != typeof a.textContent || "function" != typeof a.removeChild || !(a.attributes instanceof n) || "function" != typeof a.removeAttribute || "function" != typeof a.setAttribute || "string" != typeof a.namespaceURI || "function" != typeof a.insertBefore || "function" != typeof a.hasChildNodes)
            },
            aL = function(a) {
                if (!x || "object" != typeof a || null === a) return !1;
                try {
                    return "number" == typeof x(a)
                } catch (a) {
                    return !1
                }
            };

        function aM(a, b, c) {
            a4(a, a => {
                a.call(d, b, c, ay)
            })
        }
        let aN = function(a) {
                let b = null;
                if (aM(F.beforeSanitizeElements, a, null), aK(a)) return aF(a), !0;
                let c = ax(a.nodeName);
                if (aM(F.uponSanitizeElement, a, {
                        tagName: c,
                        allowedTags: H
                    }), U && a.hasChildNodes() && !aL(a.firstElementChild) && bm(/<[/\w!]/g, a.innerHTML) && bm(/<[/\w!]/g, a.textContent) || U && a.namespaceURI === an && "style" === c && aL(a.firstElementChild) || 7 === a.nodeType || U && 8 === a.nodeType && bm(/<[/\w]/g, a.data)) return aF(a), !0;
                if (M[c] || !(O.tagCheck instanceof Function && O.tagCheck(c)) && !H[c]) {
                    if (!M[c] && aQ(c) && (L.tagNameCheck instanceof RegExp && bm(L.tagNameCheck, c) || L.tagNameCheck instanceof Function && L.tagNameCheck(c))) return !1;
                    if (ac && !af[c]) {
                        let b = w(a) || a.parentNode,
                            c = v(a) || a.childNodes;
                        if (c && b) {
                            let d = c.length;
                            for (let e = d - 1; e >= 0; --e) {
                                let d = s(c[e], !0);
                                b.insertBefore(d, u(a))
                            }
                        }
                    }
                    return aF(a), !0
                }
                return a instanceof k && !aE(a) || ("noscript" === c || "noembed" === c || "noframes" === c) && bm(/<\/no(script|embed|frames)/i, a.innerHTML) ? (aF(a), !0) : (T && 3 === a.nodeType && (b = a.textContent, a4([bD, bE, bF], a => {
                    b = bd(b, a, " ")
                }), a.textContent !== b && (a7(d.removed, {
                    element: a.cloneNode()
                }), a.textContent = b)), aM(F.afterSanitizeElements, a, null), !1)
            },
            aO = function(a, b, c) {
                if (N[b] || _ && ("id" === b || "name" === b) && (c in e || c in az)) return !1;
                let d = J[b] || O.attributeCheck instanceof Function && O.attributeCheck(b, a);
                if (Q && !N[b] && bm(bG, b));
                else if (P && bm(bH, b));
                else if (!d || N[b]) {
                    if (!(aQ(a) && (L.tagNameCheck instanceof RegExp && bm(L.tagNameCheck, a) || L.tagNameCheck instanceof Function && L.tagNameCheck(a)) && (L.attributeNameCheck instanceof RegExp && bm(L.attributeNameCheck, b) || L.attributeNameCheck instanceof Function && L.attributeNameCheck(b, a)) || "is" === b && L.allowCustomizedBuiltInElements && (L.tagNameCheck instanceof RegExp && bm(L.tagNameCheck, c) || L.tagNameCheck instanceof Function && L.tagNameCheck(c)))) return !1
                } else if (aj[b]);
                else if (bm(G, bd(c, bK, "")));
                else if (("src" === b || "xlink:href" === b || "href" === b) && "script" !== a && 0 === be(c, "data:") && ah[a]);
                else if (R && !bm(bJ, bd(c, bK, "")));
                else if (c) return !1;
                return !0
            },
            aP = bp({}, ["annotation-xml", "color-profile", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "missing-glyph"]),
            aQ = function(a) {
                return !aP[ba(a)] && bm(bM, a)
            },
            aR = function(a) {
                aM(F.beforeSanitizeAttributes, a, null);
                let c = a.attributes;
                if (!c || aK(a)) return;
                let e = {
                        attrName: "",
                        attrValue: "",
                        keepAttr: !0,
                        allowedAttributes: J,
                        forceKeepAttr: void 0
                    },
                    f = c.length;
                for (; f--;) {
                    let g = c[f],
                        h = g.name,
                        i = g.namespaceURI,
                        j = g.value,
                        k = ax(h),
                        l = "value" === h ? j : bf(j);
                    if (e.attrName = k, e.attrValue = l, e.keepAttr = !0, e.forceKeepAttr = void 0, aM(F.uponSanitizeAttribute, a, e), l = e.attrValue, aa && ("id" === k || "name" === k) && 0 !== be(l, ab) && (aG(h, a), l = ab + l), U && bm(/((--!?|])>)|<\/(style|script|title|xmp|textarea|noscript|iframe|noembed|noframes)/i, l) || "attributename" === k && bc(l, "href")) {
                        aG(h, a);
                        continue
                    }
                    if (e.forceKeepAttr) continue;
                    if (!e.keepAttr || !S && bm(/\/>/i, l)) {
                        aG(h, a);
                        continue
                    }
                    T && a4([bD, bE, bF], a => {
                        l = bd(l, a, " ")
                    });
                    let m = ax(a.nodeName);
                    if (!aO(m, k, l)) {
                        aG(h, a);
                        continue
                    }
                    if (b && "object" == typeof q && "function" == typeof q.getAttributeType)
                        if (i);
                        else switch (q.getAttributeType(m, k)) {
                            case "TrustedHTML":
                                l = b.createHTML(l);
                                break;
                            case "TrustedScriptURL":
                                l = b.createScriptURL(l)
                        }
                    if (l !== j) try {
                        i ? a.setAttributeNS(i, h, l) : a.setAttribute(h, l), aK(a) ? aF(a) : a6(d.removed)
                    } catch (b) {
                        aG(h, a)
                    }
                }
                aM(F.afterSanitizeAttributes, a, null)
            },
            aS = function(a) {
                let b = null,
                    c = aI(a);
                for (aM(F.beforeSanitizeShadowDOM, a, null); b = c.nextNode();) aM(F.uponSanitizeShadowNode, b, null), aN(b), aR(b), b.content instanceof h && aS(b.content);
                aM(F.afterSanitizeShadowDOM, a, null)
            },
            aT = function(a) {
                if (1 === a.nodeType && a.shadowRoot instanceof h) {
                    let b = a.shadowRoot;
                    aT(b), aS(b)
                }
                let b = a.childNodes;
                if (!b) return;
                let c = [];
                for (let a of (a4(b, a => {
                        a7(c, a)
                    }), c)) aT(a)
            };
        return d.sanitize = function(a) {
            let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                e = null,
                g = null,
                i = null,
                j = null;
            if ((ap = !a) && (a = "<!-->"), "string" != typeof a && !aL(a) && "string" != typeof(a = function(a) {
                    switch (typeof a) {
                        case "string":
                            return a;
                        case "number":
                            return bg(a);
                        case "boolean":
                            return bh(a);
                        case "bigint":
                            return bi ? bi(a) : "0";
                        case "symbol":
                            return bj ? bj(a) : "Symbol()";
                        case "undefined":
                        default:
                            return bl(a);
                        case "function":
                        case "object": {
                            if (null === a) return bl(a);
                            let b = br(a, "toString");
                            if ("function" == typeof b) {
                                let c = b(a);
                                return "string" == typeof c ? c : bl(c)
                            }
                            return bl(a)
                        }
                    }
                }(a))) throw bn("dirty is not a string, aborting");
            if (!d.isSupported) return a;
            if (W || aB(c), d.removed = [], "string" == typeof a && (ad = !1), ad) {
                let b = a.nodeName;
                if ("string" == typeof b) {
                    let a = ax(b);
                    if (!H[a] || M[a]) throw bn("root node is forbidden and cannot be sanitized in-place")
                }
                aT(a)
            } else if (aL(a)) 1 === (g = (e = aH("<!---->")).ownerDocument.importNode(a, !0)).nodeType && "BODY" === g.nodeName || "HTML" === g.nodeName ? e = g : e.appendChild(g), aT(g);
            else {
                if (!Y && !T && !V && -1 === a.indexOf("<")) return b && $ ? b.createHTML(a) : a;
                if (!(e = aH(a))) return Y ? null : $ ? y : ""
            }
            e && X && aF(e.firstChild);
            let k = aI(ad ? a : e);
            for (; i = k.nextNode();) aN(i), aR(i), i.content instanceof h && aS(i.content);
            if (ad) return T && aJ(a), a;
            if (Y) {
                if (T && aJ(e), Z)
                    for (j = C.call(e.ownerDocument); e.firstChild;) j.appendChild(e.firstChild);
                else j = e;
                return (J.shadowroot || J.shadowrootmode) && (j = E.call(f, j, !0)), j
            }
            let l = V ? e.outerHTML : e.innerHTML;
            return V && H["!doctype"] && e.ownerDocument && e.ownerDocument.doctype && e.ownerDocument.doctype.name && bm(bL, e.ownerDocument.doctype.name) && (l = "<!DOCTYPE " + e.ownerDocument.doctype.name + ">\n" + l), T && a4([bD, bE, bF], a => {
                l = bd(l, a, " ")
            }), b && $ ? b.createHTML(l) : l
        }, d.setConfig = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
            aB(a), W = !0
        }, d.clearConfig = function() {
            ay = null, W = !1
        }, d.isValidAttribute = function(a, b, c) {
            return ay || aB({}), aO(ax(a), ax(b), c)
        }, d.addHook = function(a, b) {
            "function" == typeof b && a7(F[a], b)
        }, d.removeHook = function(a, b) {
            if (void 0 !== b) {
                let c = a5(F[a], b);
                return -1 === c ? void 0 : a8(F[a], c, 1)[0]
            }
            return a6(F[a])
        }, d.removeHooks = function(a) {
            F[a] = []
        }, d.removeAllHooks = function() {
            F = bO()
        }, d
    }();
    a.s(["f", 0, bP], 372617);
    var bQ, bR, bS, bT, bU, bV, bW, bX, bY, bZ, b$, b_ = a.i(128252),
        b0 = a.i(80338),
        b1 = ((bR = b1 || {}).Common = "CreatorDocumentation.Common", bR.APIReference = "CreatorDocumentation.APIReference", bR.Navigation = "CreatorDocumentation.Navigation", bR.Search = "CreatorDocumentation.Search", bR);

    function b2(a) {
        return new M.f({
            eventBaseUrl: "https://ecsv2.".concat(a),
            product: "CreatorDashboard",
            sessionProductGroup: "CreatorHub"
        })
    }
    let b3 = [];
    for (let a = 0; a < 256; ++a) b3.push((a + 256).toString(16).slice(1));
    let b4 = new Uint8Array(16);

    function b5(a, b, c) {
        return crypto.randomUUID ? crypto.randomUUID() : function(a) {
            var b, c, d;
            let e = null != (b = null != (c = (a = a || {}).random) ? c : null == (d = a.rng) ? void 0 : d.call(a)) ? b : crypto.getRandomValues(b4);
            if (e.length < 16) throw Error("Random bytes length must be >= 16");
            return e[6] = 15 & e[6] | 64, e[8] = 63 & e[8] | 128,
                function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                    return (b3[a[b + 0]] + b3[a[b + 1]] + b3[a[b + 2]] + b3[a[b + 3]] + "-" + b3[a[b + 4]] + b3[a[b + 5]] + "-" + b3[a[b + 6]] + b3[a[b + 7]] + "-" + b3[a[b + 8]] + b3[a[b + 9]] + "-" + b3[a[b + 10]] + b3[a[b + 11]] + b3[a[b + 12]] + b3[a[b + 13]] + b3[a[b + 14]] + b3[a[b + 15]]).toLowerCase()
                }(e)
        }(a)
    }
    let b6 = {
        click: "logClickEvent",
        impression: "logImpressionEvent",
        hover: "logHoverEvent"
    };

    function b7(a, b) {
        console.warn("[@rbx/barista-telemetry] ".concat(a.name, ": ").concat(b, " (").concat(a.definedIn, ")"))
    }

    function b8() {
        try {
            return !1
        } catch (a) {
            return !1
        }
    }
    let b9 = {
        searchQueryEnded: {
            name: "DocsSearch_QueryEnded",
            kind: "impression",
            definedIn: "namespaces/creator-knowledge/search-quality.yml",
            params: {
                searchSessionId: {
                    type: "string"
                },
                searchTaskId: {
                    type: "string"
                },
                currentProduct: {
                    type: "string"
                },
                locale: {
                    type: "string"
                },
                refPageUrl: {
                    type: "string"
                },
                searchVersion: {
                    type: "integer"
                },
                hubQueryVersion: {
                    type: "integer",
                    optional: !0
                },
                queryId: {
                    type: "string"
                },
                queryIndex: {
                    type: "integer",
                    optional: !0
                },
                isFirstQuery: {
                    type: "boolean"
                },
                previousQueryId: {
                    type: "string",
                    optional: !0
                },
                relationToPrevious: {
                    type: "enum",
                    values: ["first", "sameQuery", "extended", "edited", "rewritten", "filterChanged"]
                },
                query: {
                    type: "string"
                },
                queryNormalized: {
                    type: "string"
                },
                queryLength: {
                    type: "integer"
                },
                queryWordCount: {
                    type: "integer"
                },
                queryLengthBucket: {
                    type: "enum",
                    values: ["1to3", "4to10", "11to25", "26plus"]
                },
                querySource: {
                    type: "enum",
                    values: ["typed", "recommendation"]
                },
                typeFilter: {
                    type: "string"
                },
                isSemantic: {
                    type: "boolean"
                },
                numResults: {
                    type: "integer"
                },
                numStoreResults: {
                    type: "integer"
                },
                resultState: {
                    type: "enum",
                    values: ["none", "some"]
                },
                resultUrls: {
                    type: "list",
                    separator: "|"
                },
                settled: {
                    type: "boolean"
                },
                dwellMs: {
                    type: "duration",
                    unit: "ms"
                },
                selectionCount: {
                    type: "integer"
                },
                hasSelection: {
                    type: "boolean"
                },
                hasResultSelection: {
                    type: "boolean"
                },
                sectionsShown: {
                    type: "enum",
                    optional: !0,
                    values: ["none", "hub", "learn", "store", "hubLearn", "hubStore", "learnStore", "all"]
                },
                lastSelectionSection: {
                    type: "enum",
                    optional: !0,
                    values: ["hub", "learn", "store", "askAssistant"]
                },
                firstSelectionTarget: {
                    type: "enum",
                    optional: !0,
                    values: ["result", "storeResult", "searchInStore", "storeCategoryTile", "askAssistant"]
                },
                firstSelectionPosition: {
                    type: "integer",
                    optional: !0
                },
                firstSelectionPositionBucket: {
                    type: "enum",
                    optional: !0,
                    values: ["1", "2", "3", "4to5", "6to10", "11plus"]
                },
                msToFirstSelection: {
                    type: "duration",
                    optional: !0,
                    unit: "ms"
                },
                endReason: {
                    type: "enum",
                    values: ["extended", "edited", "rewritten", "filterChanged", "cleared", "closed", "pageHidden"]
                }
            }
        },
        searchSessionEnded: {
            name: "DocsSearch_SessionEnded",
            kind: "impression",
            definedIn: "namespaces/creator-knowledge/search-quality.yml",
            params: {
                searchSessionId: {
                    type: "string"
                },
                searchTaskId: {
                    type: "string"
                },
                currentProduct: {
                    type: "string"
                },
                locale: {
                    type: "string"
                },
                refPageUrl: {
                    type: "string"
                },
                searchVersion: {
                    type: "integer"
                },
                hubQueryVersion: {
                    type: "integer",
                    optional: !0
                },
                openInteraction: {
                    type: "enum",
                    optional: !0,
                    values: ["landingSearchButton", "shortcut", "navSearchIcon"]
                },
                closeInteraction: {
                    type: "enum",
                    optional: !0,
                    values: ["kbEscape", "modalClickOut", "searchCompleted", "shortcut"]
                },
                outcome: {
                    type: "enum",
                    values: ["success", "assistantHandoff", "nullStateSelection", "dismissed", "pageHidden", "empty"]
                },
                successAt: {
                    type: "enum",
                    values: ["firstQuery", "laterQuery", "none"]
                },
                numQueries: {
                    type: "integer"
                },
                numQueriesBucket: {
                    type: "enum",
                    values: ["0", "1", "2", "3", "4plus"]
                },
                numSelections: {
                    type: "integer"
                },
                successQueryIndex: {
                    type: "integer",
                    optional: !0
                },
                durationMs: {
                    type: "duration",
                    unit: "ms"
                },
                msToSuccess: {
                    type: "duration",
                    optional: !0,
                    unit: "ms"
                },
                firstQuery: {
                    type: "string",
                    optional: !0
                },
                finalQuery: {
                    type: "string",
                    optional: !0
                },
                previousSessionId: {
                    type: "string",
                    optional: !0
                },
                msSincePreviousSession: {
                    type: "duration",
                    optional: !0,
                    unit: "ms"
                },
                previousSessionOutcome: {
                    type: "enum",
                    optional: !0,
                    values: ["success", "assistantHandoff", "nullStateSelection", "dismissed", "pageHidden", "empty"]
                },
                searchedAgainAfter: {
                    type: "enum",
                    values: ["notAfterSuccess", "under10s", "10to30s", "30to60s", "60to120s"]
                }
            }
        },
        searchResultSelected: {
            name: "DocsSearch_ResultSelected",
            kind: "click",
            definedIn: "namespaces/creator-knowledge/search-quality.yml",
            params: {
                searchSessionId: {
                    type: "string"
                },
                searchTaskId: {
                    type: "string"
                },
                currentProduct: {
                    type: "string"
                },
                locale: {
                    type: "string"
                },
                refPageUrl: {
                    type: "string"
                },
                searchVersion: {
                    type: "integer"
                },
                hubQueryVersion: {
                    type: "integer",
                    optional: !0
                },
                selectionId: {
                    type: "string"
                },
                queryId: {
                    type: "string",
                    optional: !0
                },
                section: {
                    type: "enum",
                    values: ["hub", "learn", "store", "recentlyVisited", "askAssistant"]
                },
                target: {
                    type: "enum",
                    values: ["result", "storeResult", "searchInStore", "storeCategoryTile", "askAssistant", "recentlyVisited"]
                },
                position: {
                    type: "integer",
                    optional: !0
                },
                resultUrl: {
                    type: "string",
                    optional: !0
                },
                opensNewTab: {
                    type: "boolean"
                }
            }
        },
        searchResultReturned: {
            name: "DocsSearch_ResultReturned",
            kind: "impression",
            definedIn: "namespaces/creator-knowledge/search-quality.yml",
            params: {
                searchSessionId: {
                    type: "string"
                },
                searchTaskId: {
                    type: "string"
                },
                currentProduct: {
                    type: "string"
                },
                locale: {
                    type: "string"
                },
                refPageUrl: {
                    type: "string"
                },
                searchVersion: {
                    type: "integer"
                },
                hubQueryVersion: {
                    type: "integer",
                    optional: !0
                },
                selectionId: {
                    type: "string"
                },
                queryId: {
                    type: "string",
                    optional: !0
                },
                section: {
                    type: "enum",
                    values: ["hub", "learn", "store", "recentlyVisited", "askAssistant"]
                },
                target: {
                    type: "enum",
                    values: ["result", "storeResult", "searchInStore", "storeCategoryTile", "askAssistant", "recentlyVisited"]
                },
                resultUrl: {
                    type: "string",
                    optional: !0
                },
                msToReturn: {
                    type: "duration",
                    unit: "ms"
                },
                returnBucket: {
                    type: "enum",
                    values: ["under10s", "10to30s", "30to60s"]
                }
            }
        },
        searchPerformed: {
            name: "DocsSearch_Performed",
            kind: "click",
            definedIn: "namespaces/creator-knowledge/search.yml",
            params: {
                interaction: {
                    type: "enum",
                    values: ["input"]
                },
                query: {
                    type: "string"
                },
                locale: {
                    type: "string"
                },
                currentProduct: {
                    type: "string"
                },
                refPageUrl: {
                    type: "string"
                },
                searchSessionId: {
                    type: "string"
                },
                typeFilter: {
                    type: "string"
                },
                topicFilters: {
                    type: "string"
                },
                source: {
                    type: "enum",
                    values: ["search"]
                },
                isRecommended: {
                    type: "boolean"
                },
                isSemantic: {
                    type: "boolean"
                },
                isQueryUnderstandApplied: {
                    type: "boolean",
                    optional: !0
                },
                numResults: {
                    type: "integer"
                },
                numCategories: {
                    type: "integer"
                },
                resultCategories: {
                    type: "list",
                    separator: "|"
                },
                resultTitles: {
                    type: "list",
                    separator: "|"
                },
                resultUrls: {
                    type: "list",
                    separator: "|"
                },
                storeSearchCategories: {
                    type: "list",
                    optional: !0,
                    separator: "|"
                }
            }
        },
        searchDialogOpened: {
            name: "DocsSearch_DialogOpened",
            kind: "click",
            definedIn: "namespaces/creator-knowledge/search.yml",
            params: {
                interaction: {
                    type: "enum",
                    optional: !0,
                    values: ["landingSearchButton", "shortcut", "navSearchIcon"]
                },
                locale: {
                    type: "string"
                },
                currentProduct: {
                    type: "string"
                },
                refPageUrl: {
                    type: "string"
                },
                searchSessionId: {
                    type: "string"
                }
            }
        }
    };

    function ca(a, b) {
        return Object.values(a).includes(b)
    }
    let cb = {
            All: "",
            LuaAPI: O.DocumentationContentType.LuaAPI,
            Article: O.DocumentationContentType.Article,
            CloudAPI: O.DocumentationContentType.CloudAPI,
            Video: O.DocumentationContentType.Video,
            DevForum: O.DocumentationContentType.DevForum,
            CreatorHub: "CreatorHub",
            Store: "Store"
        },
        cc = "Learn",
        cd = "Store",
        ce = a => a === cb.CreatorHub ? "Hub" : a === cb.Store ? cd : cc,
        cf = {
            Guide: O.DocumentationSubType.Guide,
            Education: O.DocumentationSubType.Education
        },
        cg = {
            Class: O.DocumentationSubType.Class,
            DataType: O.DocumentationSubType.DataType,
            Enum: O.DocumentationSubType.Enum,
            Global: O.DocumentationSubType.Global,
            Library: O.DocumentationSubType.Library
        },
        ch = {
            CloudApi: O.DocumentationSubType.CloudAPI,
            Legacy: O.DocumentationSubType.Legacy,
            V1: O.DocumentationSubType.V1,
            V2: O.DocumentationSubType.V2,
            Features: O.DocumentationSubType.Features,
            Instruction: "Instruction"
        },
        ci = {
            Announcements: O.DocumentationSubType.Announcements,
            RobloxStaff: O.DocumentationSubType.RobloxStaff,
            CommunityResources: O.DocumentationSubType.CommunityResources,
            CommunityTutorials: O.DocumentationSubType.CommunityTutorials
        },
        cj = {
            Endpoint: O.DocumentationThirdType.Endpoint,
            API: O.DocumentationThirdType.API,
            Resource: O.DocumentationThirdType.Resource
        },
        ck = {
            Property: O.DocumentationThirdType.Property,
            Event: O.DocumentationThirdType.Event,
            Method: O.DocumentationThirdType.Method,
            Function: O.DocumentationThirdType.Function,
            Callback: O.DocumentationThirdType.Callback,
            Constant: O.DocumentationThirdType.Constant,
            Constructor: O.DocumentationThirdType.Constructor,
            MathOperation: O.DocumentationThirdType.MathOperation,
            EnumItem: O.DocumentationThirdType.EnumItem,
            CodeSample: O.DocumentationThirdType.CodeSample
        };

    function cl(a) {
        return ca(cb, a) ? a : null
    }

    function cm(a) {
        return ca(cf, a) || ca(cg, a) || ca(ch, a) || ca(ci, a) ? a : null
    }

    function cn(a) {
        return ca(cj, a) || ca(ck, a) ? a : null
    }
    var co = ((bS = {}).DialogClosed = "DocsSearch_DialogClosed", bS.DialogOpened = "DocsSearch_DialogOpened", bS.Performed = "DocsSearch_Performed", bS.ResultClicked = "DocsSearch_ResultClicked", bS.AskAssistantClicked = "DocsSearch_AskAssistant_Clicked", bS.AskAssistantImpression = "DocsSearch_AskAssistant_Impression", bS.CategoryClicked = "DocsSearch_Category_Clicked", bS.CategoryCleared = "DocsSearch_Category_Cleared", bS.QueryCleared = "DocsSearch_Query_Cleared", bS.RecentlyVisitedClicked = "DocsSearch_RecentlyVisited_Clicked", bS.RecentlyVisitedDeleted = "DocsSearch_RecentlyVisited_Deleted", bS.RecentlyVisitedImpression = "DocsSearch_RecentlyVisited_Impression", bS.RecommendationClicked = "DocsSearch_RecommendedSearch_Clicked", bS.RecommendationImpression = "DocsSearch_RecommendedSearch_Impression", bS.ResultItemImpression = "DocsSearch_ResultItem_Impression", bS.SearchInStoreClicked = "DocsSearch_SearchInStore_Clicked", bS.StoreCategoryTileClicked = "DocsSearch_StoreCategoryTile_Clicked", bS),
        cp = ((bT = {}).Search = "search", bT.SearchResults = "searchResults", bT),
        cq = ((bU = {}).ClearQueryButton = "clearQueryButton", bU.Click = "click", bU.ClickCategoryPill = "click:categoryPill", bU.ClickCategoryTitle = "click:categoryTitle", bU.ClickWithCtrl = "click:ctrl", bU.ClickWithCmd = "click:cmd", bU.ClickWithShift = "click:shift", bU.ClickMiddle = "click:middle", bU.Input = "input", bU.KeyboardBackspace = "kbBackspace", bU.KeyboardEnter = "kbEnter", bU.KeyboardEnterWithCtrl = "kbEnter:ctrl", bU.KeyboardEnterWithCmd = "kbEnter:cmd", bU.KeyboardEnterCategoryPill = "kbEnter:categoryPill", bU.KeyboardEnterCategoryTitle = "kbEnter:categoryTitle", bU.KeyboardEscape = "kbEscape", bU.ModalClickOut = "modalClickOut", bU.LandingSearchButton = "landingSearchButton", bU.SearchCompleted = "searchCompleted", bU.NavSearchIcon = "navSearchIcon", bU.Shortcut = "shortcut", bU);
    let cr = "rbx.creatorHubSearch.task",
        cs = "rbx.creatorHubSearch.picks",
        ct = "rbxSearchPick",
        cu = ["success", "assistantHandoff", "nullStateSelection", "dismissed", "pageHidden", "empty"],
        cv = {
            maxes: [3, 10, 25],
            labels: ["1to3", "4to10", "11to25", "26plus"]
        },
        cw = {
            maxes: [1, 2, 3, 5, 10],
            labels: ["1", "2", "3", "4to5", "6to10", "11plus"]
        },
        cx = {
            maxes: [0, 1, 2, 3],
            labels: ["0", "1", "2", "3", "4plus"]
        },
        cy = {
            maxes: [1e4, 3e4, 6e4],
            labels: ["under10s", "10to30s", "30to60s", "60to120s"]
        },
        cz = {
            maxes: [1e4, 3e4],
            labels: ["under10s", "10to30s", "30to60s"]
        },
        cA = ["landingSearchButton", "shortcut", "navSearchIcon"],
        cB = ["kbEscape", "modalClickOut", "searchCompleted", "shortcut"],
        cC = (a, b) => a.find(a => a === b),
        cD = a => a.trim().toLowerCase().replaceAll(/\s+/g, " "),
        cE = (a, b) => {
            if (a.text === b.text) return "filterChanged";
            if (b.text.startsWith(a.text)) return "extended";
            let c = new Set(a.text.split(" ").filter(a => a.length >= 2)),
                d = b.text.split(" ").some(a => c.has(a)),
                e = a.text.length >= 3 && b.text.startsWith(a.text.slice(0, 3));
            return d || e ? "edited" : "rewritten"
        },
        cF = (a, b) => a ? a.text === b.text && a.filter === b.filter ? "sameQuery" : cE(a, b) : "first",
        cG = a => {
            if (a.storeSearchCategory) return "store";
            let b = ce(a.documentationContentType);
            return "Hub" === b ? "hub" : b === cd ? "store" : "learn"
        },
        cH = a => {
            if (a) try {
                let b = new URL(a, window.location.origin);
                return b.origin === window.location.origin ? b.pathname : void 0
            } catch (a) {
                return
            }
        },
        cI = /^\/docs(?=\/|$)/,
        cJ = /^\/[a-z]{2}-[a-z0-9]{2}(?=\/|$)/,
        cK = a => a.replace(cI, "").replace(cJ, "").replace(/\/$/, "") || "/",
        cL = a => {
            let b;
            try {
                var c;
                b = JSON.parse(null != (c = window.sessionStorage.getItem(cs)) ? c : "{}")
            } catch (a) {
                return {}
            }
            let d = {};
            return "object" == typeof b && null !== b && Object.entries(b).forEach(b => {
                let [c, e] = b;
                "object" == typeof e && null !== e && "from" in e && "string" == typeof e.from && "at" in e && "number" == typeof e.at && "ids" in e && "object" == typeof e.ids && a - e.at <= 6e4 && (d[c] = e)
            }), d
        },
        cM = a => {
            try {
                Object.keys(a).length > 0 ? window.sessionStorage.setItem(cs, JSON.stringify(a)) : window.sessionStorage.removeItem(cs)
            } catch (a) {}
        },
        cN = a => {
            if ("object" == typeof a && null !== a && ct in a) {
                let b = a[ct];
                return "string" == typeof b ? b : void 0
            }
        },
        cO = cN(window.history.state),
        cP = a => {
            let b = window.history.state,
                c = Object.fromEntries(Object.entries("object" == typeof b && null !== b ? b : {}).filter(a => {
                    let [b] = a;
                    return b !== ct
                }));
            try {
                window.history.replaceState(a ? {
                    ...c,
                    [ct]: a
                } : c, "")
            } catch (a) {}
        },
        cQ = !1,
        cR = (a, b) => {
            var c;
            let {
                maxes: d,
                labels: e
            } = b, f = d.findIndex(b => a <= b);
            return null != (c = e[-1 === f ? d.length : f]) ? c : e[0]
        },
        cS = a => void 0 === a ? void 0 : Number(a) + 1,
        cT = a => {
            try {
                a()
            } catch (a) {
                (0, N.y)(a)
            }
        };
    class cU {
        attach() {
            let a = a => {
                    var b;
                    let {
                        eventName: c,
                        parameters: d
                    } = a, e = c ? this.handlers[c] : void 0, f = null == d ? void 0 : d.searchSessionId;
                    e && (c === co.DialogOpened || f === (null == (b = this.session) ? void 0 : b.id)) && cT(() => e(null != d ? d : {}))
                },
                b = () => cT(() => this.endSession("pageHidden")),
                c = a => cT(() => {
                    a.persisted && this.restorable && !this.session && this.openSession(this.restorable), a.persisted && this.checkReturn()
                }),
                d = () => cT(() => this.checkReturn());
            !cQ && (cQ = !0, (() => {
                var a, b, c;
                let [d] = null != (a = null == (b = (c = performance).getEntriesByType) ? void 0 : b.call(c, "navigation")) ? a : [];
                return void 0 !== d && "type" in d && "back_forward" === d.type
            })() && cT(() => this.checkReturn(cO)));
            let e = () => cT(() => this.onVisibilityChange());
            return this.logger.events.on("click", a), window.addEventListener("pagehide", b), window.addEventListener("pageshow", c), window.addEventListener("popstate", d), document.addEventListener("visibilitychange", e), () => {
                this.logger.events.off("click", a), window.removeEventListener("pagehide", b), window.removeEventListener("pageshow", c), window.removeEventListener("popstate", d), document.removeEventListener("visibilitychange", e)
            }
        }
        showResults(a) {
            cT(() => this.show(a))
        }
        setSearchVersion(a) {
            this.searchVersion = a
        }
        clearQuery() {
            cT(() => this.endQuery("cleared"))
        }
        show(a) {
            var b, c, d, e;
            let {
                isError: f,
                hubQueryVersion: g,
                ...h
            } = a;
            void 0 !== g && (this.hubQueryVersion = Math.max(null != (b = this.hubQueryVersion) ? b : g, g));
            let i = this.session,
                j = cD(h.query),
                k = "".concat(j, "|").concat(h.typeFilter);
            if (!i || !j) return;
            let l = !0 === f && 0 === h.results.length;
            if ((null == (c = i.active) ? void 0 : c.key) === k) {
                l || (i.active.results = h.results, i.active.isSemantic = null != (e = h.isSemantic) ? e : i.active.isSemantic, i.active.hubQueryVersion = this.hubQueryVersion);
                return
            }
            let m = Date.now(),
                {
                    active: n
                } = i,
                o = {
                    text: j,
                    filter: h.typeFilter
                };
            if (n && !l && !h.isRecommended && this.continues(n, j, o.filter, m)) {
                n.key = k, n.text = j, n.query = h.query.trim(), n.results = h.results, n.isSemantic = h.isSemantic, n.hubQueryVersion = this.hubQueryVersion, n.isRecommended = h.isRecommended, n.shownAt = m, n.hiddenAt = document.hidden ? m : void 0, n.hiddenMs = 0, n.relation = cF(this.lastSettled, o);
                return
            }
            n && this.endQuery(cE({
                text: n.text,
                filter: n.typeFilter
            }, o)), l || (i.active = {
                ...h,
                id: b5(),
                key: k,
                query: h.query.trim(),
                text: j,
                hubQueryVersion: this.hubQueryVersion,
                shownAt: m,
                hiddenAt: document.hidden ? m : void 0,
                hiddenMs: 0,
                relation: cF(this.lastSettled, o),
                previousQueryId: null == (d = this.lastSettled) ? void 0 : d.id,
                selections: 0,
                resultPicked: !1
            })
        }
        continues(a, b, c, d) {
            let e = b.startsWith(a.text),
                f = a.text.startsWith(b) && b.length >= 3;
            return 0 === a.selections && a.typeFilter === c && d - a.shownAt <= 3e4 && 2e3 > this.visibleDwell(a, d) && (e || f)
        }
        visibleDwell(a, b) {
            let c = void 0 === a.hiddenAt ? 0 : b - a.hiddenAt;
            return b - a.shownAt - a.hiddenMs - c
        }
        onVisibilityChange() {
            var a;
            let b = null == (a = this.session) ? void 0 : a.active;
            if (!b) return;
            let c = Date.now();
            document.hidden ? null != b.hiddenAt || (b.hiddenAt = c) : void 0 !== b.hiddenAt && (b.hiddenMs += c - b.hiddenAt, b.hiddenAt = void 0)
        }
        openSession(a) {
            var b, c;
            this.endSession("closed"), this.restorable = void 0;
            let d = Date.now(),
                e = this.readTask(d);
            this.lastSettled = "string" == typeof(null == e || null == (c = e.lastQuery) ? void 0 : c.text) ? e.lastQuery : void 0, this.session = {
                id: a.searchSessionId,
                taskId: null != (b = null == e ? void 0 : e.taskId) ? b : b5(),
                openedAt: d,
                context: {
                    currentProduct: a.currentProduct,
                    locale: a.locale,
                    refPageUrl: a.refPageUrl
                },
                openInteraction: cC(cA, a.interaction),
                previous: e && {
                    id: e.sessionId,
                    endedAt: e.endedAt,
                    outcome: cC(cu, e.outcome)
                },
                settledCount: 0,
                selections: 0,
                assistant: !1,
                nullState: !1
            }
        }
        select(a) {
            var b, c;
            let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                e = this.session;
            if (!e) return;
            let f = Date.now();
            e.selections += 1, "recentlyVisited" === a && (e.nullState = !0), "askAssistant" === a && (e.assistant = !0);
            let g = e.active,
                h = "recentlyVisited" === a || void 0 !== d.query && cD(d.query) !== (null == g ? void 0 : g.text) ? void 0 : g,
                i = d.url && h ? h.results.findIndex(a => a.url === d.url) : -1,
                j = -1 === i || null == h ? void 0 : h.results[i],
                k = -1 === i ? d.position : i + 1,
                l = this.sectionOfPick(a, j, d.url);
            h && "recentlyVisited" !== a && ("askAssistant" !== a && (null != e.success || (e.success = {
                at: f,
                queryIndex: e.settledCount + 1
            })), h.selections += 1, h.resultPicked || (h.resultPicked = "result" === a || "storeResult" === a), h.lastSection = "recentlyVisited" === l ? void 0 : l, null != h.first || (h.first = {
                target: a,
                position: k,
                at: f
            }));
            let m = /:(ctrl|cmd|shift|middle)$/.test(null != (b = d.interaction) ? b : "") || "result" === a && !!(null == (c = d.url) ? void 0 : c.startsWith("http")),
                n = b5();
            this.telemetry.searchResultSelected({
                ...this.ids(e),
                selectionId: n,
                queryId: null == h ? void 0 : h.id,
                section: l,
                target: a,
                position: k,
                resultUrl: d.url,
                opensNewTab: m
            });
            let o = cH(d.url),
                p = window.location.pathname;
            if (!m && void 0 !== o && cK(o) !== cK(p)) {
                let {
                    searchSessionId: b,
                    searchTaskId: c,
                    currentProduct: g,
                    locale: i
                } = this.ids(e), j = {
                    selectionId: n,
                    queryId: null == h ? void 0 : h.id,
                    section: l,
                    target: a,
                    resultUrl: d.url,
                    from: p,
                    at: f,
                    ids: {
                        searchSessionId: b,
                        searchTaskId: c,
                        currentProduct: g,
                        locale: i
                    },
                    searchVersion: this.searchVersion,
                    hubQueryVersion: this.hubQueryVersion
                };
                cM({
                    ...cL(f),
                    [n]: j
                }), cP(n)
            }
        }
        sectionOfPick(a, b, c) {
            if ("recentlyVisited" === a || "askAssistant" === a) return a;
            if ("result" !== a) return "store";
            if (b) return cG(b);
            let d = cH(c);
            return void 0 === d || cI.test(d) || cJ.test(d) ? "learn" : "hub"
        }
        checkReturn() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : cN(window.history.state),
                b = Date.now(),
                c = cL(b),
                d = void 0 === a ? void 0 : c[a],
                e = (null == d ? void 0 : d.from) === window.location.pathname ? d : void 0;
            if (e) {
                let a = b - e.at;
                this.telemetry.searchResultReturned({
                    ...e.ids,
                    refPageUrl: e.from,
                    searchVersion: e.searchVersion,
                    hubQueryVersion: e.hubQueryVersion,
                    selectionId: e.selectionId,
                    queryId: e.queryId,
                    section: e.section,
                    target: e.target,
                    resultUrl: e.resultUrl,
                    msToReturn: a,
                    returnBucket: cR(a, cz)
                }), delete c[e.selectionId], cP()
            }
            cM(c)
        }
        endQuery(a) {
            var b;
            let c, d = this.session,
                e = null == d ? void 0 : d.active;
            if (!d || !e) return;
            d.active = void 0;
            let f = Date.now(),
                g = this.visibleDwell(e, f),
                h = g >= 2e3 || e.selections > 0 || "closed" === a || "pageHidden" === a;
            h && (d.settledCount += 1, c = d.settledCount, null != d.firstQuery || (d.firstQuery = e.query), d.finalQuery = e.query, this.lastSettled = {
                id: e.id,
                text: e.text,
                filter: e.typeFilter
            });
            let {
                first: i
            } = e;
            this.telemetry.searchQueryEnded({
                ...this.ids(d),
                hubQueryVersion: e.hubQueryVersion,
                queryId: e.id,
                queryIndex: c,
                isFirstQuery: 1 === c,
                previousQueryId: e.previousQueryId,
                relationToPrevious: e.relation,
                query: e.query,
                queryNormalized: e.text,
                queryLength: e.query.length,
                queryWordCount: e.text.split(" ").length,
                queryLengthBucket: cR(e.query.length, cv),
                querySource: e.isRecommended ? "recommendation" : "typed",
                typeFilter: e.typeFilter,
                isSemantic: null != (b = e.isSemantic) ? b : e.results.some(a => a.isSemantic),
                numResults: e.results.length,
                numStoreResults: e.results.filter(a => a.storeSearchCategory).length,
                resultState: e.results.length > 0 ? "some" : "none",
                resultUrls: e.results.map(a => a.url),
                settled: h,
                dwellMs: g,
                selectionCount: e.selections,
                hasSelection: e.selections > 0,
                hasResultSelection: e.resultPicked,
                sectionsShown: (a => {
                    let b = new Set(a.map(cG)),
                        [c, d, e] = [b.has("hub"), b.has("learn"), b.has("store")];
                    return c && d && e ? "all" : c ? d ? "hubLearn" : e ? "hubStore" : "hub" : d ? e ? "learnStore" : "learn" : e ? "store" : "none"
                })(e.results),
                lastSelectionSection: e.lastSection,
                firstSelectionTarget: null == i ? void 0 : i.target,
                firstSelectionPosition: null == i ? void 0 : i.position,
                firstSelectionPositionBucket: (null == i ? void 0 : i.position) ? cR(i.position, cw) : void 0,
                msToFirstSelection: i && i.at - e.shownAt,
                endReason: a
            })
        }
        endSession(a, b) {
            let c = this.session;
            if (!c) return;
            this.endQuery(a), this.session = void 0, this.restorable = "pageHidden" === a ? {
                searchSessionId: c.id,
                ...c.context,
                ...c.openInteraction ? {
                    interaction: c.openInteraction
                } : {}
            } : void 0;
            let d = Date.now(),
                e = this.outcomeOf(c, a),
                {
                    success: f,
                    previous: g
                } = c,
                h = g && c.openedAt - g.endedAt,
                i = "none";
            f && (i = 1 === f.queryIndex ? "firstQuery" : "laterQuery"), this.telemetry.searchSessionEnded({
                ...this.ids(c),
                openInteraction: c.openInteraction,
                closeInteraction: b,
                outcome: e,
                successAt: i,
                numQueries: c.settledCount,
                numQueriesBucket: cR(c.settledCount, cx),
                numSelections: c.selections,
                successQueryIndex: null == f ? void 0 : f.queryIndex,
                durationMs: d - c.openedAt,
                msToSuccess: f && f.at - c.openedAt,
                firstQuery: c.firstQuery,
                finalQuery: c.finalQuery,
                previousSessionId: null == g ? void 0 : g.id,
                msSincePreviousSession: h,
                previousSessionOutcome: null == g ? void 0 : g.outcome,
                searchedAgainAfter: (null == g ? void 0 : g.outcome) === "success" && void 0 !== h ? cR(h, cy) : "notAfterSuccess"
            });
            let j = {
                taskId: c.taskId,
                sessionId: c.id,
                endedAt: d,
                outcome: e,
                lastQuery: this.lastSettled
            };
            try {
                window.sessionStorage.setItem(cr, JSON.stringify(j))
            } catch (a) {}
        }
        outcomeOf(a, b) {
            return a.success ? "success" : a.assistant ? "assistantHandoff" : a.nullState ? "nullStateSelection" : "pageHidden" === b ? "pageHidden" : a.settledCount > 0 ? "dismissed" : "empty"
        }
        readTask(a) {
            try {
                var b;
                let c = JSON.parse(null != (b = window.sessionStorage.getItem(cr)) ? b : "null");
                return "object" == typeof c && null !== c && "taskId" in c && "string" == typeof c.taskId && "sessionId" in c && "string" == typeof c.sessionId && "endedAt" in c && "number" == typeof c.endedAt && a - c.endedAt <= 12e4 ? c : void 0
            } catch (a) {
                return
            }
        }
        ids(a) {
            return {
                searchSessionId: a.id,
                searchTaskId: a.taskId,
                ...a.context,
                searchVersion: this.searchVersion,
                hubQueryVersion: this.hubQueryVersion
            }
        }
        constructor(a) {
            (0, c._)(this, "logger", void 0), (0, c._)(this, "searchVersion", 1), (0, c._)(this, "hubQueryVersion", void 0), (0, c._)(this, "session", void 0), (0, c._)(this, "lastSettled", void 0), (0, c._)(this, "restorable", void 0), (0, c._)(this, "telemetry", void 0), (0, c._)(this, "handlers", {
                [co.DialogOpened]: a => this.openSession(a),
                [co.DialogClosed]: a => this.endSession("closed", cC(cB, a.interaction)),
                [co.ResultClicked]: a => this.select(a.storeSearchCategory ? "storeResult" : "result", {
                    url: a.resultUrl,
                    position: cS(a.rank),
                    interaction: a.interaction
                }),
                [co.SearchInStoreClicked]: a => this.select("searchInStore", {
                    query: a.query,
                    url: a.resultUrl,
                    interaction: a.interaction
                }),
                [co.StoreCategoryTileClicked]: a => this.select("storeCategoryTile", {
                    position: cS(a.positionIndex),
                    query: a.query,
                    url: a.resultUrl,
                    interaction: a.interaction
                }),
                [co.AskAssistantClicked]: a => this.select("askAssistant", {
                    interaction: a.interaction
                }),
                [co.RecentlyVisitedClicked]: a => this.select("recentlyVisited", {
                    position: cS(a.rank),
                    url: a.visitedUrl,
                    interaction: a.interaction
                })
            }), this.logger = a, this.telemetry = function(a) {
                let b = {};
                for (let [c, d] of Object.entries(b9)) b[c] = b => (function(a, b, c) {
                    try {
                        ! function(a, b, c) {
                            if (!a) return;
                            c = null != c ? c : {};
                            let d = b8(),
                                e = {};
                            for (let [a, f] of Object.entries(b.params)) {
                                let g = c[a];
                                if (null == g) {
                                    d && !f.optional && b7(b, "".concat(a, " is missing"));
                                    continue
                                }
                                e[a] = function(a, b) {
                                    switch (a.type) {
                                        case "integer":
                                        case "duration":
                                            return "number" == typeof b && Number.isFinite(b) ? String(Math.round(b)) : String(b);
                                        case "list":
                                            var c;
                                            return Array.isArray(b) ? b.map(String).join(null != (c = a.separator) ? c : "|") : String(b);
                                        default:
                                            return String(b)
                                    }
                                }(f, g)
                            }
                            let f = b6[b.kind],
                                g = a[f];
                            if ("function" != typeof g) {
                                d && b7(b, "its logger has no ".concat(f, ", so it isn't sent"));
                                return
                            }
                            g.call(a, {
                                eventName: b.name,
                                parameters: e
                            })
                        }(a, b, c)
                    } catch (a) {
                        var d;
                        d = b.name, b8() && console.warn("[@rbx/barista-telemetry] ".concat(d, " failed, so nothing was sent:"), a)
                    }
                })(a, d, null != b ? b : {});
                return b
            }(a)
        }
    }
    let cV = "sitetest3.robloxlabs.com";

    function cW(a) {
        return "https://create.".concat(a)
    }

    function cX(a, b) {
        return "".concat("roblox.qq.com" === b ? "https://apis.api.robloxdev.cn" : "https://apis.".concat(b), "/").concat(a)
    }
    let cY = (0, e.createContext)({
        robloxSiteDomain: cV,
        eventLogger: b2(cV),
        currentProduct: "CreatorDashboard",
        creatorHubSearchIxpParams: 1
    });

    function cZ() {
        return (0, e.useContext)(cY)
    }
    cY.displayName = "SearchConfigContext";
    var c$ = ((bV = {}).Search = "Search", bV);
    let c_ = {
            Search: {
                code: ["KeyK"],
                modifier: ["ctrlKey", "metaKey"]
            }
        },
        c0 = (0, e.createContext)({
            searchSessionId: "uninitialized",
            searchDialogOpen: !1,
            setSearchDialogOpenWithEvent: () => {
                throw Error("Not implemented")
            },
            toggleSearchDialogOpenWithEvent: () => {
                throw Error("Not implemented")
            }
        });

    function c1() {
        return (0, e.useContext)(c0)
    }
    c0.displayName = "NavigationSearch";
    let c2 = a => {
            var c, d, e;
            let f = Error(a);
            if ((null == (e = b.default) || null == (d = e.env) || null == (c = d.environment) ? void 0 : c.toLowerCase()) === "development") throw f;
            console.error(f), (0, N.y)(f)
        },
        c3 = (a, b) => void 0 === a || void 0 === b ? null != a ? a : b : Math.max(a, b);

    function c4(a) {
        let {
            documentationContentType: b,
            documentationSubType: c,
            documentationThirdType: d
        } = a;
        if (null === b) return [];
        if (b === cb.CreatorHub) return ["Label.CreatorHub"];
        if (b === cb.CloudAPI) {
            let a = ["Label.Cloud"],
                b = {
                    [ch.Legacy]: "Label.CloudAPIVersionLegacy",
                    [ch.V1]: "Label.CloudAPIVersionV1",
                    [ch.V2]: "Label.CloudAPIVersionV2",
                    [ch.Features]: "Label.CloudAPIVersionFeatures"
                };
            if (null === c || !b[c]) return a;
            a.push(b[c]);
            let e = {
                [cj.Endpoint]: "Label.CloudAPITypeEndpoint",
                [cj.API]: "Label.CloudAPITypeAPI",
                [cj.Resource]: "Label.CloudAPITypeResource"
            };
            return null !== d && e[d] && a.push(e[d]), a
        }
        return []
    }

    function c5(a) {
        return Array.isArray ? Array.isArray(a) : "[object Array]" === dc(a)
    }

    function c6(a) {
        return null == a ? "" : function(a) {
            if ("string" == typeof a) return a;
            if ("bigint" == typeof a) return a.toString();
            let b = a + "";
            return "0" == b && 1 / a == -1 / 0 ? "-0" : b
        }(a)
    }

    function c7(a) {
        return "string" == typeof a
    }

    function c8(a) {
        return "number" == typeof a
    }

    function c9(a) {
        return "object" == typeof a
    }

    function da(a) {
        return null != a
    }

    function db(a) {
        return !a.trim().length
    }

    function dc(a) {
        return null == a ? void 0 === a ? "[object Undefined]" : "[object Null]" : Object.prototype.toString.call(a)
    }
    let dd = "Invalid doc index: must be a non-negative integer within the bounds of the docs array",
        de = Object.prototype.hasOwnProperty;
    class df {
        get(a) {
            return this._keyMap[a]
        }
        keys() {
            return this._keys
        }
        toJSON() {
            return JSON.stringify(this._keys)
        }
        constructor(a) {
            this._keys = [], this._keyMap = {};
            let b = 0;
            a.forEach(a => {
                let c = dg(a);
                this._keys.push(c), this._keyMap[c.id] = c, b += c.weight
            }), this._keys.forEach(a => {
                a.weight /= b
            })
        }
    }

    function dg(a) {
        let b = null,
            c = null,
            d = null,
            e = 1,
            f = null;
        if (c7(a) || c5(a)) d = a, b = dh(a), c = di(a);
        else {
            var g;
            if (!de.call(a, "name")) throw Error("Missing name property in key");
            let h = a.name;
            if (d = h, de.call(a, "weight") && void 0 !== a.weight && (e = a.weight) <= 0) {
                let a;
                throw Error((a = di(h), "Property 'weight' in key '".concat(a, "' must be a positive integer")))
            }
            b = dh(h), c = di(h), f = null != (g = a.getFn) ? g : null
        }
        return {
            path: b,
            id: c,
            weight: e,
            src: d,
            getFn: f
        }
    }

    function dh(a) {
        return c5(a) ? a : a.split(".")
    }

    function di(a) {
        return c5(a) ? a.join(".") : a
    }
    let dj = Object.freeze({
        isCaseSensitive: !1,
        ignoreDiacritics: !1,
        includeScore: !1,
        keys: [],
        shouldSort: !0,
        sortFn: (a, b) => a.score === b.score ? a.idx < b.idx ? -1 : 1 : a.score < b.score ? -1 : 1,
        includeMatches: !1,
        findAllMatches: !1,
        minMatchCharLength: 1,
        location: 0,
        threshold: .6,
        distance: 100,
        useExtendedSearch: !1,
        useTokenSearch: !1,
        tokenize: void 0,
        tokenMatch: "any",
        getFn: function(a, b) {
            let c = [],
                d = !1,
                e = (a, b, f, g) => {
                    if (da(a))
                        if (b[f]) {
                            var h, i;
                            let j = a[b[f]];
                            if (!da(j)) return;
                            if (f === b.length - 1 && (c7(j) || c8(j) || !0 === (h = j) || !1 === h || c9(i = h) && null !== i && "[object Boolean]" == dc(h) || "bigint" == typeof j)) c.push(void 0 !== g ? {
                                v: c6(j),
                                i: g
                            } : c6(j));
                            else if (c5(j)) {
                                d = !0;
                                for (let a = 0, c = j.length; a < c; a += 1) e(j[a], b, f + 1, a)
                            } else b.length && e(j, b, f + 1, g)
                        } else c.push(void 0 !== g ? {
                            v: a,
                            i: g
                        } : a)
                };
            return e(a, c7(b) ? b.split(".") : b, 0), d ? c : c[0]
        },
        ignoreLocation: !1,
        ignoreFieldNorm: !1,
        fieldNormWeight: 1
    });
    class dk {
        setSources() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
            this.docs = a
        }
        setIndexRecords() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
            this.records = a
        }
        setKeys() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
            this.keys = a, this._keysMap = {}, a.forEach((a, b) => {
                this._keysMap[a.id] = b
            })
        }
        create() {
            if (this.isCreated || !this.docs.length) return;
            this.isCreated = !0;
            let a = this.docs.length;
            this.records = Array(a);
            let b = 0;
            if (c7(this.docs[0]))
                for (let c = 0; c < a; c++) {
                    let a = this._createStringRecord(this.docs[c], c);
                    a && (this.records[b++] = a)
                } else
                    for (let c = 0; c < a; c++) this.records[b++] = this._createObjectRecord(this.docs[c], c);
            this.records.length = b, this.norm.clear()
        }
        add(a, b) {
            if (!Number.isInteger(b) || b < 0) throw Error(dd);
            if (c7(a)) {
                let c = this._createStringRecord(a, b);
                return c && this.records.push(c), c
            }
            let c = this._createObjectRecord(a, b);
            return this.records.push(c), c
        }
        removeAt(a) {
            if (!Number.isInteger(a) || a < 0) throw Error(dd);
            for (let b = 0, c = this.records.length; b < c; b += 1)
                if (this.records[b].i === a) {
                    this.records.splice(b, 1);
                    break
                } for (let b = 0, c = this.records.length; b < c; b += 1) this.records[b].i > a && (this.records[b].i -= 1)
        }
        removeAll(a) {
            let b = new Set;
            for (let c of a) Number.isInteger(c) && c >= 0 && b.add(c);
            if (0 === b.size) return;
            this.records = this.records.filter(a => !b.has(a.i));
            let c = Array.from(b).sort((a, b) => a - b);
            for (let a of this.records) {
                let b = 0,
                    d = c.length;
                for (; b < d;) {
                    let e = b + d >>> 1;
                    c[e] < a.i ? b = e + 1 : d = e
                }
                a.i -= b
            }
        }
        getValueForItemAtKeyId(a, b) {
            return a[this._keysMap[b]]
        }
        size() {
            return this.records.length
        }
        _createStringRecord(a, b) {
            return !da(a) || db(a) ? null : {
                v: a,
                i: b,
                n: this.norm.get(a)
            }
        }
        _createObjectRecord(a, b) {
            let c = {
                i: b,
                $: {}
            };
            for (let b = 0, d = this.keys.length; b < d; b++) {
                let d = this.keys[b],
                    e = d.getFn ? d.getFn(a) : this.getFn(a, d.path);
                if (da(e)) {
                    if (c5(e)) {
                        let a = [];
                        for (let b = 0, c = e.length; b < c; b += 1) {
                            let c = e[b];
                            if (da(c)) {
                                if (c7(c)) {
                                    if (!db(c)) {
                                        let d = {
                                            v: c,
                                            i: b,
                                            n: this.norm.get(c)
                                        };
                                        a.push(d)
                                    }
                                } else if (da(c.v)) {
                                    let b = c7(c.v) ? c.v : c6(c.v);
                                    if (!db(b)) {
                                        let d = {
                                            v: b,
                                            i: c.i,
                                            n: this.norm.get(b)
                                        };
                                        a.push(d)
                                    }
                                }
                            }
                        }
                        c.$[b] = a
                    } else if (c7(e) && !db(e)) {
                        let a = {
                            v: e,
                            n: this.norm.get(e)
                        };
                        c.$[b] = a
                    }
                }
            }
            return c
        }
        toJSON() {
            return {
                keys: this.keys.map(a => {
                    let {
                        getFn: b,
                        ...c
                    } = a;
                    return c
                }),
                records: this.records
            }
        }
        constructor({
            getFn: a = dj.getFn,
            fieldNormWeight: b = dj.fieldNormWeight
        } = {}) {
            this.norm = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 1,
                    b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 3,
                    c = new Map,
                    d = Math.pow(10, b);
                return {
                    get(b) {
                        let e = 1,
                            f = !1;
                        for (let a = 0; a < b.length; a++) 32 === b.charCodeAt(a) ? f || (e++, f = !0) : f = !1;
                        if (c.has(e)) return c.get(e);
                        let g = Math.round(d / Math.pow(e, .5 * a)) / d;
                        return c.set(e, g), g
                    },
                    clear() {
                        c.clear()
                    }
                }
            }(b, 3), this.getFn = a, this.isCreated = !1, this.docs = [], this.keys = [], this._keysMap = {}, this.setIndexRecords()
        }
    }

    function dl(a, b) {
        let {
            getFn: c = dj.getFn,
            fieldNormWeight: d = dj.fieldNormWeight
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, e = new dk({
            getFn: c,
            fieldNormWeight: d
        });
        return e.setKeys(a.map(dg)), e.setSources(b), e.create(), e
    }

    function dm(a) {
        if (a.length <= 1) return a;
        a.sort((a, b) => a[0] - b[0] || a[1] - b[1]);
        let b = [a[0]];
        for (let c = 1, d = a.length; c < d; c += 1) {
            let d = b[b.length - 1],
                e = a[c];
            e[0] <= d[1] + 1 ? d[1] = Math.max(d[1], e[1]) : b.push(e)
        }
        return b
    }
    let dn = {
            ł: "l",
            Ł: "L",
            đ: "d",
            Đ: "D",
            ø: "o",
            Ø: "O",
            ħ: "h",
            Ħ: "H",
            ŧ: "t",
            Ŧ: "T",
            ı: "i",
            ß: "ss"
        },
        dp = RegExp("[" + Object.keys(dn).join("") + "]", "g"),
        dq = "function" == typeof String.prototype.normalize ? a => a.normalize("NFD").replace(/[\u0300-\u036F\u0483-\u0489\u0591-\u05BD\u05BF\u05C1\u05C2\u05C4\u05C5\u05C7\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06DC\u06DF-\u06E4\u06E7\u06E8\u06EA-\u06ED\u0711\u0730-\u074A\u07A6-\u07B0\u07EB-\u07F3\u07FD\u0816-\u0819\u081B-\u0823\u0825-\u0827\u0829-\u082D\u0859-\u085B\u08D3-\u08E1\u08E3-\u0903\u093A-\u093C\u093E-\u094F\u0951-\u0957\u0962\u0963\u0981-\u0983\u09BC\u09BE-\u09C4\u09C7\u09C8\u09CB-\u09CD\u09D7\u09E2\u09E3\u09FE\u0A01-\u0A03\u0A3C\u0A3E-\u0A42\u0A47\u0A48\u0A4B-\u0A4D\u0A51\u0A70\u0A71\u0A75\u0A81-\u0A83\u0ABC\u0ABE-\u0AC5\u0AC7-\u0AC9\u0ACB-\u0ACD\u0AE2\u0AE3\u0AFA-\u0AFF\u0B01-\u0B03\u0B3C\u0B3E-\u0B44\u0B47\u0B48\u0B4B-\u0B4D\u0B56\u0B57\u0B62\u0B63\u0B82\u0BBE-\u0BC2\u0BC6-\u0BC8\u0BCA-\u0BCD\u0BD7\u0C00-\u0C04\u0C3E-\u0C44\u0C46-\u0C48\u0C4A-\u0C4D\u0C55\u0C56\u0C62\u0C63\u0C81-\u0C83\u0CBC\u0CBE-\u0CC4\u0CC6-\u0CC8\u0CCA-\u0CCD\u0CD5\u0CD6\u0CE2\u0CE3\u0D00-\u0D03\u0D3B\u0D3C\u0D3E-\u0D44\u0D46-\u0D48\u0D4A-\u0D4D\u0D57\u0D62\u0D63\u0D82\u0D83\u0DCA\u0DCF-\u0DD4\u0DD6\u0DD8-\u0DDF\u0DF2\u0DF3\u0E31\u0E34-\u0E3A\u0E47-\u0E4E\u0EB1\u0EB4-\u0EB9\u0EBB\u0EBC\u0EC8-\u0ECD\u0F18\u0F19\u0F35\u0F37\u0F39\u0F3E\u0F3F\u0F71-\u0F84\u0F86\u0F87\u0F8D-\u0F97\u0F99-\u0FBC\u0FC6\u102B-\u103E\u1056-\u1059\u105E-\u1060\u1062-\u1064\u1067-\u106D\u1071-\u1074\u1082-\u108D\u108F\u109A-\u109D\u135D-\u135F\u1712-\u1714\u1732-\u1734\u1752\u1753\u1772\u1773\u17B4-\u17D3\u17DD\u180B-\u180D\u1885\u1886\u18A9\u1920-\u192B\u1930-\u193B\u1A17-\u1A1B\u1A55-\u1A5E\u1A60-\u1A7C\u1A7F\u1AB0-\u1ABE\u1B00-\u1B04\u1B34-\u1B44\u1B6B-\u1B73\u1B80-\u1B82\u1BA1-\u1BAD\u1BE6-\u1BF3\u1C24-\u1C37\u1CD0-\u1CD2\u1CD4-\u1CE8\u1CED\u1CF2-\u1CF4\u1CF7-\u1CF9\u1DC0-\u1DF9\u1DFB-\u1DFF\u20D0-\u20F0\u2CEF-\u2CF1\u2D7F\u2DE0-\u2DFF\u302A-\u302F\u3099\u309A\uA66F-\uA672\uA674-\uA67D\uA69E\uA69F\uA6F0\uA6F1\uA802\uA806\uA80B\uA823-\uA827\uA880\uA881\uA8B4-\uA8C5\uA8E0-\uA8F1\uA8FF\uA926-\uA92D\uA947-\uA953\uA980-\uA983\uA9B3-\uA9C0\uA9E5\uAA29-\uAA36\uAA43\uAA4C\uAA4D\uAA7B-\uAA7D\uAAB0\uAAB2-\uAAB4\uAAB7\uAAB8\uAABE\uAABF\uAAC1\uAAEB-\uAAEF\uAAF5\uAAF6\uABE3-\uABEA\uABEC\uABED\uFB1E\uFE00-\uFE0F\uFE20-\uFE2F]/g, "").replace(dp, a => dn[a]) : a => a;
    class dr {
        searchIn(a) {
            let {
                isCaseSensitive: b,
                ignoreDiacritics: c,
                includeMatches: d
            } = this.options;
            if (a = b ? a : a.toLowerCase(), a = c ? dq(a) : a, this.pattern === a) {
                let b = {
                    isMatch: !0,
                    score: 0
                };
                return d && (b.indices = [
                    [0, a.length - 1]
                ]), b
            }
            let {
                location: e,
                distance: f,
                threshold: g,
                findAllMatches: h,
                minMatchCharLength: i,
                ignoreLocation: j
            } = this.options, k = [], l = 0, m = !1;
            this.chunks.forEach(b => {
                let {
                    pattern: c,
                    alphabet: n,
                    startIndex: o
                } = b, {
                    isMatch: p,
                    score: q,
                    indices: r
                } = function(a, b, c) {
                    let d, {
                        location: e = dj.location,
                        distance: f = dj.distance,
                        threshold: g = dj.threshold,
                        findAllMatches: h = dj.findAllMatches,
                        minMatchCharLength: i = dj.minMatchCharLength,
                        includeMatches: j = dj.includeMatches,
                        ignoreLocation: k = dj.ignoreLocation
                    } = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {};
                    if (b.length > 32) throw Error("Pattern length exceeds max of 32.");
                    let l = b.length,
                        m = a.length,
                        n = Math.max(0, Math.min(e, m)),
                        o = g,
                        p = n,
                        q = (a, b) => {
                            let c = a / l;
                            if (k) return c;
                            let d = Math.abs(n - b);
                            return f ? c + d / f : d ? 1 : c
                        },
                        r = i > 1 || j,
                        s = r ? Array(m) : [];
                    for (;
                        (d = a.indexOf(b, p)) > -1;)
                        if (o = Math.min(q(0, d), o), p = d + l, r) {
                            let a = 0;
                            for (; a < l;) s[d + a] = 1, a += 1
                        } p = -1;
                    let t = [],
                        u = 1,
                        v = 0,
                        w = l + m,
                        x = 1 << l - 1;
                    for (let b = 0; b < l; b += 1) {
                        let d = 0,
                            e = w;
                        for (; d < e;) q(b, n + e) <= o ? d = e : w = e, e = Math.floor((w - d) / 2 + d);
                        w = e;
                        let f = Math.max(1, n - e + 1),
                            g = h ? m : Math.min(n + e, m) + l,
                            i = Array(g + 2);
                        i[g + 1] = (1 << b) - 1;
                        for (let d = g; d >= f; d -= 1) {
                            let e = d - 1,
                                g = c[a[e]];
                            if (i[d] = (i[d + 1] << 1 | 1) & g, b && (i[d] |= (t[d + 1] | t[d]) << 1 | 1 | t[d + 1]), i[d] & x && (u = q(b, e)) <= o) {
                                if (o = u, p = e, v = b, p <= n) break;
                                f = Math.max(1, 2 * n - p)
                            }
                        }
                        if (q(b + 1, n) > o) break;
                        t = i
                    }
                    if (r && p >= 0) {
                        let b = Math.min(m - 1, p + l - 1 + v);
                        for (let d = p; d <= b; d += 1) c[a[d]] && (s[d] = 1)
                    }
                    let y = {
                        isMatch: p >= 0,
                        score: Math.max(.001, u)
                    };
                    if (r) {
                        let a = function() {
                            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [],
                                b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : dj.minMatchCharLength,
                                c = [],
                                d = -1,
                                e = -1,
                                f = 0;
                            for (let g = a.length; f < g; f += 1) {
                                let g = a[f];
                                g && -1 === d ? d = f : g || -1 === d || ((e = f - 1) - d + 1 >= b && c.push([d, e]), d = -1)
                            }
                            return a[f - 1] && f - d >= b && c.push([d, f - 1]), c
                        }(s, i);
                        a.length ? j && (y.indices = a) : y.isMatch = !1
                    }
                    return y
                }(a, c, n, {
                    location: e + o,
                    distance: f,
                    threshold: g,
                    findAllMatches: h,
                    minMatchCharLength: i,
                    includeMatches: d,
                    ignoreLocation: j
                });
                p && (m = !0), l += q, p && r && k.push(...r)
            });
            let n = {
                isMatch: m,
                score: m ? l / this.chunks.length : 1
            };
            return m && d && (n.indices = dm(k)), n
        }
        constructor(a, {
            location: b = dj.location,
            threshold: c = dj.threshold,
            distance: d = dj.distance,
            includeMatches: e = dj.includeMatches,
            findAllMatches: f = dj.findAllMatches,
            minMatchCharLength: g = dj.minMatchCharLength,
            isCaseSensitive: h = dj.isCaseSensitive,
            ignoreDiacritics: i = dj.ignoreDiacritics,
            ignoreLocation: j = dj.ignoreLocation
        } = {}) {
            if (this.options = {
                    location: b,
                    threshold: c,
                    distance: d,
                    includeMatches: e,
                    findAllMatches: f,
                    minMatchCharLength: g,
                    isCaseSensitive: h,
                    ignoreDiacritics: i,
                    ignoreLocation: j
                }, a = h ? a : a.toLowerCase(), a = i ? dq(a) : a, this.pattern = a, this.chunks = [], !this.pattern.length) return;
            let k = (a, b) => {
                    this.chunks.push({
                        pattern: a,
                        alphabet: function(a) {
                            let b = {};
                            for (let c = 0, d = a.length; c < d; c += 1) {
                                let e = a.charAt(c);
                                b[e] = (b[e] || 0) | 1 << d - c - 1
                            }
                            return b
                        }(a),
                        startIndex: b
                    })
                },
                l = this.pattern.length;
            if (l > 32) {
                let a = 0,
                    b = l % 32,
                    c = l - b;
                for (; a < c;) k(this.pattern.substr(a, 32), a), a += 32;
                if (b) {
                    let a = l - 32;
                    k(this.pattern.substr(a), a)
                }
            } else k(this.pattern, 0)
        }
    }
    let ds = new Set(["fuzzy", "include"]),
        dt = [{
            type: "exact",
            multiRegex: /^="(.*)"$/,
            singleRegex: /^=(.*)$/,
            create: a => ({
                type: "exact",
                search(b) {
                    let c = b === a;
                    return {
                        isMatch: c,
                        score: +!c,
                        indices: [0, a.length - 1]
                    }
                }
            })
        }, {
            type: "include",
            multiRegex: /^'"(.*)"$/,
            singleRegex: /^'(.*)$/,
            create: a => ({
                type: "include",
                search(b) {
                    let c, d = 0,
                        e = [],
                        f = a.length;
                    for (;
                        (c = b.indexOf(a, d)) > -1;) d = c + f, e.push([c, d - 1]);
                    let g = !!e.length;
                    return {
                        isMatch: g,
                        score: +!g,
                        indices: e
                    }
                }
            })
        }, {
            type: "prefix-exact",
            multiRegex: /^\^"(.*)"$/,
            singleRegex: /^\^(.*)$/,
            create: a => ({
                type: "prefix-exact",
                search(b) {
                    let c = b.startsWith(a);
                    return {
                        isMatch: c,
                        score: +!c,
                        indices: [0, a.length - 1]
                    }
                }
            })
        }, {
            type: "inverse-prefix-exact",
            multiRegex: /^!\^"(.*)"$/,
            singleRegex: /^!\^(.*)$/,
            create: a => ({
                type: "inverse-prefix-exact",
                search(b) {
                    let c = !b.startsWith(a);
                    return {
                        isMatch: c,
                        score: +!c,
                        indices: [0, b.length - 1]
                    }
                }
            })
        }, {
            type: "inverse-suffix-exact",
            multiRegex: /^!"(.*)"\$$/,
            singleRegex: /^!(.*)\$$/,
            create: a => ({
                type: "inverse-suffix-exact",
                search(b) {
                    let c = !b.endsWith(a);
                    return {
                        isMatch: c,
                        score: +!c,
                        indices: [0, b.length - 1]
                    }
                }
            })
        }, {
            type: "suffix-exact",
            multiRegex: /^"(.*)"\$$/,
            singleRegex: /^(.*)\$$/,
            create: a => ({
                type: "suffix-exact",
                search(b) {
                    let c = b.endsWith(a);
                    return {
                        isMatch: c,
                        score: +!c,
                        indices: [b.length - a.length, b.length - 1]
                    }
                }
            })
        }, {
            type: "inverse-exact",
            multiRegex: /^!"(.*)"$/,
            singleRegex: /^!(.*)$/,
            create: a => ({
                type: "inverse-exact",
                search(b) {
                    let c = -1 === b.indexOf(a);
                    return {
                        isMatch: c,
                        score: +!c,
                        indices: [0, b.length - 1]
                    }
                }
            })
        }, {
            type: "fuzzy",
            multiRegex: /^"(.*)"$/,
            singleRegex: /^(.*)$/,
            create: function(a) {
                var b, c, d, e, f, g, h, i, j;
                let k = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    l = new dr(a, {
                        location: null != (b = k.location) ? b : dj.location,
                        threshold: null != (c = k.threshold) ? c : dj.threshold,
                        distance: null != (d = k.distance) ? d : dj.distance,
                        includeMatches: null != (e = k.includeMatches) ? e : dj.includeMatches,
                        findAllMatches: null != (f = k.findAllMatches) ? f : dj.findAllMatches,
                        minMatchCharLength: null != (g = k.minMatchCharLength) ? g : dj.minMatchCharLength,
                        isCaseSensitive: null != (h = k.isCaseSensitive) ? h : dj.isCaseSensitive,
                        ignoreDiacritics: null != (i = k.ignoreDiacritics) ? i : dj.ignoreDiacritics,
                        ignoreLocation: null != (j = k.ignoreLocation) ? j : dj.ignoreLocation
                    });
                return {
                    type: "fuzzy",
                    search: a => l.searchIn(a)
                }
            }
        }],
        du = dt.length;

    function dv(a, b) {
        let c = a.match(b);
        return c ? c[1] : null
    }
    let dw = [];

    function dx() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
        dw.push(...b)
    }

    function dy(a, b) {
        for (let c = 0, d = dw.length; c < d; c += 1) {
            let d = dw[c];
            if (d.condition(a, b)) return new d(a, b)
        }
        return new dr(a, b)
    }
    let dz = "$and",
        dA = "$path",
        dB = a => !!(a[dz] || a.$or),
        dC = a => ({
            [dz]: Object.keys(a).map(b => ({
                [b]: a[b]
            }))
        });

    function dD(a, b) {
        let {
            auto: c = !0
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, d = a => {
            if (c7(a)) {
                let d = {
                    keyId: null,
                    pattern: a
                };
                return c && (d.searcher = dy(a, b)), d
            }
            let e = Object.keys(a),
                f = !!a[dA];
            if (!f && e.length > 1 && !dB(a)) return d(dC(a));
            if (!c5(a) && c9(a) && !dB(a)) {
                let d = f ? a[dA] : e[0],
                    g = f ? a.$val : a[d];
                if (!c7(g)) throw Error("Invalid value for key ".concat(d));
                let h = {
                    keyId: di(d),
                    pattern: g
                };
                return c && (h.searcher = dy(g, b)), h
            }
            let g = {
                children: [],
                operator: e[0]
            };
            return e.forEach(b => {
                let c = a[b];
                c5(c) && c.forEach(a => {
                    g.children.push(d(a))
                })
            }), g
        };
        return dB(a) || (a = dC(a)), d(a)
    }

    function dE(a, b) {
        let {
            ignoreFieldNorm: c = dj.ignoreFieldNorm
        } = b, d = 1;
        return a.forEach(a => {
            let {
                key: b,
                norm: e,
                score: f
            } = a, g = b ? b.weight : null;
            d *= Math.pow(0 === f && g ? Number.EPSILON : f, (g || 1) * (c ? 1 : e))
        }), d
    }
    class dF {
        get size() {
            return this.heap.length
        }
        shouldInsert(a) {
            return this.size < this.limit || a < this.heap[0].score
        }
        insert(a) {
            this.size < this.limit ? (this.heap.push(a), this._bubbleUp(this.size - 1)) : a.score < this.heap[0].score && (this.heap[0] = a, this._sinkDown(0))
        }
        extractSorted(a) {
            return this.heap.sort(a)
        }
        _bubbleUp(a) {
            let b = this.heap;
            for (; a > 0;) {
                let c = a - 1 >> 1;
                if (b[a].score <= b[c].score) break;
                let d = b[a];
                b[a] = b[c], b[c] = d, a = c
            }
        }
        _sinkDown(a) {
            let b = this.heap,
                c = b.length,
                d = a;
            do {
                let e = 2 * (a = d) + 1,
                    f = 2 * a + 2;
                if (e < c && b[e].score > b[d].score && (d = e), f < c && b[f].score > b[d].score && (d = f), d !== a) {
                    let c = b[a];
                    b[a] = b[d], b[d] = c
                }
            } while (d !== a)
        }
        constructor(a) {
            this.limit = a, this.heap = []
        }
    }
    let dG = RegExp("[\\u0041-\\u005A\\u0061-\\u007A\\u00AA\\u00B5\\u00BA\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02C1\\u02C6-\\u02D1\\u02E0-\\u02E4\\u02EC\\u02EE\\u0370-\\u0374\\u0376-\\u0377\\u037A-\\u037D\\u037F\\u0386\\u0388-\\u038A\\u038C\\u038E-\\u03A1\\u03A3-\\u03F5\\u03F7-\\u0481\\u048A-\\u052F\\u0531-\\u0556\\u0559\\u0560-\\u0588\\u05D0-\\u05EA\\u05EF-\\u05F2\\u0620-\\u064A\\u066E-\\u066F\\u0671-\\u06D3\\u06D5\\u06E5-\\u06E6\\u06EE-\\u06EF\\u06FA-\\u06FC\\u06FF\\u0710\\u0712-\\u072F\\u074D-\\u07A5\\u07B1\\u07CA-\\u07EA\\u07F4-\\u07F5\\u07FA\\u0800-\\u0815\\u081A\\u0824\\u0828\\u0840-\\u0858\\u0860-\\u086A\\u0870-\\u0887\\u0889-\\u088F\\u08A0-\\u08C9\\u0904-\\u0939\\u093D\\u0950\\u0958-\\u0961\\u0971-\\u0980\\u0985-\\u098C\\u098F-\\u0990\\u0993-\\u09A8\\u09AA-\\u09B0\\u09B2\\u09B6-\\u09B9\\u09BD\\u09CE\\u09DC-\\u09DD\\u09DF-\\u09E1\\u09F0-\\u09F1\\u09FC\\u0A05-\\u0A0A\\u0A0F-\\u0A10\\u0A13-\\u0A28\\u0A2A-\\u0A30\\u0A32-\\u0A33\\u0A35-\\u0A36\\u0A38-\\u0A39\\u0A59-\\u0A5C\\u0A5E\\u0A72-\\u0A74\\u0A85-\\u0A8D\\u0A8F-\\u0A91\\u0A93-\\u0AA8\\u0AAA-\\u0AB0\\u0AB2-\\u0AB3\\u0AB5-\\u0AB9\\u0ABD\\u0AD0\\u0AE0-\\u0AE1\\u0AF9\\u0B05-\\u0B0C\\u0B0F-\\u0B10\\u0B13-\\u0B28\\u0B2A-\\u0B30\\u0B32-\\u0B33\\u0B35-\\u0B39\\u0B3D\\u0B5C-\\u0B5D\\u0B5F-\\u0B61\\u0B71\\u0B83\\u0B85-\\u0B8A\\u0B8E-\\u0B90\\u0B92-\\u0B95\\u0B99-\\u0B9A\\u0B9C\\u0B9E-\\u0B9F\\u0BA3-\\u0BA4\\u0BA8-\\u0BAA\\u0BAE-\\u0BB9\\u0BD0\\u0C05-\\u0C0C\\u0C0E-\\u0C10\\u0C12-\\u0C28\\u0C2A-\\u0C39\\u0C3D\\u0C58-\\u0C5A\\u0C5C-\\u0C5D\\u0C60-\\u0C61\\u0C80\\u0C85-\\u0C8C\\u0C8E-\\u0C90\\u0C92-\\u0CA8\\u0CAA-\\u0CB3\\u0CB5-\\u0CB9\\u0CBD\\u0CDC-\\u0CDE\\u0CE0-\\u0CE1\\u0CF1-\\u0CF2\\u0D04-\\u0D0C\\u0D0E-\\u0D10\\u0D12-\\u0D3A\\u0D3D\\u0D4E\\u0D54-\\u0D56\\u0D5F-\\u0D61\\u0D7A-\\u0D7F\\u0D85-\\u0D96\\u0D9A-\\u0DB1\\u0DB3-\\u0DBB\\u0DBD\\u0DC0-\\u0DC6\\u0E01-\\u0E30\\u0E32-\\u0E33\\u0E40-\\u0E46\\u0E81-\\u0E82\\u0E84\\u0E86-\\u0E8A\\u0E8C-\\u0EA3\\u0EA5\\u0EA7-\\u0EB0\\u0EB2-\\u0EB3\\u0EBD\\u0EC0-\\u0EC4\\u0EC6\\u0EDC-\\u0EDF\\u0F00\\u0F40-\\u0F47\\u0F49-\\u0F6C\\u0F88-\\u0F8C\\u1000-\\u102A\\u103F\\u1050-\\u1055\\u105A-\\u105D\\u1061\\u1065-\\u1066\\u106E-\\u1070\\u1075-\\u1081\\u108E\\u10A0-\\u10C5\\u10C7\\u10CD\\u10D0-\\u10FA\\u10FC-\\u1248\\u124A-\\u124D\\u1250-\\u1256\\u1258\\u125A-\\u125D\\u1260-\\u1288\\u128A-\\u128D\\u1290-\\u12B0\\u12B2-\\u12B5\\u12B8-\\u12BE\\u12C0\\u12C2-\\u12C5\\u12C8-\\u12D6\\u12D8-\\u1310\\u1312-\\u1315\\u1318-\\u135A\\u1380-\\u138F\\u13A0-\\u13F5\\u13F8-\\u13FD\\u1401-\\u166C\\u166F-\\u167F\\u1681-\\u169A\\u16A0-\\u16EA\\u16F1-\\u16F8\\u1700-\\u1711\\u171F-\\u1731\\u1740-\\u1751\\u1760-\\u176C\\u176E-\\u1770\\u1780-\\u17B3\\u17D7\\u17DC\\u1820-\\u1878\\u1880-\\u1884\\u1887-\\u18A8\\u18AA\\u18B0-\\u18F5\\u1900-\\u191E\\u1950-\\u196D\\u1970-\\u1974\\u1980-\\u19AB\\u19B0-\\u19C9\\u1A00-\\u1A16\\u1A20-\\u1A54\\u1AA7\\u1B05-\\u1B33\\u1B45-\\u1B4C\\u1B83-\\u1BA0\\u1BAE-\\u1BAF\\u1BBA-\\u1BE5\\u1C00-\\u1C23\\u1C4D-\\u1C4F\\u1C5A-\\u1C7D\\u1C80-\\u1C8A\\u1C90-\\u1CBA\\u1CBD-\\u1CBF\\u1CE9-\\u1CEC\\u1CEE-\\u1CF3\\u1CF5-\\u1CF6\\u1CFA\\u1D00-\\u1DBF\\u1E00-\\u1F15\\u1F18-\\u1F1D\\u1F20-\\u1F45\\u1F48-\\u1F4D\\u1F50-\\u1F57\\u1F59\\u1F5B\\u1F5D\\u1F5F-\\u1F7D\\u1F80-\\u1FB4\\u1FB6-\\u1FBC\\u1FBE\\u1FC2-\\u1FC4\\u1FC6-\\u1FCC\\u1FD0-\\u1FD3\\u1FD6-\\u1FDB\\u1FE0-\\u1FEC\\u1FF2-\\u1FF4\\u1FF6-\\u1FFC\\u2071\\u207F\\u2090-\\u209C\\u2102\\u2107\\u210A-\\u2113\\u2115\\u2119-\\u211D\\u2124\\u2126\\u2128\\u212A-\\u212D\\u212F-\\u2139\\u213C-\\u213F\\u2145-\\u2149\\u214E\\u2183-\\u2184\\u2C00-\\u2CE4\\u2CEB-\\u2CEE\\u2CF2-\\u2CF3\\u2D00-\\u2D25\\u2D27\\u2D2D\\u2D30-\\u2D67\\u2D6F\\u2D80-\\u2D96\\u2DA0-\\u2DA6\\u2DA8-\\u2DAE\\u2DB0-\\u2DB6\\u2DB8-\\u2DBE\\u2DC0-\\u2DC6\\u2DC8-\\u2DCE\\u2DD0-\\u2DD6\\u2DD8-\\u2DDE\\u2E2F\\u3005-\\u3006\\u3031-\\u3035\\u303B-\\u303C\\u3041-\\u3096\\u309D-\\u309F\\u30A1-\\u30FA\\u30FC-\\u30FF\\u3105-\\u312F\\u3131-\\u318E\\u31A0-\\u31BF\\u31F0-\\u31FF\\u3400-\\u4DBF\\u4E00-\\uA48C\\uA4D0-\\uA4FD\\uA500-\\uA60C\\uA610-\\uA61F\\uA62A-\\uA62B\\uA640-\\uA66E\\uA67F-\\uA69D\\uA6A0-\\uA6E5\\uA717-\\uA71F\\uA722-\\uA788\\uA78B-\\uA7DC\\uA7F1-\\uA801\\uA803-\\uA805\\uA807-\\uA80A\\uA80C-\\uA822\\uA840-\\uA873\\uA882-\\uA8B3\\uA8F2-\\uA8F7\\uA8FB\\uA8FD-\\uA8FE\\uA90A-\\uA925\\uA930-\\uA946\\uA960-\\uA97C\\uA984-\\uA9B2\\uA9CF\\uA9E0-\\uA9E4\\uA9E6-\\uA9EF\\uA9FA-\\uA9FE\\uAA00-\\uAA28\\uAA40-\\uAA42\\uAA44-\\uAA4B\\uAA60-\\uAA76\\uAA7A\\uAA7E-\\uAAAF\\uAAB1\\uAAB5-\\uAAB6\\uAAB9-\\uAABD\\uAAC0\\uAAC2\\uAADB-\\uAADD\\uAAE0-\\uAAEA\\uAAF2-\\uAAF4\\uAB01-\\uAB06\\uAB09-\\uAB0E\\uAB11-\\uAB16\\uAB20-\\uAB26\\uAB28-\\uAB2E\\uAB30-\\uAB5A\\uAB5C-\\uAB69\\uAB70-\\uABE2\\uAC00-\\uD7A3\\uD7B0-\\uD7C6\\uD7CB-\\uD7FB\\uF900-\\uFA6D\\uFA70-\\uFAD9\\uFB00-\\uFB06\\uFB13-\\uFB17\\uFB1D\\uFB1F-\\uFB28\\uFB2A-\\uFB36\\uFB38-\\uFB3C\\uFB3E\\uFB40-\\uFB41\\uFB43-\\uFB44\\uFB46-\\uFBB1\\uFBD3-\\uFD3D\\uFD50-\\uFD8F\\uFD92-\\uFDC7\\uFDF0-\\uFDFB\\uFE70-\\uFE74\\uFE76-\\uFEFC\\uFF21-\\uFF3A\\uFF41-\\uFF5A\\uFF66-\\uFFBE\\uFFC2-\\uFFC7\\uFFCA-\\uFFCF\\uFFD2-\\uFFD7\\uFFDA-\\uFFDC\\u{10000}-\\u{1000B}\\u{1000D}-\\u{10026}\\u{10028}-\\u{1003A}\\u{1003C}-\\u{1003D}\\u{1003F}-\\u{1004D}\\u{10050}-\\u{1005D}\\u{10080}-\\u{100FA}\\u{10280}-\\u{1029C}\\u{102A0}-\\u{102D0}\\u{10300}-\\u{1031F}\\u{1032D}-\\u{10340}\\u{10342}-\\u{10349}\\u{10350}-\\u{10375}\\u{10380}-\\u{1039D}\\u{103A0}-\\u{103C3}\\u{103C8}-\\u{103CF}\\u{10400}-\\u{1049D}\\u{104B0}-\\u{104D3}\\u{104D8}-\\u{104FB}\\u{10500}-\\u{10527}\\u{10530}-\\u{10563}\\u{10570}-\\u{1057A}\\u{1057C}-\\u{1058A}\\u{1058C}-\\u{10592}\\u{10594}-\\u{10595}\\u{10597}-\\u{105A1}\\u{105A3}-\\u{105B1}\\u{105B3}-\\u{105B9}\\u{105BB}-\\u{105BC}\\u{105C0}-\\u{105F3}\\u{10600}-\\u{10736}\\u{10740}-\\u{10755}\\u{10760}-\\u{10767}\\u{10780}-\\u{10785}\\u{10787}-\\u{107B0}\\u{107B2}-\\u{107BA}\\u{10800}-\\u{10805}\\u{10808}\\u{1080A}-\\u{10835}\\u{10837}-\\u{10838}\\u{1083C}\\u{1083F}-\\u{10855}\\u{10860}-\\u{10876}\\u{10880}-\\u{1089E}\\u{108E0}-\\u{108F2}\\u{108F4}-\\u{108F5}\\u{10900}-\\u{10915}\\u{10920}-\\u{10939}\\u{10940}-\\u{10959}\\u{10980}-\\u{109B7}\\u{109BE}-\\u{109BF}\\u{10A00}\\u{10A10}-\\u{10A13}\\u{10A15}-\\u{10A17}\\u{10A19}-\\u{10A35}\\u{10A60}-\\u{10A7C}\\u{10A80}-\\u{10A9C}\\u{10AC0}-\\u{10AC7}\\u{10AC9}-\\u{10AE4}\\u{10B00}-\\u{10B35}\\u{10B40}-\\u{10B55}\\u{10B60}-\\u{10B72}\\u{10B80}-\\u{10B91}\\u{10C00}-\\u{10C48}\\u{10C80}-\\u{10CB2}\\u{10CC0}-\\u{10CF2}\\u{10D00}-\\u{10D23}\\u{10D4A}-\\u{10D65}\\u{10D6F}-\\u{10D85}\\u{10E80}-\\u{10EA9}\\u{10EB0}-\\u{10EB1}\\u{10EC2}-\\u{10EC7}\\u{10F00}-\\u{10F1C}\\u{10F27}\\u{10F30}-\\u{10F45}\\u{10F70}-\\u{10F81}\\u{10FB0}-\\u{10FC4}\\u{10FE0}-\\u{10FF6}\\u{11003}-\\u{11037}\\u{11071}-\\u{11072}\\u{11075}\\u{11083}-\\u{110AF}\\u{110D0}-\\u{110E8}\\u{11103}-\\u{11126}\\u{11144}\\u{11147}\\u{11150}-\\u{11172}\\u{11176}\\u{11183}-\\u{111B2}\\u{111C1}-\\u{111C4}\\u{111DA}\\u{111DC}\\u{11200}-\\u{11211}\\u{11213}-\\u{1122B}\\u{1123F}-\\u{11240}\\u{11280}-\\u{11286}\\u{11288}\\u{1128A}-\\u{1128D}\\u{1128F}-\\u{1129D}\\u{1129F}-\\u{112A8}\\u{112B0}-\\u{112DE}\\u{11305}-\\u{1130C}\\u{1130F}-\\u{11310}\\u{11313}-\\u{11328}\\u{1132A}-\\u{11330}\\u{11332}-\\u{11333}\\u{11335}-\\u{11339}\\u{1133D}\\u{11350}\\u{1135D}-\\u{11361}\\u{11380}-\\u{11389}\\u{1138B}\\u{1138E}\\u{11390}-\\u{113B5}\\u{113B7}\\u{113D1}\\u{113D3}\\u{11400}-\\u{11434}\\u{11447}-\\u{1144A}\\u{1145F}-\\u{11461}\\u{11480}-\\u{114AF}\\u{114C4}-\\u{114C5}\\u{114C7}\\u{11580}-\\u{115AE}\\u{115D8}-\\u{115DB}\\u{11600}-\\u{1162F}\\u{11644}\\u{11680}-\\u{116AA}\\u{116B8}\\u{11700}-\\u{1171A}\\u{11740}-\\u{11746}\\u{11800}-\\u{1182B}\\u{118A0}-\\u{118DF}\\u{118FF}-\\u{11906}\\u{11909}\\u{1190C}-\\u{11913}\\u{11915}-\\u{11916}\\u{11918}-\\u{1192F}\\u{1193F}\\u{11941}\\u{119A0}-\\u{119A7}\\u{119AA}-\\u{119D0}\\u{119E1}\\u{119E3}\\u{11A00}\\u{11A0B}-\\u{11A32}\\u{11A3A}\\u{11A50}\\u{11A5C}-\\u{11A89}\\u{11A9D}\\u{11AB0}-\\u{11AF8}\\u{11BC0}-\\u{11BE0}\\u{11C00}-\\u{11C08}\\u{11C0A}-\\u{11C2E}\\u{11C40}\\u{11C72}-\\u{11C8F}\\u{11D00}-\\u{11D06}\\u{11D08}-\\u{11D09}\\u{11D0B}-\\u{11D30}\\u{11D46}\\u{11D60}-\\u{11D65}\\u{11D67}-\\u{11D68}\\u{11D6A}-\\u{11D89}\\u{11D98}\\u{11DB0}-\\u{11DDB}\\u{11EE0}-\\u{11EF2}\\u{11F02}\\u{11F04}-\\u{11F10}\\u{11F12}-\\u{11F33}\\u{11FB0}\\u{12000}-\\u{12399}\\u{12480}-\\u{12543}\\u{12F90}-\\u{12FF0}\\u{13000}-\\u{1342F}\\u{13441}-\\u{13446}\\u{13460}-\\u{143FA}\\u{14400}-\\u{14646}\\u{16100}-\\u{1611D}\\u{16800}-\\u{16A38}\\u{16A40}-\\u{16A5E}\\u{16A70}-\\u{16ABE}\\u{16AD0}-\\u{16AED}\\u{16B00}-\\u{16B2F}\\u{16B40}-\\u{16B43}\\u{16B63}-\\u{16B77}\\u{16B7D}-\\u{16B8F}\\u{16D40}-\\u{16D6C}\\u{16E40}-\\u{16E7F}\\u{16EA0}-\\u{16EB8}\\u{16EBB}-\\u{16ED3}\\u{16F00}-\\u{16F4A}\\u{16F50}\\u{16F93}-\\u{16F9F}\\u{16FE0}-\\u{16FE1}\\u{16FE3}\\u{16FF2}-\\u{16FF3}\\u{17000}-\\u{18CD5}\\u{18CFF}-\\u{18D1E}\\u{18D80}-\\u{18DF2}\\u{1AFF0}-\\u{1AFF3}\\u{1AFF5}-\\u{1AFFB}\\u{1AFFD}-\\u{1AFFE}\\u{1B000}-\\u{1B122}\\u{1B132}\\u{1B150}-\\u{1B152}\\u{1B155}\\u{1B164}-\\u{1B167}\\u{1B170}-\\u{1B2FB}\\u{1BC00}-\\u{1BC6A}\\u{1BC70}-\\u{1BC7C}\\u{1BC80}-\\u{1BC88}\\u{1BC90}-\\u{1BC99}\\u{1D400}-\\u{1D454}\\u{1D456}-\\u{1D49C}\\u{1D49E}-\\u{1D49F}\\u{1D4A2}\\u{1D4A5}-\\u{1D4A6}\\u{1D4A9}-\\u{1D4AC}\\u{1D4AE}-\\u{1D4B9}\\u{1D4BB}\\u{1D4BD}-\\u{1D4C3}\\u{1D4C5}-\\u{1D505}\\u{1D507}-\\u{1D50A}\\u{1D50D}-\\u{1D514}\\u{1D516}-\\u{1D51C}\\u{1D51E}-\\u{1D539}\\u{1D53B}-\\u{1D53E}\\u{1D540}-\\u{1D544}\\u{1D546}\\u{1D54A}-\\u{1D550}\\u{1D552}-\\u{1D6A5}\\u{1D6A8}-\\u{1D6C0}\\u{1D6C2}-\\u{1D6DA}\\u{1D6DC}-\\u{1D6FA}\\u{1D6FC}-\\u{1D714}\\u{1D716}-\\u{1D734}\\u{1D736}-\\u{1D74E}\\u{1D750}-\\u{1D76E}\\u{1D770}-\\u{1D788}\\u{1D78A}-\\u{1D7A8}\\u{1D7AA}-\\u{1D7C2}\\u{1D7C4}-\\u{1D7CB}\\u{1DF00}-\\u{1DF1E}\\u{1DF25}-\\u{1DF2A}\\u{1E030}-\\u{1E06D}\\u{1E100}-\\u{1E12C}\\u{1E137}-\\u{1E13D}\\u{1E14E}\\u{1E290}-\\u{1E2AD}\\u{1E2C0}-\\u{1E2EB}\\u{1E4D0}-\\u{1E4EB}\\u{1E5D0}-\\u{1E5ED}\\u{1E5F0}\\u{1E6C0}-\\u{1E6DE}\\u{1E6E0}-\\u{1E6E2}\\u{1E6E4}-\\u{1E6E5}\\u{1E6E7}-\\u{1E6ED}\\u{1E6F0}-\\u{1E6F4}\\u{1E6FE}-\\u{1E6FF}\\u{1E7E0}-\\u{1E7E6}\\u{1E7E8}-\\u{1E7EB}\\u{1E7ED}-\\u{1E7EE}\\u{1E7F0}-\\u{1E7FE}\\u{1E800}-\\u{1E8C4}\\u{1E900}-\\u{1E943}\\u{1E94B}\\u{1EE00}-\\u{1EE03}\\u{1EE05}-\\u{1EE1F}\\u{1EE21}-\\u{1EE22}\\u{1EE24}\\u{1EE27}\\u{1EE29}-\\u{1EE32}\\u{1EE34}-\\u{1EE37}\\u{1EE39}\\u{1EE3B}\\u{1EE42}\\u{1EE47}\\u{1EE49}\\u{1EE4B}\\u{1EE4D}-\\u{1EE4F}\\u{1EE51}-\\u{1EE52}\\u{1EE54}\\u{1EE57}\\u{1EE59}\\u{1EE5B}\\u{1EE5D}\\u{1EE5F}\\u{1EE61}-\\u{1EE62}\\u{1EE64}\\u{1EE67}-\\u{1EE6A}\\u{1EE6C}-\\u{1EE72}\\u{1EE74}-\\u{1EE77}\\u{1EE79}-\\u{1EE7C}\\u{1EE7E}\\u{1EE80}-\\u{1EE89}\\u{1EE8B}-\\u{1EE9B}\\u{1EEA1}-\\u{1EEA3}\\u{1EEA5}-\\u{1EEA9}\\u{1EEAB}-\\u{1EEBB}\\u{20000}-\\u{2A6DF}\\u{2A700}-\\u{2B81D}\\u{2B820}-\\u{2CEAD}\\u{2CEB0}-\\u{2EBE0}\\u{2EBF0}-\\u{2EE5D}\\u{2F800}-\\u{2FA1D}\\u{30000}-\\u{3134A}\\u{31350}-\\u{33479}\\u0300-\\u036F\\u0483-\\u0489\\u0591-\\u05BD\\u05BF\\u05C1-\\u05C2\\u05C4-\\u05C5\\u05C7\\u0610-\\u061A\\u064B-\\u065F\\u0670\\u06D6-\\u06DC\\u06DF-\\u06E4\\u06E7-\\u06E8\\u06EA-\\u06ED\\u0711\\u0730-\\u074A\\u07A6-\\u07B0\\u07EB-\\u07F3\\u07FD\\u0816-\\u0819\\u081B-\\u0823\\u0825-\\u0827\\u0829-\\u082D\\u0859-\\u085B\\u0897-\\u089F\\u08CA-\\u08E1\\u08E3-\\u0903\\u093A-\\u093C\\u093E-\\u094F\\u0951-\\u0957\\u0962-\\u0963\\u0981-\\u0983\\u09BC\\u09BE-\\u09C4\\u09C7-\\u09C8\\u09CB-\\u09CD\\u09D7\\u09E2-\\u09E3\\u09FE\\u0A01-\\u0A03\\u0A3C\\u0A3E-\\u0A42\\u0A47-\\u0A48\\u0A4B-\\u0A4D\\u0A51\\u0A70-\\u0A71\\u0A75\\u0A81-\\u0A83\\u0ABC\\u0ABE-\\u0AC5\\u0AC7-\\u0AC9\\u0ACB-\\u0ACD\\u0AE2-\\u0AE3\\u0AFA-\\u0AFF\\u0B01-\\u0B03\\u0B3C\\u0B3E-\\u0B44\\u0B47-\\u0B48\\u0B4B-\\u0B4D\\u0B55-\\u0B57\\u0B62-\\u0B63\\u0B82\\u0BBE-\\u0BC2\\u0BC6-\\u0BC8\\u0BCA-\\u0BCD\\u0BD7\\u0C00-\\u0C04\\u0C3C\\u0C3E-\\u0C44\\u0C46-\\u0C48\\u0C4A-\\u0C4D\\u0C55-\\u0C56\\u0C62-\\u0C63\\u0C81-\\u0C83\\u0CBC\\u0CBE-\\u0CC4\\u0CC6-\\u0CC8\\u0CCA-\\u0CCD\\u0CD5-\\u0CD6\\u0CE2-\\u0CE3\\u0CF3\\u0D00-\\u0D03\\u0D3B-\\u0D3C\\u0D3E-\\u0D44\\u0D46-\\u0D48\\u0D4A-\\u0D4D\\u0D57\\u0D62-\\u0D63\\u0D81-\\u0D83\\u0DCA\\u0DCF-\\u0DD4\\u0DD6\\u0DD8-\\u0DDF\\u0DF2-\\u0DF3\\u0E31\\u0E34-\\u0E3A\\u0E47-\\u0E4E\\u0EB1\\u0EB4-\\u0EBC\\u0EC8-\\u0ECE\\u0F18-\\u0F19\\u0F35\\u0F37\\u0F39\\u0F3E-\\u0F3F\\u0F71-\\u0F84\\u0F86-\\u0F87\\u0F8D-\\u0F97\\u0F99-\\u0FBC\\u0FC6\\u102B-\\u103E\\u1056-\\u1059\\u105E-\\u1060\\u1062-\\u1064\\u1067-\\u106D\\u1071-\\u1074\\u1082-\\u108D\\u108F\\u109A-\\u109D\\u135D-\\u135F\\u1712-\\u1715\\u1732-\\u1734\\u1752-\\u1753\\u1772-\\u1773\\u17B4-\\u17D3\\u17DD\\u180B-\\u180D\\u180F\\u1885-\\u1886\\u18A9\\u1920-\\u192B\\u1930-\\u193B\\u1A17-\\u1A1B\\u1A55-\\u1A5E\\u1A60-\\u1A7C\\u1A7F\\u1AB0-\\u1ADD\\u1AE0-\\u1AEB\\u1B00-\\u1B04\\u1B34-\\u1B44\\u1B6B-\\u1B73\\u1B80-\\u1B82\\u1BA1-\\u1BAD\\u1BE6-\\u1BF3\\u1C24-\\u1C37\\u1CD0-\\u1CD2\\u1CD4-\\u1CE8\\u1CED\\u1CF4\\u1CF7-\\u1CF9\\u1DC0-\\u1DFF\\u20D0-\\u20F0\\u2CEF-\\u2CF1\\u2D7F\\u2DE0-\\u2DFF\\u302A-\\u302F\\u3099-\\u309A\\uA66F-\\uA672\\uA674-\\uA67D\\uA69E-\\uA69F\\uA6F0-\\uA6F1\\uA802\\uA806\\uA80B\\uA823-\\uA827\\uA82C\\uA880-\\uA881\\uA8B4-\\uA8C5\\uA8E0-\\uA8F1\\uA8FF\\uA926-\\uA92D\\uA947-\\uA953\\uA980-\\uA983\\uA9B3-\\uA9C0\\uA9E5\\uAA29-\\uAA36\\uAA43\\uAA4C-\\uAA4D\\uAA7B-\\uAA7D\\uAAB0\\uAAB2-\\uAAB4\\uAAB7-\\uAAB8\\uAABE-\\uAABF\\uAAC1\\uAAEB-\\uAAEF\\uAAF5-\\uAAF6\\uABE3-\\uABEA\\uABEC-\\uABED\\uFB1E\\uFE00-\\uFE0F\\uFE20-\\uFE2F\\u{101FD}\\u{102E0}\\u{10376}-\\u{1037A}\\u{10A01}-\\u{10A03}\\u{10A05}-\\u{10A06}\\u{10A0C}-\\u{10A0F}\\u{10A38}-\\u{10A3A}\\u{10A3F}\\u{10AE5}-\\u{10AE6}\\u{10D24}-\\u{10D27}\\u{10D69}-\\u{10D6D}\\u{10EAB}-\\u{10EAC}\\u{10EFA}-\\u{10EFF}\\u{10F46}-\\u{10F50}\\u{10F82}-\\u{10F85}\\u{11000}-\\u{11002}\\u{11038}-\\u{11046}\\u{11070}\\u{11073}-\\u{11074}\\u{1107F}-\\u{11082}\\u{110B0}-\\u{110BA}\\u{110C2}\\u{11100}-\\u{11102}\\u{11127}-\\u{11134}\\u{11145}-\\u{11146}\\u{11173}\\u{11180}-\\u{11182}\\u{111B3}-\\u{111C0}\\u{111C9}-\\u{111CC}\\u{111CE}-\\u{111CF}\\u{1122C}-\\u{11237}\\u{1123E}\\u{11241}\\u{112DF}-\\u{112EA}\\u{11300}-\\u{11303}\\u{1133B}-\\u{1133C}\\u{1133E}-\\u{11344}\\u{11347}-\\u{11348}\\u{1134B}-\\u{1134D}\\u{11357}\\u{11362}-\\u{11363}\\u{11366}-\\u{1136C}\\u{11370}-\\u{11374}\\u{113B8}-\\u{113C0}\\u{113C2}\\u{113C5}\\u{113C7}-\\u{113CA}\\u{113CC}-\\u{113D0}\\u{113D2}\\u{113E1}-\\u{113E2}\\u{11435}-\\u{11446}\\u{1145E}\\u{114B0}-\\u{114C3}\\u{115AF}-\\u{115B5}\\u{115B8}-\\u{115C0}\\u{115DC}-\\u{115DD}\\u{11630}-\\u{11640}\\u{116AB}-\\u{116B7}\\u{1171D}-\\u{1172B}\\u{1182C}-\\u{1183A}\\u{11930}-\\u{11935}\\u{11937}-\\u{11938}\\u{1193B}-\\u{1193E}\\u{11940}\\u{11942}-\\u{11943}\\u{119D1}-\\u{119D7}\\u{119DA}-\\u{119E0}\\u{119E4}\\u{11A01}-\\u{11A0A}\\u{11A33}-\\u{11A39}\\u{11A3B}-\\u{11A3E}\\u{11A47}\\u{11A51}-\\u{11A5B}\\u{11A8A}-\\u{11A99}\\u{11B60}-\\u{11B67}\\u{11C2F}-\\u{11C36}\\u{11C38}-\\u{11C3F}\\u{11C92}-\\u{11CA7}\\u{11CA9}-\\u{11CB6}\\u{11D31}-\\u{11D36}\\u{11D3A}\\u{11D3C}-\\u{11D3D}\\u{11D3F}-\\u{11D45}\\u{11D47}\\u{11D8A}-\\u{11D8E}\\u{11D90}-\\u{11D91}\\u{11D93}-\\u{11D97}\\u{11EF3}-\\u{11EF6}\\u{11F00}-\\u{11F01}\\u{11F03}\\u{11F34}-\\u{11F3A}\\u{11F3E}-\\u{11F42}\\u{11F5A}\\u{13440}\\u{13447}-\\u{13455}\\u{1611E}-\\u{1612F}\\u{16AF0}-\\u{16AF4}\\u{16B30}-\\u{16B36}\\u{16F4F}\\u{16F51}-\\u{16F87}\\u{16F8F}-\\u{16F92}\\u{16FE4}\\u{16FF0}-\\u{16FF1}\\u{1BC9D}-\\u{1BC9E}\\u{1CF00}-\\u{1CF2D}\\u{1CF30}-\\u{1CF46}\\u{1D165}-\\u{1D169}\\u{1D16D}-\\u{1D172}\\u{1D17B}-\\u{1D182}\\u{1D185}-\\u{1D18B}\\u{1D1AA}-\\u{1D1AD}\\u{1D242}-\\u{1D244}\\u{1DA00}-\\u{1DA36}\\u{1DA3B}-\\u{1DA6C}\\u{1DA75}\\u{1DA84}\\u{1DA9B}-\\u{1DA9F}\\u{1DAA1}-\\u{1DAAF}\\u{1E000}-\\u{1E006}\\u{1E008}-\\u{1E018}\\u{1E01B}-\\u{1E021}\\u{1E023}-\\u{1E024}\\u{1E026}-\\u{1E02A}\\u{1E08F}\\u{1E130}-\\u{1E136}\\u{1E2AE}\\u{1E2EC}-\\u{1E2EF}\\u{1E4EC}-\\u{1E4EF}\\u{1E5EE}-\\u{1E5EF}\\u{1E6E3}\\u{1E6E6}\\u{1E6EE}-\\u{1E6EF}\\u{1E6F5}\\u{1E8D0}-\\u{1E8D6}\\u{1E944}-\\u{1E94A}\\u{E0100}-\\u{E01EF}\\u0030-\\u0039\\u00B2-\\u00B3\\u00B9\\u00BC-\\u00BE\\u0660-\\u0669\\u06F0-\\u06F9\\u07C0-\\u07C9\\u0966-\\u096F\\u09E6-\\u09EF\\u09F4-\\u09F9\\u0A66-\\u0A6F\\u0AE6-\\u0AEF\\u0B66-\\u0B6F\\u0B72-\\u0B77\\u0BE6-\\u0BF2\\u0C66-\\u0C6F\\u0C78-\\u0C7E\\u0CE6-\\u0CEF\\u0D58-\\u0D5E\\u0D66-\\u0D78\\u0DE6-\\u0DEF\\u0E50-\\u0E59\\u0ED0-\\u0ED9\\u0F20-\\u0F33\\u1040-\\u1049\\u1090-\\u1099\\u1369-\\u137C\\u16EE-\\u16F0\\u17E0-\\u17E9\\u17F0-\\u17F9\\u1810-\\u1819\\u1946-\\u194F\\u19D0-\\u19DA\\u1A80-\\u1A89\\u1A90-\\u1A99\\u1B50-\\u1B59\\u1BB0-\\u1BB9\\u1C40-\\u1C49\\u1C50-\\u1C59\\u2070\\u2074-\\u2079\\u2080-\\u2089\\u2150-\\u2182\\u2185-\\u2189\\u2460-\\u249B\\u24EA-\\u24FF\\u2776-\\u2793\\u2CFD\\u3007\\u3021-\\u3029\\u3038-\\u303A\\u3192-\\u3195\\u3220-\\u3229\\u3248-\\u324F\\u3251-\\u325F\\u3280-\\u3289\\u32B1-\\u32BF\\uA620-\\uA629\\uA6E6-\\uA6EF\\uA830-\\uA835\\uA8D0-\\uA8D9\\uA900-\\uA909\\uA9D0-\\uA9D9\\uA9F0-\\uA9F9\\uAA50-\\uAA59\\uABF0-\\uABF9\\uFF10-\\uFF19\\u{10107}-\\u{10133}\\u{10140}-\\u{10178}\\u{1018A}-\\u{1018B}\\u{102E1}-\\u{102FB}\\u{10320}-\\u{10323}\\u{10341}\\u{1034A}\\u{103D1}-\\u{103D5}\\u{104A0}-\\u{104A9}\\u{10858}-\\u{1085F}\\u{10879}-\\u{1087F}\\u{108A7}-\\u{108AF}\\u{108FB}-\\u{108FF}\\u{10916}-\\u{1091B}\\u{109BC}-\\u{109BD}\\u{109C0}-\\u{109CF}\\u{109D2}-\\u{109FF}\\u{10A40}-\\u{10A48}\\u{10A7D}-\\u{10A7E}\\u{10A9D}-\\u{10A9F}\\u{10AEB}-\\u{10AEF}\\u{10B58}-\\u{10B5F}\\u{10B78}-\\u{10B7F}\\u{10BA9}-\\u{10BAF}\\u{10CFA}-\\u{10CFF}\\u{10D30}-\\u{10D39}\\u{10D40}-\\u{10D49}\\u{10E60}-\\u{10E7E}\\u{10F1D}-\\u{10F26}\\u{10F51}-\\u{10F54}\\u{10FC5}-\\u{10FCB}\\u{11052}-\\u{1106F}\\u{110F0}-\\u{110F9}\\u{11136}-\\u{1113F}\\u{111D0}-\\u{111D9}\\u{111E1}-\\u{111F4}\\u{112F0}-\\u{112F9}\\u{11450}-\\u{11459}\\u{114D0}-\\u{114D9}\\u{11650}-\\u{11659}\\u{116C0}-\\u{116C9}\\u{116D0}-\\u{116E3}\\u{11730}-\\u{1173B}\\u{118E0}-\\u{118F2}\\u{11950}-\\u{11959}\\u{11BF0}-\\u{11BF9}\\u{11C50}-\\u{11C6C}\\u{11D50}-\\u{11D59}\\u{11DA0}-\\u{11DA9}\\u{11DE0}-\\u{11DE9}\\u{11F50}-\\u{11F59}\\u{11FC0}-\\u{11FD4}\\u{12400}-\\u{1246E}\\u{16130}-\\u{16139}\\u{16A60}-\\u{16A69}\\u{16AC0}-\\u{16AC9}\\u{16B50}-\\u{16B59}\\u{16B5B}-\\u{16B61}\\u{16D70}-\\u{16D79}\\u{16E80}-\\u{16E96}\\u{16FF4}-\\u{16FF6}\\u{1CCF0}-\\u{1CCF9}\\u{1D2C0}-\\u{1D2D3}\\u{1D2E0}-\\u{1D2F3}\\u{1D360}-\\u{1D378}\\u{1D7CE}-\\u{1D7FF}\\u{1E140}-\\u{1E149}\\u{1E2F0}-\\u{1E2F9}\\u{1E4F0}-\\u{1E4F9}\\u{1E5F1}-\\u{1E5FA}\\u{1E8C7}-\\u{1E8CF}\\u{1E950}-\\u{1E959}\\u{1EC71}-\\u{1ECAB}\\u{1ECAD}-\\u{1ECAF}\\u{1ECB1}-\\u{1ECB4}\\u{1ED01}-\\u{1ED2D}\\u{1ED2F}-\\u{1ED3D}\\u{1F100}-\\u{1F10C}\\u{1FBF0}-\\u{1FBF9}_]+", "gu"),
        dH = new WeakSet;

    function dI() {
        let {
            isCaseSensitive: a = !1,
            ignoreDiacritics: b = !1,
            tokenize: c
        } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, d = function(a) {
            if ("function" == typeof a) {
                let b = !1;
                return c => {
                    let d = a(c);
                    if (!b && (b = !0, !Array.isArray(d) || d.some(a => "string" != typeof a))) throw Error("[Fuse] tokenize function must return string[]; received ".concat(Array.isArray(d) ? "array containing non-strings" : typeof d, "."));
                    return d
                }
            }
            return a instanceof RegExp ? (!a.global && (dH.has(a) || (dH.add(a), console.warn("[Fuse] tokenize regex ".concat(a, " lacks the global flag; only the first match per text will be returned. Add the 'g' flag.")))), b => b.match(a) || []) : a => a.match(dG) || []
        }(c);
        return {
            tokenize: c => (a || (c = c.toLowerCase()), b && (c = dq(c)), d(c))
        }
    }

    function dJ(a, b, c, d) {
        let e = d.tokenize(b);
        if (!e.length) return;
        a.fieldCount++, a.docFieldCount.set(c, (a.docFieldCount.get(c) || 0) + 1);
        let f = new Set(e),
            g = a.docTermFieldHits.get(c);
        for (let b of (g || (g = new Map, a.docTermFieldHits.set(c, g)), f)) g.set(b, (g.get(b) || 0) + 1), a.df.set(b, (a.df.get(b) || 0) + 1)
    }

    function dK(a, b, c, d) {
        let {
            i: e,
            v: f,
            $: g
        } = b;
        if (void 0 !== f) return void dJ(a, f, e, d);
        if (g)
            for (let b = 0; b < c; b++) {
                let c = g[b];
                if (c)
                    if (Array.isArray(c))
                        for (let b of c) dJ(a, b.v, e, d);
                    else dJ(a, c.v, e, d)
            }
    }

    function dL(a, b) {
        if (0 === b.length) return;
        let c = Array.from(new Set(b)).sort((a, b) => a - b);
        for (let b of c) ! function(a, b) {
            let c = a.docFieldCount.get(b);
            if (void 0 === c) return;
            a.fieldCount -= c, a.docFieldCount.delete(b);
            let d = a.docTermFieldHits.get(b);
            if (d) {
                for (let [b, c] of d) {
                    let d = (a.df.get(b) || 0) - c;
                    d <= 0 ? a.df.delete(b) : a.df.set(b, d)
                }
                a.docTermFieldHits.delete(b)
            }
        }(a, b);
        let d = a => {
                let b = 0,
                    d = c.length;
                for (; b < d;) {
                    let e = b + d >>> 1;
                    c[e] < a ? b = e + 1 : d = e
                }
                return a - b
            },
            e = c[0],
            f = new Map;
        for (let [b, c] of a.docFieldCount) f.set(b > e ? d(b) : b, c);
        a.docFieldCount = f;
        let g = new Map;
        for (let [b, c] of a.docTermFieldHits) g.set(b > e ? d(b) : b, c);
        a.docTermFieldHits = g
    }
    class dM {
        _getSearcher(a) {
            if (this._lastQuery === a) return this._lastSearcher;
            let b = dy(a, this._invertedIndex ? {
                ...this.options,
                _invertedIndex: this._invertedIndex
            } : this.options);
            return this._lastQuery = a, this._lastSearcher = b, b
        }
        setCollection(a, b) {
            if (this._docs = a, b && !(b instanceof dk)) throw Error("Incorrect 'index' type");
            if (this._myIndex = b || dl(this.options.keys, this._docs, {
                    getFn: this.options.getFn,
                    fieldNormWeight: this.options.fieldNormWeight
                }), this.options.useTokenSearch) {
                let a = dI({
                    isCaseSensitive: this.options.isCaseSensitive,
                    ignoreDiacritics: this.options.ignoreDiacritics,
                    tokenize: this.options.tokenize
                });
                this._invertedIndex = function(a, b, c) {
                    let d = {
                        fieldCount: 0,
                        df: new Map,
                        docFieldCount: new Map,
                        docTermFieldHits: new Map
                    };
                    for (let e of a) dK(d, e, b, c);
                    return d
                }(this._myIndex.records, this._myIndex.keys.length, a)
            }
            this._invalidateSearcherCache()
        }
        add(a) {
            if (!da(a)) return;
            this._docs.push(a);
            let b = this._myIndex.add(a, this._docs.length - 1);
            if (this._invertedIndex && b) {
                let a = dI({
                    isCaseSensitive: this.options.isCaseSensitive,
                    ignoreDiacritics: this.options.ignoreDiacritics,
                    tokenize: this.options.tokenize
                });
                dK(this._invertedIndex, b, this._myIndex.keys.length, a)
            }
            this._invalidateSearcherCache()
        }
        remove() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : () => !1,
                b = [],
                c = [];
            for (let d = 0, e = this._docs.length; d < e; d += 1) a(this._docs[d], d) && (b.push(this._docs[d]), c.push(d));
            if (c.length) {
                this._invertedIndex && dL(this._invertedIndex, c);
                let a = new Set(c);
                this._docs = this._docs.filter((b, c) => !a.has(c)), this._myIndex.removeAll(c), this._invalidateSearcherCache()
            }
            return b
        }
        removeAt(a) {
            if (!Number.isInteger(a) || a < 0 || a >= this._docs.length) throw Error(dd);
            this._invertedIndex && dL(this._invertedIndex, [a]);
            let b = this._docs.splice(a, 1)[0];
            return this._myIndex.removeAt(a), this._invalidateSearcherCache(), b
        }
        _invalidateSearcherCache() {
            this._lastQuery = null, this._lastSearcher = null
        }
        getIndex() {
            return this._myIndex
        }
        search(a, b) {
            let c, {
                    limit: d = -1
                } = b || {},
                {
                    includeMatches: e,
                    includeScore: f,
                    shouldSort: g,
                    sortFn: h,
                    ignoreFieldNorm: i
                } = this.options;
            if (c7(a) && !a.trim()) {
                let a = this._docs.map((a, b) => ({
                    item: a,
                    refIndex: b
                }));
                return c8(d) && d > -1 && (a = a.slice(0, d)), a
            }
            if (c8(d) && d > 0 && c7(a)) {
                let b = new dF(d);
                c7(this._docs[0]) ? this._searchStringList(a, {
                    heap: b,
                    ignoreFieldNorm: i
                }) : this._searchObjectList(a, {
                    heap: b,
                    ignoreFieldNorm: i
                }), c = b.extractSorted(h)
            } else ! function(a, b) {
                let {
                    ignoreFieldNorm: c = dj.ignoreFieldNorm
                } = b;
                a.forEach(a => {
                    a.score = dE(a.matches, {
                        ignoreFieldNorm: c
                    })
                })
            }(c = c7(a) ? c7(this._docs[0]) ? this._searchStringList(a) : this._searchObjectList(a) : this._searchLogical(a), {
                ignoreFieldNorm: i
            }), g && c.sort(h), c8(d) && d > -1 && (c = c.slice(0, d));
            return function(a, b) {
                let {
                    includeMatches: c = dj.includeMatches,
                    includeScore: d = dj.includeScore
                } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                return a.map(a => {
                    let e, {
                            idx: f
                        } = a,
                        g = {
                            item: b[f],
                            refIndex: f
                        };
                    return c && (e = [], a.matches.forEach(a => {
                        if (!da(a.indices) || !a.indices.length) return;
                        let b = {
                            indices: a.indices,
                            value: a.value
                        };
                        a.key && (b.key = a.key.id), a.idx > -1 && (b.refIndex = a.idx), e.push(b)
                    }), g.matches = e), d && (g.score = a.score), g
                })
            }(c, this._docs, {
                includeMatches: e,
                includeScore: f
            })
        }
        _searchStringList(a) {
            let {
                heap: b,
                ignoreFieldNorm: c
            } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, d = this._getSearcher(a), e = this.options.useTokenSearch && "all" === this.options.tokenMatch, {
                records: f
            } = this._myIndex, g = b ? null : [];
            return f.forEach(a => {
                let {
                    v: f,
                    i: h,
                    n: i
                } = a;
                if (!da(f)) return;
                let j = d.searchIn(f);
                if (j.isMatch) {
                    let a = {
                        score: j.score,
                        value: f,
                        norm: i,
                        indices: j.indices
                    };
                    e && (a.matchedMask = j.matchedMask, a.matchedTerms = j.matchedTerms, a.termCount = j.termCount);
                    let d = [a];
                    if (!e || this._coversAllTokens(d)) {
                        let a = {
                            item: f,
                            idx: h,
                            matches: d
                        };
                        b ? (a.score = dE(a.matches, {
                            ignoreFieldNorm: c
                        }), b.shouldInsert(a.score) && b.insert(a)) : g.push(a)
                    }
                }
            }), g
        }
        _searchLogical(a) {
            let b = dD(a, this.options),
                c = (a, b, d) => {
                    if (!("children" in a)) {
                        let c, {
                            keyId: e,
                            searcher: f
                        } = a;
                        return (null === e ? (c = [], this._myIndex.keys.forEach((a, d) => {
                            c.push(...this._findMatches({
                                key: a,
                                value: b[d],
                                searcher: f
                            }))
                        })) : c = this._findMatches({
                            key: this._keyStore.get(e),
                            value: this._myIndex.getValueForItemAtKeyId(b, e),
                            searcher: f
                        }), c && c.length) ? [{
                            idx: d,
                            item: b,
                            matches: c
                        }] : []
                    }
                    let {
                        children: e,
                        operator: f
                    } = a, g = [];
                    for (let a = 0, h = e.length; a < h; a += 1) {
                        let h = c(e[a], b, d);
                        if (h.length) g.push(...h);
                        else if (f === dz) return []
                    }
                    return g
                },
                d = this._myIndex.records,
                e = new Map,
                f = [];
            return d.forEach(a => {
                let {
                    $: d,
                    i: g
                } = a;
                if (da(d)) {
                    let a = c(b, d, g);
                    a.length && (e.has(g) || (e.set(g, {
                        idx: g,
                        item: d,
                        matches: []
                    }), f.push(e.get(g))), a.forEach(a => {
                        let {
                            matches: b
                        } = a;
                        e.get(g).matches.push(...b)
                    }))
                }
            }), f
        }
        _searchObjectList(a) {
            let {
                heap: b,
                ignoreFieldNorm: c
            } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, d = this._getSearcher(a), e = this.options.useTokenSearch && "all" === this.options.tokenMatch, {
                keys: f,
                records: g
            } = this._myIndex, h = b ? null : [];
            return g.forEach(a => {
                let {
                    $: g,
                    i: i
                } = a;
                if (!da(g)) return;
                let j = [],
                    k = !1,
                    l = !1;
                if (f.forEach((a, b) => {
                        let c = this._findMatches({
                            key: a,
                            value: g[b],
                            searcher: d
                        });
                        c.length ? (j.push(...c), c[0].hasInverse && (l = !0)) : k = !0
                    }), (!l || !k) && j.length && (!e || this._coversAllTokens(j))) {
                    let a = {
                        idx: i,
                        item: g,
                        matches: j
                    };
                    b ? (a.score = dE(a.matches, {
                        ignoreFieldNorm: c
                    }), b.shouldInsert(a.score) && b.insert(a)) : h.push(a)
                }
            }), h
        }
        _findMatches(a) {
            let {
                key: b,
                value: c,
                searcher: d
            } = a;
            if (!da(c)) return [];
            let e = [];
            if (c5(c)) c.forEach(a => {
                let {
                    v: c,
                    i: f,
                    n: g
                } = a;
                if (!da(c)) return;
                let h = d.searchIn(c);
                if (h.isMatch) {
                    let a = {
                        score: h.score,
                        key: b,
                        value: c,
                        idx: f,
                        norm: g,
                        indices: h.indices,
                        hasInverse: h.hasInverse
                    };
                    void 0 !== h.termCount && (a.matchedMask = h.matchedMask, a.matchedTerms = h.matchedTerms, a.termCount = h.termCount), e.push(a)
                }
            });
            else {
                let {
                    v: a,
                    n: f
                } = c, g = d.searchIn(a);
                if (g.isMatch) {
                    let c = {
                        score: g.score,
                        key: b,
                        value: a,
                        norm: f,
                        indices: g.indices,
                        hasInverse: g.hasInverse
                    };
                    void 0 !== g.termCount && (c.matchedMask = g.matchedMask, c.matchedTerms = g.matchedTerms, c.termCount = g.termCount), e.push(c)
                }
            }
            return e
        }
        _coversAllTokens(a) {
            let b = a.length ? a[0].termCount : void 0;
            if (void 0 === b) return !0;
            if (b <= 31) {
                let c = 0;
                for (let b = 0; b < a.length; b++) c |= a[b].matchedMask || 0;
                return c === 2 ** b - 1
            }
            let c = new Set;
            for (let b = 0; b < a.length; b++) {
                let d = a[b].matchedTerms;
                if (d)
                    for (let a of d) c.add(a)
            }
            return c.size === b
        }
        constructor(a, b, c) {
            this.options = {
                ...dj,
                ...b
            }, this.options.useExtendedSearch, this.options.useTokenSearch, this._keyStore = new df(this.options.keys), this._docs = a, this._myIndex = null, this._invertedIndex = null, this.setCollection(a, c), this._lastQuery = null, this._lastSearcher = null
        }
    }
    dM.version = "7.4.0", dM.createIndex = dl, dM.parseIndex = function(a) {
        let {
            getFn: b = dj.getFn,
            fieldNormWeight: c = dj.fieldNormWeight
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, {
            keys: d,
            records: e
        } = a, f = new dk({
            getFn: b,
            fieldNormWeight: c
        });
        return f.setKeys(d), f.setIndexRecords(e), f
    }, dM.config = dj, dM.match = function(a, b, c) {
        if (c && c.useTokenSearch) throw Error("Fuse.match does not support useTokenSearch: token search requires corpus-level statistics (df, fieldCount) that a one-off string comparison does not have. Use new Fuse(...).search(...) instead.");
        return dy(a, {
            ...dj,
            ...c
        }).searchIn(b)
    }, dM.parseQuery = dD, dx(class {
        static condition(a, b) {
            return b.useExtendedSearch
        }
        searchIn(a) {
            let b = this.query;
            if (!b) return {
                isMatch: !1,
                score: 1
            };
            let {
                includeMatches: c,
                isCaseSensitive: d,
                ignoreDiacritics: e
            } = this.options;
            a = d ? a : a.toLowerCase(), a = e ? dq(a) : a;
            let f = 0,
                g = [],
                h = 0,
                i = !1;
            for (let d = 0, e = b.length; d < e; d += 1) {
                let e = b[d];
                g.length = 0, f = 0, i = !1;
                for (let b = 0, d = e.length; b < d; b += 1) {
                    let d = e[b],
                        {
                            isMatch: j,
                            indices: k,
                            score: l
                        } = d.search(a);
                    if (j) f += 1, h += l, d.type.startsWith("inverse") && (i = !0), c && (ds.has(d.type) ? g.push(...k) : g.push(k));
                    else {
                        h = 0, f = 0, g.length = 0, i = !1;
                        break
                    }
                }
                if (f) {
                    let a = {
                        isMatch: !0,
                        score: h / f
                    };
                    return i && (a.hasInverse = !0), c && (a.indices = dm(g)), a
                }
            }
            return {
                isMatch: !1,
                score: 1
            }
        }
        constructor(a, {
            isCaseSensitive: b = dj.isCaseSensitive,
            ignoreDiacritics: c = dj.ignoreDiacritics,
            includeMatches: d = dj.includeMatches,
            minMatchCharLength: e = dj.minMatchCharLength,
            ignoreLocation: f = dj.ignoreLocation,
            findAllMatches: g = dj.findAllMatches,
            location: h = dj.location,
            threshold: i = dj.threshold,
            distance: j = dj.distance
        } = {}) {
            this.query = null, this.options = {
                isCaseSensitive: b,
                ignoreDiacritics: c,
                includeMatches: d,
                minMatchCharLength: e,
                findAllMatches: g,
                ignoreLocation: f,
                location: h,
                threshold: i,
                distance: j
            }, a = b ? a : a.toLowerCase(), a = c ? dq(a) : a, this.pattern = a, this.query = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return a.replace(/\\\|/g, "\0").split("|").map(a => {
                    let c = (function(a) {
                            let b = [],
                                c = a.length,
                                d = 0;
                            for (; d < c;) {
                                for (; d < c && " " === a[d];) d++;
                                if (d >= c) break;
                                let e = d;
                                for (; e < c && " " !== a[e] && '"' !== a[e];) e++;
                                if (e < c && '"' === a[e]) {
                                    for (e++; e < c;) {
                                        if ('"' === a[e]) {
                                            let b = e + 1;
                                            if (b >= c || " " === a[b]) {
                                                e++;
                                                break
                                            }
                                            if ("$" === a[b] && (b + 1 >= c || " " === a[b + 1])) {
                                                e += 2;
                                                break
                                            }
                                        }
                                        e++
                                    }
                                    b.push(a.substring(d, e)), d = e
                                } else {
                                    for (; e < c && " " !== a[e];) e++;
                                    b.push(a.substring(d, e)), d = e
                                }
                            }
                            return b
                        })(a.replace(/\u0000/g, "|").trim()).filter(a => a && !!a.trim()),
                        d = [];
                    for (let a = 0, e = c.length; a < e; a += 1) {
                        let e = c[a],
                            f = !1,
                            g = -1;
                        for (; !f && ++g < du;) {
                            let a = dt[g],
                                c = dv(e, a.multiRegex);
                            c && (d.push(a.create(c, b)), f = !0)
                        }
                        if (!f)
                            for (g = -1; ++g < du;) {
                                let a = dt[g],
                                    c = dv(e, a.singleRegex);
                                if (c) {
                                    d.push(a.create(c, b));
                                    break
                                }
                            }
                    }
                    return d
                })
            }(this.pattern, this.options)
        }
    }), dx(class {
        static condition(a, b) {
            return b.useTokenSearch
        }
        searchIn(a) {
            if (!this.termSearchers.length) return {
                isMatch: !1,
                score: 1
            };
            let b = [],
                c = 0,
                d = 0,
                e = 0,
                f = 0,
                g = this.combineAll && !this.useMask ? new Set : null;
            for (let h = 0; h < this.termSearchers.length; h++) {
                let i = this.termSearchers[h].searchIn(a),
                    j = this.idfWeights[h];
                d += j, i.isMatch && (e++, c += j * (1 - i.score), i.indices && b.push(...i.indices), this.combineAll && (this.useMask ? f |= 1 << h : g.add(h)))
            }
            if (0 === e) return {
                isMatch: !1,
                score: 1
            };
            let h = {
                isMatch: !0,
                score: Math.max(.001, d > 0 ? 1 - c / d : 0)
            };
            return this.options.includeMatches && b.length && (h.indices = dm(b)), this.combineAll && (this.useMask ? h.matchedMask = f : h.matchedTerms = g, h.termCount = this.numTerms), h
        }
        constructor(a, b) {
            this.options = b, this.analyzer = dI({
                isCaseSensitive: b.isCaseSensitive,
                ignoreDiacritics: b.ignoreDiacritics,
                tokenize: b.tokenize
            });
            let c = this.analyzer.tokenize(a),
                {
                    df: d,
                    fieldCount: e
                } = b._invertedIndex;
            for (let a of (this.termSearchers = [], this.idfWeights = [], c)) {
                this.termSearchers.push(new dr(a, {
                    location: b.location,
                    threshold: b.threshold,
                    distance: b.distance,
                    includeMatches: b.includeMatches,
                    findAllMatches: b.findAllMatches,
                    minMatchCharLength: b.minMatchCharLength,
                    isCaseSensitive: b.isCaseSensitive,
                    ignoreDiacritics: b.ignoreDiacritics,
                    ignoreLocation: !0
                }));
                let c = d.get(a) || 0,
                    f = Math.log(1 + (e - c + .5) / (c + .5));
                this.idfWeights.push(f)
            }
            this.combineAll = "all" === b.tokenMatch, this.numTerms = this.termSearchers.length, this.useMask = this.numTerms <= 31
        }
    }), dM.use = function() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
        b.forEach(a => dx(a))
    };
    let dN = function() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return b.filter(a => a.length > 0).map((a, b) => 0 === b ? a.replace(/\/+$/, "") : a.replaceAll(/^\/+|\/+$/g, "")).join("/")
        },
        dO = () => "titles" === b.default.env.recommendedSearchType || "scoredTitles" === b.default.env.recommendedSearchType || "m1ReleaseVariant1" === b.default.env.recommendedSearchType || "m1ReleaseVariant2" === b.default.env.recommendedSearchType,
        dP = () => "scoredTitles" === b.default.env.recommendedSearchType || "m1ReleaseVariant1" === b.default.env.recommendedSearchType || "m1ReleaseVariant2" === b.default.env.recommendedSearchType,
        dQ = a => 1 / (12.5 + a),
        dR = a => a.replaceAll(RegExp("[^\\u0041-\\u005A\\u0061-\\u007A\\u00AA\\u00B5\\u00BA\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02C1\\u02C6-\\u02D1\\u02E0-\\u02E4\\u02EC\\u02EE\\u0370-\\u0374\\u0376-\\u0377\\u037A-\\u037D\\u037F\\u0386\\u0388-\\u038A\\u038C\\u038E-\\u03A1\\u03A3-\\u03F5\\u03F7-\\u0481\\u048A-\\u052F\\u0531-\\u0556\\u0559\\u0560-\\u0588\\u05D0-\\u05EA\\u05EF-\\u05F2\\u0620-\\u064A\\u066E-\\u066F\\u0671-\\u06D3\\u06D5\\u06E5-\\u06E6\\u06EE-\\u06EF\\u06FA-\\u06FC\\u06FF\\u0710\\u0712-\\u072F\\u074D-\\u07A5\\u07B1\\u07CA-\\u07EA\\u07F4-\\u07F5\\u07FA\\u0800-\\u0815\\u081A\\u0824\\u0828\\u0840-\\u0858\\u0860-\\u086A\\u0870-\\u0887\\u0889-\\u088F\\u08A0-\\u08C9\\u0904-\\u0939\\u093D\\u0950\\u0958-\\u0961\\u0971-\\u0980\\u0985-\\u098C\\u098F-\\u0990\\u0993-\\u09A8\\u09AA-\\u09B0\\u09B2\\u09B6-\\u09B9\\u09BD\\u09CE\\u09DC-\\u09DD\\u09DF-\\u09E1\\u09F0-\\u09F1\\u09FC\\u0A05-\\u0A0A\\u0A0F-\\u0A10\\u0A13-\\u0A28\\u0A2A-\\u0A30\\u0A32-\\u0A33\\u0A35-\\u0A36\\u0A38-\\u0A39\\u0A59-\\u0A5C\\u0A5E\\u0A72-\\u0A74\\u0A85-\\u0A8D\\u0A8F-\\u0A91\\u0A93-\\u0AA8\\u0AAA-\\u0AB0\\u0AB2-\\u0AB3\\u0AB5-\\u0AB9\\u0ABD\\u0AD0\\u0AE0-\\u0AE1\\u0AF9\\u0B05-\\u0B0C\\u0B0F-\\u0B10\\u0B13-\\u0B28\\u0B2A-\\u0B30\\u0B32-\\u0B33\\u0B35-\\u0B39\\u0B3D\\u0B5C-\\u0B5D\\u0B5F-\\u0B61\\u0B71\\u0B83\\u0B85-\\u0B8A\\u0B8E-\\u0B90\\u0B92-\\u0B95\\u0B99-\\u0B9A\\u0B9C\\u0B9E-\\u0B9F\\u0BA3-\\u0BA4\\u0BA8-\\u0BAA\\u0BAE-\\u0BB9\\u0BD0\\u0C05-\\u0C0C\\u0C0E-\\u0C10\\u0C12-\\u0C28\\u0C2A-\\u0C39\\u0C3D\\u0C58-\\u0C5A\\u0C5C-\\u0C5D\\u0C60-\\u0C61\\u0C80\\u0C85-\\u0C8C\\u0C8E-\\u0C90\\u0C92-\\u0CA8\\u0CAA-\\u0CB3\\u0CB5-\\u0CB9\\u0CBD\\u0CDC-\\u0CDE\\u0CE0-\\u0CE1\\u0CF1-\\u0CF2\\u0D04-\\u0D0C\\u0D0E-\\u0D10\\u0D12-\\u0D3A\\u0D3D\\u0D4E\\u0D54-\\u0D56\\u0D5F-\\u0D61\\u0D7A-\\u0D7F\\u0D85-\\u0D96\\u0D9A-\\u0DB1\\u0DB3-\\u0DBB\\u0DBD\\u0DC0-\\u0DC6\\u0E01-\\u0E30\\u0E32-\\u0E33\\u0E40-\\u0E46\\u0E81-\\u0E82\\u0E84\\u0E86-\\u0E8A\\u0E8C-\\u0EA3\\u0EA5\\u0EA7-\\u0EB0\\u0EB2-\\u0EB3\\u0EBD\\u0EC0-\\u0EC4\\u0EC6\\u0EDC-\\u0EDF\\u0F00\\u0F40-\\u0F47\\u0F49-\\u0F6C\\u0F88-\\u0F8C\\u1000-\\u102A\\u103F\\u1050-\\u1055\\u105A-\\u105D\\u1061\\u1065-\\u1066\\u106E-\\u1070\\u1075-\\u1081\\u108E\\u10A0-\\u10C5\\u10C7\\u10CD\\u10D0-\\u10FA\\u10FC-\\u1248\\u124A-\\u124D\\u1250-\\u1256\\u1258\\u125A-\\u125D\\u1260-\\u1288\\u128A-\\u128D\\u1290-\\u12B0\\u12B2-\\u12B5\\u12B8-\\u12BE\\u12C0\\u12C2-\\u12C5\\u12C8-\\u12D6\\u12D8-\\u1310\\u1312-\\u1315\\u1318-\\u135A\\u1380-\\u138F\\u13A0-\\u13F5\\u13F8-\\u13FD\\u1401-\\u166C\\u166F-\\u167F\\u1681-\\u169A\\u16A0-\\u16EA\\u16F1-\\u16F8\\u1700-\\u1711\\u171F-\\u1731\\u1740-\\u1751\\u1760-\\u176C\\u176E-\\u1770\\u1780-\\u17B3\\u17D7\\u17DC\\u1820-\\u1878\\u1880-\\u1884\\u1887-\\u18A8\\u18AA\\u18B0-\\u18F5\\u1900-\\u191E\\u1950-\\u196D\\u1970-\\u1974\\u1980-\\u19AB\\u19B0-\\u19C9\\u1A00-\\u1A16\\u1A20-\\u1A54\\u1AA7\\u1B05-\\u1B33\\u1B45-\\u1B4C\\u1B83-\\u1BA0\\u1BAE-\\u1BAF\\u1BBA-\\u1BE5\\u1C00-\\u1C23\\u1C4D-\\u1C4F\\u1C5A-\\u1C7D\\u1C80-\\u1C8A\\u1C90-\\u1CBA\\u1CBD-\\u1CBF\\u1CE9-\\u1CEC\\u1CEE-\\u1CF3\\u1CF5-\\u1CF6\\u1CFA\\u1D00-\\u1DBF\\u1E00-\\u1F15\\u1F18-\\u1F1D\\u1F20-\\u1F45\\u1F48-\\u1F4D\\u1F50-\\u1F57\\u1F59\\u1F5B\\u1F5D\\u1F5F-\\u1F7D\\u1F80-\\u1FB4\\u1FB6-\\u1FBC\\u1FBE\\u1FC2-\\u1FC4\\u1FC6-\\u1FCC\\u1FD0-\\u1FD3\\u1FD6-\\u1FDB\\u1FE0-\\u1FEC\\u1FF2-\\u1FF4\\u1FF6-\\u1FFC\\u2071\\u207F\\u2090-\\u209C\\u2102\\u2107\\u210A-\\u2113\\u2115\\u2119-\\u211D\\u2124\\u2126\\u2128\\u212A-\\u212D\\u212F-\\u2139\\u213C-\\u213F\\u2145-\\u2149\\u214E\\u2183-\\u2184\\u2C00-\\u2CE4\\u2CEB-\\u2CEE\\u2CF2-\\u2CF3\\u2D00-\\u2D25\\u2D27\\u2D2D\\u2D30-\\u2D67\\u2D6F\\u2D80-\\u2D96\\u2DA0-\\u2DA6\\u2DA8-\\u2DAE\\u2DB0-\\u2DB6\\u2DB8-\\u2DBE\\u2DC0-\\u2DC6\\u2DC8-\\u2DCE\\u2DD0-\\u2DD6\\u2DD8-\\u2DDE\\u2E2F\\u3005-\\u3006\\u3031-\\u3035\\u303B-\\u303C\\u3041-\\u3096\\u309D-\\u309F\\u30A1-\\u30FA\\u30FC-\\u30FF\\u3105-\\u312F\\u3131-\\u318E\\u31A0-\\u31BF\\u31F0-\\u31FF\\u3400-\\u4DBF\\u4E00-\\uA48C\\uA4D0-\\uA4FD\\uA500-\\uA60C\\uA610-\\uA61F\\uA62A-\\uA62B\\uA640-\\uA66E\\uA67F-\\uA69D\\uA6A0-\\uA6E5\\uA717-\\uA71F\\uA722-\\uA788\\uA78B-\\uA7DC\\uA7F1-\\uA801\\uA803-\\uA805\\uA807-\\uA80A\\uA80C-\\uA822\\uA840-\\uA873\\uA882-\\uA8B3\\uA8F2-\\uA8F7\\uA8FB\\uA8FD-\\uA8FE\\uA90A-\\uA925\\uA930-\\uA946\\uA960-\\uA97C\\uA984-\\uA9B2\\uA9CF\\uA9E0-\\uA9E4\\uA9E6-\\uA9EF\\uA9FA-\\uA9FE\\uAA00-\\uAA28\\uAA40-\\uAA42\\uAA44-\\uAA4B\\uAA60-\\uAA76\\uAA7A\\uAA7E-\\uAAAF\\uAAB1\\uAAB5-\\uAAB6\\uAAB9-\\uAABD\\uAAC0\\uAAC2\\uAADB-\\uAADD\\uAAE0-\\uAAEA\\uAAF2-\\uAAF4\\uAB01-\\uAB06\\uAB09-\\uAB0E\\uAB11-\\uAB16\\uAB20-\\uAB26\\uAB28-\\uAB2E\\uAB30-\\uAB5A\\uAB5C-\\uAB69\\uAB70-\\uABE2\\uAC00-\\uD7A3\\uD7B0-\\uD7C6\\uD7CB-\\uD7FB\\uF900-\\uFA6D\\uFA70-\\uFAD9\\uFB00-\\uFB06\\uFB13-\\uFB17\\uFB1D\\uFB1F-\\uFB28\\uFB2A-\\uFB36\\uFB38-\\uFB3C\\uFB3E\\uFB40-\\uFB41\\uFB43-\\uFB44\\uFB46-\\uFBB1\\uFBD3-\\uFD3D\\uFD50-\\uFD8F\\uFD92-\\uFDC7\\uFDF0-\\uFDFB\\uFE70-\\uFE74\\uFE76-\\uFEFC\\uFF21-\\uFF3A\\uFF41-\\uFF5A\\uFF66-\\uFFBE\\uFFC2-\\uFFC7\\uFFCA-\\uFFCF\\uFFD2-\\uFFD7\\uFFDA-\\uFFDC\\u{10000}-\\u{1000B}\\u{1000D}-\\u{10026}\\u{10028}-\\u{1003A}\\u{1003C}-\\u{1003D}\\u{1003F}-\\u{1004D}\\u{10050}-\\u{1005D}\\u{10080}-\\u{100FA}\\u{10280}-\\u{1029C}\\u{102A0}-\\u{102D0}\\u{10300}-\\u{1031F}\\u{1032D}-\\u{10340}\\u{10342}-\\u{10349}\\u{10350}-\\u{10375}\\u{10380}-\\u{1039D}\\u{103A0}-\\u{103C3}\\u{103C8}-\\u{103CF}\\u{10400}-\\u{1049D}\\u{104B0}-\\u{104D3}\\u{104D8}-\\u{104FB}\\u{10500}-\\u{10527}\\u{10530}-\\u{10563}\\u{10570}-\\u{1057A}\\u{1057C}-\\u{1058A}\\u{1058C}-\\u{10592}\\u{10594}-\\u{10595}\\u{10597}-\\u{105A1}\\u{105A3}-\\u{105B1}\\u{105B3}-\\u{105B9}\\u{105BB}-\\u{105BC}\\u{105C0}-\\u{105F3}\\u{10600}-\\u{10736}\\u{10740}-\\u{10755}\\u{10760}-\\u{10767}\\u{10780}-\\u{10785}\\u{10787}-\\u{107B0}\\u{107B2}-\\u{107BA}\\u{10800}-\\u{10805}\\u{10808}\\u{1080A}-\\u{10835}\\u{10837}-\\u{10838}\\u{1083C}\\u{1083F}-\\u{10855}\\u{10860}-\\u{10876}\\u{10880}-\\u{1089E}\\u{108E0}-\\u{108F2}\\u{108F4}-\\u{108F5}\\u{10900}-\\u{10915}\\u{10920}-\\u{10939}\\u{10940}-\\u{10959}\\u{10980}-\\u{109B7}\\u{109BE}-\\u{109BF}\\u{10A00}\\u{10A10}-\\u{10A13}\\u{10A15}-\\u{10A17}\\u{10A19}-\\u{10A35}\\u{10A60}-\\u{10A7C}\\u{10A80}-\\u{10A9C}\\u{10AC0}-\\u{10AC7}\\u{10AC9}-\\u{10AE4}\\u{10B00}-\\u{10B35}\\u{10B40}-\\u{10B55}\\u{10B60}-\\u{10B72}\\u{10B80}-\\u{10B91}\\u{10C00}-\\u{10C48}\\u{10C80}-\\u{10CB2}\\u{10CC0}-\\u{10CF2}\\u{10D00}-\\u{10D23}\\u{10D4A}-\\u{10D65}\\u{10D6F}-\\u{10D85}\\u{10E80}-\\u{10EA9}\\u{10EB0}-\\u{10EB1}\\u{10EC2}-\\u{10EC7}\\u{10F00}-\\u{10F1C}\\u{10F27}\\u{10F30}-\\u{10F45}\\u{10F70}-\\u{10F81}\\u{10FB0}-\\u{10FC4}\\u{10FE0}-\\u{10FF6}\\u{11003}-\\u{11037}\\u{11071}-\\u{11072}\\u{11075}\\u{11083}-\\u{110AF}\\u{110D0}-\\u{110E8}\\u{11103}-\\u{11126}\\u{11144}\\u{11147}\\u{11150}-\\u{11172}\\u{11176}\\u{11183}-\\u{111B2}\\u{111C1}-\\u{111C4}\\u{111DA}\\u{111DC}\\u{11200}-\\u{11211}\\u{11213}-\\u{1122B}\\u{1123F}-\\u{11240}\\u{11280}-\\u{11286}\\u{11288}\\u{1128A}-\\u{1128D}\\u{1128F}-\\u{1129D}\\u{1129F}-\\u{112A8}\\u{112B0}-\\u{112DE}\\u{11305}-\\u{1130C}\\u{1130F}-\\u{11310}\\u{11313}-\\u{11328}\\u{1132A}-\\u{11330}\\u{11332}-\\u{11333}\\u{11335}-\\u{11339}\\u{1133D}\\u{11350}\\u{1135D}-\\u{11361}\\u{11380}-\\u{11389}\\u{1138B}\\u{1138E}\\u{11390}-\\u{113B5}\\u{113B7}\\u{113D1}\\u{113D3}\\u{11400}-\\u{11434}\\u{11447}-\\u{1144A}\\u{1145F}-\\u{11461}\\u{11480}-\\u{114AF}\\u{114C4}-\\u{114C5}\\u{114C7}\\u{11580}-\\u{115AE}\\u{115D8}-\\u{115DB}\\u{11600}-\\u{1162F}\\u{11644}\\u{11680}-\\u{116AA}\\u{116B8}\\u{11700}-\\u{1171A}\\u{11740}-\\u{11746}\\u{11800}-\\u{1182B}\\u{118A0}-\\u{118DF}\\u{118FF}-\\u{11906}\\u{11909}\\u{1190C}-\\u{11913}\\u{11915}-\\u{11916}\\u{11918}-\\u{1192F}\\u{1193F}\\u{11941}\\u{119A0}-\\u{119A7}\\u{119AA}-\\u{119D0}\\u{119E1}\\u{119E3}\\u{11A00}\\u{11A0B}-\\u{11A32}\\u{11A3A}\\u{11A50}\\u{11A5C}-\\u{11A89}\\u{11A9D}\\u{11AB0}-\\u{11AF8}\\u{11BC0}-\\u{11BE0}\\u{11C00}-\\u{11C08}\\u{11C0A}-\\u{11C2E}\\u{11C40}\\u{11C72}-\\u{11C8F}\\u{11D00}-\\u{11D06}\\u{11D08}-\\u{11D09}\\u{11D0B}-\\u{11D30}\\u{11D46}\\u{11D60}-\\u{11D65}\\u{11D67}-\\u{11D68}\\u{11D6A}-\\u{11D89}\\u{11D98}\\u{11DB0}-\\u{11DDB}\\u{11EE0}-\\u{11EF2}\\u{11F02}\\u{11F04}-\\u{11F10}\\u{11F12}-\\u{11F33}\\u{11FB0}\\u{12000}-\\u{12399}\\u{12480}-\\u{12543}\\u{12F90}-\\u{12FF0}\\u{13000}-\\u{1342F}\\u{13441}-\\u{13446}\\u{13460}-\\u{143FA}\\u{14400}-\\u{14646}\\u{16100}-\\u{1611D}\\u{16800}-\\u{16A38}\\u{16A40}-\\u{16A5E}\\u{16A70}-\\u{16ABE}\\u{16AD0}-\\u{16AED}\\u{16B00}-\\u{16B2F}\\u{16B40}-\\u{16B43}\\u{16B63}-\\u{16B77}\\u{16B7D}-\\u{16B8F}\\u{16D40}-\\u{16D6C}\\u{16E40}-\\u{16E7F}\\u{16EA0}-\\u{16EB8}\\u{16EBB}-\\u{16ED3}\\u{16F00}-\\u{16F4A}\\u{16F50}\\u{16F93}-\\u{16F9F}\\u{16FE0}-\\u{16FE1}\\u{16FE3}\\u{16FF2}-\\u{16FF3}\\u{17000}-\\u{18CD5}\\u{18CFF}-\\u{18D1E}\\u{18D80}-\\u{18DF2}\\u{1AFF0}-\\u{1AFF3}\\u{1AFF5}-\\u{1AFFB}\\u{1AFFD}-\\u{1AFFE}\\u{1B000}-\\u{1B122}\\u{1B132}\\u{1B150}-\\u{1B152}\\u{1B155}\\u{1B164}-\\u{1B167}\\u{1B170}-\\u{1B2FB}\\u{1BC00}-\\u{1BC6A}\\u{1BC70}-\\u{1BC7C}\\u{1BC80}-\\u{1BC88}\\u{1BC90}-\\u{1BC99}\\u{1D400}-\\u{1D454}\\u{1D456}-\\u{1D49C}\\u{1D49E}-\\u{1D49F}\\u{1D4A2}\\u{1D4A5}-\\u{1D4A6}\\u{1D4A9}-\\u{1D4AC}\\u{1D4AE}-\\u{1D4B9}\\u{1D4BB}\\u{1D4BD}-\\u{1D4C3}\\u{1D4C5}-\\u{1D505}\\u{1D507}-\\u{1D50A}\\u{1D50D}-\\u{1D514}\\u{1D516}-\\u{1D51C}\\u{1D51E}-\\u{1D539}\\u{1D53B}-\\u{1D53E}\\u{1D540}-\\u{1D544}\\u{1D546}\\u{1D54A}-\\u{1D550}\\u{1D552}-\\u{1D6A5}\\u{1D6A8}-\\u{1D6C0}\\u{1D6C2}-\\u{1D6DA}\\u{1D6DC}-\\u{1D6FA}\\u{1D6FC}-\\u{1D714}\\u{1D716}-\\u{1D734}\\u{1D736}-\\u{1D74E}\\u{1D750}-\\u{1D76E}\\u{1D770}-\\u{1D788}\\u{1D78A}-\\u{1D7A8}\\u{1D7AA}-\\u{1D7C2}\\u{1D7C4}-\\u{1D7CB}\\u{1DF00}-\\u{1DF1E}\\u{1DF25}-\\u{1DF2A}\\u{1E030}-\\u{1E06D}\\u{1E100}-\\u{1E12C}\\u{1E137}-\\u{1E13D}\\u{1E14E}\\u{1E290}-\\u{1E2AD}\\u{1E2C0}-\\u{1E2EB}\\u{1E4D0}-\\u{1E4EB}\\u{1E5D0}-\\u{1E5ED}\\u{1E5F0}\\u{1E6C0}-\\u{1E6DE}\\u{1E6E0}-\\u{1E6E2}\\u{1E6E4}-\\u{1E6E5}\\u{1E6E7}-\\u{1E6ED}\\u{1E6F0}-\\u{1E6F4}\\u{1E6FE}-\\u{1E6FF}\\u{1E7E0}-\\u{1E7E6}\\u{1E7E8}-\\u{1E7EB}\\u{1E7ED}-\\u{1E7EE}\\u{1E7F0}-\\u{1E7FE}\\u{1E800}-\\u{1E8C4}\\u{1E900}-\\u{1E943}\\u{1E94B}\\u{1EE00}-\\u{1EE03}\\u{1EE05}-\\u{1EE1F}\\u{1EE21}-\\u{1EE22}\\u{1EE24}\\u{1EE27}\\u{1EE29}-\\u{1EE32}\\u{1EE34}-\\u{1EE37}\\u{1EE39}\\u{1EE3B}\\u{1EE42}\\u{1EE47}\\u{1EE49}\\u{1EE4B}\\u{1EE4D}-\\u{1EE4F}\\u{1EE51}-\\u{1EE52}\\u{1EE54}\\u{1EE57}\\u{1EE59}\\u{1EE5B}\\u{1EE5D}\\u{1EE5F}\\u{1EE61}-\\u{1EE62}\\u{1EE64}\\u{1EE67}-\\u{1EE6A}\\u{1EE6C}-\\u{1EE72}\\u{1EE74}-\\u{1EE77}\\u{1EE79}-\\u{1EE7C}\\u{1EE7E}\\u{1EE80}-\\u{1EE89}\\u{1EE8B}-\\u{1EE9B}\\u{1EEA1}-\\u{1EEA3}\\u{1EEA5}-\\u{1EEA9}\\u{1EEAB}-\\u{1EEBB}\\u{20000}-\\u{2A6DF}\\u{2A700}-\\u{2B81D}\\u{2B820}-\\u{2CEAD}\\u{2CEB0}-\\u{2EBE0}\\u{2EBF0}-\\u{2EE5D}\\u{2F800}-\\u{2FA1D}\\u{30000}-\\u{3134A}\\u{31350}-\\u{33479}\\u0030-\\u0039\\u00B2-\\u00B3\\u00B9\\u00BC-\\u00BE\\u0660-\\u0669\\u06F0-\\u06F9\\u07C0-\\u07C9\\u0966-\\u096F\\u09E6-\\u09EF\\u09F4-\\u09F9\\u0A66-\\u0A6F\\u0AE6-\\u0AEF\\u0B66-\\u0B6F\\u0B72-\\u0B77\\u0BE6-\\u0BF2\\u0C66-\\u0C6F\\u0C78-\\u0C7E\\u0CE6-\\u0CEF\\u0D58-\\u0D5E\\u0D66-\\u0D78\\u0DE6-\\u0DEF\\u0E50-\\u0E59\\u0ED0-\\u0ED9\\u0F20-\\u0F33\\u1040-\\u1049\\u1090-\\u1099\\u1369-\\u137C\\u16EE-\\u16F0\\u17E0-\\u17E9\\u17F0-\\u17F9\\u1810-\\u1819\\u1946-\\u194F\\u19D0-\\u19DA\\u1A80-\\u1A89\\u1A90-\\u1A99\\u1B50-\\u1B59\\u1BB0-\\u1BB9\\u1C40-\\u1C49\\u1C50-\\u1C59\\u2070\\u2074-\\u2079\\u2080-\\u2089\\u2150-\\u2182\\u2185-\\u2189\\u2460-\\u249B\\u24EA-\\u24FF\\u2776-\\u2793\\u2CFD\\u3007\\u3021-\\u3029\\u3038-\\u303A\\u3192-\\u3195\\u3220-\\u3229\\u3248-\\u324F\\u3251-\\u325F\\u3280-\\u3289\\u32B1-\\u32BF\\uA620-\\uA629\\uA6E6-\\uA6EF\\uA830-\\uA835\\uA8D0-\\uA8D9\\uA900-\\uA909\\uA9D0-\\uA9D9\\uA9F0-\\uA9F9\\uAA50-\\uAA59\\uABF0-\\uABF9\\uFF10-\\uFF19\\u{10107}-\\u{10133}\\u{10140}-\\u{10178}\\u{1018A}-\\u{1018B}\\u{102E1}-\\u{102FB}\\u{10320}-\\u{10323}\\u{10341}\\u{1034A}\\u{103D1}-\\u{103D5}\\u{104A0}-\\u{104A9}\\u{10858}-\\u{1085F}\\u{10879}-\\u{1087F}\\u{108A7}-\\u{108AF}\\u{108FB}-\\u{108FF}\\u{10916}-\\u{1091B}\\u{109BC}-\\u{109BD}\\u{109C0}-\\u{109CF}\\u{109D2}-\\u{109FF}\\u{10A40}-\\u{10A48}\\u{10A7D}-\\u{10A7E}\\u{10A9D}-\\u{10A9F}\\u{10AEB}-\\u{10AEF}\\u{10B58}-\\u{10B5F}\\u{10B78}-\\u{10B7F}\\u{10BA9}-\\u{10BAF}\\u{10CFA}-\\u{10CFF}\\u{10D30}-\\u{10D39}\\u{10D40}-\\u{10D49}\\u{10E60}-\\u{10E7E}\\u{10F1D}-\\u{10F26}\\u{10F51}-\\u{10F54}\\u{10FC5}-\\u{10FCB}\\u{11052}-\\u{1106F}\\u{110F0}-\\u{110F9}\\u{11136}-\\u{1113F}\\u{111D0}-\\u{111D9}\\u{111E1}-\\u{111F4}\\u{112F0}-\\u{112F9}\\u{11450}-\\u{11459}\\u{114D0}-\\u{114D9}\\u{11650}-\\u{11659}\\u{116C0}-\\u{116C9}\\u{116D0}-\\u{116E3}\\u{11730}-\\u{1173B}\\u{118E0}-\\u{118F2}\\u{11950}-\\u{11959}\\u{11BF0}-\\u{11BF9}\\u{11C50}-\\u{11C6C}\\u{11D50}-\\u{11D59}\\u{11DA0}-\\u{11DA9}\\u{11DE0}-\\u{11DE9}\\u{11F50}-\\u{11F59}\\u{11FC0}-\\u{11FD4}\\u{12400}-\\u{1246E}\\u{16130}-\\u{16139}\\u{16A60}-\\u{16A69}\\u{16AC0}-\\u{16AC9}\\u{16B50}-\\u{16B59}\\u{16B5B}-\\u{16B61}\\u{16D70}-\\u{16D79}\\u{16E80}-\\u{16E96}\\u{16FF4}-\\u{16FF6}\\u{1CCF0}-\\u{1CCF9}\\u{1D2C0}-\\u{1D2D3}\\u{1D2E0}-\\u{1D2F3}\\u{1D360}-\\u{1D378}\\u{1D7CE}-\\u{1D7FF}\\u{1E140}-\\u{1E149}\\u{1E2F0}-\\u{1E2F9}\\u{1E4F0}-\\u{1E4F9}\\u{1E5F1}-\\u{1E5FA}\\u{1E8C7}-\\u{1E8CF}\\u{1E950}-\\u{1E959}\\u{1EC71}-\\u{1ECAB}\\u{1ECAD}-\\u{1ECAF}\\u{1ECB1}-\\u{1ECB4}\\u{1ED01}-\\u{1ED2D}\\u{1ED2F}-\\u{1ED3D}\\u{1F100}-\\u{1F10C}\\u{1FBF0}-\\u{1FBF9}]", "gu"), " ").replaceAll(/\s+/g, " ").toLowerCase(),
        dS = a => "rrf" in a ? a.rrf : 0,
        dT = a => "object" == typeof a && null != a && "value" in a && "string" == typeof a.value && (void 0 === a.rrf || "number" == typeof a.rrf),
        dU = a => "rrf" in a,
        dV = a => new dM(a, {
            includeScore: !0,
            includeMatches: !0,
            threshold: .2,
            distance: 50,
            keys: ["searchValue"]
        });
    class dW {
        async prefixSearchRecommendations(a) {
            let {
                query: b,
                exclusions: c = [],
                limit: d = 10
            } = a;
            if (!dO()) return [];
            let e = new Set([dR(b).trim(), ...c.map(a => dR(a).trim())]),
                f = dR(b).trim();
            if (!f) return [];
            let g = await this.datasetCommonSearches,
                h = [];
            for (let a = 0; a < g.length && h.length < d; a += 1) {
                let {
                    searchValue: b,
                    value: c,
                    isPromoted: d
                } = g[a];
                b.startsWith(f) && (d || !e.has(b)) && h.push(c)
            }
            return h
        }
        async fuzzySearchRecommendations(a) {
            let {
                query: c,
                exclusions: d = []
            } = a;
            if (!dO()) return [];
            let e = [];
            switch (b.default.env.recommendedSearchType) {
                case "scoredTitles":
                case "titles":
                    e = [...d.map(a => dR(a).trim()), dR(c).trim()];
                    break;
                case "m1ReleaseVariant2":
                    e = [dR(c).trim()];
                    break;
                case void 0:
                    return [];
                default:
                    return console.error("recommendedSearchClient: Unknown recommendedSearchType", b.default.env.recommendedSearchType), []
            }
            let f = new Set(e),
                g = dR(c).replace(/^\s+/, "").replace(/\s\s+$/, " ");
            if (!g) return dP() ? (await this.dataset).filter(a => !f.has(a.searchValue)).map(a => a.value) : [];
            let h = (await this.fuse).search(g).filter(a => !f.has(a.item.searchValue));
            if (!h.length) return [];
            if (!dP()) return h.map(a => a.item.value);
            let i = h[0];
            if (!dU(i.item)) return [];
            let j = [{
                ...i.item,
                score: i.score,
                rank: 1,
                rrf: i.item.rrf + dQ(1)
            }];
            for (let a = 1; a < h.length; a += 1) {
                let {
                    score: b,
                    item: c
                } = h[a], {
                    score: d,
                    rank: e
                } = j[a - 1], f = b === d ? e : e + 1;
                dU(c) && j.push({
                    ...c,
                    score: b,
                    rank: f,
                    rrf: c.rrf + dQ(f)
                })
            }
            return j.sort((a, b) => b.rrf - a.rrf), [...new Set(j.map(a => a.value))]
        }
        static async getDataset(a) {
            let c;
            if ("titles" === b.default.env.recommendedSearchType) c = dN("https://assets.create.roblox.com/8dc8ab9396ecbc7bd4fdfe77fe353093fff3d271", "data", "searchRecommendations", "titles", "".concat(a.toLocaleLowerCase(), ".json"));
            else {
                if (!dP()) return [];
                c = dN("https://assets.create.roblox.com/8dc8ab9396ecbc7bd4fdfe77fe353093fff3d271", "data", "searchRecommendations", "scoredTitles", "".concat(a.toLocaleLowerCase(), ".json"))
            }
            let d = await fetch(c),
                e = await d.json();
            return Array.isArray(e) ? e.filter(dT) : []
        }
        async getSearchRecommendations(a) {
            return "m1ReleaseVariant1" === b.default.env.recommendedSearchType ? this.prefixSearchRecommendations(a) : this.fuzzySearchRecommendations(a)
        }
        constructor(a) {
            (0, c._)(this, "dataset", void 0), (0, c._)(this, "datasetCommonSearches", void 0), (0, c._)(this, "fuse", void 0);
            let b = [dW.getDataset(d.v.English)];
            a !== d.v.English && b.push(dW.getDataset(a)), this.dataset = Promise.all(b).then(a => a.flat().sort((a, b) => dS(b) - dS(a)).map(a => ({
                ...a,
                searchValue: dR(a.value).trim()
            }))), this.datasetCommonSearches = this.dataset.then(a => [{
                searchValue: "pls donate",
                value: "Game Passes",
                isPromoted: !0
            }, {
                searchValue: "please donate",
                value: "Game Passes",
                isPromoted: !0
            }, {
                searchValue: "plz donate",
                value: "Game Passes",
                isPromoted: !0
            }, {
                searchValue: "t shirt",
                value: "Classic Clothing",
                isPromoted: !0
            }, {
                searchValue: "shirt",
                value: "Classic Clothing",
                isPromoted: !0
            }, ...a]), this.fuse = this.dataset.then(dV)
        }
    }
    let dX = RegExp("^[a-z]{2}-[a-z]{2}$");

    function dY(a) {
        return a.startsWith("//") || /https?:\/\//.test(a) || a.includes("roblox://")
    }
    let dZ = (0, e.createContext)({
        displayFilter: "",
        subFilter: cb.All,
        isDocSiteContext: !1,
        setDisplayFilter: () => {},
        setSubFilter: () => {},
        clearFilters: () => {},
        presetFilters: () => {},
        shouldShowSubcategoryChips: !1,
        shouldShowFilterChips: !0,
        isFilterDefault: !0,
        maxResultsPerCategory: 4
    });
    dZ.displayName = "SearchFilterContext";
    let d$ = a => {
            let {
                children: b
            } = a, c = window.location.pathname.startsWith("/docs"), d = c ? cc : "", [f, g] = (0, e.useState)(d), [h, i] = (0, e.useState)(cb.All), [j, k] = (0, e.useState)(c), l = (0, e.useCallback)(a => {
                g(a), k(!0), i(cb.All)
            }, []), m = (0, e.useCallback)(a => {
                i(a)
            }, []), n = (0, e.useCallback)(() => {
                g(d), k(!1), i(cb.All)
            }, [d]), o = (0, e.useCallback)(() => {
                g(d), k(c), i(cb.All)
            }, [d, c]), p = !j, q = c && f === cc, r = (0, e.useMemo)(() => !!p || "Hub" !== f && f === cc && !!c, [p, f, c]), s = (0, e.useMemo)(() => p ? 4 : f === cc && c ? 3 : void 0, [p, f, c]), t = (0, e.useMemo)(() => ({
                displayFilter: f,
                subFilter: h,
                isDocSiteContext: c,
                setDisplayFilter: l,
                setSubFilter: m,
                clearFilters: n,
                presetFilters: o,
                shouldShowSubcategoryChips: q,
                shouldShowFilterChips: r,
                isFilterDefault: p,
                maxResultsPerCategory: s
            }), [f, h, c, l, m, n, o, q, r, p, s]);
            return e.default.createElement(dZ.Provider, {
                value: t
            }, b)
        },
        d_ = a => {
            let {
                key: b
            } = a;
            return "Enter" === b || " " === b || "Spacebar" === b
        };
    var d0 = ((bW = {}).List = "data-list-container", bW.Chips = "data-filter-chips-container", bW),
        d1 = ((bX = {}).ListItem = "list-item", bX.Chip = "chip", bX);
    let d2 = "search-input",
        d3 = {
            searchInput: "#".concat(d2),
            listItems: '[data-list-container] [data-search-navigation-element="list-item"]',
            chips: '[data-filter-chips-container] [data-search-navigation-element="chip"]',
            allFocusable: '[data-list-container] [data-search-navigation-element="list-item"], [data-filter-chips-container] [data-search-navigation-element="chip"]'
        },
        d4 = () => Array.from(document.querySelectorAll(d3.listItems)),
        d5 = a => {
            let b = (0, e.useCallback)(b => {
                let c, d = a.current;
                if (!d) return;
                let e = Array.from(document.querySelectorAll(d3.allFocusable)),
                    f = e.findIndex(a => a === d || d.contains(a));
                if (-1 !== f) {
                    var g;
                    if ("up" === b) {
                        if (d.closest("[data-list-container]") && 0 === d4().findIndex(a => a === d || d.contains(a))) {
                            let a = document.querySelector(d3.searchInput);
                            if (a) return void a.focus()
                        }
                        c = f > 0 ? f - 1 : e.length - 1
                    } else {
                        if (d.closest("[data-list-container]")) {
                            let a = d4();
                            if (a.findIndex(a => a === d || d.contains(a)) === a.length - 1) {
                                let a = e.findIndex(a => a === d || d.contains(a)),
                                    b = e.slice(a + 1).find(a => a.closest("[data-filter-chips-container]"));
                                if (b) return void b.focus();
                                let c = document.querySelector(d3.searchInput);
                                if (c) return void c.focus()
                            }
                        }
                        if (d.closest("[data-filter-chips-container]")) {
                            let a = Array.from(document.querySelectorAll(d3.chips));
                            if (a.findIndex(a => a === d || d.contains(a)) === a.length - 1) {
                                let a = document.querySelector(d3.searchInput);
                                if (a) return void a.focus()
                            }
                        }
                        c = f < e.length - 1 ? f + 1 : 0
                    }
                    null == (g = e[c]) || g.focus()
                }
            }, [a]);
            return {
                onKeyDownSearch: (0, e.useCallback)(a => {
                    "ArrowUp" === a.key ? (a.preventDefault(), b("up")) : "ArrowDown" === a.key && (a.preventDefault(), b("down"))
                }, [b])
            }
        },
        d6 = [{
            categoryType: al,
            categoryPath: null
        }, {
            categoryType: al,
            categoryPath: "3d"
        }, {
            categoryType: "Audio",
            categoryPath: null
        }, {
            categoryType: "Plugin",
            categoryPath: null
        }, {
            categoryType: al,
            categoryPath: "gameplay"
        }, {
            categoryType: "Decal",
            categoryPath: "2d"
        }, {
            categoryType: al,
            categoryPath: "visual-effect"
        }],
        d7 = "PublicFrontendAVIU",
        d8 = /^[1-9]\d*$/,
        d9 = cb.All,
        ea = [{
            value: "Hub",
            translationKey: "Label.Hub",
            fallbackLabel: "Hub"
        }, {
            value: cc,
            translationKey: "Label.Learn",
            fallbackLabel: "Learn"
        }, {
            value: cd,
            translationKey: "Label.Store",
            fallbackLabel: "Store"
        }],
        eb = [{
            value: cb.LuaAPI,
            translationKey: "Label.EngineAPI",
            fallbackLabel: "Engine API"
        }, {
            value: cb.CloudAPI,
            translationKey: "Label.CloudAPI",
            fallbackLabel: "Cloud API"
        }, {
            value: cb.Article,
            translationKey: "Label.Articles",
            fallbackLabel: "Articles"
        }, {
            value: cb.Video,
            translationKey: "Label.Videos",
            fallbackLabel: "Videos"
        }, {
            value: cb.DevForum,
            translationKey: "Label.DevForum",
            fallbackLabel: "Forum"
        }],
        ec = [{
            value: cb.CreatorHub,
            translationKey: "Label.Pages",
            fallbackLabel: "Pages"
        }, ...eb],
        ed = (a, b) => ea.some(a => a.value === b) ? a.filter(a => ce(a.documentationContentType) === b) : a.filter(a => a.documentationContentType === b),
        ee = a => a.isTrusted && a.detail > 0,
        ef = a => {
            let {
                eventLogger: b,
                category: c,
                interaction: d,
                isRecommended: e,
                isSemantic: f,
                isQueryUnderstandApplied: g,
                locale: h,
                query: i,
                currentProduct: j,
                searchResults: k,
                searchSessionId: l
            } = a;
            b.logClickEvent({
                eventName: co.Performed,
                parameters: {
                    interaction: d,
                    isRecommended: e.toString(),
                    isSemantic: f.toString(),
                    ...void 0 !== g ? {
                        isQueryUnderstandApplied: g.toString()
                    } : {},
                    locale: h,
                    numCategories: new Set(k.map(a => a.documentationContentType)).size.toString(),
                    numResults: k.length.toString(),
                    query: i,
                    refPageUrl: window.location.pathname,
                    resultCategories: Array.from(new Set(k.map(a => a.documentationContentType))).join("|"),
                    resultTitles: k.map(a => a.title).join("|"),
                    resultUrls: k.map(a => a.url).join("|"),
                    ...k.some(a => a.storeSearchCategory) ? {
                        storeSearchCategories: Array.from(new Set(k.map(a => a.storeSearchCategory).filter(Boolean))).join("|")
                    } : {},
                    currentProduct: j,
                    searchSessionId: l,
                    source: cp.Search,
                    topicFilters: "",
                    typeFilter: c
                }
            })
        },
        eg = function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return a.metaKey ? b ? cq.KeyboardEnterWithCmd : cq.ClickWithCmd : a.ctrlKey ? b ? cq.KeyboardEnterWithCtrl : cq.ClickWithCtrl : b ? cq.KeyboardEnter : a.shiftKey ? cq.ClickWithShift : cq.Click
        },
        eh = a => b => {
            1 === b.button && a(cq.ClickMiddle)
        },
        ei = a => a === cq.ClickWithCtrl || a === cq.ClickWithCmd || a === cq.ClickWithShift || a === cq.ClickMiddle || a === cq.KeyboardEnterWithCtrl || a === cq.KeyboardEnterWithCmd,
        ej = a => {
            let {
                eventLogger: b,
                category: c,
                interaction: d,
                isRecommended: e,
                locale: f,
                query: g,
                currentProduct: h,
                searchResults: i,
                searchSessionId: j
            } = a, k = ed(i, c), l = Array.from(new Set(k.map(a => a.documentationContentType))), m = ea.findIndex(a => a.value === c), n = eb.findIndex(a => a.value === c);
            b.logClickEvent({
                eventName: co.CategoryClicked,
                parameters: {
                    interaction: d,
                    isRecommended: e.toString(),
                    locale: f,
                    numCategories: l.length.toString(),
                    numResults: k.length.toString(),
                    query: g,
                    positionIndex: (-1 !== m ? m : n).toString(),
                    refPageUrl: window.location.pathname,
                    resultCategories: l.join("|"),
                    currentProduct: h,
                    searchSessionId: j,
                    typeFilter: c
                }
            })
        },
        ek = a => {
            let {
                eventLogger: b,
                category: c,
                interaction: d,
                isRecommended: e,
                locale: f,
                query: g,
                currentProduct: h,
                searchResults: i,
                searchSessionId: j
            } = a, k = ed(i, c).length;
            b.logClickEvent({
                eventName: co.CategoryCleared,
                parameters: {
                    interaction: d,
                    isRecommended: e.toString(),
                    locale: f,
                    numResults: k.toString(),
                    query: g,
                    refPageUrl: window.location.pathname,
                    currentProduct: h,
                    searchSessionId: j,
                    typeFilter: c
                }
            })
        };
    var el = ((bY = {}).Markdown = "markdown", bY.CloudAPI = "cloudapi", bY.CloudAPI2 = "cloudapi2", bY.CloudLegacy = "cloudlegacy", bY.CloudFeature = "cloudfeature", bY.CloudDomain = "clouddomain", bY.EngineAPI = "engineapi", bY.ReleaseNote = "releasenote", bY.EngineAPIMember = "engineapimember", bY.Custom = "custom", bY.Assistant = "assistant", bY.Videos = "videos", bY.Forum = "forum", bY);
    let em = {
            markdown: "Label.Article",
            cloudapi: "Label.CloudAPI",
            cloudapi2: "Label.CloudAPI",
            cloudlegacy: "Label.CloudAPI",
            cloudfeature: "Label.CloudAPI",
            clouddomain: "Label.CloudAPI",
            engineapi: "Label.EngineReference",
            releasenote: "Heading.ReleaseNotes",
            engineapimember: "Label.EngineReference",
            custom: "Label.Article",
            assistant: "Button.Assistant",
            videos: "Label.Videos",
            forum: "Label.DevForum"
        },
        en = /\/dashboard\/creations\/experiences\/(\d+)/,
        eo = " ▪ ",
        ep = {
            Icon: () => null
        },
        eq = (a, b) => a.label ? "string" == typeof a.label ? a.label : "object" == typeof a.label && "translationKey" in a.label ? b(a.label.translationKey, a.label.translationKeyParams) : "" : "",
        er = (a, b) => {
            var c;
            return b(a.type && null != (c = em[a.type]) ? c : "Label.Article")
        },
        es = (a, b, c) => b ? c("Label.GoToPage", {
            type: er(a, c),
            label: b,
            title: a.title
        }) : c("Label.GoToPageNoLabel", {
            type: er(a, c),
            title: a.title
        }),
        et = {
            "3d": {
                key: "3DAssets",
                fallback: "3D Assets"
            },
            gameplay: {
                key: "Gameplay",
                fallback: "Gameplay"
            },
            "2d": {
                key: "2DAssets",
                fallback: "2D Assets"
            },
            "visual-effect": {
                key: "VisualEffects",
                fallback: "Visual Effects"
            }
        };

    function eu(a, b, c, d) {
        let e = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
        return a.map(a => {
            var f;
            let g = ((a, b) => {
                    let {
                        url: c,
                        revisionId: d
                    } = a;
                    return b && null != d ? "".concat(c, "?version=").concat(d) : c
                })(a, e),
                h = d("Label.".concat(a.categoryType)) || a.categoryType,
                i = a.categoryPath ? et[a.categoryPath] : null,
                j = i ? d("Label.StoreCategoryPath.".concat(i.key)) || i.fallback : null,
                k = [function(a, b, c) {
                    if (a.isFree) return c("Label.Free") || "FREE";
                    if (!a.price) return null;
                    let {
                        currencyCode: d,
                        amount: e
                    } = a.price;
                    if ("Robux" === d) return c("Label.PriceInRobux", {
                        price: String(e)
                    }) || "".concat(e, " Robux");
                    try {
                        return new Intl.NumberFormat(b, {
                            style: "currency",
                            currency: d
                        }).format(e)
                    } catch (a) {
                        return "".concat(e, " ").concat(d)
                    }
                }(a, c, d), h, j, a.creatorName].filter(a => !!a).join(eo),
                l = {
                    title: a.name,
                    description: a.description,
                    url: g,
                    documentationContentType: "Store",
                    documentationSubType: null,
                    documentationThirdType: null,
                    category: h,
                    categoryTranslationLabels: [],
                    deprecated: !1,
                    searchSessionId: b,
                    creatorName: a.creatorName,
                    storeSearchCategory: a.categoryType
                };
            return {
                ...l,
                id: g,
                path: g,
                type: el.Markdown,
                documentationContentType: "Store",
                translatedCategoryDisplayText: k,
                resultRef: l,
                storeThumbnailAssetId: null != (f = a.thumbnailAssetId) ? f : a.id,
                storeCategoryIndex: a.categoryIndex
            }
        })
    }
    let ev = (0, h.f)()(() => ({
            container: {
                display: "inline-flex",
                alignItems: "center",
                gap: 4,
                height: 20
            },
            key: {
                "&&": {
                    height: 20,
                    padding: "0 4px",
                    pointerEvents: "none"
                }
            }
        })),
        ew = a => {
            let {
                keys: b
            } = a, {
                classes: c
            } = ev();
            return 0 === b.length ? null : e.default.createElement("span", {
                className: c.container
            }, b.map(a => e.default.createElement(aN.f, {
                key: a,
                variant: "Standard",
                size: "XSmall",
                className: "text-caption-small ".concat(c.key),
                tabIndex: -1,
                "aria-hidden": !0
            }, a)))
        },
        ex = (0, e.createContext)({
            urlLocale: d.v.English,
            targetLocale: d.v.English,
            creatorHubLocale: d.v.English,
            subPath: "",
            isLocalePrefixed: !0
        });
    ex.displayName = "CurrentLocale";
    let ey = async () => [], ez = (0, e.createContext)({
        isEnabled: !1,
        setRecommendationQuery: () => {
            throw Error("setRecommendationQuery not implemented")
        },
        setExclusions: () => {
            throw Error("setDoNotRecommendArray not implemented")
        },
        recommendations: []
    });
    ez.displayName = "RecommendedSearch";
    let eA = a => {
            let {
                children: b
            } = a, {
                targetLocale: c
            } = (0, e.useContext)(ex), d = dO(), [f, g] = (0, e.useState)(""), [h, i] = (0, e.useState)([]), [j, k] = (0, e.useState)([]), l = (0, e.useMemo)(() => {
                if (!d) return ey;
                let a = new dW(c);
                return a.getSearchRecommendations.bind(a)
            }, [d, c]);
            return (0, e.useEffect)(() => {
                d ? l({
                    query: f,
                    exclusions: f.trim().length ? h : []
                }).then(k) : k([])
            }, [f, h, l, d]), e.default.createElement(ez.Provider, {
                value: {
                    isEnabled: d,
                    setRecommendationQuery: g,
                    setExclusions: i,
                    recommendations: j
                }
            }, b)
        },
        eB = a => {
            let {
                impressionRef: b,
                locale: c,
                maxRecommendations: d = 1,
                renderRecommendations: f,
                searchQuery: g,
                searchSessionId: h
            } = a, {
                currentProduct: i,
                eventLogger: j
            } = cZ(), {
                recommendations: k,
                isEnabled: l,
                setRecommendationQuery: m
            } = (0, e.useContext)(ez);
            return (0, e.useEffect)(() => {
                l && h && b.current !== h && (b.current = h, (a => {
                    let {
                        eventLogger: b,
                        locale: c,
                        query: d,
                        recommendation: e,
                        currentProduct: f,
                        searchSessionId: g
                    } = a;
                    b.logImpressionEvent({
                        eventName: co.RecommendationImpression,
                        parameters: {
                            locale: c,
                            query: d,
                            recommendation: e,
                            refPageUrl: window.location.pathname,
                            currentProduct: f,
                            searchSessionId: g
                        }
                    })
                })({
                    eventLogger: j,
                    locale: c,
                    query: g,
                    recommendation: k[0],
                    currentProduct: i,
                    searchSessionId: h
                }))
            }, [j, h, l, b, c, g, i, k]), (0, e.useEffect)(() => {
                l && m(g)
            }, [l, g, m]), l && k.length ? f({
                recommendations: k.slice(0, d)
            }) : null
        },
        eC = new Set(["/assistant", "/release-notes"]),
        eD = ["/"].concat([d.v.English, d.v.Spanish, d.v.French, d.v.German, d.v.Italian, d.v.BrazilPortuguese, d.v.Korean, d.v.SimplifiedChinese, d.v.TraditionalChinese, d.v.Japanese].map(a => {
            var b;
            return "/".concat(null != (b = null == a ? void 0 : a.toLowerCase()) ? b : "")
        })),
        eE = function(a) {
            let {
                ref: c,
                isDocSiteUrl: d,
                skipLocalePrefix: f,
                href: g,
                ...h
            } = a, {
                isLocalePrefixed: j,
                urlLocale: k
            } = (0, e.useContext)(ex);
            if (!d) return e.default.createElement(i.f, {
                ref: c,
                href: g,
                ...h
            });
            if (!g) return b.default.env.isExport ? null : (c2("href is required for DynamicallyRouted components. Got '".concat(g, "'")), e.default.createElement(i.f, {
                ref: c,
                ...h
            }));
            if (g.startsWith("#") || dY(g)) return e.default.createElement(i.f, {
                ref: c,
                ...a
            });
            let l = ((a, b, c) => {
                var d, e;
                if (a.startsWith("#") || dY(a)) throw Error("getNextUrlObject should only handle paths between in-app pages. Got path ".concat(a));
                if (d = a.startsWith("/") ? a : "/".concat(a), eD.includes(d.endsWith("/") && d.length > 1 ? d.slice(0, d.length - 1) : d)) return b ? {
                    pathname: "/[locale]",
                    query: {
                        locale: c.toLowerCase()
                    }
                } : {
                    pathname: "/"
                };
                let [f, g = ""] = a.split("#"), h = f.split("/").filter(Boolean);
                return eC.has(f) ? {
                    pathname: f
                } : (b && (e = h[0], !dX.test(e)) && h.unshift(c.toLowerCase()), {
                    pathname: "/[[...slugs]]",
                    query: {
                        slugs: h
                    },
                    ...g ? {
                        hash: g
                    } : {}
                })
            })(g, !f && j, k);
            return window.location.pathname.startsWith("/docs") || (l instanceof Object ? l.pathname = "/docs".concat(l.pathname) : l = "/docs".concat(l)), e.default.createElement(aR.default, {
                ref: c,
                href: l,
                passHref: !0,
                legacyBehavior: !0
            }, e.default.createElement(i.f, h))
        },
        eF = (0, h.f)()(() => ({
            date: {
                textTransform: "uppercase",
                height: 17,
                marginBottom: 0,
                marginTop: 4,
                display: "-webkit-box",
                WebkitBoxOrient: "vertical",
                WebkitLineClamp: 2
            }
        })),
        eG = a => {
            var b;
            let {
                utcTime: c,
                locale: f,
                fallbackText: g
            } = a, h, {
                classes: {
                    date: i
                }
            } = eF();
            return c ? e.default.createElement(j.f, {
                classes: {
                    root: i
                },
                component: "div",
                variant: "body2",
                color: "secondary"
            }, (b = null != f ? f : d.v.English, h = "string" == typeof c ? new Date(c) : c, (0, aS.N)(b).getCustomDateTime(h, {
                dateStyle: "medium",
                timeZone: Intl.DateTimeFormat().resolvedOptions().timeZone
            }))) : null != g ? g : null
        },
        eH = () => e.default.createElement("svg", {
            width: "20",
            height: "20",
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("path", {
            d: "M10.9316 9.90169C11.205 10.6812 11.8182 11.2943 12.5977 11.5677L15.2568 12.4993L12.5977 13.432C11.8181 13.7053 11.205 14.3184 10.9316 15.098L9.99902 17.7562L9.06738 15.098C8.79399 14.3185 8.18088 13.7053 7.40137 13.432L4.74219 12.4993L7.40137 11.5677C8.18094 11.2943 8.79402 10.6813 9.06738 9.90169L9.99902 7.24348L10.9316 9.90169Z",
            stroke: "currentColor",
            strokeWidth: "1.49996"
        }), e.default.createElement("path", {
            d: "M3.54056 4.4632C3.55901 4.41059 3.60867 4.37538 3.66442 4.37538H3.83543C3.89117 4.37538 3.94084 4.41059 3.95928 4.4632L4.40587 5.73681C4.48505 5.96262 4.66261 6.14018 4.88842 6.21935L6.16203 6.66595C6.21463 6.68439 6.24985 6.73405 6.24985 6.7898V6.96081C6.24985 7.01656 6.21463 7.06622 6.16203 7.08466L4.88842 7.53126C4.66261 7.61043 4.48505 7.78799 4.40587 8.0138L3.95928 9.28741C3.94084 9.34002 3.89117 9.37523 3.83543 9.37523H3.66442C3.60867 9.37523 3.55901 9.34002 3.54056 9.28741L3.09397 8.0138C3.01479 7.78799 2.83724 7.61043 2.61143 7.53126L1.33782 7.08466C1.28521 7.06622 1.25 7.01656 1.25 6.96081V6.7898C1.25 6.73405 1.28521 6.68439 1.33782 6.66595L2.61143 6.21935C2.83724 6.14018 3.01479 5.96262 3.09397 5.73681L3.54056 4.4632Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            d: "M15.3709 1.33827C15.3894 1.28566 15.439 1.25045 15.4948 1.25045H15.7551C15.8108 1.25045 15.8605 1.28566 15.8789 1.33827L16.4762 3.04155C16.5553 3.26736 16.7329 3.44492 16.9587 3.5241L18.662 4.12135C18.7146 4.1398 18.7498 4.18946 18.7498 4.24521V4.5055C18.7498 4.56125 18.7146 4.61091 18.662 4.62936L16.9587 5.22661C16.7329 5.30579 16.5553 5.48335 16.4762 5.70916L15.8789 7.41244C15.8605 7.46505 15.8108 7.50026 15.7551 7.50026H15.4948C15.439 7.50026 15.3894 7.46505 15.3709 7.41244L14.7736 5.70916C14.6945 5.48335 14.5169 5.30579 14.2911 5.22661L12.5878 4.62936C12.5352 4.61091 12.5 4.56125 12.5 4.5055V4.24521C12.5 4.18946 12.5352 4.1398 12.5878 4.12135L14.2911 3.5241C14.5169 3.44492 14.6945 3.26736 14.7736 3.04155L15.3709 1.33827Z",
            fill: "currentColor"
        })),
        eI = () => e.default.createElement("svg", {
            width: "20",
            height: "20",
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("mask", {
            id: "mask0_2251_10604",
            style: {
                maskType: "alpha"
            },
            maskUnits: "userSpaceOnUse",
            x: "1",
            y: "1",
            width: "18",
            height: "18"
        }, e.default.createElement("path", {
            d: "M10.7766 6.89366C10.4417 6.80994 10.1024 7.01354 10.0187 7.34841L8.76866 12.3484C8.68494 12.6833 8.88854 13.0226 9.22342 13.1063C9.55829 13.1901 9.89762 12.9865 9.98134 12.6516L11.2313 7.65158C11.3151 7.31671 11.1115 6.97737 10.7766 6.89366Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            d: "M7.94194 7.94193C8.18602 7.69785 8.18602 7.30213 7.94194 7.05805C7.69786 6.81397 7.30214 6.81397 7.05806 7.05805L4.55806 9.55805C4.31398 9.80213 4.31398 10.1979 4.55806 10.4419L7.05806 12.9419C7.30214 13.186 7.69786 13.186 7.94194 12.9419C8.18602 12.6979 8.18602 12.3021 7.94194 12.058L5.88388 9.99999L7.94194 7.94193Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            d: "M12.0581 7.94193C11.814 7.69785 11.814 7.30213 12.0581 7.05805C12.3021 6.81397 12.6979 6.81397 12.9419 7.05805L15.4419 9.55805C15.686 9.80213 15.686 10.1979 15.4419 10.4419L12.9419 12.9419C12.6979 13.186 12.3021 13.186 12.0581 12.9419C11.814 12.6979 11.814 12.3021 12.0581 12.058L14.1161 9.99999L12.0581 7.94193Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M1.875 3.125C1.875 2.43464 2.43464 1.875 3.125 1.875H16.875C17.5654 1.875 18.125 2.43464 18.125 3.125V16.875C18.125 17.5654 17.5654 18.125 16.875 18.125H3.125C2.43464 18.125 1.875 17.5654 1.875 16.875V3.125ZM3.125 3.125H16.875V16.875H3.125L3.125 3.125Z",
            fill: "currentColor"
        })), e.default.createElement("g", {
            mask: "url(#mask0_2251_10604)"
        }, e.default.createElement("rect", {
            width: "20",
            height: "20",
            fill: "currentColor"
        }))),
        eJ = () => e.default.createElement("svg", {
            width: "20",
            height: "20",
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("path", {
            d: "M16.2502 5.83382V9.16715H5.27516L8.2585 6.17549L7.0835 5.00049L2.0835 10.0005L7.0835 15.0005L8.2585 13.8255L5.27516 10.8338H17.9168V5.83382H16.2502Z",
            fill: "currentColor"
        })),
        eK = () => e.default.createElement("svg", {
            width: "20",
            height: "20",
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M3.97625 5.32135C3.768 5.44159 3.76789 5.74213 3.97605 5.86251L9.68843 9.16608C9.88215 9.27812 10.121 9.27803 10.3146 9.16584L16.0195 5.86076C16.2274 5.74027 16.2272 5.4399 16.0191 5.31972L10.3116 2.0245C10.1182 1.91285 9.87994 1.91285 9.68657 2.0245L3.97625 5.32135ZM17.1158 7.21242C17.1158 6.97165 16.855 6.82133 16.6467 6.94202L10.9358 10.2506C10.7429 10.3624 10.6241 10.5684 10.6241 10.7914V17.3774C10.6241 17.6179 10.8845 17.7683 11.0929 17.648L16.8033 14.3511C16.9967 14.2394 17.1158 14.0331 17.1158 13.8098V7.21242ZM8.90535 17.648C9.11369 17.7683 9.3741 17.618 9.3741 17.3774V10.7888C9.3741 10.5657 9.25515 10.3595 9.062 10.2478L3.35127 6.94517C3.14294 6.82468 2.88232 6.97502 2.88232 7.21569V13.8098C2.88232 14.0331 3.00145 14.2394 3.19482 14.3511L8.90535 17.648ZM10.9366 0.941968C10.3564 0.607031 9.64169 0.607031 9.06157 0.941968L2.56982 4.68998C1.9897 5.02491 1.63232 5.6439 1.63232 6.31378V13.8098C1.63232 14.4797 1.9897 15.0987 2.56982 15.4336L9.06157 19.1816C9.64169 19.5165 10.3564 19.5165 10.9366 19.1816L17.4283 15.4336C18.0084 15.0987 18.3658 14.4797 18.3658 13.8098V6.31378C18.3658 5.6439 18.0084 5.02491 17.4283 4.68998L10.9366 0.941968Z",
            fill: "currentColor"
        })),
        eL = () => e.default.createElement("svg", {
            width: "20",
            height: "20",
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("mask", {
            id: "mask0_2251_10535",
            style: {
                maskType: "alpha"
            },
            maskUnits: "userSpaceOnUse",
            x: "2",
            y: "4",
            width: "16",
            height: "12"
        }, e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M7.50024 5.00005C7.50024 4.65487 7.75854 4.37505 8.07717 4.37505H16.9233C17.242 4.37505 17.5002 4.65487 17.5002 5.00005C17.5002 5.34523 17.242 5.62505 16.9233 5.62505H8.07717C7.75854 5.62505 7.50024 5.34523 7.50024 5.00005Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M7.50024 10.0001C7.50024 9.65487 7.75854 9.37505 8.07717 9.37505H16.9233C17.242 9.37505 17.5002 9.65487 17.5002 10.0001C17.5002 10.3452 17.242 10.6251 16.9233 10.6251H8.07717C7.75854 10.6251 7.50024 10.3452 7.50024 10.0001Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M7.50024 15.0001C7.50024 14.6549 7.75854 14.3751 8.07717 14.3751H16.9233C17.242 14.3751 17.5002 14.6549 17.5002 15.0001C17.5002 15.3452 17.242 15.6251 16.9233 15.6251H8.07717C7.75854 15.6251 7.50024 15.3452 7.50024 15.0001Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            d: "M4.16691 5.00005C4.16691 5.46029 3.79381 5.83338 3.33358 5.83338C2.87334 5.83338 2.50024 5.46029 2.50024 5.00005C2.50024 4.53981 2.87334 4.16672 3.33358 4.16672C3.79381 4.16672 4.16691 4.53981 4.16691 5.00005Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            d: "M4.16691 10.0001C4.16691 10.4603 3.79381 10.8334 3.33358 10.8334C2.87334 10.8334 2.50024 10.4603 2.50024 10.0001C2.50024 9.53981 2.87334 9.16672 3.33358 9.16672C3.79381 9.16672 4.16691 9.53981 4.16691 10.0001Z",
            fill: "currentColor"
        }), e.default.createElement("path", {
            d: "M4.16691 15.0001C4.16691 15.4603 3.79381 15.8334 3.33358 15.8334C2.87334 15.8334 2.50024 15.4603 2.50024 15.0001C2.50024 14.5398 2.87334 14.1667 3.33358 14.1667C3.79381 14.1667 4.16691 14.5398 4.16691 15.0001Z",
            fill: "currentColor"
        })), e.default.createElement("g", {
            mask: "url(#mask0_2251_10535)"
        }, e.default.createElement("rect", {
            width: "20",
            height: "20",
            fill: "currentColor"
        }))),
        eM = () => e.default.createElement("svg", {
            width: "20",
            height: "21",
            viewBox: "0 0 20 21",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("path", {
            d: "M8.33342 14.25L13.3334 10.5L8.33342 6.75V14.25ZM10.0001 2.16666C5.40008 2.16666 1.66675 5.9 1.66675 10.5C1.66675 15.1 5.40008 18.8333 10.0001 18.8333C14.6001 18.8333 18.3334 15.1 18.3334 10.5C18.3334 5.9 14.6001 2.16666 10.0001 2.16666ZM10.0001 17.1667C6.32508 17.1667 3.33341 14.175 3.33341 10.5C3.33341 6.825 6.32508 3.83333 10.0001 3.83333C13.6751 3.83333 16.6667 6.825 16.6667 10.5C16.6667 14.175 13.6751 17.1667 10.0001 17.1667Z",
            fill: "currentColor"
        })),
        eN = () => e.default.createElement("svg", {
            width: "20",
            height: "20",
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("mask", {
            id: "mask0_2251_10627",
            style: {
                maskType: "alpha"
            },
            maskUnits: "userSpaceOnUse",
            x: "2",
            y: "2",
            width: "17",
            height: "17"
        }, e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M9.37479 2.49931C5.57795 2.49931 2.5 5.57726 2.5 9.3741C2.5 13.1709 5.57795 16.2489 9.37479 16.2489C11.0393 16.2489 12.5656 15.6574 13.755 14.6731L16.3853 17.8878C16.5075 18.0372 16.6904 18.1238 16.8834 18.1238C17.5689 18.1238 18.1245 17.5682 18.1245 16.8827C18.1245 16.6897 18.0379 16.5068 17.8885 16.3846L14.6737 13.7543C15.658 12.5649 16.2496 11.0386 16.2496 9.3741C16.2496 5.57726 13.1716 2.49931 9.37479 2.49931ZM3.74996 9.3741C3.74996 6.2676 6.26828 3.74928 9.37479 3.74928C12.4813 3.74928 14.9996 6.2676 14.9996 9.3741C14.9996 12.4806 12.4813 14.9989 9.37479 14.9989C6.26828 14.9989 3.74996 12.4806 3.74996 9.3741Z",
            fill: "currentColor"
        })), e.default.createElement("g", {
            mask: "url(#mask0_2251_10627)"
        }, e.default.createElement("rect", {
            y: "-0.000610352",
            width: "19.9994",
            height: "19.9994",
            fill: "currentColor"
        }))),
        eO = (0, h.f)()(a => ({
            container: {
                width: 28,
                height: 28,
                borderRadius: a.shape.borderRadius,
                overflow: "hidden",
                flexShrink: 0
            },
            image: {
                display: "block",
                width: 28,
                height: 28
            }
        })),
        eP = a => {
            let {
                universeId: b,
                name: c = ""
            } = a, {
                classes: d
            } = eO();
            return e.default.createElement("div", {
                className: d.container
            }, e.default.createElement(aT.x, {
                alt: c,
                targetId: b,
                containerClass: d.image,
                type: aT.V.gameIcon,
                returnPolicy: aT.X.PlaceHolder
            }))
        },
        eQ = a => {
            let {
                assetId: b,
                name: c = ""
            } = a, {
                classes: d
            } = eO();
            return e.default.createElement("div", {
                className: d.container
            }, e.default.createElement(aT.x, {
                alt: c,
                targetId: b,
                containerClass: d.image,
                type: aT.V.assetThumbnail,
                returnPolicy: aT.X.PlaceHolder
            }))
        },
        eR = {
            "/dashboard/creations/experiences": a => {
                let b = "experience" === a.hubType || a.path && en.test(a.path) ? function(a) {
                    if (a.entityId) {
                        let b = parseInt(a.entityId, 10);
                        if (!Number.isNaN(b)) return b
                    }
                    if (a.path) {
                        let b = a.path.match(en);
                        if (b) return parseInt(b[1], 10)
                    }
                    return null
                }(a) : null;
                return b ? e.default.createElement(eP, {
                    universeId: b,
                    name: a.title
                }) : e.default.createElement(r.f, null)
            },
            "/dashboard/creations": e.default.createElement(r.f, null),
            "/dashboard/analytics": e.default.createElement(q.f, null),
            "/dashboard/devex": e.default.createElement(p.f, null),
            "/dashboard/transactions": e.default.createElement(p.f, null),
            "/dashboard/billing": e.default.createElement(p.f, null),
            "/dashboard/account-information": e.default.createElement(p.f, null),
            "/dashboard/payments": e.default.createElement(p.f, null),
            "/dashboard/group/payouts": e.default.createElement(p.f, null),
            "/updates": e.default.createElement(aO.f, {
                name: "icon-regular-curved-rectangle-megaphone",
                size: "Medium"
            }),
            "/advertise": e.default.createElement(o.f, null),
            "/store/asset": a => a.documentationContentType === cb.Store && a.storeThumbnailAssetId ? e.default.createElement(eQ, {
                assetId: a.storeThumbnailAssetId,
                name: a.title
            }) : e.default.createElement(n.f, null),
            "/store": e.default.createElement(n.f, null),
            "/docs": e.default.createElement(m.f, null),
            "/devforum": e.default.createElement(l.f, null)
        },
        eS = e.default.createElement(k.f, null),
        eT = e.default.createElement(() => e.default.createElement("svg", {
            width: "20",
            height: "21",
            viewBox: "0 0 20 21",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, e.default.createElement("mask", {
            id: "mask0_2251_10595",
            style: {
                maskType: "alpha"
            },
            maskUnits: "userSpaceOnUse",
            x: "2",
            y: "1",
            width: "16",
            height: "19"
        }, e.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            d: "M3.75 1.75C3.05964 1.75 2.5 2.30965 2.5 3V18C2.5 18.6904 3.05964 19.25 3.75 19.25H16.25C16.9404 19.25 17.5 18.6904 17.5 18V8.25888C17.5 7.92736 17.3683 7.60942 17.1339 7.375L11.875 2.11612C11.6406 1.8817 11.3226 1.75 10.9911 1.75H3.75ZM10 3L3.75 3V18H16.25V9.25H11.25C10.5596 9.25 10 8.69036 10 8V3ZM15.9911 8L11.25 3.25888V8H15.9911Z",
            fill: "currentColor"
        })), e.default.createElement("g", {
            mask: "url(#mask0_2251_10595)"
        }, e.default.createElement("rect", {
            y: "0.5",
            width: "20",
            height: "20",
            fill: "currentColor"
        }))), null),
        eU = a => {
            let {
                item: b
            } = a;
            switch (b.type) {
                case el.Assistant:
                    return e.default.createElement(eH, null);
                case el.CloudAPI:
                case el.CloudAPI2:
                case el.CloudLegacy:
                case el.CloudFeature:
                    return e.default.createElement(eI, null);
                case el.EngineAPI:
                    if (b.documentationSubType === cg.Enum) return e.default.createElement(eL, null);
                    return e.default.createElement(eK, null);
                case el.EngineAPIMember:
                    return e.default.createElement(eK, null);
                case el.Forum:
                    return e.default.createElement(l.f, null);
                case el.Videos:
                    return e.default.createElement(eM, null);
                case el.Markdown:
                case el.ReleaseNote:
                default:
                    if (!b.path) return eT;
                    var c = (function(a) {
                        try {
                            return new URL(a).pathname
                        } catch (b) {
                            return a.split("?")[0]
                        }
                    })(b.path).replace(/\/$/, "") || "/";
                    if ("/" === c) return eS;
                    let d = c.split("/");
                    for (; d.length > 1;) {
                        let a = eR[d.join("/")];
                        if (a) return "function" == typeof a ? a(b) : a;
                        d.pop()
                    }
                    return eT
            }
        },
        eV = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 1;
            return 1 === a ? {
                overflow: "hidden",
                textOverflow: "ellipsis",
                whiteSpace: "nowrap"
            } : {
                overflow: "hidden",
                textOverflow: "ellipsis",
                display: "-webkit-box",
                WebkitLineClamp: a,
                WebkitBoxOrient: "vertical",
                lineClamp: a,
                boxOrient: "vertical"
            }
        },
        eW = (0, h.f)()((a, b) => ({
            listItem: {
                fontSize: 14,
                padding: "8px 16px",
                color: a.palette.content.muted,
                cursor: "pointer",
                lineHeight: 1.4,
                transition: "background-color 150ms cubic-bezier(0.4, 0, 0.2, 1) 0ms",
                "-webkit-tap-highlight-color": a.palette.states.hover,
                "&:hover, &.Mui-selected, &.Mui-focusVisible, &:focus, &:active": {
                    backgroundColor: a.palette.states.hover
                }
            },
            listItemIcon: {
                color: "inherit",
                minWidth: 0,
                marginRight: "16px"
            },
            iconContainer: {
                width: 28,
                height: 28,
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                flexShrink: 0
            },
            listItemText: {
                margin: 0
            },
            listItemPrimaryText: {
                display: "flex",
                alignItems: "center",
                margin: 0,
                lineHeight: 1.4,
                maxWidth: "calc(100% - 32px)"
            },
            listItemPrimaryTextFlow: {
                margin: 0,
                lineHeight: 1.4,
                maxWidth: "calc(100% - 32px)",
                ...eV(1)
            },
            listItemTitle: {
                maxWidth: "calc(100% - 32px)",
                display: "inline-block",
                verticalAlign: "middle",
                ...eV(1)
            },
            listItemTitleInline: {
                display: "inline"
            },
            listItemDescription: {
                color: a.palette.content.muted,
                maxWidth: "calc(100% - 32px)",
                display: "inline-block",
                verticalAlign: "middle",
                ...eV(1)
            },
            listItemLabel: {
                fontSize: 12,
                marginLeft: 8,
                display: "inline-block",
                verticalAlign: "middle",
                lineHeight: "20px",
                maxWidth: "calc(100% - 32px)",
                ...eV(1)
            },
            listItemLabelInline: {
                fontSize: 12,
                marginLeft: 8,
                display: "inline",
                lineHeight: "20px"
            },
            listItemSecondaryAction: {
                color: a.palette.content.muted,
                lineHeight: 0,
                pointerEvents: b.isSecondaryActionNonInteractive ? "none" : "auto"
            },
            titleAdornmentWrapper: {
                flex: 1,
                marginLeft: 8,
                display: "inline-block",
                position: "relative",
                "& .MuiChip-root": {
                    backgroundColor: "dark" === a.palette.mode ? "rgba(0, 0, 10, 0.2)" : "",
                    color: "dark" === a.palette.mode ? "" : a.palette.content.muted
                }
            },
            titleAdornment: {
                position: "absolute",
                top: "calc(-1lh + 2px)",
                left: 0
            }
        })),
        eX = (0, h.f)()(() => ({
            container: {
                display: "inline-flex",
                maxWidth: "100%",
                overflow: "hidden",
                alignItems: "baseline"
            },
            shrinkable: {
                overflow: "hidden",
                textOverflow: "ellipsis",
                whiteSpace: "nowrap",
                flexShrink: 1,
                minWidth: 0
            },
            fixed: {
                flexShrink: 0,
                whiteSpace: "pre"
            },
            boldSeparator: {
                flexShrink: 0,
                whiteSpace: "nowrap",
                margin: "0 8px",
                fontWeight: 1e3
            }
        })),
        eY = ["strong"],
        eZ = ["class"],
        e$ = a => a ? bP.sanitize(a, {
            ALLOWED_TAGS: eY,
            ALLOWED_ATTR: eZ
        }) : "",
        e_ = a => {
            var b;
            let {
                item: c
            } = a, d, f, {
                classes: h
            } = eX(), {
                breadcrumb: i,
                detailText: j,
                detailHtml: k
            } = (d = null != (b = c.hubBreadcrumb) ? b : "", f = c.documentationContentType === cb.CreatorHub, c.authorName ? {
                breadcrumb: d,
                detailText: c.authorName,
                detailHtml: ""
            } : !f && c.description ? {
                breadcrumb: d,
                detailText: "",
                detailHtml: c.description
            } : {
                breadcrumb: d,
                detailText: "",
                detailHtml: ""
            }), l = e$(k), m = !!j || !!l, n = a => j ? e.default.createElement("span", {
                className: a
            }, j) : e.default.createElement("span", {
                className: a,
                dangerouslySetInnerHTML: {
                    __html: l
                }
            });
            if (!i && !m) return null;
            if (!i) return n();
            if (!m) return e.default.createElement("span", null, i);
            let o = i.split(g.$);
            if (o.length > 1) {
                let a = o.slice(0, -1).join(g.$),
                    b = o[o.length - 1];
                return e.default.createElement("span", {
                    className: h.container
                }, e.default.createElement("span", {
                    className: h.shrinkable
                }, a), e.default.createElement("span", {
                    className: h.fixed
                }, "".concat(g.$).concat(b)), e.default.createElement("span", {
                    className: h.boldSeparator
                }, eo), n(h.fixed))
            }
            return e.default.createElement("span", {
                className: h.container
            }, e.default.createElement("span", {
                className: h.shrinkable
            }, i), e.default.createElement("span", {
                className: h.boldSeparator
            }, eo), n(h.fixed))
        },
        e0 = e.default.memo(a => {
            var b, c, f;
            let {
                item: g,
                className: h,
                endAdornment: i,
                locale: k,
                onKeyboardModifierDetected: l
            } = a, m = (0, e.useRef)(null), {
                onKeyDownSearch: n
            } = d5(m), [o, p] = (0, e.useState)(i), {
                classes: q,
                cx: r
            } = eW({
                isSecondaryActionNonInteractive: !(null == o ? void 0 : o.onClick)
            }), {
                translate: y
            } = (0, d.A)(), {
                robloxSiteDomain: z
            } = cZ(), A = "".concat(cW(z), "/docs"), B = (0, e.useMemo)(() => eq(g, y), [g, y]), C = (0, e.useMemo)(() => {
                var a;
                return !!(null != (a = g.hubBreadcrumb) ? a : g.authorName)
            }, [g]), D = (0, e.useMemo)(() => e$(g.title), [g.title]), E = (0, e.useMemo)(() => e$(g.description), [g.description]), F = C ? e.default.createElement(j.f, {
                variant: "body2",
                color: "inherit",
                className: q.listItemDescription
            }, e.default.createElement(e_, {
                item: g
            })) : g.documentationSubType === ci.RobloxStaff || g.documentationSubType === ci.CommunityResources || g.documentationSubType === ci.CommunityTutorials ? e.default.createElement(j.f, {
                variant: "body2",
                color: "inherit",
                className: q.listItemDescription
            }, (null == (c = g.author) ? void 0 : c.name) ? y("Label.PostedBy", {
                authorName: null == (f = g.author) ? void 0 : f.name
            }) : "") : g.documentationSubType === ci.Announcements ? e.default.createElement(eG, {
                utcTime: g.updatedAtUtc,
                locale: null != k ? k : d.v.English,
                fallbackText: g.translatedCategoryDisplayText
            }) : g.translatedCategoryDisplayText && g.documentationContentType !== cb.CreatorHub ? e.default.createElement(j.f, {
                variant: "body2",
                color: "inherit",
                className: q.listItemDescription
            }, g.translatedCategoryDisplayText) : g.description ? e.default.createElement(j.f, {
                variant: "body2",
                color: "inherit",
                className: q.listItemDescription,
                dangerouslySetInnerHTML: {
                    __html: E
                }
            }) : B ? e.default.createElement(j.f, {
                variant: "body2",
                color: "inherit",
                className: q.listItemDescription
            }, B) : null;
            return e.default.createElement(s.f, {
                key: g.id,
                ref: m,
                tabIndex: 0,
                "data-search-navigation-element": d1.ListItem,
                onFocus: () => {
                    p({
                        Icon: eJ
                    })
                },
                onBlur: () => {
                    p(i)
                },
                onKeyDown: a => {
                    let b = eg(a, !0);
                    if (d_(a)) {
                        var c, d;
                        if (a.preventDefault(), a.stopPropagation(), ei(b) && l && g.path) {
                            l(b);
                            let a = (null == (d = g.path) ? void 0 : d.startsWith("http")) ? g.path : "".concat(A).concat(g.path);
                            window.open(a, "_blank", "noopener,noreferrer");
                            return
                        }
                        null == (c = m.current) || c.click()
                    } else n(a)
                },
                componentsProps: {
                    root: {
                        className: r(q.listItem, h)
                    }
                }
            }, e.default.createElement(t.f, {
                className: q.listItemIcon,
                "aria-hidden": "true"
            }, e.default.createElement("div", {
                className: q.iconContainer
            }, e.default.createElement(eU, {
                item: g
            }))), e.default.createElement(u.f, {
                className: q.listItemText,
                primaryTypographyProps: {
                    color: "inherit",
                    className: q.listItemPrimaryText
                },
                primary: e.default.createElement(e.default.Fragment, null, e.default.createElement(j.f, {
                    variant: g.isTitleCode ? "codeDense" : "body2",
                    component: "span",
                    color: "primary",
                    className: q.listItemTitle,
                    "aria-label": y("Label.Title"),
                    dangerouslySetInnerHTML: {
                        __html: D
                    }
                }), !C && e.default.createElement("div", {
                    className: q.titleAdornmentWrapper
                }, g.deprecated && e.default.createElement(v.f, {
                    label: y("Label.Deprecated") || "Deprecated",
                    className: q.titleAdornment,
                    size: "small",
                    color: "secondary",
                    variant: "outlined"
                }))),
                secondary: F
            }), e.default.createElement(w.f, {
                className: q.listItemSecondaryAction
            }, o.onClick || o.onKeyDown ? e.default.createElement(x.f, {
                edge: "end",
                size: "small",
                color: "inherit",
                "aria-label": null != (b = o.label) ? b : "",
                onClick: o.onClick,
                onKeyDown: o.onKeyDown
            }, e.default.createElement(o.Icon, {
                fontSize: "small",
                color: "inherit",
                "aria-hidden": "true"
            })) : e.default.createElement(o.Icon, {
                fontSize: "small",
                color: "inherit",
                "aria-hidden": "true"
            })))
        });
    e0.displayName = "SearchListItem";
    let e1 = e.default.memo(a => {
        var b, c, f, g, h, i, j;
        let {
            item: k,
            onClickItem: l,
            className: m,
            ariaLabel: n,
            endAdornment: o,
            impressionContext: p
        } = a, q, r, s, t, u, v, w, x, z, A, B, {
            translate: C
        } = (0, d.A)(), {
            targetLocale: D
        } = (0, e.useContext)(ex), {
            currentProduct: E,
            eventLogger: F
        } = cZ(), G = (0, e.useRef)(null);
        j = p ? {
            currentProduct: E,
            locale: D,
            query: p.query,
            rank: p.rank,
            resultCategory: null != (b = k.documentationContentType) ? b : "",
            resultTitle: k.title,
            resultUrl: null != (c = k.path) ? c : "",
            searchSessionId: p.searchSessionId
        } : null, q = (0, e.useRef)(new Set), r = (0, e.useRef)(null), s = null == j ? void 0 : j.searchSessionId, t = null == j ? void 0 : j.resultUrl, u = null == j ? void 0 : j.currentProduct, v = null == j ? void 0 : j.locale, w = null == j ? void 0 : j.query, x = null == j ? void 0 : j.rank, z = null == j ? void 0 : j.resultCategory, B = (0, e.useMemo)(() => {
            let a = () => {
                if (null == s || null == t) return;
                let a = "".concat(s, ":").concat(t);
                q.current.has(a) || (q.current.add(a), F.logImpressionEvent({
                    eventName: co.ResultItemImpression,
                    parameters: {
                        currentProduct: null != u ? u : "",
                        locale: null != v ? v : "",
                        query: null != w ? w : "",
                        rank: null != x ? x.toString() : "",
                        refPageUrl: window.location.pathname,
                        resultCategory: null != z ? z : "",
                        resultTitle: null != A ? A : "",
                        resultUrl: t,
                        searchSessionId: s
                    }
                }))
            };
            return {
                debounced: () => {
                    r.current && window.clearTimeout(r.current), r.current = window.setTimeout(a, 100)
                },
                cancel: () => {
                    r.current && (window.clearTimeout(r.current), r.current = null)
                }
            }
        }, [s, t, u, v, w, x, z, A = null == j ? void 0 : j.resultTitle, F]), (0, e.useEffect)(() => {
            let a = G.current;
            if (!a || null == s) return;
            let b = new IntersectionObserver(a => {
                a.forEach(a => {
                    a.isIntersecting && B.debounced()
                })
            }, {
                root: null,
                rootMargin: "0px",
                threshold: .5
            });
            return b.observe(a), () => {
                b.unobserve(a), b.disconnect(), B.cancel()
            }
        }, [G, s, t, B]);
        let H = (0, e.useMemo)(() => eq(k, C), [k, C]),
            I = k.documentationContentType !== cb.Store && (null == (h = k.path) ? void 0 : h.startsWith("http")),
            J = (0, e.useMemo)(() => eh(a => l(k, a)), [k, l]);
        return e.default.createElement("div", {
            ref: G,
            "data-search-result-url": null != (f = null == (i = k.resultRef) ? void 0 : i.url) ? f : k.path
        }, e.default.createElement(eE, {
            tabIndex: -1,
            href: null != (g = k.path) ? g : "",
            onClick: a => {
                ee(a) ? l(k, eg(a, !1)) : l(k, cq.KeyboardEnter)
            },
            onAuxClick: J,
            isDocSiteUrl: k.documentationContentType !== cb.CreatorHub,
            skipLocalePrefix: !0,
            target: I ? "_blank" : void 0,
            rel: I ? "noopener noreferrer" : void 0,
            "aria-label": null != n ? n : es(k, H, C),
            style: {
                textDecoration: "none",
                color: "inherit"
            }
        }, e.default.createElement(e0, {
            item: k,
            className: m,
            endAdornment: I ? {
                Icon: y.f
            } : o,
            locale: D,
            onKeyboardModifierDetected: a => {
                l(k, a)
            }
        })))
    });
    e1.displayName = "SearchListItemLink";
    let e2 = e.default.memo(a => {
        let {
            item: b,
            className: c,
            onClickItem: f,
            onRemove: g,
            ariaLabel: h
        } = a, {
            translate: i
        } = (0, d.A)(), j = (0, e.useMemo)(() => ({
            Icon: z.f,
            label: i("Label.RemoveFromRecentlyVisited", {
                title: b.title
            }),
            onClick: a => {
                a.stopPropagation(), a.preventDefault(), g(b.id)
            },
            onKeyDown: a => {
                d_(a) && g(b.id)
            }
        }), [b.id, b.title, g, i]), k = (0, e.useMemo)(() => eh(a => f(b, a)), [b, f]), l = (0, e.useMemo)(() => eq(b, i), [b, i]), m = null != h ? h : es(b, l, i);
        return e.default.createElement("a", {
            tabIndex: -1,
            href: b.path,
            onClick: a => {
                ee(a) ? f(b, eg(a, !1)) : f(b, cq.KeyboardEnter)
            },
            onAuxClick: k,
            "aria-label": m,
            style: {
                textDecoration: "none",
                color: "inherit"
            }
        }, e.default.createElement(e0, {
            item: b,
            className: c,
            endAdornment: j
        }))
    });
    e2.displayName = "RecentlyVisitedItem";
    let e3 = (0, h.f)()(() => ({
            sectionTitleContainer: {
                alignItems: "center",
                display: "flex",
                justifyContent: "flex-start",
                padding: "0px 16px"
            },
            sectionTitleHasButtonIcon: {
                padding: "0px 16px"
            },
            isClickable: {
                cursor: "pointer"
            },
            sectionTitle: {
                paddingRight: "2px",
                lineHeight: "30px"
            },
            sectionTitleContainerAllResults: {
                alignItems: "center",
                display: "flex",
                justifyContent: "flex-start",
                padding: "0px 8px"
            },
            sectionTitleAllResults: {
                paddingLeft: "2px",
                lineHeight: "30px"
            },
            listContainer: {
                padding: 0
            },
            chevronButton: {
                padding: "4px"
            }
        })),
        e4 = a => {
            let {
                showAllResultsButton: b = !1,
                isTitleClickable: c,
                title: f,
                items: g,
                onClickTitle: h,
                onClearFilter: i,
                onClickItem: k,
                onRemove: l,
                impressionContext: m,
                allResultsLabel: n
            } = a, {
                classes: o,
                cx: p
            } = e3(), {
                translate: q
            } = (0, d.A)(), {
                visibleCount: r,
                sentinelRef: s,
                hasMore: t
            } = function(a) {
                let [b, c] = (0, e.useState)(20), d = (0, e.useRef)(null);
                (0, e.useEffect)(() => {
                    c(20)
                }, [a]);
                let f = b < a,
                    g = (0, e.useCallback)(b => {
                        d.current && (d.current.disconnect(), d.current = null), b && f && (d.current = new IntersectionObserver(b => {
                            var d;
                            (null == (d = b[0]) ? void 0 : d.isIntersecting) && c(b => Math.min(b + 20, a))
                        }, {
                            root: function(a) {
                                let b = a.parentElement;
                                for (; b;) {
                                    let {
                                        overflow: a,
                                        overflowY: c
                                    } = getComputedStyle(b);
                                    if (/(auto|scroll)/.test(a + c)) return b;
                                    b = b.parentElement
                                }
                                return null
                            }(b),
                            rootMargin: "200px"
                        }), d.current.observe(b))
                    }, [f, a, b]);
                return (0, e.useEffect)(() => () => {
                    var a;
                    null == (a = d.current) || a.disconnect()
                }, []), {
                    visibleCount: b,
                    sentinelRef: g,
                    hasMore: f
                }
            }(g.length), u = (0, e.useMemo)(() => g.slice(0, r), [g, r]), v = (0, e.useCallback)((a, b) => {
                k(a, b)
            }, [k]);
            !c || b || h || c2("SearchList: onClickTitle is required when isTitleClickable is true");
            let w = a => {
                    ee(a) ? null == h || h(cq.ClickCategoryTitle) : null == h || h(cq.KeyboardEnterCategoryTitle)
                },
                y = a => {
                    ee(a) ? null == i || i(cq.ClickCategoryTitle) : null == i || i(cq.KeyboardEnterCategoryTitle)
                };
            return e.default.createElement(e.default.Fragment, null, !b && f && e.default.createElement("div", {
                className: p(o.sectionTitleContainer, {
                    [o.sectionTitleHasButtonIcon]: c
                })
            }, e.default.createElement(j.f, {
                variant: "tableHead",
                component: "h2",
                color: "primary",
                onClick: c ? w : void 0,
                className: p(o.sectionTitle, {
                    [o.isClickable]: c
                })
            }, f), c && e.default.createElement(x.f, {
                onClick: w,
                "aria-label": q("Label.ClickFilter") || "Click filter",
                color: "secondary",
                className: o.chevronButton
            }, e.default.createElement(A.f, null))), b && e.default.createElement("div", {
                className: o.sectionTitleContainerAllResults
            }, e.default.createElement(x.f, {
                onClick: y,
                "aria-label": null != n ? n : q("Label.AllResults") || "All Results",
                color: "secondary",
                className: o.chevronButton
            }, e.default.createElement(B.f, null)), e.default.createElement(j.f, {
                variant: "tableHead",
                component: "h2",
                color: "primary",
                className: p(o.sectionTitleAllResults, {
                    [o.isClickable]: c
                }),
                onClick: c ? y : void 0
            }, null != n ? n : q("Label.AllResults") || "All Results")), e.default.createElement(C.f, {
                className: o.listContainer,
                "data-list-container": d0.List,
                tabIndex: -1
            }, u.map((a, b) => l ? e.default.createElement(e2, {
                key: a.id,
                item: a,
                onClickItem: v,
                onRemove: l,
                className: a.className,
                ariaLabel: a.ariaLabel
            }) : e.default.createElement(e1, {
                key: a.id,
                item: a,
                onClickItem: v,
                className: a.className,
                ariaLabel: a.ariaLabel,
                endAdornment: ep,
                impressionContext: m ? {
                    ...m,
                    rank: b
                } : void 0
            })), t && e.default.createElement("div", {
                ref: s,
                "aria-hidden": "true",
                style: {
                    height: 1
                }
            })))
        },
        e5 = a => {
            let {
                isContentTypeFilterDefault: b,
                searchListItems: c,
                storeItems: f,
                onClickItem: g,
                onClickFilter: h,
                onClearFilter: i,
                onClickDisplayFilter: j,
                onClearDisplayFilter: k,
                searchSessionId: l,
                query: m
            } = a, {
                setExclusions: n
            } = (0, e.useContext)(ez), {
                translate: o
            } = (0, d.A)(), {
                displayFilter: p,
                isFilterDefault: q,
                isDocSiteContext: r,
                maxResultsPerCategory: s
            } = (0, e.useContext)(dZ);
            (0, e.useEffect)(() => {
                n(Object.values(c).flat().map(a => a.title))
            }, [c, n]);
            let t = (0, e.useMemo)(() => Object.values(c).flat().reduce((a, b) => {
                    var c, d;
                    let e = ce(null != (c = b.documentationContentType) ? c : null);
                    return a[e] = [...null != (d = a[e]) ? d : [], b], a
                }, {}), [c]),
                u = (0, e.useMemo)(() => Object.keys(c), [c]),
                v = (0, e.useMemo)(() => u.reduce((a, b) => {
                    let c = eb.find(a => a.value === b);
                    return c && (a[b] = c), a
                }, {}), [u]),
                w = l && m ? {
                    searchSessionId: l,
                    query: m
                } : void 0,
                x = p === cc && r ? o("Label.AllLearnResults") || "All Learn Results" : void 0,
                y = ea.find(a => a.value === cd),
                z = !!f && f.length > 0,
                A = (0, e.useMemo)(() => f ? function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 2,
                        c = new Map;
                    return a.forEach(a => {
                        var d, e;
                        let f = null != (d = a.storeCategoryIndex) ? d : 0,
                            g = null != (e = c.get(f)) ? e : [];
                        g.length < b && g.push(a), c.set(f, g)
                    }), Array.from(c.keys()).sort((a, b) => a - b).flatMap(a => {
                        var b;
                        return null != (b = c.get(a)) ? b : []
                    })
                }(f) : [], [f]);
            return e.default.createElement(e.default.Fragment, null, (() => {
                var a, d, l, m;
                if (q) {
                    let a = Object.keys(t).filter(a => "Hub" === a || a === cc).map(a => {
                        let b = t[a],
                            c = ea.find(b => b.value === a);
                        if (!c || !b || 0 === b.length) return null;
                        let d = s ? b.slice(0, s) : b;
                        return e.default.createElement(e4, {
                            key: a,
                            isTitleClickable: !0,
                            items: d,
                            title: o(c.translationKey) || c.fallbackLabel,
                            onClickItem: g,
                            onClickTitle: a => null == j ? void 0 : j(c, a),
                            showAllResultsButton: !1,
                            impressionContext: w
                        })
                    });
                    return e.default.createElement(e.default.Fragment, null, a, (a => {
                        if (!z || !y || !f) return null;
                        let b = s ? f.slice(0, s) : f;
                        return e.default.createElement(e4, {
                            key: a,
                            isTitleClickable: !0,
                            items: b,
                            title: o(y.translationKey) || y.fallbackLabel,
                            onClickItem: g,
                            onClickTitle: a => null == j ? void 0 : j(y, a),
                            showAllResultsButton: !1,
                            impressionContext: w
                        })
                    })("store-default"))
                }
                if (p === cd) return z && y && f ? e.default.createElement(e4, {
                    key: "store",
                    isTitleClickable: !0,
                    items: A,
                    title: o(y.translationKey) || y.fallbackLabel || "Store",
                    onClickItem: g,
                    onClearFilter: a => null == k ? void 0 : k(y, a),
                    showAllResultsButton: !0,
                    impressionContext: w
                }) : null;
                if ("Hub" === p) {
                    let b = null != (a = t.Hub) ? a : [],
                        c = ea.find(a => "Hub" === a.value);
                    return 0 === b.length ? null : e.default.createElement(e4, {
                        key: "hub",
                        isTitleClickable: !0,
                        items: b,
                        title: o(null != (d = null == c ? void 0 : c.translationKey) ? d : "Label.Hub") || (null == c ? void 0 : c.fallbackLabel) || "Hub",
                        onClickItem: g,
                        onClearFilter: c ? a => null == k ? void 0 : k(c, a) : void 0,
                        showAllResultsButton: !0,
                        impressionContext: w
                    })
                }
                if (p === cc) {
                    if (r) return u.map(a => {
                        let d = c[a],
                            f = v[a];
                        return f && d ? e.default.createElement(e4, {
                            key: a,
                            isTitleClickable: !0,
                            items: d,
                            title: o(f.translationKey) || f.fallbackLabel,
                            onClickItem: g,
                            onClickTitle: a => null == h ? void 0 : h(f, a),
                            onClearFilter: a => null == i ? void 0 : i(f, a),
                            showAllResultsButton: !b,
                            allResultsLabel: x,
                            impressionContext: w
                        }) : null
                    });
                    let a = null != (l = t[cc]) ? l : [],
                        d = ea.find(a => a.value === cc);
                    return 0 === a.length ? null : e.default.createElement(e4, {
                        key: "learn",
                        isTitleClickable: !0,
                        items: a,
                        title: o(null != (m = null == d ? void 0 : d.translationKey) ? m : "Label.Learn") || (null == d ? void 0 : d.fallbackLabel) || "Learn",
                        onClickItem: g,
                        onClearFilter: d ? a => null == k ? void 0 : k(d, a) : void 0,
                        showAllResultsButton: !0,
                        impressionContext: w
                    })
                }
                return u.map(a => {
                    let d = c[a],
                        f = v[a];
                    return f && d ? e.default.createElement(e4, {
                        key: a,
                        isTitleClickable: !0,
                        items: d,
                        title: o(f.translationKey),
                        onClickItem: g,
                        onClickTitle: a => null == h ? void 0 : h(f, a),
                        onClearFilter: a => null == i ? void 0 : i(f, a),
                        showAllResultsButton: !b,
                        impressionContext: w
                    }) : null
                })
            })())
        },
        e6 = (0, h.f)()((a, b) => {
            let {
                isSearchContentNothing: c = !1
            } = b;
            return {
                dialogPaper: {
                    ...a.border.radius.medium,
                    width: "90vw",
                    [a.breakpoints.down(a.breakpoints.values.Medium)]: {
                        width: "100vw",
                        ...a.border.radius.none
                    },
                    maxWidth: 800,
                    position: "absolute",
                    margin: "0px auto",
                    top: 64
                },
                dialogContent: {
                    padding: c ? "0px" : "0px 0px 8px 0px",
                    "&:first-child": {
                        paddingTop: 0
                    }
                },
                searchContainer: {
                    backgroundColor: "transparent",
                    position: "relative",
                    [a.breakpoints.down(a.breakpoints.values.Small)]: {
                        ...a.border.radius.circle
                    }
                },
                searchInput: {
                    backgroundColor: "transparent",
                    fontSize: 14,
                    [a.breakpoints.down(a.breakpoints.values.Medium)]: {
                        fontSize: 16
                    },
                    padding: 0
                },
                searchInputOutline: {
                    border: "none"
                },
                searchInputOutlineRoot: {
                    padding: "12px 16px"
                },
                searchDivider: {
                    margin: "0 0 8px"
                },
                searchStartAdornment: {
                    marginRight: "12px"
                },
                searchFilterChip: {
                    marginLeft: 8
                },
                bottomSearchList: {
                    padding: "0px"
                },
                emptyResults: {
                    padding: "8px 16px 16px 16px"
                },
                resultsContainer: {
                    overflowX: "hidden",
                    maxHeight: "calc(100vh - 173px)",
                    [a.breakpoints.down(a.breakpoints.values.Medium)]: {
                        maxHeight: "100%",
                        overflow: "hidden"
                    }
                }
            }
        }),
        e7 = (0, h.f)()(() => ({
            filterChipsSection: {
                display: "flex",
                flexDirection: "column"
            },
            filterChipsSectionTitle: {
                padding: "8px 16px"
            },
            filterChips: {
                display: "flex",
                flexWrap: "wrap",
                gap: 8,
                padding: "8px 16px"
            }
        })),
        e8 = a => {
            let {
                filter: b,
                onClickFilter: c,
                translate: d
            } = a, f = (0, e.useRef)(null), {
                onKeyDownSearch: g
            } = d5(f);
            return e.default.createElement(v.f, {
                ref: f,
                label: d("".concat(b.translationKey)) || b.fallbackLabel,
                size: "small",
                color: "secondary",
                tabIndex: 0,
                "data-search-navigation-element": d1.Chip,
                onClick: a => {
                    ee(a) && c(b, cq.ClickCategoryPill)
                },
                onKeyDown: a => {
                    d_(a) ? (a.preventDefault(), a.stopPropagation(), c(b, cq.KeyboardEnterCategoryPill)) : g(a)
                }
            })
        },
        e9 = a => {
            let {
                filter: b,
                onClickFilter: c,
                translate: d
            } = a, f = (0, e.useRef)(null), {
                onKeyDownSearch: g
            } = d5(f);
            return e.default.createElement(v.f, {
                ref: f,
                label: d("".concat(b.translationKey)) || b.fallbackLabel,
                size: "small",
                color: "secondary",
                tabIndex: 0,
                "data-search-navigation-element": d1.Chip,
                onClick: a => {
                    ee(a) && c(b, cq.ClickCategoryPill)
                },
                onKeyDown: a => {
                    d_(a) ? (a.preventDefault(), a.stopPropagation(), c(b, cq.KeyboardEnterCategoryPill)) : g(a)
                }
            })
        },
        fa = a => {
            let {
                onClickFilter: b
            } = a, {
                classes: c
            } = e7(), {
                translate: f
            } = (0, d.A)();
            return e.default.createElement("div", {
                className: c.filterChipsSection
            }, e.default.createElement(j.f, {
                variant: "tableHead",
                component: "h2",
                color: "secondary",
                className: c.filterChipsSectionTitle
            }, f("Label.FilterByCategory") || "Filter by category"), e.default.createElement("div", {
                className: c.filterChips,
                "data-filter-chips-container": d0.Chips
            }, eb.map(a => e.default.createElement(e8, {
                key: a.value,
                filter: a,
                onClickFilter: b,
                translate: f
            }))))
        },
        fb = a => {
            let {
                onClickFilter: b
            } = a, {
                classes: c
            } = e7(), {
                translate: f
            } = (0, d.A)();
            return e.default.createElement("div", {
                className: c.filterChipsSection
            }, e.default.createElement(j.f, {
                variant: "tableHead",
                component: "h2",
                color: "secondary",
                className: c.filterChipsSectionTitle
            }, f("Label.FilterByCategory") || "Filter by category"), e.default.createElement("div", {
                className: c.filterChips,
                "data-filter-chips-container": d0.Chips
            }, ea.map(a => e.default.createElement(e9, {
                key: a.value,
                filter: a,
                onClickFilter: b,
                translate: f
            }))))
        },
        fc = [{
            id: "3d",
            translationKey: "Label.Store3DAssets",
            fallbackLabel: "3D Assets",
            storePath: "/store/category/3d",
            Icon: () => e.default.createElement("svg", {
                width: "28",
                height: "28",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg",
                "aria-hidden": "true"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M4.46323 5.69658C4.2718 5.80711 4.2717 6.08338 4.46305 6.19404L9.71412 9.23083C9.8922 9.33382 10.1118 9.33373 10.2898 9.23061L15.5339 6.19243C15.7251 6.08167 15.7249 5.80556 15.5335 5.69509L10.2869 2.66597C10.1092 2.56334 9.89017 2.56334 9.71241 2.66597L4.46323 5.69658ZM16.5417 7.43494C16.5417 7.21361 16.3019 7.07542 16.1104 7.18637L10.8608 10.2278C10.6834 10.3305 10.5742 10.5199 10.5742 10.7249V16.779C10.5742 17.0001 10.8136 17.1383 11.0051 17.0278L16.2544 13.9971C16.4322 13.8945 16.5417 13.7048 16.5417 13.4995V7.43494ZM8.99428 17.0278C9.18579 17.1384 9.42518 17.0002 9.42518 16.779V10.7225C9.42518 10.5174 9.31583 10.3279 9.13828 10.2252L3.88873 7.18926C3.69722 7.07851 3.45765 7.21671 3.45765 7.43794V13.4995C3.45765 13.7048 3.56715 13.8945 3.74491 13.9971L8.99428 17.0278ZM10.8615 1.67086C10.3282 1.36297 9.67116 1.36297 9.13788 1.67086L3.17039 5.11619C2.63711 5.42408 2.30859 5.99308 2.30859 6.60886V13.4995C2.30859 14.1153 2.63711 14.6843 3.17039 14.9922L9.13788 18.4375C9.67116 18.7454 10.3282 18.7454 10.8615 18.4375L16.829 14.9922C17.3622 14.6843 17.6908 14.1153 17.6908 13.4995V6.60886C17.6908 5.99308 17.3622 5.42408 16.829 5.11619L10.8615 1.67086Z",
                fill: "currentColor"
            }))
        }, {
            id: "visual-effects",
            translationKey: "Label.StoreVisualEffects",
            fallbackLabel: "Visual Effects",
            storePath: "/store/category/visual-effects",
            Icon: () => e.default.createElement("svg", {
                width: "28",
                height: "28",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg",
                "aria-hidden": "true"
            }, e.default.createElement("path", {
                d: "M16.2583 2.56667L2.56667 16.2583C2.64167 16.5417 2.79167 16.8 2.99167 17.0083C3.2 17.2083 3.45833 17.3583 3.74167 17.4333L17.4417 3.74167C17.2833 3.16667 16.8333 2.71667 16.2583 2.56667ZM9.9 2.5L2.5 9.9V12.2583L12.2583 2.5H9.9ZM4.16667 2.5C3.25 2.5 2.5 3.25 2.5 4.16667V5.83333L5.83333 2.5H4.16667ZM15.8333 17.5C16.2917 17.5 16.7083 17.3167 17.0083 17.0083C17.3167 16.7083 17.5 16.2917 17.5 15.8333V14.1667L14.1667 17.5H15.8333ZM7.74167 17.5H10.1L17.5 10.1V7.74167L7.74167 17.5Z",
                fill: "currentColor"
            }))
        }, {
            id: "2d",
            translationKey: "Label.Store2DAssets",
            fallbackLabel: "2D Assets",
            storePath: "/store/category/2d",
            Icon: () => e.default.createElement("svg", {
                width: "28",
                height: "28",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg",
                "aria-hidden": "true"
            }, e.default.createElement("path", {
                d: "M6.55048 8.27529C7.18551 8.27529 7.7003 7.7605 7.7003 7.12547C7.7003 6.49043 7.18551 5.97564 6.55048 5.97564C5.91544 5.97564 5.40065 6.49043 5.40065 7.12547C5.40065 7.7605 5.91544 8.27529 6.55048 8.27529Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M1.95117 15.7492C1.95117 16.3842 2.46597 16.899 3.101 16.899H16.8989C17.5339 16.899 18.0487 16.3842 18.0487 15.7492V4.2509C18.0487 3.61587 17.5339 3.10107 16.8989 3.10107H3.101C2.46597 3.10107 1.95117 3.61587 1.95117 4.2509V15.7492ZM16.8989 4.2509H3.101V12.6365L4.5876 11.1499C5.03664 10.7008 5.76467 10.7008 6.2137 11.1499L7.12539 12.0615L10.9116 8.27529C11.3607 7.82626 12.0887 7.82626 12.5377 8.27529L16.8989 12.6365V4.2509ZM16.8989 15.7492V14.2626L11.7247 9.08834L7.93844 12.8746C7.4894 13.3236 6.76137 13.3236 6.31234 12.8746L5.40065 11.9629L3.101 14.2626V15.7492H16.8989Z",
                fill: "currentColor"
            }))
        }, {
            id: "gameplay",
            translationKey: "Label.StoreGameplay",
            fallbackLabel: "Gameplay",
            storePath: "/store/category/gameplay",
            Icon: () => e.default.createElement("svg", {
                width: "28",
                height: "28",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg",
                "aria-hidden": "true"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M12.5498 14.3037V19.084H7.44922V14.3037L9.99902 11.7529L12.5498 14.3037ZM8.81641 14.8711V17.7168H11.1826V14.8711L9.99902 13.6885L8.81641 14.8711Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M5.69629 7.4502L8.24609 10L5.69629 12.5508H0.916016V7.4502H5.69629ZM2.28223 8.81738V11.1836H5.12793L6.31152 10L5.12793 8.81738H2.28223Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M19.083 7.4502V12.5508H14.3027L11.752 10L14.3027 7.4502H19.083ZM14.8701 8.81738L13.6875 10L14.8701 11.1836H17.7158V8.81738H14.8701Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M12.5498 0.916992V5.69629L9.99902 8.24707L7.44922 5.69727V0.916992H12.5498ZM8.81641 2.2832V5.12891L9.99902 6.3125L11.1826 5.12891V2.2832H8.81641Z",
                fill: "currentColor"
            }))
        }, {
            id: "plugins",
            translationKey: "Label.StorePlugins",
            fallbackLabel: "Plugins",
            storePath: "/store/plugins",
            Icon: () => e.default.createElement("svg", {
                width: "28",
                height: "28",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg",
                "aria-hidden": "true"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M9.50977 0.921875C10.6032 0.922139 11.4912 1.81077 11.4912 2.9043V3.1543H15.3115C16.1551 3.15456 16.8467 3.84585 16.8467 4.68945V8.50977H17.0967C18.1901 8.51003 19.0781 9.3977 19.0781 10.4912C19.0779 11.5845 18.19 12.4724 17.0967 12.4727H16.8467V16.293C16.8464 17.1364 16.1549 17.8279 15.3115 17.8281H12.1699V17.8105C12.1699 16.3427 10.9776 15.1507 9.50977 15.1504C8.04176 15.1504 6.84961 16.3425 6.84961 17.8105V17.8281H3.70801C2.91713 17.8281 2.25992 17.2202 2.18066 16.4492L2.17188 16.293V13.1514H2.19043C3.65806 13.1511 4.85032 11.9588 4.85059 10.4912C4.85057 9.02337 3.65821 7.83132 2.19043 7.83105H2.18164V4.68945C2.18165 3.84406 2.86587 3.1543 3.70801 3.1543H7.52832V2.9043C7.52832 1.81062 8.41609 0.921885 9.50977 0.921875ZM9.50977 2.20801C9.12178 2.20802 8.81348 2.51631 8.81348 2.9043V4.43945H3.45703L3.4668 6.58301L3.46777 6.75293L3.62598 6.81445C5.09419 7.38524 6.13573 8.82115 6.13574 10.4912C6.13554 12.1603 5.08628 13.597 3.61719 14.168L3.45801 14.2295V16.543H5.77148L5.83301 16.3838C6.40396 14.9144 7.84036 13.8652 9.50977 13.8652C11.179 13.8654 12.6156 14.9146 13.1865 16.3838L13.248 16.543H15.5615V11.1875H17.0967C17.4843 11.1872 17.7927 10.8788 17.793 10.4912C17.793 10.1034 17.4844 9.79518 17.0967 9.79492H15.5615V4.43945H10.2061V2.9043C10.2061 2.51647 9.89753 2.20827 9.50977 2.20801Z",
                fill: "currentColor"
            }))
        }, {
            id: "audio",
            translationKey: "Label.StoreAudio",
            fallbackLabel: "Audio",
            storePath: "/store/audio",
            Icon: () => e.default.createElement("svg", {
                width: "28",
                height: "28",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg",
                "aria-hidden": "true"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M2.5 6.25H4.375L7.44094 2.90534C7.6777 2.64706 8.012 2.5 8.36238 2.5H9.375C10.0654 2.5 10.625 3.05964 10.625 3.75V16.25C10.625 16.9404 10.0654 17.5 9.375 17.5H8.36238C8.012 17.5 7.6777 17.3529 7.44094 17.0947L4.375 13.75H2.5C1.80964 13.75 1.25 13.1904 1.25 12.5V7.5C1.25 6.80964 1.80964 6.25 2.5 6.25ZM4.92488 7.5L8.36238 3.75L9.375 3.75V16.25H8.36238L4.92488 12.5H2.5V7.5H4.92488Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M15.4588 14.2703C15.3 14.6823 14.7734 14.7737 14.4612 14.4615C14.2768 14.2771 14.2246 13.9998 14.3168 13.7558C14.7582 12.5881 14.9997 11.3223 14.9997 10C14.9997 8.67775 14.7582 7.4119 14.3168 6.24419C14.2246 6.00023 14.2768 5.72292 14.4612 5.5385C14.7734 5.22632 15.3 5.31773 15.4588 5.72968C15.9697 7.05486 16.2497 8.49472 16.2497 10C16.2497 11.5053 15.9697 12.9452 15.4588 14.2703Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M16.24 15.6181C16.1215 15.8678 16.1664 16.1667 16.3619 16.3621C16.66 16.6602 17.1607 16.5897 17.3431 16.2095C18.2447 14.3299 18.7497 12.224 18.7497 10C18.7497 7.77606 18.2447 5.67007 17.3431 3.79047C17.1607 3.41035 16.66 3.33977 16.3619 3.63788C16.1664 3.83333 16.1215 4.13217 16.24 4.3819C17.0478 6.085 17.4997 7.98972 17.4997 10C17.4997 12.0103 17.0478 13.915 16.24 15.6181Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M13.4872 12.2124C13.3751 12.6758 12.8052 12.8055 12.4681 12.4684C12.3017 12.302 12.2401 12.0591 12.2929 11.8298C12.4282 11.2417 12.4997 10.6292 12.4997 10C12.4997 9.37081 12.4282 8.75832 12.2929 8.17023C12.2401 7.94087 12.3017 7.69806 12.4681 7.53164C12.8052 7.1945 13.3751 7.32417 13.4872 7.78759C13.6588 8.49698 13.7497 9.23787 13.7497 10C13.7497 10.7621 13.6588 11.503 13.4872 12.2124Z",
                fill: "currentColor"
            }))
        }];

    function fd(a, b, c) {
        let d = c.trim();
        return d ? "".concat(a).concat(b, "?keyword=").concat(encodeURIComponent(d)) : "".concat(a).concat(b)
    }
    let fe = (0, h.f)()(a => ({
            row: {
                display: "flex",
                alignItems: "center",
                padding: "8px 16px",
                minHeight: "calc(1.4em * 2 + 16px)",
                boxSizing: "border-box",
                fontSize: 14,
                lineHeight: 1.4,
                color: a.palette.content.muted,
                textDecoration: "none",
                cursor: "pointer",
                transition: "background-color 150ms cubic-bezier(0.4, 0, 0.2, 1)",
                "&:hover, &:focus-visible": {
                    backgroundColor: a.palette.states.hover,
                    textDecoration: "none"
                }
            },
            iconContainer: {
                width: 44,
                minWidth: 0,
                display: "flex",
                alignItems: "center",
                color: "inherit"
            },
            iconInner: {
                width: 28,
                height: 28,
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                flexShrink: 0
            },
            label: {
                flex: 1,
                lineHeight: 1.4,
                minWidth: 0
            },
            query: {
                color: a.palette.content.standard,
                fontWeight: 600
            },
            suffix: {
                color: a.palette.content.muted
            },
            endAdornment: {
                display: "flex",
                alignItems: "center",
                marginLeft: 8,
                color: a.palette.content.muted,
                lineHeight: 0
            }
        })),
        ff = a => {
            let {
                query: b,
                onClickItem: c
            } = a, {
                robloxSiteDomain: f
            } = cZ(), {
                translate: g
            } = (0, d.A)(), {
                classes: h
            } = fe(), i = (0, e.useRef)(null), {
                onKeyDownSearch: k
            } = d5(i), [l, m] = (0, e.useState)(!1), n = b.trim(), o = fd(cW(f), "/store/models", b), p = (0, e.useMemo)(() => eh(a => c(o, a)), [o, c]);
            if (!n) return null;
            let q = g("Label.InStoreSuffix") || "in Store",
                r = g("Label.SearchInStoreAriaLabel", {
                    query: n
                }) || "Search for ".concat(n, " in the Creator Store");
            return e.default.createElement("a", {
                ref: i,
                href: o,
                tabIndex: 0,
                "data-search-navigation-element": d1.ListItem,
                onClick: a => {
                    c(o, ee(a) ? eg(a, !1) : cq.KeyboardEnter)
                },
                onAuxClick: p,
                onKeyDown: k,
                onFocus: () => m(!0),
                onBlur: () => m(!1),
                "aria-label": r,
                className: h.row
            }, e.default.createElement("span", {
                className: h.iconContainer,
                "aria-hidden": "true"
            }, e.default.createElement("span", {
                className: h.iconInner
            }, e.default.createElement(eN, null))), e.default.createElement(j.f, {
                variant: "body2",
                component: "span",
                className: h.label
            }, e.default.createElement("span", {
                className: h.query
            }, n), " ", e.default.createElement("span", {
                className: h.suffix
            }, q)), l && e.default.createElement("span", {
                className: h.endAdornment,
                "aria-hidden": "true"
            }, e.default.createElement(eJ, null)))
        };

    function fg(a) {
        var b, c, d, e;
        let f, h, i, j = a.metadata,
            {
                displayTitle: k,
                hubBreadcrumb: l
            } = null != j.breadcrumb ? {
                displayTitle: j.title,
                hubBreadcrumb: j.breadcrumb
            } : (h = (f = (e = j.title).split(g.$).map(a => a.trim()))[f.length - 1] || e, i = e !== h ? e : void 0, {
                displayTitle: h,
                hubBreadcrumb: i
            });
        return {
            id: a.id,
            title: k,
            path: j.path,
            className: j.className,
            ariaLabel: j.ariaLabel,
            translatedCategoryDisplayText: j.translatedCategoryDisplayText,
            documentationContentType: j.documentationContentType ? cl(j.documentationContentType) : null,
            documentationSubType: cm(null != (b = j.documentationSubType) ? b : ""),
            documentationThirdType: cn(null != (c = j.documentationThirdType) ? c : ""),
            createdAtUtc: j.createdAtUtc,
            updatedAtUtc: j.updatedAtUtc,
            author: j.author,
            description: "",
            type: null != (d = j.type) ? d : j.contentType,
            isTitleCode: j.isTitleCode,
            label: j.label,
            ignoreHash: j.ignoreHash,
            entityId: j.entityId,
            hubType: j.contentType,
            entityName: j.entityName,
            authorName: j.authorName,
            hubBreadcrumb: l
        }
    }
    let fh = {
            getRecentlyVisited: async a => (await g.C.getRecentlyVisited(a)).map(fg),
            async addToRecentlyVisited(a) {
                if (!a.path) return;
                let b = function(a) {
                    var b;
                    let c = a.ignoreHash ? null == (b = a.path) ? void 0 : b.replace(/#.*$/, "") : a.path,
                        d = c || "",
                        {
                            id: e
                        } = (0, g.B)({
                            pathname: d.replace(/\?.*$/, ""),
                            search: d.includes("?") ? "?".concat(d.split("?")[1]) : "",
                            origin: ""
                        });
                    return {
                        id: e || a.id,
                        accessedAt: "number" == typeof a.accessedAt ? a.accessedAt : Date.now(),
                        metadata: {
                            title: a.title,
                            path: c || "",
                            breadcrumb: a.hubBreadcrumb || void 0,
                            className: a.className,
                            ariaLabel: a.ariaLabel,
                            translatedCategoryDisplayText: a.translatedCategoryDisplayText,
                            documentationContentType: a.documentationContentType,
                            documentationSubType: a.documentationSubType,
                            documentationThirdType: a.documentationThirdType,
                            createdAtUtc: a.createdAtUtc,
                            updatedAtUtc: a.updatedAtUtc,
                            author: function(a) {
                                var b, c;
                                if (!a) return;
                                let d = "id" in a ? a.id : void 0,
                                    e = "hasVerifiedBadge" in a ? a.hasVerifiedBadge : void 0;
                                return {
                                    id: "string" == typeof d || "number" == typeof d ? d : void 0,
                                    name: null != (b = a.name) ? b : void 0,
                                    displayName: null != (c = a.displayName) ? c : void 0,
                                    hasVerifiedBadge: "boolean" == typeof e ? e : void 0
                                }
                            }(a.author),
                            description: a.description,
                            type: a.type,
                            isTitleCode: a.isTitleCode,
                            label: a.label,
                            ignoreHash: a.ignoreHash,
                            entityId: a.entityId,
                            contentType: a.hubType
                        }
                    }
                }(a);
                await g.C.addToRecentlyVisited(b)
            },
            async removeFromRecentlyVisited(a) {
                return await g.C.removeFromRecentlyVisited(a), this.getRecentlyVisited()
            }
        },
        fi = (0, h.f)()(() => ({
            emptyDiv: {
                marginTop: "-8px",
                height: "0px"
            }
        }));
    var fj = e.default.memo(a => {
        let {
            impressionRef: b,
            locale: c,
            onClickItem: f,
            searchSessionId: g
        } = a, {
            translate: h
        } = (0, d.A)(), {
            currentProduct: i,
            eventLogger: j
        } = cZ(), [k, l] = (0, e.useState)([]), {
            classes: m
        } = fi();
        return (0, e.useEffect)(() => {
            (async () => {
                l(await fh.getRecentlyVisited())
            })()
        }, []), (0, e.useEffect)(() => {
            g && 0 !== k.length && b.current !== g && (b.current = g, (a => {
                let {
                    eventLogger: b,
                    locale: c,
                    recentlyVisited: d,
                    currentProduct: e,
                    searchSessionId: f
                } = a;
                b.logImpressionEvent({
                    eventName: co.RecentlyVisitedImpression,
                    parameters: {
                        locale: c,
                        numVisited: d.length.toString(),
                        refPageUrl: window.location.pathname,
                        currentProduct: e,
                        searchSessionId: f,
                        visitedTitles: d.map(a => a.title).join("|"),
                        visitedUrls: d.map(a => a.path).join("|")
                    }
                })
            })({
                eventLogger: j,
                locale: c,
                recentlyVisited: k,
                currentProduct: i,
                searchSessionId: g
            }))
        }, [g, k, b, c, i, j]), k.length > 0 ? e.default.createElement(e4, {
            title: h("Label.RecentlyVisited"),
            isTitleClickable: !1,
            items: k,
            onRemove: a => {
                let b = k.find(b => b.id === a);
                b && (a => {
                    var b;
                    let {
                        eventLogger: c,
                        interaction: d,
                        item: e,
                        locale: f,
                        recentlyVisited: g,
                        currentProduct: h,
                        searchSessionId: i
                    } = a;
                    c.logClickEvent({
                        eventName: co.RecentlyVisitedDeleted,
                        parameters: {
                            interaction: d,
                            locale: f,
                            numVisited: g.length.toString(),
                            rank: g.indexOf(e).toString(),
                            refPageUrl: window.location.pathname,
                            currentProduct: h,
                            searchSessionId: i,
                            visitedTitle: e.title,
                            visitedUrl: null != (b = e.path) ? b : ""
                        }
                    })
                })({
                    eventLogger: j,
                    interaction: cq.Click,
                    item: b,
                    locale: c,
                    recentlyVisited: k,
                    currentProduct: i,
                    searchSessionId: g
                }), (async a => {
                    l(await fh.removeFromRecentlyVisited(a))
                })(a)
            },
            onClickItem: (a, b) => {
                (a => {
                    var b;
                    let {
                        eventLogger: c,
                        interaction: d,
                        item: e,
                        locale: f,
                        recentlyVisited: g,
                        currentProduct: h,
                        searchSessionId: i
                    } = a;
                    c.logClickEvent({
                        eventName: co.RecentlyVisitedClicked,
                        parameters: {
                            interaction: d,
                            locale: f,
                            numVisited: g.length.toString(),
                            rank: g.indexOf(e).toString(),
                            refPageUrl: window.location.pathname,
                            currentProduct: h,
                            searchSessionId: i,
                            visitedTitle: e.title,
                            visitedUrl: null != (b = e.path) ? b : ""
                        }
                    })
                })({
                    eventLogger: j,
                    interaction: b,
                    item: a,
                    locale: c,
                    recentlyVisited: k,
                    currentProduct: i,
                    searchSessionId: g
                }), f(a, b)
            }
        }) : e.default.createElement("div", {
            className: m.emptyDiv
        })
    });
    let fk = (0, h.f)()(a => ({
            container: {
                paddingBottom: "6px"
            },
            skeleton: {
                borderRadius: a.shape.borderRadius,
                margin: "6px 12px"
            }
        })),
        fl = () => {
            let {
                classes: a
            } = fk();
            return e.default.createElement(D.f, {
                container: !0,
                direction: "column",
                className: a.container
            }, Array.from({
                length: 7
            }, (b, c) => e.default.createElement(D.f, {
                item: !0,
                key: c
            }, e.default.createElement(E.f, {
                variant: "rectangular",
                height: 48,
                className: a.skeleton
            }))))
        },
        fm = (0, h.f)()(a => ({
            section: {
                display: "flex",
                flexDirection: "column"
            },
            sectionTitle: {
                padding: "8px 16px"
            },
            tileGrid: {
                display: "flex",
                flexWrap: "wrap",
                gap: 16,
                padding: "8px 16px"
            },
            tile: {
                display: "flex",
                flexDirection: "column",
                alignItems: "center",
                gap: "8px",
                flex: 1,
                color: a.palette.content.standard,
                textDecoration: "none",
                textAlign: "center",
                borderRadius: 6,
                "&:hover": {
                    textDecoration: "none"
                },
                "&:hover .storeTileIconBox, &:focus-visible .storeTileIconBox": {
                    backgroundColor: a.palette.states.hover
                }
            },
            tileIconBox: {
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                width: "100%",
                height: "64px",
                borderRadius: "8px",
                backgroundColor: a.palette.surface[400],
                color: a.palette.content.muted,
                transition: "background-color 120ms ease-in-out"
            },
            tileLabel: {
                lineHeight: "1.2",
                color: a.palette.content.standard
            }
        })),
        fn = a => {
            let {
                id: b,
                href: c,
                label: d,
                ariaLabel: f,
                index: g,
                Icon: h,
                classes: i,
                onClickItem: k
            } = a, l = (0, e.useRef)(null), {
                onKeyDownSearch: m
            } = d5(l), n = (0, e.useMemo)(() => eh(a => k({
                id: b,
                label: d,
                href: c,
                index: g
            }, a)), [b, d, c, g, k]);
            return e.default.createElement("a", {
                ref: l,
                href: c,
                tabIndex: 0,
                "data-search-navigation-element": d1.ListItem,
                onClick: a => {
                    k({
                        id: b,
                        label: d,
                        href: c,
                        index: g
                    }, ee(a) ? eg(a, !1) : cq.KeyboardEnter)
                },
                onAuxClick: n,
                onKeyDown: m,
                "aria-label": f,
                className: i.tile
            }, e.default.createElement("span", {
                className: "".concat(i.tileIconBox, " storeTileIconBox"),
                "aria-hidden": "true"
            }, e.default.createElement(h, null)), e.default.createElement(j.f, {
                variant: "caption",
                component: "span",
                className: i.tileLabel
            }, d))
        },
        fo = a => {
            let {
                query: b,
                onClickItem: c
            } = a, {
                robloxSiteDomain: f
            } = cZ(), {
                translate: g
            } = (0, d.A)(), {
                classes: h
            } = fm(), i = cW(f);
            return e.default.createElement("div", {
                className: h.section
            }, e.default.createElement(j.f, {
                variant: "tableHead",
                component: "h2",
                color: "secondary",
                className: h.sectionTitle
            }, g("Label.FilterByCategory") || "Filter by category"), e.default.createElement("div", {
                className: h.tileGrid
            }, fc.map((a, d) => {
                let f = g(a.translationKey) || a.fallbackLabel,
                    j = fd(i, a.storePath, b),
                    k = g("Label.StoreCategoryTileAriaLabel", {
                        category: f
                    }) || "".concat(f, " in the Creator Store");
                return e.default.createElement(fn, {
                    key: a.id,
                    id: a.id,
                    href: j,
                    label: f,
                    ariaLabel: k,
                    index: d,
                    Icon: a.Icon,
                    classes: h,
                    onClickItem: c
                })
            })))
        };
    var fp = ((bZ = {}).Hidden = "Hidden", bZ.NotReplicated = "NotReplicated", bZ.ReadOnly = "ReadOnly", bZ.NotScriptable = "NotScriptable", bZ.NotBrowsable = "NotBrowsable", bZ.NotCreatable = "NotCreatable", bZ.CanYield = "CanYield", bZ.Yields = "Yields", bZ.NoYield = "NoYield", bZ.Service = "Service", bZ.PlayerReplicated = "PlayerReplicated", bZ.OpenCloudSecurity = "OpenCloudSecurity", bZ.PluginSecurity = "PluginSecurity", bZ.CustomLuaState = "CustomLuaState", bZ.Deprecated = "Deprecated", bZ.Settings = "Settings", bZ.UserSettings = "UserSettings", bZ),
        fq = ((b$ = {}).OutputOnly = "OutputOnly", b$.InputOnly = "InputOnly", b$.Required = "Required", b$.Immutable = "Immutable", b$.Deprecated = "Deprecated", b$.Beta = "Beta", b$.Experimental = "Experimental", b$.Stable = "Stable", b$.RecommendedAlternatives = "RecommendedAlternatives", b$);
    let fr = a => {
            let b = String(a).toLowerCase();
            return b === fp.Deprecated.toLowerCase() || b === fq.Deprecated.toLowerCase()
        },
        fs = a => a.map(a => {
            var b;
            let c, d, e, f, h = a.documentationContentType;
            h === cb.LuaAPI ? c = el.EngineAPI : h === cb.CloudAPI ? c = el.CloudAPI : h === cb.DevForum ? c = el.Forum : h === cb.Video ? c = el.Videos : (cb.Article, c = el.Markdown);
            let i = h === cb.CreatorHub,
                {
                    displayTitle: j,
                    hubBreadcrumb: k
                } = i ? (e = (d = (b = a.title).split(g.$).map(a => a.trim()))[d.length - 1] || b.trim(), (f = d.length > 1 ? d.slice(0, -1) : []).length > 0 && f[f.length - 1] === e && (f = f.slice(0, -1)), {
                    displayTitle: e,
                    hubBreadcrumb: f.length > 0 ? f.join(g.$) : void 0
                }) : {
                    displayTitle: a.title,
                    hubBreadcrumb: void 0
                },
                l = i ? a.experienceName : void 0,
                m = i ? null != k ? k : a.breadcrumb || void 0 : void 0,
                n = i ? a.creatorName : void 0;
            return {
                ...a,
                title: j,
                translatedCategoryDisplayText: a.category,
                id: a.url,
                path: a.url,
                resultRef: a,
                type: c,
                createdAtUtc: a.createdAtUtc,
                updatedAtUtc: a.updatedAtUtc,
                entityName: l,
                hubBreadcrumb: m,
                authorName: n
            }
        }),
        ft = (a, b) => {
            var c, d;
            let e = {},
                f = [];
            for (let b of a) {
                let a = null != (c = b.documentationContentType) ? c : cb.Article,
                    d = e[a];
                d ? d.push(b) : (e[a] = [b], f.push(a))
            }
            let g = f.length,
                h = null != b && g > 1 ? b : void 0,
                i = {},
                j = {},
                k = 0;
            for (let a of f) {
                let b = (null != (d = e[a]) ? d : []).slice(0, h);
                i[a] = b, j[a] = fs(b), k += b.length
            }
            return {
                resultsByContentType: i,
                searchListItems: j,
                numberOfCategories: g,
                numberOfItems: k
            }
        },
        fu = (a, b) => ({
            key: a,
            isSemantic: !!b.isSemantic,
            hubQueryVersion: b.hubQueryVersion
        }),
        fv = e.useLayoutEffect,
        fw = {},
        fx = {},
        fy = {},
        fz = (a, b) => "".concat(a, "-").concat(b),
        fA = e.default.memo(a => {
            let {
                recommendation: b,
                onClickRecommendation: c,
                listItemClasses: d,
                translate: f
            } = a, g = (0, e.useRef)(null), {
                onKeyDownSearch: h
            } = d5(g), [i, k] = (0, e.useState)(ep);
            return e.default.createElement(s.f, {
                key: b,
                ref: g,
                className: d.listItem,
                tabIndex: 0,
                "data-search-navigation-element": d1.ListItem,
                onKeyDown: a => {
                    d_(a) ? c(b) : h(a)
                },
                onFocus: () => {
                    k({
                        Icon: eJ
                    })
                },
                onBlur: () => {
                    k(ep)
                },
                onClick: () => {
                    c(b)
                }
            }, e.default.createElement(t.f, {
                className: d.listItemIcon,
                "aria-hidden": "true"
            }, e.default.createElement(eN, null)), e.default.createElement(u.f, {
                className: d.listItemText,
                primaryTypographyProps: {
                    color: "inherit"
                },
                primary: e.default.createElement(j.f, {
                    variant: "body2",
                    component: "span",
                    color: "primary",
                    "aria-label": f("Label.Title")
                }, b)
            }), e.default.createElement(w.f, {
                className: d.listItemSecondaryAction
            }, e.default.createElement(i.Icon, {
                fontSize: "small",
                color: "inherit",
                "aria-hidden": "true"
            })))
        });
    fA.displayName = "RecommendationListItem";
    let fB = a => {
            let {
                open: b,
                searchSessionId: c
            } = a, f, g, {
                translate: h
            } = (0, d.A)(), {
                locale: i
            } = (0, d.z)(), j = null != i ? i : d.v.English, {
                classes: k
            } = eW({}), {
                setSearchDialogOpenWithEvent: l
            } = c1(), {
                currentProduct: m,
                eventLogger: n,
                searchQuality: o
            } = cZ(), p = function() {
                let {
                    robloxSiteDomain: a
                } = cZ();
                return (0, e.useMemo)(() => {
                    var b;
                    let c;
                    return b = new aa(new Q.x({
                        robloxSiteDomain: a,
                        basePath: cX("creator-resources-search-api", a),
                        credentials: "include",
                        enableMrRouter: !0
                    })), c = async a => {
                        var c, d, e, f, g, h, i, j, k;
                        let l, m, n = null != (c = a.documentationContentType) ? c : "";
                        "CreatorHub" === n ? l = ["CreatorHub"] : "Learn" === n ? l = ["Article", "CloudApi", "DevForum", "LuaApi", "Video"] : n && (l = [n]), m = (null == l ? void 0 : l.length) === 1 && "CreatorHub" === l[0] ? 200 : "Learn" === n ? 100 : null != (d = a.pageSize) ? d : 100;
                        let o = {
                                query: null != (e = a.keyword) ? e : "",
                                locale: null != (f = a.locale) ? f : "",
                                searchSessionId: null != (g = a.searchSessionId) ? g : "",
                                limit: m,
                                isFuzzyMatch: null != (h = a.isFuzzyMatch) && h,
                                contentType: l,
                                subType: a.documentationSubType ? [a.documentationSubType] : void 0,
                                thirdType: a.documentationThirdType ? [a.documentationThirdType] : void 0,
                                entityId: null != (i = a.tag) ? i : ""
                            },
                            p = (k = await b.searchSearchCreatorHub({
                                searchSearchCreatorHubRequest: o
                            })).results ? {
                                searchSessionId: k.searchSessionId,
                                totalResults: k.totalResults,
                                isSemantic: !0,
                                isQueryUnderstandApplied: k.isQueryUnderstandApplied,
                                hubQueryVersion: k.hubQueryVersion,
                                isError: !1,
                                results: k.results.map(a => {
                                    var b, c, d, e, f, g, h, i, j;
                                    return {
                                        elasticsearchDocumentId: a.elasticsearchDocumentId,
                                        identifier: a.identifier,
                                        title: a.title,
                                        displayedSummary: a.displayedSummary,
                                        documentationContentType: cl(null != (b = a.contentType) ? b : ""),
                                        documentationSubType: cm(null != (c = a.subType) ? c : ""),
                                        documentationThirdType: cn(null != (d = a.thirdType) ? d : ""),
                                        resultTargetReference: a.resultTargetReference,
                                        url: null != (e = a.resultTargetReference) ? e : null,
                                        tags: a.tags,
                                        labels: a.labels,
                                        highlightedTitle: a.highlightedTitle,
                                        highlightedDisplayedSummary: a.highlightedDisplayedSummary,
                                        createdAtUtc: a.createdAtUtc,
                                        updatedAtUtc: a.updatedAtUtc,
                                        views: a.views,
                                        clicks: a.clicks,
                                        author: a.author ? {
                                            name: null != (f = a.author.name) ? f : ""
                                        } : void 0,
                                        entityId: null != (g = a.entityId) ? g : void 0,
                                        breadcrumb: null != (h = a.breadcrumb) ? h : void 0,
                                        experienceName: null != (i = a.entityName) ? i : void 0,
                                        creatorName: null != (j = a.creatorName) ? j : void 0
                                    }
                                })
                            } : {
                                hubQueryVersion: k.hubQueryVersion,
                                isError: !1,
                                results: []
                            },
                            q = (null != (j = a.locale) ? j : "").toLowerCase();
                        return q && (p.results = p.results.map(a => {
                            let b = a.documentationContentType;
                            if (b === O.DocumentationContentType.CreatorHub || b === O.DocumentationContentType.Video || b === O.DocumentationContentType.DevForum) return a;
                            let c = a.url;
                            return !c || /^\/[a-z]{2}-[a-z0-9]{2}\//.test(c) ? a : {
                                ...a,
                                url: "/".concat(q).concat(c)
                            }
                        })), p
                    }, {
                        async search(a) {
                            let {
                                keyword: b,
                                documentationContentType: d = "",
                                documentationSubType: e = "",
                                documentationThirdType: f = "",
                                tag: g = "",
                                isFuzzyMatch: h = !1,
                                pageSize: i = 10,
                                pageIndex: j,
                                locale: k = "",
                                searchSessionId: l
                            } = a, m = async (a, b, d) => {
                                try {
                                    let e = await c(a);
                                    if ((!e.results || 0 === e.results.length) && k && !d) {
                                        let c = {
                                                ...a,
                                                locale: ""
                                            },
                                            d = await m(c, b, !0);
                                        if (!d || !d.results || 0 === d.results.length) return {
                                            hubQueryVersion: c3(e.hubQueryVersion, null == d ? void 0 : d.hubQueryVersion),
                                            isError: !1,
                                            results: []
                                        };
                                        let f = d.results.map(a => {
                                            let {
                                                elasticsearchDocumentId: b,
                                                url: c,
                                                documentationContentType: d
                                            } = a;
                                            if (!b || !c) return a;
                                            let e = b.split(":"),
                                                f = e[e.length - 1].toLowerCase();
                                            return ("en-us" === f || !/^[a-z]{2}-[a-z]{2}$/.test(f) || d && [O.DocumentationContentType.Video, O.DocumentationContentType.DevForum].concat([cb.CreatorHub]).includes(d) || /^\/[a-z]{2}-[a-z]{2}\/.*$/.test(c)) && (f = ""), {
                                                ...a,
                                                url: f ? "/".concat(f).concat(c) : c
                                            }
                                        });
                                        return {
                                            ...d,
                                            hubQueryVersion: c3(e.hubQueryVersion, d.hubQueryVersion),
                                            results: f
                                        }
                                    }
                                    return e
                                } catch (c) {
                                    if (function(a) {
                                            if ("object" != typeof a || null === a || !("response" in a)) return !1;
                                            let b = a.response;
                                            if ("object" != typeof b || null === b || !("status" in b)) return !1;
                                            let c = b.status;
                                            return "number" == typeof c && c >= 500 && c < 600
                                        }(c) && b < 3) {
                                        let c;
                                        return await (c = 200 * (b + 1), new Promise(a => {
                                            setTimeout(a, c)
                                        })), m(a, b + 1, d)
                                    }
                                    return c2("searchClient: failed to fetch search results ".concat(c instanceof Error ? c.message : String(c))), {
                                        isError: !0,
                                        results: []
                                    }
                                }
                            };
                            return m({
                                keyword: b,
                                isFuzzyMatch: h,
                                documentationContentType: d,
                                documentationSubType: e,
                                documentationThirdType: f,
                                tag: g,
                                pageIndex: j,
                                pageSize: i,
                                locale: k,
                                searchSessionId: l
                            }, 0, !1)
                        }
                    }
                }, [a])
            }(), {
                displayFilter: q,
                setDisplayFilter: r,
                clearFilters: s,
                presetFilters: t,
                shouldShowFilterChips: u,
                shouldShowSubcategoryChips: w,
                isFilterDefault: y,
                maxResultsPerCategory: A
            } = (0, e.useContext)(dZ), B = (0, e.useRef)(null), E = (0, e.useRef)(null), K = (0, e.useMemo)(() => ({
                onEntered: () => {
                    var a;
                    return null == (a = B.current) ? void 0 : a.focus()
                }
            }), []), [L, M] = (0, e.useState)(d9), N = L !== d9 ? L : q, [R, S] = (0, e.useState)(""), T = (0, P.k)(R, 450), [U, V] = (0, e.useState)(null), [W, X] = (0, e.useState)(""), [Y, Z] = (0, e.useState)({
                key: "",
                isSemantic: !1
            }), [$, _] = (0, e.useState)(!1), [ab, ac] = (0, e.useState)(!1), [ad, ae] = (0, e.useState)(!1), [af, ag] = (0, e.useState)([]), {
                storeResults: ah,
                isStoreLoading: ai,
                storeResultsQuery: aj
            } = function(a) {
                let {
                    query: b,
                    isContentTypeFilterDefault: c,
                    isDisplayFilterDefault: d,
                    displayFilter: f,
                    searchSessionId: g,
                    locale: h,
                    translate: i
                } = a, j = function() {
                    let {
                        robloxSiteDomain: a
                    } = cZ();
                    return (0, e.useMemo)(() => {
                        let b = new Q.x({
                            robloxSiteDomain: a,
                            basePath: cX("toolbox-service", a),
                            credentials: "include",
                            enableMrRouter: !0
                        });
                        return function(a, b) {
                            let {
                                robloxSiteDomain: c,
                                frontendFlagsApi: d
                            } = b, e, f, g = cW(c);
                            return {
                                isAssetVersionInUrlEnabled: () => void 0 !== e ? Promise.resolve(e) : null != f ? f : f = (async () => {
                                    let a, b = new AbortController,
                                        c = new Promise((c, d) => {
                                            a = setTimeout(() => {
                                                b.abort(), d(Error("flag request timed out"))
                                            }, 1e3)
                                        });
                                    try {
                                        var g;
                                        return e = (null == (g = (await Promise.race([d.frontendFlagsGetValues({
                                            flags: [d7]
                                        }, {
                                            signal: b.signal
                                        }), c])).data) ? void 0 : g[d7]) === !0
                                    } catch (a) {
                                        return !1
                                    } finally {
                                        clearTimeout(a), f = void 0
                                    }
                                })(),
                                async search(b) {
                                    var c, d;
                                    let {
                                        query: e,
                                        limit: f = 10
                                    } = b, h, i = e.trim();
                                    if (0 === i.length) return {
                                        isError: !1,
                                        results: []
                                    };
                                    let j = Math.max(1, Math.ceil(f / d6.length)),
                                        k = await Promise.allSettled(d6.map((b, c) => {
                                            let {
                                                categoryType: d,
                                                categoryPath: e
                                            } = b;
                                            return (async (b, c, d, e, f) => {
                                                var h;
                                                let i = {
                                                        searchCategoryType: c,
                                                        query: b,
                                                        maxPageSize: f,
                                                        ...null != d && {
                                                            categoryPath: d
                                                        }
                                                    },
                                                    j = async b => {
                                                        try {
                                                            return await a.toolboxSearchCreatorStoreAssets({
                                                                searchCreatorStoreAssetsRequest: i
                                                            })
                                                        } catch (a) {
                                                            if (function(a) {
                                                                    if ("object" != typeof a || null === a || !("response" in a)) return !1;
                                                                    let b = a.response;
                                                                    if ("object" != typeof b || null === b || !("status" in b)) return !1;
                                                                    let c = b.status;
                                                                    return "number" == typeof c && c >= 500 && c < 600
                                                                }(a) && b < 3) {
                                                                let a;
                                                                return await (a = 200 * (b + 1), new Promise(b => {
                                                                    setTimeout(b, a)
                                                                })), j(b + 1)
                                                            }
                                                            throw a
                                                        }
                                                    };
                                                return (null != (h = (await j(0)).creatorStoreAssets) ? h : []).map(a => (function(a, b, c, d) {
                                                    var e, f, g, h, i, j, k, l;
                                                    let m, n, o, p = a.asset;
                                                    if (!p) return null;
                                                    let q = p.id;
                                                    if ("number" != typeof q) return null;
                                                    let r = null != (e = null == (k = p.previewAssets) || null == (j = k.imagePreviewAssets) ? void 0 : j[0]) ? e : null,
                                                        s = a.creatorStoreProduct,
                                                        t = function(a) {
                                                            var b, c, d, e;
                                                            if (!a) return null;
                                                            let f = null == (d = a.quantity) ? void 0 : d.significand,
                                                                g = null != (b = null == (e = a.quantity) ? void 0 : e.exponent) ? b : 0;
                                                            if ("number" != typeof f) return null;
                                                            let h = f * 10 ** g;
                                                            if (!Number.isFinite(h) || h < 0) return null;
                                                            let i = null != (c = a.currencyCode) ? c : "Robux",
                                                                j = "Robux" === i ? Math.round(h) : Number(h.toFixed(Math.max(0, -Math.min(g, 0))));
                                                            return {
                                                                currencyCode: i,
                                                                amount: j
                                                            }
                                                        }(null == s ? void 0 : s.purchasePrice);
                                                    return (null == s ? void 0 : s.purchasePrice) && t && 0 !== t.amount ? (m = !1, n = t) : (m = !0, n = null), {
                                                        id: q,
                                                        name: null != (f = p.name) ? f : "",
                                                        description: null != (g = p.description) ? g : "",
                                                        assetTypeId: null != (h = p.assetTypeId) ? h : null,
                                                        categoryType: b,
                                                        categoryPath: c,
                                                        creatorName: null != (i = null == (l = a.creator) ? void 0 : l.name) ? i : "",
                                                        thumbnailAssetId: r,
                                                        url: "".concat(d, "/store/asset/").concat(q),
                                                        revisionId: null != (o = p.revisionId) && d8.test(o) ? Number(o) : null,
                                                        isFree: m,
                                                        price: n
                                                    }
                                                })(a, c, d, g)).filter(a => null !== a).map(a => ({
                                                    ...a,
                                                    categoryIndex: e
                                                }))
                                            })(i, d, e, c, j)
                                        })),
                                        l = [],
                                        m = function(a, b) {
                                            let c = [],
                                                d = new Set,
                                                e = a.map(() => 0),
                                                f = !1;
                                            for (; !f && c.length < b;) {
                                                f = !0;
                                                for (let g = 0; g < a.length; g += 1) {
                                                    let h = a[g];
                                                    for (; e[g] < h.length && d.has(h[e[g]].id);) e[g] += 1;
                                                    let i = e[g];
                                                    if (i < h.length && (d.add(h[i].id), c.push(h[i]), e[g] = i + 1, f = !1, c.length >= b)) break
                                                }
                                            }
                                            return c
                                        }((c = k.map(a => "fulfilled" === a.status ? a.value : (l.push(a.reason instanceof Error ? a.reason.message : String(a.reason)), [])), d = d6.map(a => null != a.categoryPath), h = new Map, c.forEach((a, b) => {
                                            a.forEach(a => {
                                                let c = h.get(a.id);
                                                void 0 === c ? h.set(a.id, b) : d[b] && !d[c] && h.set(a.id, b)
                                            })
                                        }), c.map((a, b) => a.filter(a => h.get(a.id) === b))), f),
                                        n = l.length > 0 && 0 === m.length;
                                    return n && c2("toolboxSearchClient: failed to fetch creator store assets: ".concat(l.join("; "))), {
                                        isError: n,
                                        results: m
                                    }
                                }
                            }
                        }(new aM(b), {
                            robloxSiteDomain: a,
                            frontendFlagsApi: new aL(b)
                        })
                    }, [a])
                }(), {
                    eventLogger: k,
                    currentProduct: l
                } = cZ(), [m, n] = (0, e.useState)([]), [o, p] = (0, e.useState)(!1), [q, r] = (0, e.useState)(""), s = (0, e.useRef)(new Map);
                return (0, e.useEffect)(() => {
                    if (0 === b.length) {
                        n([]), r(""), p(!1);
                        return
                    }
                    if (!(c && (d || f === cd))) {
                        n([]), r(b), p(!1);
                        return
                    }
                    let a = s.current.get(b),
                        e = !1;
                    return null != a ? ((async () => {
                        let c = await j.isAssetVersionInUrlEnabled();
                        e || (n(eu(a.results, a.searchSessionId, h, i, c)), r(b), p(!1))
                    })(), () => {
                        e = !0
                    }) : (p(!0), (async () => {
                        try {
                            let [a, c] = await Promise.all([j.search({
                                query: b,
                                limit: 14
                            }), j.isAssetVersionInUrlEnabled()]);
                            if (e) return;
                            let d = eu(a.results, g, h, i, c);
                            n(d), r(b), p(!1), !a.isError && (s.current.set(b, {
                                results: a.results,
                                searchSessionId: g
                            }), d.length > 0 && ef({
                                eventLogger: k,
                                category: "Store",
                                interaction: cq.Input,
                                isRecommended: !1,
                                isSemantic: !1,
                                locale: h,
                                query: b,
                                currentProduct: l,
                                searchResults: d.flatMap(a => a.resultRef ? [a.resultRef] : []),
                                searchSessionId: g
                            }))
                        } catch (a) {
                            if (e) return;
                            c2("useStoreSearch: failed to fetch Store search results ".concat(a instanceof Error ? a.message : String(a))), n([]), r(b), p(!1)
                        }
                    })(), () => {
                        e = !0
                    })
                }, [b, c, d, f]), {
                    storeResults: m,
                    isStoreLoading: o,
                    storeResultsQuery: q
                }
            }({
                query: (null != U ? U : T).trim(),
                isContentTypeFilterDefault: L === d9,
                isDisplayFilterDefault: y,
                displayFilter: q,
                searchSessionId: c,
                locale: j,
                translate: h
            }), ak = (0, e.useRef)(null), al = (0, e.useRef)(null), am = (null != U ? U : T).trim(), an = L === d9, ao = an && y, ap = (0, e.useMemo)(() => L !== d9 ? L : y ? d9 : "Hub" === q ? cb.CreatorHub : q === cc ? cc : d9, [L, q, y]), aq = an ? A : void 0, {
                searchListItems: ar,
                resultsByContentType: as,
                numberOfItems: at
            } = (0, e.useMemo)(() => ft(af, aq), [af, aq]), au = 0 === R.length, av = at + ah.length;
            f = au || 0 === am.length ? an ? "null" : "nothing" : av > 0 ? "items" : $ || ai || "" === W ? "loading" : "empty";
            let aw = ao && "loading" !== f && dO(),
                ax = u && an && ["null", "items"].includes(f),
                {
                    classes: ay
                } = e6({
                    isSearchContentNothing: "nothing" === f
                }),
                az = (0, e.useMemo)(() => {
                    let a = Object.values(as).flat(),
                        b = ah.map(a => a.resultRef).filter(a => !!a);
                    return q === cd ? b : [...a, ...b]
                }, [as, ah, q]),
                aA = (q === cd ? aj === am : Y.key === fz(am, ap)) && ("items" === f || "empty" === f),
                aB = ao ? "" : N;
            (0, e.useEffect)(() => {
                if (b) {
                    if (0 === R.length || 0 === am.length) null == o || o.clearQuery();
                    else if (aA) {
                        var a, c;
                        let b = new Map(az.map(a => [a.url, a])),
                            d = Array.from(null != (a = null == (c = E.current) ? void 0 : c.querySelectorAll("[data-search-result-url]")) ? a : []).flatMap(a => {
                                var c;
                                let d = b.get(null != (c = a.getAttribute("data-search-result-url")) ? c : "");
                                return d ? [d] : []
                            });
                        null == o || o.showResults({
                            query: am,
                            typeFilter: aB,
                            isRecommended: ab,
                            results: d,
                            ...{
                                isSemantic: q !== cd && Y.isSemantic,
                                hubQueryVersion: Y.hubQueryVersion
                            },
                            isError: ad
                        })
                    }
                }
            }, [o, b, R, am, aA, aB, ab, ad, q, Y, az]), (0, e.useEffect)(() => {
                b && t()
            }, [b, t]), fv(() => {
                E.current && (E.current.scrollTop = 0)
            }, [q]), (0, e.useEffect)(() => {
                0 === R.length && e.default.startTransition(() => {
                    ag([]), X(""), _(!1)
                })
            }, [R]), (0, e.useEffect)(() => {
                let a;
                ae(!1);
                let b = !1;
                return (async () => {
                    var d, f;
                    let g, i;
                    if (0 === am.length) return e.default.startTransition(() => {
                        ag([]), X(""), _(!1)
                    });
                    let k = fz(am, ap);
                    if (k in fw) {
                        let a = null != (d = fw[k]) ? d : [];
                        e.default.startTransition(() => {
                            var b;
                            ag(a), X(am), Z(fu(k, {
                                isSemantic: null != (b = fx[k]) && b,
                                hubQueryVersion: fy[k]
                            })), _(!1)
                        });
                        return
                    }
                    a = setTimeout(() => {
                        _(!0)
                    }, 300);
                    try {
                        if (g = await p.search({
                                locale: j,
                                keyword: am,
                                pageSize: 20,
                                documentationContentType: ap,
                                searchSessionId: c
                            }), b) return;
                        i = (f = g).results ? f.results.map(a => {
                            var b, c, d, e, g, i, j, k, l;
                            return {
                                searchSessionId: null != (b = f.searchSessionId) ? b : "",
                                title: a.highlightedTitle || a.title || "",
                                description: a.highlightedDisplayedSummary || a.displayedSummary || "",
                                url: null != (c = a.url) ? c : "",
                                category: null != (d = ((a, b) => {
                                    let {
                                        documentationContentType: c,
                                        documentationSubType: d,
                                        documentationThirdType: e
                                    } = a;
                                    if (null === c) return null;
                                    if (c === cb.LuaAPI) return null === d ? b("Label.Engine") : null === e ? b("Label.".concat(d)) : "".concat(b("Label.".concat(d)), " ").concat(b("Label.".concat(e)));
                                    if (c === cb.Article) return b("Label.".concat(d));
                                    if (c === cb.CloudAPI) return c4(a).map(a => b(a)).join(" ");
                                    if (c === cb.Video) return b("Label.Video");
                                    if (c === cb.DevForum) {
                                        let a = b("Label.DevForum");
                                        return null === d ? a : null === e ? "".concat(a, " ").concat(b("Label.".concat(d))) : "".concat(a, " ").concat(b("Label.".concat(d)), " ").concat(b("Label.".concat(e)))
                                    }
                                    return "".concat(c, " ").concat(null != d ? d : "", " ").concat(null != e ? e : "")
                                })(a, h)) ? d : "",
                                documentationContentType: a.documentationContentType,
                                documentationSubType: a.documentationSubType,
                                documentationThirdType: a.documentationThirdType,
                                categoryTranslationLabels: c4(a),
                                deprecated: null != (e = (a.documentationContentType === cb.LuaAPI || a.documentationContentType === cb.CloudAPI) && (null == (l = a.tags) ? void 0 : l.some(fr))) && e,
                                isSemantic: null != (g = f.isSemantic) && g,
                                isQueryUnderstandApplied: f.isQueryUnderstandApplied,
                                createdAtUtc: null != (i = a.createdAtUtc) ? i : "",
                                updatedAtUtc: null != (j = a.updatedAtUtc) ? j : "",
                                views: a.views,
                                clicks: a.clicks,
                                author: a.author,
                                entityId: a.entityId,
                                breadcrumb: null != (k = a.breadcrumb) ? k : "",
                                experienceName: a.experienceName,
                                creatorName: a.creatorName
                            }
                        }) : [];
                        let a = ft(i, aq);
                        ef({
                            eventLogger: n,
                            category: N,
                            interaction: cq.Input,
                            isRecommended: ab,
                            isSemantic: !!g.isSemantic,
                            isQueryUnderstandApplied: g.isQueryUnderstandApplied,
                            locale: j,
                            query: am,
                            currentProduct: m,
                            searchResults: Object.values(a.resultsByContentType).flat(),
                            searchSessionId: c
                        })
                    } catch (b) {
                        c2("SearchDialogV2: failed to fetch search results ".concat(b instanceof Error ? b.message : String(b))), ae(!0), clearTimeout(a), e.default.startTransition(() => {
                            ag([]), X(am), Z({
                                key: k,
                                isSemantic: !1
                            }), _(!1)
                        });
                        return
                    }
                    clearTimeout(a), e.default.startTransition(() => {
                        ae(g.isError), ag(i), X(am), Z(fu(k, g)), _(!1)
                    }), g.isError || (fw[k] = i, fx[k] = !!g.isSemantic, fy[k] = g.hubQueryVersion)
                })(), () => {
                    b = !0, a && clearTimeout(a)
                }
            }, [am, ap]), (0, e.useEffect)(() => {
                U && V(null)
            }, [U]);
            let aC = ec.find(a => a.value === L),
                aD = ea.find(a => a.value === q),
                aE = (0, e.useCallback)((a, b) => {
                    var d;
                    null == (d = B.current) || d.focus(), (a.value !== q || y) && (r(a.value), M(d9), ej({
                        eventLogger: n,
                        category: a.value,
                        interaction: b,
                        isRecommended: ab,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchResults: az,
                        searchSessionId: c
                    }))
                }, [n, q, y, r, ab, j, R, m, az, c]),
                aF = (0, e.useCallback)((a, b) => {
                    var d;
                    null == (d = B.current) || d.focus(), "" !== a.value && (s(), M(d9), ek({
                        eventLogger: n,
                        category: a.value,
                        interaction: b,
                        isRecommended: ab,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchResults: az,
                        searchSessionId: c
                    }))
                }, [n, s, ab, j, R, m, az, c]),
                aG = (0, e.useCallback)(() => {
                    var a;
                    S(""), M(d9), s(), null == (a = B.current) || a.focus()
                }, [S, s]),
                aH = (0, e.useCallback)(a => {
                    aG(), ac(!1), l({
                        searchDialogOpen: !1,
                        interaction: a
                    })
                }, [aG, l]),
                aI = (0, e.useCallback)(a => {
                    if (au && "Backspace" === a.key) aG(), ek({
                        eventLogger: n,
                        category: N,
                        interaction: cq.KeyboardBackspace,
                        isRecommended: ab,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchResults: af,
                        searchSessionId: c
                    });
                    else if ("ArrowDown" === a.key) {
                        a.preventDefault();
                        let b = d4()[0];
                        b && b.focus()
                    }
                }, [n, N, R, au, ab, j, aG, m, af, c]),
                aJ = (0, e.useCallback)((a, b) => {
                    var d;
                    null == (d = B.current) || d.focus(), a.value !== L && (M(a.value), ej({
                        eventLogger: n,
                        category: a.value,
                        interaction: b,
                        isRecommended: ab,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchResults: af,
                        searchSessionId: c
                    }))
                }, [n, L, ab, j, R, m, af, c]),
                aK = (0, e.useCallback)((a, b) => {
                    var d;
                    null == (d = B.current) || d.focus(), a.value !== d9 && (M(d9), ek({
                        eventLogger: n,
                        category: a.value,
                        interaction: b,
                        isRecommended: ab,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchResults: af,
                        searchSessionId: c
                    }))
                }, [n, ab, j, R, m, af, c]),
                aN = (0, e.useCallback)(a => {
                    S(a.target.value), ac(!1)
                }, []),
                aO = (0, e.useCallback)((a, b) => {
                    ei(b) || aH(cq.SearchCompleted)
                }, [aH]),
                aP = a => {
                    ac(!0), V(a), S(a), (a => {
                        let {
                            eventLogger: b,
                            interaction: c,
                            locale: d,
                            query: e,
                            recommendation: f,
                            currentProduct: g,
                            searchSessionId: h
                        } = a;
                        b.logClickEvent({
                            eventName: co.RecommendationClicked,
                            parameters: {
                                interaction: c,
                                locale: d,
                                query: e,
                                recommendation: f,
                                refPageUrl: window.location.pathname,
                                currentProduct: g,
                                searchSessionId: h
                            }
                        })
                    })({
                        eventLogger: n,
                        interaction: cq.Click,
                        locale: j,
                        query: R,
                        recommendation: a,
                        currentProduct: m,
                        searchSessionId: c
                    })
                },
                aQ = a => {
                    ee(a) && aC && aK(aC, cq.ClickCategoryPill)
                },
                aR = a => {
                    ee(a) && aD && aF(aD, cq.ClickCategoryPill)
                },
                aT = e.default.createElement(v.f, {
                    label: h("".concat(null == aC ? void 0 : aC.translationKey)) || (null == aC ? void 0 : aC.fallbackLabel),
                    className: ay.searchFilterChip,
                    size: "small",
                    color: "secondary",
                    tabIndex: 0,
                    onClick: aQ,
                    onKeyDown: a => {
                        d_(a) && aC && aK(aC, cq.KeyboardEnterCategoryPill)
                    },
                    deleteIcon: e.default.createElement(z.f, {
                        color: "secondary",
                        fontSize: "small"
                    }),
                    onDelete: aQ
                }),
                aU = e.default.createElement(v.f, {
                    label: h("".concat(null == aD ? void 0 : aD.translationKey)) || (null == aD ? void 0 : aD.fallbackLabel),
                    className: ay.searchFilterChip,
                    size: "small",
                    color: "secondary",
                    tabIndex: 0,
                    onClick: aR,
                    onKeyDown: a => {
                        d_(a) && aD && aF(aD, cq.KeyboardEnterCategoryPill)
                    },
                    deleteIcon: e.default.createElement(z.f, {
                        color: "secondary",
                        fontSize: "small"
                    }),
                    onDelete: aR
                }),
                aV = !y,
                aW = L !== d9;
            return e.default.createElement(F.f, {
                "aria-label": h("Label.Search"),
                open: b,
                TransitionProps: K,
                onClose: (a, b) => {
                    "escapeKeyDown" === b ? aH(cq.KeyboardEscape) : aH(cq.ModalClickOut)
                },
                maxWidth: "XXLarge",
                classes: {
                    paper: ay.dialogPaper
                }
            }, e.default.createElement(eA, null, e.default.createElement(G.f, {
                className: ay.dialogContent
            }, e.default.createElement("div", {
                className: ay.searchContainer
            }, e.default.createElement(H.f, {
                label: null,
                fullWidth: !0,
                autoComplete: "off",
                id: d2,
                placeholder: h("Label.Search") || "Search",
                value: R,
                onChange: aN,
                onKeyDown: aI,
                inputRef: B,
                InputProps: {
                    startAdornment: e.default.createElement(I.f, {
                        position: "start",
                        className: ay.searchStartAdornment
                    }, e.default.createElement(eN, null), aV && aU, aW && aT),
                    endAdornment: aV || aW || !au ? e.default.createElement(I.f, {
                        position: "end"
                    }, e.default.createElement(x.f, {
                        "aria-label": h("Label.ClearSearch") || "Clear Search",
                        size: "small",
                        onClick: () => {
                            (a => {
                                let {
                                    eventLogger: b,
                                    category: c,
                                    interaction: d,
                                    isRecommended: e,
                                    locale: f,
                                    query: g,
                                    currentProduct: h,
                                    searchResults: i,
                                    searchSessionId: j
                                } = a;
                                b.logClickEvent({
                                    eventName: co.QueryCleared,
                                    parameters: {
                                        interaction: d,
                                        isRecommended: e.toString(),
                                        locale: f,
                                        numResults: i.length.toString(),
                                        query: g,
                                        refPageUrl: window.location.pathname,
                                        currentProduct: h,
                                        searchSessionId: j,
                                        typeFilter: c
                                    }
                                })
                            })({
                                eventLogger: n,
                                category: N,
                                interaction: cq.Click,
                                isRecommended: ab,
                                locale: j,
                                query: R,
                                currentProduct: m,
                                searchResults: af,
                                searchSessionId: c
                            }), aG()
                        }
                    }, e.default.createElement(z.f, {
                        color: "secondary",
                        fontSize: "small"
                    }))) : e.default.createElement(I.f, {
                        position: "end"
                    }, e.default.createElement(ew, {
                        keys: (g = (0, aS.W)()) === aS.o.Windows || g === aS.o.Linux || g === aS.o.Unix ? ["Ctrl", "K"] : g === aS.o.macOS ? ["⌘", "K"] : []
                    })),
                    inputProps: {
                        className: ay.searchInput,
                        "aria-label": "".concat(h("Label.Search"), ". ").concat(h("Description.SearchScreenReaderHelpText"))
                    },
                    classes: {
                        root: ay.searchInputOutlineRoot,
                        notchedOutline: ay.searchInputOutline
                    }
                }
            }), "nothing" !== f && e.default.createElement(J.f, {
                className: ay.searchDivider
            })), "null" === f && e.default.createElement(fj, {
                impressionRef: ak,
                onClickItem: aO,
                locale: j,
                searchSessionId: c
            }), "loading" === f && e.default.createElement(fl, null), "empty" === f && e.default.createElement(D.f, {
                item: !0
            }, e.default.createElement("div", {
                className: ay.emptyResults
            }, ad ? h("Label.ResultsErrorTryAgain") : h("Label.NoResultsFoundTryAgain"))), e.default.createElement(D.f, {
                ref: E,
                item: !0,
                container: !0,
                direction: "column",
                wrap: "nowrap",
                "data-list-container": d0.List,
                className: ay.resultsContainer
            }, "items" === f && e.default.createElement(e5, {
                searchListItems: ar,
                storeItems: ah,
                isContentTypeFilterDefault: an,
                onClickItem: (a, b) => {
                    (a => {
                        let {
                            eventLogger: b,
                            category: c,
                            interaction: d,
                            isRecommended: e,
                            locale: f,
                            query: g,
                            currentProduct: h,
                            searchResult: i,
                            searchResults: j,
                            searchSessionId: k
                        } = a;
                        b.logClickEvent({
                            eventName: co.ResultClicked,
                            parameters: {
                                interaction: d,
                                isRecommended: e.toString(),
                                isSemantic: (!!i.isSemantic).toString(),
                                ...void 0 !== i.isQueryUnderstandApplied ? {
                                    isQueryUnderstandApplied: i.isQueryUnderstandApplied.toString()
                                } : {},
                                locale: f,
                                query: g,
                                rank: j.indexOf(i).toString(),
                                refPageUrl: window.location.pathname,
                                resultTitle: i.title,
                                resultUrl: i.url,
                                ...i.storeSearchCategory ? {
                                    storeSearchCategory: i.storeSearchCategory
                                } : {},
                                currentProduct: h,
                                searchSessionId: k,
                                source: cp.SearchResults,
                                topicFilters: "",
                                typeFilter: c
                            }
                        })
                    })({
                        eventLogger: n,
                        category: N,
                        interaction: b,
                        isRecommended: ab,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchResult: a.resultRef,
                        searchResults: az,
                        searchSessionId: c
                    }), ei(b) || aH(cq.SearchCompleted)
                },
                onClickFilter: aJ,
                onClearFilter: aK,
                onClickDisplayFilter: aE,
                onClearDisplayFilter: aF,
                searchSessionId: c,
                query: R
            }), aw && e.default.createElement(e.default.Fragment, null, e.default.createElement(J.f, {
                className: ay.searchDivider
            }), e.default.createElement(C.f, {
                className: ay.bottomSearchList,
                "data-list-container": d0.List,
                tabIndex: -1
            }, e.default.createElement(eB, {
                locale: j,
                maxRecommendations: 1,
                impressionRef: al,
                searchQuery: R,
                searchSessionId: c,
                renderRecommendations: a => {
                    let {
                        recommendations: b
                    } = a;
                    return e.default.createElement(e.default.Fragment, null, b.map(a => e.default.createElement(fA, {
                        key: a,
                        recommendation: a,
                        onClickRecommendation: aP,
                        listItemClasses: k,
                        translate: h
                    })))
                }
            }))), ax && e.default.createElement(e.default.Fragment, null, !aw && e.default.createElement(J.f, {
                className: ay.searchDivider
            }), y ? e.default.createElement(fb, {
                onClickFilter: aE
            }) : w ? e.default.createElement(fa, {
                onClickFilter: aJ
            }) : null), q === cd && "items" === f && e.default.createElement(e.default.Fragment, null, R.trim().length > 0 && e.default.createElement(ff, {
                query: R,
                onClickItem: (a, b) => {
                    (a => {
                        let {
                            eventLogger: b,
                            interaction: c,
                            locale: d,
                            query: e,
                            currentProduct: f,
                            searchSessionId: g,
                            destinationUrl: h
                        } = a;
                        b.logClickEvent({
                            eventName: co.SearchInStoreClicked,
                            parameters: {
                                interaction: c,
                                locale: d,
                                query: e,
                                refPageUrl: window.location.pathname,
                                resultUrl: h,
                                currentProduct: f,
                                searchSessionId: g,
                                source: cp.SearchResults
                            }
                        })
                    })({
                        eventLogger: n,
                        interaction: b,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchSessionId: c,
                        destinationUrl: a
                    })
                }
            }), !aw && e.default.createElement(J.f, {
                className: ay.searchDivider
            }), e.default.createElement(fo, {
                query: R,
                onClickItem: (a, b) => {
                    (a => {
                        let {
                            eventLogger: b,
                            interaction: c,
                            locale: d,
                            query: e,
                            currentProduct: f,
                            searchSessionId: g,
                            categoryId: h,
                            categoryLabel: i,
                            positionIndex: j,
                            destinationUrl: k
                        } = a;
                        b.logClickEvent({
                            eventName: co.StoreCategoryTileClicked,
                            parameters: {
                                interaction: c,
                                locale: d,
                                query: e,
                                positionIndex: j.toString(),
                                refPageUrl: window.location.pathname,
                                resultTitle: i,
                                resultUrl: k,
                                storeSearchCategory: h,
                                currentProduct: f,
                                searchSessionId: g,
                                source: cp.SearchResults
                            }
                        })
                    })({
                        eventLogger: n,
                        interaction: b,
                        locale: j,
                        query: R,
                        currentProduct: m,
                        searchSessionId: c,
                        categoryId: a.id,
                        categoryLabel: a.label,
                        positionIndex: a.index,
                        destinationUrl: a.href
                    })
                }
            }))))))
        },
        fC = a => e.default.createElement(d$, null, e.default.createElement(fB, a)),
        fD = ["/talent", "/store", "/advertise"];

    function fE() {
        let {
            pathname: a
        } = window.location;
        return fD.some(b => a === b || a.startsWith("".concat(b, "/")))
    }
    let fF = () => {
        var a, b, c;
        let d = (0, K.f)(a => a.breakpoints.down("Medium")),
            {
                searchSessionId: h,
                searchDialogOpen: i,
                toggleSearchDialogOpenWithEvent: j
            } = c1(),
            {
                user: k
            } = (0, f.s)(),
            {
                eventLogger: l
            } = cZ(),
            m = (0, e.useCallback)(() => j({
                interaction: cq.Shortcut
            }), [j]);
        return ((0, e.useEffect)(() => {
            let a;
            if ("string" == typeof b && b in c_) {
                let d;
                if (!c) throw Error("shortcutCallback is required when shortcutName is provided");
                d = c, a = a => {
                    let {
                        code: c,
                        modifier: e
                    } = c_[b];
                    c.some(b => a.code === b) && (null == e ? void 0 : e.some(b => a[b])) && (a.preventDefault(), d())
                }
            } else a = b;
            return window.addEventListener("keydown", a), () => {
                window.removeEventListener("keydown", a)
            }
        }, [b = c$.Search, c = m]), (0, e.useEffect)(() => {
            if (!d || "u" < typeof document) return;
            let {
                body: a
            } = document, b = a.style.overflow;
            return i ? a.style.overflow = "hidden" : a.style.overflow = b || "", () => {
                a.style.overflow = b || ""
            }
        }, [d, i]), fE()) ? null : e.default.createElement(e.default.Fragment, null, e.default.createElement(g.w, {
            userId: null == k || null == (a = k.id) ? void 0 : a.toString(),
            eventLogger: l
        }), e.default.createElement(fC, {
            open: i,
            searchSessionId: h
        }))
    };
    var fG = (0, d.K)(fF, ["CreatorDocumentation.Common", "CreatorDocumentation.APIReference", "CreatorDocumentation.Navigation", "CreatorDocumentation.Search"]);
    let fH = "CreatorHubSearch.TooltipDismissed";

    function fI(a) {
        return null != a ? "".concat(fH, ".").concat(a) : fH
    }
    let fJ = "GENERIC_CREATOR_SETTING_TYPE_SEARCH_TOOLTIP_DISMISSED",
        fK = new Date("2026-03-24");

    function fL(a) {
        let b, c, {
                open: f,
                onDismiss: g,
                children: h
            } = a,
            {
                translate: i
            } = (0, d.A)(),
            j = (0, e.useRef)(null),
            k = (b = "", (c = (0, aS.W)()) === aS.o.Windows || c === aS.o.Linux || c === aS.o.Unix ? b = "Ctrl + ".concat("K") : c === aS.o.macOS && (b = "⌘ + ".concat("K")), b),
            l = i("Description.SearchTooltip", {
                shortcut: k
            }) || "Search documentation and Creator Hub pages instantly. Press ".concat(k, " to get started.");
        return (0, e.useEffect)(() => {
            if (!f) return;
            let a = requestAnimationFrame(() => {
                var a;
                let b = null == (a = j.current) ? void 0 : a.querySelector("[data-radix-popper-content-wrapper]");
                if (b) {
                    b.style.zIndex = "1100";
                    let a = b.querySelector(".text-caption-medium");
                    a && (a.style.fontSize = "14px")
                }
            });
            return () => cancelAnimationFrame(a)
        }, [f]), (0, e.useEffect)(() => {
            if (!f) return;
            let a = () => g(),
                b = setTimeout(() => {
                    document.addEventListener("click", a, {
                        once: !0
                    })
                }, 0);
            return () => {
                clearTimeout(b), document.removeEventListener("click", a)
            }
        }, [f, g]), e.default.createElement("div", {
            ref: j
        }, e.default.createElement(aP.W, {
            hasBeak: !0,
            delayDurationMs: 0,
            open: f,
            onOpenChange: () => {},
            title: i("Label.SearchTooltipTitle") || "Global search is here!",
            description: l,
            position: "bottom-center"
        }, e.default.createElement(aP.y, {
            asChild: !0
        }, h)))
    }(0, h.f)()(a => ({
        searchButton: {
            marginRight: a.spacing(1),
            marginBottom: a.spacing(2),
            verticalAlign: "top"
        }
    })), a.s(["S", 0, function(a) {
        let {
            enableNotificationsM2: b = !1
        } = a, {
            translate: c
        } = (0, d.A)(), {
            searchDialogOpen: g,
            setSearchDialogOpenWithEvent: h
        } = c1(), {
            visible: i,
            dismiss: j
        } = function() {
            let [a, b] = (0, e.useState)(!1), [c, d] = (0, e.useState)(!1), g = (0, e.useRef)(!1), {
                user: h,
                isFetched: i
            } = (0, f.s)(), j = null == h ? void 0 : h.id, {
                robloxSiteDomain: k
            } = cZ(), l = (0, e.useMemo)(() => {
                let a;
                return a = new b0.P(new Q.x({
                    robloxSiteDomain: k,
                    basePath: cX("creator-settings", k),
                    credentials: "include",
                    enableMrRouter: !0
                })), {
                    getGenericCreatorSetting: (b, c) => a.v2SettingsUserUserIdSettingSettingTypeGet({
                        userId: b,
                        settingType: c
                    }),
                    updateGenericCreatorSetting: (b, c, d) => a.v2SettingsUserUserIdSettingSettingTypePatch({
                        userId: b,
                        settingType: c,
                        updateOrCreateGenericCreatorSettingsByUserIdAndSettingTypeRequest: {
                            settingValue: d
                        }
                    })
                }
            }, [k]);
            return (0, e.useEffect)(() => {
                if (!i || g.current || Date.now() > fK.getTime() + 29376e5) return;
                let a = !1,
                    c = fI(j);
                return async function() {
                    try {
                        let e = localStorage.getItem(c);
                        if ("true" === e) {
                            g.current = !0, a || (b(!1), d(!0));
                            return
                        }
                        if (null != j) {
                            let {
                                settingValue: d
                            } = await l.getGenericCreatorSetting(j, fJ);
                            if (a) return;
                            "true" === d ? (g.current = !0, localStorage.setItem(c, "true"), b(!1)) : b(!0)
                        } else a || b(!0)
                    } catch (c) {
                        a || b(!0)
                    } finally {
                        a || d(!0)
                    }
                }(), () => {
                    a = !0
                }
            }, [i, j, l]), {
                visible: a && c,
                dismiss: (0, e.useCallback)(async () => {
                    if (!g.current && (g.current = !0, b(!1), localStorage.setItem(fI(j), "true"), null != j)) try {
                        await l.updateGenericCreatorSetting(j, fJ, "true")
                    } catch (a) {}
                }, [j, l])
            }
        }(), k = c("Label.Search");
        (0, e.useEffect)(() => {
            g && i && j()
        }, [g, i, j]), (0, e.useEffect)(() => {
            if (i) return b_.default.events.on("routeChangeStart", j), () => {
                b_.default.events.off("routeChangeStart", j)
            }
        }, [i, j]);
        let l = (0, e.useCallback)(() => {
            j(), h({
                searchDialogOpen: !0,
                interaction: cq.NavSearchIcon
            })
        }, [h, j]);
        return fE() ? null : e.default.createElement(fL, {
            open: i,
            onDismiss: j
        }, b ? e.default.createElement(aQ.f, {
            variant: "OverMedia",
            size: "Medium",
            icon: "icon-regular-magnifying-glass",
            ariaLabel: k,
            onClick: l
        }) : e.default.createElement(x.f, {
            color: "secondary",
            "aria-label": k,
            onClick: l
        }, e.default.createElement(L.f, null)))
    }, "c", 0, a => {
        let {
            children: b,
            locale: c = d.v.English
        } = a, {
            currentProduct: f,
            eventLogger: g
        } = cZ(), [h, i] = (0, e.useState)(!1), [j, k] = (0, e.useState)(() => b5()), l = (0, e.useCallback)(a => {
            let {
                searchDialogOpen: b,
                interaction: d
            } = a;
            if (b && !h) {
                let a = b5();
                k(a), (a => {
                    let {
                        eventLogger: b,
                        interaction: c,
                        locale: d,
                        currentProduct: e,
                        searchSessionId: f
                    } = a;
                    b.logClickEvent({
                        eventName: co.DialogOpened,
                        parameters: {
                            locale: d,
                            refPageUrl: window.location.pathname,
                            currentProduct: e,
                            searchSessionId: f,
                            ...c ? {
                                interaction: c
                            } : {}
                        }
                    })
                })({
                    eventLogger: g,
                    interaction: d,
                    locale: c,
                    currentProduct: f,
                    searchSessionId: a
                })
            } else !b && h && (a => {
                let {
                    eventLogger: b,
                    interaction: c,
                    locale: d,
                    currentProduct: e,
                    searchSessionId: f
                } = a;
                b.logClickEvent({
                    eventName: co.DialogClosed,
                    parameters: {
                        locale: d,
                        refPageUrl: window.location.pathname,
                        currentProduct: e,
                        searchSessionId: f,
                        ...c ? {
                            interaction: c
                        } : {}
                    }
                })
            })({
                eventLogger: g,
                interaction: d,
                locale: c,
                currentProduct: f,
                searchSessionId: j
            });
            i(b)
        }, [h, j, c, f, g]), m = (0, e.useCallback)(a => {
            h ? l({
                searchDialogOpen: !1,
                interaction: a.interaction
            }) : l({
                searchDialogOpen: !0,
                interaction: a.interaction
            })
        }, [h, l]), n = (0, e.useMemo)(() => ({
            searchSessionId: j,
            searchDialogOpen: h,
            setSearchDialogOpenWithEvent: l,
            toggleSearchDialogOpenWithEvent: m
        }), [j, h, l, m]);
        return e.default.createElement(c0.Provider, {
            value: n
        }, b)
    }, "d", 0, fG, "i", 0, 1, "j", 0, function(a) {
        let {
            robloxSiteDomain: b = "roblox.com",
            currentProduct: c = "CreatorDashboard",
            creatorHubSearchIxpParams: d = 1,
            children: f
        } = a, g = (0, e.useMemo)(() => b2(b), [b]), h = (0, e.useMemo)(() => new cU(g), [g]);
        (0, e.useEffect)(() => h.attach(), [h]), (0, e.useEffect)(() => {
            h.setSearchVersion(null != d ? d : 1)
        }, [h, d]);
        let i = (0, e.useMemo)(() => ({
            robloxSiteDomain: b,
            eventLogger: g,
            currentProduct: c,
            creatorHubSearchIxpParams: d,
            searchQuality: h
        }), [b, g, c, d, h]);
        return e.default.createElement(cY.Provider, {
            value: i
        }, f)
    }, "l", 0, fF], 798731)
}]);

//# debugId=cce32028-3333-3250-8675-edbd50564c52
//# sourceMappingURL=275241tsga6gv.js.map