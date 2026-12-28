;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "7e8e5893-99a9-64c7-1e8c-951733a0c568")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 197881, a => {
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
            if (void 0 !== a) return null === a ? null : {
                userId: a.userId,
                groupId: a.groupId
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function g(a, c) {
            return null == a ? a : {
                accountType: (0, b.u)(a, "accountType") ? a.accountType : void 0,
                acceptedTermsVersion: (0, b.u)(a, "acceptedTermsVersion") ? a.acceptedTermsVersion : void 0,
                termsAcceptedTime: (0, b.u)(a, "termsAcceptedTime") ? new Date(a.termsAcceptedTime) : void 0
            }
        }

        function h(a) {
            if (void 0 !== a) return null === a ? null : {
                creatorWalletId: f(a.creatorWalletId),
                status: a.status
            }
        }

        function i(a, c) {
            return null == a ? a : {
                acknowledgedStatus: (0, b.u)(a, "acknowledgedStatus") ? a.acknowledgedStatus : void 0
            }
        }

        function j(a, c) {
            return null == a ? a : {
                currency: (0, b.u)(a, "currency") ? a.currency : void 0,
                units: (0, b.u)(a, "units") ? a.units : void 0,
                attos: (0, b.u)(a, "attos") ? a.attos : void 0
            }
        }

        function k(a) {
            var c;
            return null == (c = a) ? c : {
                currency: (0, b.u)(c, "currency") ? c.currency : void 0,
                availableAmount: (0, b.u)(c, "availableAmount") ? j(c.availableAmount) : void 0,
                pendingAmount: (0, b.u)(c, "pendingAmount") ? j(c.pendingAmount) : void 0
            }
        }

        function l(a, c) {
            return null == a ? a : {
                status: (0, b.u)(a, "status") ? a.status : void 0,
                canLaunchProvider: (0, b.u)(a, "canLaunchProvider") ? a.canLaunchProvider : void 0,
                isRescreen: (0, b.u)(a, "isRescreen") ? a.isRescreen : void 0,
                rescreenStatus: (0, b.u)(a, "rescreenStatus") ? a.rescreenStatus : void 0
            }
        }

        function m(a, c) {
            return null == a ? a : {
                notVerified: (0, b.u)(a, "notVerified") ? a.notVerified : void 0,
                verifiedEmail: (0, b.u)(a, "verifiedEmail") ? a.verifiedEmail : void 0
            }
        }

        function n(a) {
            var c, d, e, f, h, i, j, k, l, n, o;
            return null == (c = a) ? c : {
                eligibility: (0, b.u)(c, "eligibility") ? null == (d = c.eligibility) ? d : {
                    authenticatedUserId: (0, b.u)(d, "authenticatedUserId") ? d.authenticatedUserId : void 0,
                    eligible: (0, b.u)(d, "eligible") ? null == (e = d.eligible) ? e : {
                        canStartKyc: (0, b.u)(e, "canStartKyc") ? e.canStartKyc : void 0,
                        ageGroup: (0, b.u)(e, "ageGroup") ? e.ageGroup : void 0,
                        emailVerificationStatus: (0, b.u)(e, "emailVerificationStatus") ? m(e.emailVerificationStatus) : void 0
                    } : void 0,
                    ineligible: (0, b.u)(d, "ineligible") ? d.ineligible : void 0
                } : void 0,
                onboardingState: (0, b.u)(c, "onboardingState") ? null == (f = c.onboardingState) ? f : {
                    initiatingUserId: (0, b.u)(f, "initiatingUserId") ? f.initiatingUserId : void 0,
                    creatorWalletId: (0, b.u)(f, "creatorWalletId") ? null == (h = f.creatorWalletId) ? h : {
                        userId: (0, b.u)(h, "userId") ? h.userId : void 0,
                        groupId: (0, b.u)(h, "groupId") ? h.groupId : void 0
                    } : void 0,
                    notStarted: (0, b.u)(f, "notStarted") ? f.notStarted : void 0,
                    accountOnboardingInitiated: (0, b.u)(f, "accountOnboardingInitiated") ? f.accountOnboardingInitiated : void 0,
                    underReview: (0, b.u)(f, "underReview") ? f.underReview : void 0,
                    requestedForInformation: (0, b.u)(f, "requestedForInformation") ? null == (i = f.requestedForInformation) ? i : {
                        rfiType: (0, b.u)(i, "rfiType") ? i.rfiType : void 0
                    } : void 0,
                    accountCreated: (0, b.u)(f, "accountCreated") ? f.accountCreated : void 0,
                    rejected: (0, b.u)(f, "rejected") ? f.rejected : void 0,
                    verified: (0, b.u)(f, "verified") ? f.verified : void 0,
                    bankingGatewayProfile: (0, b.u)(f, "bankingGatewayProfile") ? null == (j = f.bankingGatewayProfile) ? j : {
                        financialIdentityId: (0, b.u)(j, "financialIdentityId") ? null == (k = j.financialIdentityId) ? k : {
                            value: (0, b.u)(k, "value") ? k.value : void 0
                        } : void 0,
                        walletAccountId: (0, b.u)(j, "walletAccountId") ? null == (l = j.walletAccountId) ? l : {
                            value: (0, b.u)(l, "value") ? l.value : void 0
                        } : void 0
                    } : void 0,
                    primaryContactEmail: (0, b.u)(f, "primaryContactEmail") ? f.primaryContactEmail : void 0,
                    sanctionsScreeningProgress: (0, b.u)(f, "sanctionsScreeningProgress") ? null == (n = f.sanctionsScreeningProgress) ? n : {
                        status: (0, b.u)(n, "status") ? n.status : void 0,
                        updatedTime: (0, b.u)(n, "updatedTime") ? new Date(n.updatedTime) : void 0
                    } : void 0
                } : void 0,
                onboardingDraft: (0, b.u)(c, "onboardingDraft") ? g(c.onboardingDraft) : void 0,
                acknowledgedStatus: (0, b.u)(c, "acknowledgedStatus") ? c.acknowledgedStatus : void 0,
                walletCapabilityFlags: (0, b.u)(c, "walletCapabilityFlags") ? null == (o = c.walletCapabilityFlags) ? o : {
                    evaluateWalletViewEligibility: (0, b.u)(o, "evaluateWalletViewEligibility") ? o.evaluateWalletViewEligibility : void 0,
                    evaluateWalletPurchaseEligibility: (0, b.u)(o, "evaluateWalletPurchaseEligibility") ? o.evaluateWalletPurchaseEligibility : void 0
                } : void 0,
                showInvalidTaxInfo: (0, b.u)(c, "showInvalidTaxInfo") ? c.showInvalidTaxInfo : void 0
            }
        }

        function o(a, c) {
            return null == a ? a : {
                balances: (0, b.u)(a, "balances") ? a.balances.map(k) : void 0
            }
        }

        function p(a, c) {
            return null == a ? a : {
                grossAmount: (0, b.u)(a, "grossAmount") ? j(a.grossAmount) : void 0,
                estimatedWithheldAmount: (0, b.u)(a, "estimatedWithheldAmount") ? j(a.estimatedWithheldAmount) : void 0,
                estimatedPostTaxAmount: (0, b.u)(a, "estimatedPostTaxAmount") ? j(a.estimatedPostTaxAmount) : void 0,
                estimatedArrivalTime: (0, b.u)(a, "estimatedArrivalTime") ? new Date(a.estimatedArrivalTime) : void 0,
                estimatedArrivalUnavailableReason: (0, b.u)(a, "estimatedArrivalUnavailableReason") ? a.estimatedArrivalUnavailableReason : void 0
            }
        }

        function q(a) {
            if (void 0 !== a) return null === a ? null : {
                creatorWalletId: f(a.creatorWalletId),
                codeChallenge: a.codeChallenge
            }
        }

        function r(a, c) {
            return null == a ? a : {
                clientId: (0, b.u)(a, "clientId") ? a.clientId : void 0,
                authCode: (0, b.u)(a, "authCode") ? a.authCode : void 0,
                loginAs: (0, b.u)(a, "loginAs") ? a.loginAs : void 0
            }
        }

        function s(a) {
            if (void 0 !== a) return null === a ? null : {
                creatorWalletId: f(a.creatorWalletId),
                codeChallenge: a.codeChallenge
            }
        }

        function t(a, c) {
            return null == a ? a : {
                clientId: (0, b.u)(a, "clientId") ? a.clientId : void 0,
                authCode: (0, b.u)(a, "authCode") ? a.authCode : void 0,
                loginAs: (0, b.u)(a, "loginAs") ? a.loginAs : void 0
            }
        }

        function u(a) {
            if (void 0 !== a) return null === a ? null : {
                creatorWalletId: f(a.creatorWalletId),
                codeChallenge: a.codeChallenge
            }
        }

        function v(a, c) {
            return null == a ? a : {
                clientId: (0, b.u)(a, "clientId") ? a.clientId : void 0,
                authCode: (0, b.u)(a, "authCode") ? a.authCode : void 0,
                loginAs: (0, b.u)(a, "loginAs") ? a.loginAs : void 0
            }
        }

        function w(a) {
            var c, d;
            return null == (c = a) ? c : {
                beneficiaryId: (0, b.u)(c, "beneficiaryId") ? c.beneficiaryId : void 0,
                nickname: (0, b.u)(c, "nickname") ? c.nickname : void 0,
                isDefault: (0, b.u)(c, "isDefault") ? c.isDefault : void 0,
                status: (0, b.u)(c, "status") ? c.status : void 0,
                transferMethod: (0, b.u)(c, "transferMethod") ? c.transferMethod : void 0,
                transferFee: (0, b.u)(c, "transferFee") ? j(c.transferFee) : void 0,
                minimumWithdrawalAmount: (0, b.u)(c, "minimumWithdrawalAmount") ? j(c.minimumWithdrawalAmount) : void 0,
                expectedArrival: (0, b.u)(c, "expectedArrival") ? null == (d = c.expectedArrival) ? d : {
                    minDuration: (0, b.u)(d, "minDuration") ? d.minDuration : void 0,
                    maxDuration: (0, b.u)(d, "maxDuration") ? d.maxDuration : void 0
                } : void 0,
                localClearingSystem: (0, b.u)(c, "localClearingSystem") ? c.localClearingSystem : void 0
            }
        }

        function x(a, c) {
            return null == a ? a : {
                beneficiaries: (0, b.u)(a, "beneficiaries") ? a.beneficiaries.map(w) : void 0
            }
        }

        function y(a) {
            if (void 0 !== a) return null === a ? null : {
                creatorWalletId: f(a.creatorWalletId),
                beneficiaryId: a.beneficiaryId,
                nickname: a.nickname,
                isDefault: a.isDefault
            }
        }

        function z(a, c) {
            return null == a ? a : {
                beneficiary: (0, b.u)(a, "beneficiary") ? w(a.beneficiary) : void 0
            }
        }
        var A = function(a) {
            function j() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function d() {
                    this.constructor = a
                }
                c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
            }(j, a), j.prototype.getTaxFormDeliveryPreferenceRaw = function(a) {
                return d(this, void 0, void 0, function() {
                    var c, d, f;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/self/tax/form-delivery-preference",
                                    schemaPath: "/v1/self/tax/form-delivery-preference",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, a)];
                            case 1:
                                return f = e.sent(), [2, new b.H(f, function(a) {
                                    return null == a ? a : {
                                        mailingPreference: (0, b.u)(a, "mailingPreference") ? a.mailingPreference : void 0,
                                        updatedTime: (0, b.u)(a, "updatedTime") ? new Date(a.updatedTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.getTaxFormDeliveryPreference = function(a) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.getTaxFormDeliveryPreferenceRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, j.prototype.signElectronicTaxFormDeliveryRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/tax/electronic-form-delivery:sign",
                                    schemaPath: "/v1/self/tax/electronic-form-delivery:sign",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            clientIdempotencyKey: a.clientIdempotencyKey
                                        }
                                    }(a.signElectronicTaxFormDeliveryRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        mailingPreference: (0, b.u)(a, "mailingPreference") ? a.mailingPreference : void 0,
                                        updatedTime: (0, b.u)(a, "updatedTime") ? new Date(a.updatedTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.signElectronicTaxFormDelivery = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.signElectronicTaxFormDeliveryRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingKycEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdOnboardingKycEmbeddinginitializePost.");
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/onboarding/kyc-embedding:initialize".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/onboarding/kyc-embedding:initialize",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: s(a.initializeKycEmbeddingRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return t(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingKycEmbeddinginitializePost = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdOnboardingKycEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingKycRfiEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdOnboardingKycRfiEmbeddinginitializePost.");
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/onboarding/kyc-rfi-embedding:initialize".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/onboarding/kyc-rfi-embedding:initialize",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: u(a.initializeKycRfiEmbeddingRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return v(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingKycRfiEmbeddinginitializePost = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdOnboardingKycRfiEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingStateGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdOnboardingStateGet.");
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), f = {}, [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/onboarding/state".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/onboarding/state",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return n(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingStateGet = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdOnboardingStateGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingStatusacknowledgePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdOnboardingStatusacknowledgePost.");
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/onboarding/status:acknowledge".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/onboarding/status:acknowledge",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: h(a.acknowledgeOnboardingStatusRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return i(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdOnboardingStatusacknowledgePost = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdOnboardingStatusacknowledgePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBalanceGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletBalanceGet.");
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), f = {}, [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/wallet/balance".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/wallet/balance",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return o(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBalanceGet = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdWalletBalanceGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDeleteRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDelete.");
                                if (null === a.beneficiaryId || void 0 === a.beneficiaryId) throw new b.w("beneficiaryId", "Required parameter requestParameters.beneficiaryId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDelete.");
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), f = {}, [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiaries/{beneficiaryId}".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))).replace("{".concat("beneficiaryId", "}"), encodeURIComponent(String(a.beneficiaryId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiaries/{beneficiaryId}",
                                    method: "DELETE",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDelete = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletBeneficiariesGet.");
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.includeArchived && (d.includeArchived = a.includeArchived), f = {}, [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiaries".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiaries",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return x(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesGet = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletBeneficiariesPost.");
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiaries".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiaries",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: y(a.saveBeneficiaryRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesPost = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiaryEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletBeneficiaryEmbeddinginitializePost.");
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiary-embedding:initialize".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/wallet/beneficiary-embedding:initialize",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: q(a.initializeBeneficiaryEmbeddingRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return r(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletBeneficiaryEmbeddinginitializePost = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdWalletBeneficiaryEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletEarningsEstimateGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.creatorWalletIdGroupId || void 0 === a.creatorWalletIdGroupId) throw new b.w("creatorWalletIdGroupId", "Required parameter requestParameters.creatorWalletIdGroupId was null or undefined when calling v1GroupCreatorWalletIdGroupIdWalletEarningsEstimateGet.");
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), f = {}, [4, this.request({
                                    path: "/v1/group/{creatorWalletId.groupId}/wallet/earnings-estimate".replace("{".concat("creatorWalletId.groupId", "}"), encodeURIComponent(String(a.creatorWalletIdGroupId))),
                                    schemaPath: "/v1/group/{creatorWalletId.groupId}/wallet/earnings-estimate",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return p(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1GroupCreatorWalletIdGroupIdWalletEarningsEstimateGet = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1GroupCreatorWalletIdGroupIdWalletEarningsEstimateGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfEnhancedProtectionRequirementsGetRaw = function(a) {
                return d(this, void 0, void 0, function() {
                    var c, d, f;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/self/enhanced-protection/requirements",
                                    schemaPath: "/v1/self/enhanced-protection/requirements",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, a)];
                            case 1:
                                return f = e.sent(), [2, new b.H(f, function(a) {
                                    return null == a ? a : {
                                        passkeyStatus: (0, b.u)(a, "passkeyStatus") ? a.passkeyStatus : void 0,
                                        verifiedEmailStatus: (0, b.u)(a, "verifiedEmailStatus") ? a.verifiedEmailStatus : void 0,
                                        verifiedPhoneStatus: (0, b.u)(a, "verifiedPhoneStatus") ? a.verifiedPhoneStatus : void 0,
                                        recoveryCodesStatus: (0, b.u)(a, "recoveryCodesStatus") ? a.recoveryCodesStatus : void 0,
                                        maskedEmail: (0, b.u)(a, "maskedEmail") ? a.maskedEmail : void 0,
                                        maskedPhone: (0, b.u)(a, "maskedPhone") ? a.maskedPhone : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfEnhancedProtectionRequirementsGet = function(a) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1SelfEnhancedProtectionRequirementsGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingAccountTypeselectPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, h, i;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (h = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/account-type:select",
                                    schemaPath: "/v1/self/onboarding/account-type:select",
                                    method: "POST",
                                    headers: h,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorWalletId: f(a.creatorWalletId),
                                            accountType: a.accountType
                                        }
                                    }(a.selectOnboardingAccountTypeRequest)
                                }, c)];
                            case 1:
                                return i = e.sent(), [2, new b.H(i, function(a) {
                                    return null == a ? a : {
                                        onboardingDraft: (0, b.u)(a, "onboardingDraft") ? g(a.onboardingDraft) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingAccountTypeselectPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingAccountTypeselectPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingDraftDeleteRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/onboarding/draft",
                                    schemaPath: "/v1/self/onboarding/draft",
                                    method: "DELETE",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingDraftDelete = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingDraftDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingKycEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/kyc-embedding:initialize",
                                    schemaPath: "/v1/self/onboarding/kyc-embedding:initialize",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: s(a.initializeKycEmbeddingRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return t(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingKycEmbeddinginitializePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingKycEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingKycRfiEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/kyc-rfi-embedding:initialize",
                                    schemaPath: "/v1/self/onboarding/kyc-rfi-embedding:initialize",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: u(a.initializeKycRfiEmbeddingRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return v(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingKycRfiEmbeddinginitializePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingKycRfiEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingRequirementsGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/onboarding/requirements",
                                    schemaPath: "/v1/self/onboarding/requirements",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    var c;
                                    return null == a ? a : {
                                        requirements: (0, b.u)(a, "requirements") ? null == (c = a.requirements) ? c : {
                                            birthdateStatus: (0, b.u)(c, "birthdateStatus") ? c.birthdateStatus : void 0,
                                            birthdate: (0, b.u)(c, "birthdate") ? new Date(c.birthdate) : void 0,
                                            emailVerificationStatus: (0, b.u)(c, "emailVerificationStatus") ? m(c.emailVerificationStatus) : void 0,
                                            sanctionsScreening: (0, b.u)(c, "sanctionsScreening") ? l(c.sanctionsScreening) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingRequirementsGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingRequirementsGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingSanctionsScreeningEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, g, h;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (g = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/sanctions-screening-embedding:initialize",
                                    schemaPath: "/v1/self/onboarding/sanctions-screening-embedding:initialize",
                                    method: "POST",
                                    headers: g,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorWalletId: f(a.creatorWalletId)
                                        }
                                    }(a.initializeSanctionsScreeningEmbeddingRequest)
                                }, c)];
                            case 1:
                                return h = e.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        inquiryId: (0, b.u)(a, "inquiryId") ? a.inquiryId : void 0,
                                        sessionToken: (0, b.u)(a, "sessionToken") ? a.sessionToken : void 0,
                                        sessionTokenExpirationTime: (0, b.u)(a, "sessionTokenExpirationTime") ? new Date(a.sessionTokenExpirationTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingSanctionsScreeningEmbeddinginitializePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingSanctionsScreeningEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingSanctionsScreeningGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/onboarding/sanctions-screening",
                                    schemaPath: "/v1/self/onboarding/sanctions-screening",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        sanctionsScreening: (0, b.u)(a, "sanctionsScreening") ? l(a.sanctionsScreening) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingSanctionsScreeningGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingSanctionsScreeningGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingSanctionsScreeningstartPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, g, h;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (g = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/sanctions-screening:start",
                                    schemaPath: "/v1/self/onboarding/sanctions-screening:start",
                                    method: "POST",
                                    headers: g,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorWalletId: f(a.creatorWalletId)
                                        }
                                    }(a.startSanctionsScreeningRequest)
                                }, c)];
                            case 1:
                                return h = e.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        sanctionsScreening: (0, b.u)(a, "sanctionsScreening") ? l(a.sanctionsScreening) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingSanctionsScreeningstartPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingSanctionsScreeningstartPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingStateGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/onboarding/state",
                                    schemaPath: "/v1/self/onboarding/state",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return n(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingStateGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingStateGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingStatusacknowledgePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/status:acknowledge",
                                    schemaPath: "/v1/self/onboarding/status:acknowledge",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: h(a.acknowledgeOnboardingStatusRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return i(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingStatusacknowledgePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingStatusacknowledgePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingTermsacceptPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, h, i;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (h = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/onboarding/terms:accept",
                                    schemaPath: "/v1/self/onboarding/terms:accept",
                                    method: "POST",
                                    headers: h,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorWalletId: f(a.creatorWalletId),
                                            creatorWalletTermsVersion: a.creatorWalletTermsVersion,
                                            airwallexConnectedAccountAgreementVersion: a.airwallexConnectedAccountAgreementVersion
                                        }
                                    }(a.acceptOnboardingTermsRequest)
                                }, c)];
                            case 1:
                                return i = e.sent(), [2, new b.H(i, function(a) {
                                    return null == a ? a : {
                                        onboardingDraft: (0, b.u)(a, "onboardingDraft") ? g(a.onboardingDraft) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfOnboardingTermsacceptPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfOnboardingTermsacceptPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxOnboardingResultGetRaw = function(a) {
                return d(this, void 0, void 0, function() {
                    var c, d, f;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/self/tax/onboarding/result",
                                    schemaPath: "/v1/self/tax/onboarding/result",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, a)];
                            case 1:
                                return f = e.sent(), [2, new b.H(f, function(a) {
                                    return null == a ? a : {
                                        sdkToken: (0, b.u)(a, "sdkToken") ? a.sdkToken : void 0,
                                        tokenExpiryTime: (0, b.u)(a, "tokenExpiryTime") ? new Date(a.tokenExpiryTime) : void 0,
                                        tokenBlockedReason: (0, b.u)(a, "tokenBlockedReason") ? a.tokenBlockedReason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxOnboardingResultGet = function(a) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1SelfTaxOnboardingResultGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxOnboardingstartPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/tax/onboarding:start",
                                    schemaPath: "/v1/self/tax/onboarding:start",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: a.body
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        accepted: (0, b.u)(a, "accepted") ? a.accepted : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxOnboardingstartPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfTaxOnboardingstartPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxRestrictionCaseoptOutPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/tax/restriction-case:opt-out",
                                    schemaPath: "/v1/self/tax/restriction-case:opt-out",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            caseId: a.caseId,
                                            expectedCaseVersionId: a.expectedCaseVersionId,
                                            clientIdempotencyKey: a.clientIdempotencyKey,
                                            occurredTime: void 0 === a.occurredTime ? void 0 : a.occurredTime.toISOString(),
                                            consentRef: a.consentRef
                                        }
                                    }(a.optOutTaxRestrictionCaseRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        state: (0, b.u)(a, "state") ? a.state : void 0,
                                        caseId: (0, b.u)(a, "caseId") ? a.caseId : void 0,
                                        versionId: (0, b.u)(a, "versionId") ? a.versionId : void 0,
                                        openedTime: (0, b.u)(a, "openedTime") ? new Date(a.openedTime) : void 0,
                                        deadlineTime: (0, b.u)(a, "deadlineTime") ? new Date(a.deadlineTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxRestrictionCaseoptOutPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfTaxRestrictionCaseoptOutPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxRestrictionGetRaw = function(a) {
                return d(this, void 0, void 0, function() {
                    var c, d, f;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/self/tax/restriction",
                                    schemaPath: "/v1/self/tax/restriction",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, a)];
                            case 1:
                                return f = e.sent(), [2, new b.H(f, function(a) {
                                    return null == a ? a : {
                                        state: (0, b.u)(a, "state") ? a.state : void 0,
                                        caseId: (0, b.u)(a, "caseId") ? a.caseId : void 0,
                                        versionId: (0, b.u)(a, "versionId") ? a.versionId : void 0,
                                        openedTime: (0, b.u)(a, "openedTime") ? new Date(a.openedTime) : void 0,
                                        deadlineTime: (0, b.u)(a, "deadlineTime") ? new Date(a.deadlineTime) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxRestrictionGet = function(a) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v1SelfTaxRestrictionGetRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxWithholdingRateGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.paymentType && (d.paymentType = a.paymentType), f = {}, [4, this.request({
                                    path: "/v1/self/tax/withholding-rate",
                                    schemaPath: "/v1/self/tax/withholding-rate",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    var c, d;
                                    return null == a ? a : {
                                        rate: (0, b.u)(a, "rate") ? null == (c = a.rate) ? c : {
                                            withholdingRateBps: (0, b.u)(c, "withholdingRateBps") ? c.withholdingRateBps : void 0,
                                            treatyCountryCode: (0, b.u)(c, "treatyCountryCode") ? c.treatyCountryCode : void 0,
                                            certificationId: (0, b.u)(c, "certificationId") ? c.certificationId : void 0,
                                            basis: (0, b.u)(c, "basis") ? c.basis : void 0
                                        } : void 0,
                                        reason: (0, b.u)(a, "reason") ? null == (d = a.reason) ? d : {
                                            reason: (0, b.u)(d, "reason") ? d.reason : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfTaxWithholdingRateGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfTaxWithholdingRateGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBalanceGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/wallet/balance",
                                    schemaPath: "/v1/self/wallet/balance",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return o(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBalanceGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfWalletBalanceGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiariesBeneficiaryIdDeleteRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.beneficiaryId || void 0 === a.beneficiaryId) throw new b.w("beneficiaryId", "Required parameter requestParameters.beneficiaryId was null or undefined when calling v1SelfWalletBeneficiariesBeneficiaryIdDelete.");
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/wallet/beneficiaries/{beneficiaryId}".replace("{".concat("beneficiaryId", "}"), encodeURIComponent(String(a.beneficiaryId))),
                                    schemaPath: "/v1/self/wallet/beneficiaries/{beneficiaryId}",
                                    method: "DELETE",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiariesBeneficiaryIdDelete = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfWalletBeneficiariesBeneficiaryIdDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiariesGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), void 0 !== a.includeArchived && (d.includeArchived = a.includeArchived), f = {}, [4, this.request({
                                    path: "/v1/self/wallet/beneficiaries",
                                    schemaPath: "/v1/self/wallet/beneficiaries",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return x(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiariesGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfWalletBeneficiariesGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiariesPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/wallet/beneficiaries",
                                    schemaPath: "/v1/self/wallet/beneficiaries",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: y(a.saveBeneficiaryRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiariesPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfWalletBeneficiariesPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiaryEmbeddinginitializePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/self/wallet/beneficiary-embedding:initialize",
                                    schemaPath: "/v1/self/wallet/beneficiary-embedding:initialize",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: q(a.initializeBeneficiaryEmbeddingRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return r(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletBeneficiaryEmbeddinginitializePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfWalletBeneficiaryEmbeddinginitializePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletEarningsEstimateGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorWalletIdUserId && (d["creatorWalletId.userId"] = a.creatorWalletIdUserId), void 0 !== a.creatorWalletIdGroupId && (d["creatorWalletId.groupId"] = a.creatorWalletIdGroupId), f = {}, [4, this.request({
                                    path: "/v1/self/wallet/earnings-estimate",
                                    schemaPath: "/v1/self/wallet/earnings-estimate",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return p(a)
                                })]
                        }
                    })
                })
            }, j.prototype.v1SelfWalletEarningsEstimateGet = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SelfWalletEarningsEstimateGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j.prototype.v1WalletWithdrawalsPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, g, h;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (g = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/wallet/withdrawals",
                                    schemaPath: "/v1/wallet/withdrawals",
                                    method: "POST",
                                    headers: g,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creatorWalletId: f(a.creatorWalletId),
                                            clientIdempotencyKey: a.clientIdempotencyKey,
                                            beneficiaryId: a.beneficiaryId,
                                            amountAttos: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    currency: a.currency,
                                                    units: a.units,
                                                    attos: a.attos
                                                }
                                            }(a.amountAttos)
                                        }
                                    }(a.initiateWithdrawalRequest)
                                }, c)];
                            case 1:
                                return h = e.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        moneyMovementIntentId: (0, b.u)(a, "moneyMovementIntentId") ? a.moneyMovementIntentId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, j.prototype.v1WalletWithdrawalsPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1WalletWithdrawalsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, j
        }(b._);
        a.s(["$", 0, {
            Invalid: "ESTIMATED_ARRIVAL_UNAVAILABLE_REASON_INVALID",
            PayoutsPaused: "ESTIMATED_ARRIVAL_UNAVAILABLE_REASON_PAYOUTS_PAUSED"
        }, "A", 0, {
            Invalid: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_INVALID",
            NotStarted: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_NOT_STARTED",
            Starting: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_STARTING",
            ActionRequired: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_ACTION_REQUIRED",
            InReview: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_IN_REVIEW",
            Clear: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_CLEAR",
            Blocked: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_BLOCKED",
            Expired: "CREATOR_WALLET_SANCTIONS_SCREENING_STATUS_EXPIRED"
        }, "D", 0, {
            Invalid: "AGE_GROUP_INVALID",
            NotVerified: "AGE_GROUP_NOT_VERIFIED",
            Adult: "AGE_GROUP_ADULT",
            Minor: "AGE_GROUP_MINOR",
            Child: "AGE_GROUP_CHILD"
        }, "F", 0, {
            Invalid: "BIRTHDATE_REQUIREMENT_STATUS_INVALID",
            Missing: "BIRTHDATE_REQUIREMENT_STATUS_MISSING",
            Under18: "BIRTHDATE_REQUIREMENT_STATUS_UNDER_18",
            EligibleEditable: "BIRTHDATE_REQUIREMENT_STATUS_ELIGIBLE_EDITABLE",
            EligibleLocked: "BIRTHDATE_REQUIREMENT_STATUS_ELIGIBLE_LOCKED"
        }, "N", 0, A, "P", 0, {
            Invalid: "KYC_PREREQUISITE_INVALID",
            GroupWallet: "KYC_PREREQUISITE_GROUP_WALLET",
            AccountType: "KYC_PREREQUISITE_ACCOUNT_TYPE",
            Age: "KYC_PREREQUISITE_AGE",
            Email: "KYC_PREREQUISITE_EMAIL",
            Terms: "KYC_PREREQUISITE_TERMS",
            SanctionsScreening: "KYC_PREREQUISITE_SANCTIONS_SCREENING"
        }, "X", 0, {
            Invalid: "ANNOUNCED_ONBOARDING_OUTCOME_INVALID",
            RequestedForInformation: "ANNOUNCED_ONBOARDING_OUTCOME_REQUESTED_FOR_INFORMATION",
            WalletOpen: "ANNOUNCED_ONBOARDING_OUTCOME_WALLET_OPEN",
            Rejected: "ANNOUNCED_ONBOARDING_OUTCOME_REJECTED"
        }, "Y", 0, n, "_", 0, {
            Invalid: "CREATOR_TAX_RESTRICTION_STATE_INVALID",
            NotRestricted: "CREATOR_TAX_RESTRICTION_STATE_NOT_RESTRICTED",
            PaymentPaused: "CREATOR_TAX_RESTRICTION_STATE_PAYMENT_PAUSED",
            PaymentBlocked: "CREATOR_TAX_RESTRICTION_STATE_PAYMENT_BLOCKED"
        }, "g", 0, {
            Invalid: "CURRENCY_INVALID",
            Aed: "CURRENCY_AED",
            Afn: "CURRENCY_AFN",
            All: "CURRENCY_ALL",
            Amd: "CURRENCY_AMD",
            Ang: "CURRENCY_ANG",
            Aoa: "CURRENCY_AOA",
            Ars: "CURRENCY_ARS",
            Aud: "CURRENCY_AUD",
            Awg: "CURRENCY_AWG",
            Azn: "CURRENCY_AZN",
            Bam: "CURRENCY_BAM",
            Bbd: "CURRENCY_BBD",
            Bdt: "CURRENCY_BDT",
            Bes: "CURRENCY_BES",
            Bgn: "CURRENCY_BGN",
            Bhd: "CURRENCY_BHD",
            Bif: "CURRENCY_BIF",
            Bmd: "CURRENCY_BMD",
            Bnd: "CURRENCY_BND",
            Bob: "CURRENCY_BOB",
            Bov: "CURRENCY_BOV",
            Brl: "CURRENCY_BRL",
            Bsd: "CURRENCY_BSD",
            Btn: "CURRENCY_BTN",
            Bwp: "CURRENCY_BWP",
            Byn: "CURRENCY_BYN",
            Bzd: "CURRENCY_BZD",
            Cad: "CURRENCY_CAD",
            Cdf: "CURRENCY_CDF",
            Chf: "CURRENCY_CHF",
            Clp: "CURRENCY_CLP",
            Cny: "CURRENCY_CNY",
            Cop: "CURRENCY_COP",
            Crc: "CURRENCY_CRC",
            Cup: "CURRENCY_CUP",
            Cve: "CURRENCY_CVE",
            Czk: "CURRENCY_CZK",
            Djf: "CURRENCY_DJF",
            Dkk: "CURRENCY_DKK",
            Dop: "CURRENCY_DOP",
            Dzd: "CURRENCY_DZD",
            Egp: "CURRENCY_EGP",
            Ern: "CURRENCY_ERN",
            Etb: "CURRENCY_ETB",
            Eur: "CURRENCY_EUR",
            Fjd: "CURRENCY_FJD",
            Fkp: "CURRENCY_FKP",
            Gbp: "CURRENCY_GBP",
            Gel: "CURRENCY_GEL",
            Ghs: "CURRENCY_GHS",
            Gip: "CURRENCY_GIP",
            Gmd: "CURRENCY_GMD",
            Gnf: "CURRENCY_GNF",
            Gtq: "CURRENCY_GTQ",
            Gyd: "CURRENCY_GYD",
            Hkd: "CURRENCY_HKD",
            Hnl: "CURRENCY_HNL",
            Hrk: "CURRENCY_HRK",
            Htg: "CURRENCY_HTG",
            Huf: "CURRENCY_HUF",
            Idr: "CURRENCY_IDR",
            Ils: "CURRENCY_ILS",
            Inr: "CURRENCY_INR",
            Iqd: "CURRENCY_IQD",
            Irr: "CURRENCY_IRR",
            Isk: "CURRENCY_ISK",
            Jmd: "CURRENCY_JMD",
            Jod: "CURRENCY_JOD",
            Jpy: "CURRENCY_JPY",
            Kes: "CURRENCY_KES",
            Kgs: "CURRENCY_KGS",
            Khr: "CURRENCY_KHR",
            Kmf: "CURRENCY_KMF",
            Kpw: "CURRENCY_KPW",
            Krw: "CURRENCY_KRW",
            Kwd: "CURRENCY_KWD",
            Kyd: "CURRENCY_KYD",
            Kzt: "CURRENCY_KZT",
            Lak: "CURRENCY_LAK",
            Lbp: "CURRENCY_LBP",
            Lkr: "CURRENCY_LKR",
            Lrd: "CURRENCY_LRD",
            Lsl: "CURRENCY_LSL",
            Lyd: "CURRENCY_LYD",
            Mad: "CURRENCY_MAD",
            Mdl: "CURRENCY_MDL",
            Mga: "CURRENCY_MGA",
            Mkd: "CURRENCY_MKD",
            Mmk: "CURRENCY_MMK",
            Mnt: "CURRENCY_MNT",
            Mop: "CURRENCY_MOP",
            Mru: "CURRENCY_MRU",
            Mur: "CURRENCY_MUR",
            Mvr: "CURRENCY_MVR",
            Mwk: "CURRENCY_MWK",
            Mxn: "CURRENCY_MXN",
            Mxv: "CURRENCY_MXV",
            Myr: "CURRENCY_MYR",
            Mzn: "CURRENCY_MZN",
            Nad: "CURRENCY_NAD",
            Ngn: "CURRENCY_NGN",
            Nio: "CURRENCY_NIO",
            Nok: "CURRENCY_NOK",
            Npr: "CURRENCY_NPR",
            Nzd: "CURRENCY_NZD",
            Omr: "CURRENCY_OMR",
            Pab: "CURRENCY_PAB",
            Pen: "CURRENCY_PEN",
            Pgk: "CURRENCY_PGK",
            Php: "CURRENCY_PHP",
            Pkr: "CURRENCY_PKR",
            Pln: "CURRENCY_PLN",
            Pyg: "CURRENCY_PYG",
            Qar: "CURRENCY_QAR",
            Ron: "CURRENCY_RON",
            Rsd: "CURRENCY_RSD",
            Rub: "CURRENCY_RUB",
            Rwf: "CURRENCY_RWF",
            Sar: "CURRENCY_SAR",
            Sbd: "CURRENCY_SBD",
            Scr: "CURRENCY_SCR",
            Sdg: "CURRENCY_SDG",
            Sek: "CURRENCY_SEK",
            Sgd: "CURRENCY_SGD",
            Shp: "CURRENCY_SHP",
            Sll: "CURRENCY_SLL",
            Sos: "CURRENCY_SOS",
            Srd: "CURRENCY_SRD",
            Ssp: "CURRENCY_SSP",
            Stn: "CURRENCY_STN",
            Svc: "CURRENCY_SVC",
            Syp: "CURRENCY_SYP",
            Szl: "CURRENCY_SZL",
            Thb: "CURRENCY_THB",
            Tjs: "CURRENCY_TJS",
            Tmt: "CURRENCY_TMT",
            Tnd: "CURRENCY_TND",
            Top: "CURRENCY_TOP",
            Try: "CURRENCY_TRY",
            Ttd: "CURRENCY_TTD",
            Twd: "CURRENCY_TWD",
            Tzs: "CURRENCY_TZS",
            Uah: "CURRENCY_UAH",
            Ugx: "CURRENCY_UGX",
            Usd: "CURRENCY_USD",
            Uyu: "CURRENCY_UYU",
            Uzs: "CURRENCY_UZS",
            Vef: "CURRENCY_VEF",
            Ves: "CURRENCY_VES",
            Vnd: "CURRENCY_VND",
            Vuv: "CURRENCY_VUV",
            Wst: "CURRENCY_WST",
            Xaf: "CURRENCY_XAF",
            Xcd: "CURRENCY_XCD",
            Xof: "CURRENCY_XOF",
            Xpf: "CURRENCY_XPF",
            Yer: "CURRENCY_YER",
            Zar: "CURRENCY_ZAR",
            Zmw: "CURRENCY_ZMW",
            Zwl: "CURRENCY_ZWL",
            Robux: "CURRENCY_ROBUX",
            Offer: "CURRENCY_OFFER"
        }, "m", 0, {
            Invalid: "ONBOARDING_ACCOUNT_TYPE_INVALID",
            SoleProprietor: "ONBOARDING_ACCOUNT_TYPE_SOLE_PROPRIETOR",
            IncorporatedCompany: "ONBOARDING_ACCOUNT_TYPE_INCORPORATED_COMPANY"
        }])
    }, 428993, a => {
        var b = a.i(366157);
        let c = (0, b.f)({
                namespace: "creator-business",
                name: "isRevenueShareAgreementsEnabled",
                defaultValue: !1
            }),
            d = (0, b.f)({
                namespace: "creator-business",
                name: "enableVirtualTransactionsTab",
                defaultValue: !0
            }),
            e = (0, b.f)({
                namespace: "creator-business",
                name: "newCreatorWallets",
                defaultValue: !1
            }),
            f = (0, b.f)({
                namespace: "creator-business",
                name: "newTransactionsFlag",
                defaultValue: !1
            });
        a.s(["E", 0, e, "K", 0, f, "O", 0, d, "p", 0, c])
    }, 762916, a => {
        var b = a.i(60584),
            c = a.i(228096),
            d = a.i(910272),
            e = a.i(785517),
            f = a.i(643766);
        let g = (0, f.createContext)(null);

        function h() {
            let a = (0, f.useContext)(g);
            if (!a) throw Error("No Creator Wallets client found. Wrap this tree in <CreatorWalletsProvider client={createCreatorWalletsClient(...)}>.");
            return a
        }

        function i(a, b) {
            return async function() {
                for (var c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                await a(), await (null == b ? void 0 : b(...d))
            }
        }
        let j = {
            all: ["creatorWallets"],
            onboardingState: a => ["creatorWallets", "onboardingState", null != a ? a : "self"],
            onboardingRequirements: () => ["creatorWallets", "onboardingRequirements", "self"],
            sanctionsScreening: () => ["creatorWallets", "sanctionsScreening", "self"],
            taxRestrictionState: () => ["creatorWallets", "taxRestrictionState", "self"],
            walletBalance: a => ["creatorWallets", "walletBalance", null != a ? a : "self"],
            walletEarningsEstimate: a => ["creatorWallets", "walletEarningsEstimate", null != a ? a : "self"],
            robuxBalance: (a, b) => ["creatorWallets", "robuxBalance", a, b],
            beneficiaries: function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return b ? ["creatorWallets", "beneficiaries", null != a ? a : "self", "includeArchived"] : ["creatorWallets", "beneficiaries", null != a ? a : "self"]
            }
        };
        a.s(["C", 0, function(a) {
            let {
                client: b,
                children: c
            } = a;
            return (0, e.jsx)(g.Provider, {
                value: b,
                children: c
            })
        }, "a", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: a => d.acceptOnboardingTerms(a),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "b", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.acknowledgeOnboardingStatus(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.all
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "c", 0, j, "d", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.archiveBeneficiary(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.beneficiaries(g)
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "e", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.beneficiaries(e),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.listBeneficiaries(e, {
                        signal: b
                    })
                },
                ...b
            })
        }, "f", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: () => d.deleteOnboardingDraft(),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "g", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeBeneficiaryEmbedding(a, e),
                ...c
            })
        }, "h", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeKycEmbedding(a, e),
                ...c
            })
        }, "i", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeKycRfiEmbedding(a, e),
                ...c
            })
        }, "j", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.initiateWithdrawal(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.walletBalance(g)
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "k", 0, function(a) {
            let b = h();
            return (0, d.f)({
                queryKey: j.onboardingRequirements(),
                queryFn: a => {
                    let {
                        signal: c
                    } = a;
                    return b.getOnboardingRequirements({
                        signal: c
                    })
                },
                ...a
            })
        }, "l", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.onboardingState(e),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.getOnboardingState(e, {
                        signal: b
                    })
                },
                ...b
            })
        }, "m", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.saveBeneficiary(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.beneficiaries(g)
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "n", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: a => d.selectOnboardingAccountType(a),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "o", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.walletBalance(e),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.getWalletBalance(e, {
                        signal: b
                    })
                },
                ...b
            })
        }, "p", 0, function(a) {
            var b, c;
            return null != (b = null != (c = a.isPending) ? c : a.isLoading) && b
        }, "q", 0, function(a) {
            let c = h();
            return (0, b.f)({
                mutationFn: () => c.initializeSanctionsScreeningEmbedding(),
                ...a
            })
        }, "r", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: async a => {
                    let b = await d.optOutTaxRestrictionCase(a);
                    return e.setQueryData(j.taxRestrictionState(), b), b
                },
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.all
                }), null == a ? void 0 : a.onSuccess),
                onError: i(() => e.invalidateQueries({
                    queryKey: j.taxRestrictionState()
                }), null == a ? void 0 : a.onError)
            })
        }, "s", 0, function(a) {
            let b = h();
            return (0, d.f)({
                queryKey: j.sanctionsScreening(),
                queryFn: a => {
                    let {
                        signal: c
                    } = a;
                    return b.getSanctionsScreening({
                        signal: c
                    })
                },
                ...a
            })
        }, "t", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: () => d.startSanctionsScreening(),
                onSuccess: i(() => Promise.all([e.invalidateQueries({
                    queryKey: j.sanctionsScreening()
                }), e.invalidateQueries({
                    queryKey: j.onboardingRequirements()
                })]), null == a ? void 0 : a.onSuccess)
            })
        }, "v", 0, function(a) {
            let b = h();
            return (0, d.f)({
                queryKey: j.taxRestrictionState(),
                queryFn: a => {
                    let {
                        signal: c
                    } = a;
                    return b.getTaxRestrictionState({
                        signal: c
                    })
                },
                ...a
            })
        }])
    }]);
})()

//# debugId=7e8e5893-99a9-64c7-1e8c-951733a0c568
//# sourceMappingURL=456nby-aw2oq2.js.map