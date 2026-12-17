;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "252f3ab3-34c1-bbdd-386d-500b5422e80d")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 303646, a => {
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

        function g(a) {
            var c;
            return null == (c = a) ? c : {
                targetId: (0, b.u)(c, "targetId") ? c.targetId : void 0,
                state: (0, b.u)(c, "state") ? c.state : void 0,
                imageUrl: (0, b.u)(c, "imageUrl") ? c.imageUrl : void 0,
                version: (0, b.u)(c, "version") ? c.version : void 0,
                thumbnailSource: (0, b.u)(c, "thumbnailSource") ? c.thumbnailSource : void 0,
                optionals: (0, b.u)(c, "optionals") ? c.optionals : void 0,
                assetVersionNumber: (0, b.u)(c, "assetVersionNumber") ? c.assetVersionNumber : void 0
            }
        }

        function h(a) {
            var c, d;
            return null == (c = a) ? c : {
                universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
                error: (0, b.u)(c, "error") ? null == (d = c.error) ? d : {
                    code: (0, b.u)(d, "code") ? d.code : void 0,
                    message: (0, b.u)(d, "message") ? d.message : void 0,
                    userFacingMessage: (0, b.u)(d, "userFacingMessage") ? d.userFacingMessage : void 0,
                    field: (0, b.u)(d, "field") ? d.field : void 0,
                    fieldData: (0, b.u)(d, "fieldData") ? d.fieldData : void 0
                } : void 0,
                thumbnails: (0, b.u)(c, "thumbnails") ? c.thumbnails.map(g) : void 0
            }
        }

        function i(a) {
            if (void 0 !== a) return null === a ? null : {
                requestId: a.requestId,
                targetId: a.targetId,
                token: a.token,
                alias: a.alias,
                type: a.type,
                size: a.size,
                format: a.format,
                isCircular: a.isCircular,
                accessContext: a.accessContext,
                headShape: a.headShape,
                includeBackground: a.includeBackground,
                includeProfileFrame: a.includeProfileFrame,
                assetVersionNumber: a.assetVersionNumber
            }
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                requestId: (0, b.u)(c, "requestId") ? c.requestId : void 0,
                errorCode: (0, b.u)(c, "errorCode") ? c.errorCode : void 0,
                errorMessage: (0, b.u)(c, "errorMessage") ? c.errorMessage : void 0,
                targetId: (0, b.u)(c, "targetId") ? c.targetId : void 0,
                state: (0, b.u)(c, "state") ? c.state : void 0,
                imageUrl: (0, b.u)(c, "imageUrl") ? c.imageUrl : void 0,
                version: (0, b.u)(c, "version") ? c.version : void 0,
                thumbnailSource: (0, b.u)(c, "thumbnailSource") ? c.thumbnailSource : void 0,
                optionals: (0, b.u)(c, "optionals") ? c.optionals : void 0,
                assetVersionNumber: (0, b.u)(c, "assetVersionNumber") ? c.assetVersionNumber : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function k(a, c) {
            return null == a ? a : {
                data: (0, b.u)(a, "data") ? a.data.map(g) : void 0
            }
        }
        var l = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1AssetThumbnailAnimatedGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, h;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetThumbnailAnimatedGet.");
                                    return d = {}, void 0 !== a.assetId && (d.assetId = a.assetId), void 0 !== a.assetVersionNumber && (d.assetVersionNumber = a.assetVersionNumber), e = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                        path: "/v1/asset-thumbnail-animated",
                                        schemaPath: "/v1/asset-thumbnail-animated",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return h = f.sent(), [2, new b.H(h, function(a) {
                                        return g(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1AssetThumbnailAnimatedGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetThumbnailAnimatedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1AssetsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.assetIds || void 0 === a.assetIds) throw new b.w("assetIds", "Required parameter requestParameters.assetIds was null or undefined when calling v1AssetsGet.");
                                    return d = {}, a.assetIds && (d.assetIds = a.assetIds.join(b.G.csv)), void 0 !== a.returnPolicy && (d.returnPolicy = a.returnPolicy), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), void 0 !== a.assetVersionNumbers && (d.assetVersionNumbers = a.assetVersionNumbers), e = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                        path: "/v1/assets",
                                        schemaPath: "/v1/assets",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1AssetsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1AssetsThumbnail3dGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, h;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new b.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1AssetsThumbnail3dGet.");
                                    return d = {}, void 0 !== a.assetId && (d.assetId = a.assetId), void 0 !== a.useGltf && (d.useGltf = a.useGltf), void 0 !== a.assetVersionNumber && (d.assetVersionNumber = a.assetVersionNumber), e = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                        path: "/v1/assets-thumbnail-3d",
                                        schemaPath: "/v1/assets-thumbnail-3d",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return h = f.sent(), [2, new b.H(h, function(a) {
                                        return g(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1AssetsThumbnail3dGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1AssetsThumbnail3dGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            m = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1UsersAvatar3dGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, h;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersAvatar3dGet.");
                                    return d = {}, void 0 !== a.userId && (d.userId = a.userId), e = {}, [4, this.request({
                                        path: "/v1/users/avatar-3d",
                                        schemaPath: "/v1/users/avatar-3d",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return h = f.sent(), [2, new b.H(h, function(a) {
                                        return g(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatar3dGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersAvatar3dGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatarBustGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userIds || void 0 === a.userIds) throw new b.w("userIds", "Required parameter requestParameters.userIds was null or undefined when calling v1UsersAvatarBustGet.");
                                    return d = {}, a.userIds && (d.userIds = a.userIds.join(b.G.csv)), void 0 !== a.includeBackground && (d.includeBackground = a.includeBackground), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/users/avatar-bust",
                                        schemaPath: "/v1/users/avatar-bust",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatarBustGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersAvatarBustGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatarGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userIds || void 0 === a.userIds) throw new b.w("userIds", "Required parameter requestParameters.userIds was null or undefined when calling v1UsersAvatarGet.");
                                    return d = {}, a.userIds && (d.userIds = a.userIds.join(b.G.csv)), void 0 !== a.includeBackground && (d.includeBackground = a.includeBackground), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/users/avatar",
                                        schemaPath: "/v1/users/avatar",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatarGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersAvatarGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatarHeadshotGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userIds || void 0 === a.userIds) throw new b.w("userIds", "Required parameter requestParameters.userIds was null or undefined when calling v1UsersAvatarHeadshotGet.");
                                    return d = {}, a.userIds && (d.userIds = a.userIds.join(b.G.csv)), void 0 !== a.includeBackground && (d.includeBackground = a.includeBackground), void 0 !== a.includeProfileFrame && (d.includeProfileFrame = a.includeProfileFrame), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/users/avatar-headshot",
                                        schemaPath: "/v1/users/avatar-headshot",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAvatarHeadshotGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersAvatarHeadshotGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            n = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1BadgesIconsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.badgeIds || void 0 === a.badgeIds) throw new b.w("badgeIds", "Required parameter requestParameters.badgeIds was null or undefined when calling v1BadgesIconsGet.");
                                    return d = {}, a.badgeIds && (d.badgeIds = a.badgeIds.join(b.G.csv)), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/badges/icons",
                                        schemaPath: "/v1/badges/icons",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1BadgesIconsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1BadgesIconsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            o = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1BatchPostRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.requests || void 0 === a.requests) throw new b.w("requests", "Required parameter requestParameters.requests was null or undefined when calling v1BatchPost.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (e["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                        path: "/v1/batch",
                                        schemaPath: "/v1/batch",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: a.requests.map(i)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(j) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1BatchPost = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1BatchPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            p = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1BundlesThumbnailsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.bundleIds || void 0 === a.bundleIds) throw new b.w("bundleIds", "Required parameter requestParameters.bundleIds was null or undefined when calling v1BundlesThumbnailsGet.");
                                    return d = {}, a.bundleIds && (d.bundleIds = a.bundleIds.join(b.G.csv)), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/bundles/thumbnails",
                                        schemaPath: "/v1/bundles/thumbnails",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1BundlesThumbnailsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1BundlesThumbnailsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            q = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1DeveloperProductsIconsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.developerProductIds || void 0 === a.developerProductIds) throw new b.w("developerProductIds", "Required parameter requestParameters.developerProductIds was null or undefined when calling v1DeveloperProductsIconsGet.");
                                    return d = {}, a.developerProductIds && (d.developerProductIds = a.developerProductIds.join(b.G.csv)), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/developer-products/icons",
                                        schemaPath: "/v1/developer-products/icons",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1DeveloperProductsIconsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1DeveloperProductsIconsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            r = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1GamePassesGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.gamePassIds || void 0 === a.gamePassIds) throw new b.w("gamePassIds", "Required parameter requestParameters.gamePassIds was null or undefined when calling v1GamePassesGet.");
                                    return d = {}, a.gamePassIds && (d.gamePassIds = a.gamePassIds.join(b.G.csv)), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/game-passes",
                                        schemaPath: "/v1/game-passes",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1GamePassesGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GamePassesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            s = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1GamesIconsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeIds || void 0 === a.universeIds) throw new b.w("universeIds", "Required parameter requestParameters.universeIds was null or undefined when calling v1GamesIconsGet.");
                                    return d = {}, a.universeIds && (d.universeIds = a.universeIds.join(b.G.csv)), void 0 !== a.returnPolicy && (d.returnPolicy = a.returnPolicy), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/games/icons",
                                        schemaPath: "/v1/games/icons",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1GamesIconsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GamesIconsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1GamesMultigetThumbnailsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeIds || void 0 === a.universeIds) throw new b.w("universeIds", "Required parameter requestParameters.universeIds was null or undefined when calling v1GamesMultigetThumbnailsGet.");
                                    return d = {}, a.universeIds && (d.universeIds = a.universeIds.join(b.G.csv)), void 0 !== a.countPerUniverse && (d.countPerUniverse = a.countPerUniverse), void 0 !== a.defaults && (d.defaults = a.defaults), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/games/multiget/thumbnails",
                                        schemaPath: "/v1/games/multiget/thumbnails",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(h) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1GamesMultigetThumbnailsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GamesMultigetThumbnailsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1GamesUniverseIdThumbnailsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1GamesUniverseIdThumbnailsGet.");
                                    if (null === a.thumbnailIds || void 0 === a.thumbnailIds) throw new b.w("thumbnailIds", "Required parameter requestParameters.thumbnailIds was null or undefined when calling v1GamesUniverseIdThumbnailsGet.");
                                    return d = {}, a.thumbnailIds && (d.thumbnailIds = a.thumbnailIds.join(b.G.csv)), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/games/{universeId}/thumbnails".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/games/{universeId}/thumbnails",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1GamesUniverseIdThumbnailsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GamesUniverseIdThumbnailsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            t = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1GroupsIconsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.groupIds || void 0 === a.groupIds) throw new b.w("groupIds", "Required parameter requestParameters.groupIds was null or undefined when calling v1GroupsIconsGet.");
                                    return d = {}, a.groupIds && (d.groupIds = a.groupIds.join(b.G.csv)), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/groups/icons",
                                        schemaPath: "/v1/groups/icons",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1GroupsIconsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1GroupsIconsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            u = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1UsersOutfit3dGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, h;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.outfitId || void 0 === a.outfitId) throw new b.w("outfitId", "Required parameter requestParameters.outfitId was null or undefined when calling v1UsersOutfit3dGet.");
                                    return d = {}, void 0 !== a.outfitId && (d.outfitId = a.outfitId), e = {}, [4, this.request({
                                        path: "/v1/users/outfit-3d",
                                        schemaPath: "/v1/users/outfit-3d",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return h = f.sent(), [2, new b.H(h, function(a) {
                                        return g(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersOutfit3dGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersOutfit3dGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersOutfitsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userOutfitIds || void 0 === a.userOutfitIds) throw new b.w("userOutfitIds", "Required parameter requestParameters.userOutfitIds was null or undefined when calling v1UsersOutfitsGet.");
                                    return d = {}, a.userOutfitIds && (d.userOutfitIds = a.userOutfitIds.join(b.G.csv)), void 0 !== a.includeBackground && (d.includeBackground = a.includeBackground), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/users/outfits",
                                        schemaPath: "/v1/users/outfits",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersOutfitsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersOutfitsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            v = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1PlacesGameiconsGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.placeIds || void 0 === a.placeIds) throw new b.w("placeIds", "Required parameter requestParameters.placeIds was null or undefined when calling v1PlacesGameiconsGet.");
                                    return d = {}, a.placeIds && (d.placeIds = a.placeIds.join(b.G.csv)), void 0 !== a.returnPolicy && (d.returnPolicy = a.returnPolicy), void 0 !== a.size && (d.size = a.size), void 0 !== a.format && (d.format = a.format), void 0 !== a.isCircular && (d.isCircular = a.isCircular), e = {}, [4, this.request({
                                        path: "/v1/places/gameicons",
                                        schemaPath: "/v1/places/gameicons",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return k(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1PlacesGameiconsGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1PlacesGameiconsGetRaw(a, b)];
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
            _150x150: "150x150",
            _420x420: "420x420"
        }, "A", 0, {
            _50x50: "50x50",
            _128x128: "128x128",
            _150x150: "150x150",
            _256x256: "256x256",
            _420x420: "420x420",
            _512x512: "512x512"
        }, "B", 0, {
            _768x432: "768x432",
            _576x324: "576x324",
            _480x270: "480x270",
            _384x216: "384x216",
            _256x144: "256x144"
        }, "C", 0, {
            PlaceHolder: "PlaceHolder",
            ForcePlaceHolder: "ForcePlaceHolder",
            AutoGenerated: "AutoGenerated",
            ForceAutoGenerated: "ForceAutoGenerated"
        }, "D", 0, {
            True: !0,
            False: !1
        }, "E", 0, {
            True: !0,
            False: !1
        }, "F", 0, {
            _30x30: "30x30",
            _48x48: "48x48",
            _60x60: "60x60",
            _75x75: "75x75",
            _100x100: "100x100",
            _110x110: "110x110",
            _140x140: "140x140",
            _150x150: "150x150",
            _150x200: "150x200",
            _180x180: "180x180",
            _250x250: "250x250",
            _352x352: "352x352",
            _420x420: "420x420",
            _720x720: "720x720"
        }, "G", 0, {
            Error: "Error",
            Completed: "Completed",
            InReview: "InReview",
            Pending: "Pending",
            Blocked: "Blocked",
            TemporarilyUnavailable: "TemporarilyUnavailable"
        }, "H", 0, {
            _48x48: "48x48",
            _50x50: "50x50",
            _60x60: "60x60",
            _75x75: "75x75",
            _100x100: "100x100",
            _110x110: "110x110",
            _150x150: "150x150",
            _180x180: "180x180",
            _352x352: "352x352",
            _420x420: "420x420",
            _720x720: "720x720"
        }, "I", 0, {
            _150x150: "150x150",
            _420x420: "420x420"
        }, "J", 0, {
            Png: "Png",
            Jpeg: "Jpeg",
            Webp: "Webp"
        }, "K", 0, {
            Png: "Png",
            Jpeg: "Jpeg",
            Webp: "Webp",
            Ico: "Ico",
            Icns: "Icns"
        }, "M", 0, m, "N", 0, {
            _150x150: "150x150"
        }, "P", 0, q, "R", 0, {
            PlaceHolder: "PlaceHolder",
            ForcePlaceHolder: "ForcePlaceHolder",
            AutoGenerated: "AutoGenerated",
            ForceAutoGenerated: "ForceAutoGenerated"
        }, "S", 0, {
            _768x432: "768x432",
            _576x324: "576x324",
            _480x270: "480x270",
            _384x216: "384x216",
            _256x144: "256x144"
        }, "X", 0, u, "Y", 0, t, "Z", 0, {
            _30x30: "30x30",
            _42x42: "42x42",
            _50x50: "50x50",
            _60x62: "60x62",
            _75x75: "75x75",
            _110x110: "110x110",
            _140x140: "140x140",
            _150x150: "150x150",
            _160x100: "160x100",
            _160x600: "160x600",
            _250x250: "250x250",
            _256x144: "256x144",
            _300x250: "300x250",
            _304x166: "304x166",
            _384x216: "384x216",
            _396x216: "396x216",
            _420x420: "420x420",
            _480x270: "480x270",
            _512x512: "512x512",
            _576x324: "576x324",
            _700x700: "700x700",
            _728x90: "728x90",
            _768x432: "768x432",
            _1200x80: "1200x80",
            _330x110: "330x110",
            _660x220: "660x220",
            _1320x440: "1320x440",
            _720x228: "720x228",
            _1440x456: "1440x456",
            _930x480: "930x480"
        }, "_", 0, {
            _150x150: "150x150"
        }, "a", 0, p, "c", 0, {
            _150x150: "150x150",
            _420x420: "420x420"
        }, "i", 0, {
            Error: "Error",
            Completed: "Completed",
            InReview: "InReview",
            Pending: "Pending",
            Blocked: "Blocked",
            TemporarilyUnavailable: "TemporarilyUnavailable"
        }, "l", 0, n, "m", 0, {
            _150x150: "150x150",
            _420x420: "420x420"
        }, "n", 0, {
            _50x50: "50x50",
            _128x128: "128x128",
            _150x150: "150x150",
            _256x256: "256x256",
            _420x420: "420x420",
            _512x512: "512x512"
        }, "o", 0, s, "v", 0, r, "w", 0, l, "x", 0, o, "y", 0, v, "z", 0, {
            Avatar: "Avatar",
            AvatarHeadShot: "AvatarHeadShot",
            GameIcon: "GameIcon",
            BadgeIcon: "BadgeIcon",
            GameThumbnail: "GameThumbnail",
            GamePass: "GamePass",
            Asset: "Asset",
            BundleThumbnail: "BundleThumbnail",
            Outfit: "Outfit",
            GroupIcon: "GroupIcon",
            DeveloperProduct: "DeveloperProduct",
            AvatarBust: "AvatarBust",
            AutoGeneratedAsset: "AutoGeneratedAsset",
            PlaceIcon: "PlaceIcon",
            AutoGeneratedGameIcon: "AutoGeneratedGameIcon",
            ForceAutoGeneratedGameIcon: "ForceAutoGeneratedGameIcon",
            Look: "Look",
            CreatorContextAsset: "CreatorContextAsset",
            Screenshot: "Screenshot"
        }])
    }, 532362, a => {
        var b = a.i(415858),
            c = a.i(303646),
            d = a.i(643766),
            e = a.i(67243),
            f = a.i(646555),
            g = a.i(95656),
            h = a.i(252842);

        function i() {
            if (void 0 === k) throw Error("Most call thumbnailsClient before using getThumbnailsClient");
            return k
        }(j = m || (m = {})).assetThumbnail = "assetThumbnail", j.avatarHeadshot = "avatarHeadshot", j.avatar = "avatar", j.bundleThumbnail = "bundleThumbnail", j.gameIcon = "gameIcon", j.groupIcon = "groupIcon", j.badgeIcon = "badgeIcon", j.gamePassIcon = "gamePassIcon", j.developerProductIcon = "developerProductIcon", j.userOutfit = "userOutfit", j.gameThumbnail = "gameThumbnail", j.universeThumbnail = "universeThumbnail", j.placeIcon = "placeIcon", j.autoGeneratedPlaceThumbnail = "autoGeneratedPlaceThumbnail", j.autoGeneratedPlaceIcon = "autoGeneratedPlaceIcon";
        var j, k, l, m, n, o, p, q = ((l = {})[m.assetThumbnail] = c.Z._150x150, l[m.avatarHeadshot] = c.H._150x150, l[m.avatar] = c.F._150x150, l[m.bundleThumbnail] = c.m._150x150, l[m.gameIcon] = c.A._150x150, l[m.groupIcon] = c.c._150x150, l[m.badgeIcon] = c._._150x150, l[m.gamePassIcon] = c.N._150x150, l[m.developerProductIcon] = c.$._150x150, l[m.userOutfit] = c.I._150x150, l[m.gameThumbnail] = c.S._576x324, l[m.universeThumbnail] = c.B._576x324, l[m.placeIcon] = c.n._150x150, l[m.autoGeneratedPlaceThumbnail] = c.S._768x432, l[m.autoGeneratedPlaceIcon] = c.A._512x512, l);

        function r(a, b, c, d) {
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

        function s(a, b) {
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
        }(t = n || (n = {}))[t.maxRetryAttempts = 10] = "maxRetryAttempts", t[t.minCooldown = 1e3] = "minCooldown", t[t.maxCooldown = 3e4] = "maxCooldown", (u = o || (o = {})).png = "png", u.jpg = "jpg", u.jpeg = "jpeg", u.webp = "webp", (v = p || (p = {})).PlaceHolder = "PlaceHolder", v.AutoGenerated = "AutoGenerated", v.ForceAutoGenerated = "ForceAutoGenerated", v.ForcePlaceHolder = "ForcePlaceHolder", "function" == typeof SuppressedError && SuppressedError;
        var t, u, v, w, x, y = (0, e.f)()(function(a, b) {
                return {
                    container: {
                        paddingTop: "".concat(100 * b.sizeRatio, "%"),
                        position: "relative",
                        height: "auto",
                        width: "100%",
                        overflow: "hidden"
                    },
                    background: {
                        backgroundColor: a.palette.action.focus
                    },
                    img: {
                        position: "absolute",
                        top: 0,
                        left: 0,
                        width: "100%",
                        height: "100%"
                    },
                    completed: {
                        transition: "opacity .5s ease",
                        opacity: 1
                    },
                    loading: {
                        opacity: 0
                    }
                }
            }),
            z = "".concat("https://assets.create.roblox.com/9626c8ddcdef84f1037d0d1e3430556e618247fb/assets", "/thumbnails"),
            A = "".concat(z, "/broken.svg"),
            B = "".concat(z, "/not_approved.svg"),
            C = "".concat(z, "/review_pending.svg"),
            D = "".concat(z, "/unavailable.svg");
        (w || (w = {})).Time = "time", (x || (x = {})).LoadThumbnail = "loadThumbnail";
        var E = function(a, b) {
                var c = b || "Grasshopper",
                    d = new g.x({
                        baseUrl: "".concat(a, "/").concat(c)
                    }),
                    e = new g.P(d);
                return {
                    sendEvent: function(a) {
                        var b = {
                            target: c,
                            eventType: a.eventType,
                            context: a.context,
                            localTime: new Date,
                            additionalProperties: a.additionalProperties
                        };
                        return e.sendEventViaImg(b)
                    }
                }
            },
            F = (0, d.createContext)({});
        F.displayName = "ThumbnailsContext";
        var G, H = function(a) {
                var b = a.thumbnailUrl,
                    e = a.thumbnailStatus,
                    g = a.imgClassName,
                    h = a.isPendingResponse,
                    i = a.isPendingNewTarget,
                    j = a.containerClass,
                    k = a.alt,
                    l = a.includeBackground,
                    m = a.sizeRatio,
                    n = a.startTime,
                    o = a.skeletonVariant,
                    p = a.onLoadThumbnailStatus,
                    q = void 0 === p ? void 0 : p,
                    r = y({
                        sizeRatio: m
                    }),
                    s = r.classes,
                    t = s.container,
                    u = s.background,
                    v = s.img,
                    z = s.completed,
                    E = s.loading,
                    G = r.cx,
                    H = G(t, j),
                    I = (0, d.useState)(!1),
                    J = I[0],
                    K = I[1],
                    L = (0, d.useState)(!1),
                    M = L[0],
                    N = L[1],
                    O = (0, d.useContext)(F).eventTracker,
                    P = (0, d.useMemo)(function() {
                        switch (e) {
                            case c.i.Error:
                                return A;
                            case c.i.Blocked:
                                return B;
                            case c.i.InReview:
                                return C;
                            case c.i.Pending:
                                return h ? "" : D;
                            case c.i.Completed:
                            default:
                                return ""
                        }
                    }, [h, e]);
                return d.default.createElement("span", {
                    className: G(H, i || h || !l ? "" : u)
                }, i || h ? d.default.createElement(f.f, {
                    className: v,
                    variant: void 0 === o ? "rectangular" : o,
                    animate: !i
                }) : d.default.createElement("img", {
                    className: G(v, g, J ? z : E),
                    src: null != b ? b : P,
                    alt: k,
                    onLoad: function() {
                        var a;
                        if (K(!0), O && !M) {
                            var c = performance.now() - n;
                            O.sendEvent({
                                eventType: x.LoadThumbnail,
                                context: w.Time,
                                currentUrl: null == (a = null == window ? void 0 : window.location) ? void 0 : a.href,
                                additionalProperties: {
                                    elapsedTime: c,
                                    thumbnailStatus: e,
                                    thumbnailUrl: null != b ? b : P,
                                    sizeRatio: m
                                }
                            }), N(!0)
                        }
                        void 0 !== q && q(e)
                    }
                }))
            },
            I = function(a) {
                var b;
                return null != (b = null == a ? void 0 : a.toString()) ? b : ""
            },
            J = new h.Q,
            K = {
                getFailureCooldown: J.createExponentialBackoffCooldown(n.minCooldown, n.maxCooldown),
                maxRetryAttempts: n.maxRetryAttempts,
                batchSize: 50,
                processBatchWaitTime: 0
            },
            L = {},
            M = {},
            N = function(a, b, c, d, e) {
                if (e && d && delete M[d], !(d in M)) {
                    var f = function(a, b) {
                        if (b in L) return L[b];
                        var c = J.createRequestProcessor(a, I, K);
                        return L[b] = c, c
                    }(b, c);
                    e && f.invalidateItem(a);
                    var g = f.queueItem(a).catch(function(a) {
                        return Promise.reject(a)
                    });
                    M[d] = g
                }
                return M[d]
            },
            O = {},
            P = function(a, b, d, e, f, g) {
                void 0 === f && (f = o.webp), void 0 === g && (g = p.PlaceHolder);
                var j, k, l, n = (k = i(), (l = ((j = {})[m.assetThumbnail] = k.getAssets, j[m.avatarHeadshot] = k.getAvatarHeadshots, j[m.avatar] = k.getAvatars, j[m.bundleThumbnail] = k.getBundles, j[m.gameIcon] = k.getGameIcons, j[m.groupIcon] = k.getGroupIcons, j[m.badgeIcon] = k.getBadgeIcons, j[m.gamePassIcon] = k.getGamePassIcons, j[m.developerProductIcon] = k.getDeveloperProductIcons, j[m.userOutfit] = k.getUserOutfits, j[m.gameThumbnail] = k.getGameThumbnails, j[m.universeThumbnail] = k.getUniverseThumbnails, j[m.placeIcon] = k.getPlaceIcons, j[m.autoGeneratedPlaceThumbnail] = k.getAutoGeneratedPlaceImage, j[m.autoGeneratedPlaceIcon] = k.getAutoGeneratedPlaceImage, j)[d]) || console.debug("Missing urlConfig implementation for thumbnail type: ".concat(d)), l);
                return new Promise(function(i, j) {
                    var k = b.map(function(a) {
                        return a.itemId
                    });
                    if (n) {
                        var l = (new Date).getTime(),
                            o = [];
                        o = d === m.assetThumbnail || d === m.gameIcon || d === m.placeIcon ? [k, g, e, f] : d === m.gameThumbnail ? [a, k, e, f] : [k, e, f], n.apply(null, o).then(function(a) {
                            var d, e = {};
                            (null != (d = null == a ? void 0 : a.data) ? d : []).forEach(function(a) {
                                e[I(a.targetId)] = a
                            }), b.forEach(function(a) {
                                var b = a.itemId,
                                    d = I(b);
                                Object.prototype.hasOwnProperty.call(e, d) && e[d] ? e[d].state === c.i.Pending && (delete e[d], O[d] || (O[d] = {
                                    startTime: l
                                })) : e[d] = {
                                    targetId: b,
                                    state: c.i.Error
                                }
                            }), i(e)
                        }).catch(function() {
                            i({})
                        })
                    } else j(h.b.unretriableFailure)
                })
            },
            Q = function(a, b, d, e, f, g, h) {
                void 0 === e && (e = o.webp), void 0 === f && (f = p.PlaceHolder), void 0 === h && (h = !1);
                var i, j, k, l, m = g || q[a] || c.H._150x150;
                if (!d) return new Promise(function(a, b) {
                    b("TargetId can not be empty.")
                });
                if (!a) return new Promise(function(a, b) {
                    b("ThumbnailType can not be empty.")
                });
                var n = (i = e, j = f, void 0 === i && (i = o.webp), void 0 === j && (j = p.PlaceHolder), "thumbnail_type:".concat(a, "_baseTargetId:").concat(b, "_targetId:").concat(d, "_requestedSize:").concat(m, "_format:").concat(i, "_returnPolicy:").concat(j));
                return N(d, function(c) {
                    return P(b, c, a, m, e, f)
                }, (k = e, l = f, void 0 === k && (k = o.webp), void 0 === l && (l = p.PlaceHolder), "".concat(b, ":").concat(a, ":").concat(m, ":").concat(k, ":").concat(l)), n, h)
            },
            R = {
                getThumbnailImage: function(a, b, c, d, e) {
                    return void 0 === c && (c = p.PlaceHolder), void 0 === d && (d = o.webp), Q(a, 0, b, d, c, e)
                },
                reloadThumbnailImage: function(a, b, c, d, e) {
                    return void 0 === c && (c = p.PlaceHolder), void 0 === d && (d = o.webp), Q(a, 0, b, d, c, e, !0)
                },
                getThumbnailImageWithBaseTarget: function(a, b, c, d, e, f) {
                    return void 0 === d && (d = p.PlaceHolder), void 0 === e && (e = o.webp), Q(a, b, c, e, d, f)
                }
            },
            S = (0, d.forwardRef)(function(a, b) {
                var e = this,
                    f = a.type,
                    g = a.baseTargetId,
                    h = void 0 === g ? 0 : g,
                    i = a.targetId,
                    j = a.imgClassName,
                    k = void 0 === j ? "" : j,
                    l = a.containerClass,
                    n = a.returnPolicy,
                    q = void 0 === n ? p.PlaceHolder : n,
                    t = a.alt,
                    u = a.skeletonVariant,
                    v = a.isPendingNewTarget,
                    w = a.includeBackground,
                    x = a.size,
                    y = a.onLoadThumbnailStatus,
                    z = a.format,
                    A = void 0 === z ? o.webp : z,
                    B = (0, d.useState)(),
                    C = B[0],
                    D = B[1];
                (0, d.useEffect)(function() {
                    var a = !0;
                    return r(e, void 0, void 0, function() {
                            var b;
                            return s(this, function(c) {
                                switch (c.label) {
                                    case 0:
                                        return A !== o.webp && D(A), [4, function() {
                                            return r(this, void 0, void 0, function() {
                                                return s(this, function(a) {
                                                    return void 0 === G && (G = new Promise(function(a) {
                                                        try {
                                                            var b = new Image;
                                                            b.onload = function() {
                                                                return a(b.width > 0 && b.height > 0)
                                                            }, b.onerror = function() {
                                                                return a(!1)
                                                            }, b.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
                                                        } catch (b) {
                                                            a(!0)
                                                        }
                                                    })), [2, G]
                                                })
                                            })
                                        }()];
                                    case 1:
                                        return b = c.sent(), a && D(b ? A : o.png), [2]
                                }
                            })
                        }),
                        function() {
                            a = !1
                        }
                }, [A]);
                var E = (0, d.useState)(c.i.Pending),
                    F = E[0],
                    I = E[1],
                    J = (0, d.useState)(),
                    K = J[0],
                    L = J[1],
                    M = (0, d.useState)(!0),
                    N = M[0],
                    O = M[1],
                    P = (0, d.useState)(performance.now())[0],
                    Q = (0, d.useMemo)(function() {
                        return f === m.gameThumbnail || f === m.universeThumbnail ? .5625 : 1
                    }, [f]);
                return (0, d.useImperativeHandle)(b, function() {
                    return {
                        refreshThumbnail: function() {
                            R.reloadThumbnailImage(f, i, q, C).then(function(a) {
                                var b = a.state,
                                    d = a.imageUrl;
                                I(null != b ? b : c.i.Pending), L(d)
                            }, function(a) {
                                console.log(a)
                            }).finally(function() {
                                O(!1)
                            })
                        }
                    }
                }), (0, d.useEffect)(function() {
                    var a = !1;
                    return O(!0), void 0 === C || (h ? R.getThumbnailImageWithBaseTarget(f, h, i, q, C, x) : R.getThumbnailImage(f, i, q, C, x)).then(function(b) {
                            var d = b.state,
                                e = b.imageUrl;
                            a || (I(null != d ? d : c.i.Pending), L(e))
                        }, function(a) {
                            console.log(a)
                        }).finally(function() {
                            a || O(!1)
                        }),
                        function() {
                            a = !0
                        }
                }, [f, h, i, k, C, q, x]), d.default.createElement(H, {
                    thumbnailUrl: K,
                    thumbnailStatus: F,
                    skeletonVariant: u,
                    imgClassName: k,
                    isPendingResponse: N,
                    isPendingNewTarget: void 0 !== v && v,
                    containerClass: void 0 === l ? "" : l,
                    alt: t,
                    includeBackground: void 0 !== w && w,
                    sizeRatio: Q,
                    startTime: P,
                    onLoadThumbnailStatus: void 0 === y ? void 0 : y
                })
            });
        a.s(["A", 0, i, "O", 0, R, "V", 0, m, "X", 0, p, "f", 0, o, "g", 0, function(a) {
            var d = new c.w(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                e = new c.M(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                f = new c.l(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                g = new c.a(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                h = new c.P(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                i = new c.v(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                j = new c.o(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                l = new c.Y(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                m = new c.X(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                n = new c.y(new b.x({
                    basePath: a,
                    credentials: "include"
                })),
                o = new c.x(new b.x({
                    basePath: a,
                    credentials: "include"
                }));
            k = {
                getAssets: function(a, b, c, e, f) {
                    return d.v1AssetsGet({
                        assetIds: a,
                        returnPolicy: b,
                        size: c,
                        format: e,
                        isCircular: f
                    })
                },
                getAvatarHeadshots: function(a, b, c, d) {
                    return e.v1UsersAvatarHeadshotGet({
                        userIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getAvatars: function(a, b, c, d) {
                    return e.v1UsersAvatarGet({
                        userIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getBundles: function(a, b, c, d) {
                    return g.v1BundlesThumbnailsGet({
                        bundleIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getGameIcons: function(a, b, c, d, e) {
                    return j.v1GamesIconsGet({
                        universeIds: a,
                        returnPolicy: b,
                        size: c,
                        format: d,
                        isCircular: e
                    })
                },
                getGroupIcons: function(a, b, c, d) {
                    return l.v1GroupsIconsGet({
                        groupIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getBadgeIcons: function(a, b, c, d) {
                    return f.v1BadgesIconsGet({
                        badgeIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getGamePassIcons: function(a, b, c, d) {
                    return i.v1GamePassesGet({
                        gamePassIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getDeveloperProductIcons: function(a, b, c, d) {
                    return h.v1DeveloperProductsIconsGet({
                        developerProductIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getUserOutfits: function(a, b, c, d) {
                    return m.v1UsersOutfitsGet({
                        userOutfitIds: a,
                        size: b,
                        format: c,
                        isCircular: d
                    })
                },
                getGameThumbnails: function(a, b, c, d, e) {
                    return j.v1GamesUniverseIdThumbnailsGet({
                        universeId: a,
                        thumbnailIds: b,
                        size: c,
                        format: d,
                        isCircular: e
                    })
                },
                getUniverseThumbnails: function(a, b, c, d) {
                    return j.v1GamesMultigetThumbnailsGet({
                        universeIds: a,
                        countPerUniverse: 1,
                        defaults: !0,
                        size: b,
                        format: c,
                        isCircular: d
                    }).then(function(a) {
                        var b, c = null == a ? void 0 : a.data;
                        return {
                            data: null != (b = null == c ? void 0 : c.map(function(a) {
                                var b, c = null == (b = a.thumbnails) ? void 0 : b[0];
                                return {
                                    targetId: a.universeId,
                                    state: null == c ? void 0 : c.state,
                                    imageUrl: null == c ? void 0 : c.imageUrl
                                }
                            })) ? b : []
                        }
                    })
                },
                getPlaceIcons: function(a, b, c, d, e) {
                    return n.v1PlacesGameiconsGet({
                        placeIds: a,
                        returnPolicy: b,
                        size: c,
                        format: d,
                        isCircular: e
                    })
                },
                getAutoGeneratedPlaceImage: function(a, b, d) {
                    var e = a.map(function(a) {
                        return {
                            targetId: a,
                            type: c.z.GameIcon,
                            size: b,
                            format: d
                        }
                    });
                    return o.v1BatchPost({
                        requests: e
                    })
                },
                getBatchThumbnails: function(a, b, c, d, e) {
                    var f = a.map(function(a) {
                        return {
                            targetId: a,
                            type: b,
                            size: c,
                            format: d,
                            isCircular: e
                        }
                    });
                    return o.v1BatchPost({
                        requests: f
                    })
                }
            }
        }, "x", 0, S, "z", 0, function(a) {
            var b = a.baseUrl,
                c = a.targetNamespace,
                e = a.children,
                f = (0, d.useMemo)(function() {
                    return {
                        eventTracker: E(b, c)
                    }
                }, [b, c]);
            return d.default.createElement(F.Provider, {
                value: f
            }, e)
        }])
    }, 646555, a => {
        let b, c, d, e;
        var f = a.i(527100),
            g = a.i(225226),
            h = a.i(643766),
            i = a.i(231543),
            j = a.i(130933),
            k = a.i(433659),
            l = a.i(179183),
            m = a.i(365434),
            n = a.i(677484),
            o = a.i(785517),
            p = a.i(678606),
            q = a.i(268953),
            r = a.i(397439);

        function s() {
            let a = (0, f._)(["\n  0% {\n    opacity: 1;\n  }\n\n  50% {\n    opacity: 0.4;\n  }\n\n  100% {\n    opacity: 1;\n  }\n"]);
            return s = function() {
                return a
            }, a
        }

        function t() {
            let a = (0, f._)(["\n  0% {\n    transform: translateX(-100%);\n  }\n\n  50% {\n    /* +0.5s of delay between each loop */\n    transform: translateX(100%);\n  }\n\n  100% {\n    transform: translateX(100%);\n  }\n"]);
            return t = function() {
                return a
            }, a
        }

        function u() {
            let a = (0, f._)(["\n      animation: ", " 2s ease-in-out 0.5s infinite;\n    "]);
            return u = function() {
                return a
            }, a
        }

        function v() {
            let a = (0, f._)(["\n      position: relative;\n      overflow: hidden;\n\n      /* Fix bug in Safari https://bugs.webkit.org/show_bug.cgi?id=68196 */\n      -webkit-mask-image: -webkit-radial-gradient(white, black);\n\n      &::after {\n        animation: ", " 2s linear 0.5s infinite;\n        background: linear-gradient(\n          90deg,\n          transparent,\n          ", ",\n          transparent\n        );\n        content: '';\n        position: absolute;\n        transform: translateX(-100%); /* Avoid flash during server-side hydration */\n        bottom: 0;\n        left: 0;\n        right: 0;\n        top: 0;\n      }\n    "]);
            return v = function() {
                return a
            }, a
        }

        function w(a) {
            return (0, k.g)("MuiSkeleton", a)
        }(0, n.g)("MuiSkeleton", ["root", "text", "rectangular", "rounded", "circular", "pulse", "wave", "withChildren", "fitContent", "heightAuto"]);
        let x = ["animation", "className", "component", "height", "style", "variant", "width"],
            y = (0, r.q)(b || (b = s())),
            z = (0, r.q)(c || (c = t())),
            A = (0, m.s)("span", {
                name: "MuiSkeleton",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, b[c.variant], !1 !== c.animation && b[c.animation], c.hasChildren && b.withChildren, c.hasChildren && !c.width && b.fitContent, c.hasChildren && !c.height && b.heightAuto]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a, d = String(b.shape.borderRadius).match(/[\d.\-+]*\s*(.*)/)[1] || "px", e = parseFloat(b.shape.borderRadius);
                return (0, l._)({
                    display: "block",
                    backgroundColor: b.vars ? b.vars.palette.Skeleton.bg : (0, p.a)(b.palette.text.primary, "light" === b.palette.mode ? .11 : .13),
                    height: "1.2em"
                }, "text" === c.variant && {
                    marginTop: 0,
                    marginBottom: 0,
                    height: "auto",
                    transformOrigin: "0 55%",
                    transform: "scale(1, 0.60)",
                    borderRadius: "".concat(e).concat(d, "/").concat(Math.round(e / .6 * 10) / 10).concat(d),
                    "&:empty:before": {
                        content: '"\\00a0"'
                    }
                }, "circular" === c.variant && {
                    borderRadius: "50%"
                }, "rounded" === c.variant && {
                    borderRadius: (b.vars || b).shape.borderRadius
                }, c.hasChildren && {
                    "& > *": {
                        visibility: "hidden"
                    }
                }, c.hasChildren && !c.width && {
                    maxWidth: "fit-content"
                }, c.hasChildren && !c.height && {
                    height: "auto"
                })
            }, a => {
                let {
                    ownerState: b
                } = a;
                return "pulse" === b.animation && (0, r.m)(d || (d = u()), y)
            }, a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return "wave" === b.animation && (0, r.m)(e || (e = v()), z, (c.vars || c).palette.action.hover)
            }),
            B = h.forwardRef(function(a, b) {
                let c = (0, q.u)({
                        props: a,
                        name: "MuiSkeleton"
                    }),
                    {
                        animation: d = "pulse",
                        className: e,
                        component: f = "span",
                        height: g,
                        style: h,
                        variant: i = "text",
                        width: j
                    } = c,
                    n = (0, k._)(c, x),
                    p = (0, l._)({}, c, {
                        animation: d,
                        component: f,
                        variant: i,
                        hasChildren: !!n.children
                    }),
                    r = (a => {
                        let {
                            classes: b,
                            variant: c,
                            animation: d,
                            hasChildren: e,
                            width: f,
                            height: g
                        } = a;
                        return (0, m.a)({
                            root: ["root", c, d, e && "withChildren", e && !f && "fitContent", e && !g && "heightAuto"]
                        }, w, b)
                    })(p);
                return (0, o.jsx)(A, (0, l._)({
                    as: f,
                    ref: b,
                    className: (0, m.c)(r.root, e),
                    ownerState: p
                }, n, {
                    style: (0, l._)({
                        width: j,
                        height: g
                    }, h)
                }))
            });
        var C = (0, i.f)({
                name: "Skeleton"
            })(function(a) {
                return {
                    root: {
                        backgroundColor: a.palette.states.hover
                    },
                    wave: {
                        backgroundColor: a.palette.states.focus
                    },
                    rectangular: (0, g._)({}, a.border.radius.large),
                    square: {
                        borderRadius: "0px"
                    }
                }
            }),
            D = {
                text: "text",
                rectangular: "rectangular",
                circular: "circular",
                square: "rectangular"
            },
            E = (0, h.forwardRef)(function(a, b) {
                var c, d = a.variant,
                    e = void 0 === d ? "text" : d,
                    f = a.animate,
                    i = a.classes,
                    k = a.className,
                    l = (0, g.a)(a, ["variant", "animate", "classes", "className"]),
                    m = C(void 0, {
                        props: {
                            classes: (0, j.f)(i, k)
                        }
                    }),
                    n = m.classes,
                    o = n.square,
                    p = n.rectangular,
                    q = (0, g.a)(n, ["square", "rectangular"]),
                    r = m.cx;
                return h.default.createElement(B, (0, g._)({}, l, {
                    variant: D[e],
                    animation: !!(void 0 !== f && f) && "wave",
                    classes: (0, g._)((0, g._)({}, q), {
                        rectangular: r(p, ((c = {})[o] = "square" === e, c))
                    }),
                    ref: b
                }))
            });
        a.s(["f", 0, E], 646555)
    }]);
})()

//# debugId=252f3ab3-34c1-bbdd-386d-500b5422e80d
//# sourceMappingURL=2t4c3ugmr_8tv.js.map