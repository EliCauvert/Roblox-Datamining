;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "3c62a9a0-a8dd-aa74-27e3-3e1e9c7971b3")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 43474, a => {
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

    function g(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            transition: (0, b.u)(c, "transition") ? c.transition : void 0,
            startStatus: (0, b.u)(c, "startStatus") ? c.startStatus : void 0,
            endStatus: (0, b.u)(c, "endStatus") ? c.endStatus : void 0,
            enableMonetization: (0, b.u)(c, "enableMonetization") ? c.enableMonetization : void 0,
            notes: (0, b.u)(c, "notes") ? c.notes : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
        }
    }

    function h(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            ipFamilyId: (0, b.u)(c, "ipFamilyId") ? c.ipFamilyId : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            candidateId: (0, b.u)(c, "candidateId") ? c.candidateId : void 0,
            candidateType: (0, b.u)(c, "candidateType") ? c.candidateType : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            discoveredAt: (0, b.u)(c, "discoveredAt") ? new Date(c.discoveredAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            dau7DayBucket: (0, b.u)(c, "dau7DayBucket") ? c.dau7DayBucket : void 0,
            universeContentMaturity: (0, b.u)(c, "universeContentMaturity") ? c.universeContentMaturity : void 0,
            creatorLifetimeVisitBucket: (0, b.u)(c, "creatorLifetimeVisitBucket") ? c.creatorLifetimeVisitBucket : void 0,
            creatorL90EarningsBucket: (0, b.u)(c, "creatorL90EarningsBucket") ? c.creatorL90EarningsBucket : void 0
        }
    }

    function i(a) {
        if (void 0 !== a) return null === a ? null : {
            contentId: a.contentId,
            contentType: a.contentType
        }
    }

    function j(a) {
        var b;
        return null == (b = a) ? b : {
            contentId: b.contentId,
            contentType: b.contentType
        }
    }

    function k(a, c) {
        return null == a ? a : {
            changeRequestSubstatusType: (0, b.u)(a, "changeRequestSubstatusType") ? a.changeRequestSubstatusType : void 0,
            expiresAtTime: (0, b.u)(a, "expiresAtTime") ? null === a.expiresAtTime ? null : new Date(a.expiresAtTime) : void 0
        }
    }

    function l(a, c) {
        return null == a ? a : {
            changeRequestSubstatusType: (0, b.u)(a, "changeRequestSubstatusType") ? a.changeRequestSubstatusType : void 0,
            expiresAtTime: (0, b.u)(a, "expiresAtTime") ? null === a.expiresAtTime ? null : new Date(a.expiresAtTime) : void 0
        }
    }

    function m(a, c) {
        return null == a ? a : {
            ipRemovalAttestationStatus: (0, b.u)(a, "ipRemovalAttestationStatus") ? a.ipRemovalAttestationStatus : void 0,
            expiresAtTime: (0, b.u)(a, "expiresAtTime") ? null === a.expiresAtTime ? null : new Date(a.expiresAtTime) : void 0
        }
    }

    function n(a) {
        return a
    }

    function o(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            licenseId: (0, b.u)(c, "licenseId") ? c.licenseId : void 0,
            targetAccountId: (0, b.u)(c, "targetAccountId") ? c.targetAccountId : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            statusExpireAt: (0, b.u)(c, "statusExpireAt") ? null === c.statusExpireAt ? null : new Date(c.statusExpireAt) : void 0,
            terminatesAt: (0, b.u)(c, "terminatesAt") ? null === c.terminatesAt ? null : new Date(c.terminatesAt) : void 0,
            disputeReasons: (0, b.u)(c, "disputeReasons") ? null === c.disputeReasons ? null : c.disputeReasons.map(n) : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            enableMonetization: (0, b.u)(c, "enableMonetization") ? c.enableMonetization : void 0,
            creatorLifetimeVisitBucket: (0, b.u)(c, "creatorLifetimeVisitBucket") ? c.creatorLifetimeVisitBucket : void 0,
            activeChangeRequest: (0, b.u)(c, "activeChangeRequest") ? k(c.activeChangeRequest) : void 0,
            conditionalChangeRequest: (0, b.u)(c, "conditionalChangeRequest") ? l(c.conditionalChangeRequest) : void 0,
            startTime: (0, b.u)(c, "startTime") ? null === c.startTime ? null : new Date(c.startTime) : void 0,
            endTime: (0, b.u)(c, "endTime") ? null === c.endTime ? null : new Date(c.endTime) : void 0,
            ipRemovalAttestation: (0, b.u)(c, "ipRemovalAttestation") ? m(c.ipRemovalAttestation) : void 0
        }
    }

    function p(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            contentType: (0, b.u)(c, "contentType") ? c.contentType : void 0,
            contentId: (0, b.u)(c, "contentId") ? c.contentId : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
        }
    }

    function q(a, c) {
        return null == a ? a : {
            assetIds: (0, b.u)(a, "assetIds") ? a.assetIds : void 0,
            accessContext: (0, b.u)(a, "accessContext") ? a.accessContext : void 0
        }
    }

    function r(a) {
        if (void 0 !== a) return null === a ? null : {
            revenueTargetType: a.revenueTargetType,
            revenueTargetId: a.revenueTargetId,
            universeId: a.universeId
        }
    }

    function s(a) {
        var c;
        return null == (c = a) ? c : {
            questionId: (0, b.u)(c, "questionId") ? c.questionId : void 0,
            answer: (0, b.u)(c, "answer") ? c.answer : void 0
        }
    }

    function t(a, c) {
        var d, e;
        return null == a ? a : {
            minMax: (0, b.u)(a, "minMax") ? null == (d = a.minMax) ? d : {
                minDays: (0, b.u)(d, "minDays") ? d.minDays : void 0,
                maxDays: (0, b.u)(d, "maxDays") ? d.maxDays : void 0
            } : void 0,
            dateRange: (0, b.u)(a, "dateRange") ? null == (e = a.dateRange) ? e : {
                startTime: (0, b.u)(e, "startTime") ? null === e.startTime ? null : new Date(e.startTime) : void 0,
                endTime: (0, b.u)(e, "endTime") ? null === e.endTime ? null : new Date(e.endTime) : void 0
            } : void 0
        }
    }

    function u(a, c) {
        return null == a ? a : {
            allowMonetization: (0, b.u)(a, "allowMonetization") ? a.allowMonetization : void 0,
            reselling: (0, b.u)(a, "reselling") ? a.reselling : void 0,
            requiresContentApproval: (0, b.u)(a, "requiresContentApproval") ? a.requiresContentApproval : void 0
        }
    }

    function v(a) {
        var c, d, e;
        return null == (c = a) ? c : {
            optionId: (0, b.u)(c, "optionId") ? c.optionId : void 0,
            optionType: (0, b.u)(c, "optionType") ? c.optionType : void 0,
            rateBps: (0, b.u)(c, "rateBps") ? c.rateBps : void 0,
            duration: (0, b.u)(c, "duration") ? null == (d = c.duration) ? d : {
                durationType: (0, b.u)(d, "durationType") ? d.durationType : void 0,
                timeBounds: (0, b.u)(d, "timeBounds") ? t(d.timeBounds) : void 0
            } : void 0,
            permissions: (0, b.u)(c, "permissions") ? u(c.permissions) : void 0,
            eligibility: (0, b.u)(c, "eligibility") ? null == (e = c.eligibility) ? e : {
                universeDau7DayThreshold: (0, b.u)(e, "universeDau7DayThreshold") ? e.universeDau7DayThreshold : void 0,
                creatorDau7DayThreshold: (0, b.u)(e, "creatorDau7DayThreshold") ? e.creatorDau7DayThreshold : void 0,
                minimumCreatorEarningsBucket: (0, b.u)(e, "minimumCreatorEarningsBucket") ? e.minimumCreatorEarningsBucket : void 0
            } : void 0
        }
    }

    function w(a) {
        if (void 0 !== a) return null === a ? null : {
            optionId: a.optionId,
            optionType: a.optionType,
            rateBps: a.rateBps,
            duration: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    durationType: a.durationType,
                    timeBounds: function(a) {
                        if (void 0 !== a) return null === a ? null : {
                            minMax: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    minDays: a.minDays,
                                    maxDays: a.maxDays
                                }
                            }(a.minMax),
                            dateRange: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    startTime: void 0 === a.startTime ? void 0 : null === a.startTime ? null : a.startTime.toISOString(),
                                    endTime: void 0 === a.endTime ? void 0 : null === a.endTime ? null : a.endTime.toISOString()
                                }
                            }(a.dateRange)
                        }
                    }(a.timeBounds)
                }
            }(a.duration),
            permissions: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    allowMonetization: a.allowMonetization,
                    reselling: a.reselling,
                    requiresContentApproval: a.requiresContentApproval
                }
            }(a.permissions),
            eligibility: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    universeDau7DayThreshold: a.universeDau7DayThreshold,
                    creatorDau7DayThreshold: a.creatorDau7DayThreshold,
                    minimumCreatorEarningsBucket: a.minimumCreatorEarningsBucket
                }
            }(a.eligibility)
        }
    }

    function x(a, c) {
        return null == a ? a : {
            durationType: (0, b.u)(a, "durationType") ? a.durationType : void 0,
            timeBounds: (0, b.u)(a, "timeBounds") ? t(a.timeBounds) : void 0
        }
    }

    function y(a, c) {
        return null == a ? a : {
            reselling: (0, b.u)(a, "reselling") ? a.reselling : void 0,
            minimumCreatorEarningsBucket: (0, b.u)(a, "minimumCreatorEarningsBucket") ? a.minimumCreatorEarningsBucket : void 0,
            requiresContentApproval: (0, b.u)(a, "requiresContentApproval") ? a.requiresContentApproval : void 0
        }
    }

    function z(a, c) {
        return null == a ? a : {
            name: (0, b.u)(a, "name") ? a.name : void 0,
            description: (0, b.u)(a, "description") ? a.description : void 0,
            contentStandardsDocumentId: (0, b.u)(a, "contentStandardsDocumentId") ? a.contentStandardsDocumentId : void 0,
            contentStandardScope: (0, b.u)(a, "contentStandardScope") ? a.contentStandardScope : void 0,
            submittedAt: (0, b.u)(a, "submittedAt") ? new Date(a.submittedAt) : void 0
        }
    }

    function A(a, c) {
        return null == a ? a : {
            id: (0, b.u)(a, "id") ? a.id : void 0,
            accountId: (0, b.u)(a, "accountId") ? a.accountId : void 0,
            listingId: (0, b.u)(a, "listingId") ? a.listingId : void 0,
            listingName: (0, b.u)(a, "listingName") ? a.listingName : void 0,
            name: (0, b.u)(a, "name") ? a.name : void 0,
            description: (0, b.u)(a, "description") ? a.description : void 0,
            royaltyRate: (0, b.u)(a, "royaltyRate") ? a.royaltyRate : void 0,
            dau7DayThreshold: (0, b.u)(a, "dau7DayThreshold") ? a.dau7DayThreshold : void 0,
            creatorDau7DayThreshold: (0, b.u)(a, "creatorDau7DayThreshold") ? a.creatorDau7DayThreshold : void 0,
            maxAgeRating: (0, b.u)(a, "maxAgeRating") ? a.maxAgeRating : void 0,
            countries: (0, b.u)(a, "countries") ? a.countries : void 0,
            visibility: (0, b.u)(a, "visibility") ? a.visibility : void 0,
            contentStandardsDocumentId: (0, b.u)(a, "contentStandardsDocumentId") ? a.contentStandardsDocumentId : void 0,
            contentStandardsScope: (0, b.u)(a, "contentStandardsScope") ? a.contentStandardsScope : void 0,
            contentStandardAnswers: (0, b.u)(a, "contentStandardAnswers") ? null === a.contentStandardAnswers ? null : a.contentStandardAnswers.map(s) : void 0,
            createdAt: (0, b.u)(a, "createdAt") ? new Date(a.createdAt) : void 0,
            updatedAt: (0, b.u)(a, "updatedAt") ? new Date(a.updatedAt) : void 0,
            archived: (0, b.u)(a, "archived") ? a.archived : void 0,
            enableMonetization: (0, b.u)(a, "enableMonetization") ? a.enableMonetization : void 0,
            moderationStatus: (0, b.u)(a, "moderationStatus") ? a.moderationStatus : void 0,
            licenseDuration: (0, b.u)(a, "licenseDuration") ? x(a.licenseDuration) : void 0,
            licenseType: (0, b.u)(a, "licenseType") ? a.licenseType : void 0,
            licenseTerms: (0, b.u)(a, "licenseTerms") ? y(a.licenseTerms) : void 0,
            averageIphResponseTimeSeconds: (0, b.u)(a, "averageIphResponseTimeSeconds") ? a.averageIphResponseTimeSeconds : void 0,
            pendingEdits: (0, b.u)(a, "pendingEdits") ? z(a.pendingEdits) : void 0,
            hasPendingEdits: (0, b.u)(a, "hasPendingEdits") ? a.hasPendingEdits : void 0,
            options: (0, b.u)(a, "options") ? null === a.options ? null : a.options.map(v) : void 0
        }
    }

    function B(a, c) {
        return null == a ? a : {
            avgResponseTimeSeconds90D: (0, b.u)(a, "avgResponseTimeSeconds90D") ? a.avgResponseTimeSeconds90D : void 0,
            medianResponseTimeSeconds90D: (0, b.u)(a, "medianResponseTimeSeconds90D") ? a.medianResponseTimeSeconds90D : void 0,
            responseCount90D: (0, b.u)(a, "responseCount90D") ? a.responseCount90D : void 0
        }
    }

    function C(a, c) {
        return null == a ? a : {
            id: (0, b.u)(a, "id") ? a.id : void 0,
            accountId: (0, b.u)(a, "accountId") ? a.accountId : void 0,
            ipFamilyId: (0, b.u)(a, "ipFamilyId") ? a.ipFamilyId : void 0,
            name: (0, b.u)(a, "name") ? a.name : void 0,
            description: (0, b.u)(a, "description") ? a.description : void 0,
            status: (0, b.u)(a, "status") ? a.status : void 0,
            statusReason: (0, b.u)(a, "statusReason") ? a.statusReason : void 0,
            visibility: (0, b.u)(a, "visibility") ? a.visibility : void 0,
            thumbnailAssetIds: (0, b.u)(a, "thumbnailAssetIds") ? a.thumbnailAssetIds : void 0,
            createdAt: (0, b.u)(a, "createdAt") ? new Date(a.createdAt) : void 0,
            updatedAt: (0, b.u)(a, "updatedAt") ? new Date(a.updatedAt) : void 0,
            archived: (0, b.u)(a, "archived") ? a.archived : void 0,
            responseTimeMetrics: (0, b.u)(a, "responseTimeMetrics") ? B(a.responseTimeMetrics) : void 0
        }
    }

    function D(a, c) {
        return null == a ? a : {
            revenueTargetsCount: (0, b.u)(a, "revenueTargetsCount") ? a.revenueTargetsCount : void 0,
            maxRevenueTargets: (0, b.u)(a, "maxRevenueTargets") ? a.maxRevenueTargets : void 0
        }
    }

    function E(a) {
        var c, d;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            licenseId: (0, b.u)(c, "licenseId") ? c.licenseId : void 0,
            targetAccountId: (0, b.u)(c, "targetAccountId") ? c.targetAccountId : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            statusExpireAt: (0, b.u)(c, "statusExpireAt") ? null === c.statusExpireAt ? null : new Date(c.statusExpireAt) : void 0,
            terminatesAt: (0, b.u)(c, "terminatesAt") ? null === c.terminatesAt ? null : new Date(c.terminatesAt) : void 0,
            disputeReasons: (0, b.u)(c, "disputeReasons") ? null === c.disputeReasons ? null : c.disputeReasons.map(n) : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            enableMonetization: (0, b.u)(c, "enableMonetization") ? c.enableMonetization : void 0,
            creatorLifetimeVisitBucket: (0, b.u)(c, "creatorLifetimeVisitBucket") ? c.creatorLifetimeVisitBucket : void 0,
            activeChangeRequest: (0, b.u)(c, "activeChangeRequest") ? k(c.activeChangeRequest) : void 0,
            conditionalChangeRequest: (0, b.u)(c, "conditionalChangeRequest") ? l(c.conditionalChangeRequest) : void 0,
            startTime: (0, b.u)(c, "startTime") ? null === c.startTime ? null : new Date(c.startTime) : void 0,
            endTime: (0, b.u)(c, "endTime") ? null === c.endTime ? null : new Date(c.endTime) : void 0,
            ipRemovalAttestation: (0, b.u)(c, "ipRemovalAttestation") ? m(c.ipRemovalAttestation) : void 0,
            license: (0, b.u)(c, "license") ? A(c.license) : void 0,
            listing: (0, b.u)(c, "listing") ? C(c.listing) : void 0,
            agreementTargets: (0, b.u)(c, "agreementTargets") ? null === c.agreementTargets ? null : c.agreementTargets.map(p) : void 0,
            revenueTargetCounts: (0, b.u)(c, "revenueTargetCounts") ? D(c.revenueTargetCounts) : void 0,
            contentBadgeCounts: (0, b.u)(c, "contentBadgeCounts") ? null == (d = c.contentBadgeCounts) ? d : {
                officialCount: (0, b.u)(d, "officialCount") ? d.officialCount : void 0,
                licensedCount: (0, b.u)(d, "licensedCount") ? d.licensedCount : void 0,
                noBadgeCount: (0, b.u)(d, "noBadgeCount") ? d.noBadgeCount : void 0
            } : void 0
        }
    }

    function F(a) {
        var c;
        return null == (c = a) ? c : {
            revenueTargetType: (0, b.u)(c, "revenueTargetType") ? c.revenueTargetType : void 0,
            revenueTargetId: (0, b.u)(c, "revenueTargetId") ? c.revenueTargetId : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            agreements: (0, b.u)(c, "agreements") ? null === c.agreements ? null : c.agreements.map(E) : void 0
        }
    }

    function G(a) {
        return a
    }

    function H(a) {
        return a
    }

    function I(a) {
        if (void 0 !== a) return null === a ? null : {
            contentType: a.contentType,
            contentId: a.contentId,
            badges: a.badges.map(H)
        }
    }

    function J(a) {
        var c;
        return null == (c = a) ? c : {
            contentType: (0, b.u)(c, "contentType") ? c.contentType : void 0,
            contentId: (0, b.u)(c, "contentId") ? c.contentId : void 0,
            reason: (0, b.u)(c, "reason") ? c.reason : void 0
        }
    }

    function K(a) {
        if (void 0 !== a) return null === a ? null : {
            revenueTargetType: a.revenueTargetType,
            revenueTargetId: a.revenueTargetId
        }
    }

    function L(a) {
        var c;
        return null == (c = a) ? c : {
            id: c.id,
            agreementId: c.agreementId,
            contentType: (0, b.u)(c, "contentType") ? c.contentType : void 0,
            contentId: c.contentId,
            contentVersion: (0, b.u)(c, "contentVersion") ? c.contentVersion : void 0,
            contentBody: (0, b.u)(c, "contentBody") ? c.contentBody : void 0,
            accountId: c.accountId,
            targetAccountId: c.targetAccountId,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            decisionNote: (0, b.u)(c, "decisionNote") ? c.decisionNote : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
        }
    }

    function M(a) {
        var c;
        return null == (c = a) ? c : {
            clientIdempotencyKey: (0, b.u)(c, "clientIdempotencyKey") ? c.clientIdempotencyKey : void 0,
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            bundleId: (0, b.u)(c, "bundleId") ? c.bundleId : void 0,
            outcome: (0, b.u)(c, "outcome") ? c.outcome : void 0,
            error: (0, b.u)(c, "error") ? c.error : void 0,
            retryable: (0, b.u)(c, "retryable") ? c.retryable : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0
        }
    }

    function N(a) {
        if (void 0 !== a) return null === a ? null : {
            clientIdempotencyKey: a.clientIdempotencyKey,
            assetId: a.assetId,
            bundleId: a.bundleId,
            sourceReference: a.sourceReference
        }
    }

    function O(a) {
        var c, d, e;
        return null == (c = a) ? c : {
            value: (0, b.u)(c, "value") ? null == (d = c.value) ? d : {
                agreementId: (0, b.u)(d, "agreementId") ? d.agreementId : void 0,
                status: (0, b.u)(d, "status") ? d.status : void 0
            } : void 0,
            error: (0, b.u)(c, "error") ? null == (e = c.error) ? e : {
                agreementId: (0, b.u)(e, "agreementId") ? e.agreementId : void 0,
                code: (0, b.u)(e, "code") ? e.code : void 0,
                message: (0, b.u)(e, "message") ? e.message : void 0
            } : void 0
        }
    }

    function P(a) {
        var c;
        return null == (c = a) ? c : {
            agreementCandidateId: (0, b.u)(c, "agreementCandidateId") ? c.agreementCandidateId : void 0,
            outcome: (0, b.u)(c, "outcome") ? c.outcome : void 0,
            error: (0, b.u)(c, "error") ? c.error : void 0,
            retryable: (0, b.u)(c, "retryable") ? c.retryable : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0
        }
    }

    function Q(a) {
        var c;
        return null == (c = a) ? c : {
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            reason: (0, b.u)(c, "reason") ? c.reason : void 0,
            message: (0, b.u)(c, "message") ? c.message : void 0
        }
    }

    function R(a) {
        var c;
        return null == (c = a) ? c : {
            contentType: (0, b.u)(c, "contentType") ? c.contentType : void 0,
            contentId: (0, b.u)(c, "contentId") ? c.contentId : void 0,
            badges: (0, b.u)(c, "badges") ? null === c.badges ? null : c.badges.map(G) : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? null === c.updatedAt ? null : new Date(c.updatedAt) : void 0
        }
    }

    function S(a) {
        if (void 0 !== a) return null === a ? null : {
            questionId: a.questionId,
            answer: a.answer
        }
    }

    function T(a) {
        if (void 0 !== a) return null === a ? null : {
            durationType: a.durationType,
            timeBounds: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    minMax: function(a) {
                        if (void 0 !== a) return null === a ? null : {
                            minDays: a.minDays,
                            maxDays: a.maxDays
                        }
                    }(a.minMax)
                }
            }(a.timeBounds)
        }
    }

    function U(a, b) {
        return null == a ? a : {
            scopeId: a.scopeId,
            scopeType: a.scopeType
        }
    }

    function V(a, c) {
        return null == a ? a : {
            lifetimeVisitBucket: (0, b.u)(a, "lifetimeVisitBucket") ? a.lifetimeVisitBucket : void 0
        }
    }

    function W(a) {
        var c;
        return null == (c = a) ? c : {
            key: (0, b.u)(c, "key") ? c.key : void 0,
            title: (0, b.u)(c, "title") ? c.title : void 0,
            text: (0, b.u)(c, "text") ? c.text : void 0
        }
    }

    function X(a, c) {
        return null == a ? a : {
            counts: (0, b.u)(a, "counts") ? a.counts : void 0
        }
    }

    function Y(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            listingId: (0, b.u)(c, "listingId") ? c.listingId : void 0,
            listingName: (0, b.u)(c, "listingName") ? c.listingName : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            royaltyRate: (0, b.u)(c, "royaltyRate") ? c.royaltyRate : void 0,
            dau7DayThreshold: (0, b.u)(c, "dau7DayThreshold") ? c.dau7DayThreshold : void 0,
            creatorDau7DayThreshold: (0, b.u)(c, "creatorDau7DayThreshold") ? c.creatorDau7DayThreshold : void 0,
            maxAgeRating: (0, b.u)(c, "maxAgeRating") ? c.maxAgeRating : void 0,
            countries: (0, b.u)(c, "countries") ? c.countries : void 0,
            visibility: (0, b.u)(c, "visibility") ? c.visibility : void 0,
            contentStandardsDocumentId: (0, b.u)(c, "contentStandardsDocumentId") ? c.contentStandardsDocumentId : void 0,
            contentStandardsScope: (0, b.u)(c, "contentStandardsScope") ? c.contentStandardsScope : void 0,
            contentStandardAnswers: (0, b.u)(c, "contentStandardAnswers") ? null === c.contentStandardAnswers ? null : c.contentStandardAnswers.map(s) : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            archived: (0, b.u)(c, "archived") ? c.archived : void 0,
            enableMonetization: (0, b.u)(c, "enableMonetization") ? c.enableMonetization : void 0,
            moderationStatus: (0, b.u)(c, "moderationStatus") ? c.moderationStatus : void 0,
            licenseDuration: (0, b.u)(c, "licenseDuration") ? x(c.licenseDuration) : void 0,
            licenseType: (0, b.u)(c, "licenseType") ? c.licenseType : void 0,
            licenseTerms: (0, b.u)(c, "licenseTerms") ? y(c.licenseTerms) : void 0,
            averageIphResponseTimeSeconds: (0, b.u)(c, "averageIphResponseTimeSeconds") ? c.averageIphResponseTimeSeconds : void 0,
            pendingEdits: (0, b.u)(c, "pendingEdits") ? z(c.pendingEdits) : void 0,
            hasPendingEdits: (0, b.u)(c, "hasPendingEdits") ? c.hasPendingEdits : void 0,
            options: (0, b.u)(c, "options") ? null === c.options ? null : c.options.map(v) : void 0
        }
    }

    function Z(a) {
        var c;
        return null == (c = a) ? c : {
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
            universeName: (0, b.u)(c, "universeName") ? c.universeName : void 0,
            rootPlaceId: (0, b.u)(c, "rootPlaceId") ? c.rootPlaceId : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            creatorType: (0, b.u)(c, "creatorType") ? c.creatorType : void 0,
            creatorTargetId: (0, b.u)(c, "creatorTargetId") ? c.creatorTargetId : void 0
        }
    }

    function $(a) {
        var c;
        return null == (c = a) ? c : {
            licenseId: (0, b.u)(c, "licenseId") ? c.licenseId : void 0,
            listingId: (0, b.u)(c, "listingId") ? c.listingId : void 0,
            listingName: (0, b.u)(c, "listingName") ? c.listingName : void 0,
            creatorName: (0, b.u)(c, "creatorName") ? c.creatorName : void 0,
            licenses: (0, b.u)(c, "licenses") ? null === c.licenses ? null : c.licenses.map(Y) : void 0,
            licenseName: (0, b.u)(c, "licenseName") ? c.licenseName : void 0,
            ipFamilyName: (0, b.u)(c, "ipFamilyName") ? c.ipFamilyName : void 0,
            recommendationReason: (0, b.u)(c, "recommendationReason") ? c.recommendationReason : void 0,
            score: (0, b.u)(c, "score") ? c.score : void 0,
            rank: (0, b.u)(c, "rank") ? c.rank : void 0,
            thumbnailAssetIds: (0, b.u)(c, "thumbnailAssetIds") ? c.thumbnailAssetIds : void 0,
            topUniverses: (0, b.u)(c, "topUniverses") ? null === c.topUniverses ? null : c.topUniverses.map(Z) : void 0
        }
    }

    function _(a) {
        var c, d;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            contentType: (0, b.u)(c, "contentType") ? c.contentType : void 0,
            contentId: (0, b.u)(c, "contentId") ? c.contentId : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            universeMetrics: (0, b.u)(c, "universeMetrics") ? null == (d = c.universeMetrics) ? d : {
                dau7DayBucket: (0, b.u)(d, "dau7DayBucket") ? d.dau7DayBucket : void 0,
                creatorDau7DayBucket: (0, b.u)(d, "creatorDau7DayBucket") ? d.creatorDau7DayBucket : void 0,
                universeContentMaturity: (0, b.u)(d, "universeContentMaturity") ? d.universeContentMaturity : void 0,
                averageDau7Day: (0, b.u)(d, "averageDau7Day") ? d.averageDau7Day : void 0
            } : void 0
        }
    }

    function aa(a, c) {
        return null == a ? a : {
            id: (0, b.u)(a, "id") ? a.id : void 0,
            accountId: (0, b.u)(a, "accountId") ? a.accountId : void 0,
            licenseId: (0, b.u)(a, "licenseId") ? a.licenseId : void 0,
            targetAccountId: (0, b.u)(a, "targetAccountId") ? a.targetAccountId : void 0,
            status: (0, b.u)(a, "status") ? a.status : void 0,
            statusExpireAt: (0, b.u)(a, "statusExpireAt") ? null === a.statusExpireAt ? null : new Date(a.statusExpireAt) : void 0,
            terminatesAt: (0, b.u)(a, "terminatesAt") ? null === a.terminatesAt ? null : new Date(a.terminatesAt) : void 0,
            disputeReasons: (0, b.u)(a, "disputeReasons") ? null === a.disputeReasons ? null : a.disputeReasons.map(n) : void 0,
            createdAt: (0, b.u)(a, "createdAt") ? new Date(a.createdAt) : void 0,
            updatedAt: (0, b.u)(a, "updatedAt") ? new Date(a.updatedAt) : void 0,
            enableMonetization: (0, b.u)(a, "enableMonetization") ? a.enableMonetization : void 0,
            creatorLifetimeVisitBucket: (0, b.u)(a, "creatorLifetimeVisitBucket") ? a.creatorLifetimeVisitBucket : void 0,
            activeChangeRequest: (0, b.u)(a, "activeChangeRequest") ? k(a.activeChangeRequest) : void 0,
            conditionalChangeRequest: (0, b.u)(a, "conditionalChangeRequest") ? l(a.conditionalChangeRequest) : void 0,
            startTime: (0, b.u)(a, "startTime") ? null === a.startTime ? null : new Date(a.startTime) : void 0,
            endTime: (0, b.u)(a, "endTime") ? null === a.endTime ? null : new Date(a.endTime) : void 0,
            ipRemovalAttestation: (0, b.u)(a, "ipRemovalAttestation") ? m(a.ipRemovalAttestation) : void 0,
            license: (0, b.u)(a, "license") ? A(a.license) : void 0,
            listing: (0, b.u)(a, "listing") ? C(a.listing) : void 0,
            activityLog: (0, b.u)(a, "activityLog") ? null === a.activityLog ? null : a.activityLog.map(g) : void 0,
            agreementTargets: (0, b.u)(a, "agreementTargets") ? null === a.agreementTargets ? null : a.agreementTargets.map(_) : void 0,
            revenueTargetCounts: (0, b.u)(a, "revenueTargetCounts") ? D(a.revenueTargetCounts) : void 0
        }
    }

    function ab(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            ipFamilyId: (0, b.u)(c, "ipFamilyId") ? c.ipFamilyId : void 0,
            ipFamilyName: (0, b.u)(c, "ipFamilyName") ? c.ipFamilyName : void 0,
            candidateId: (0, b.u)(c, "candidateId") ? c.candidateId : void 0,
            candidateType: (0, b.u)(c, "candidateType") ? c.candidateType : void 0,
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            bundleId: (0, b.u)(c, "bundleId") ? c.bundleId : void 0,
            archived: (0, b.u)(c, "archived") ? c.archived : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            discoveredAt: (0, b.u)(c, "discoveredAt") ? new Date(c.discoveredAt) : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            linkedAgreementStatus: (0, b.u)(c, "linkedAgreementStatus") ? c.linkedAgreementStatus : void 0,
            dau7DayBucket: (0, b.u)(c, "dau7DayBucket") ? c.dau7DayBucket : void 0,
            creatorLifetimeVisitBucket: (0, b.u)(c, "creatorLifetimeVisitBucket") ? c.creatorLifetimeVisitBucket : void 0,
            contentMaturity: (0, b.u)(c, "contentMaturity") ? c.contentMaturity : void 0,
            experienceName: (0, b.u)(c, "experienceName") ? c.experienceName : void 0,
            experienceCreatorType: (0, b.u)(c, "experienceCreatorType") ? c.experienceCreatorType : void 0,
            candidateContentCreatorType: (0, b.u)(c, "candidateContentCreatorType") ? c.candidateContentCreatorType : void 0,
            creatorName: (0, b.u)(c, "creatorName") ? c.creatorName : void 0,
            priceRobux: (0, b.u)(c, "priceRobux") ? c.priceRobux : void 0,
            isOnSale: (0, b.u)(c, "isOnSale") ? c.isOnSale : void 0,
            favoriteCount: (0, b.u)(c, "favoriteCount") ? c.favoriteCount : void 0,
            saleCount: (0, b.u)(c, "saleCount") ? c.saleCount : void 0,
            creatorEarningsBucket: (0, b.u)(c, "creatorEarningsBucket") ? c.creatorEarningsBucket : void 0,
            avatarCategory: (0, b.u)(c, "avatarCategory") ? c.avatarCategory : void 0
        }
    }

    function ac(a) {
        var c;
        return null == (c = a) ? c : {
            optionType: (0, b.u)(c, "optionType") ? c.optionType : void 0,
            kind: (0, b.u)(c, "kind") ? c.kind : void 0,
            defaultPermissions: (0, b.u)(c, "defaultPermissions") ? u(c.defaultPermissions) : void 0,
            editablePermissions: (0, b.u)(c, "editablePermissions") ? c.editablePermissions : void 0,
            creatable: (0, b.u)(c, "creatable") ? c.creatable : void 0
        }
    }

    function ad(a, c) {
        return null == a ? a : {
            approvals: (0, b.u)(a, "approvals") ? null === a.approvals ? null : a.approvals.map(L) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function ae(a, c) {
        return null == a ? a : {
            agreements: (0, b.u)(a, "agreements") ? null === a.agreements ? null : a.agreements.map(E) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function af(a, c) {
        return null == a ? a : {
            licenses: (0, b.u)(a, "licenses") ? null === a.licenses ? null : a.licenses.map(Y) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function ag(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            ipFamilyId: (0, b.u)(c, "ipFamilyId") ? c.ipFamilyId : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            statusReason: (0, b.u)(c, "statusReason") ? c.statusReason : void 0,
            visibility: (0, b.u)(c, "visibility") ? c.visibility : void 0,
            thumbnailAssetIds: (0, b.u)(c, "thumbnailAssetIds") ? c.thumbnailAssetIds : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            archived: (0, b.u)(c, "archived") ? c.archived : void 0,
            responseTimeMetrics: (0, b.u)(c, "responseTimeMetrics") ? B(c.responseTimeMetrics) : void 0
        }
    }

    function ah(a, c) {
        return null == a ? a : {
            listings: (0, b.u)(a, "listings") ? null === a.listings ? null : a.listings.map(ag) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function ai(a) {
        var c;
        return null == (c = a) ? c : {
            id: c.id,
            accountId: c.accountId,
            targetAccountId: c.targetAccountId,
            ipFamilyId: c.ipFamilyId,
            scope: U(c.scope),
            status: (0, b.u)(c, "status") ? c.status : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
        }
    }

    function aj(a, c) {
        return null == a ? a : {
            officialAgreements: (0, b.u)(a, "officialAgreements") ? null === a.officialAgreements ? null : a.officialAgreements.map(ai) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function ak(a) {
        var c, d;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            listingId: (0, b.u)(c, "listingId") ? c.listingId : void 0,
            listingName: (0, b.u)(c, "listingName") ? c.listingName : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            visibility: (0, b.u)(c, "visibility") ? c.visibility : void 0,
            countries: (0, b.u)(c, "countries") ? c.countries : void 0,
            licenseDuration: (0, b.u)(c, "licenseDuration") ? null == (d = c.licenseDuration) ? d : {
                durationType: (0, b.u)(d, "durationType") ? d.durationType : void 0,
                timeBounds: (0, b.u)(d, "timeBounds") ? t(d.timeBounds) : void 0
            } : void 0,
            maxAgeRating: (0, b.u)(c, "maxAgeRating") ? c.maxAgeRating : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
            licenseType: (0, b.u)(c, "licenseType") ? c.licenseType : void 0,
            licenseTerms: (0, b.u)(c, "licenseTerms") ? y(c.licenseTerms) : void 0
        }
    }

    function al(a, c) {
        return null == a ? a : {
            licenses: (0, b.u)(a, "licenses") ? null === a.licenses ? null : a.licenses.map(ak) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function am(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            visibility: (0, b.u)(c, "visibility") ? c.visibility : void 0,
            thumbnailAssetIds: (0, b.u)(c, "thumbnailAssetIds") ? c.thumbnailAssetIds : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
        }
    }

    function an(a) {
        var c;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
            ipFamilyId: (0, b.u)(c, "ipFamilyId") ? c.ipFamilyId : void 0,
            candidateId: (0, b.u)(c, "candidateId") ? c.candidateId : void 0,
            candidateType: (0, b.u)(c, "candidateType") ? c.candidateType : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            licenseId: (0, b.u)(c, "licenseId") ? c.licenseId : void 0,
            agreementId: (0, b.u)(c, "agreementId") ? c.agreementId : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
        }
    }

    function ao(a) {
        var c;
        return null == (c = a) ? c : {
            revenueTargetType: (0, b.u)(c, "revenueTargetType") ? c.revenueTargetType : void 0,
            revenueTargetId: (0, b.u)(c, "revenueTargetId") ? c.revenueTargetId : void 0,
            iphEarningsRobux: (0, b.u)(c, "iphEarningsRobux") ? c.iphEarningsRobux : void 0,
            creatorEarningsRobux: (0, b.u)(c, "creatorEarningsRobux") ? c.creatorEarningsRobux : void 0,
            transactionCount: (0, b.u)(c, "transactionCount") ? c.transactionCount : void 0
        }
    }

    function ap(a) {
        var c;
        return null == (c = a) ? c : {
            revenueTargetType: (0, b.u)(c, "revenueTargetType") ? c.revenueTargetType : void 0,
            revenueTargetId: (0, b.u)(c, "revenueTargetId") ? c.revenueTargetId : void 0
        }
    }

    function aq(a, c) {
        return null == a ? a : {
            revenueTargets: (0, b.u)(a, "revenueTargets") ? null === a.revenueTargets ? null : a.revenueTargets.map(ap) : void 0,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function ar(a) {
        var c;
        return null == (c = a) ? c : {
            contentType: (0, b.u)(c, "contentType") ? c.contentType : void 0,
            contentId: (0, b.u)(c, "contentId") ? c.contentId : void 0
        }
    }

    function as(a, c) {
        return null == a ? a : {
            content: (0, b.u)(a, "content") ? null === a.content ? null : a.content.map(ar) : void 0
        }
    }

    function at(a) {
        if (void 0 !== a) return null === a ? null : {
            contentType: a.contentType,
            contentId: a.contentId
        }
    }
    var au = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.agreementCandidatesBatchPromoteAgreementCandidatesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesBatchPromoteAgreementCandidates.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidates:batchPromote".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidates:batchPromote",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            licenseId: a.licenseId,
                                            enableMonetization: a.enableMonetization,
                                            agreementCandidateIds: a.agreementCandidateIds
                                        }
                                    }(a.agreementCandidatesBatchPromoteAgreementCandidatesRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(P) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesBatchPromoteAgreementCandidates = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesBatchPromoteAgreementCandidatesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetAgreementCandidateByIdRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesGetAgreementCandidateById.");
                                if (null === a.agreementCandidateId || void 0 === a.agreementCandidateId) throw new b.w("agreementCandidateId", "Required parameter requestParameters.agreementCandidateId was null or undefined when calling agreementCandidatesGetAgreementCandidateById.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementCandidateId", "}"), encodeURIComponent(String(a.agreementCandidateId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetAgreementCandidateById = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesGetAgreementCandidateByIdRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetCreatorLifetimeMetricsForAgreementCandidateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesGetCreatorLifetimeMetricsForAgreementCandidate.");
                                if (null === a.agreementCandidateId || void 0 === a.agreementCandidateId) throw new b.w("agreementCandidateId", "Required parameter requestParameters.agreementCandidateId was null or undefined when calling agreementCandidatesGetCreatorLifetimeMetricsForAgreementCandidate.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement-candidate/{agreementCandidateId}/creator-lifetime-metrics".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementCandidateId", "}"), encodeURIComponent(String(a.agreementCandidateId))),
                                    schemaPath: "/v1/account/{accountId}/agreement-candidate/{agreementCandidateId}/creator-lifetime-metrics",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return V(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetCreatorLifetimeMetricsForAgreementCandidate = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesGetCreatorLifetimeMetricsForAgreementCandidateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetExperienceOverviewByAgreementCandidateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesGetExperienceOverviewByAgreementCandidate.");
                                if (null === a.agreementCandidateId || void 0 === a.agreementCandidateId) throw new b.w("agreementCandidateId", "Required parameter requestParameters.agreementCandidateId was null or undefined when calling agreementCandidatesGetExperienceOverviewByAgreementCandidate.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/experience_overview".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementCandidateId", "}"), encodeURIComponent(String(a.agreementCandidateId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/experience_overview",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        status: (0, b.u)(a, "status") ? a.status : void 0,
                                        version: (0, b.u)(a, "version") ? a.version : void 0,
                                        sections: (0, b.u)(a, "sections") ? null === a.sections ? null : a.sections.map(W) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetExperienceOverviewByAgreementCandidate = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesGetExperienceOverviewByAgreementCandidateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetPlacefileImagesByAgreementCandidateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesGetPlacefileImagesByAgreementCandidate.");
                                if (null === a.agreementCandidateId || void 0 === a.agreementCandidateId) throw new b.w("agreementCandidateId", "Required parameter requestParameters.agreementCandidateId was null or undefined when calling agreementCandidatesGetPlacefileImagesByAgreementCandidate.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/placefile_images".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementCandidateId", "}"), encodeURIComponent(String(a.agreementCandidateId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/placefile_images",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        assetIds: (0, b.u)(a, "assetIds") ? a.assetIds : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesGetPlacefileImagesByAgreementCandidate = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesGetPlacefileImagesByAgreementCandidateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesIgnoreAgreementCandidateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesIgnoreAgreementCandidate.");
                                if (null === a.agreementCandidateId || void 0 === a.agreementCandidateId) throw new b.w("agreementCandidateId", "Required parameter requestParameters.agreementCandidateId was null or undefined when calling agreementCandidatesIgnoreAgreementCandidate.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/ignore".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementCandidateId", "}"), encodeURIComponent(String(a.agreementCandidateId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/ignore",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            reason: a.reason
                                        }
                                    }(a.agreementCandidatesIgnoreAgreementCandidateRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesIgnoreAgreementCandidate = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesIgnoreAgreementCandidateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesListAgreementCandidatesByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesListAgreementCandidatesByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidates".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidates",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        agreementCandidates: (0, b.u)(a, "agreementCandidates") ? null === a.agreementCandidates ? null : a.agreementCandidates.map(h) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesListAgreementCandidatesByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesListAgreementCandidatesByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesListIndexedAgreementCandidatesByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesListIndexedAgreementCandidatesByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.archived && (d.archived = a.archived), void 0 !== a.ipFamilyId && (d.ipFamilyId = a.ipFamilyId), a.dau7DayBucket && (d.dau7DayBucket = a.dau7DayBucket), a.creatorLifetimeVisitBucket && (d.creatorLifetimeVisitBucket = a.creatorLifetimeVisitBucket), a.contentMaturity && (d.contentMaturity = a.contentMaturity), void 0 !== a.offerStatus && (d.offerStatus = a.offerStatus), void 0 !== a.sortBy && (d.sortBy = a.sortBy), void 0 !== a.sortDirection && (d.sortDirection = a.sortDirection), void 0 !== a.candidateType && (d.candidateType = a.candidateType), a.creatorEarningsBucket && (d.creatorEarningsBucket = a.creatorEarningsBucket), a.avatarCategory && (d.avatarCategory = a.avatarCategory), void 0 !== a.priceMin && (d.priceMin = a.priceMin), void 0 !== a.priceMax && (d.priceMax = a.priceMax), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/matches".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/matches",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        agreementCandidates: (0, b.u)(a, "agreementCandidates") ? null === a.agreementCandidates ? null : a.agreementCandidates.map(ab) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesListIndexedAgreementCandidatesByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesListIndexedAgreementCandidatesByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesPromoteAgreementCandidateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementCandidatesPromoteAgreementCandidate.");
                                if (null === a.agreementCandidateId || void 0 === a.agreementCandidateId) throw new b.w("agreementCandidateId", "Required parameter requestParameters.agreementCandidateId was null or undefined when calling agreementCandidatesPromoteAgreementCandidate.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/promote".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementCandidateId", "}"), encodeURIComponent(String(a.agreementCandidateId))),
                                    schemaPath: "/v1/account/{accountId}/agreement_candidate/{agreementCandidateId}/promote",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            licenseId: a.licenseId,
                                            enableMonetization: a.enableMonetization,
                                            promotionType: a.promotionType,
                                            feedbackText: a.feedbackText
                                        }
                                    }(a.agreementCandidatesPromoteAgreementCandidateRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return o(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementCandidatesPromoteAgreementCandidate = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementCandidatesPromoteAgreementCandidateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        av = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.agreementsAcceptAgreementDisputeRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsAcceptAgreementDispute.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsAcceptAgreementDispute.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/accept_dispute".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/accept_dispute",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsAcceptAgreementDispute = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsAcceptAgreementDisputeRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsAcceptAgreementOfferRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsAcceptAgreementOffer.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsAcceptAgreementOffer.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/accept_offer".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/accept_offer",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsAcceptAgreementOffer = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsAcceptAgreementOfferRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsAcknowledgeCompletedChangeRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsAcknowledgeCompletedChangeRequest.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsAcknowledgeCompletedChangeRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/acknowledge_completed_change_request".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/acknowledge_completed_change_request",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsAcknowledgeCompletedChangeRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsAcknowledgeCompletedChangeRequestRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsActivateAcceptedAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsActivateAcceptedAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsActivateAcceptedAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/activate".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/activate",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsActivateAcceptedAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsActivateAcceptedAgreementRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsApproveConditionalChangeRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsApproveConditionalChangeRequest.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsApproveConditionalChangeRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/approve_conditional_change_request".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/approve_conditional_change_request",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsApproveConditionalChangeRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsApproveConditionalChangeRequestRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsApproveLicenseApplicationRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsApproveLicenseApplication.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsApproveLicenseApplication.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/approve".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/approve",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsApproveLicenseApplication = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsApproveLicenseApplicationRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsArchiveUnsuccessfulOfferRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsArchiveUnsuccessfulOffer.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsArchiveUnsuccessfulOffer.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/archive_unsuccessful_offer".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/archive_unsuccessful_offer",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsArchiveUnsuccessfulOffer = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsArchiveUnsuccessfulOfferRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsAttestIpRemovalRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsAttestIpRemoval.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsAttestIpRemoval.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/attest_ip_removal".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/attest_ip_removal",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsAttestIpRemoval = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsAttestIpRemovalRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsBatchGetAgreementStatusByIdsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsBatchGetAgreementStatusByIds.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreements/ids".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/agreements/ids",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            agreementIds: a.agreementIds
                                        }
                                    }(a.agreementsBatchGetAgreementStatusByIdsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(O) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsBatchGetAgreementStatusByIds = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsBatchGetAgreementStatusByIdsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsBatchGetAgreementsByRevenueTargetsForCreatorRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.creatorType || void 0 === a.creatorType) throw new b.w("creatorType", "Required parameter requestParameters.creatorType was null or undefined when calling agreementsBatchGetAgreementsByRevenueTargetsForCreator.");
                                if (null === a.creatorId || void 0 === a.creatorId) throw new b.w("creatorId", "Required parameter requestParameters.creatorId was null or undefined when calling agreementsBatchGetAgreementsByRevenueTargetsForCreator.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/creator_type/{creatorType}/creator_id/{creatorId}/agreements/by-revenue-targets".replace("{".concat("creatorType", "}"), encodeURIComponent(String(a.creatorType))).replace("{".concat("creatorId", "}"), encodeURIComponent(String(a.creatorId))),
                                    schemaPath: "/v1/creator_type/{creatorType}/creator_id/{creatorId}/agreements/by-revenue-targets",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            revenueTargets: a.revenueTargets.map(r)
                                        }
                                    }(a.agreementsBatchGetAgreementsByRevenueTargetsForCreatorRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(F) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsBatchGetAgreementsByRevenueTargetsForCreator = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsBatchGetAgreementsByRevenueTargetsForCreatorRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsCancelAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsCancelAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsCancelAgreement.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/cancel".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/cancel",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            reason: a.reason
                                        }
                                    }(a.agreementsCancelAgreementRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsCancelAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsCancelAgreementRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsCompleteChangeRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsCompleteChangeRequest.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsCompleteChangeRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/complete_change_request".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/complete_change_request",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsCompleteChangeRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsCompleteChangeRequestRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsCompleteConditionalChangeRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsCompleteConditionalChangeRequest.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsCompleteConditionalChangeRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/complete_conditional_change_request".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/complete_conditional_change_request",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsCompleteConditionalChangeRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsCompleteConditionalChangeRequestRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsCreateInternalLicenseAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsCreateInternalLicenseAgreement.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/internal_license_agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/internal_license_agreements",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            ipFamilyId: a.ipFamilyId,
                                            contentType: a.contentType,
                                            contentId: a.contentId,
                                            badges: a.badges.map(H)
                                        }
                                    }(a.agreementsCreateInternalLicenseAgreementRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    var c, d;
                                    return null == a ? a : {
                                        agreement: (0, b.u)(a, "agreement") ? null == (c = a.agreement) ? c : {
                                            id: (0, b.u)(c, "id") ? c.id : void 0,
                                            accountId: (0, b.u)(c, "accountId") ? c.accountId : void 0,
                                            licenseId: (0, b.u)(c, "licenseId") ? c.licenseId : void 0,
                                            targetAccountId: (0, b.u)(c, "targetAccountId") ? c.targetAccountId : void 0,
                                            status: (0, b.u)(c, "status") ? c.status : void 0,
                                            statusExpireAt: (0, b.u)(c, "statusExpireAt") ? null === c.statusExpireAt ? null : new Date(c.statusExpireAt) : void 0,
                                            terminatesAt: (0, b.u)(c, "terminatesAt") ? null === c.terminatesAt ? null : new Date(c.terminatesAt) : void 0,
                                            disputeReasons: (0, b.u)(c, "disputeReasons") ? null === c.disputeReasons ? null : c.disputeReasons.map(n) : void 0,
                                            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
                                            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0,
                                            enableMonetization: (0, b.u)(c, "enableMonetization") ? c.enableMonetization : void 0,
                                            creatorLifetimeVisitBucket: (0, b.u)(c, "creatorLifetimeVisitBucket") ? c.creatorLifetimeVisitBucket : void 0,
                                            activeChangeRequest: (0, b.u)(c, "activeChangeRequest") ? k(c.activeChangeRequest) : void 0,
                                            conditionalChangeRequest: (0, b.u)(c, "conditionalChangeRequest") ? l(c.conditionalChangeRequest) : void 0,
                                            startTime: (0, b.u)(c, "startTime") ? null === c.startTime ? null : new Date(c.startTime) : void 0,
                                            endTime: (0, b.u)(c, "endTime") ? null === c.endTime ? null : new Date(c.endTime) : void 0,
                                            ipRemovalAttestation: (0, b.u)(c, "ipRemovalAttestation") ? m(c.ipRemovalAttestation) : void 0
                                        } : void 0,
                                        contentBadge: (0, b.u)(a, "contentBadge") ? null == (d = a.contentBadge) ? d : {
                                            contentType: (0, b.u)(d, "contentType") ? d.contentType : void 0,
                                            contentId: (0, b.u)(d, "contentId") ? d.contentId : void 0,
                                            badges: (0, b.u)(d, "badges") ? null === d.badges ? null : d.badges.map(G) : void 0,
                                            agreementId: (0, b.u)(d, "agreementId") ? d.agreementId : void 0,
                                            updatedAt: (0, b.u)(d, "updatedAt") ? null === d.updatedAt ? null : new Date(d.updatedAt) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsCreateInternalLicenseAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsCreateInternalLicenseAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsDisputeAgreementOfferRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsDisputeAgreementOffer.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsDisputeAgreementOffer.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/dispute_offer".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/dispute_offer",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            disputeReason: a.disputeReason
                                        }
                                    }(a.agreementsDisputeAgreementOfferRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsDisputeAgreementOffer = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsDisputeAgreementOfferRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsEnableMonetizationRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsEnableMonetization.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsEnableMonetization.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/enable_monetization".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/enable_monetization",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsEnableMonetization = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsEnableMonetizationRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsGetAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsGetAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return aa(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsGetAgreementCountByStatusAndAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetAgreementCountByStatusAndAccount.");
                                return d = {}, void 0 !== a.statuses && (d.statuses = a.statuses), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreements/count".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/agreements/count",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return X(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetAgreementCountByStatusAndAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetAgreementCountByStatusAndAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsGetAgreementCountByStatusAndTargetAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetAgreementCountByStatusAndTargetAccount.");
                                return d = {}, void 0 !== a.statuses && (d.statuses = a.statuses), e = {}, [4, this.request({
                                    path: "/v1/agreements/{accountId}/creator_agreements/count".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/agreements/{accountId}/creator_agreements/count",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return X(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetAgreementCountByStatusAndTargetAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetAgreementCountByStatusAndTargetAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsGetCreatorAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetCreatorAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsGetCreatorAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/creator_agreement/{agreementId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/creator_agreement/{agreementId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return aa(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetCreatorAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetCreatorAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsGetCreatorLifetimeMetricsForAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetCreatorLifetimeMetricsForAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsGetCreatorLifetimeMetricsForAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/creator-lifetime-metrics".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/creator-lifetime-metrics",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return V(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetCreatorLifetimeMetricsForAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetCreatorLifetimeMetricsForAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsGetCreatorPitchImagesByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetCreatorPitchImagesByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsGetCreatorPitchImagesByAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/creator_agreement/{agreementId}/pitch_images".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/creator_agreement/{agreementId}/pitch_images",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return q(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetCreatorPitchImagesByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetCreatorPitchImagesByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsGetPitchImagesByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsGetPitchImagesByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsGetPitchImagesByAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/pitch_images".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/pitch_images",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return q(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsGetPitchImagesByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsGetPitchImagesByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsInitiateChangeRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsInitiateChangeRequest.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsInitiateChangeRequest.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/initiate_change_request".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/initiate_change_request",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            changeRequestReason: a.changeRequestReason
                                        }
                                    }(a.agreementsInitiateChangeRequestRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        status: (0, b.u)(a, "status") ? a.status : void 0,
                                        reason: (0, b.u)(a, "reason") ? a.reason : void 0,
                                        rejectionMessage: (0, b.u)(a, "rejectionMessage") ? a.rejectionMessage : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsInitiateChangeRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsInitiateChangeRequestRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementActivitiesByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListAgreementActivitiesByAccount.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsListAgreementActivitiesByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/activities".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/activities",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        activities: (0, b.u)(a, "activities") ? null === a.activities ? null : a.activities.map(g) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementActivitiesByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListAgreementActivitiesByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementTargetsByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListAgreementTargetsByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsListAgreementTargetsByAgreement.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/targets".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/targets",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        targets: (0, b.u)(a, "targets") ? null === a.targets ? null : a.targets.map(p) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementTargetsByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListAgreementTargetsByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListAgreementsByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), void 0 !== a.licenseTypes && (d.licenseTypes = a.licenseTypes), void 0 !== a.statuses && (d.statuses = a.statuses), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/agreements",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ae(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListAgreementsByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByCreatorRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.creatorId || void 0 === a.creatorId) throw new b.w("creatorId", "Required parameter requestParameters.creatorId was null or undefined when calling agreementsListAgreementsByCreator.");
                                if (null === a.creatorType || void 0 === a.creatorType) throw new b.w("creatorType", "Required parameter requestParameters.creatorType was null or undefined when calling agreementsListAgreementsByCreator.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), void 0 !== a.licenseTypes && (d.licenseTypes = a.licenseTypes), void 0 !== a.statuses && (d.statuses = a.statuses), e = {}, [4, this.request({
                                    path: "/v1/creator_type/{creatorType}/creator_id/{creatorId}/agreements".replace("{".concat("creatorId", "}"), encodeURIComponent(String(a.creatorId))).replace("{".concat("creatorType", "}"), encodeURIComponent(String(a.creatorType))),
                                    schemaPath: "/v1/creator_type/{creatorType}/creator_id/{creatorId}/agreements",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ae(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByCreator = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListAgreementsByCreatorRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListAgreementsByLicense.");
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling agreementsListAgreementsByLicense.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/license/{licenseId}/agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/account/{accountId}/license/{licenseId}/agreements",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        agreements: (0, b.u)(a, "agreements") ? null === a.agreements ? null : a.agreements.map(o) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListAgreementsByLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByTargetAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListAgreementsByTargetAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), void 0 !== a.licenseTypes && (d.licenseTypes = a.licenseTypes), void 0 !== a.statuses && (d.statuses = a.statuses), e = {}, [4, this.request({
                                    path: "/v1/agreements/{accountId}/creator_agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/agreements/{accountId}/creator_agreements",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ae(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListAgreementsByTargetAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListAgreementsByTargetAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListContentBadgesByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListContentBadgesByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsListContentBadgesByAgreement.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/content-badges".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/content-badges",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        contentBadges: (0, b.u)(a, "contentBadges") ? null === a.contentBadges ? null : a.contentBadges.map(R) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListContentBadgesByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListContentBadgesByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListHydratedAgreementTargetsByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListHydratedAgreementTargetsByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsListHydratedAgreementTargetsByAgreement.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/hydrated-targets".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/hydrated-targets",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        targets: (0, b.u)(a, "targets") ? null === a.targets ? null : a.targets.map(_) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListHydratedAgreementTargetsByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListHydratedAgreementTargetsByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListRevenueTargetEarningsByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListRevenueTargetEarningsByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsListRevenueTargetEarningsByAgreement.");
                                return d = {}, void 0 !== a.startDate && (d.startDate = a.startDate), void 0 !== a.endDate && (d.endDate = a.endDate), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/revenue-target-earnings".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/revenue-target-earnings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        revenueTargetEarnings: (0, b.u)(a, "revenueTargetEarnings") ? null === a.revenueTargetEarnings ? null : a.revenueTargetEarnings.map(ao) : void 0,
                                        earningsDataThroughTime: (0, b.u)(a, "earningsDataThroughTime") ? null === a.earningsDataThroughTime ? null : new Date(a.earningsDataThroughTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListRevenueTargetEarningsByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListRevenueTargetEarningsByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsListRevenueTargetsByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsListRevenueTargetsByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsListRevenueTargetsByAgreement.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/revenue-targets".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/revenue-targets",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return aq(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsListRevenueTargetsByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsListRevenueTargetsByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsRejectAgreementDisputeRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsRejectAgreementDispute.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsRejectAgreementDispute.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/reject_dispute".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/reject_dispute",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsRejectAgreementDispute = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsRejectAgreementDisputeRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsRejectConditionalChangeRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsRejectConditionalChangeRequest.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsRejectConditionalChangeRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/reject_conditional_change_request".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/reject_conditional_change_request",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsRejectConditionalChangeRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsRejectConditionalChangeRequestRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsRejectLicenseApplicationRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsRejectLicenseApplication.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsRejectLicenseApplication.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/reject".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/reject",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            feedback: a.feedback
                                        }
                                    }(a.agreementsRejectLicenseApplicationRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsRejectLicenseApplication = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsRejectLicenseApplicationRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsSetContentBadgesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsSetContentBadges.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsSetContentBadges.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/content-badges".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/content-badges",
                                    method: "PUT",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            contentBadges: a.contentBadges.map(I)
                                        }
                                    }(a.agreementsSetContentBadgesRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        contentBadges: (0, b.u)(a, "contentBadges") ? null === a.contentBadges ? null : a.contentBadges.map(R) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsSetContentBadges = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsSetContentBadgesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.agreementsSubmitForApprovalRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsSubmitForApproval.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsSubmitForApproval.");
                                if (null === a.agreementsSubmitForApprovalRequest || void 0 === a.agreementsSubmitForApprovalRequest) throw new b.w("agreementsSubmitForApprovalRequest", "Required parameter requestParameters.agreementsSubmitForApprovalRequest was null or undefined when calling agreementsSubmitForApproval.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/approvals".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/approvals",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            contentType: a.contentType,
                                            contentId: a.contentId,
                                            collectibleListing: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    name: a.name,
                                                    description: a.description,
                                                    collectibleItemType: a.collectibleItemType,
                                                    priceConfiguration: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            free: a.free,
                                                            dynamicPrice: function(a) {
                                                                if (void 0 !== a) return null === a ? null : {
                                                                    minimumPrice: a.minimumPrice,
                                                                    priceOffset: a.priceOffset,
                                                                    optOutFromRegionalPricing: a.optOutFromRegionalPricing
                                                                }
                                                            }(a.dynamicPrice)
                                                        }
                                                    }(a.priceConfiguration),
                                                    quantity: a.quantity,
                                                    quantityLimitPerUser: a.quantityLimitPerUser,
                                                    resaleRestriction: a.resaleRestriction,
                                                    saleLocationType: a.saleLocationType,
                                                    placeIds: a.placeIds
                                                }
                                            }(a.collectibleListing)
                                        }
                                    }(a.agreementsSubmitForApprovalRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.agreementsSubmitForApproval = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsSubmitForApprovalRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.agreementsUpdateCreatorPitchImagesByAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling agreementsUpdateCreatorPitchImagesByAgreement.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling agreementsUpdateCreatorPitchImagesByAgreement.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/creator_agreement/{agreementId}/pitch_images".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/creator_agreement/{agreementId}/pitch_images",
                                    method: "PUT",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            pitchImageAssetIds: a.pitchImageAssetIds
                                        }
                                    }(a.agreementsUpdateCreatorPitchImagesByAgreementRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return q(a)
                                })]
                        }
                    })
                })
            }, c.prototype.agreementsUpdateCreatorPitchImagesByAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.agreementsUpdateCreatorPitchImagesByAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        aw = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.approvalsCancelApprovalRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling approvalsCancelApproval.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling approvalsCancelApproval.");
                                if (null === a.approvalId || void 0 === a.approvalId) throw new b.w("approvalId", "Required parameter requestParameters.approvalId was null or undefined when calling approvalsCancelApproval.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/approvals/{approvalId}/cancel".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))).replace("{".concat("approvalId", "}"), encodeURIComponent(String(a.approvalId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/approvals/{approvalId}/cancel",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return L(a)
                                })]
                        }
                    })
                })
            }, c.prototype.approvalsCancelApproval = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.approvalsCancelApprovalRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.approvalsGetContentApprovalRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling approvalsGetContentApproval.");
                                if (null === a.contentType || void 0 === a.contentType) throw new b.w("contentType", "Required parameter requestParameters.contentType was null or undefined when calling approvalsGetContentApproval.");
                                if (null === a.contentId || void 0 === a.contentId) throw new b.w("contentId", "Required parameter requestParameters.contentId was null or undefined when calling approvalsGetContentApproval.");
                                return d = {}, void 0 !== a.contentType && (d.contentType = a.contentType), void 0 !== a.contentId && (d.contentId = a.contentId), void 0 !== a.agreementId && (d.agreementId = a.agreementId), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/content-approval".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/content-approval",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    var c, d, e;
                                    return null == a ? a : {
                                        id: a.id,
                                        agreementId: a.agreementId,
                                        contentType: (0, b.u)(a, "contentType") ? a.contentType : void 0,
                                        contentId: a.contentId,
                                        contentVersion: (0, b.u)(a, "contentVersion") ? a.contentVersion : void 0,
                                        collectibleListing: null == (c = a.collectibleListing) ? c : {
                                            name: (0, b.u)(c, "name") ? c.name : void 0,
                                            description: (0, b.u)(c, "description") ? c.description : void 0,
                                            collectibleItemType: (0, b.u)(c, "collectibleItemType") ? c.collectibleItemType : void 0,
                                            priceConfiguration: null == (d = c.priceConfiguration) ? d : {
                                                free: (0, b.u)(d, "free") ? d.free : void 0,
                                                dynamicPrice: (0, b.u)(d, "dynamicPrice") ? null == (e = d.dynamicPrice) ? e : {
                                                    minimumPrice: (0, b.u)(e, "minimumPrice") ? e.minimumPrice : void 0,
                                                    priceOffset: (0, b.u)(e, "priceOffset") ? e.priceOffset : void 0,
                                                    optOutFromRegionalPricing: (0, b.u)(e, "optOutFromRegionalPricing") ? e.optOutFromRegionalPricing : void 0
                                                } : void 0
                                            },
                                            quantity: (0, b.u)(c, "quantity") ? c.quantity : void 0,
                                            quantityLimitPerUser: (0, b.u)(c, "quantityLimitPerUser") ? c.quantityLimitPerUser : void 0,
                                            resaleRestriction: (0, b.u)(c, "resaleRestriction") ? c.resaleRestriction : void 0,
                                            saleLocationType: (0, b.u)(c, "saleLocationType") ? c.saleLocationType : void 0,
                                            placeIds: (0, b.u)(c, "placeIds") ? c.placeIds : void 0
                                        },
                                        accountId: a.accountId,
                                        targetAccountId: a.targetAccountId,
                                        status: (0, b.u)(a, "status") ? a.status : void 0,
                                        decisionNote: (0, b.u)(a, "decisionNote") ? a.decisionNote : void 0,
                                        createdAtTime: (0, b.u)(a, "createdAtTime") ? new Date(a.createdAtTime) : void 0,
                                        updatedAtTime: (0, b.u)(a, "updatedAtTime") ? new Date(a.updatedAtTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.approvalsGetContentApproval = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.approvalsGetContentApprovalRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.approvalsListApprovalsByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling approvalsListApprovalsByAccount.");
                                return d = {}, void 0 !== a.statuses && (d.statuses = a.statuses), void 0 !== a.agreementId && (d.agreementId = a.agreementId), void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/approvals".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/approvals",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ad(a)
                                })]
                        }
                    })
                })
            }, c.prototype.approvalsListApprovalsByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.approvalsListApprovalsByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.approvalsListApprovalsByTargetAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling approvalsListApprovalsByTargetAccount.");
                                if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling approvalsListApprovalsByTargetAccount.");
                                return d = {}, void 0 !== a.status && (d.status = a.status), void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/agreement/{agreementId}/approvals".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                    schemaPath: "/v1/account/{accountId}/agreement/{agreementId}/approvals",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ad(a)
                                })]
                        }
                    })
                })
            }, c.prototype.approvalsListApprovalsByTargetAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.approvalsListApprovalsByTargetAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.approvalsProcessApprovalActionRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling approvalsProcessApprovalAction.");
                                if (null === a.approvalId || void 0 === a.approvalId) throw new b.w("approvalId", "Required parameter requestParameters.approvalId was null or undefined when calling approvalsProcessApprovalAction.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/approval/{approvalId}/decision".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("approvalId", "}"), encodeURIComponent(String(a.approvalId))),
                                    schemaPath: "/v1/account/{accountId}/approval/{approvalId}/decision",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            action: a.action,
                                            decisionNote: a.decisionNote
                                        }
                                    }(a.approvalsProcessApprovalActionRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.approvalsProcessApprovalAction = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.approvalsProcessApprovalActionRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c
        }(b._),
        ax = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.avatarOffersBatchCreateAvatarOffersRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling avatarOffersBatchCreateAvatarOffers.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/avatar_offers:batchCreate".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/avatar_offers:batchCreate",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            licenseId: a.licenseId,
                                            enableMonetization: a.enableMonetization,
                                            items: a.items.map(N)
                                        }
                                    }(a.avatarOffersBatchCreateAvatarOffersRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(M) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.avatarOffersBatchCreateAvatarOffers = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.avatarOffersBatchCreateAvatarOffersRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        ay = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.creatorGetMarketplaceEarningsBucketRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.creatorType || void 0 === a.creatorType) throw new b.w("creatorType", "Required parameter requestParameters.creatorType was null or undefined when calling creatorGetMarketplaceEarningsBucket.");
                                if (null === a.creatorId || void 0 === a.creatorId) throw new b.w("creatorId", "Required parameter requestParameters.creatorId was null or undefined when calling creatorGetMarketplaceEarningsBucket.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/creator_type/{creatorType}/creator_id/{creatorId}/marketplace-earnings-bucket".replace("{".concat("creatorType", "}"), encodeURIComponent(String(a.creatorType))).replace("{".concat("creatorId", "}"), encodeURIComponent(String(a.creatorId))),
                                    schemaPath: "/v1/creator_type/{creatorType}/creator_id/{creatorId}/marketplace-earnings-bucket",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        creatorEarningsBucket: (0, b.u)(a, "creatorEarningsBucket") ? a.creatorEarningsBucket : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.creatorGetMarketplaceEarningsBucket = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.creatorGetMarketplaceEarningsBucketRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        az = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.earningsExportEarningsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling earningsExportEarnings.");
                                return d = {}, void 0 !== a.startDate && (d.startDate = a.startDate), void 0 !== a.endDate && (d.endDate = a.endDate), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/earnings/export".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/earnings/export",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.y(g)]
                        }
                    })
                })
            }, c.prototype.earningsExportEarnings = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.earningsExportEarningsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        aA = (function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            d(c, a), c.prototype.ipInventoryAssetsBatchRegisterIpInventoryAssetsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling ipInventoryAssetsBatchRegisterIpInventoryAssets.");
                                if (null === a.ipFamilyId || void 0 === a.ipFamilyId) throw new b.w("ipFamilyId", "Required parameter requestParameters.ipFamilyId was null or undefined when calling ipInventoryAssetsBatchRegisterIpInventoryAssets.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/ip_families/{ipFamilyId}/inventory_assets".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("ipFamilyId", "}"), encodeURIComponent(String(a.ipFamilyId))),
                                    schemaPath: "/v1/account/{accountId}/ip_families/{ipFamilyId}/inventory_assets",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assetIds: a.assetIds
                                        }
                                    }(a.ipInventoryAssetsBatchRegisterIpInventoryAssetsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        successAssetIds: (0, b.u)(a, "successAssetIds") ? a.successAssetIds : void 0,
                                        errors: (0, b.u)(a, "errors") ? null === a.errors ? null : a.errors.map(Q) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.ipInventoryAssetsBatchRegisterIpInventoryAssets = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.ipInventoryAssetsBatchRegisterIpInventoryAssetsRaw(a, b)];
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
            return d(c, a), c.prototype.lLMModerationModerateMessageRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/llm-moderation/moderate-message",
                                    schemaPath: "/v1/llm-moderation/moderate-message",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            message: a.message
                                        }
                                    }(a.lLMModerationModerateMessageRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        status: (0, b.u)(a, "status") ? a.status : void 0,
                                        reason: (0, b.u)(a, "reason") ? a.reason : void 0,
                                        rejectionMessage: (0, b.u)(a, "rejectionMessage") ? a.rejectionMessage : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.lLMModerationModerateMessage = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.lLMModerationModerateMessageRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._)),
        aB = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.licensesApplyToLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling licensesApplyToLicense.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/license/{licenseId}/apply".replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/license/{licenseId}/apply",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            enableMonetization: a.enableMonetization,
                                            pitch: a.pitch,
                                            targets: a.targets.map(i),
                                            startTime: void 0 === a.startTime ? void 0 : null === a.startTime ? null : a.startTime.toISOString(),
                                            endTime: void 0 === a.endTime ? void 0 : null === a.endTime ? null : a.endTime.toISOString(),
                                            revenueTargets: void 0 === a.revenueTargets ? void 0 : null === a.revenueTargets ? null : a.revenueTargets.map(K),
                                            pitchImageAssetIds: a.pitchImageAssetIds
                                        }
                                    }(a.licensesApplyToLicenseRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return o(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesApplyToLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesApplyToLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesArchiveLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling licensesArchiveLicense.");
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling licensesArchiveLicense.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/license/{licenseId}/archive".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/account/{accountId}/license/{licenseId}/archive",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.licensesArchiveLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesArchiveLicenseRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.licensesCreateLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling licensesCreateLicense.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/licenses".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/licenses",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            listingId: a.listingId,
                                            name: a.name,
                                            description: a.description,
                                            royaltyRate: a.royaltyRate,
                                            dau7DayThreshold: a.dau7DayThreshold,
                                            creatorDau7DayThreshold: a.creatorDau7DayThreshold,
                                            maxAgeRating: a.maxAgeRating,
                                            countries: a.countries,
                                            visibility: a.visibility,
                                            enableMonetization: a.enableMonetization,
                                            licenseDuration: T(a.licenseDuration),
                                            contentStandardsDocumentId: a.contentStandardsDocumentId,
                                            contentStandardScope: a.contentStandardScope,
                                            contentStandardAnswers: void 0 === a.contentStandardAnswers ? void 0 : null === a.contentStandardAnswers ? null : a.contentStandardAnswers.map(S),
                                            licenseType: a.licenseType,
                                            licenseTerms: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    reselling: a.reselling,
                                                    minimumCreatorEarningsBucket: a.minimumCreatorEarningsBucket,
                                                    requiresContentApproval: a.requiresContentApproval
                                                }
                                            }(a.licenseTerms),
                                            options: void 0 === a.options ? void 0 : null === a.options ? null : a.options.map(w)
                                        }
                                    }(a.licensesCreateLicenseRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return Y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesCreateLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesCreateLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesGetLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling licensesGetLicense.");
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling licensesGetLicense.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/license/{licenseId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/account/{accountId}/license/{licenseId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return Y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesGetLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesGetLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesGetPublicLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling licensesGetPublicLicense.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/license/{licenseId}".replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/license/{licenseId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return Y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesGetPublicLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesGetPublicLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListEligibleContentsByLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling licensesListEligibleContentsByLicense.");
                                return d = {}, void 0 !== a.contentType && (d.contentType = a.contentType), void 0 !== a.creatorId && (d.creatorId = a.creatorId), void 0 !== a.creatorType && (d.creatorType = a.creatorType), void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/license/{licenseId}/eligible_contents".replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/license/{licenseId}/eligible_contents",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        agreementContents: (0, b.u)(a, "agreementContents") ? null === a.agreementContents ? null : a.agreementContents.map(j) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListEligibleContentsByLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListEligibleContentsByLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListLicenseOptionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.kind && (d.kind = a.kind), void 0 !== a.includeNonCreatable && (d.includeNonCreatable = a.includeNonCreatable), e = {}, [4, this.request({
                                    path: "/v1/license-options",
                                    schemaPath: "/v1/license-options",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        options: (0, b.u)(a, "options") ? null === a.options ? null : a.options.map(ac) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListLicenseOptions = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListLicenseOptionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListLicensesByListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling licensesListLicensesByListing.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling licensesListLicensesByListing.");
                                return d = {}, void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.pageSize && (d.pageSize = a.pageSize), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}/licenses".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}/licenses",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return af(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListLicensesByListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListLicensesByListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                    path: "/v1/licenses",
                                    schemaPath: "/v1/licenses",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return af(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicenses = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListPublicLicensesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesByListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling licensesListPublicLicensesByListing.");
                                return d = {}, void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.pageSize && (d.pageSize = a.pageSize), e = {}, [4, this.request({
                                    path: "/v1/listing/{listingId}/licenses".replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/listing/{listingId}/licenses",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return af(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesByListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListPublicLicensesByListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesByListingUnauthenticatedRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling licensesListPublicLicensesByListingUnauthenticated.");
                                return d = {}, void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.pageSize && (d.pageSize = a.pageSize), e = {}, [4, this.request({
                                    path: "/v1/listing/{listingId}/public-licenses".replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/listing/{listingId}/public-licenses",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return al(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesByListingUnauthenticated = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListPublicLicensesByListingUnauthenticatedRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesUnauthenticatedRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                    path: "/v1/public-licenses",
                                    schemaPath: "/v1/public-licenses",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return al(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesListPublicLicensesUnauthenticated = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesListPublicLicensesUnauthenticatedRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.licensesUpdateLicenseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling licensesUpdateLicense.");
                                if (null === a.licenseId || void 0 === a.licenseId) throw new b.w("licenseId", "Required parameter requestParameters.licenseId was null or undefined when calling licensesUpdateLicense.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/license/{licenseId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("licenseId", "}"), encodeURIComponent(String(a.licenseId))),
                                    schemaPath: "/v1/account/{accountId}/license/{licenseId}",
                                    method: "PUT",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description,
                                            royaltyRate: a.royaltyRate,
                                            dau7DayThreshold: a.dau7DayThreshold,
                                            creatorDau7DayThreshold: a.creatorDau7DayThreshold,
                                            maxAgeRating: a.maxAgeRating,
                                            countries: a.countries,
                                            visibility: a.visibility,
                                            enableMonetization: a.enableMonetization,
                                            licenseDuration: T(a.licenseDuration),
                                            licenseTerms: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    reselling: a.reselling,
                                                    minimumCreatorEarningsBucket: a.minimumCreatorEarningsBucket,
                                                    requiresContentApproval: a.requiresContentApproval
                                                }
                                            }(a.licenseTerms),
                                            contentStandardsDocumentId: a.contentStandardsDocumentId,
                                            contentStandardScope: a.contentStandardScope,
                                            contentStandardAnswers: void 0 === a.contentStandardAnswers ? void 0 : null === a.contentStandardAnswers ? null : a.contentStandardAnswers.map(S),
                                            options: void 0 === a.options ? void 0 : null === a.options ? null : a.options.map(w)
                                        }
                                    }(a.licensesUpdateLicenseRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return Y(a)
                                })]
                        }
                    })
                })
            }, c.prototype.licensesUpdateLicense = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensesUpdateLicenseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        aC = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.licensingDocumentsUploadLicensingDocumentRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling licensingDocumentsUploadLicensingDocument.");
                                return d = {}, e = {}, g = (0, b.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, void 0 !== a.file && g.append("file", a.file), [4, this.request({
                                    path: "/v1/account/{accountId}/licensing_documents".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/licensing_documents",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: g
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        id: (0, b.u)(a, "id") ? a.id : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.licensingDocumentsUploadLicensingDocument = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.licensingDocumentsUploadLicensingDocumentRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        aD = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.listingsArchiveListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsArchiveListing.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsArchiveListing.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}/archive".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}/archive",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ag(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsArchiveListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsArchiveListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsCreateListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsCreateListing.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/listings".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/listings",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            ipFamilyId: a.ipFamilyId,
                                            name: a.name,
                                            description: a.description,
                                            thumbnailAssetIds: a.thumbnailAssetIds
                                        }
                                    }(a.listingsCreateListingRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ag(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsCreateListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsCreateListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsGetListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsGetListing.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsGetListing.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ag(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsGetListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsGetListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsGetListingShowcaseContentRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsGetListingShowcaseContent.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsGetListingShowcaseContent.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}/showcase-content".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}/showcase-content",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return as(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsGetListingShowcaseContent = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsGetListingShowcaseContentRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsGetPublicListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsGetPublicListing.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/listing/{listingId}".replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/listing/{listingId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ag(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsGetPublicListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsGetPublicListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsGetPublicListingShowcaseContentRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsGetPublicListingShowcaseContent.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/public-listing/{listingId}/showcase-content".replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/public-listing/{listingId}/showcase-content",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return as(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsGetPublicListingShowcaseContent = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsGetPublicListingShowcaseContentRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsGetPublicListingUnauthenticatedRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsGetPublicListingUnauthenticated.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/public-listing/{listingId}".replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/public-listing/{listingId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return am(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsGetPublicListingUnauthenticated = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsGetPublicListingUnauthenticatedRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsListListingsByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsListListingsByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/listings".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/listings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ah(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsListListingsByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsListListingsByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsListPublicListingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/listings",
                                    schemaPath: "/v1/listings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ah(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsListPublicListings = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsListPublicListingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsListPublicListingsUnauthenticatedRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/public-listings",
                                    schemaPath: "/v1/public-listings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        listings: (0, b.u)(a, "listings") ? null === a.listings ? null : a.listings.map(am) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.listingsListPublicListingsUnauthenticated = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsListPublicListingsUnauthenticatedRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsListShowcaseEligibleContentByListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsListShowcaseEligibleContentByListing.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsListShowcaseEligibleContentByListing.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}/showcase-eligible-content".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}/showcase-eligible-content",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        content: (0, b.u)(a, "content") ? null === a.content ? null : a.content.map(ar) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.listingsListShowcaseEligibleContentByListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsListShowcaseEligibleContentByListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsReplaceListingShowcaseContentRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsReplaceListingShowcaseContent.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsReplaceListingShowcaseContent.");
                                if (null === a.ifMatch || void 0 === a.ifMatch) throw new b.w("ifMatch", "Required parameter requestParameters.ifMatch was null or undefined when calling listingsReplaceListingShowcaseContent.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", void 0 !== a.ifMatch && null !== a.ifMatch && (e["If-Match"] = String(a.ifMatch)), [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}/showcase-content".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}/showcase-content",
                                    method: "PUT",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            content: a.content.map(at)
                                        }
                                    }(a.listingsReplaceListingShowcaseContentRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return as(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsReplaceListingShowcaseContent = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsReplaceListingShowcaseContentRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.listingsUpdateListingRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling listingsUpdateListing.");
                                if (null === a.listingId || void 0 === a.listingId) throw new b.w("listingId", "Required parameter requestParameters.listingId was null or undefined when calling listingsUpdateListing.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/listing/{listingId}".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("listingId", "}"), encodeURIComponent(String(a.listingId))),
                                    schemaPath: "/v1/account/{accountId}/listing/{listingId}",
                                    method: "PUT",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            name: a.name,
                                            description: a.description,
                                            thumbnailAssetIds: a.thumbnailAssetIds
                                        }
                                    }(a.listingsUpdateListingRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ag(a)
                                })]
                        }
                    })
                })
            }, c.prototype.listingsUpdateListing = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.listingsUpdateListingRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        aE = (function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            d(c, a), c.prototype.officialAgreementsCancelOfficialAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling officialAgreementsCancelOfficialAgreement.");
                                if (null === a.officialAgreementId || void 0 === a.officialAgreementId) throw new b.w("officialAgreementId", "Required parameter requestParameters.officialAgreementId was null or undefined when calling officialAgreementsCancelOfficialAgreement.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/official_agreements/{officialAgreementId}/cancel".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("officialAgreementId", "}"), encodeURIComponent(String(a.officialAgreementId))),
                                    schemaPath: "/v1/account/{accountId}/official_agreements/{officialAgreementId}/cancel",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return ai(a)
                                })]
                        }
                    })
                })
            }, c.prototype.officialAgreementsCancelOfficialAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.officialAgreementsCancelOfficialAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.officialAgreementsCreateOfficialAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling officialAgreementsCreateOfficialAgreement.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/official_agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/official_agreements",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            ipFamilyId: a.ipFamilyId,
                                            scope: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    scopeId: a.scopeId,
                                                    scopeType: a.scopeType
                                                }
                                            }(a.scope)
                                        }
                                    }(a.officialAgreementsCreateOfficialAgreementRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        id: a.id,
                                        accountId: a.accountId,
                                        targetAccountId: a.targetAccountId,
                                        ipFamilyId: a.ipFamilyId,
                                        scope: U(a.scope),
                                        status: (0, b.u)(a, "status") ? a.status : void 0,
                                        createdAt: (0, b.u)(a, "createdAt") ? new Date(a.createdAt) : void 0,
                                        updatedAt: (0, b.u)(a, "updatedAt") ? new Date(a.updatedAt) : void 0,
                                        result: (0, b.u)(a, "result") ? a.result : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.officialAgreementsCreateOfficialAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.officialAgreementsCreateOfficialAgreementRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.officialAgreementsListOfficialAgreementsByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling officialAgreementsListOfficialAgreementsByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.status && (d.status = a.status), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/official_agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/official_agreements",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return aj(a)
                                })]
                        }
                    })
                })
            }, c.prototype.officialAgreementsListOfficialAgreementsByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.officialAgreementsListOfficialAgreementsByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.officialAgreementsListOfficialAgreementsByTargetAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling officialAgreementsListOfficialAgreementsByTargetAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.status && (d.status = a.status), e = {}, [4, this.request({
                                    path: "/v1/official_agreements/{accountId}/creator_agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/official_agreements/{accountId}/creator_agreements",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return aj(a)
                                })]
                        }
                    })
                })
            }, c.prototype.officialAgreementsListOfficialAgreementsByTargetAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.officialAgreementsListOfficialAgreementsByTargetAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.officialAgreementsRespondToOfficialAgreementRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling officialAgreementsRespondToOfficialAgreement.");
                                if (null === a.officialAgreementId || void 0 === a.officialAgreementId) throw new b.w("officialAgreementId", "Required parameter requestParameters.officialAgreementId was null or undefined when calling officialAgreementsRespondToOfficialAgreement.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/official_agreements/{accountId}/creator_agreements/{officialAgreementId}/response".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("officialAgreementId", "}"), encodeURIComponent(String(a.officialAgreementId))),
                                    schemaPath: "/v1/official_agreements/{accountId}/creator_agreements/{officialAgreementId}/response",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            action: a.action,
                                            disputeReason: a.disputeReason
                                        }
                                    }(a.officialAgreementsRespondToOfficialAgreementRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    var c;
                                    return null == a ? a : {
                                        status: (0, b.u)(a, "status") ? a.status : void 0,
                                        reason: (0, b.u)(a, "reason") ? a.reason : void 0,
                                        rejectionMessage: (0, b.u)(a, "rejectionMessage") ? a.rejectionMessage : void 0,
                                        officialAgreement: (0, b.u)(a, "officialAgreement") ? null == (c = a.officialAgreement) ? c : {
                                            id: c.id,
                                            accountId: c.accountId,
                                            targetAccountId: c.targetAccountId,
                                            ipFamilyId: c.ipFamilyId,
                                            scope: U(c.scope),
                                            status: (0, b.u)(c, "status") ? c.status : void 0,
                                            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
                                            updatedAt: (0, b.u)(c, "updatedAt") ? new Date(c.updatedAt) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.officialAgreementsRespondToOfficialAgreement = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.officialAgreementsRespondToOfficialAgreementRaw(a, b)];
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
            return d(c, a), c.prototype.recommendationsGetLicenseRecommendationsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/recommendations/license-recommendations",
                                    schemaPath: "/v1/recommendations/license-recommendations",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorId: a.creatorId,
                                            creatorType: a.creatorType,
                                            universeIds: a.universeIds,
                                            includeFeatured: a.includeFeatured
                                        }
                                    }(a.recommendationsGetLicenseRecommendationsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        requestId: (0, b.u)(a, "requestId") ? a.requestId : void 0,
                                        recommendations: (0, b.u)(a, "recommendations") ? null === a.recommendations ? null : a.recommendations.map($) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.recommendationsGetLicenseRecommendations = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.recommendationsGetLicenseRecommendationsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._)),
        aF = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.requestedScanCandidatesCreateRequestedScanCandidateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling requestedScanCandidatesCreateRequestedScanCandidate.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/requested_scan_candidates".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/requested_scan_candidates",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            accountId: a.accountId,
                                            ipFamilyId: a.ipFamilyId,
                                            candidateId: a.candidateId,
                                            candidateType: a.candidateType,
                                            licenseId: a.licenseId
                                        }
                                    }(a.requestedScanCandidatesCreateRequestedScanCandidateRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return an(a)
                                })]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesCreateRequestedScanCandidate = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.requestedScanCandidatesCreateRequestedScanCandidateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesListRequestedScanCandidatesByAccountRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling requestedScanCandidatesListRequestedScanCandidatesByAccount.");
                                return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/requested_scan_candidates".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/requested_scan_candidates",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        candidates: (0, b.u)(a, "candidates") ? null === a.candidates ? null : a.candidates.map(an) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
                                        numScanRequestsToday: (0, b.u)(a, "numScanRequestsToday") ? a.numScanRequestsToday : void 0,
                                        numScanRequestsLimit: (0, b.u)(a, "numScanRequestsLimit") ? a.numScanRequestsLimit : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesListRequestedScanCandidatesByAccount = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.requestedScanCandidatesListRequestedScanCandidatesByAccountRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesValidateIpFamilyRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling requestedScanCandidatesValidateIpFamily.");
                                if (null === a.ipFamilyId || void 0 === a.ipFamilyId) throw new b.w("ipFamilyId", "Required parameter requestParameters.ipFamilyId was null or undefined when calling requestedScanCandidatesValidateIpFamily.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/account/{accountId}/requested_scan_candidates/{ipFamilyId}/validate".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))).replace("{".concat("ipFamilyId", "}"), encodeURIComponent(String(a.ipFamilyId))),
                                    schemaPath: "/v1/account/{accountId}/requested_scan_candidates/{ipFamilyId}/validate",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        validity: (0, b.u)(a, "validity") ? a.validity : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesValidateIpFamily = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.requestedScanCandidatesValidateIpFamilyRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesValidateRequestedScanRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling requestedScanCandidatesValidateRequestedScan.");
                                return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/account/{accountId}/requested_scan_candidates/validate".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                    schemaPath: "/v1/account/{accountId}/requested_scan_candidates/validate",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            ipFamilyId: a.ipFamilyId,
                                            candidateId: a.candidateId,
                                            candidateType: a.candidateType
                                        }
                                    }(a.requestedScanCandidatesValidateRequestedScanRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        validity: (0, b.u)(a, "validity") ? a.validity : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.requestedScanCandidatesValidateRequestedScan = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.requestedScanCandidatesValidateRequestedScanRaw(a, b)];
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
        d(c, a), c.prototype.settingsGetFlagsRaw = function(a) {
            return e(this, void 0, void 0, function() {
                var c, d, e;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/flags",
                                schemaPath: "/v1/flags",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return e = f.sent(), [2, new b.H(e)]
                    }
                })
            })
        }, c.prototype.settingsGetFlags = function(a) {
            return e(this, void 0, void 0, function() {
                return f(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.settingsGetFlagsRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }
    })(b._),
    function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        d(c, a), c.prototype.toolboxInitiateAgreementTerminationRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling toolboxInitiateAgreementTermination.");
                            return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/agreement/{agreementId}/initiate_termination".replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                schemaPath: "/v1/agreement/{agreementId}/initiate_termination",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        reason: a.reason
                                    }
                                }(a.toolboxInitiateAgreementTerminationRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.toolboxInitiateAgreementTermination = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.toolboxInitiateAgreementTerminationRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, c.prototype.toolboxListAgreementsByAccountToolboxRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.accountId || void 0 === a.accountId) throw new b.w("accountId", "Required parameter requestParameters.accountId was null or undefined when calling toolboxListAgreementsByAccountToolbox.");
                            return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                path: "/v1/toolbox/account/{accountId}/agreements".replace("{".concat("accountId", "}"), encodeURIComponent(String(a.accountId))),
                                schemaPath: "/v1/toolbox/account/{accountId}/agreements",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return ae(a)
                            })]
                    }
                })
            })
        }, c.prototype.toolboxListAgreementsByAccountToolbox = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.toolboxListAgreementsByAccountToolboxRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.toolboxListAgreementsByContentRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.contentType || void 0 === a.contentType) throw new b.w("contentType", "Required parameter requestParameters.contentType was null or undefined when calling toolboxListAgreementsByContent.");
                            if (null === a.contentId || void 0 === a.contentId) throw new b.w("contentId", "Required parameter requestParameters.contentId was null or undefined when calling toolboxListAgreementsByContent.");
                            return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.filter && (d.filter = a.filter), e = {}, [4, this.request({
                                path: "/v1/toolbox/content/{contentType}/{contentId}/agreements".replace("{".concat("contentType", "}"), encodeURIComponent(String(a.contentType))).replace("{".concat("contentId", "}"), encodeURIComponent(String(a.contentId))),
                                schemaPath: "/v1/toolbox/content/{contentType}/{contentId}/agreements",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return ae(a)
                            })]
                    }
                })
            })
        }, c.prototype.toolboxListAgreementsByContent = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.toolboxListAgreementsByContentRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.toolboxListRevenueTargetsByAgreementToolboxRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.agreementId || void 0 === a.agreementId) throw new b.w("agreementId", "Required parameter requestParameters.agreementId was null or undefined when calling toolboxListRevenueTargetsByAgreementToolbox.");
                            return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                path: "/v1/toolbox/agreement/{agreementId}/revenue-targets".replace("{".concat("agreementId", "}"), encodeURIComponent(String(a.agreementId))),
                                schemaPath: "/v1/toolbox/agreement/{agreementId}/revenue-targets",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return aq(a)
                            })]
                    }
                })
            })
        }, c.prototype.toolboxListRevenueTargetsByAgreementToolbox = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.toolboxListRevenueTargetsByAgreementToolboxRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }
    }(b._), a.s(["$", 0, av, "A", 0, {
        IPNotUsed: "IPNotUsed",
        IPRemoved: "IPRemoved",
        FairUse: "FairUse"
    }, "B", 0, {
        Universe: "Universe",
        GamePass: "GamePass",
        DeveloperProduct: "DeveloperProduct",
        Collectible: "Collectible",
        DeveloperSubscription: "DeveloperSubscription"
    }, "C", 0, {
        None: "None",
        Minimal: "Minimal",
        Mild: "Mild",
        Moderate: "Moderate",
        Restricted: "Restricted"
    }, "D", 0, {
        ApproveApplication: "ApproveApplication",
        RejectApplication: "RejectApplication",
        AcceptOffer: "AcceptOffer",
        DisputeOffer: "DisputeOffer",
        AcceptDispute: "AcceptDispute",
        RejectDispute: "RejectDispute",
        ArchiveUnsuccessfulOffer: "ArchiveUnsuccessfulOffer",
        Terminate: "Terminate",
        InitiateChangeRequest: "InitiateChangeRequest",
        CompleteChangeRequest: "CompleteChangeRequest",
        Apply: "Apply",
        Offer: "Offer",
        EnableMonetization: "EnableMonetization",
        InitiateTermination: "InitiateTermination",
        AcknowledgeCompletedChangeRequest: "AcknowledgeCompletedChangeRequest",
        ExpireChangeRequest: "ExpireChangeRequest",
        ArchiveApplication: "ArchiveApplication",
        ActivateAcceptedAgreement: "ActivateAcceptedAgreement",
        CreatorAttestIpRemoval: "CreatorAttestIpRemoval",
        Expire: "Expire",
        CancelAcceptedAgreement: "CancelAcceptedAgreement",
        CancelApplication: "CancelApplication",
        ScannerResultFound: "ScannerResultFound",
        ActivateInquiredAgreement: "ActivateInquiredAgreement",
        ExpireAttestation: "ExpireAttestation",
        ScannerResultNotFound: "ScannerResultNotFound",
        EarlyActivateAcceptedAgreement: "EarlyActivateAcceptedAgreement",
        IphInitiateConditionalChangeRequest: "IphInitiateConditionalChangeRequest",
        CreatorCompleteConditionalChangeRequest: "CreatorCompleteConditionalChangeRequest",
        IphApproveConditionalChangeRequest: "IphApproveConditionalChangeRequest",
        IphRejectConditionalChangeRequest: "IphRejectConditionalChangeRequest",
        ExpireConditionalChangeRequest: "ExpireConditionalChangeRequest",
        PitchImagePendingModeration: "PitchImagePendingModeration",
        PitchImageApproved: "PitchImageApproved",
        PitchImageRejected: "PitchImageRejected",
        PitchImageRevised: "PitchImageRevised",
        RegisterRevenueTarget: "RegisterRevenueTarget",
        ContentSubmittedForApproval: "ContentSubmittedForApproval",
        ContentApproved: "ContentApproved",
        ContentRejected: "ContentRejected",
        ContentApprovalCancelled: "ContentApprovalCancelled"
    }, "E", 0, {
        Invalid: "Invalid",
        Body: "Body",
        Clothing: "Clothing",
        Accessories: "Accessories",
        Animation: "Animation",
        Makeup: "Makeup",
        Backgrounds: "Backgrounds",
        FullBodies: "FullBodies",
        Hair: "Hair",
        Heads: "Heads",
        Shirts: "Shirts",
        TShirts: "TShirts",
        Sweaters: "Sweaters",
        Jackets: "Jackets",
        Pants: "Pants",
        DressesAndSkirts: "DressesAndSkirts",
        Bodysuits: "Bodysuits",
        Shorts: "Shorts",
        Shoes: "Shoes",
        ClassicShirts: "ClassicShirts",
        ClassicTShirts: "ClassicTShirts",
        ClassicPants: "ClassicPants",
        HeadAccessories: "HeadAccessories",
        FaceAccessories: "FaceAccessories",
        NeckAccessories: "NeckAccessories",
        ShoulderAccessories: "ShoulderAccessories",
        FrontAccessories: "FrontAccessories",
        BackAccessories: "BackAccessories",
        WaistAccessories: "WaistAccessories",
        Gear: "Gear",
        AnimationBundles: "AnimationBundles",
        Emotes: "Emotes",
        Torso: "Torso",
        Arms: "Arms",
        Legs: "Legs",
        RightArm: "RightArm",
        LeftArm: "LeftArm",
        LeftLeg: "LeftLeg",
        RightLeg: "RightLeg",
        Head: "Head",
        DynamicHead: "DynamicHead",
        HairAccessory: "HairAccessory",
        TShirtAccessory: "TShirtAccessory",
        ShirtAccessory: "ShirtAccessory",
        PantsAccessory: "PantsAccessory",
        JacketAccessory: "JacketAccessory",
        SweaterAccessory: "SweaterAccessory",
        ShortsAccessory: "ShortsAccessory",
        LeftShoeAccessory: "LeftShoeAccessory",
        RightShoeAccessory: "RightShoeAccessory",
        DressSkirtAccessory: "DressSkirtAccessory",
        TShirt: "TShirt",
        Shirt: "Shirt",
        ClassicPantsAsset: "ClassicPantsAsset",
        Hat: "Hat",
        Face: "Face",
        FaceAccessory: "FaceAccessory",
        EyebrowAccessory: "EyebrowAccessory",
        EyelashAccessory: "EyelashAccessory",
        NeckAccessory: "NeckAccessory",
        ShoulderAccessory: "ShoulderAccessory",
        FrontAccessory: "FrontAccessory",
        BackAccessory: "BackAccessory",
        WaistAccessory: "WaistAccessory",
        GenericAnimation: "GenericAnimation",
        ClimbAnimation: "ClimbAnimation",
        DeathAnimation: "DeathAnimation",
        FallAnimation: "FallAnimation",
        IdleAnimation: "IdleAnimation",
        JumpAnimation: "JumpAnimation",
        RunAnimation: "RunAnimation",
        SwimAnimation: "SwimAnimation",
        WalkAnimation: "WalkAnimation",
        PoseAnimation: "PoseAnimation",
        EmoteAnimation: "EmoteAnimation",
        MoodAnimation: "MoodAnimation",
        FaceMakeup: "FaceMakeup",
        LipMakeup: "LipMakeup",
        EyeMakeup: "EyeMakeup",
        AvatarBackground: "AvatarBackground",
        BodyPartsBundle: "BodyPartsBundle",
        DynamicHeadBundle: "DynamicHeadBundle",
        ShoesBundle: "ShoesBundle",
        AvatarAnimationsBundle: "AvatarAnimationsBundle"
    }, "F", 0, {
        None: "None",
        Disabled: "Disabled"
    }, "G", 0, {
        Asc: "Asc",
        Desc: "Desc"
    }, "H", 0, {
        None: "None",
        NoLongerPlanningToUseIp: "NoLongerPlanningToUseIp",
        NotReadyForProposedDates: "NotReadyForProposedDates"
    }, "I", 0, {
        ShopOnly: "ShopOnly",
        MyExperiencesOnly: "MyExperiencesOnly",
        ShopAndMyExperiences: "ShopAndMyExperiences",
        ExperiencesById: "ExperiencesById",
        ShopAndAllExperiences: "ShopAndAllExperiences",
        ExperiencesDevApiOnly: "ExperiencesDevApiOnly",
        ShopAndExperiencesById: "ShopAndExperiencesById"
    }, "J", 0, {
        Pending: "Pending",
        Approved: "Approved",
        Rejected: "Rejected",
        Archived: "Archived",
        Invalid: "Invalid",
        Published: "Published"
    }, "K", 0, {
        Invalid: "Invalid",
        Asset: "Asset",
        Bundle: "Bundle",
        Collectible: "Collectible"
    }, "L", 0, {
        None: "None",
        CreatorActionRequired: "CreatorActionRequired",
        IphActionRequired: "IphActionRequired"
    }, "M", 0, {
        Ready: "Ready",
        Unavailable: "Unavailable"
    }, "N", 0, {
        Pending: "Pending",
        Approved: "Approved",
        Rejected: "Rejected"
    }, "O", 0, {
        Perpetual: "Perpetual",
        TimeLimited: "TimeLimited"
    }, "P", 0, {
        Universe: "Universe",
        Collectible: "Collectible"
    }, "Q", 0, {
        Private: "Private",
        Public: "Public",
        Unlisted: "Unlisted"
    }, "R", 0, {
        Accepted: "Accepted",
        Rejected: "Rejected"
    }, "S", 0, {
        None: "None",
        NegotiationIntent: "NegotiationIntent",
        FinancialRequest: "FinancialRequest",
        InappropriateLanguage: "InappropriateLanguage",
        HarassingLegalThreat: "HarassingLegalThreat",
        HarmfulContent: "HarmfulContent",
        ExternalContactRequest: "ExternalContactRequest",
        LowQualityInput: "LowQualityInput",
        GeneralViolation: "GeneralViolation",
        NotLicenseCompliance: "NotLicenseCompliance",
        RequiresCoreGameplayChange: "RequiresCoreGameplayChange",
        BugOrTechnicalIssue: "BugOrTechnicalIssue"
    }, "T", 0, aw, "U", 0, {
        Universe: "Universe",
        Collectible: "Collectible"
    }, "V", 0, {
        Offer: "Offer",
        Conditional: "Conditional"
    }, "W", 0, function(a) {
        var c;
        return null == (c = a) ? c : {
            failureReason: (0, b.u)(c, "failureReason") ? c.failureReason : void 0,
            errorMessage: (0, b.u)(c, "errorMessage") ? c.errorMessage : void 0,
            errorCategory: (0, b.u)(c, "errorCategory") ? c.errorCategory : void 0,
            rejectedContent: (0, b.u)(c, "rejectedContent") ? null === c.rejectedContent ? null : c.rejectedContent.map(J) : void 0
        }
    }, "X", 0, {
        User: "User",
        Group: "Group"
    }, "Y", 0, {
        Pending: "Pending",
        Active: "Active",
        Disputed: "Disputed",
        Archived: "Archived",
        Unsuccessful: "Unsuccessful",
        Inquired: "Inquired",
        Terminated: "Terminated",
        None: "None",
        Invalid: "Invalid",
        Accepted: "Accepted",
        Expired: "Expired",
        Cancelled: "Cancelled",
        ConditionalOffer: "ConditionalOffer",
        Draft: "Draft"
    }, "Z", 0, az, "_", 0, aE, "a", 0, {
        Invalid: "Invalid",
        Allowed: "Allowed",
        Disallowed: "Disallowed",
        NotApplicable: "NotApplicable"
    }, "b", 0, {
        NoOfferSent: "NoOfferSent",
        HasAgreement: "HasAgreement"
    }, "c", 0, {
        FullExperience: "FullExperience",
        CollaborationInExperienceSale: "CollaborationInExperienceSale",
        MarketplaceSale: "MarketplaceSale",
        InternalLicense: "InternalLicense"
    }, "e", 0, {
        Invalid: "Invalid",
        Pending: "Pending",
        Approved: "Approved",
        Rejected: "Rejected",
        Cancelled: "Cancelled"
    }, "f", 0, {
        Invalid: "Invalid",
        Small: "Small",
        Medium: "Medium",
        Large: "Large",
        VeryLarge: "VeryLarge",
        NotApplicable: "NotApplicable",
        BelowMinimum: "BelowMinimum"
    }, "g", 0, {
        DiscoveredAt: "DiscoveredAt",
        Dau7DayBucket: "Dau7DayBucket",
        CreatorLifetimeVisitBucket: "CreatorLifetimeVisitBucket",
        ContentMaturity: "ContentMaturity",
        Price: "Price",
        FavoriteCount: "FavoriteCount",
        SaleCount: "SaleCount"
    }, "h", 0, ax, "i", 0, au, "j", 0, {
        None: "None",
        Small: "Small",
        Large: "Large"
    }, "k", 0, {
        None: "None",
        Pending: "Pending",
        Attested: "Attested",
        NotAttested: "NotAttested"
    }, "l", 0, {
        Universe: "Universe",
        User: "User",
        Group: "Group"
    }, "m", 0, aA, "n", 0, {
        Approved: "Approved",
        Pending: "Pending",
        Rejected: "Rejected",
        Archived: "Archived"
    }, "o", 0, {
        Private: "Private",
        Public: "Public"
    }, "p", 0, aC, "q", 0, {
        Limited: "Limited",
        NonLimited: "NonLimited"
    }, "r", 0, {
        ShopAndAllExperiences: "ShopAndAllExperiences",
        ExperiencesDevApiOnly: "ExperiencesDevApiOnly",
        ShopOnly: "ShopOnly",
        ShopAndExperiencesById: "ShopAndExperiencesById"
    }, "s", 0, ay, "t", 0, {
        Licensed: "Licensed",
        Official: "Official"
    }, "u", 0, aB, "v", 0, {
        Yes: "Yes",
        No: "No",
        NotApplicable: "NotApplicable"
    }, "w", 0, function(a) {
        return a
    }, "x", 0, {
        Small: "Small",
        Medium: "Medium",
        Large: "Large"
    }, "y", 0, aD, "z", 0, aF])
}]);

//# debugId=3c62a9a0-a8dd-aa74-27e3-3e1e9c7971b3
//# sourceMappingURL=0sfqvh-_zhej3.js.map