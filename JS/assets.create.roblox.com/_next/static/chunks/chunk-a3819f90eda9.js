;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "6b12cc36-8197-06dc-4138-c3672b201f91")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 110592, a => {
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
                description: (0, b.u)(a, "description") ? a.description : void 0
            }
        }

        function h(a) {
            var c;
            return null == (c = a) ? c : {
                requestedUsername: (0, b.u)(c, "requestedUsername") ? c.requestedUsername : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0
            }
        }

        function i(a) {
            var c;
            return null == (c = a) ? c : {
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0
            }
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                previousUsernames: (0, b.u)(c, "previousUsernames") ? c.previousUsernames : void 0,
                hasVerifiedBadge: (0, b.u)(c, "hasVerifiedBadge") ? c.hasVerifiedBadge : void 0,
                id: (0, b.u)(c, "id") ? c.id : void 0,
                name: (0, b.u)(c, "name") ? c.name : void 0,
                displayName: (0, b.u)(c, "displayName") ? c.displayName : void 0
            }
        }

        function k(a) {
            var c;
            return null == (c = a) ? c : {
                name: (0, b.u)(c, "name") ? c.name : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;
        var l = b._;

        function m() {
            return null !== l && l.apply(this, arguments) || this
        }
        d(m, l), m.prototype.v1BirthdateGetRaw = function(a) {
            return e(this, void 0, void 0, function() {
                var c, d, e;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/birthdate",
                                schemaPath: "/v1/birthdate",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return e = f.sent(), [2, new b.H(e, function(a) {
                                return null == a ? a : {
                                    birthMonth: (0, b.u)(a, "birthMonth") ? a.birthMonth : void 0,
                                    birthDay: (0, b.u)(a, "birthDay") ? a.birthDay : void 0,
                                    birthYear: (0, b.u)(a, "birthYear") ? a.birthYear : void 0
                                }
                            })]
                    }
                })
            })
        }, m.prototype.v1BirthdateGet = function(a) {
            return e(this, void 0, void 0, function() {
                return f(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.v1BirthdateGetRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }, m.prototype.v1BirthdatePostRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1BirthdatePost.");
                            return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/birthdate",
                                schemaPath: "/v1/birthdate",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        birthMonth: a.birthMonth,
                                        birthDay: a.birthDay,
                                        birthYear: a.birthYear,
                                        password: a.password
                                    }
                                }(a.request)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g)]
                    }
                })
            })
        }, m.prototype.v1BirthdatePost = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1BirthdatePostRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, m.prototype.v1DescriptionGetRaw = function(a) {
            return e(this, void 0, void 0, function() {
                var c, d, e;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/description",
                                schemaPath: "/v1/description",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return e = f.sent(), [2, new b.H(e, function(a) {
                                return g(a)
                            })]
                    }
                })
            })
        }, m.prototype.v1DescriptionGet = function(a) {
            return e(this, void 0, void 0, function() {
                return f(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.v1DescriptionGetRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }, m.prototype.v1DescriptionPostRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, h;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1DescriptionPost.");
                            return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/description",
                                schemaPath: "/v1/description",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        description: a.description
                                    }
                                }(a.request)
                            }, c)];
                        case 1:
                            return h = f.sent(), [2, new b.H(h, function(a) {
                                return g(a)
                            })]
                    }
                })
            })
        }, m.prototype.v1DescriptionPost = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1DescriptionPostRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, m.prototype.v1GenderGetRaw = function(a) {
            return e(this, void 0, void 0, function() {
                var c, d, e;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return c = {}, d = {}, [4, this.request({
                                path: "/v1/gender",
                                schemaPath: "/v1/gender",
                                method: "GET",
                                headers: d,
                                query: c
                            }, a)];
                        case 1:
                            return e = f.sent(), [2, new b.H(e, function(a) {
                                return null == a ? a : {
                                    gender: (0, b.u)(a, "gender") ? a.gender : void 0
                                }
                            })]
                    }
                })
            })
        }, m.prototype.v1GenderGet = function(a) {
            return e(this, void 0, void 0, function() {
                return f(this, function(b) {
                    switch (b.label) {
                        case 0:
                            return [4, this.v1GenderGetRaw(a)];
                        case 1:
                            return [4, b.sent().value()];
                        case 2:
                            return [2, b.sent()]
                    }
                })
            })
        }, m.prototype.v1GenderPostRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GenderPost.");
                            return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/gender",
                                schemaPath: "/v1/gender",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        gender: a.gender
                                    }
                                }(a.request)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g)]
                    }
                })
            })
        }, m.prototype.v1GenderPost = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.v1GenderPostRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        };
        var n = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.v1DisplayNamesValidateGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.displayName || void 0 === a.displayName) throw new b.w("displayName", "Required parameter requestParameters.displayName was null or undefined when calling v1DisplayNamesValidateGet.");
                                    if (null === a.birthdate || void 0 === a.birthdate) throw new b.w("birthdate", "Required parameter requestParameters.birthdate was null or undefined when calling v1DisplayNamesValidateGet.");
                                    return d = {}, void 0 !== a.displayName && (d.displayName = a.displayName), void 0 !== a.birthdate && (d.birthdate = a.birthdate.toISOString()), e = {}, [4, this.request({
                                        path: "/v1/display-names/validate",
                                        schemaPath: "/v1/display-names/validate",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, c.prototype.v1DisplayNamesValidateGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1DisplayNamesValidateGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdDisplayNamesPatchRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdDisplayNamesPatch.");
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UsersUserIdDisplayNamesPatch.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/users/{userId}/display-names".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/display-names",
                                        method: "PATCH",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                newDisplayName: a.newDisplayName
                                            }
                                        }(a.request)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdDisplayNamesPatch = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdDisplayNamesPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdDisplayNamesValidateGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdDisplayNamesValidateGet.");
                                    if (null === a.displayName || void 0 === a.displayName) throw new b.w("displayName", "Required parameter requestParameters.displayName was null or undefined when calling v1UsersUserIdDisplayNamesValidateGet.");
                                    return d = {}, void 0 !== a.displayName && (d.displayName = a.displayName), e = {}, [4, this.request({
                                        path: "/v1/users/{userId}/display-names/validate".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/display-names/validate",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdDisplayNamesValidateGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdDisplayNamesValidateGetRaw(a, b)];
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
                return d(c, a), c.prototype.v1UsersSearchGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.keyword || void 0 === a.keyword) throw new b.w("keyword", "Required parameter requestParameters.keyword was null or undefined when calling v1UsersSearchGet.");
                                    return d = {}, void 0 !== a.keyword && (d.keyword = a.keyword), void 0 !== a.sessionId && (d.sessionId = a.sessionId), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), e = {}, [4, this.request({
                                        path: "/v1/users/search",
                                        schemaPath: "/v1/users/search",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(j) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersSearchGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersSearchGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            p = (function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                d(c, a), c.prototype.v1UsersUserIdUsernameHistoryGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdUsernameHistoryGet.");
                                    return d = {}, void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), e = {}, [4, this.request({
                                        path: "/v1/users/{userId}/username-history".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/username-history",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? a.data.map(k) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdUsernameHistoryGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdUsernameHistoryGetRaw(a, b)];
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
                return d(c, a), c.prototype.v1UsernamesUsersPostRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UsernamesUsersPost.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/usernames/users",
                                        schemaPath: "/v1/usernames/users",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                usernames: a.usernames,
                                                excludeBannedUsers: a.excludeBannedUsers
                                            }
                                        }(a.request)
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
                }, c.prototype.v1UsernamesUsersPost = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsernamesUsersPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedAgeBracketGetRaw = function(a) {
                    return e(this, void 0, void 0, function() {
                        var c, d, e;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/users/authenticated/age-bracket",
                                        schemaPath: "/v1/users/authenticated/age-bracket",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, a)];
                                case 1:
                                    return e = f.sent(), [2, new b.H(e, function(a) {
                                        return null == a ? a : {
                                            ageBracket: (0, b.u)(a, "ageBracket") ? a.ageBracket : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedAgeBracketGet = function(a) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1UsersAuthenticatedAgeBracketGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedCountryCodeGetRaw = function(a) {
                    return e(this, void 0, void 0, function() {
                        var c, d, e;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/users/authenticated/country-code",
                                        schemaPath: "/v1/users/authenticated/country-code",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, a)];
                                case 1:
                                    return e = f.sent(), [2, new b.H(e, function(a) {
                                        return null == a ? a : {
                                            countryCode: (0, b.u)(a, "countryCode") ? a.countryCode : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedCountryCodeGet = function(a) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1UsersAuthenticatedCountryCodeGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedGetRaw = function(a) {
                    return e(this, void 0, void 0, function() {
                        var c, d, e;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/users/authenticated",
                                        schemaPath: "/v1/users/authenticated",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, a)];
                                case 1:
                                    return e = f.sent(), [2, new b.H(e, function(a) {
                                        return null == a ? a : {
                                            id: (0, b.u)(a, "id") ? a.id : void 0,
                                            name: (0, b.u)(a, "name") ? a.name : void 0,
                                            displayName: (0, b.u)(a, "displayName") ? a.displayName : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedGet = function(a) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1UsersAuthenticatedGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedRolesGetRaw = function(a) {
                    return e(this, void 0, void 0, function() {
                        var c, d, e;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/users/authenticated/roles",
                                        schemaPath: "/v1/users/authenticated/roles",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, a)];
                                case 1:
                                    return e = f.sent(), [2, new b.H(e, function(a) {
                                        return null == a ? a : {
                                            roles: (0, b.u)(a, "roles") ? a.roles : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersAuthenticatedRolesGet = function(a) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v1UsersAuthenticatedRolesGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersPostRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.request || void 0 === a.request) throw new b.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UsersPost.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json", [4, this.request({
                                        path: "/v1/users",
                                        schemaPath: "/v1/users",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                userIds: a.userIds,
                                                excludeBannedUsers: a.excludeBannedUsers
                                            }
                                        }(a.request)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            data: (0, b.u)(a, "data") ? a.data.map(i) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersPost = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdGetRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdGet.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/users/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            description: (0, b.u)(a, "description") ? a.description : void 0,
                                            created: (0, b.u)(a, "created") ? new Date(a.created) : void 0,
                                            isBanned: (0, b.u)(a, "isBanned") ? a.isBanned : void 0,
                                            externalAppDisplayName: (0, b.u)(a, "externalAppDisplayName") ? a.externalAppDisplayName : void 0,
                                            hasVerifiedBadge: (0, b.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0,
                                            id: (0, b.u)(a, "id") ? a.id : void 0,
                                            name: (0, b.u)(a, "name") ? a.name : void 0,
                                            displayName: (0, b.u)(a, "displayName") ? a.displayName : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.v1UsersUserIdGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1UsersUserIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._));
        a.s(["V", 0, {
            NUMBER_10: 10,
            NUMBER_25: 25,
            NUMBER_50: 50,
            NUMBER_100: 100
        }, "h", 0, p, "p", 0, n, "y", 0, o])
    }, 60584, 769747, a => {
        var b, c, d, e, f, g, h, i, j, k, l, m = a.i(643766),
            n = a.i(402793),
            o = a.i(854530),
            p = a.i(422176),
            q = a.i(284412),
            r = a.i(261554),
            s = a.i(176522),
            t = a.i(823255),
            u = a.i(397740),
            v = (b = new WeakMap, c = new WeakMap, d = new WeakMap, e = new WeakMap, f = new WeakSet, class extends t.f {
                setOptions(a) {
                    this.options = a, this.updateGcTime(this.options.gcTime)
                }
                get meta() {
                    return this.options.meta
                }
                addObserver(a) {
                    (0, n._)(this, c).includes(a) || ((0, n._)(this, c).push(a), this.clearGcTimeout(), (0, n._)(this, d).notify({
                        type: "observerAdded",
                        mutation: this,
                        observer: a
                    }))
                }
                removeObserver(a) {
                    (0, p._)(this, c, (0, n._)(this, c).filter(b => b !== a)), this.scheduleGc(), (0, n._)(this, d).notify({
                        type: "observerRemoved",
                        mutation: this,
                        observer: a
                    })
                }
                optionalRemove() {
                    (0, n._)(this, c).length || ("pending" === this.state.status ? this.scheduleGc() : (0, n._)(this, d).remove(this))
                }
                continue () {
                    var a, b;
                    return null != (a = null == (b = (0, n._)(this, e)) ? void 0 : b.continue()) ? a : this.execute(this.state.variables)
                }
                async execute(a) {
                    var c, g, h, i, j, k, l, m, o, r, s, t, v, w, y, z, A, B, C, D, E;
                    let F = () => {
                            (0, q._)(this, f, x).call(this, {
                                type: "continue"
                            })
                        },
                        G = {
                            client: (0, n._)(this, b),
                            meta: this.options.meta,
                            mutationKey: this.options.mutationKey
                        };
                    (0, p._)(this, e, (0, u.v)({
                        fn: () => this.options.mutationFn ? this.options.mutationFn(a, G) : Promise.reject(Error("No mutationFn found")),
                        onFail: (a, b) => {
                            (0, q._)(this, f, x).call(this, {
                                type: "failed",
                                failureCount: a,
                                error: b
                            })
                        },
                        onPause: () => {
                            (0, q._)(this, f, x).call(this, {
                                type: "pause"
                            })
                        },
                        onContinue: F,
                        retry: null != (c = this.options.retry) ? c : 0,
                        retryDelay: this.options.retryDelay,
                        networkMode: this.options.networkMode,
                        canRun: () => (0, n._)(this, d).canRun(this)
                    }));
                    let H = "pending" === this.state.status,
                        I = !(0, n._)(this, e).canStart();
                    try {
                        if (H) F();
                        else {
                            (0, q._)(this, f, x).call(this, {
                                type: "pending",
                                variables: a,
                                isPaused: I
                            }), await (null == (r = (s = (0, n._)(this, d).config).onMutate) ? void 0 : r.call(s, a, this, G));
                            let b = await (null == (t = (v = this.options).onMutate) ? void 0 : t.call(v, a, G));
                            b !== this.state.context && (0, q._)(this, f, x).call(this, {
                                type: "pending",
                                context: b,
                                variables: a,
                                isPaused: I
                            })
                        }
                        let b = await (0, n._)(this, e).start();
                        return await (null == (g = (h = (0, n._)(this, d).config).onSuccess) ? void 0 : g.call(h, b, a, this.state.context, this, G)), await (null == (i = (j = this.options).onSuccess) ? void 0 : i.call(j, b, a, this.state.context, G)), await (null == (k = (l = (0, n._)(this, d).config).onSettled) ? void 0 : k.call(l, b, null, this.state.variables, this.state.context, this, G)), await (null == (m = (o = this.options).onSettled) ? void 0 : m.call(o, b, null, a, this.state.context, G)), (0, q._)(this, f, x).call(this, {
                            type: "success",
                            data: b
                        }), b
                    } catch (b) {
                        try {
                            throw await (null == (w = (y = (0, n._)(this, d).config).onError) ? void 0 : w.call(y, b, a, this.state.context, this, G)), await (null == (z = (A = this.options).onError) ? void 0 : z.call(A, b, a, this.state.context, G)), await (null == (B = (C = (0, n._)(this, d).config).onSettled) ? void 0 : B.call(C, void 0, b, this.state.variables, this.state.context, this, G)), await (null == (D = (E = this.options).onSettled) ? void 0 : D.call(E, void 0, b, a, this.state.context, G)), b
                        } finally {
                            (0, q._)(this, f, x).call(this, {
                                type: "error",
                                error: b
                            })
                        }
                    } finally {
                        (0, n._)(this, d).runNext(this)
                    }
                }
                constructor(a) {
                    super(), (0, r._)(this, f), (0, o._)(this, b, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, c, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, d, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, e, {
                        writable: !0,
                        value: void 0
                    }), (0, p._)(this, b, a.client), this.mutationId = a.mutationId, (0, p._)(this, d, a.mutationCache), (0, p._)(this, c, []), this.state = a.state || w(), this.setOptions(a.options), this.scheduleGc()
                }
            });

        function w() {
            return {
                context: void 0,
                data: void 0,
                error: null,
                failureCount: 0,
                failureReason: null,
                isPaused: !1,
                status: "idle",
                variables: void 0,
                submittedAt: 0
            }
        }

        function x(a) {
            this.state = (b => {
                switch (a.type) {
                    case "failed":
                        return {
                            ...b, failureCount: a.failureCount, failureReason: a.error
                        };
                    case "pause":
                        return {
                            ...b, isPaused: !0
                        };
                    case "continue":
                        return {
                            ...b, isPaused: !1
                        };
                    case "pending":
                        return {
                            ...b, context: a.context, data: void 0, failureCount: 0, failureReason: null, error: null, isPaused: a.isPaused, status: "pending", variables: a.variables, submittedAt: Date.now()
                        };
                    case "success":
                        return {
                            ...b, data: a.data, failureCount: 0, failureReason: null, error: null, status: "success", isPaused: !1
                        };
                    case "error":
                        return {
                            ...b, data: void 0, error: a.error, failureCount: b.failureCount + 1, failureReason: a.error, isPaused: !1, status: "error"
                        }
                }
            })(this.state), s.f.batch(() => {
                (0, n._)(this, c).forEach(b => {
                    b.onMutationUpdate(a)
                }), (0, n._)(this, d).notify({
                    mutation: this,
                    type: "updated",
                    action: a
                })
            })
        }
        a.s(["I", 0, v, "r", 0, w], 769747);
        var y = a.i(455596),
            z = a.i(463146),
            A = (g = new WeakMap, h = new WeakMap, i = new WeakMap, j = new WeakMap, k = new WeakSet, l = new WeakSet, class extends y.f {
                bindMethods() {
                    this.mutate = this.mutate.bind(this), this.reset = this.reset.bind(this)
                }
                setOptions(a) {
                    var b;
                    let c = this.options;
                    this.options = (0, n._)(this, g).defaultMutationOptions(a), (0, z.U)(this.options, c) || (0, n._)(this, g).getMutationCache().notify({
                        type: "observerOptionsUpdated",
                        mutation: (0, n._)(this, i),
                        observer: this
                    }), (null == c ? void 0 : c.mutationKey) && this.options.mutationKey && (0, z.q)(c.mutationKey) !== (0, z.q)(this.options.mutationKey) ? this.reset() : (null == (b = (0, n._)(this, i)) ? void 0 : b.state.status) === "pending" && (0, n._)(this, i).setOptions(this.options)
                }
                onUnsubscribe() {
                    if (!this.hasListeners()) {
                        var a;
                        null == (a = (0, n._)(this, i)) || a.removeObserver(this)
                    }
                }
                onMutationUpdate(a) {
                    (0, q._)(this, k, B).call(this), (0, q._)(this, l, C).call(this, a)
                }
                getCurrentResult() {
                    return (0, n._)(this, h)
                }
                reset() {
                    var a;
                    null == (a = (0, n._)(this, i)) || a.removeObserver(this), (0, p._)(this, i, void 0), (0, q._)(this, k, B).call(this), (0, q._)(this, l, C).call(this)
                }
                mutate(a, b) {
                    var c;
                    return (0, p._)(this, j, b), null == (c = (0, n._)(this, i)) || c.removeObserver(this), (0, p._)(this, i, (0, n._)(this, g).getMutationCache().build((0, n._)(this, g), this.options)), (0, n._)(this, i).addObserver(this), (0, n._)(this, i).execute(a)
                }
                constructor(a, b) {
                    super(), (0, r._)(this, k), (0, r._)(this, l), (0, o._)(this, g, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, h, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, i, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, j, {
                        writable: !0,
                        value: void 0
                    }), (0, p._)(this, g, a), this.setOptions(b), this.bindMethods(), (0, q._)(this, k, B).call(this)
                }
            });

        function B() {
            var a, b;
            let c = null != (a = null == (b = (0, n._)(this, i)) ? void 0 : b.state) ? a : w();
            (0, p._)(this, h, {
                ...c,
                isPending: "pending" === c.status,
                isSuccess: "success" === c.status,
                isError: "error" === c.status,
                isIdle: "idle" === c.status,
                mutate: this.mutate,
                reset: this.reset
            })
        }

        function C(a) {
            s.f.batch(() => {
                if ((0, n._)(this, j) && this.hasListeners()) {
                    var b, c, d, e, f, i, k, l;
                    let m = (0, n._)(this, h).variables,
                        o = (0, n._)(this, h).context,
                        p = {
                            client: (0, n._)(this, g),
                            meta: this.options.meta,
                            mutationKey: this.options.mutationKey
                        };
                    (null == a ? void 0 : a.type) === "success" ? (null == (b = (c = (0, n._)(this, j)).onSuccess) || b.call(c, a.data, m, o, p), null == (d = (e = (0, n._)(this, j)).onSettled) || d.call(e, a.data, null, m, o, p)) : (null == a ? void 0 : a.type) === "error" && (null == (f = (i = (0, n._)(this, j)).onError) || f.call(i, a.error, m, o, p), null == (k = (l = (0, n._)(this, j)).onSettled) || k.call(l, void 0, a.error, m, o, p))
                }
                this.listeners.forEach(a => {
                    a((0, n._)(this, h))
                })
            })
        }
        var D = a.i(228096);
        a.s(["f", 0, function(a, b) {
            let c = (0, D.d)(b),
                [d] = m.useState(() => new A(c, a));
            m.useEffect(() => {
                d.setOptions(a)
            }, [d, a]);
            let e = m.useSyncExternalStore(m.useCallback(a => d.subscribe(s.f.batchCalls(a)), [d]), () => d.getCurrentResult(), () => d.getCurrentResult()),
                f = m.useCallback((a, b) => {
                    d.mutate(a, b).catch(z.z)
                }, [d]);
            if (e.error && (0, z.Z)(d.options.throwOnError, [e.error])) throw e.error;
            return {
                ...e,
                mutate: f,
                mutateAsync: e.mutate
            }
        }], 60584)
    }, 272593, 650502, a => {
        var b = a.i(415858),
            c = a.i(215955);

        function d(a) {
            return "https://".concat(a, ".").concat("roblox.com")
        }

        function e(a) {
            return "".concat("https://apis.roblox.com", "/").concat(a)
        }
        a.s(["V", 0, d, "l", 0, e], 650502), a.s(["f", 0, function(a, f, g) {
            var h, i;
            let j = "bedev1" === f ? d(a) : e(a),
                k = null == (h = null == g ? void 0 : g.enableMrRouter) || h;
            return new b.x({
                robloxSiteDomain: "roblox.com",
                basePath: j,
                credentials: null != (i = null == g ? void 0 : g.credentials) ? i : "include",
                unifiedLogger: c.f,
                enableMrRouter: k,
                ...(null == g ? void 0 : g.middleware) && {
                    middleware: g.middleware
                },
                ...(null == g ? void 0 : g.enableBoundAuthToken) !== void 0 && {
                    enableBoundAuthToken: g.enableBoundAuthToken
                },
                ...(null == g ? void 0 : g.boundAuthTokenLoadTimeout) !== void 0 && {
                    boundAuthTokenLoadTimeout: g.boundAuthTokenLoadTimeout
                },
                ...(null == g ? void 0 : g.boundAuthTokenDataTimeout) !== void 0 && {
                    boundAuthTokenDataTimeout: g.boundAuthTokenDataTimeout
                }
            })
        }], 272593)
    }]);
})()

//# debugId=6b12cc36-8197-06dc-4138-c3672b201f91
//# sourceMappingURL=3-aw1zwc-x7yw.js.map