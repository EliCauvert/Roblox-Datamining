;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "133dbc4e-5417-9473-27ab-83ec116902f8")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 482979, a => {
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
                category: (0, b.u)(c, "category") ? c.category : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0
            }
        }

        function h(a) {
            if (void 0 !== a) return null === a ? null : {
                recurrence: a.recurrence,
                recurrenceEndTime: a.recurrenceEndTime,
                notificationAudience: a.notificationAudience
            }
        }

        function i(a) {
            if (void 0 !== a) return null === a ? null : {
                startTime: a.startTime,
                endTime: a.endTime
            }
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                mediaId: (0, b.u)(c, "mediaId") ? c.mediaId : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0
            }
        }

        function k(a) {
            if (void 0 !== a) return null === a ? null : {
                mediaId: a.mediaId,
                rank: a.rank
            }
        }

        function l(a) {
            var c;
            return null == (c = a) ? c : {
                category: (0, b.u)(c, "category") ? c.category : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0
            }
        }

        function m(a) {
            if (void 0 !== a) return null === a ? null : {
                category: a.category,
                rank: a.rank
            }
        }

        function n(a) {
            if (void 0 !== a) return null === a ? null : {
                startTime: a.startTime,
                endTime: a.endTime
            }
        }

        function o(a) {
            var c;
            return null == (c = a) ? c : {
                mediaId: (0, b.u)(c, "mediaId") ? c.mediaId : void 0,
                rank: (0, b.u)(c, "rank") ? c.rank : void 0
            }
        }

        function p(a) {
            var c, d;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                title: (0, b.u)(c, "title") ? c.title : void 0,
                displayTitle: (0, b.u)(c, "displayTitle") ? c.displayTitle : void 0,
                subtitle: (0, b.u)(c, "subtitle") ? c.subtitle : void 0,
                displaySubtitle: (0, b.u)(c, "displaySubtitle") ? c.displaySubtitle : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                displayDescription: (0, b.u)(c, "displayDescription") ? c.displayDescription : void 0,
                startTime: (0, b.u)(c, "startTime") ? null === c.startTime ? null : new Date(c.startTime) : void 0,
                endTime: (0, b.u)(c, "endTime") ? null === c.endTime ? null : new Date(c.endTime) : void 0,
                universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
                placeId: (0, b.u)(c, "placeId") ? c.placeId : void 0,
                host: (0, b.u)(c, "host") ? null == (d = c.host) ? d : {
                    hostType: (0, b.u)(d, "hostType") ? d.hostType : void 0,
                    hostId: (0, b.u)(d, "hostId") ? d.hostId : void 0,
                    hostName: (0, b.u)(d, "hostName") ? d.hostName : void 0,
                    hasVerifiedBadge: (0, b.u)(d, "hasVerifiedBadge") ? d.hasVerifiedBadge : void 0
                } : void 0,
                visibility: (0, b.u)(c, "visibility") ? c.visibility : void 0,
                featuringStatus: (0, b.u)(c, "featuringStatus") ? c.featuringStatus : void 0,
                tagline: (0, b.u)(c, "tagline") ? c.tagline : void 0,
                categories: (0, b.u)(c, "categories") ? null === c.categories ? null : c.categories.map(g) : void 0,
                thumbnails: (0, b.u)(c, "thumbnails") ? null === c.thumbnails ? null : c.thumbnails.map(o) : void 0,
                allThumbnailsCreated: (0, b.u)(c, "allThumbnailsCreated") ? c.allThumbnailsCreated : void 0,
                userRsvpStatus: (0, b.u)(c, "userRsvpStatus") ? c.userRsvpStatus : void 0,
                createTime: (0, b.u)(c, "createTime") ? null === c.createTime ? null : new Date(c.createTime) : void 0,
                updateTime: (0, b.u)(c, "updateTime") ? null === c.updateTime ? null : new Date(c.updateTime) : void 0
            }
        }

        function q(a) {
            var c;
            return null == (c = a) ? c : {
                userId: (0, b.u)(c, "userId") ? c.userId : void 0,
                rsvpStatus: (0, b.u)(c, "rsvpStatus") ? c.rsvpStatus : void 0,
                shouldSeeNotificationsUpsellModal: (0, b.u)(c, "shouldSeeNotificationsUpsellModal") ? c.shouldSeeNotificationsUpsellModal : void 0
            }
        }

        function r(a) {
            var c, d, e;
            return null == (c = a) ? c : {
                id: (0, b.u)(c, "id") ? c.id : void 0,
                title: (0, b.u)(c, "title") ? c.title : void 0,
                displayTitle: (0, b.u)(c, "displayTitle") ? c.displayTitle : void 0,
                subtitle: (0, b.u)(c, "subtitle") ? c.subtitle : void 0,
                displaySubtitle: (0, b.u)(c, "displaySubtitle") ? c.displaySubtitle : void 0,
                description: (0, b.u)(c, "description") ? c.description : void 0,
                displayDescription: (0, b.u)(c, "displayDescription") ? c.displayDescription : void 0,
                eventTime: (0, b.u)(c, "eventTime") ? null == (d = c.eventTime) ? d : {
                    startUtc: (0, b.u)(d, "startUtc") ? new Date(d.startUtc) : void 0,
                    endUtc: (0, b.u)(d, "endUtc") ? new Date(d.endUtc) : void 0
                } : void 0,
                host: (0, b.u)(c, "host") ? null == (e = c.host) ? e : {
                    hostName: (0, b.u)(e, "hostName") ? e.hostName : void 0,
                    hasVerifiedBadge: (0, b.u)(e, "hasVerifiedBadge") ? e.hasVerifiedBadge : void 0,
                    hostType: (0, b.u)(e, "hostType") ? e.hostType : void 0,
                    hostId: (0, b.u)(e, "hostId") ? e.hostId : void 0
                } : void 0,
                universeId: (0, b.u)(c, "universeId") ? c.universeId : void 0,
                placeId: (0, b.u)(c, "placeId") ? c.placeId : void 0,
                eventStatus: (0, b.u)(c, "eventStatus") ? c.eventStatus : void 0,
                eventVisibility: (0, b.u)(c, "eventVisibility") ? c.eventVisibility : void 0,
                createdUtc: (0, b.u)(c, "createdUtc") ? new Date(c.createdUtc) : void 0,
                updatedUtc: (0, b.u)(c, "updatedUtc") ? new Date(c.updatedUtc) : void 0,
                eventCategories: (0, b.u)(c, "eventCategories") ? null === c.eventCategories ? null : c.eventCategories.map(l) : void 0,
                thumbnails: (0, b.u)(c, "thumbnails") ? null === c.thumbnails ? null : c.thumbnails.map(j) : void 0,
                allThumbnailsCreated: (0, b.u)(c, "allThumbnailsCreated") ? c.allThumbnailsCreated : void 0,
                userRsvpStatus: c.userRsvpStatus,
                tagline: (0, b.u)(c, "tagline") ? c.tagline : void 0,
                featuringStatus: (0, b.u)(c, "featuringStatus") ? c.featuringStatus : void 0
            }
        }

        function s(a, c) {
            return null == a ? a : {
                nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(r) : void 0
            }
        }
        var t = b._;

        function u() {
            return null !== t && t.apply(this, arguments) || this
        }
        d(u, t), u.prototype.experienceEventsCreateExperienceEventRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/experience-events/create",
                                schemaPath: "/v1/experience-events/create",
                                method: "POST",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        title: a.title,
                                        subtitle: a.subtitle,
                                        description: a.description,
                                        eventTime: i(a.eventTime),
                                        universeId: a.universeId,
                                        placeId: a.placeId,
                                        groupId: a.groupId,
                                        eventCategories: void 0 === a.eventCategories ? void 0 : null === a.eventCategories ? null : a.eventCategories.map(m),
                                        thumbnails: void 0 === a.thumbnails ? void 0 : null === a.thumbnails ? null : a.thumbnails.map(k),
                                        visibility: a.visibility,
                                        config: h(a.config)
                                    }
                                }(a.experienceEventsCreateExperienceEventRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return r(a)
                            })]
                    }
                })
            })
        }, u.prototype.experienceEventsCreateExperienceEvent = function() {
            return e(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.experienceEventsCreateExperienceEventRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, u.prototype.experienceEventsUpdateExperienceEventRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling experienceEventsUpdateExperienceEvent.");
                            return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/experience-events/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                schemaPath: "/v1/experience-events/{id}",
                                method: "PATCH",
                                headers: e,
                                query: d,
                                body: function(a) {
                                    if (void 0 !== a) return null === a ? null : {
                                        title: a.title,
                                        subtitle: a.subtitle,
                                        description: a.description,
                                        eventTime: n(a.eventTime),
                                        universeId: a.universeId,
                                        placeId: a.placeId,
                                        visibility: a.visibility,
                                        config: h(a.config),
                                        eventCategories: void 0 === a.eventCategories ? void 0 : null === a.eventCategories ? null : a.eventCategories.map(m),
                                        thumbnails: void 0 === a.thumbnails ? void 0 : null === a.thumbnails ? null : a.thumbnails.map(k)
                                    }
                                }(a.experienceEventsUpdateExperienceEventRequest)
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.H(g, function(a) {
                                return null == a ? a : {
                                    isUpdated: (0, b.u)(a, "isUpdated") ? a.isUpdated : void 0,
                                    thumbnailsUpdated: (0, b.u)(a, "thumbnailsUpdated") ? a.thumbnailsUpdated : void 0,
                                    categoriesUpdated: (0, b.u)(a, "categoriesUpdated") ? a.categoriesUpdated : void 0
                                }
                            })]
                    }
                })
            })
        }, u.prototype.experienceEventsUpdateExperienceEvent = function(a, b) {
            return e(this, void 0, void 0, function() {
                return f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.experienceEventsUpdateExperienceEventRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        };
        var v = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.gameEventDeleteGameEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.eventId || void 0 === a.eventId) throw new b.w("eventId", "Required parameter requestParameters.eventId was null or undefined when calling gameEventDeleteGameEvent.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v3/game-events/{eventId}".replace("{".concat("eventId", "}"), encodeURIComponent(String(a.eventId))),
                                        schemaPath: "/v3/game-events/{eventId}",
                                        method: "DELETE",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.V(g)]
                            }
                        })
                    })
                }, c.prototype.gameEventDeleteGameEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.gameEventDeleteGameEventRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, c.prototype.gameEventGetGameEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.eventId || void 0 === a.eventId) throw new b.w("eventId", "Required parameter requestParameters.eventId was null or undefined when calling gameEventGetGameEvent.");
                                    return d = {}, void 0 !== a.fields && (d.fields = a.fields), e = {}, [4, this.request({
                                        path: "/v3/game-events/{eventId}".replace("{".concat("eventId", "}"), encodeURIComponent(String(a.eventId))),
                                        schemaPath: "/v3/game-events/{eventId}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return p(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.gameEventGetGameEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.gameEventGetGameEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.gameEventUpdateGameEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.eventId || void 0 === a.eventId) throw new b.w("eventId", "Required parameter requestParameters.eventId was null or undefined when calling gameEventUpdateGameEvent.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v3/game-events/{eventId}".replace("{".concat("eventId", "}"), encodeURIComponent(String(a.eventId))),
                                        schemaPath: "/v3/game-events/{eventId}",
                                        method: "PATCH",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                title: a.title,
                                                subtitle: a.subtitle,
                                                description: a.description,
                                                startTime: void 0 === a.startTime ? void 0 : null === a.startTime ? null : a.startTime.toISOString(),
                                                endTime: void 0 === a.endTime ? void 0 : null === a.endTime ? null : a.endTime.toISOString(),
                                                visibility: a.visibility,
                                                placeId: a.placeId,
                                                categories: void 0 === a.categories ? void 0 : null === a.categories ? null : a.categories.map(m),
                                                thumbnails: void 0 === a.thumbnails ? void 0 : null === a.thumbnails ? null : a.thumbnails.map(k),
                                                featuringStatus: a.featuringStatus,
                                                tagline: a.tagline
                                            }
                                        }(a.gameEventUpdateGameEventRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return p(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.gameEventUpdateGameEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.gameEventUpdateGameEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            w = (function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                d(c, a), c.prototype.gameEventsCreateGameEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling gameEventsCreateGameEvent.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v3/universes/{universeId}/game-events".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v3/universes/{universeId}/game-events",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                title: a.title,
                                                subtitle: a.subtitle,
                                                description: a.description,
                                                startTime: void 0 === a.startTime ? void 0 : null === a.startTime ? null : a.startTime.toISOString(),
                                                endTime: void 0 === a.endTime ? void 0 : null === a.endTime ? null : a.endTime.toISOString(),
                                                visibility: a.visibility,
                                                groupId: a.groupId,
                                                placeId: a.placeId,
                                                categories: void 0 === a.categories ? void 0 : null === a.categories ? null : a.categories.map(m),
                                                thumbnails: void 0 === a.thumbnails ? void 0 : null === a.thumbnails ? null : a.thumbnails.map(k),
                                                featuringStatus: a.featuringStatus,
                                                tagline: a.tagline
                                            }
                                        }(a.gameEventsCreateGameEventRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return p(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.gameEventsCreateGameEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.gameEventsCreateGameEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.gameEventsGetGameEventsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling gameEventsGetGameEvents.");
                                    return d = {}, void 0 !== a.pageSize && (d.pageSize = a.pageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.startsBefore && (d.startsBefore = a.startsBefore.toISOString()), void 0 !== a.startsAfter && (d.startsAfter = a.startsAfter.toISOString()), void 0 !== a.endsBefore && (d.endsBefore = a.endsBefore.toISOString()), void 0 !== a.endsAfter && (d.endsAfter = a.endsAfter.toISOString()), void 0 !== a.visibility && (d.visibility = a.visibility), void 0 !== a.fields && (d.fields = a.fields), e = {}, [4, this.request({
                                        path: "/v3/universes/{universeId}/game-events".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v3/universes/{universeId}/game-events",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            gameEvents: (0, b.u)(a, "gameEvents") ? null === a.gameEvents ? null : a.gameEvents.map(p) : void 0,
                                            nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0,
                                            previousPageToken: (0, b.u)(a, "previousPageToken") ? a.previousPageToken : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.gameEventsGetGameEvents = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.gameEventsGetGameEventsRaw(a, b)];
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
                d(c, a), c.prototype.notificationsUpdateNotificationsPreferencesRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/notifications/preferences",
                                        schemaPath: "/v1/notifications/preferences",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                isEnabled: a.isEnabled
                                            }
                                        }(a.notificationsUpdateNotificationsPreferencesRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g)]
                            }
                        })
                    })
                }, c.prototype.notificationsUpdateNotificationsPreferences = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.notificationsUpdateNotificationsPreferencesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.notificationsUpdateUserModalHistoryRaw = function(a) {
                    return e(this, void 0, void 0, function() {
                        var c, d, e;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/notifications/modal-history",
                                        schemaPath: "/v1/notifications/modal-history",
                                        method: "POST",
                                        headers: d,
                                        query: c
                                    }, a)];
                                case 1:
                                    return e = f.sent(), [2, new b.H(e)]
                            }
                        })
                    })
                }, c.prototype.notificationsUpdateUserModalHistory = function(a) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.notificationsUpdateUserModalHistoryRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }
            }(b._), function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                d(c, a), c.prototype.pageDetailsEventDetailsPageRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, void 0 !== a.eventId && (d.eventId = a.eventId), void 0 !== a.enabledCapabilities && (d.enabledCapabilities = a.enabledCapabilities), e = {}, [4, this.request({
                                        path: "/v1beta1/event-details-page",
                                        schemaPath: "/v1beta1/event-details-page",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.V(g)]
                            }
                        })
                    })
                }, c.prototype.pageDetailsEventDetailsPage = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.pageDetailsEventDetailsPageRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }
            }(b._), function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                d(c, a), c.prototype.rsvpGetRsvpCountersRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.virtualEventId || void 0 === a.virtualEventId) throw new b.w("virtualEventId", "Required parameter requestParameters.virtualEventId was null or undefined when calling rsvpGetRsvpCounters.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/virtual-events/{virtualEventId}/rsvps/counters".replace("{".concat("virtualEventId", "}"), encodeURIComponent(String(a.virtualEventId))),
                                        schemaPath: "/v1/virtual-events/{virtualEventId}/rsvps/counters",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        var c;
                                        return null == a ? a : {
                                            counters: (0, b.u)(a, "counters") ? null == (c = a.counters) ? c : {
                                                none: (0, b.u)(c, "none") ? c.none : void 0,
                                                going: (0, b.u)(c, "going") ? c.going : void 0,
                                                maybeGoing: (0, b.u)(c, "maybeGoing") ? c.maybeGoing : void 0,
                                                notGoing: (0, b.u)(c, "notGoing") ? c.notGoing : void 0
                                            } : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.rsvpGetRsvpCounters = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.rsvpGetRsvpCountersRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.rsvpGetUserRsvpedEventsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/my-rsvps",
                                        schemaPath: "/v1/my-rsvps",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.rsvpGetUserRsvpedEvents = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.rsvpGetUserRsvpedEventsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.rsvpGetVirtualEventRsvpsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.virtualEventId || void 0 === a.virtualEventId) throw new b.w("virtualEventId", "Required parameter requestParameters.virtualEventId was null or undefined when calling rsvpGetVirtualEventRsvps.");
                                    return d = {}, void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/virtual-events/{virtualEventId}/rsvps".replace("{".concat("virtualEventId", "}"), encodeURIComponent(String(a.virtualEventId))),
                                        schemaPath: "/v1/virtual-events/{virtualEventId}/rsvps",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            nextPageCursor: (0, b.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0,
                                            previousPageCursor: (0, b.u)(a, "previousPageCursor") ? a.previousPageCursor : void 0,
                                            data: (0, b.u)(a, "data") ? null === a.data ? null : a.data.map(q) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.rsvpGetVirtualEventRsvps = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.rsvpGetVirtualEventRsvpsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.rsvpRsvpToEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.virtualEventId || void 0 === a.virtualEventId) throw new b.w("virtualEventId", "Required parameter requestParameters.virtualEventId was null or undefined when calling rsvpRsvpToEvent.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/virtual-events/{virtualEventId}/rsvps".replace("{".concat("virtualEventId", "}"), encodeURIComponent(String(a.virtualEventId))),
                                        schemaPath: "/v1/virtual-events/{virtualEventId}/rsvps",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                rsvpStatus: a.rsvpStatus
                                            }
                                        }(a.rsvpRsvpToEventRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return q(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.rsvpRsvpToEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.rsvpRsvpToEventRaw(a, b)];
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
                return d(c, a), c.prototype.universesGetUniverseEventOccurrencesRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling universesGetUniverseEventOccurrences.");
                                    return d = {}, void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/universes/{universeId}/event-occurrences".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/universes/{universeId}/event-occurrences",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.universesGetUniverseEventOccurrences = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.universesGetUniverseEventOccurrencesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.universesGetUniverseVirtualEventsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling universesGetUniverseVirtualEvents.");
                                    return d = {}, void 0 !== a.fromUtc && (d.fromUtc = a.fromUtc.toISOString()), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/universes/{universeId}/virtual-events".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/universes/{universeId}/virtual-events",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.universesGetUniverseVirtualEvents = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.universesGetUniverseVirtualEventsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._)),
            x = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.universesV2GetUniverseVirtualEventsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new b.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling universesV2GetUniverseVirtualEvents.");
                                    return d = {}, void 0 !== a.startsBefore && (d.startsBefore = a.startsBefore.toISOString()), void 0 !== a.startsAfter && (d.startsAfter = a.startsAfter.toISOString()), void 0 !== a.endsBefore && (d.endsBefore = a.endsBefore.toISOString()), void 0 !== a.endsAfter && (d.endsAfter = a.endsAfter.toISOString()), void 0 !== a.visibility && (d.visibility = a.visibility), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v2/universes/{universeId}/experience-events".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v2/universes/{universeId}/experience-events",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.universesV2GetUniverseVirtualEvents = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.universesV2GetUniverseVirtualEventsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            y = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.virtualEventsCreateVirtualEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/virtual-events/create",
                                        schemaPath: "/v1/virtual-events/create",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                title: a.title,
                                                subtitle: a.subtitle,
                                                description: a.description,
                                                eventTime: i(a.eventTime),
                                                universeId: a.universeId,
                                                placeId: a.placeId,
                                                groupId: a.groupId,
                                                eventCategories: void 0 === a.eventCategories ? void 0 : null === a.eventCategories ? null : a.eventCategories.map(m),
                                                thumbnails: void 0 === a.thumbnails ? void 0 : null === a.thumbnails ? null : a.thumbnails.map(k),
                                                visibility: a.visibility,
                                                tagline: a.tagline,
                                                featuringStatus: a.featuringStatus
                                            }
                                        }(a.virtualEventsCreateVirtualEventRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsCreateVirtualEvent = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsCreateVirtualEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsDeleteVirtualEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling virtualEventsDeleteVirtualEvent.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/virtual-events/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/virtual-events/{id}",
                                        method: "DELETE",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            isDeleted: (0, b.u)(a, "isDeleted") ? a.isDeleted : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsDeleteVirtualEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsDeleteVirtualEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetCreatorVirtualEventsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, void 0 !== a.groupId && (d.groupId = a.groupId), void 0 !== a.filterBy && (d.filterBy = a.filterBy), void 0 !== a.fromUtc && (d.fromUtc = a.fromUtc.toISOString()), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.limit && (d.limit = a.limit), void 0 !== a.sortBy && (d.sortBy = a.sortBy), void 0 !== a.sortOrder && (d.sortOrder = a.sortOrder), e = {}, [4, this.request({
                                        path: "/v1/virtual-events/my-events",
                                        schemaPath: "/v1/virtual-events/my-events",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetCreatorVirtualEvents = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsGetCreatorVirtualEventsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetGroupExperienceEventsRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling virtualEventsGetGroupExperienceEvents.");
                                    return d = {}, void 0 !== a.endsAfter && (d.endsAfter = a.endsAfter.toISOString()), void 0 !== a.visibility && (d.visibility = a.visibility), void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.reverse && (d.reverse = a.reverse), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/virtual-events/groups/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/virtual-events/groups/{id}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetGroupExperienceEvents = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsGetGroupExperienceEventsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetPermissionsForHostRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, void 0 !== a.hostId && (d.hostId = a.hostId), void 0 !== a.hostType && (d.hostType = a.hostType), e = {}, [4, this.request({
                                        path: "/v1/virtual-events/permissions",
                                        schemaPath: "/v1/virtual-events/permissions",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            maxPermissionLevel: (0, b.u)(a, "maxPermissionLevel") ? a.maxPermissionLevel : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetPermissionsForHost = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsGetPermissionsForHostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetPublicVirtualEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling virtualEventsGetPublicVirtualEvent.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/virtual-events/public/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/virtual-events/public/{id}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetPublicVirtualEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsGetPublicVirtualEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetVirtualEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling virtualEventsGetVirtualEvent.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/virtual-events/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/virtual-events/{id}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return r(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsGetVirtualEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsGetVirtualEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsUpdateVirtualEventRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling virtualEventsUpdateVirtualEvent.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/virtual-events/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/virtual-events/{id}",
                                        method: "PATCH",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                title: a.title,
                                                subtitle: a.subtitle,
                                                description: a.description,
                                                eventTime: n(a.eventTime),
                                                universeId: a.universeId,
                                                placeId: a.placeId,
                                                visibility: a.visibility,
                                                eventCategories: void 0 === a.eventCategories ? void 0 : null === a.eventCategories ? null : a.eventCategories.map(m),
                                                thumbnails: void 0 === a.thumbnails ? void 0 : null === a.thumbnails ? null : a.thumbnails.map(k),
                                                tagline: a.tagline,
                                                featuringStatus: a.featuringStatus
                                            }
                                        }(a.virtualEventsUpdateVirtualEventRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            isUpdated: (0, b.u)(a, "isUpdated") ? a.isUpdated : void 0,
                                            thumbnailsUpdated: (0, b.u)(a, "thumbnailsUpdated") ? a.thumbnailsUpdated : void 0,
                                            categoriesUpdated: (0, b.u)(a, "categoriesUpdated") ? a.categoriesUpdated : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsUpdateVirtualEvent = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsUpdateVirtualEventRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.virtualEventsUpdateVirtualEventStatusRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new b.w("id", "Required parameter requestParameters.id was null or undefined when calling virtualEventsUpdateVirtualEventStatus.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/virtual-events/{id}/status".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/virtual-events/{id}/status",
                                        method: "PATCH",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                eventStatus: a.eventStatus
                                            }
                                        }(a.virtualEventsUpdateVirtualEventStatusRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            isUpdated: (0, b.u)(a, "isUpdated") ? a.isUpdated : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.virtualEventsUpdateVirtualEventStatus = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.virtualEventsUpdateVirtualEventStatusRaw(a, b)];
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
            Enabled: "enabled",
            Disabled: "disabled"
        }, "A", 0, x, "G", 0, {
            Private: "private",
            Public: "public",
            Moderated: "moderated"
        }, "H", 0, {
            Unpublished: "unpublished",
            Active: "active",
            Cancelled: "cancelled",
            Moderated: "moderated"
        }, "I", 0, w, "P", 0, y, "T", 0, {
            User: "user",
            Group: "group"
        }, "W", 0, {
            CreatedUtc: "createdUtc",
            StartUtc: "startUtc"
        }, "Y", 0, v, "f", 0, {
            Asc: "asc",
            Desc: "desc"
        }, "s", 0, {
            Upcoming: "upcoming",
            Past: "past",
            Drafts: "drafts",
            Cancelled: "cancelled"
        }, "x", 0, {
            ContentUpdate: "contentUpdate",
            LocationUpdate: "locationUpdate",
            SystemUpdate: "systemUpdate",
            Activity: "activity",
            NewContent: "newContent",
            ItemDrop: "itemDrop",
            NewSeason: "newSeason",
            NewLocation: "newLocation",
            NewMap: "newMap",
            MoreLevels: "moreLevels",
            NewFeature: "newFeature",
            EarlyAccess: "earlyAccess",
            Expansion: "expansion",
            Challenge: "challenge",
            Quest: "quest",
            Festival: "festival"
        }])
    }, 213067, a => {
        var b = a.i(776203);
        a.s(["f", 0, class a extends Error {
            constructor(c, d = "") {
                super("Generic BEDEV1 Error"), (0, b._)(this, "code", void 0), (0, b._)(this, "message", void 0), this.code = c, this.message = d, Error.captureStackTrace && Error.captureStackTrace(this, a)
            }
        }])
    }, 227987, a => {
        var b = a.i(185915);
        a.s(["f", 0, async function(a) {
            try {
                var c, d, e;
                let f = (0, b.f)(a);
                if (!f) return null;
                let g = await f.json();
                if (Array.isArray(g.errors) && g.errors.length > 0) {
                    let a = g.errors[0];
                    if (a) return {
                        status: f.status,
                        code: a.code,
                        message: a.message,
                        userFacingMessage: a.userFacingMessage,
                        fieldData: a.fieldData,
                        allErrors: g.errors.map(a => ({
                            code: a.code,
                            message: a.message,
                            userFacingMessage: a.userFacingMessage,
                            fieldData: a.fieldData
                        }))
                    }
                }
                if (void 0 !== g.message || void 0 !== g.code) return {
                    status: f.status,
                    code: "number" == typeof g.code ? g.code : 0,
                    message: null != (c = g.message) ? c : "",
                    userFacingMessage: g.userFacingMessage
                };
                if (void 0 !== g.detail || void 0 !== g.title) return {
                    status: f.status,
                    code: 0,
                    message: null != (d = null != (e = g.detail) ? e : g.title) ? d : ""
                };
                return null
            } catch (a) {
                return null
            }
        }])
    }, 671376, a => {
        var b = a.i(307529);
        a.s(["f", () => b.f])
    }, 475360, a => {
        var b = a.i(251622);
        a.s(["f", () => b.U])
    }]);
})()

//# debugId=133dbc4e-5417-9473-27ab-83ec116902f8
//# sourceMappingURL=28360ph6hxsiq.js.map