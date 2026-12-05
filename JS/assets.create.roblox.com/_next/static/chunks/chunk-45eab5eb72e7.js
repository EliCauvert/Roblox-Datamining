;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "0d1e8505-fb41-f16b-d45c-863d7ca0b205")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 110592, e => {
    "use strict";
    var t = e.i(415858),
        a = function(e, t) {
            return (a = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var a in t) Object.prototype.hasOwnProperty.call(t, a) && (e[a] = t[a])
            })(e, t)
        };

    function r(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

        function r() {
            this.constructor = e
        }
        a(e, t), e.prototype = null === t ? Object.create(t) : (r.prototype = t.prototype, new r)
    }

    function n(e, t, a, r) {
        return new(a || (a = Promise))(function(n, o) {
            function i(e) {
                try {
                    c(r.next(e))
                } catch (e) {
                    o(e)
                }
            }

            function s(e) {
                try {
                    c(r.throw(e))
                } catch (e) {
                    o(e)
                }
            }

            function c(e) {
                var t;
                e.done ? n(e.value) : ((t = e.value) instanceof a ? t : new a(function(e) {
                    e(t)
                })).then(i, s)
            }
            c((r = r.apply(e, t || [])).next())
        })
    }

    function o(e, t) {
        var a, r, n, o = {
                label: 0,
                sent: function() {
                    if (1 & n[0]) throw n[1];
                    return n[1]
                },
                trys: [],
                ops: []
            },
            i = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return i.next = s(0), i.throw = s(1), i.return = s(2), "function" == typeof Symbol && (i[Symbol.iterator] = function() {
            return this
        }), i;

        function s(s) {
            return function(c) {
                var l = [s, c];
                if (a) throw TypeError("Generator is already executing.");
                for (; i && (i = 0, l[0] && (o = 0)), o;) try {
                    if (a = 1, r && (n = 2 & l[0] ? r.return : l[0] ? r.throw || ((n = r.return) && n.call(r), 0) : r.next) && !(n = n.call(r, l[1])).done) return n;
                    switch (r = 0, n && (l = [2 & l[0], n.value]), l[0]) {
                        case 0:
                        case 1:
                            n = l;
                            break;
                        case 4:
                            return o.label++, {
                                value: l[1],
                                done: !1
                            };
                        case 5:
                            o.label++, r = l[1], l = [0];
                            continue;
                        case 7:
                            l = o.ops.pop(), o.trys.pop();
                            continue;
                        default:
                            if (!(n = (n = o.trys).length > 0 && n[n.length - 1]) && (6 === l[0] || 2 === l[0])) {
                                o = 0;
                                continue
                            }
                            if (3 === l[0] && (!n || l[1] > n[0] && l[1] < n[3])) {
                                o.label = l[1];
                                break
                            }
                            if (6 === l[0] && o.label < n[1]) {
                                o.label = n[1], n = l;
                                break
                            }
                            if (n && o.label < n[2]) {
                                o.label = n[2], o.ops.push(l);
                                break
                            }
                            n[2] && o.ops.pop(), o.trys.pop();
                            continue
                    }
                    l = t.call(e, o)
                } catch (e) {
                    l = [6, e], r = 0
                } finally {
                    a = n = 0
                }
                if (5 & l[0]) throw l[1];
                return {
                    value: l[0] ? l[1] : void 0,
                    done: !0
                }
            }
        }
    }

    function i(e, a) {
        return null == e ? e : {
            description: (0, t.u)(e, "description") ? e.description : void 0
        }
    }

    function s(e) {
        var a;
        return null == (a = e) ? a : {
            requestedUsername: (0, t.u)(a, "requestedUsername") ? a.requestedUsername : void 0,
            hasVerifiedBadge: (0, t.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0,
            id: (0, t.u)(a, "id") ? a.id : void 0,
            name: (0, t.u)(a, "name") ? a.name : void 0,
            displayName: (0, t.u)(a, "displayName") ? a.displayName : void 0
        }
    }

    function c(e) {
        var a;
        return null == (a = e) ? a : {
            hasVerifiedBadge: (0, t.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0,
            id: (0, t.u)(a, "id") ? a.id : void 0,
            name: (0, t.u)(a, "name") ? a.name : void 0,
            displayName: (0, t.u)(a, "displayName") ? a.displayName : void 0
        }
    }

    function l(e) {
        var a;
        return null == (a = e) ? a : {
            previousUsernames: (0, t.u)(a, "previousUsernames") ? a.previousUsernames : void 0,
            hasVerifiedBadge: (0, t.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0,
            id: (0, t.u)(a, "id") ? a.id : void 0,
            name: (0, t.u)(a, "name") ? a.name : void 0,
            displayName: (0, t.u)(a, "displayName") ? a.displayName : void 0
        }
    }

    function u(e) {
        var a;
        return null == (a = e) ? a : {
            name: (0, t.u)(a, "name") ? a.name : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;
    var d = t._;

    function h() {
        return null !== d && d.apply(this, arguments) || this
    }
    r(h, d), h.prototype.v1BirthdateGetRaw = function(e) {
        return n(this, void 0, void 0, function() {
            var a, r, n;
            return o(this, function(o) {
                switch (o.label) {
                    case 0:
                        return a = {}, r = {}, [4, this.request({
                            path: "/v1/birthdate",
                            schemaPath: "/v1/birthdate",
                            method: "GET",
                            headers: r,
                            query: a
                        }, e)];
                    case 1:
                        return n = o.sent(), [2, new t.H(n, function(e) {
                            return null == e ? e : {
                                birthMonth: (0, t.u)(e, "birthMonth") ? e.birthMonth : void 0,
                                birthDay: (0, t.u)(e, "birthDay") ? e.birthDay : void 0,
                                birthYear: (0, t.u)(e, "birthYear") ? e.birthYear : void 0
                            }
                        })]
                }
            })
        })
    }, h.prototype.v1BirthdateGet = function(e) {
        return n(this, void 0, void 0, function() {
            return o(this, function(t) {
                switch (t.label) {
                    case 0:
                        return [4, this.v1BirthdateGetRaw(e)];
                    case 1:
                        return [4, t.sent().value()];
                    case 2:
                        return [2, t.sent()]
                }
            })
        })
    }, h.prototype.v1BirthdatePostRaw = function(e, a) {
        return n(this, void 0, void 0, function() {
            var r, n, i;
            return o(this, function(o) {
                switch (o.label) {
                    case 0:
                        if (null === e.request || void 0 === e.request) throw new t.w("request", "Required parameter requestParameters.request was null or undefined when calling v1BirthdatePost.");
                        return r = {}, (n = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/birthdate",
                            schemaPath: "/v1/birthdate",
                            method: "POST",
                            headers: n,
                            query: r,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    birthMonth: e.birthMonth,
                                    birthDay: e.birthDay,
                                    birthYear: e.birthYear,
                                    password: e.password
                                }
                            }(e.request)
                        }, a)];
                    case 1:
                        return i = o.sent(), [2, new t.H(i)]
                }
            })
        })
    }, h.prototype.v1BirthdatePost = function(e, t) {
        return n(this, void 0, void 0, function() {
            return o(this, function(a) {
                switch (a.label) {
                    case 0:
                        return [4, this.v1BirthdatePostRaw(e, t)];
                    case 1:
                        return [4, a.sent().value()];
                    case 2:
                        return [2, a.sent()]
                }
            })
        })
    }, h.prototype.v1DescriptionGetRaw = function(e) {
        return n(this, void 0, void 0, function() {
            var a, r, n;
            return o(this, function(o) {
                switch (o.label) {
                    case 0:
                        return a = {}, r = {}, [4, this.request({
                            path: "/v1/description",
                            schemaPath: "/v1/description",
                            method: "GET",
                            headers: r,
                            query: a
                        }, e)];
                    case 1:
                        return n = o.sent(), [2, new t.H(n, function(e) {
                            return i(e)
                        })]
                }
            })
        })
    }, h.prototype.v1DescriptionGet = function(e) {
        return n(this, void 0, void 0, function() {
            return o(this, function(t) {
                switch (t.label) {
                    case 0:
                        return [4, this.v1DescriptionGetRaw(e)];
                    case 1:
                        return [4, t.sent().value()];
                    case 2:
                        return [2, t.sent()]
                }
            })
        })
    }, h.prototype.v1DescriptionPostRaw = function(e, a) {
        return n(this, void 0, void 0, function() {
            var r, n, s;
            return o(this, function(o) {
                switch (o.label) {
                    case 0:
                        if (null === e.request || void 0 === e.request) throw new t.w("request", "Required parameter requestParameters.request was null or undefined when calling v1DescriptionPost.");
                        return r = {}, (n = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/description",
                            schemaPath: "/v1/description",
                            method: "POST",
                            headers: n,
                            query: r,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    description: e.description
                                }
                            }(e.request)
                        }, a)];
                    case 1:
                        return s = o.sent(), [2, new t.H(s, function(e) {
                            return i(e)
                        })]
                }
            })
        })
    }, h.prototype.v1DescriptionPost = function(e, t) {
        return n(this, void 0, void 0, function() {
            return o(this, function(a) {
                switch (a.label) {
                    case 0:
                        return [4, this.v1DescriptionPostRaw(e, t)];
                    case 1:
                        return [4, a.sent().value()];
                    case 2:
                        return [2, a.sent()]
                }
            })
        })
    }, h.prototype.v1GenderGetRaw = function(e) {
        return n(this, void 0, void 0, function() {
            var a, r, n;
            return o(this, function(o) {
                switch (o.label) {
                    case 0:
                        return a = {}, r = {}, [4, this.request({
                            path: "/v1/gender",
                            schemaPath: "/v1/gender",
                            method: "GET",
                            headers: r,
                            query: a
                        }, e)];
                    case 1:
                        return n = o.sent(), [2, new t.H(n, function(e) {
                            return null == e ? e : {
                                gender: (0, t.u)(e, "gender") ? e.gender : void 0
                            }
                        })]
                }
            })
        })
    }, h.prototype.v1GenderGet = function(e) {
        return n(this, void 0, void 0, function() {
            return o(this, function(t) {
                switch (t.label) {
                    case 0:
                        return [4, this.v1GenderGetRaw(e)];
                    case 1:
                        return [4, t.sent().value()];
                    case 2:
                        return [2, t.sent()]
                }
            })
        })
    }, h.prototype.v1GenderPostRaw = function(e, a) {
        return n(this, void 0, void 0, function() {
            var r, n, i;
            return o(this, function(o) {
                switch (o.label) {
                    case 0:
                        if (null === e.request || void 0 === e.request) throw new t.w("request", "Required parameter requestParameters.request was null or undefined when calling v1GenderPost.");
                        return r = {}, (n = {})["Content-Type"] = "application/json", [4, this.request({
                            path: "/v1/gender",
                            schemaPath: "/v1/gender",
                            method: "POST",
                            headers: n,
                            query: r,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    gender: e.gender
                                }
                            }(e.request)
                        }, a)];
                    case 1:
                        return i = o.sent(), [2, new t.H(i)]
                }
            })
        })
    }, h.prototype.v1GenderPost = function(e, t) {
        return n(this, void 0, void 0, function() {
            return o(this, function(a) {
                switch (a.label) {
                    case 0:
                        return [4, this.v1GenderPostRaw(e, t)];
                    case 1:
                        return [4, a.sent().value()];
                    case 2:
                        return [2, a.sent()]
                }
            })
        })
    };
    var p = function(e) {
            function a() {
                return null !== e && e.apply(this, arguments) || this
            }
            return r(a, e), a.prototype.v1DisplayNamesValidateGetRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.displayName || void 0 === e.displayName) throw new t.w("displayName", "Required parameter requestParameters.displayName was null or undefined when calling v1DisplayNamesValidateGet.");
                                if (null === e.birthdate || void 0 === e.birthdate) throw new t.w("birthdate", "Required parameter requestParameters.birthdate was null or undefined when calling v1DisplayNamesValidateGet.");
                                return r = {}, void 0 !== e.displayName && (r.displayName = e.displayName), void 0 !== e.birthdate && (r.birthdate = e.birthdate.toISOString()), n = {}, [4, this.request({
                                    path: "/v1/display-names/validate",
                                    schemaPath: "/v1/display-names/validate",
                                    method: "GET",
                                    headers: n,
                                    query: r
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i)]
                        }
                    })
                })
            }, a.prototype.v1DisplayNamesValidateGet = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1DisplayNamesValidateGetRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdDisplayNamesPatchRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdDisplayNamesPatch.");
                                if (null === e.request || void 0 === e.request) throw new t.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UsersUserIdDisplayNamesPatch.");
                                return r = {}, (n = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/users/{userId}/display-names".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                    schemaPath: "/v1/users/{userId}/display-names",
                                    method: "PATCH",
                                    headers: n,
                                    query: r,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            newDisplayName: e.newDisplayName
                                        }
                                    }(e.request)
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i)]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdDisplayNamesPatch = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsersUserIdDisplayNamesPatchRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdDisplayNamesValidateGetRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdDisplayNamesValidateGet.");
                                if (null === e.displayName || void 0 === e.displayName) throw new t.w("displayName", "Required parameter requestParameters.displayName was null or undefined when calling v1UsersUserIdDisplayNamesValidateGet.");
                                return r = {}, void 0 !== e.displayName && (r.displayName = e.displayName), n = {}, [4, this.request({
                                    path: "/v1/users/{userId}/display-names/validate".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                    schemaPath: "/v1/users/{userId}/display-names/validate",
                                    method: "GET",
                                    headers: n,
                                    query: r
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i)]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdDisplayNamesValidateGet = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsersUserIdDisplayNamesValidateGetRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a
        }(t._),
        v = function(e) {
            function a() {
                return null !== e && e.apply(this, arguments) || this
            }
            return r(a, e), a.prototype.v1UsersSearchGetRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.keyword || void 0 === e.keyword) throw new t.w("keyword", "Required parameter requestParameters.keyword was null or undefined when calling v1UsersSearchGet.");
                                return r = {}, void 0 !== e.keyword && (r.keyword = e.keyword), void 0 !== e.sessionId && (r.sessionId = e.sessionId), void 0 !== e.limit && (r.limit = e.limit), void 0 !== e.cursor && (r.cursor = e.cursor), n = {}, [4, this.request({
                                    path: "/v1/users/search",
                                    schemaPath: "/v1/users/search",
                                    method: "GET",
                                    headers: n,
                                    query: r
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i, function(e) {
                                    return null == e ? e : {
                                        previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                        nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0,
                                        data: (0, t.u)(e, "data") ? e.data.map(l) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersSearchGet = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsersSearchGetRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a
        }(t._),
        f = (function(e) {
            function a() {
                return null !== e && e.apply(this, arguments) || this
            }
            r(a, e), a.prototype.v1UsersUserIdUsernameHistoryGetRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdUsernameHistoryGet.");
                                return r = {}, void 0 !== e.limit && (r.limit = e.limit), void 0 !== e.cursor && (r.cursor = e.cursor), void 0 !== e.sortOrder && (r.sortOrder = e.sortOrder), n = {}, [4, this.request({
                                    path: "/v1/users/{userId}/username-history".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                    schemaPath: "/v1/users/{userId}/username-history",
                                    method: "GET",
                                    headers: n,
                                    query: r
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i, function(e) {
                                    return null == e ? e : {
                                        previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                        nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0,
                                        data: (0, t.u)(e, "data") ? e.data.map(u) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdUsernameHistoryGet = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsersUserIdUsernameHistoryGetRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }
        }(t._), function(e) {
            function a() {
                return null !== e && e.apply(this, arguments) || this
            }
            return r(a, e), a.prototype.v1UsernamesUsersPostRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.request || void 0 === e.request) throw new t.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UsernamesUsersPost.");
                                return r = {}, (n = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/usernames/users",
                                    schemaPath: "/v1/usernames/users",
                                    method: "POST",
                                    headers: n,
                                    query: r,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            usernames: e.usernames,
                                            excludeBannedUsers: e.excludeBannedUsers
                                        }
                                    }(e.request)
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i, function(e) {
                                    return null == e ? e : {
                                        data: (0, t.u)(e, "data") ? e.data.map(s) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsernamesUsersPost = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsernamesUsersPostRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedAgeBracketGetRaw = function(e) {
                return n(this, void 0, void 0, function() {
                    var a, r, n;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return a = {}, r = {}, [4, this.request({
                                    path: "/v1/users/authenticated/age-bracket",
                                    schemaPath: "/v1/users/authenticated/age-bracket",
                                    method: "GET",
                                    headers: r,
                                    query: a
                                }, e)];
                            case 1:
                                return n = o.sent(), [2, new t.H(n, function(e) {
                                    return null == e ? e : {
                                        ageBracket: (0, t.u)(e, "ageBracket") ? e.ageBracket : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedAgeBracketGet = function(e) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.v1UsersAuthenticatedAgeBracketGetRaw(e)];
                            case 1:
                                return [4, t.sent().value()];
                            case 2:
                                return [2, t.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedCountryCodeGetRaw = function(e) {
                return n(this, void 0, void 0, function() {
                    var a, r, n;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return a = {}, r = {}, [4, this.request({
                                    path: "/v1/users/authenticated/country-code",
                                    schemaPath: "/v1/users/authenticated/country-code",
                                    method: "GET",
                                    headers: r,
                                    query: a
                                }, e)];
                            case 1:
                                return n = o.sent(), [2, new t.H(n, function(e) {
                                    return null == e ? e : {
                                        countryCode: (0, t.u)(e, "countryCode") ? e.countryCode : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedCountryCodeGet = function(e) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.v1UsersAuthenticatedCountryCodeGetRaw(e)];
                            case 1:
                                return [4, t.sent().value()];
                            case 2:
                                return [2, t.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedGetRaw = function(e) {
                return n(this, void 0, void 0, function() {
                    var a, r, n;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return a = {}, r = {}, [4, this.request({
                                    path: "/v1/users/authenticated",
                                    schemaPath: "/v1/users/authenticated",
                                    method: "GET",
                                    headers: r,
                                    query: a
                                }, e)];
                            case 1:
                                return n = o.sent(), [2, new t.H(n, function(e) {
                                    return null == e ? e : {
                                        id: (0, t.u)(e, "id") ? e.id : void 0,
                                        name: (0, t.u)(e, "name") ? e.name : void 0,
                                        displayName: (0, t.u)(e, "displayName") ? e.displayName : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedGet = function(e) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.v1UsersAuthenticatedGetRaw(e)];
                            case 1:
                                return [4, t.sent().value()];
                            case 2:
                                return [2, t.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedRolesGetRaw = function(e) {
                return n(this, void 0, void 0, function() {
                    var a, r, n;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return a = {}, r = {}, [4, this.request({
                                    path: "/v1/users/authenticated/roles",
                                    schemaPath: "/v1/users/authenticated/roles",
                                    method: "GET",
                                    headers: r,
                                    query: a
                                }, e)];
                            case 1:
                                return n = o.sent(), [2, new t.H(n, function(e) {
                                    return null == e ? e : {
                                        roles: (0, t.u)(e, "roles") ? e.roles : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersAuthenticatedRolesGet = function(e) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.v1UsersAuthenticatedRolesGetRaw(e)];
                            case 1:
                                return [4, t.sent().value()];
                            case 2:
                                return [2, t.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersPostRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.request || void 0 === e.request) throw new t.w("request", "Required parameter requestParameters.request was null or undefined when calling v1UsersPost.");
                                return r = {}, (n = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/users",
                                    schemaPath: "/v1/users",
                                    method: "POST",
                                    headers: n,
                                    query: r,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            userIds: e.userIds,
                                            excludeBannedUsers: e.excludeBannedUsers
                                        }
                                    }(e.request)
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i, function(e) {
                                    return null == e ? e : {
                                        data: (0, t.u)(e, "data") ? e.data.map(c) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersPost = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsersPostRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdGetRaw = function(e, a) {
                return n(this, void 0, void 0, function() {
                    var r, n, i;
                    return o(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1UsersUserIdGet.");
                                return r = {}, n = {}, [4, this.request({
                                    path: "/v1/users/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                    schemaPath: "/v1/users/{userId}",
                                    method: "GET",
                                    headers: n,
                                    query: r
                                }, a)];
                            case 1:
                                return i = o.sent(), [2, new t.H(i, function(e) {
                                    return null == e ? e : {
                                        description: (0, t.u)(e, "description") ? e.description : void 0,
                                        created: (0, t.u)(e, "created") ? new Date(e.created) : void 0,
                                        isBanned: (0, t.u)(e, "isBanned") ? e.isBanned : void 0,
                                        externalAppDisplayName: (0, t.u)(e, "externalAppDisplayName") ? e.externalAppDisplayName : void 0,
                                        hasVerifiedBadge: (0, t.u)(e, "hasVerifiedBadge") ? e.hasVerifiedBadge : void 0,
                                        id: (0, t.u)(e, "id") ? e.id : void 0,
                                        name: (0, t.u)(e, "name") ? e.name : void 0,
                                        displayName: (0, t.u)(e, "displayName") ? e.displayName : void 0
                                    }
                                })]
                        }
                    })
                })
            }, a.prototype.v1UsersUserIdGet = function(e, t) {
                return n(this, void 0, void 0, function() {
                    return o(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return [4, this.v1UsersUserIdGetRaw(e, t)];
                            case 1:
                                return [4, a.sent().value()];
                            case 2:
                                return [2, a.sent()]
                        }
                    })
                })
            }, a
        }(t._));
    e.s(["p", 0, p, "y", 0, v, "h", 0, f, "V", 0, {
        NUMBER_10: 10,
        NUMBER_25: 25,
        NUMBER_50: 50,
        NUMBER_100: 100
    }])
}, 442621, 360869, 967303, 490120, e => {
    "use strict";
    var t = e.i(225226),
        a = e.i(643766),
        r = e.i(231543),
        n = e.i(130933),
        o = e.i(433659),
        i = e.i(179183),
        s = e.i(365434),
        c = e.i(266062),
        l = e.i(785517),
        u = e.i(677484),
        d = e.i(268953),
        h = e.i(611785),
        p = e.i(927828);
    e.s(["u", 0, function(e, t, a, r, n) {
        return null
    }], 360869);
    var v = (0, c.c)((0, l.jsx)("path", {
        d: "M12 2C6.47 2 2 6.47 2 12s4.47 10 10 10 10-4.47 10-10S17.53 2 12 2zm5 13.59L15.59 17 12 13.41 8.41 17 7 15.59 10.59 12 7 8.41 8.41 7 12 10.59 15.59 7 17 8.41 13.41 12 17 15.59z"
    }), "Cancel");

    function f(e) {
        return (0, o.g)("MuiChip", e)
    }
    var m = (0, u.g)("MuiChip", ["root", "sizeSmall", "sizeMedium", "colorError", "colorInfo", "colorPrimary", "colorSecondary", "colorSuccess", "colorWarning", "disabled", "clickable", "clickableColorPrimary", "clickableColorSecondary", "deletable", "deletableColorPrimary", "deletableColorSecondary", "outlined", "filled", "outlinedPrimary", "outlinedSecondary", "filledPrimary", "filledSecondary", "avatar", "avatarSmall", "avatarMedium", "avatarColorPrimary", "avatarColorSecondary", "icon", "iconSmall", "iconMedium", "iconColorPrimary", "iconColorSecondary", "label", "labelSmall", "labelMedium", "deleteIcon", "deleteIconSmall", "deleteIconMedium", "deleteIconColorPrimary", "deleteIconColorSecondary", "deleteIconOutlinedColorPrimary", "deleteIconOutlinedColorSecondary", "deleteIconFilledColorPrimary", "deleteIconFilledColorSecondary", "focusVisible"]);
    let y = ["avatar", "className", "clickable", "color", "component", "deleteIcon", "disabled", "icon", "label", "onClick", "onDelete", "onKeyDown", "onKeyUp", "size", "variant", "tabIndex", "skipFocusWhenDisabled"],
        b = (0, s.s)("div", {
            name: "MuiChip",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e, {
                    color: r,
                    iconColor: n,
                    clickable: i,
                    onDelete: s,
                    size: c,
                    variant: l
                } = a;
                return [{
                    ["& .".concat(m.avatar)]: t.avatar
                }, {
                    ["& .".concat(m.avatar)]: t["avatar".concat((0, o.a)(c))]
                }, {
                    ["& .".concat(m.avatar)]: t["avatarColor".concat((0, o.a)(r))]
                }, {
                    ["& .".concat(m.icon)]: t.icon
                }, {
                    ["& .".concat(m.icon)]: t["icon".concat((0, o.a)(c))]
                }, {
                    ["& .".concat(m.icon)]: t["iconColor".concat((0, o.a)(n))]
                }, {
                    ["& .".concat(m.deleteIcon)]: t.deleteIcon
                }, {
                    ["& .".concat(m.deleteIcon)]: t["deleteIcon".concat((0, o.a)(c))]
                }, {
                    ["& .".concat(m.deleteIcon)]: t["deleteIconColor".concat((0, o.a)(r))]
                }, {
                    ["& .".concat(m.deleteIcon)]: t["deleteIcon".concat((0, o.a)(l), "Color").concat((0, o.a)(r))]
                }, t.root, t["size".concat((0, o.a)(c))], t["color".concat((0, o.a)(r))], i && t.clickable, i && "default" !== r && t["clickableColor".concat((0, o.a)(r), ")")], s && t.deletable, s && "default" !== r && t["deletableColor".concat((0, o.a)(r))], t[l], t["".concat(l).concat((0, o.a)(r))]]
            }
        })(e => {
            let {
                theme: t,
                ownerState: a
            } = e, r = "light" === t.palette.mode ? t.palette.grey[700] : t.palette.grey[300];
            return (0, i._)({
                maxWidth: "100%",
                fontFamily: t.typography.fontFamily,
                fontSize: t.typography.pxToRem(13),
                display: "inline-flex",
                alignItems: "center",
                justifyContent: "center",
                height: 32,
                color: (t.vars || t).palette.text.primary,
                backgroundColor: (t.vars || t).palette.action.selected,
                borderRadius: 16,
                whiteSpace: "nowrap",
                transition: t.transitions.create(["background-color", "box-shadow"]),
                cursor: "unset",
                outline: 0,
                textDecoration: "none",
                border: 0,
                padding: 0,
                verticalAlign: "middle",
                boxSizing: "border-box",
                ["&.".concat(m.disabled)]: {
                    opacity: (t.vars || t).palette.action.disabledOpacity,
                    pointerEvents: "none"
                },
                ["& .".concat(m.avatar)]: {
                    marginLeft: 5,
                    marginRight: -6,
                    width: 24,
                    height: 24,
                    color: t.vars ? t.vars.palette.Chip.defaultAvatarColor : r,
                    fontSize: t.typography.pxToRem(12)
                },
                ["& .".concat(m.avatarColorPrimary)]: {
                    color: (t.vars || t).palette.primary.contrastText,
                    backgroundColor: (t.vars || t).palette.primary.dark
                },
                ["& .".concat(m.avatarColorSecondary)]: {
                    color: (t.vars || t).palette.secondary.contrastText,
                    backgroundColor: (t.vars || t).palette.secondary.dark
                },
                ["& .".concat(m.avatarSmall)]: {
                    marginLeft: 4,
                    marginRight: -4,
                    width: 18,
                    height: 18,
                    fontSize: t.typography.pxToRem(10)
                },
                ["& .".concat(m.icon)]: (0, i._)({
                    marginLeft: 5,
                    marginRight: -6
                }, "small" === a.size && {
                    fontSize: 18,
                    marginLeft: 4,
                    marginRight: -4
                }, a.iconColor === a.color && (0, i._)({
                    color: t.vars ? t.vars.palette.Chip.defaultIconColor : r
                }, "default" !== a.color && {
                    color: "inherit"
                })),
                ["& .".concat(m.deleteIcon)]: (0, i._)({
                    WebkitTapHighlightColor: "transparent",
                    color: t.vars ? "rgba(".concat(t.vars.palette.text.primaryChannel, " / 0.26)") : (0, o.b)(t.palette.text.primary, .26),
                    fontSize: 22,
                    cursor: "pointer",
                    margin: "0 5px 0 -6px",
                    "&:hover": {
                        color: t.vars ? "rgba(".concat(t.vars.palette.text.primaryChannel, " / 0.4)") : (0, o.b)(t.palette.text.primary, .4)
                    }
                }, "small" === a.size && {
                    fontSize: 16,
                    marginRight: 4,
                    marginLeft: -4
                }, "default" !== a.color && {
                    color: t.vars ? "rgba(".concat(t.vars.palette[a.color].contrastTextChannel, " / 0.7)") : (0, o.b)(t.palette[a.color].contrastText, .7),
                    "&:hover, &:active": {
                        color: (t.vars || t).palette[a.color].contrastText
                    }
                })
            }, "small" === a.size && {
                height: 24
            }, "default" !== a.color && {
                backgroundColor: (t.vars || t).palette[a.color].main,
                color: (t.vars || t).palette[a.color].contrastText
            }, a.onDelete && {
                ["&.".concat(m.focusVisible)]: {
                    backgroundColor: t.vars ? "rgba(".concat(t.vars.palette.action.selectedChannel, " / calc(").concat(t.vars.palette.action.selectedOpacity, " + ").concat(t.vars.palette.action.focusOpacity, "))") : (0, o.b)(t.palette.action.selected, t.palette.action.selectedOpacity + t.palette.action.focusOpacity)
                }
            }, a.onDelete && "default" !== a.color && {
                ["&.".concat(m.focusVisible)]: {
                    backgroundColor: (t.vars || t).palette[a.color].dark
                }
            })
        }, e => {
            let {
                theme: t,
                ownerState: a
            } = e;
            return (0, i._)({}, a.clickable && {
                userSelect: "none",
                WebkitTapHighlightColor: "transparent",
                cursor: "pointer",
                "&:hover": {
                    backgroundColor: t.vars ? "rgba(".concat(t.vars.palette.action.selectedChannel, " / calc(").concat(t.vars.palette.action.selectedOpacity, " + ").concat(t.vars.palette.action.hoverOpacity, "))") : (0, o.b)(t.palette.action.selected, t.palette.action.selectedOpacity + t.palette.action.hoverOpacity)
                },
                ["&.".concat(m.focusVisible)]: {
                    backgroundColor: t.vars ? "rgba(".concat(t.vars.palette.action.selectedChannel, " / calc(").concat(t.vars.palette.action.selectedOpacity, " + ").concat(t.vars.palette.action.focusOpacity, "))") : (0, o.b)(t.palette.action.selected, t.palette.action.selectedOpacity + t.palette.action.focusOpacity)
                },
                "&:active": {
                    boxShadow: (t.vars || t).shadows[1]
                }
            }, a.clickable && "default" !== a.color && {
                ["&:hover, &.".concat(m.focusVisible)]: {
                    backgroundColor: (t.vars || t).palette[a.color].dark
                }
            })
        }, e => {
            let {
                theme: t,
                ownerState: a
            } = e;
            return (0, i._)({}, "outlined" === a.variant && {
                backgroundColor: "transparent",
                border: t.vars ? "1px solid ".concat(t.vars.palette.Chip.defaultBorder) : "1px solid ".concat("light" === t.palette.mode ? t.palette.grey[400] : t.palette.grey[700]),
                ["&.".concat(m.clickable, ":hover")]: {
                    backgroundColor: (t.vars || t).palette.action.hover
                },
                ["&.".concat(m.focusVisible)]: {
                    backgroundColor: (t.vars || t).palette.action.focus
                },
                ["& .".concat(m.avatar)]: {
                    marginLeft: 4
                },
                ["& .".concat(m.avatarSmall)]: {
                    marginLeft: 2
                },
                ["& .".concat(m.icon)]: {
                    marginLeft: 4
                },
                ["& .".concat(m.iconSmall)]: {
                    marginLeft: 2
                },
                ["& .".concat(m.deleteIcon)]: {
                    marginRight: 5
                },
                ["& .".concat(m.deleteIconSmall)]: {
                    marginRight: 3
                }
            }, "outlined" === a.variant && "default" !== a.color && {
                color: (t.vars || t).palette[a.color].main,
                border: "1px solid ".concat(t.vars ? "rgba(".concat(t.vars.palette[a.color].mainChannel, " / 0.7)") : (0, o.b)(t.palette[a.color].main, .7)),
                ["&.".concat(m.clickable, ":hover")]: {
                    backgroundColor: t.vars ? "rgba(".concat(t.vars.palette[a.color].mainChannel, " / ").concat(t.vars.palette.action.hoverOpacity, ")") : (0, o.b)(t.palette[a.color].main, t.palette.action.hoverOpacity)
                },
                ["&.".concat(m.focusVisible)]: {
                    backgroundColor: t.vars ? "rgba(".concat(t.vars.palette[a.color].mainChannel, " / ").concat(t.vars.palette.action.focusOpacity, ")") : (0, o.b)(t.palette[a.color].main, t.palette.action.focusOpacity)
                },
                ["& .".concat(m.deleteIcon)]: {
                    color: t.vars ? "rgba(".concat(t.vars.palette[a.color].mainChannel, " / 0.7)") : (0, o.b)(t.palette[a.color].main, .7),
                    "&:hover, &:active": {
                        color: (t.vars || t).palette[a.color].main
                    }
                }
            })
        }),
        w = (0, s.s)("span", {
            name: "MuiChip",
            slot: "Label",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e, {
                    size: r
                } = a;
                return [t.label, t["label".concat((0, o.a)(r))]]
            }
        })(e => {
            let {
                ownerState: t
            } = e;
            return (0, i._)({
                overflow: "hidden",
                textOverflow: "ellipsis",
                paddingLeft: 12,
                paddingRight: 12,
                whiteSpace: "nowrap"
            }, "outlined" === t.variant && {
                paddingLeft: 11,
                paddingRight: 11
            }, "small" === t.size && {
                paddingLeft: 8,
                paddingRight: 8
            }, "small" === t.size && "outlined" === t.variant && {
                paddingLeft: 7,
                paddingRight: 7
            })
        });

    function g(e) {
        return "Backspace" === e.key || "Delete" === e.key
    }
    let C = a.forwardRef(function(e, t) {
        let r = (0, d.u)({
                props: e,
                name: "MuiChip"
            }),
            {
                avatar: n,
                className: c,
                clickable: u,
                color: m = "default",
                component: C,
                deleteIcon: _,
                disabled: k = !1,
                icon: I,
                label: P,
                onClick: q,
                onDelete: R,
                onKeyDown: U,
                onKeyUp: S,
                size: x = "medium",
                variant: N = "filled",
                tabIndex: G,
                skipFocusWhenDisabled: T = !1
            } = r,
            D = (0, o._)(r, y),
            O = a.useRef(null),
            B = (0, h.u)(O, t),
            V = e => {
                e.stopPropagation(), R && R(e)
            },
            E = !(!1 === u || !q) || u,
            M = E || R ? p.B : C || "div",
            A = (0, i._)({}, r, {
                component: M,
                disabled: k,
                size: x,
                color: m,
                iconColor: a.isValidElement(I) && I.props.color || m,
                onDelete: !!R,
                clickable: E,
                variant: N
            }),
            z = (e => {
                let {
                    classes: t,
                    disabled: a,
                    size: r,
                    color: n,
                    iconColor: i,
                    onDelete: c,
                    clickable: l,
                    variant: u
                } = e, d = {
                    root: ["root", u, a && "disabled", "size".concat((0, o.a)(r)), "color".concat((0, o.a)(n)), l && "clickable", l && "clickableColor".concat((0, o.a)(n)), c && "deletable", c && "deletableColor".concat((0, o.a)(n)), "".concat(u).concat((0, o.a)(n))],
                    label: ["label", "label".concat((0, o.a)(r))],
                    avatar: ["avatar", "avatar".concat((0, o.a)(r)), "avatarColor".concat((0, o.a)(n))],
                    icon: ["icon", "icon".concat((0, o.a)(r)), "iconColor".concat((0, o.a)(i))],
                    deleteIcon: ["deleteIcon", "deleteIcon".concat((0, o.a)(r)), "deleteIconColor".concat((0, o.a)(n)), "deleteIcon".concat((0, o.a)(u), "Color").concat((0, o.a)(n))]
                };
                return (0, s.a)(d, f, t)
            })(A),
            H = M === p.B ? (0, i._)({
                component: C || "div",
                focusVisibleClassName: z.focusVisible
            }, R && {
                disableRipple: !0
            }) : {},
            L = null;
        R && (L = _ && a.isValidElement(_) ? a.cloneElement(_, {
            className: (0, s.c)(_.props.className, z.deleteIcon),
            onClick: V
        }) : (0, l.jsx)(v, {
            className: (0, s.c)(z.deleteIcon),
            onClick: V
        }));
        let j = null;
        n && a.isValidElement(n) && (j = a.cloneElement(n, {
            className: (0, s.c)(z.avatar, n.props.className)
        }));
        let W = null;
        return I && a.isValidElement(I) && (W = a.cloneElement(I, {
            className: (0, s.c)(z.icon, I.props.className)
        })), (0, l.jsxs)(b, (0, i._)({
            as: M,
            className: (0, s.c)(z.root, c),
            disabled: !(!E || !k) || void 0,
            onClick: q,
            onKeyDown: e => {
                e.currentTarget === e.target && g(e) && e.preventDefault(), U && U(e)
            },
            onKeyUp: e => {
                e.currentTarget === e.target && (R && g(e) ? R(e) : "Escape" === e.key && O.current && O.current.blur()), S && S(e)
            },
            ref: B,
            tabIndex: T && k ? -1 : G,
            ownerState: A
        }, H, D, {
            children: [j || W, (0, l.jsx)(w, {
                className: (0, s.c)(z.label),
                ownerState: A,
                children: P
            }), L]
        }))
    });
    e.s(["C", 0, C, "c", 0, m], 967303);
    var _ = function(e, t) {
            var a = e.palette;
            switch (t) {
                case "primaryBrand":
                    return a.content.action;
                case "primary":
                    return a.actionV2.primary.fill;
                case "secondary":
                    return a.actionV2.secondary.fill;
                case "error":
                    return a.content.alert.important;
                case "warning":
                    return a.actionV2.notice.fill;
                case "success":
                    return a.content.alert.active;
                default:
                    return ""
            }
        },
        k = (0, r.f)({
            name: "Chip"
        })(function(e, a) {
            var r, n, o = void 0 === a ? {} : a,
                i = o.variant,
                s = void 0 === i ? "filled" : i,
                c = o.large,
                l = o.color,
                u = void 0 === l ? "secondary" : l,
                d = "filled" === s ? e.palette.content.inverse : e.palette.content.standard,
                h = e.palette.actionV2.primary,
                p = e.palette.content.static.dark;
            "primaryBrand" === u && (d = "filled" === s ? e.palette.content.static.light : e.palette.content.action, h = e.palette.actionV2.primaryBrand, p = e.palette.content.static.dark), "secondary" === u && (d = e.palette.content.standard, h = e.palette.actionV2.secondary, p = e.palette.states.active), "error" === u && (d = "filled" === s ? e.palette.content.inverse : e.palette.content.alert.important, h = e.palette.actionV2.important, p = e.palette.content.static.dark), "success" === u && (d = "filled" === s ? e.palette.content.inverse : e.palette.content.alert.active, h = e.palette.actionV2.active, p = e.palette.content.static.dark), "warning" === u && (d = "filled" === s ? e.palette.content.static.dark : e.palette.content.alert.notice, h = e.palette.actionV2.notice, p = e.palette.content.static.dark);
            var v = "inherit";
            return {
                root: (0, t._)((0, t._)({}, e.typography.chip), void 0 !== c && c ? {
                    height: 40,
                    borderRadius: 40,
                    padding: "0 4px"
                } : {}),
                filled: ((r = {
                    color: d,
                    backgroundColor: h.fill
                })["&.".concat(m.clickable, ":hover")] = {
                    backgroundColor: h.containedHoverFocus
                }, r["& .".concat(m.icon)] = {
                    color: v
                }, r["& .".concat(m.avatar)] = "primary" === u || "secondary" === u ? {
                    color: e.palette.content.standard,
                    backgroundColor: e.palette.content.inverse
                } : {
                    color: e.palette.content.static.light,
                    backgroundColor: e.palette.content.static.dark
                }, r["& .".concat(m.deleteIcon)] = {
                    color: p
                }, r),
                outlined: ((n = {
                    color: d,
                    borderColor: e.palette.surface.outline
                })["&.".concat(m.clickable, ":hover")] = {
                    backgroundColor: e.palette.states.hover
                }, n["& .".concat(m.icon)] = {
                    color: v
                }, n["& .".concat(m.avatar)] = {
                    color: "secondary" === u ? e.palette.content.standard : e.palette.content.inverse,
                    backgroundColor: _(e, u)
                }, n["& .".concat(m.deleteIcon)] = {
                    color: "secondary" === u ? e.palette.content.standard : h.fill
                }, n)
            }
        }),
        I = (0, a.forwardRef)(function(e, r) {
            var o = e.classes,
                i = e.size,
                s = e.variant,
                c = void 0 === s ? "filled" : s,
                l = e.color,
                u = e.className,
                d = (0, t.a)(e, ["classes", "size", "variant", "color", "className"]),
                h = k({
                    large: "large" === i,
                    color: void 0 === l ? "primaryBrand" : l,
                    variant: c
                }, {
                    props: {
                        classes: (0, n.f)(o, u)
                    }
                });
            return a.default.createElement(C, (0, t._)({}, d, {
                size: "large" !== i ? i : void 0,
                classes: h.classes,
                ref: r,
                variant: c
            }))
        });
    e.s(["U", 0, I, "X", 0, k], 490120), e.s(["f", 0, I], 442621)
}, 60584, 769747, e => {
    "use strict";
    var t, a, r, n, o, i, s, c, l, u, d, h = e.i(643766),
        p = e.i(540949),
        v = e.i(28232),
        f = e.i(562442),
        m = e.i(594485),
        y = e.i(459216),
        b = e.i(176522),
        w = e.i(823255),
        g = e.i(397740),
        C = (t = new WeakMap, a = new WeakMap, r = new WeakMap, n = new WeakMap, o = new WeakSet, class extends w.f {
            setOptions(e) {
                this.options = e, this.updateGcTime(this.options.gcTime)
            }
            get meta() {
                return this.options.meta
            }
            addObserver(e) {
                (0, p._)(this, a).includes(e) || ((0, p._)(this, a).push(e), this.clearGcTimeout(), (0, p._)(this, r).notify({
                    type: "observerAdded",
                    mutation: this,
                    observer: e
                }))
            }
            removeObserver(e) {
                (0, f._)(this, a, (0, p._)(this, a).filter(t => t !== e)), this.scheduleGc(), (0, p._)(this, r).notify({
                    type: "observerRemoved",
                    mutation: this,
                    observer: e
                })
            }
            optionalRemove() {
                (0, p._)(this, a).length || ("pending" === this.state.status ? this.scheduleGc() : (0, p._)(this, r).remove(this))
            }
            continue () {
                var e, t;
                return null != (e = null == (t = (0, p._)(this, n)) ? void 0 : t.continue()) ? e : this.execute(this.state.variables)
            }
            async execute(e) {
                var a, i, s, c, l, u, d, h, v, y, b, w, C, _, I, P, q, R, U, S, x;
                let N = () => {
                        (0, m._)(this, o, k).call(this, {
                            type: "continue"
                        })
                    },
                    G = {
                        client: (0, p._)(this, t),
                        meta: this.options.meta,
                        mutationKey: this.options.mutationKey
                    };
                (0, f._)(this, n, (0, g.v)({
                    fn: () => this.options.mutationFn ? this.options.mutationFn(e, G) : Promise.reject(Error("No mutationFn found")),
                    onFail: (e, t) => {
                        (0, m._)(this, o, k).call(this, {
                            type: "failed",
                            failureCount: e,
                            error: t
                        })
                    },
                    onPause: () => {
                        (0, m._)(this, o, k).call(this, {
                            type: "pause"
                        })
                    },
                    onContinue: N,
                    retry: null != (a = this.options.retry) ? a : 0,
                    retryDelay: this.options.retryDelay,
                    networkMode: this.options.networkMode,
                    canRun: () => (0, p._)(this, r).canRun(this)
                }));
                let T = "pending" === this.state.status,
                    D = !(0, p._)(this, n).canStart();
                try {
                    if (T) N();
                    else {
                        (0, m._)(this, o, k).call(this, {
                            type: "pending",
                            variables: e,
                            isPaused: D
                        }), await (null == (y = (b = (0, p._)(this, r).config).onMutate) ? void 0 : y.call(b, e, this, G));
                        let t = await (null == (w = (C = this.options).onMutate) ? void 0 : w.call(C, e, G));
                        t !== this.state.context && (0, m._)(this, o, k).call(this, {
                            type: "pending",
                            context: t,
                            variables: e,
                            isPaused: D
                        })
                    }
                    let t = await (0, p._)(this, n).start();
                    return await (null == (i = (s = (0, p._)(this, r).config).onSuccess) ? void 0 : i.call(s, t, e, this.state.context, this, G)), await (null == (c = (l = this.options).onSuccess) ? void 0 : c.call(l, t, e, this.state.context, G)), await (null == (u = (d = (0, p._)(this, r).config).onSettled) ? void 0 : u.call(d, t, null, this.state.variables, this.state.context, this, G)), await (null == (h = (v = this.options).onSettled) ? void 0 : h.call(v, t, null, e, this.state.context, G)), (0, m._)(this, o, k).call(this, {
                        type: "success",
                        data: t
                    }), t
                } catch (t) {
                    try {
                        throw await (null == (_ = (I = (0, p._)(this, r).config).onError) ? void 0 : _.call(I, t, e, this.state.context, this, G)), await (null == (P = (q = this.options).onError) ? void 0 : P.call(q, t, e, this.state.context, G)), await (null == (R = (U = (0, p._)(this, r).config).onSettled) ? void 0 : R.call(U, void 0, t, this.state.variables, this.state.context, this, G)), await (null == (S = (x = this.options).onSettled) ? void 0 : S.call(x, void 0, t, e, this.state.context, G)), t
                    } finally {
                        (0, m._)(this, o, k).call(this, {
                            type: "error",
                            error: t
                        })
                    }
                } finally {
                    (0, p._)(this, r).runNext(this)
                }
            }
            constructor(e) {
                super(), (0, y._)(this, o), (0, v._)(this, t, {
                    writable: !0,
                    value: void 0
                }), (0, v._)(this, a, {
                    writable: !0,
                    value: void 0
                }), (0, v._)(this, r, {
                    writable: !0,
                    value: void 0
                }), (0, v._)(this, n, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, t, e.client), this.mutationId = e.mutationId, (0, f._)(this, r, e.mutationCache), (0, f._)(this, a, []), this.state = e.state || _(), this.setOptions(e.options), this.scheduleGc()
            }
        });

    function _() {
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

    function k(e) {
        this.state = (t => {
            switch (e.type) {
                case "failed":
                    return {
                        ...t, failureCount: e.failureCount, failureReason: e.error
                    };
                case "pause":
                    return {
                        ...t, isPaused: !0
                    };
                case "continue":
                    return {
                        ...t, isPaused: !1
                    };
                case "pending":
                    return {
                        ...t, context: e.context, data: void 0, failureCount: 0, failureReason: null, error: null, isPaused: e.isPaused, status: "pending", variables: e.variables, submittedAt: Date.now()
                    };
                case "success":
                    return {
                        ...t, data: e.data, failureCount: 0, failureReason: null, error: null, status: "success", isPaused: !1
                    };
                case "error":
                    return {
                        ...t, data: void 0, error: e.error, failureCount: t.failureCount + 1, failureReason: e.error, isPaused: !1, status: "error"
                    }
            }
        })(this.state), b.f.batch(() => {
            (0, p._)(this, a).forEach(t => {
                t.onMutationUpdate(e)
            }), (0, p._)(this, r).notify({
                mutation: this,
                type: "updated",
                action: e
            })
        })
    }
    e.s(["I", 0, C, "r", 0, _], 769747);
    var I = e.i(455596),
        P = e.i(463146),
        q = (i = new WeakMap, s = new WeakMap, c = new WeakMap, l = new WeakMap, u = new WeakSet, d = new WeakSet, class extends I.f {
            bindMethods() {
                this.mutate = this.mutate.bind(this), this.reset = this.reset.bind(this)
            }
            setOptions(e) {
                var t;
                let a = this.options;
                this.options = (0, p._)(this, i).defaultMutationOptions(e), (0, P.U)(this.options, a) || (0, p._)(this, i).getMutationCache().notify({
                    type: "observerOptionsUpdated",
                    mutation: (0, p._)(this, c),
                    observer: this
                }), (null == a ? void 0 : a.mutationKey) && this.options.mutationKey && (0, P.q)(a.mutationKey) !== (0, P.q)(this.options.mutationKey) ? this.reset() : (null == (t = (0, p._)(this, c)) ? void 0 : t.state.status) === "pending" && (0, p._)(this, c).setOptions(this.options)
            }
            onUnsubscribe() {
                if (!this.hasListeners()) {
                    var e;
                    null == (e = (0, p._)(this, c)) || e.removeObserver(this)
                }
            }
            onMutationUpdate(e) {
                (0, m._)(this, u, R).call(this), (0, m._)(this, d, U).call(this, e)
            }
            getCurrentResult() {
                return (0, p._)(this, s)
            }
            reset() {
                var e;
                null == (e = (0, p._)(this, c)) || e.removeObserver(this), (0, f._)(this, c, void 0), (0, m._)(this, u, R).call(this), (0, m._)(this, d, U).call(this)
            }
            mutate(e, t) {
                var a;
                return (0, f._)(this, l, t), null == (a = (0, p._)(this, c)) || a.removeObserver(this), (0, f._)(this, c, (0, p._)(this, i).getMutationCache().build((0, p._)(this, i), this.options)), (0, p._)(this, c).addObserver(this), (0, p._)(this, c).execute(e)
            }
            constructor(e, t) {
                super(), (0, y._)(this, u), (0, y._)(this, d), (0, v._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, v._)(this, s, {
                    writable: !0,
                    value: void 0
                }), (0, v._)(this, c, {
                    writable: !0,
                    value: void 0
                }), (0, v._)(this, l, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, i, e), this.setOptions(t), this.bindMethods(), (0, m._)(this, u, R).call(this)
            }
        });

    function R() {
        var e, t;
        let a = null != (e = null == (t = (0, p._)(this, c)) ? void 0 : t.state) ? e : _();
        (0, f._)(this, s, {
            ...a,
            isPending: "pending" === a.status,
            isSuccess: "success" === a.status,
            isError: "error" === a.status,
            isIdle: "idle" === a.status,
            mutate: this.mutate,
            reset: this.reset
        })
    }

    function U(e) {
        b.f.batch(() => {
            if ((0, p._)(this, l) && this.hasListeners()) {
                var t, a, r, n, o, c, u, d;
                let h = (0, p._)(this, s).variables,
                    v = (0, p._)(this, s).context,
                    f = {
                        client: (0, p._)(this, i),
                        meta: this.options.meta,
                        mutationKey: this.options.mutationKey
                    };
                (null == e ? void 0 : e.type) === "success" ? (null == (t = (a = (0, p._)(this, l)).onSuccess) || t.call(a, e.data, h, v, f), null == (r = (n = (0, p._)(this, l)).onSettled) || r.call(n, e.data, null, h, v, f)) : (null == e ? void 0 : e.type) === "error" && (null == (o = (c = (0, p._)(this, l)).onError) || o.call(c, e.error, h, v, f), null == (u = (d = (0, p._)(this, l)).onSettled) || u.call(d, void 0, e.error, h, v, f))
            }
            this.listeners.forEach(e => {
                e((0, p._)(this, s))
            })
        })
    }
    var S = e.i(228096);
    e.s(["f", 0, function(e, t) {
        let a = (0, S.d)(t),
            [r] = h.useState(() => new q(a, e));
        h.useEffect(() => {
            r.setOptions(e)
        }, [r, e]);
        let n = h.useSyncExternalStore(h.useCallback(e => r.subscribe(b.f.batchCalls(e)), [r]), () => r.getCurrentResult(), () => r.getCurrentResult()),
            o = h.useCallback((e, t) => {
                r.mutate(e, t).catch(P.z)
            }, [r]);
        if (n.error && (0, P.Z)(r.options.throwOnError, [n.error])) throw n.error;
        return {
            ...n,
            mutate: o,
            mutateAsync: n.mutate
        }
    }], 60584)
}, 272593, 650502, e => {
    "use strict";
    var t = e.i(415858),
        a = e.i(215955);

    function r(e) {
        return "https://".concat(e, ".").concat("roblox.com")
    }

    function n(e) {
        return "".concat("https://apis.roblox.com", "/").concat(e)
    }
    e.s(["V", 0, r, "l", 0, n], 650502), e.s(["f", 0, function(e, o, i) {
        var s, c;
        let l = "bedev1" === o ? r(e) : n(e),
            u = null == (s = null == i ? void 0 : i.enableMrRouter) || s;
        return new t.x({
            robloxSiteDomain: "roblox.com",
            basePath: l,
            credentials: null != (c = null == i ? void 0 : i.credentials) ? c : "include",
            unifiedLogger: a.f,
            enableMrRouter: u,
            ...(null == i ? void 0 : i.middleware) && {
                middleware: i.middleware
            },
            ...(null == i ? void 0 : i.enableBoundAuthToken) !== void 0 && {
                enableBoundAuthToken: i.enableBoundAuthToken
            },
            ...(null == i ? void 0 : i.boundAuthTokenLoadTimeout) !== void 0 && {
                boundAuthTokenLoadTimeout: i.boundAuthTokenLoadTimeout
            },
            ...(null == i ? void 0 : i.boundAuthTokenDataTimeout) !== void 0 && {
                boundAuthTokenDataTimeout: i.boundAuthTokenDataTimeout
            }
        })
    }], 272593)
}]);

//# debugId=0d1e8505-fb41-f16b-d45c-863d7ca0b205
//# sourceMappingURL=1mzbmfjp-vn0b.js.map