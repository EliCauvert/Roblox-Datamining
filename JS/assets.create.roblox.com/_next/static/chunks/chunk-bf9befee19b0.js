;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "9cf14ec6-047c-9ad2-c2cb-96239b1a7ec7")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 593430, a => {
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

    function g(a, c) {
        return null == a ? a : {
            placeId: (0, b.u)(a, "placeId") ? a.placeId : void 0
        }
    }

    function h(a, c) {
        return null == a ? a : {
            versionNumber: (0, b.u)(a, "versionNumber") ? a.versionNumber : void 0
        }
    }

    function i(a) {
        if (void 0 !== a) return null === a ? null : {
            creatorType: a.creatorType,
            creatorTargetId: a.creatorTargetId
        }
    }

    function j(a) {
        var c;
        return null == (c = a) ? c : {
            placeId: (0, b.u)(c, "placeId") ? c.placeId : void 0,
            placeName: (0, b.u)(c, "placeName") ? c.placeName : void 0,
            universeName: (0, b.u)(c, "universeName") ? c.universeName : void 0,
            isRootPlace: (0, b.u)(c, "isRootPlace") ? c.isRootPlace : void 0,
            universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0
        }
    }

    function k(a) {
        var c;
        return null == (c = a) ? c : {
            creatorTargetId: (0, b.u)(c, "creatorTargetId") ? c.creatorTargetId : void 0,
            creatorType: (0, b.u)(c, "creatorType") ? c.creatorType : void 0,
            code: (0, b.u)(c, "code") ? c.code : void 0,
            message: (0, b.u)(c, "message") ? c.message : void 0
        }
    }

    function l(a) {
        var c, d;
        return null == (c = a) ? c : {
            id: (0, b.u)(c, "id") ? c.id : void 0,
            name: (0, b.u)(c, "name") ? c.name : void 0,
            description: (0, b.u)(c, "description") ? c.description : void 0,
            isArchived: (0, b.u)(c, "isArchived") ? c.isArchived : void 0,
            rootPlaceId: (0, b.u)(c, "rootPlaceId") ? c.rootPlaceId : void 0,
            privacyType: (0, b.u)(c, "privacyType") ? c.privacyType : void 0,
            creatorType: (0, b.u)(c, "creatorType") ? c.creatorType : void 0,
            creatorTargetId: (0, b.u)(c, "creatorTargetId") ? c.creatorTargetId : void 0,
            creatorName: (0, b.u)(c, "creatorName") ? c.creatorName : void 0,
            created: (0, b.u)(c, "created") ? new Date(c.created) : void 0,
            updated: (0, b.u)(c, "updated") ? new Date(c.updated) : void 0,
            isFriendsOnly: (0, b.u)(c, "isFriendsOnly") ? c.isFriendsOnly : void 0,
            isTeamCreateEnabled: (0, b.u)(c, "isTeamCreateEnabled") ? c.isTeamCreateEnabled : void 0,
            hasPublishedVersion: (0, b.u)(c, "hasPublishedVersion") ? c.hasPublishedVersion : void 0,
            audiences: (0, b.u)(c, "audiences") ? c.audiences : void 0,
            reachStatus: (0, b.u)(c, "reachStatus") ? null == (d = c.reachStatus) ? d : {
                chipStatus: (0, b.u)(d, "chipStatus") ? d.chipStatus : void 0,
                iconName: (0, b.u)(d, "iconName") ? d.iconName : void 0,
                translatedStatus: (0, b.u)(d, "translatedStatus") ? d.translatedStatus : void 0,
                variant: (0, b.u)(d, "variant") ? d.variant : void 0
            } : void 0
        }
    }

    function m(a) {
        if (void 0 !== a) return null === a ? null : {
            templatePlaceId: a.templatePlaceId,
            anyLatestVersion: a.anyLatestVersion
        }
    }
    "function" == typeof SuppressedError && SuppressedError;
    var n = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.placesAddPlaceToUniverseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesAddPlaceToUniverse.");
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesAddPlaceToUniverse.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/places/{placeId}/add-place".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/universes/{universeId}/places/{placeId}/add-place",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.placesAddPlaceToUniverse = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesAddPlaceToUniverseRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.placesClearJoinRestrictionsOverridesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesClearJoinRestrictionsOverrides.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/clear-join-restrictions-overrides".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/clear-join-restrictions-overrides",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.placesClearJoinRestrictionsOverrides = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesClearJoinRestrictionsOverridesRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceApiKeyRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesCreatePlaceApiKey.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/apiKey/universes/{universeId}/places".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/apiKey/universes/{universeId}/places",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: m(a.placesCreatePlaceApiKeyRequest)
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return g(a)
                                })]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceApiKey = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesCreatePlaceApiKeyRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceFromPlaceRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesCreatePlaceFromPlace.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                    path: "/v1/places/{placeId}/create".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/create",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            templatePlaceId: a.templatePlaceId,
                                            placeName: a.placeName,
                                            description: a.description
                                        }
                                    }(a.placesCreatePlaceFromPlaceRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        placeId: (0, b.u)(a, "placeId") ? a.placeId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceFromPlace = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesCreatePlaceFromPlaceRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceUserAuthRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, h;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesCreatePlaceUserAuth.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/user/universes/{universeId}/places".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/user/universes/{universeId}/places",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: m(a.placesCreatePlaceApiKeyRequest)
                                }, c)];
                            case 1:
                                return h = f.sent(), [2, new b.H(h, function(a) {
                                    return g(a)
                                })]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceUserAuth = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesCreatePlaceUserAuthRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceVersionApiKeyRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesCreatePlaceVersionApiKey.");
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesCreatePlaceVersionApiKey.");
                                return d = {}, void 0 !== a.versionType && (d.versionType = a.versionType), void 0 !== a.isOldVersionAllowed && (d.isOldVersionAllowed = a.isOldVersionAllowed), void 0 !== a.shouldForceRestart && (d.shouldForceRestart = a.shouldForceRestart), e = {}, [4, this.request({
                                    path: "/v1/apiKey/universe/{universeId}/place/{placeId}/version".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/apiKey/universe/{universeId}/place/{placeId}/version",
                                    method: "POST",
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
            }, c.prototype.placesCreatePlaceVersionApiKey = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesCreatePlaceVersionApiKeyRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesCreatePlaceVersionUserAuthRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesCreatePlaceVersionUserAuth.");
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesCreatePlaceVersionUserAuth.");
                                return d = {}, void 0 !== a.versionType && (d.versionType = a.versionType), void 0 !== a.isOldVersionAllowed && (d.isOldVersionAllowed = a.isOldVersionAllowed), void 0 !== a.shouldForceRestart && (d.shouldForceRestart = a.shouldForceRestart), e = {}, [4, this.request({
                                    path: "/v1/user/universe/{universeId}/place/{placeId}/version".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/user/universe/{universeId}/place/{placeId}/version",
                                    method: "POST",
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
            }, c.prototype.placesCreatePlaceVersionUserAuth = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesCreatePlaceVersionUserAuthRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesCreateUniverseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.groupId && (d.groupId = a.groupId), (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/universes/create",
                                    schemaPath: "/v1/universes/create",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            templatePlaceId: a.templatePlaceId,
                                            isPublish: a.isPublish
                                        }
                                    }(a.placesCreateUniverseRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        universeId: (0, b.u)(a, "universeId") ? a.universeId : void 0,
                                        rootPlaceId: (0, b.u)(a, "rootPlaceId") ? a.rootPlaceId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesCreateUniverse = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesCreateUniverseRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesGetJoinRestrictionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesGetJoinRestrictions.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/join-restrictions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/join-restrictions",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        isSpecificJoinToNonRootPlacesAllowed: (0, b.u)(a, "isSpecificJoinToNonRootPlacesAllowed") ? a.isSpecificJoinToNonRootPlacesAllowed : void 0,
                                        hasPlaceOverrides: (0, b.u)(a, "hasPlaceOverrides") ? a.hasPlaceOverrides : void 0,
                                        placeJoinRestrictionType: (0, b.u)(a, "placeJoinRestrictionType") ? a.placeJoinRestrictionType : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesGetJoinRestrictions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesGetJoinRestrictionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesGetOwnedPlacesByCreationContextRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorTargetId && (d.creatorTargetId = a.creatorTargetId), void 0 !== a.creatorTargetType && (d.creatorTargetType = a.creatorTargetType), void 0 !== a.creationContext && (d.creationContext = a.creationContext), void 0 !== a.universeId && (d.universeId = a.universeId), void 0 !== a.nextPageToken && (d.nextPageToken = a.nextPageToken), void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), e = {}, [4, this.request({
                                    path: "/v2/owned-places-by-creation-context",
                                    schemaPath: "/v2/owned-places-by-creation-context",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        places: (0, b.u)(a, "places") ? null === a.places ? null : a.places.map(j) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesGetOwnedPlacesByCreationContext = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesGetOwnedPlacesByCreationContextRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesGetPlaceJoinRestrictionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesGetPlaceJoinRestrictions.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/join-restrictions".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/join-restrictions",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        isSpecificJoinToNonRootPlacesAllowed: (0, b.u)(a, "isSpecificJoinToNonRootPlacesAllowed") ? a.isSpecificJoinToNonRootPlacesAllowed : void 0,
                                        hasPlaceOverride: (0, b.u)(a, "hasPlaceOverride") ? a.hasPlaceOverride : void 0,
                                        placeJoinRestrictionType: (0, b.u)(a, "placeJoinRestrictionType") ? a.placeJoinRestrictionType : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesGetPlaceJoinRestrictions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesGetPlaceJoinRestrictionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesGetPlacePublishStatusRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesGetPlacePublishStatus.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/publish-status".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/publish-status",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        hasPublishedVersion: (0, b.u)(a, "hasPublishedVersion") ? a.hasPublishedVersion : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesGetPlacePublishStatus = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesGetPlacePublishStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesGetPrivatePlaytesterStatusRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesGetPrivatePlaytesterStatus.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/is-private-playtester".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/is-private-playtester",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        isPlaytester: (0, b.u)(a, "isPlaytester") ? a.isPlaytester : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesGetPrivatePlaytesterStatus = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesGetPrivatePlaytesterStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesGetUniverseContainingPlaceRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesGetUniverseContainingPlace.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/universe".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/universe",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        universeId: (0, b.u)(a, "universeId") ? a.universeId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesGetUniverseContainingPlace = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesGetUniverseContainingPlaceRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesMigrateUniverseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesMigrateUniverse.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/migrate-universe".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/migrate-universe",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.placesMigrateUniverse = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesMigrateUniverseRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.placesPublishLatestSavedPlaceVersionRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesPublishLatestSavedPlaceVersion.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/places/{placeId}/publish-latest".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/publish-latest",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        versionNumber: (0, b.u)(a, "versionNumber") ? a.versionNumber : void 0,
                                        operationId: (0, b.u)(a, "operationId") ? a.operationId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesPublishLatestSavedPlaceVersion = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesPublishLatestSavedPlaceVersionRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesRemovePlaceFromUniverseRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesRemovePlaceFromUniverse.");
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesRemovePlaceFromUniverse.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v1/universes/{universeId}/places/{placeId}/remove-place".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))).replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/universes/{universeId}/places/{placeId}/remove-place",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.placesRemovePlaceFromUniverse = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesRemovePlaceFromUniverseRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.placesRollbackPlaceRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesRollbackPlace.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/places/{placeId}/rollback".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/rollback",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            versionToRollback: a.versionToRollback,
                                            message: a.message,
                                            published: a.published
                                        }
                                    }(a.placesRollbackPlaceRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        newVersionNumber: (0, b.u)(a, "newVersionNumber") ? a.newVersionNumber : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.placesRollbackPlace = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesRollbackPlaceRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.placesUpdateJoinRestrictionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling placesUpdateJoinRestrictions.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/universes/{universeId}/set-join-restrictions".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                    schemaPath: "/v1/universes/{universeId}/set-join-restrictions",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            isSpecificJoinToNonRootPlacesAllowed: a.isSpecificJoinToNonRootPlacesAllowed,
                                            placeJoinRestrictionType: a.placeJoinRestrictionType
                                        }
                                    }(a.placesUpdateJoinRestrictionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.placesUpdateJoinRestrictions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesUpdateJoinRestrictionsRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c.prototype.placesUpdatePlaceJoinRestrictionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.placeId || void 0 === a.placeId) throw new b.w("placeId", "Required parameter requestParameters.placeId was null or undefined when calling placesUpdatePlaceJoinRestrictions.");
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/places/{placeId}/set-join-restrictions".replace("{".concat("placeId", "}"), encodeURIComponent(String(a.placeId))),
                                    schemaPath: "/v1/places/{placeId}/set-join-restrictions",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            isSpecificJoinToNonRootPlacesAllowed: a.isSpecificJoinToNonRootPlacesAllowed,
                                            placeJoinRestrictionType: a.placeJoinRestrictionType
                                        }
                                    }(a.placesUpdatePlaceJoinRestrictionsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.V(g)]
                        }
                    })
                })
            }, c.prototype.placesUpdatePlaceJoinRestrictions = function(a, b) {
                return e(this, void 0, void 0, function() {
                    return f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.placesUpdatePlaceJoinRestrictionsRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, c
        }(b._),
        o = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.searchSearchUniversesRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.creatorType && (d.CreatorType = a.creatorType), void 0 !== a.creatorTargetId && (d.CreatorTargetId = a.creatorTargetId), void 0 !== a.surface && (d.Surface = a.surface), void 0 !== a.pageIndex && (d.PageIndex = a.pageIndex), void 0 !== a.pageSize && (d.PageSize = a.pageSize), void 0 !== a.search && (d.Search = a.search), void 0 !== a.isArchived && (d.IsArchived = a.isArchived), void 0 !== a.isPublic && (d.IsPublic = a.isPublic), void 0 !== a.isShared && (d.IsShared = a.isShared), void 0 !== a.isTeamCreateEnabled && (d.IsTeamCreateEnabled = a.isTeamCreateEnabled), void 0 !== a.sortParam && (d.SortParam = a.sortParam), void 0 !== a.sortOrder && (d.SortOrder = a.sortOrder), void 0 !== a.needsAssetOptions && (d.NeedsAssetOptions = a.needsAssetOptions), void 0 !== a.needsHasPublishedVersion && (d.NeedsHasPublishedVersion = a.needsHasPublishedVersion), void 0 !== a.needsReachStatus && (d.NeedsReachStatus = a.needsReachStatus), e = {}, [4, this.request({
                                    path: "/v1/search",
                                    schemaPath: "/v1/search",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(l) : void 0,
                                        totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0,
                                        totalHits: (0, b.u)(a, "totalHits") ? a.totalHits : void 0,
                                        nextResultIndex: (0, b.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.searchSearchUniverses = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchUniversesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.searchSearchUniversesPostRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/search",
                                    schemaPath: "/v1/search",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            creators: void 0 === a.creators ? void 0 : null === a.creators ? null : a.creators.map(i),
                                            enableFuzzySearch: a.enableFuzzySearch,
                                            cursor: a.cursor,
                                            limit: a.limit,
                                            search: a.search,
                                            isArchived: a.isArchived,
                                            isPublic: a.isPublic,
                                            IsShared: a.isShared,
                                            isTeamCreateEnabled: a.isTeamCreateEnabled,
                                            sortParam: a.sortParam,
                                            sortOrder: a.sortOrder,
                                            needsAssetOptions: a.needsAssetOptions,
                                            needsHasPublishedVersion: a.needsHasPublishedVersion,
                                            needsReachStatus: a.needsReachStatus
                                        }
                                    }(a.searchSearchUniversesPostRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(l) : void 0,
                                        nextCursor: (0, b.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                        warnings: (0, b.u)(a, "warnings") ? null === a.warnings ? null : a.warnings.map(k) : void 0,
                                        totalResults: (0, b.u)(a, "totalResults") ? a.totalResults : void 0,
                                        totalHits: (0, b.u)(a, "totalHits") ? a.totalHits : void 0,
                                        nextResultIndex: (0, b.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.searchSearchUniversesPost = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.searchSearchUniversesPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._);
    a.s(["V", 0, {
        GameCreated: "GameCreated",
        GameName: "GameName",
        LastUpdated: "LastUpdated"
    }, "W", 0, {
        User: "User",
        Group: "Group",
        Team: "Team"
    }, "f", 0, {
        Asc: "Asc",
        Desc: "Desc"
    }, "j", 0, {
        StudioStartPage: "StudioStartPage",
        StudioPublishPlace: "StudioPublishPlace",
        StudioSavePlace: "StudioSavePlace",
        CreatorHubHome: "CreatorHubHome",
        CreatorHubCreations: "CreatorHubCreations",
        CreatorHubShareLinks: "CreatorHubShareLinks",
        CreatorHubOpenCloud: "CreatorHubOpenCloud",
        CreatorHubGroupPayout: "CreatorHubGroupPayout",
        CreatorHubAnalytics: "CreatorHubAnalytics"
    }, "x", 0, n, "y", 0, o])
}]);

//# debugId=9cf14ec6-047c-9ad2-c2cb-96239b1a7ec7
//# sourceMappingURL=222xe9l0-t8jh.js.map