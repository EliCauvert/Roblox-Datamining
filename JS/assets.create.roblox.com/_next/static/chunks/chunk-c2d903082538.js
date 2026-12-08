;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "2d86c59c-f8d0-47ef-e33d-83f33fd34962")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 605050, 396875, a => {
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
        return a
    }

    function h(a) {
        return a
    }

    function i(a) {
        if (void 0 !== a) return null === a ? null : {
            attributes: a.attributes,
            from_name_ls: a.fromNameLs,
            label_id: a.labelId,
            omit_alignment: a.omitAlignment,
            raw_ls: a.rawLs,
            target_id: a.targetId,
            target_type: a.targetType,
            type_ls: a.typeLs,
            values: a.values
        }
    }

    function j(a) {
        var c;
        return null == (c = a) ? c : {
            key: c.key,
            metadata: (0, b.u)(c, "metadata") ? c.metadata : void 0
        }
    }

    function k(a) {
        return a
    }

    function l(a) {
        var c;
        return null == (c = a) ? c : {
            selectStatus: c.selectStatus,
            reasons: c.reasons.map(k),
            indicator: (0, b.u)(c, "indicator") ? c.indicator : void 0,
            engagedPlayersCount: (0, b.u)(c, "engagedPlayersCount") ? c.engagedPlayersCount : void 0,
            engagedPlayersUpdatedAt: (0, b.u)(c, "engagedPlayersUpdatedAt") ? null === c.engagedPlayersUpdatedAt ? null : new Date(c.engagedPlayersUpdatedAt) : void 0,
            thresholdTrigger: c.thresholdTrigger,
            thresholdReset: c.thresholdReset,
            gracePeriodDays: c.gracePeriodDays,
            publishedToGatedAudience: c.publishedToGatedAudience,
            reasonsMetadata: c.reasonsMetadata,
            underReview: (0, b.u)(c, "underReview") ? c.underReview : void 0,
            ownerEveryoneTierWithoutSubscription: c.ownerEveryoneTierWithoutSubscription,
            activeAllowlists: (0, b.u)(c, "activeAllowlists") ? null === c.activeAllowlists ? null : c.activeAllowlists.map(g) : void 0
        }
    }

    function m(a) {
        return a
    }

    function n(a) {
        return a
    }

    function o(a) {
        var c;
        return null == (c = a) ? c : {
            key: c.key,
            metadata: (0, b.u)(c, "metadata") ? c.metadata : void 0
        }
    }

    function p(a) {
        return a
    }

    function q(a) {
        var b;
        return null == (b = a) ? b : {
            tier: p(b.tier),
            isRequired: b.isRequired
        }
    }

    function r(a) {
        var b;
        return null == (b = a) ? b : {
            id: m(b.id),
            isCompleted: b.isCompleted,
            isEnabled: b.isEnabled,
            tierRequirements: b.tierRequirements.map(q)
        }
    }

    function s(a) {
        var b;
        return null == (b = a) ? b : {
            id: b.id,
            universeId: b.universeId,
            allowlistType: g(b.allowlistType),
            status: b.status,
            createdTime: new Date(b.createdTime),
            updatedTime: new Date(b.updatedTime)
        }
    }

    function t(a, b) {
        return null == a ? a : {
            universeId: a.universeId,
            records: a.records.map(s)
        }
    }

    function u(a, c) {
        return null == a ? a : {
            status: a.status,
            amount: (0, b.u)(a, "amount") ? a.amount : void 0,
            paidAt: (0, b.u)(a, "paidAt") ? null === a.paidAt ? null : new Date(a.paidAt) : void 0,
            refundAvailableAt: (0, b.u)(a, "refundAvailableAt") ? null === a.refundAvailableAt ? null : new Date(a.refundAvailableAt) : void 0,
            refundPeriodDays: (0, b.u)(a, "refundPeriodDays") ? a.refundPeriodDays : void 0,
            canView: a.canView,
            canPay: a.canPay,
            forceGroupFunds: a.forceGroupFunds
        }
    }
    var v = function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        return d(c, a), c.prototype.coreContentBatchGetUniversePublishEligibilityRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.coreContentBatchGetUniversePublishEligibilityRequest || void 0 === a.coreContentBatchGetUniversePublishEligibilityRequest) throw new b.w("coreContentBatchGetUniversePublishEligibilityRequest", "Required parameter requestParameters.coreContentBatchGetUniversePublishEligibilityRequest was null or undefined when calling coreContentBatchGetUniversePublishEligibility.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universe-eligibility/batch",
                                schemaPath: "/v1/universe-eligibility/batch",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeIds: a.universeIds
                                    }
                                }(a.coreContentBatchGetUniversePublishEligibilityRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    universeEligibilities: (0, b.A)(a.universeEligibilities, l)
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentBatchGetUniversePublishEligibility = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentBatchGetUniversePublishEligibilityRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentEnrollAllowlistSelfEnrollmentRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.coreContentEnrollAllowlistSelfEnrollmentRequest || void 0 === a.coreContentEnrollAllowlistSelfEnrollmentRequest) throw new b.w("coreContentEnrollAllowlistSelfEnrollmentRequest", "Required parameter requestParameters.coreContentEnrollAllowlistSelfEnrollmentRequest was null or undefined when calling coreContentEnrollAllowlistSelfEnrollment.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/allowlist-self-enrollment",
                                schemaPath: "/v1/allowlist-self-enrollment",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId
                                    }
                                }(a.coreContentEnrollAllowlistSelfEnrollmentRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, c.prototype.coreContentEnrollAllowlistSelfEnrollment = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentEnrollAllowlistSelfEnrollmentRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetAllowlistSelfEnrollmentEligibilityRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetAllowlistSelfEnrollmentEligibility.");
                            return d = {}, void 0 !== a.universeId && (d.universeId = a.universeId), e = {}, [4, this.request({
                                path: "/v1/allowlist-self-enrollment-eligibility",
                                schemaPath: "/v1/allowlist-self-enrollment-eligibility",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    isEligible: a.isEligible
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetAllowlistSelfEnrollmentEligibility = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetAllowlistSelfEnrollmentEligibilityRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetCreatorEligibilityRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling coreContentGetCreatorEligibility.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/creator-eligibility/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                schemaPath: "/v1/creator-eligibility/{userId}",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    creatorEligibility: a.creatorEligibility.map(m),
                                    creatorTier: p(a.creatorTier),
                                    ageBracket: a.ageBracket,
                                    warnings: a.warnings.map(n),
                                    warningMetadata: a.warningMetadata,
                                    allowlistTier: a.allowlistTier.map(p),
                                    everyoneTierWithoutSubscription: a.everyoneTierWithoutSubscription,
                                    countryCode: a.countryCode
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetCreatorEligibility = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetCreatorEligibilityRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetCreatorPublishPermissionsRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling coreContentGetCreatorPublishPermissions.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v2/user/{userId}/publish-permissions".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                schemaPath: "/v2/user/{userId}/publish-permissions",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    currentTier: p(a.currentTier),
                                    tierOrder: a.tierOrder.map(p),
                                    requirements: a.requirements.map(r),
                                    ageBracket: a.ageBracket,
                                    countryCode: a.countryCode,
                                    hasExemptSubscription: (0, b.u)(a, "hasExemptSubscription") ? a.hasExemptSubscription : void 0,
                                    notices: a.notices.map(o)
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetCreatorPublishPermissions = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetCreatorPublishPermissionsRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetRealtimeSelectStatusForUniverseRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetRealtimeSelectStatusForUniverse.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/universe-eligibility/{universeId}/realtime-select-status".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/universe-eligibility/{universeId}/realtime-select-status",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    selectStatus: a.selectStatus,
                                    reasons: a.reasons.map(k)
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetRealtimeSelectStatusForUniverse = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetRealtimeSelectStatusForUniverseRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseAgeEstimationStatusRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseAgeEstimationStatus.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v2/universe/{universeId}/age-estimation-status".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v2/universe/{universeId}/age-estimation-status",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    isAgeEstimationVerified: a.isAgeEstimationVerified,
                                    canInvitePlaytesters: a.canInvitePlaytesters
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseAgeEstimationStatus = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseAgeEstimationStatusRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseAudienceReachRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseAudienceReach.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v2/universe/{universeId}/audience-reach".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v2/universe/{universeId}/audience-reach",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                var c, d, e;
                                return null == a ? a : {
                                    universeAudienceReach: a.universeAudienceReach,
                                    creatorReach: null == (c = a.creatorReach) ? c : {
                                        creatorTier: p(c.creatorTier),
                                        isGroupOwned: c.isGroupOwned,
                                        isCreator: c.isCreator,
                                        canManage: c.canManage
                                    },
                                    contentMaturity: null == (d = a.contentMaturity) ? d : {
                                        displayName: (0, b.u)(d, "displayName") ? d.displayName : void 0,
                                        minimumAge: d.minimumAge,
                                        descriptors: d.descriptors,
                                        contentMaturity: d.contentMaturity,
                                        isUnrated: d.isUnrated
                                    },
                                    refundablePublishingFee: u(a.refundablePublishingFee),
                                    expeditedPublishingFee: u(a.expeditedPublishingFee),
                                    highlyEngagedPlayers: null == (e = a.highlyEngagedPlayers) ? e : {
                                        status: e.status,
                                        engagedPlayersCount: e.engagedPlayersCount,
                                        updatedAt: (0, b.u)(e, "updatedAt") ? null === e.updatedAt ? null : new Date(e.updatedAt) : void 0,
                                        thresholdTrigger: e.thresholdTrigger,
                                        thresholdReset: e.thresholdReset,
                                        graceDeadline: (0, b.u)(e, "graceDeadline") ? null === e.graceDeadline ? null : new Date(e.graceDeadline) : void 0,
                                        thresholdBarColor: e.thresholdBarColor
                                    },
                                    notices: a.notices.map(j)
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseAudienceReach = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseAudienceReachRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseChipStatusRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseChipStatus.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v2/universe/{universeId}/chip-status".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v2/universe/{universeId}/chip-status",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    chipStatus: a.chipStatus,
                                    iconName: a.iconName,
                                    translatedStatus: a.translatedStatus,
                                    variant: a.variant
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseChipStatus = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseChipStatusRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseCreatorEligibilityRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseCreatorEligibility.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/universe-eligibility/{universeId}/creator-eligibility".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/universe-eligibility/{universeId}/creator-eligibility",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    creatorTier: p(a.creatorTier)
                                }
                            })]
                    }
                })
            })
        }, c.prototype.coreContentGetUniverseCreatorEligibility = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseCreatorEligibilityRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.coreContentNotifyUniversePublicPublishRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.coreContentNotifyUniversePublicPublishRequest || void 0 === a.coreContentNotifyUniversePublicPublishRequest) throw new b.w("coreContentNotifyUniversePublicPublishRequest", "Required parameter requestParameters.coreContentNotifyUniversePublicPublishRequest was null or undefined when calling coreContentNotifyUniversePublicPublish.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universe-eligibility/notify-public-publish",
                                schemaPath: "/v1/universe-eligibility/notify-public-publish",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId
                                    }
                                }(a.coreContentNotifyUniversePublicPublishRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.coreContentNotifyUniversePublicPublish = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.coreContentNotifyUniversePublicPublishRaw(a, b)];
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
        d(c, a), c.prototype.internalCoreContentEnqueueSafetyCheckRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.internalCoreContentEnqueueSafetyCheckRequest || void 0 === a.internalCoreContentEnqueueSafetyCheckRequest) throw new b.w("internalCoreContentEnqueueSafetyCheckRequest", "Required parameter requestParameters.internalCoreContentEnqueueSafetyCheckRequest was null or undefined when calling internalCoreContentEnqueueSafetyCheck.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/safety-check/enqueue",
                                schemaPath: "/v1/internal/safety-check/enqueue",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId,
                                        sfcType: a.sfcType,
                                        idempotencyToken: a.idempotencyToken
                                    }
                                }(a.internalCoreContentEnqueueSafetyCheckRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.internalCoreContentEnqueueSafetyCheck = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentEnqueueSafetyCheckRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, c.prototype.internalCoreContentGetUniverseAllowlistRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling internalCoreContentGetUniverseAllowlist.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/internal/universe-allowlist/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/internal/universe-allowlist/{universeId}",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, c.prototype.internalCoreContentGetUniverseAllowlist = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentGetUniverseAllowlistRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalCoreContentHandleUniverseAllowlistDecisionWebhookRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/internal/moderation/universe-allowlist/decision",
                                schemaPath: "/v1/internal/moderation/universe-allowlist/decision",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        annotations: void 0 === a.annotations ? void 0 : null === a.annotations ? null : a.annotations.map(i),
                                        appeal: a.appeal,
                                        associated_entity: a.associatedEntity,
                                        category: a.category,
                                        content: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                content_type: a.contentType,
                                                custom: a.custom,
                                                id: a.id,
                                                locale: a.locale,
                                                media_type: a.mediaType,
                                                type: a.type,
                                                update_time: void 0 === a.updateTime ? void 0 : null === a.updateTime ? null : a.updateTime.toISOString(),
                                                user_id: a.userId
                                            }
                                        }(a.content),
                                        correlation_id: a.correlationId,
                                        custom: a.custom,
                                        decider_id: a.deciderId,
                                        decider_type: a.deciderType,
                                        decision_event_id: a.decisionEventId,
                                        decision_id: a.decisionId,
                                        idempotency_key: a.idempotencyKey,
                                        labels: a.labels,
                                        media: a.media,
                                        raw_ls: a.rawLs,
                                        reasons: a.reasons,
                                        report: a.report,
                                        run_id: a.runId,
                                        team: a.team,
                                        ticket_id: a.ticketId,
                                        ticket_priority: a.ticketPriority,
                                        universe: a.universe,
                                        user: a.user
                                    }
                                }(a.internalCoreContentHandleUniverseAllowlistDecisionWebhookRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, c.prototype.internalCoreContentHandleUniverseAllowlistDecisionWebhook = function() {
            return e(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentHandleUniverseAllowlistDecisionWebhookRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalCoreContentInvestigateUniverseRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, h;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling internalCoreContentInvestigateUniverse.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/internal/investigation/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/internal/investigation/{universeId}",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return h = f.sent(), [2, new b.H(h, function(a) {
                                var c, d, e, f, h;
                                return null == a ? a : {
                                    universeEligibility: null == (c = a.universeEligibility) ? c : {
                                        selectStatus: c.selectStatus,
                                        reasons: c.reasons.map(k),
                                        indicator: (0, b.u)(c, "indicator") ? c.indicator : void 0,
                                        engagedPlayersCount: (0, b.u)(c, "engagedPlayersCount") ? c.engagedPlayersCount : void 0,
                                        engagedPlayersUpdatedAt: (0, b.u)(c, "engagedPlayersUpdatedAt") ? null === c.engagedPlayersUpdatedAt ? null : new Date(c.engagedPlayersUpdatedAt) : void 0,
                                        thresholdTrigger: c.thresholdTrigger,
                                        thresholdReset: c.thresholdReset,
                                        gracePeriodDays: c.gracePeriodDays,
                                        publishedToGatedAudience: c.publishedToGatedAudience,
                                        reasonsMetadata: c.reasonsMetadata,
                                        underReview: (0, b.u)(c, "underReview") ? c.underReview : void 0,
                                        ownerEveryoneTierWithoutSubscription: c.ownerEveryoneTierWithoutSubscription,
                                        activeAllowlists: (0, b.u)(c, "activeAllowlists") ? null === c.activeAllowlists ? null : c.activeAllowlists.map(g) : void 0
                                    },
                                    creatorPublishPermissions: null == (d = a.creatorPublishPermissions) ? d : {
                                        currentTier: p(d.currentTier),
                                        tierOrder: d.tierOrder.map(p),
                                        requirements: d.requirements.map(r),
                                        ageBracket: d.ageBracket,
                                        countryCode: d.countryCode,
                                        hasExemptSubscription: (0, b.u)(d, "hasExemptSubscription") ? d.hasExemptSubscription : void 0,
                                        notices: d.notices.map(o)
                                    },
                                    effectiveCreatorTier: p(a.effectiveCreatorTier),
                                    contentCatalog: null == (e = a.contentCatalog) ? e : {
                                        hasQppEligibility: (0, b.u)(e, "hasQppEligibility") ? e.hasQppEligibility : void 0,
                                        creatorPublishEligibility: (0, b.u)(e, "creatorPublishEligibility") ? e.creatorPublishEligibility : void 0
                                    },
                                    publishFee: null == (f = a.publishFee) ? f : {
                                        hasDeposit: f.hasDeposit,
                                        createdTime: (0, b.u)(f, "createdTime") ? null === f.createdTime ? null : new Date(f.createdTime) : void 0
                                    },
                                    expeditedFee: null == (h = a.expeditedFee) ? h : {
                                        hasDeposit: h.hasDeposit,
                                        createdTime: (0, b.u)(h, "createdTime") ? null === h.createdTime ? null : new Date(h.createdTime) : void 0
                                    },
                                    temporaryExpeditedFeeBypassStatus: (0, b.u)(a, "temporaryExpeditedFeeBypassStatus") ? a.temporaryExpeditedFeeBypassStatus : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.internalCoreContentInvestigateUniverse = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentInvestigateUniverseRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalCoreContentListAllowlistsRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.internalCoreContentListAllowlistsRequest || void 0 === a.internalCoreContentListAllowlistsRequest) throw new b.w("internalCoreContentListAllowlistsRequest", "Required parameter requestParameters.internalCoreContentListAllowlistsRequest was null or undefined when calling internalCoreContentListAllowlists.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-allowlist/list",
                                schemaPath: "/v1/internal/universe-allowlist/list",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        allowlistType: a.allowlistType,
                                        status: a.status,
                                        exclusiveStartTimeUtcMs: a.exclusiveStartTimeUtcMs,
                                        inclusiveEndTimeUtcMs: a.inclusiveEndTimeUtcMs,
                                        limit: a.limit,
                                        cursor: a.cursor
                                    }
                                }(a.internalCoreContentListAllowlistsRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    records: a.records.map(s),
                                    nextCursor: (0, b.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                    hasMore: a.hasMore
                                }
                            })]
                    }
                })
            })
        }, c.prototype.internalCoreContentListAllowlists = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentListAllowlistsRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalCoreContentPromoteUniverseCreatorPublishEligibilityRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest || void 0 === a.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest) throw new b.w("internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest", "Required parameter requestParameters.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest was null or undefined when calling internalCoreContentPromoteUniverseCreatorPublishEligibility.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-eligibility/promote-creator-publish-eligibility",
                                schemaPath: "/v1/internal/universe-eligibility/promote-creator-publish-eligibility",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId
                                    }
                                }(a.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.internalCoreContentPromoteUniverseCreatorPublishEligibility = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentPromoteUniverseCreatorPublishEligibilityRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, c.prototype.internalCoreContentRevokeUniverseAllowlistRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling internalCoreContentRevokeUniverseAllowlist.");
                            if (null === a.internalCoreContentRevokeUniverseAllowlistRequest || void 0 === a.internalCoreContentRevokeUniverseAllowlistRequest) throw new b.w("internalCoreContentRevokeUniverseAllowlistRequest", "Required parameter requestParameters.internalCoreContentRevokeUniverseAllowlistRequest was null or undefined when calling internalCoreContentRevokeUniverseAllowlist.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-allowlist/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/internal/universe-allowlist/{universeId}",
                                method: "PATCH",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        allowlistTypes: a.allowlistTypes.map(h)
                                    }
                                }(a.internalCoreContentRevokeUniverseAllowlistRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, c.prototype.internalCoreContentRevokeUniverseAllowlist = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentRevokeUniverseAllowlistRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalCoreContentUpdateSelectEligibilityRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.internalCoreContentUpdateSelectEligibilityRequest || void 0 === a.internalCoreContentUpdateSelectEligibilityRequest) throw new b.w("internalCoreContentUpdateSelectEligibilityRequest", "Required parameter requestParameters.internalCoreContentUpdateSelectEligibilityRequest was null or undefined when calling internalCoreContentUpdateSelectEligibility.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-eligibility/select",
                                schemaPath: "/v1/internal/universe-eligibility/select",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId,
                                        qppHighWater: a.qppHighWater,
                                        creatorEligibilityTier: a.creatorEligibilityTier,
                                        forceUpsert: a.forceUpsert
                                    }
                                }(a.internalCoreContentUpdateSelectEligibilityRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.internalCoreContentUpdateSelectEligibility = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentUpdateSelectEligibilityRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, c.prototype.internalCoreContentUpsertUniverseAllowlistRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.internalCoreContentUpsertUniverseAllowlistRequest || void 0 === a.internalCoreContentUpsertUniverseAllowlistRequest) throw new b.w("internalCoreContentUpsertUniverseAllowlistRequest", "Required parameter requestParameters.internalCoreContentUpsertUniverseAllowlistRequest was null or undefined when calling internalCoreContentUpsertUniverseAllowlist.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-allowlist",
                                schemaPath: "/v1/internal/universe-allowlist",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId,
                                        allowlistTypes: a.allowlistTypes.map(h)
                                    }
                                }(a.internalCoreContentUpsertUniverseAllowlistRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return t(a)
                            })]
                    }
                })
            })
        }, c.prototype.internalCoreContentUpsertUniverseAllowlist = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalCoreContentUpsertUniverseAllowlistRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }
    })(b._), a.s(["$", 0, v, "A", 0, {
        Eligible: "Eligible",
        NotEligible: "NotEligible",
        NotApplicable: "NotApplicable"
    }, "D", 0, {
        Unknown: "Unknown",
        Under13: "Under13",
        Between13And18: "Between13And18",
        Over18: "Over18"
    }, "F", 0, {
        Playtest: "Playtest",
        AllAges: "AllAges",
        Ages5Plus: "Ages5Plus",
        Ages9Plus: "Ages9Plus",
        Ages13Plus: "Ages13Plus",
        Ages16Plus: "Ages16Plus",
        Ages17Plus: "Ages17Plus",
        Ages18Plus: "Ages18Plus",
        NeedsAttention: "NeedsAttention",
        Unplayable: "Unplayable"
    }, "P", 0, {
        NotAvailable: "NotAvailable",
        NotSubmitted: "NotSubmitted",
        Paid: "Paid",
        Exempt: "Exempt",
        Refunded: "Refunded"
    }, "T", 0, {
        Blocked: "Blocked",
        Private: "Private",
        Trusted: "Trusted",
        Everyone: "Everyone"
    }, "V", 0, {
        ParentLinkExpiration: "parentLinkExpiration",
        PlusEligibility: "plusEligibility",
        CurrentTierAllowlisted: "currentTierAllowlisted",
        PlusGrantGracePeriod: "plusGrantGracePeriod",
        PlusGrantEndingSoon: "plusGrantEndingSoon",
        PlusGrantExpired: "plusGrantExpired"
    }, "_", 0, {
        AgeEstimationVerified: "AgeEstimationVerified",
        IdVerified: "IdVerified",
        HasRobloxPremium: "HasRobloxPremium",
        Has2SvEnabled: "Has2SVEnabled",
        ModerationStatusOk: "ModerationStatusOk",
        HasActiveSubscription: "HasActiveSubscription",
        PhoneVerified: "PhoneVerified"
    }, "o", 0, {
        Eligible: "Eligible",
        NotEligible: "NotEligible",
        NotApplicable: "NotApplicable",
        Exempt: "Exempt"
    }, "p", 0, {
        Threshold: "Threshold",
        CreatorEligibility: "CreatorEligibility",
        Audience: "Audience"
    }, "q", 0, {
        UnderReview: "underReview",
        ExpeditedPending: "expeditedPending",
        ExpeditedCompleted: "expeditedCompleted",
        Restricted: "restricted",
        DiscoveryBlocked: "discoveryBlocked",
        Unrated: "unrated",
        PublishingTierAtRisk: "publishingTierAtRisk",
        ExpandReach: "expandReach",
        ThresholdAtRisk: "thresholdAtRisk",
        ExpeditedUpsell: "expeditedUpsell",
        AllowlistSelfEnrollment: "allowlistSelfEnrollment",
        PublishingFeeUpsell: "publishingFeeUpsell"
    }, "r", 0, {
        AllAges: "AllAges",
        Ages5Plus: "Ages5Plus",
        Ages9Plus: "Ages9Plus",
        Ages13Plus: "Ages13Plus",
        Ages16Plus: "Ages16Plus",
        Ages16PlusAndTrustedFriends: "Ages16PlusAndTrustedFriends",
        Ages17Plus: "Ages17Plus",
        Ages18Plus: "Ages18Plus",
        PersonalUse: "PersonalUse",
        Private: "Private"
    }], 396875);
    let w = new v((0, a.i(272593).f)("core-content", "bedev2"));
    a.s(["f", 0, w], 605050)
}]);

//# debugId=2d86c59c-f8d0-47ef-e33d-83f33fd34962
//# sourceMappingURL=3d-w_53h_i4hm.js.map