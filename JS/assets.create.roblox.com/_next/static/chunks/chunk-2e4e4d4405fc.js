;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "30c94b0c-d8fe-d404-4700-10c563981554")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 255382, 735018, a => {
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
        return null == a ? a : {
            status: (0, b.u)(a, "status") ? a.status : void 0
        }
    }

    function h(a) {
        var c;
        return null == (c = a) ? c : {
            typeUrl: (0, b.u)(c, "typeUrl") ? c.typeUrl : void 0,
            value: (0, b.u)(c, "value") ? c.value : void 0
        }
    }

    function i(a) {
        if (void 0 !== a) return null === a ? null : {
            assetId: a.assetId
        }
    }

    function j(a) {
        return a
    }

    function k(a) {
        if (void 0 !== a) return null === a ? null : {
            assetId: a.assetId,
            grantToDependencies: a.grantToDependencies,
            parentVersionNumber: a.parentVersionNumber
        }
    }

    function l(a, c) {
        return null == a ? a : {
            requestId: (0, b.u)(a, "requestId") ? a.requestId : void 0,
            status: (0, b.u)(a, "status") ? a.status : void 0
        }
    }

    function m(a) {
        var c;
        return null == (c = a) ? c : {
            requestId: (0, b.u)(c, "requestId") ? c.requestId : void 0,
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            assetName: (0, b.u)(c, "assetName") ? c.assetName : void 0,
            requesterCreatorType: (0, b.u)(c, "requesterCreatorType") ? c.requesterCreatorType : void 0,
            requesterId: (0, b.u)(c, "requesterId") ? c.requesterId : void 0,
            ownerCreatorType: (0, b.u)(c, "ownerCreatorType") ? c.ownerCreatorType : void 0,
            ownerCreatorId: (0, b.u)(c, "ownerCreatorId") ? c.ownerCreatorId : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0,
            createdAt: (0, b.u)(c, "createdAt") ? new Date(c.createdAt) : void 0,
            expiresAt: (0, b.u)(c, "expiresAt") ? null === c.expiresAt ? null : new Date(c.expiresAt) : void 0
        }
    }

    function n(a) {
        if (void 0 !== a) return null === a ? null : {
            subject: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    subjectType: a.subjectType,
                    subjectId: a.subjectId
                }
            }(a.subject),
            action: a.action,
            assetId: a.assetId,
            enableDeepAccessCheck: a.enableDeepAccessCheck
        }
    }

    function o(a) {
        if (void 0 !== a) return null === a ? null : {
            assetId: a.assetId
        }
    }

    function p(a) {
        if (void 0 !== a) return null === a ? null : {
            subjectType: a.subjectType,
            subjectId: a.subjectId,
            action: a.action
        }
    }

    function q(a) {
        if (void 0 !== a) return null === a ? null : {
            requests: void 0 === a.requests ? void 0 : null === a.requests ? null : a.requests.map(p),
            grantToDependencies: a.grantToDependencies,
            parentVersionNumber: a.parentVersionNumber,
            enableDeepAccessCheck: a.enableDeepAccessCheck
        }
    }

    function r(a) {
        if (void 0 !== a) return null === a ? null : {
            createAssetsAsRestricted: a.createAssetsAsRestricted,
            createAssetsAsDraft: a.createAssetsAsDraft
        }
    }

    function s(a) {
        var c;
        return null == (c = a) ? c : {
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            code: (0, b.u)(c, "code") ? c.code : void 0
        }
    }

    function t(a) {
        var c;
        return null == (c = a) ? c : {
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            requestId: (0, b.u)(c, "requestId") ? c.requestId : void 0,
            status: (0, b.u)(c, "status") ? c.status : void 0
        }
    }

    function u(a) {
        var c, d;
        return null == (c = a) ? c : {
            value: (0, b.u)(c, "value") ? null == (d = c.value) ? d : {
                status: (0, b.u)(d, "status") ? d.status : void 0
            } : void 0,
            error: (0, b.u)(c, "error") ? c.error : void 0
        }
    }

    function v(a) {
        var c, d;
        return null == (c = a) ? c : {
            value: (0, b.u)(c, "value") ? null == (d = c.value) ? d : {
                isOpenUse: (0, b.u)(d, "isOpenUse") ? d.isOpenUse : void 0
            } : void 0,
            error: (0, b.u)(c, "error") ? c.error : void 0
        }
    }

    function w(a) {
        var c;
        return null == (c = a) ? c : {
            parentAssetId: (0, b.u)(c, "parentAssetId") ? c.parentAssetId : void 0,
            grantedDependentAssetIds: (0, b.u)(c, "grantedDependentAssetIds") ? c.grantedDependentAssetIds : void 0
        }
    }

    function x(a) {
        var c;
        return null == (c = a) ? c : {
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            code: (0, b.u)(c, "code") ? c.code : void 0
        }
    }

    function y(a) {
        var c;
        return null == (c = a) ? c : {
            action: (0, b.u)(c, "action") ? c.action : void 0,
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            error: (0, b.u)(c, "error") ? c.error : void 0
        }
    }

    function z(a, c) {
        return null == a ? a : {
            creatorType: (0, b.u)(a, "creatorType") ? a.creatorType : void 0,
            creatorId: (0, b.u)(a, "creatorId") ? a.creatorId : void 0,
            createAssetsAsRestricted: (0, b.u)(a, "createAssetsAsRestricted") ? a.createAssetsAsRestricted : void 0,
            createAssetsAsDraft: (0, b.u)(a, "createAssetsAsDraft") ? a.createAssetsAsDraft : void 0
        }
    }

    function A(a) {
        var c, d;
        return null == (c = a) ? c : {
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0,
            assetName: (0, b.u)(c, "assetName") ? c.assetName : void 0,
            assetType: (0, b.u)(c, "assetType") ? c.assetType : void 0,
            accessStatus: (0, b.u)(c, "accessStatus") ? c.accessStatus : void 0,
            creator: (0, b.u)(c, "creator") ? null == (d = c.creator) ? d : {
                type: (0, b.u)(d, "type") ? d.type : void 0,
                id: (0, b.u)(d, "id") ? d.id : void 0
            } : void 0
        }
    }

    function B(a) {
        var c;
        return null == (c = a) ? c : {
            action: (0, b.u)(c, "action") ? c.action : void 0,
            subjectId: (0, b.u)(c, "subjectId") ? c.subjectId : void 0,
            subjectType: (0, b.u)(c, "subjectType") ? c.subjectType : void 0,
            permissionLevel: (0, b.u)(c, "permissionLevel") ? c.permissionLevel : void 0,
            permissionSource: (0, b.u)(c, "permissionSource") ? c.permissionSource : void 0
        }
    }

    function C(a, c) {
        return null == a ? a : {
            isEligible: (0, b.u)(a, "isEligible") ? a.isEligible : void 0
        }
    }

    function D(a, c) {
        return null == a ? a : {
            requests: (0, b.u)(a, "requests") ? null === a.requests ? null : a.requests.map(m) : void 0,
            nextCursor: (0, b.u)(a, "nextCursor") ? a.nextCursor : void 0
        }
    }

    function E(a) {
        var c;
        return null == (c = a) ? c : {
            action: (0, b.u)(c, "action") ? c.action : void 0,
            assetId: (0, b.u)(c, "assetId") ? c.assetId : void 0
        }
    }
    var F = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.assetPermissionRequestsApproveAssetPermissionRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.requestId || void 0 === a.requestId) throw new b.w("requestId", "Required parameter requestParameters.requestId was null or undefined when calling assetPermissionRequestsApproveAssetPermissionRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/asset-permission-requests/{requestId}:approve".replace("{".concat("requestId", "}"), encodeURIComponent(String(a.requestId))),
                                    schemaPath: "/v1/asset-permission-requests/{requestId}:approve",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return l(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsApproveAssetPermissionRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionRequestsApproveAssetPermissionRequestRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsBatchRequestAccessRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/permissions:batchRequestAccess",
                                    schemaPath: "/v1/assets/permissions:batchRequestAccess",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            requests: void 0 === a.requests ? void 0 : null === a.requests ? null : a.requests.map(i)
                                        }
                                    }(a.assetPermissionRequestsBatchRequestAccessRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        requests: (0, b.u)(a, "requests") ? null === a.requests ? null : a.requests.map(t) : void 0,
                                        errors: (0, b.u)(a, "errors") ? null === a.errors ? null : a.errors.map(s) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsBatchRequestAccess = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionRequestsBatchRequestAccessRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsListOwnerAssetPermissionRequestsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.status && (d.status = a.status), void 0 !== a.assetId && (d.assetId = a.assetId), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                    path: "/v1/asset-permission-requests:listByOwner",
                                    schemaPath: "/v1/asset-permission-requests:listByOwner",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return D(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsListOwnerAssetPermissionRequests = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionRequestsListOwnerAssetPermissionRequestsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsListRequesterAssetPermissionRequestsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.status && (d.status = a.status), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                    path: "/v1/asset-permission-requests:listByRequester",
                                    schemaPath: "/v1/asset-permission-requests:listByRequester",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return D(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsListRequesterAssetPermissionRequests = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionRequestsListRequesterAssetPermissionRequestsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsRejectAssetPermissionRequestRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.requestId || void 0 === a.requestId) throw new b.w("requestId", "Required parameter requestParameters.requestId was null or undefined when calling assetPermissionRequestsRejectAssetPermissionRequest.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/asset-permission-requests/{requestId}:reject".replace("{".concat("requestId", "}"), encodeURIComponent(String(a.requestId))),
                                    schemaPath: "/v1/asset-permission-requests/{requestId}:reject",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return l(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionRequestsRejectAssetPermissionRequest = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionRequestsRejectAssetPermissionRequestRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._),
        G = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.assetPermissionsBatchCheckAssetPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/check-permissions",
                                    schemaPath: "/v1/assets/check-permissions",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            requests: void 0 === a.requests ? void 0 : null === a.requests ? null : a.requests.map(n)
                                        }
                                    }(a.assetPermissionsBatchCheckAssetPermissionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(u) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsBatchCheckAssetPermissions = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsBatchCheckAssetPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsBatchGetAssetAccessPropertiesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/access-properties",
                                    schemaPath: "/v1/assets/access-properties",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            requests: void 0 === a.requests ? void 0 : null === a.requests ? null : a.requests.map(o)
                                        }
                                    }(a.assetPermissionsBatchGetAssetAccessPropertiesRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(v) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsBatchGetAssetAccessProperties = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsBatchGetAssetAccessPropertiesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsBatchGrantPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/permissions",
                                    schemaPath: "/v1/assets/permissions",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            subjectType: a.subjectType,
                                            subjectId: a.subjectId,
                                            action: a.action,
                                            assetIds: a.assetIds,
                                            enableDeepAccessCheck: a.enableDeepAccessCheck,
                                            requests: void 0 === a.requests ? void 0 : null === a.requests ? null : a.requests.map(k)
                                        }
                                    }(a.assetPermissionsBatchGrantPermissionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        successAssetIds: (0, b.u)(a, "successAssetIds") ? a.successAssetIds : void 0,
                                        dependenciesGrantResults: (0, b.u)(a, "dependenciesGrantResults") ? null === a.dependenciesGrantResults ? null : a.dependenciesGrantResults.map(w) : void 0,
                                        errors: (0, b.u)(a, "errors") ? null === a.errors ? null : a.errors.map(x) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsBatchGrantPermissions = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsBatchGrantPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsCheckActionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/check-actions",
                                    schemaPath: "/v1/assets/check-actions",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            actions: void 0 === a.actions ? void 0 : null === a.actions ? null : a.actions.map(j),
                                            assetIds: a.assetIds
                                        }
                                    }(a.assetPermissionsCheckActionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.assetPermissionsCheckActions = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsCheckActionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsCopyAssetPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling assetPermissionsCopyAssetPermissions.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/universes/{universeId}/permissions:copyInto".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/permissions:copyInto",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            sourceUniverseId: a.sourceUniverseId
                                        }
                                    }(a.assetPermissionsCopyAssetPermissionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        operationId: (0, b.u)(a, "operationId") ? a.operationId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsCopyAssetPermissions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsCopyAssetPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetActionGatingStatusRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetPermissionsGetActionGatingStatus.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/eligibility-status".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/eligibility-status",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return null == a ? a : {
                                        canBeDistributedOnStore: (0, b.u)(a, "CanBeDistributedOnStore") ? g(a.CanBeDistributedOnStore) : void 0,
                                        canBeShared: (0, b.u)(a, "CanBeShared") ? g(a.CanBeShared) : void 0,
                                        canBeSetToOpenUse: (0, b.u)(a, "CanBeSetToOpenUse") ? g(a.CanBeSetToOpenUse) : void 0,
                                        metadataState: (0, b.u)(a, "MetadataState") ? a.MetadataState : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetActionGatingStatus = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetActionGatingStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetAssetDependenciesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetPermissionsGetAssetDependencies.");
                                return d = {}, void 0 !== a.versionNumber && (d.versionNumber = a.versionNumber), void 0 !== a.dependenciesDegree && (d.dependenciesDegree = a.dependenciesDegree), void 0 !== a.includeAccessStatus && (d.includeAccessStatus = a.includeAccessStatus), void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.returnCountOnly && (d.returnCountOnly = a.returnCountOnly), e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/dependencies".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/dependencies",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(A) : void 0,
                                        hasMore: (0, b.u)(a, "hasMore") ? a.hasMore : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
                                        dependenciesCount: (0, b.u)(a, "dependenciesCount") ? a.dependenciesCount : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetAssetDependencies = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetAssetDependenciesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetAssetPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetPermissionsGetAssetPermissions.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/assets/{assetId}/permissions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/permissions",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(B) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetAssetPermissions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetAssetPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetGroupSettingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling assetPermissionsGetGroupSettings.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/groups/{groupId}/settings".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/settings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetGroupSettings = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetGroupSettingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetIsGroupEligibleForBetaRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling assetPermissionsGetIsGroupEligibleForBeta.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/is-group-eligible-for-beta/{groupId}".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/is-group-eligible-for-beta/{groupId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return C(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetIsGroupEligibleForBeta = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetIsGroupEligibleForBetaRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetIsUserEligibleForBetaRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling assetPermissionsGetIsUserEligibleForBeta.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/is-user-eligible-for-beta/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v1/is-user-eligible-for-beta/{userId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return C(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetIsUserEligibleForBeta = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetIsUserEligibleForBetaRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetOperationStatusRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.operationId || void 0 === a.operationId) throw new b.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling assetPermissionsGetOperationStatus.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}".replace("{".concat("operationId", "}"), encodeURIComponent(String(a.operationId))),
                                    schemaPath: "/v1/operations/{operationId}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    var c, d;
                                    return null == a ? a : {
                                        path: (0, b.u)(a, "path") ? a.path : void 0,
                                        operationId: (0, b.u)(a, "operationId") ? a.operationId : void 0,
                                        done: (0, b.u)(a, "done") ? a.done : void 0,
                                        error: (0, b.u)(a, "error") ? null == (c = a.error) ? c : {
                                            code: (0, b.u)(c, "code") ? c.code : void 0,
                                            message: (0, b.u)(c, "message") ? c.message : void 0,
                                            details: (0, b.u)(c, "details") ? null === c.details ? null : c.details.map(h) : void 0
                                        } : void 0,
                                        response: (0, b.u)(a, "response") ? null == (d = a.response) ? d : {
                                            errors: (0, b.u)(d, "errors") ? null === d.errors ? null : d.errors.map(y) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetOperationStatus = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetOperationStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetUserSettingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling assetPermissionsGetUserSettings.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/users/{userId}/settings".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v1/users/{userId}/settings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGetUserSettings = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGetUserSettingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGrantAssetPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetPermissionsGrantAssetPermissions.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/{assetId}/permissions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/permissions",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: q(a.assetPermissionsRevokeAssetPermissionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, c.prototype.assetPermissionsGrantAssetPermissions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsGrantAssetPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsListUniverseAssetPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling assetPermissionsListUniverseAssetPermissions.");
                                return d = {}, void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/assets".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/assets",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(E) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsListUniverseAssetPermissions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsListUniverseAssetPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsRevokeAssetPermissionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling assetPermissionsRevokeAssetPermissions.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/assets/{assetId}/permissions".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                    schemaPath: "/v1/assets/{assetId}/permissions",
                                    method: "DELETE",
                                    headers: e,
                                    query: d,
                                    body: q(a.assetPermissionsRevokeAssetPermissionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, c.prototype.assetPermissionsRevokeAssetPermissions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsRevokeAssetPermissionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsUpdateGroupSettingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.groupId || void 0 === a.groupId) throw new b.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling assetPermissionsUpdateGroupSettings.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/groups/{groupId}/settings".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                    schemaPath: "/v1/groups/{groupId}/settings",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: r(a.assetPermissionsUpdateUserSettingsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsUpdateGroupSettings = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsUpdateGroupSettingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.assetPermissionsUpdateUserSettingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling assetPermissionsUpdateUserSettings.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/users/{userId}/settings".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v1/users/{userId}/settings",
                                    method: "PATCH",
                                    headers: e,
                                    query: d,
                                    body: r(a.assetPermissionsUpdateUserSettingsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return z(a)
                                })]
                        }
                    })
                })
            }, c.prototype.assetPermissionsUpdateUserSettings = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.assetPermissionsUpdateUserSettingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._);
    a.s(["$", 0, {
        Invalid: "Invalid",
        User: "User",
        Group: "Group",
        GroupRoleset: "GroupRoleset",
        All: "All",
        Universe: "Universe"
    }, "J", 0, F, "V", 0, {
        Invalid: "Invalid",
        User: "User",
        Group: "Group"
    }, "W", 0, {
        UnknownError: "UnknownError",
        HasPermission: "HasPermission",
        NoPermission: "NoPermission",
        AssetNotFound: "AssetNotFound"
    }, "X", 0, {
        Invalid: "Invalid",
        Edit: "Edit",
        Download: "Download",
        Use: "Use",
        CopyFromRcc: "CopyFromRcc",
        UpdateFromRcc: "UpdateFromRcc"
    }, "_", 0, {
        Invalid: "Invalid",
        Edit: "Edit",
        Use: "Use",
        Download: "Download",
        CreateAssetVersion: "CreateAssetVersion",
        UpdateAssetText: "UpdateAssetText",
        GrantAssetPermissions: "GrantAssetPermissions",
        CreateAssetFromAsset: "CreateAssetFromAsset",
        CopyFromRcc: "CopyFromRcc",
        UpdateFromRcc: "UpdateFromRcc"
    }, "p", 0, {
        UnknownError: "UnknownError",
        InvalidRequest: "InvalidRequest",
        AssetNotFound: "AssetNotFound",
        CannotManageAsset: "CannotManageAsset",
        PublicAssetCannotBeGrantedTo: "PublicAssetCannotBeGrantedTo",
        CannotManageSubject: "CannotManageSubject",
        SubjectNotFound: "SubjectNotFound",
        AssetTypeNotEnabled: "AssetTypeNotEnabled",
        PermissionLimitReached: "PermissionLimitReached",
        NotRequestable: "NotRequestable",
        RequesterNotConnected: "RequesterNotConnected",
        AlreadyPending: "AlreadyPending",
        AlreadyHasAccess: "AlreadyHasAccess",
        RequestNotFound: "RequestNotFound",
        InvalidRequestStatus: "InvalidRequestStatus",
        RateLimited: "RateLimited",
        CallerNotOwner: "CallerNotOwner",
        BatchSizeLimitExceeded: "BatchSizeLimitExceeded"
    }, "s", 0, {
        Invalid: "Invalid",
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
        Screenshot: "Screenshot"
    }, "u", 0, G, "x", 0, {
        Restricted: "Restricted",
        OpenUse: "OpenUse"
    }], 735018);
    let H = (0, a.i(272593).f)("asset-permissions-api", "bedev2"),
        I = new G(H),
        J = new F(H);
    a.s(["f", 0, {
        async batchCheckAssetPermissions(a) {
            let b = {
                requests: a.map(a => ({
                    action: a.permissionType,
                    assetId: a.assetId,
                    subject: {
                        subjectId: a.subjectId,
                        subjectType: a.subject
                    }
                }))
            };
            return (await I.assetPermissionsBatchCheckAssetPermissions({
                assetPermissionsBatchCheckAssetPermissionsRequest: b
            })).results
        },
        async getAssetDependencies(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                c = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
            return await I.assetPermissionsGetAssetDependencies({
                assetId: a,
                includeAccessStatus: b,
                returnCountOnly: c
            })
        },
        getAssetEligibilityStatus: async a => await I.assetPermissionsGetActionGatingStatus({
            assetId: a
        }),
        getAssetPermissions: async a => (await I.assetPermissionsGetAssetPermissions({
            assetId: a
        })).results,
        grantAssetPermissions(a, b, c, d, e) {
            let f = {
                assetId: a
            };
            return b && (f.assetPermissionsRevokeAssetPermissionsRequest = {
                requests: b,
                grantToDependencies: c,
                parentVersionNumber: d,
                enableDeepAccessCheck: e
            }), I.assetPermissionsGrantAssetPermissions(f)
        },
        listUniverseAssetPermissions: (a, b, c) => I.assetPermissionsListUniverseAssetPermissions({
            universeId: a,
            maxPageSize: b,
            pageToken: c
        }),
        batchGrantAssetPermissions: (a, b, c, d, e) => I.assetPermissionsBatchGrantPermissions({
            assetPermissionsBatchGrantPermissionsRequest: {
                requests: a,
                enableDeepAccessCheck: b,
                subjectId: d,
                subjectType: c,
                action: e
            }
        }),
        revokeAssetPermissions(a, b) {
            let c = {
                assetId: a
            };
            return b && (c.assetPermissionsRevokeAssetPermissionsRequest = {
                requests: b
            }), I.assetPermissionsRevokeAssetPermissions(c)
        },
        getUserPermissionSettings: async a => await I.assetPermissionsGetUserSettings({
            userId: a
        }),
        getGroupPermissionSettings: async a => await I.assetPermissionsGetGroupSettings({
            groupId: a
        }),
        updateUserPermissionSettings: async (a, b) => I.assetPermissionsUpdateUserSettings({
            userId: a,
            assetPermissionsUpdateUserSettingsRequest: b
        }),
        updateGroupPermissionSettings: async (a, b) => I.assetPermissionsUpdateGroupSettings({
            groupId: a,
            assetPermissionsUpdateUserSettingsRequest: b
        }),
        batchGetAssetAccessProperties: async a => await I.assetPermissionsBatchGetAssetAccessProperties({
            assetPermissionsBatchGetAssetAccessPropertiesRequest: {
                requests: a
            }
        }),
        listOwnerAssetPermissionRequests() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
            return J.assetPermissionRequestsListOwnerAssetPermissionRequests(a)
        },
        listRequesterAssetPermissionRequests() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
            return J.assetPermissionRequestsListRequesterAssetPermissionRequests(a)
        },
        approveAssetPermissionRequest: a => J.assetPermissionRequestsApproveAssetPermissionRequest({
            requestId: a
        }),
        rejectAssetPermissionRequest: a => J.assetPermissionRequestsRejectAssetPermissionRequest({
            requestId: a
        })
    }], 255382)
}]);

//# debugId=30c94b0c-d8fe-d404-4700-10c563981554
//# sourceMappingURL=2jp43abuehq87.js.map