;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "7beef93c-0311-feea-4983-7958d78b8309")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 605050, 396875, e => {
    "use strict";
    var t = e.i(415858),
        n = function(e, t) {
            return (n = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
            })(e, t)
        };

    function i(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

        function i() {
            this.constructor = e
        }
        n(e, t), e.prototype = null === t ? Object.create(t) : (i.prototype = t.prototype, new i)
    }

    function r(e, t, n, i) {
        return new(n || (n = Promise))(function(r, o) {
            function s(e) {
                try {
                    u(i.next(e))
                } catch (e) {
                    o(e)
                }
            }

            function l(e) {
                try {
                    u(i.throw(e))
                } catch (e) {
                    o(e)
                }
            }

            function u(e) {
                var t;
                e.done ? r(e.value) : ((t = e.value) instanceof n ? t : new n(function(e) {
                    e(t)
                })).then(s, l)
            }
            u((i = i.apply(e, t || [])).next())
        })
    }

    function o(e, t) {
        var n, i, r, o = {
                label: 0,
                sent: function() {
                    if (1 & r[0]) throw r[1];
                    return r[1]
                },
                trys: [],
                ops: []
            },
            s = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return s.next = l(0), s.throw = l(1), s.return = l(2), "function" == typeof Symbol && (s[Symbol.iterator] = function() {
            return this
        }), s;

        function l(l) {
            return function(u) {
                var a = [l, u];
                if (n) throw TypeError("Generator is already executing.");
                for (; s && (s = 0, a[0] && (o = 0)), o;) try {
                    if (n = 1, i && (r = 2 & a[0] ? i.return : a[0] ? i.throw || ((r = i.return) && r.call(i), 0) : i.next) && !(r = r.call(i, a[1])).done) return r;
                    switch (i = 0, r && (a = [2 & a[0], r.value]), a[0]) {
                        case 0:
                        case 1:
                            r = a;
                            break;
                        case 4:
                            return o.label++, {
                                value: a[1],
                                done: !1
                            };
                        case 5:
                            o.label++, i = a[1], a = [0];
                            continue;
                        case 7:
                            a = o.ops.pop(), o.trys.pop();
                            continue;
                        default:
                            if (!(r = (r = o.trys).length > 0 && r[r.length - 1]) && (6 === a[0] || 2 === a[0])) {
                                o = 0;
                                continue
                            }
                            if (3 === a[0] && (!r || a[1] > r[0] && a[1] < r[3])) {
                                o.label = a[1];
                                break
                            }
                            if (6 === a[0] && o.label < r[1]) {
                                o.label = r[1], r = a;
                                break
                            }
                            if (r && o.label < r[2]) {
                                o.label = r[2], o.ops.push(a);
                                break
                            }
                            r[2] && o.ops.pop(), o.trys.pop();
                            continue
                    }
                    a = t.call(e, o)
                } catch (e) {
                    a = [6, e], i = 0
                } finally {
                    n = r = 0
                }
                if (5 & a[0]) throw a[1];
                return {
                    value: a[0] ? a[1] : void 0,
                    done: !0
                }
            }
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function s(e) {
        return e
    }

    function l(e) {
        return e
    }

    function u(e) {
        if (void 0 !== e) return null === e ? null : {
            attributes: e.attributes,
            from_name_ls: e.fromNameLs,
            label_id: e.labelId,
            omit_alignment: e.omitAlignment,
            raw_ls: e.rawLs,
            target_id: e.targetId,
            target_type: e.targetType,
            type_ls: e.typeLs,
            values: e.values
        }
    }

    function a(e) {
        var n;
        return null == (n = e) ? n : {
            key: n.key,
            metadata: (0, t.u)(n, "metadata") ? n.metadata : void 0
        }
    }

    function c(e) {
        return e
    }

    function d(e) {
        var n;
        return null == (n = e) ? n : {
            selectStatus: n.selectStatus,
            reasons: n.reasons.map(c),
            indicator: (0, t.u)(n, "indicator") ? n.indicator : void 0,
            engagedPlayersCount: (0, t.u)(n, "engagedPlayersCount") ? n.engagedPlayersCount : void 0,
            engagedPlayersUpdatedAt: (0, t.u)(n, "engagedPlayersUpdatedAt") ? null === n.engagedPlayersUpdatedAt ? null : new Date(n.engagedPlayersUpdatedAt) : void 0,
            thresholdTrigger: n.thresholdTrigger,
            thresholdReset: n.thresholdReset,
            gracePeriodDays: n.gracePeriodDays,
            publishedToGatedAudience: n.publishedToGatedAudience,
            reasonsMetadata: n.reasonsMetadata,
            underReview: (0, t.u)(n, "underReview") ? n.underReview : void 0,
            ownerEveryoneTierWithoutSubscription: n.ownerEveryoneTierWithoutSubscription,
            activeAllowlists: (0, t.u)(n, "activeAllowlists") ? null === n.activeAllowlists ? null : n.activeAllowlists.map(s) : void 0
        }
    }

    function v(e) {
        return e
    }

    function h(e) {
        return e
    }

    function p(e) {
        var n;
        return null == (n = e) ? n : {
            key: n.key,
            metadata: (0, t.u)(n, "metadata") ? n.metadata : void 0
        }
    }

    function w(e) {
        return e
    }

    function f(e) {
        var t;
        return null == (t = e) ? t : {
            tier: w(t.tier),
            isRequired: t.isRequired
        }
    }

    function y(e) {
        var t;
        return null == (t = e) ? t : {
            id: v(t.id),
            isCompleted: t.isCompleted,
            isEnabled: t.isEnabled,
            tierRequirements: t.tierRequirements.map(f)
        }
    }

    function C(e) {
        var t;
        return null == (t = e) ? t : {
            id: t.id,
            universeId: t.universeId,
            allowlistType: s(t.allowlistType),
            status: t.status,
            createdTime: new Date(t.createdTime),
            updatedTime: new Date(t.updatedTime)
        }
    }

    function b(e, t) {
        return null == e ? e : {
            universeId: e.universeId,
            records: e.records.map(C)
        }
    }

    function g(e, n) {
        return null == e ? e : {
            status: e.status,
            amount: (0, t.u)(e, "amount") ? e.amount : void 0,
            paidAt: (0, t.u)(e, "paidAt") ? null === e.paidAt ? null : new Date(e.paidAt) : void 0,
            refundAvailableAt: (0, t.u)(e, "refundAvailableAt") ? null === e.refundAvailableAt ? null : new Date(e.refundAvailableAt) : void 0,
            refundPeriodDays: (0, t.u)(e, "refundPeriodDays") ? e.refundPeriodDays : void 0,
            canView: e.canView,
            canPay: e.canPay,
            forceGroupFunds: e.forceGroupFunds
        }
    }
    var m = function(e) {
        function n() {
            return null !== e && e.apply(this, arguments) || this
        }
        return i(n, e), n.prototype.coreContentBatchGetUniversePublishEligibilityRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.coreContentBatchGetUniversePublishEligibilityRequest || void 0 === e.coreContentBatchGetUniversePublishEligibilityRequest) throw new t.w("coreContentBatchGetUniversePublishEligibilityRequest", "Required parameter requestParameters.coreContentBatchGetUniversePublishEligibilityRequest was null or undefined when calling coreContentBatchGetUniversePublishEligibility.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universe-eligibility/batch",
                                schemaPath: "/v1/universe-eligibility/batch",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeIds: e.universeIds
                                    }
                                }(e.coreContentBatchGetUniversePublishEligibilityRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    universeEligibilities: (0, t.A)(e.universeEligibilities, d)
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentBatchGetUniversePublishEligibility = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentBatchGetUniversePublishEligibilityRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentEnrollAllowlistSelfEnrollmentRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.coreContentEnrollAllowlistSelfEnrollmentRequest || void 0 === e.coreContentEnrollAllowlistSelfEnrollmentRequest) throw new t.w("coreContentEnrollAllowlistSelfEnrollmentRequest", "Required parameter requestParameters.coreContentEnrollAllowlistSelfEnrollmentRequest was null or undefined when calling coreContentEnrollAllowlistSelfEnrollment.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/allowlist-self-enrollment",
                                schemaPath: "/v1/allowlist-self-enrollment",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeId: e.universeId
                                    }
                                }(e.coreContentEnrollAllowlistSelfEnrollmentRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, n.prototype.coreContentEnrollAllowlistSelfEnrollment = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentEnrollAllowlistSelfEnrollmentRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetAllowlistSelfEnrollmentEligibilityRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetAllowlistSelfEnrollmentEligibility.");
                            return i = {}, void 0 !== e.universeId && (i.universeId = e.universeId), r = {}, [4, this.request({
                                path: "/v1/allowlist-self-enrollment-eligibility",
                                schemaPath: "/v1/allowlist-self-enrollment-eligibility",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    isEligible: e.isEligible
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetAllowlistSelfEnrollmentEligibility = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetAllowlistSelfEnrollmentEligibilityRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetCreatorEligibilityRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling coreContentGetCreatorEligibility.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v1/creator-eligibility/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                schemaPath: "/v1/creator-eligibility/{userId}",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    creatorEligibility: e.creatorEligibility.map(v),
                                    creatorTier: w(e.creatorTier),
                                    ageBracket: e.ageBracket,
                                    warnings: e.warnings.map(h),
                                    warningMetadata: e.warningMetadata,
                                    allowlistTier: e.allowlistTier.map(w),
                                    everyoneTierWithoutSubscription: e.everyoneTierWithoutSubscription,
                                    countryCode: e.countryCode
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetCreatorEligibility = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetCreatorEligibilityRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetCreatorPublishPermissionsRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling coreContentGetCreatorPublishPermissions.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v2/user/{userId}/publish-permissions".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                schemaPath: "/v2/user/{userId}/publish-permissions",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    currentTier: w(e.currentTier),
                                    tierOrder: e.tierOrder.map(w),
                                    requirements: e.requirements.map(y),
                                    ageBracket: e.ageBracket,
                                    countryCode: e.countryCode,
                                    hasExemptSubscription: (0, t.u)(e, "hasExemptSubscription") ? e.hasExemptSubscription : void 0,
                                    notices: e.notices.map(p)
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetCreatorPublishPermissions = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetCreatorPublishPermissionsRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetRealtimeSelectStatusForUniverseRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetRealtimeSelectStatusForUniverse.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v1/universe-eligibility/{universeId}/realtime-select-status".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v1/universe-eligibility/{universeId}/realtime-select-status",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    selectStatus: e.selectStatus,
                                    reasons: e.reasons.map(c)
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetRealtimeSelectStatusForUniverse = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetRealtimeSelectStatusForUniverseRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseAgeEstimationStatusRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseAgeEstimationStatus.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v2/universe/{universeId}/age-estimation-status".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v2/universe/{universeId}/age-estimation-status",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    isAgeEstimationVerified: e.isAgeEstimationVerified,
                                    canInvitePlaytesters: e.canInvitePlaytesters
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseAgeEstimationStatus = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseAgeEstimationStatusRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseAudienceReachRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseAudienceReach.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v2/universe/{universeId}/audience-reach".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v2/universe/{universeId}/audience-reach",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                var n, i, r;
                                return null == e ? e : {
                                    universeAudienceReach: e.universeAudienceReach,
                                    creatorReach: null == (n = e.creatorReach) ? n : {
                                        creatorTier: w(n.creatorTier),
                                        isGroupOwned: n.isGroupOwned,
                                        isCreator: n.isCreator,
                                        canManage: n.canManage
                                    },
                                    contentMaturity: null == (i = e.contentMaturity) ? i : {
                                        displayName: (0, t.u)(i, "displayName") ? i.displayName : void 0,
                                        minimumAge: i.minimumAge,
                                        descriptors: i.descriptors,
                                        contentMaturity: i.contentMaturity,
                                        isUnrated: i.isUnrated
                                    },
                                    refundablePublishingFee: g(e.refundablePublishingFee),
                                    expeditedPublishingFee: g(e.expeditedPublishingFee),
                                    highlyEngagedPlayers: null == (r = e.highlyEngagedPlayers) ? r : {
                                        status: r.status,
                                        engagedPlayersCount: r.engagedPlayersCount,
                                        updatedAt: (0, t.u)(r, "updatedAt") ? null === r.updatedAt ? null : new Date(r.updatedAt) : void 0,
                                        thresholdTrigger: r.thresholdTrigger,
                                        thresholdReset: r.thresholdReset,
                                        graceDeadline: (0, t.u)(r, "graceDeadline") ? null === r.graceDeadline ? null : new Date(r.graceDeadline) : void 0,
                                        thresholdBarColor: r.thresholdBarColor
                                    },
                                    notices: e.notices.map(a)
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseAudienceReach = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseAudienceReachRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseChipStatusRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseChipStatus.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v2/universe/{universeId}/chip-status".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v2/universe/{universeId}/chip-status",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    chipStatus: e.chipStatus,
                                    iconName: e.iconName,
                                    translatedStatus: e.translatedStatus,
                                    variant: e.variant
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseChipStatus = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseChipStatusRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseCreatorEligibilityRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling coreContentGetUniverseCreatorEligibility.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v1/universe-eligibility/{universeId}/creator-eligibility".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v1/universe-eligibility/{universeId}/creator-eligibility",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    creatorTier: w(e.creatorTier)
                                }
                            })]
                    }
                })
            })
        }, n.prototype.coreContentGetUniverseCreatorEligibility = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentGetUniverseCreatorEligibilityRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.coreContentNotifyUniversePublicPublishRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.coreContentNotifyUniversePublicPublishRequest || void 0 === e.coreContentNotifyUniversePublicPublishRequest) throw new t.w("coreContentNotifyUniversePublicPublishRequest", "Required parameter requestParameters.coreContentNotifyUniversePublicPublishRequest was null or undefined when calling coreContentNotifyUniversePublicPublish.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universe-eligibility/notify-public-publish",
                                schemaPath: "/v1/universe-eligibility/notify-public-publish",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeId: e.universeId
                                    }
                                }(e.coreContentNotifyUniversePublicPublishRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.V(s)]
                    }
                })
            })
        }, n.prototype.coreContentNotifyUniversePublicPublish = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.coreContentNotifyUniversePublicPublishRaw(e, t)];
                        case 1:
                            return n.sent(), [2]
                    }
                })
            })
        }, n
    }(t._);
    (function(e) {
        function n() {
            return null !== e && e.apply(this, arguments) || this
        }
        i(n, e), n.prototype.internalCoreContentEnqueueSafetyCheckRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.internalCoreContentEnqueueSafetyCheckRequest || void 0 === e.internalCoreContentEnqueueSafetyCheckRequest) throw new t.w("internalCoreContentEnqueueSafetyCheckRequest", "Required parameter requestParameters.internalCoreContentEnqueueSafetyCheckRequest was null or undefined when calling internalCoreContentEnqueueSafetyCheck.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/safety-check/enqueue",
                                schemaPath: "/v1/internal/safety-check/enqueue",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeId: e.universeId,
                                        sfcType: e.sfcType,
                                        idempotencyToken: e.idempotencyToken
                                    }
                                }(e.internalCoreContentEnqueueSafetyCheckRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.V(s)]
                    }
                })
            })
        }, n.prototype.internalCoreContentEnqueueSafetyCheck = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentEnqueueSafetyCheckRaw(e, t)];
                        case 1:
                            return n.sent(), [2]
                    }
                })
            })
        }, n.prototype.internalCoreContentGetUniverseAllowlistRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling internalCoreContentGetUniverseAllowlist.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v1/internal/universe-allowlist/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v1/internal/universe-allowlist/{universeId}",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, n.prototype.internalCoreContentGetUniverseAllowlist = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentGetUniverseAllowlistRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.internalCoreContentHandleUniverseAllowlistDecisionWebhookRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            return i = {}, (r = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/internal/moderation/universe-allowlist/decision",
                                schemaPath: "/v1/internal/moderation/universe-allowlist/decision",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        annotations: void 0 === e.annotations ? void 0 : null === e.annotations ? null : e.annotations.map(u),
                                        appeal: e.appeal,
                                        associated_entity: e.associatedEntity,
                                        category: e.category,
                                        content: function(e) {
                                            if (void 0 !== e) return null === e ? null : {
                                                content_type: e.contentType,
                                                custom: e.custom,
                                                id: e.id,
                                                locale: e.locale,
                                                media_type: e.mediaType,
                                                type: e.type,
                                                update_time: void 0 === e.updateTime ? void 0 : null === e.updateTime ? null : e.updateTime.toISOString(),
                                                user_id: e.userId
                                            }
                                        }(e.content),
                                        correlation_id: e.correlationId,
                                        custom: e.custom,
                                        decider_id: e.deciderId,
                                        decider_type: e.deciderType,
                                        decision_event_id: e.decisionEventId,
                                        decision_id: e.decisionId,
                                        idempotency_key: e.idempotencyKey,
                                        labels: e.labels,
                                        media: e.media,
                                        raw_ls: e.rawLs,
                                        reasons: e.reasons,
                                        report: e.report,
                                        run_id: e.runId,
                                        team: e.team,
                                        ticket_id: e.ticketId,
                                        ticket_priority: e.ticketPriority,
                                        universe: e.universe,
                                        user: e.user
                                    }
                                }(e.internalCoreContentHandleUniverseAllowlistDecisionWebhookRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, n.prototype.internalCoreContentHandleUniverseAllowlistDecisionWebhook = function() {
            return r(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentHandleUniverseAllowlistDecisionWebhookRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.internalCoreContentInvestigateUniverseRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, l;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling internalCoreContentInvestigateUniverse.");
                            return i = {}, r = {}, [4, this.request({
                                path: "/v1/internal/investigation/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v1/internal/investigation/{universeId}",
                                method: "GET",
                                headers: r,
                                query: i
                            }, n)];
                        case 1:
                            return l = o.sent(), [2, new t.H(l, function(e) {
                                var n, i, r, o, l;
                                return null == e ? e : {
                                    universeEligibility: null == (n = e.universeEligibility) ? n : {
                                        selectStatus: n.selectStatus,
                                        reasons: n.reasons.map(c),
                                        indicator: (0, t.u)(n, "indicator") ? n.indicator : void 0,
                                        engagedPlayersCount: (0, t.u)(n, "engagedPlayersCount") ? n.engagedPlayersCount : void 0,
                                        engagedPlayersUpdatedAt: (0, t.u)(n, "engagedPlayersUpdatedAt") ? null === n.engagedPlayersUpdatedAt ? null : new Date(n.engagedPlayersUpdatedAt) : void 0,
                                        thresholdTrigger: n.thresholdTrigger,
                                        thresholdReset: n.thresholdReset,
                                        gracePeriodDays: n.gracePeriodDays,
                                        publishedToGatedAudience: n.publishedToGatedAudience,
                                        reasonsMetadata: n.reasonsMetadata,
                                        underReview: (0, t.u)(n, "underReview") ? n.underReview : void 0,
                                        ownerEveryoneTierWithoutSubscription: n.ownerEveryoneTierWithoutSubscription,
                                        activeAllowlists: (0, t.u)(n, "activeAllowlists") ? null === n.activeAllowlists ? null : n.activeAllowlists.map(s) : void 0
                                    },
                                    creatorPublishPermissions: null == (i = e.creatorPublishPermissions) ? i : {
                                        currentTier: w(i.currentTier),
                                        tierOrder: i.tierOrder.map(w),
                                        requirements: i.requirements.map(y),
                                        ageBracket: i.ageBracket,
                                        countryCode: i.countryCode,
                                        hasExemptSubscription: (0, t.u)(i, "hasExemptSubscription") ? i.hasExemptSubscription : void 0,
                                        notices: i.notices.map(p)
                                    },
                                    effectiveCreatorTier: w(e.effectiveCreatorTier),
                                    contentCatalog: null == (r = e.contentCatalog) ? r : {
                                        hasQppEligibility: (0, t.u)(r, "hasQppEligibility") ? r.hasQppEligibility : void 0,
                                        creatorPublishEligibility: (0, t.u)(r, "creatorPublishEligibility") ? r.creatorPublishEligibility : void 0
                                    },
                                    publishFee: null == (o = e.publishFee) ? o : {
                                        hasDeposit: o.hasDeposit,
                                        createdTime: (0, t.u)(o, "createdTime") ? null === o.createdTime ? null : new Date(o.createdTime) : void 0
                                    },
                                    expeditedFee: null == (l = e.expeditedFee) ? l : {
                                        hasDeposit: l.hasDeposit,
                                        createdTime: (0, t.u)(l, "createdTime") ? null === l.createdTime ? null : new Date(l.createdTime) : void 0
                                    },
                                    temporaryExpeditedFeeBypassStatus: (0, t.u)(e, "temporaryExpeditedFeeBypassStatus") ? e.temporaryExpeditedFeeBypassStatus : void 0
                                }
                            })]
                    }
                })
            })
        }, n.prototype.internalCoreContentInvestigateUniverse = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentInvestigateUniverseRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.internalCoreContentListAllowlistsRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.internalCoreContentListAllowlistsRequest || void 0 === e.internalCoreContentListAllowlistsRequest) throw new t.w("internalCoreContentListAllowlistsRequest", "Required parameter requestParameters.internalCoreContentListAllowlistsRequest was null or undefined when calling internalCoreContentListAllowlists.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-allowlist/list",
                                schemaPath: "/v1/internal/universe-allowlist/list",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        allowlistType: e.allowlistType,
                                        status: e.status,
                                        exclusiveStartTimeUtcMs: e.exclusiveStartTimeUtcMs,
                                        inclusiveEndTimeUtcMs: e.inclusiveEndTimeUtcMs,
                                        limit: e.limit,
                                        cursor: e.cursor
                                    }
                                }(e.internalCoreContentListAllowlistsRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    records: e.records.map(C),
                                    nextCursor: (0, t.u)(e, "nextCursor") ? e.nextCursor : void 0,
                                    hasMore: e.hasMore
                                }
                            })]
                    }
                })
            })
        }, n.prototype.internalCoreContentListAllowlists = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentListAllowlistsRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.internalCoreContentPromoteUniverseCreatorPublishEligibilityRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest || void 0 === e.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest) throw new t.w("internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest", "Required parameter requestParameters.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest was null or undefined when calling internalCoreContentPromoteUniverseCreatorPublishEligibility.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-eligibility/promote-creator-publish-eligibility",
                                schemaPath: "/v1/internal/universe-eligibility/promote-creator-publish-eligibility",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeId: e.universeId
                                    }
                                }(e.internalCoreContentPromoteUniverseCreatorPublishEligibilityRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.V(s)]
                    }
                })
            })
        }, n.prototype.internalCoreContentPromoteUniverseCreatorPublishEligibility = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentPromoteUniverseCreatorPublishEligibilityRaw(e, t)];
                        case 1:
                            return n.sent(), [2]
                    }
                })
            })
        }, n.prototype.internalCoreContentRevokeUniverseAllowlistRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling internalCoreContentRevokeUniverseAllowlist.");
                            if (null === e.internalCoreContentRevokeUniverseAllowlistRequest || void 0 === e.internalCoreContentRevokeUniverseAllowlistRequest) throw new t.w("internalCoreContentRevokeUniverseAllowlistRequest", "Required parameter requestParameters.internalCoreContentRevokeUniverseAllowlistRequest was null or undefined when calling internalCoreContentRevokeUniverseAllowlist.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-allowlist/{universeId}".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))),
                                schemaPath: "/v1/internal/universe-allowlist/{universeId}",
                                method: "PATCH",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        allowlistTypes: e.allowlistTypes.map(l)
                                    }
                                }(e.internalCoreContentRevokeUniverseAllowlistRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, n.prototype.internalCoreContentRevokeUniverseAllowlist = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentRevokeUniverseAllowlistRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, n.prototype.internalCoreContentUpdateSelectEligibilityRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.internalCoreContentUpdateSelectEligibilityRequest || void 0 === e.internalCoreContentUpdateSelectEligibilityRequest) throw new t.w("internalCoreContentUpdateSelectEligibilityRequest", "Required parameter requestParameters.internalCoreContentUpdateSelectEligibilityRequest was null or undefined when calling internalCoreContentUpdateSelectEligibility.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-eligibility/select",
                                schemaPath: "/v1/internal/universe-eligibility/select",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeId: e.universeId,
                                        qppHighWater: e.qppHighWater,
                                        creatorEligibilityTier: e.creatorEligibilityTier,
                                        forceUpsert: e.forceUpsert
                                    }
                                }(e.internalCoreContentUpdateSelectEligibilityRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.V(s)]
                    }
                })
            })
        }, n.prototype.internalCoreContentUpdateSelectEligibility = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentUpdateSelectEligibilityRaw(e, t)];
                        case 1:
                            return n.sent(), [2]
                    }
                })
            })
        }, n.prototype.internalCoreContentUpsertUniverseAllowlistRaw = function(e, n) {
            return r(this, void 0, void 0, function() {
                var i, r, s;
                return o(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (null === e.internalCoreContentUpsertUniverseAllowlistRequest || void 0 === e.internalCoreContentUpsertUniverseAllowlistRequest) throw new t.w("internalCoreContentUpsertUniverseAllowlistRequest", "Required parameter requestParameters.internalCoreContentUpsertUniverseAllowlistRequest was null or undefined when calling internalCoreContentUpsertUniverseAllowlist.");
                            return i = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/internal/universe-allowlist",
                                schemaPath: "/v1/internal/universe-allowlist",
                                method: "POST",
                                headers: r,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        universeId: e.universeId,
                                        allowlistTypes: e.allowlistTypes.map(l)
                                    }
                                }(e.internalCoreContentUpsertUniverseAllowlistRequest)
                            }, n)];
                        case 1:
                            return s = o.sent(), [2, new t.H(s, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, n.prototype.internalCoreContentUpsertUniverseAllowlist = function(e, t) {
            return r(this, void 0, void 0, function() {
                return o(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.internalCoreContentUpsertUniverseAllowlistRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }
    })(t._), e.s(["D", 0, {
        Unknown: "Unknown",
        Under13: "Under13",
        Between13And18: "Between13And18",
        Over18: "Over18"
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
    }, "$", 0, m, "_", 0, {
        AgeEstimationVerified: "AgeEstimationVerified",
        IdVerified: "IdVerified",
        HasRobloxPremium: "HasRobloxPremium",
        Has2SvEnabled: "Has2SVEnabled",
        ModerationStatusOk: "ModerationStatusOk",
        HasActiveSubscription: "HasActiveSubscription",
        PhoneVerified: "PhoneVerified"
    }, "V", 0, {
        ParentLinkExpiration: "parentLinkExpiration",
        PlusEligibility: "plusEligibility",
        CurrentTierAllowlisted: "currentTierAllowlisted",
        PlusGrantGracePeriod: "plusGrantGracePeriod",
        PlusGrantEndingSoon: "plusGrantEndingSoon",
        PlusGrantExpired: "plusGrantExpired"
    }, "T", 0, {
        Blocked: "Blocked",
        Private: "Private",
        Trusted: "Trusted",
        Everyone: "Everyone"
    }, "o", 0, {
        Eligible: "Eligible",
        NotEligible: "NotEligible",
        NotApplicable: "NotApplicable",
        Exempt: "Exempt"
    }, "P", 0, {
        NotAvailable: "NotAvailable",
        NotSubmitted: "NotSubmitted",
        Paid: "Paid",
        Exempt: "Exempt",
        Refunded: "Refunded"
    }, "p", 0, {
        Threshold: "Threshold",
        CreatorEligibility: "CreatorEligibility",
        Audience: "Audience"
    }, "A", 0, {
        Eligible: "Eligible",
        NotEligible: "NotEligible",
        NotApplicable: "NotApplicable"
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
    let P = new m((0, e.i(272593).f)("core-content", "bedev2"));
    e.s(["f", 0, P], 605050)
}]);

//# debugId=7beef93c-0311-feea-4983-7958d78b8309
//# sourceMappingURL=1ot4fvmtj5oyt.js.map