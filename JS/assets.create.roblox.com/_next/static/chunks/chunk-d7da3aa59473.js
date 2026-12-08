;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d9dc061b-c818-e8f4-9b0b-6700e642deca")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 338653, 441879, a => {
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

    function g(a, b) {
        return null == a ? a : {
            universeId: a.universeId,
            universeName: a.universeName,
            rootPlaceId: a.rootPlaceId
        }
    }

    function h(a) {
        var c;
        return null == (c = a) ? c : {
            campaignName: c.campaignName,
            linkId: c.linkId,
            linkType: c.linkType,
            createdUtc: new Date(c.createdUtc),
            updatedUtc: new Date(c.updatedUtc),
            universe: (0, b.u)(c, "universe") ? g(c.universe) : void 0,
            referralCode: c.referralCode,
            referralCodeType: c.referralCodeType,
            launchData: (0, b.u)(c, "launchData") ? c.launchData : void 0,
            creatorKey: (0, b.u)(c, "creatorKey") ? c.creatorKey : void 0,
            creatorType: (0, b.u)(c, "creatorType") ? c.creatorType : void 0,
            fallbackType: (0, b.u)(c, "fallbackType") ? c.fallbackType : void 0
        }
    }

    function i(a) {
        if (void 0 !== a) return null === a ? null : {
            universeId: a.universeId,
            campaignName: a.campaignName,
            launchData: a.launchData,
            fallbackType: a.fallbackType
        }
    }

    function j(a) {
        if (void 0 !== a) return null === a ? null : {
            linkId: a.linkId,
            universeId: a.universeId,
            launchData: a.launchData,
            newOwnerId: a.newOwnerId,
            newOwnerType: a.newOwnerType,
            fallbackType: a.fallbackType
        }
    }

    function k(a, c) {
        return null == a ? a : {
            campaignName: a.campaignName,
            linkId: a.linkId,
            linkType: a.linkType,
            createdUtc: new Date(a.createdUtc),
            updatedUtc: new Date(a.updatedUtc),
            universe: (0, b.u)(a, "universe") ? g(a.universe) : void 0,
            referralCode: a.referralCode,
            referralCodeType: a.referralCodeType,
            launchData: (0, b.u)(a, "launchData") ? a.launchData : void 0,
            creatorKey: (0, b.u)(a, "creatorKey") ? a.creatorKey : void 0,
            creatorType: (0, b.u)(a, "creatorType") ? a.creatorType : void 0,
            fallbackType: (0, b.u)(a, "fallbackType") ? a.fallbackType : void 0
        }
    }

    function l(a, b) {
        return null == a ? a : {
            affiliateLink: k(a.affiliateLink)
        }
    }

    function m(a) {
        if (void 0 !== a) return null === a ? null : {
            creatorId: a.creatorId,
            creatorType: a.creatorType
        }
    }

    function n(a, c) {
        return null == a ? a : {
            experienceEventId: (0, b.u)(a, "experienceEventId") ? a.experienceEventId : void 0,
            launchData: (0, b.u)(a, "launchData") ? a.launchData : void 0
        }
    }

    function o(a, b) {
        return null == a ? a : {
            isEligibleToCreate: a.isEligibleToCreate,
            isAllowedToCreateForAnyExperience: a.isAllowedToCreateForAnyExperience
        }
    }

    function p(a) {
        return a
    }

    function q(a, c) {
        return null == a ? a : {
            affiliateLinks: a.affiliateLinks.map(h),
            totalCount: a.totalCount,
            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
        }
    }

    function r(a, b) {
        return null == a ? a : {
            affiliateLink: k(a.affiliateLink)
        }
    }
    var s = function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        return d(c, a), c.prototype.affiliateLinksCreateAffiliateLinkByGroupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling affiliateLinksCreateAffiliateLinkByGroup.");
                            if (null === a.affiliateLinksCreateAffiliateLinkByUserRequest || void 0 === a.affiliateLinksCreateAffiliateLinkByUserRequest) throw new b.w("affiliateLinksCreateAffiliateLinkByUserRequest", "Required parameter requestParameters.affiliateLinksCreateAffiliateLinkByUserRequest was null or undefined when calling affiliateLinksCreateAffiliateLinkByGroup.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/groups/{groupId}/links".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                schemaPath: "/v1/groups/{groupId}/links",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: i(a.affiliateLinksCreateAffiliateLinkByUserRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return l(a)
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksCreateAffiliateLinkByGroup = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksCreateAffiliateLinkByGroupRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksCreateAffiliateLinkByUserRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.affiliateLinksCreateAffiliateLinkByUserRequest || void 0 === a.affiliateLinksCreateAffiliateLinkByUserRequest) throw new b.w("affiliateLinksCreateAffiliateLinkByUserRequest", "Required parameter requestParameters.affiliateLinksCreateAffiliateLinkByUserRequest was null or undefined when calling affiliateLinksCreateAffiliateLinkByUser.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/links",
                                schemaPath: "/v1/links",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: i(a.affiliateLinksCreateAffiliateLinkByUserRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return l(a)
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksCreateAffiliateLinkByUser = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksCreateAffiliateLinkByUserRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetCreatorMetadataByGroupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling affiliateLinksGetCreatorMetadataByGroup.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/groups/{groupId}/links/metadata".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                schemaPath: "/v1/groups/{groupId}/links/metadata",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return o(a)
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetCreatorMetadataByGroup = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksGetCreatorMetadataByGroupRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetCreatorMetadataByUserRaw = function(a) {
            return e(this, void 0, void 0, function() {
                var c, d, e;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/links/metadata",
                                schemaPath: "/v1/links/metadata",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return e = f.sent(), [2, new b.H(e, function(a) {
                                return o(a)
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetCreatorMetadataByUser = function(a) {
            return e(this, void 0, void 0, function() {
                return f(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.affiliateLinksGetCreatorMetadataByUserRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetEligibilityByGroupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling affiliateLinksGetEligibilityByGroup.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/groups/{groupId}/eligibility".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                schemaPath: "/v1/groups/{groupId}/eligibility",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    isEligible: a.IsEligible
                                }
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetEligibilityByGroup = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksGetEligibilityByGroupRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetRequirementsByUserRaw = function(a) {
            return e(this, void 0, void 0, function() {
                var c, d, e;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/links/requirements",
                                schemaPath: "/v1/links/requirements",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return e = f.sent(), [2, new b.H(e, function(a) {
                                return null == a ? a : {
                                    requirements: a.Requirements.map(p)
                                }
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetRequirementsByUser = function(a) {
            return e(this, void 0, void 0, function() {
                return f(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.affiliateLinksGetRequirementsByUserRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetUniverseEligibilityByIdRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling affiliateLinksGetUniverseEligibilityById.");
                            return d = {}, e = {}, [4, this.request({
                                path: "/v1/universes/{universeId}/eligibility".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                schemaPath: "/v1/universes/{universeId}/eligibility",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    isEligible: a.IsEligible
                                }
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksGetUniverseEligibilityById = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksGetUniverseEligibilityByIdRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksListAffiliateLinksByGroupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling affiliateLinksListAffiliateLinksByGroup.");
                            return d = {}, void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                path: "/v1/groups/{groupId}/links".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                schemaPath: "/v1/groups/{groupId}/links",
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
        }, c.prototype.affiliateLinksListAffiliateLinksByGroup = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksListAffiliateLinksByGroupRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksListAffiliateLinksByUserRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return d = {}, void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                path: "/v1/links",
                                schemaPath: "/v1/links",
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
        }, c.prototype.affiliateLinksListAffiliateLinksByUser = function() {
            return e(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksListAffiliateLinksByUserRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksResolveAffiliateLinkByReferralCodeRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.referralCode || void 0 === a.referralCode) throw new b.w("referralCode", "Required parameter requestParameters.referralCode was null or undefined when calling affiliateLinksResolveAffiliateLinkByReferralCode.");
                            return d = {}, void 0 !== a.referralCode && (d.referralCode = a.referralCode), e = {}, [4, this.request({
                                path: "/v1/links/resolve",
                                schemaPath: "/v1/links/resolve",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    linkId: a.linkId,
                                    linkType: a.linkType,
                                    universeId: (0, b.u)(a, "universeId") ? a.universeId : void 0,
                                    experienceJoinData: (0, b.u)(a, "experienceJoinData") ? n(a.experienceJoinData) : void 0,
                                    joinData: (0, b.u)(a, "joinData") ? n(a.joinData) : void 0,
                                    fallbackType: (0, b.u)(a, "fallbackType") ? a.fallbackType : void 0,
                                    fallbackId: (0, b.u)(a, "fallbackId") ? a.fallbackId : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksResolveAffiliateLinkByReferralCode = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksResolveAffiliateLinkByReferralCodeRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksUpdateAffiliateLinkByGroupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling affiliateLinksUpdateAffiliateLinkByGroup.");
                            if (null === a.affiliateLinksUpdateAffiliateLinkByUserRequest || void 0 === a.affiliateLinksUpdateAffiliateLinkByUserRequest) throw new b.w("affiliateLinksUpdateAffiliateLinkByUserRequest", "Required parameter requestParameters.affiliateLinksUpdateAffiliateLinkByUserRequest was null or undefined when calling affiliateLinksUpdateAffiliateLinkByGroup.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/groups/{groupId}/links".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                schemaPath: "/v1/groups/{groupId}/links",
                                method: "PUT",
                                headers: e,
                                query: d,
                                body: j(a.affiliateLinksUpdateAffiliateLinkByUserRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return r(a)
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksUpdateAffiliateLinkByGroup = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksUpdateAffiliateLinkByGroupRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.affiliateLinksUpdateAffiliateLinkByUserRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.affiliateLinksUpdateAffiliateLinkByUserRequest || void 0 === a.affiliateLinksUpdateAffiliateLinkByUserRequest) throw new b.w("affiliateLinksUpdateAffiliateLinkByUserRequest", "Required parameter requestParameters.affiliateLinksUpdateAffiliateLinkByUserRequest was null or undefined when calling affiliateLinksUpdateAffiliateLinkByUser.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/links",
                                schemaPath: "/v1/links",
                                method: "PUT",
                                headers: e,
                                query: d,
                                body: j(a.affiliateLinksUpdateAffiliateLinkByUserRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return r(a)
                            })]
                    }
                })
            })
        }, c.prototype.affiliateLinksUpdateAffiliateLinkByUser = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.affiliateLinksUpdateAffiliateLinkByUserRaw(a, b)];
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
        d(c, a), c.prototype.eventsAuthenticatedVisitRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.eventsAuthenticatedVisitRequest || void 0 === a.eventsAuthenticatedVisitRequest) throw new b.w("eventsAuthenticatedVisitRequest", "Required parameter requestParameters.eventsAuthenticatedVisitRequest was null or undefined when calling eventsAuthenticatedVisit.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/events/authenticated-visit",
                                schemaPath: "/v1/events/authenticated-visit",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        linkId: a.linkId,
                                        referralUrl: a.referralUrl,
                                        linkType: a.linkType,
                                        userDidLogIn: a.userDidLogIn
                                    }
                                }(a.eventsAuthenticatedVisitRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.eventsAuthenticatedVisit = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.eventsAuthenticatedVisitRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, c.prototype.eventsPostQualifiedSignupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.eventsPostQualifiedSignupRequest || void 0 === a.eventsPostQualifiedSignupRequest) throw new b.w("eventsPostQualifiedSignupRequest", "Required parameter requestParameters.eventsPostQualifiedSignupRequest was null or undefined when calling eventsPostQualifiedSignup.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/events/qualified-signup",
                                schemaPath: "/v1/events/qualified-signup",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        linkId: a.linkId,
                                        referralUrl: a.referralUrl,
                                        linkType: a.linkType
                                    }
                                }(a.eventsPostQualifiedSignupRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.eventsPostQualifiedSignup = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.eventsPostQualifiedSignupRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }
    })(b._),
    function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        d(c, a), c.prototype.internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRequest || void 0 === a.internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRequest) throw new b.w("internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRequest", "Required parameter requestParameters.internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRequest was null or undefined when calling internalAffiliateLinksCreateAffiliateLinkWithCustomCode.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/internal/links/vanity",
                                schemaPath: "/v1/internal/links/vanity",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId,
                                        campaignName: a.campaignName,
                                        creator: m(a.creator),
                                        vanityCode: a.vanityCode,
                                        launchData: a.launchData,
                                        fallbackType: a.fallbackType
                                    }
                                }(a.internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return l(a)
                            })]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksCreateAffiliateLinkWithCustomCode = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalAffiliateLinksCreateAffiliateLinkWithCustomCodeRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksDeleteAffiliateLinkRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.linkId || void 0 === a.linkId) throw new b.w("linkId", "Required parameter requestParameters.linkId was null or undefined when calling internalAffiliateLinksDeleteAffiliateLink.");
                            return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/internal/links/{linkId}".replace("{".concat("linkId", "}"), encodeURIComponent(String(a.linkId))),
                                schemaPath: "/v1/internal/links/{linkId}",
                                method: "DELETE",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksDeleteAffiliateLink = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalAffiliateLinksDeleteAffiliateLinkRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksGetAffiliateLinkForReferralCodeRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.referralCode || void 0 === a.referralCode) throw new b.w("referralCode", "Required parameter requestParameters.referralCode was null or undefined when calling internalAffiliateLinksGetAffiliateLinkForReferralCode.");
                            return d = {}, void 0 !== a.referralCode && (d.referralCode = a.referralCode), e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/internal/links/share",
                                schemaPath: "/v1/internal/links/share",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    linkId: a.linkId,
                                    linkType: a.linkType
                                }
                            })]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksGetAffiliateLinkForReferralCode = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalAffiliateLinksGetAffiliateLinkForReferralCodeRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.referralCode || void 0 === a.referralCode) throw new b.w("referralCode", "Required parameter requestParameters.referralCode was null or undefined when calling internalAffiliateLinksUpdateAffiliateLinkByReferralCode.");
                            if (null === a.internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRequest || void 0 === a.internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRequest) throw new b.w("internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRequest", "Required parameter requestParameters.internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRequest was null or undefined when calling internalAffiliateLinksUpdateAffiliateLinkByReferralCode.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/internal/links/referral-code/{referralCode}".replace("{".concat("referralCode", "}"), encodeURIComponent(String(a.referralCode))),
                                schemaPath: "/v1/internal/links/referral-code/{referralCode}",
                                method: "PATCH",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        universeId: a.universeId,
                                        launchData: a.launchData,
                                        creator: m(a.creator),
                                        fallbackType: a.fallbackType
                                    }
                                }(a.internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return r(a)
                            })]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksUpdateAffiliateLinkByReferralCode = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalAffiliateLinksUpdateAffiliateLinkByReferralCodeRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksUpdateAffiliateLinkReferralCodeRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.linkId || void 0 === a.linkId) throw new b.w("linkId", "Required parameter requestParameters.linkId was null or undefined when calling internalAffiliateLinksUpdateAffiliateLinkReferralCode.");
                            return d = {}, void 0 !== a.linkId && (d.linkId = a.linkId), e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/internal/links",
                                schemaPath: "/v1/internal/links",
                                method: "PUT",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, c.prototype.internalAffiliateLinksUpdateAffiliateLinkReferralCode = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.internalAffiliateLinksUpdateAffiliateLinkReferralCodeRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }
    }(b._),
    function(a) {
        function c() {
            return null !== a && a.apply(this, arguments) || this
        }
        d(c, a), c.prototype.privacyTaskWebhookEraseUserDataRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/erase-user-data",
                                schemaPath: "/v1/erase-user-data",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        privacyTaskId: a.privacyTaskId,
                                        userKey: a.userKey,
                                        userId: a.userId
                                    }
                                }(a.privacyTaskWebhookEraseUserDataRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    state: (0, b.u)(a, "state") ? a.state : void 0
                                }
                            })]
                    }
                })
            })
        }, c.prototype.privacyTaskWebhookEraseUserData = function() {
            return e(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.privacyTaskWebhookEraseUserDataRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }
    }(b._), a.s(["M", 0, s, "q", 0, {
        Restricted: "Restricted",
        Email: "Email",
        Id: "Id",
        UserAgreement: "UserAgreement",
        ModerationStatus: "ModerationStatus",
        Payable: "Payable"
    }, "y", 0, {
        Invalid: "Invalid",
        Profile: "Profile",
        Home: "Home"
    }], 441879);
    let t = new s((0, a.i(272593).f)("affiliate-links", "bedev2"));
    a.s(["L", 0, () => t.affiliateLinksGetRequirementsByUser(), "P", 0, a => {
        let {
            groupId: b,
            ...c
        } = a;
        return t.affiliateLinksUpdateAffiliateLinkByGroup({
            groupId: b,
            affiliateLinksUpdateAffiliateLinkByUserRequest: c
        })
    }, "Q", 0, a => t.affiliateLinksCreateAffiliateLinkByUser({
        affiliateLinksCreateAffiliateLinkByUserRequest: a
    }), "R", 0, a => t.affiliateLinksGetCreatorMetadataByGroup({
        groupId: a
    }), "V", 0, a => {
        let {
            groupId: b,
            ...c
        } = a;
        return t.affiliateLinksCreateAffiliateLinkByGroup({
            groupId: b,
            affiliateLinksCreateAffiliateLinkByUserRequest: c
        })
    }, "Y", 0, a => t.affiliateLinksGetEligibilityByGroup({
        groupId: a
    }), "e", 0, () => t.affiliateLinksGetCreatorMetadataByUser(), "p", 0, a => t.affiliateLinksListAffiliateLinksByUser(a), "q", 0, a => t.affiliateLinksListAffiliateLinksByGroup(a), "x", 0, a => t.affiliateLinksUpdateAffiliateLinkByUser({
        affiliateLinksUpdateAffiliateLinkByUserRequest: a
    }), "y", 0, a => t.affiliateLinksGetUniverseEligibilityById({
        universeId: a
    })], 338653)
}]);

//# debugId=d9dc061b-c818-e8f4-9b0b-6700e642deca
//# sourceMappingURL=1wt_v48llqlbh.js.map