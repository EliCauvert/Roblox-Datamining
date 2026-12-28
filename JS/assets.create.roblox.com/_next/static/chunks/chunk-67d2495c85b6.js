;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "7541f5ff-d88a-da69-e2df-0b605ef96b5f")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 80338, a => {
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
        "function" == typeof SuppressedError && SuppressedError;

        function f(a) {
            var c;
            return null == (c = a) ? c : {
                notificationChannel: (0, b.u)(c, "notificationChannel") ? c.notificationChannel : void 0,
                status: (0, b.u)(c, "status") ? c.status : void 0
            }
        }

        function g(a) {
            if (void 0 !== a) return null === a ? null : {
                notificationChannel: a.notificationChannel,
                status: a.status
            }
        }

        function h(a) {
            var c;
            return null == (c = a) ? c : {
                notificationType: (0, b.u)(c, "notificationType") ? c.notificationType : void 0,
                status: (0, b.u)(c, "status") ? c.status : void 0,
                localizedNotificationTypeName: (0, b.u)(c, "localizedNotificationTypeName") ? c.localizedNotificationTypeName : void 0,
                localizedNotificationTypeDescription: (0, b.u)(c, "localizedNotificationTypeDescription") ? c.localizedNotificationTypeDescription : void 0,
                notificationChannelPreferences: (0, b.u)(c, "notificationChannelPreferences") ? c.notificationChannelPreferences.map(f) : void 0
            }
        }

        function i(a) {
            if (void 0 !== a) return null === a ? null : {
                notificationType: a.notificationType,
                status: a.status,
                localizedNotificationTypeName: a.localizedNotificationTypeName,
                localizedNotificationTypeDescription: a.localizedNotificationTypeDescription,
                notificationChannelPreferences: void 0 === a.notificationChannelPreferences ? void 0 : a.notificationChannelPreferences.map(g)
            }
        }

        function j(a) {
            var c;
            return null == (c = a) ? c : {
                notificationCategoryName: (0, b.u)(c, "notificationCategoryName") ? c.notificationCategoryName : void 0,
                localizedNotificationCategoryName: (0, b.u)(c, "localizedNotificationCategoryName") ? c.localizedNotificationCategoryName : void 0,
                notifications: (0, b.u)(c, "notifications") ? c.notifications.map(h) : void 0
            }
        }

        function k(a) {
            var c;
            return null == (c = a) ? c : {
                settingType: (0, b.u)(c, "settingType") ? c.settingType : void 0,
                settingValue: (0, b.u)(c, "settingValue") ? c.settingValue : void 0
            }
        }

        function l(a, c) {
            var d, e;
            return null == a ? a : {
                emailSettings: (0, b.u)(a, "emailSettings") ? null == (d = a.emailSettings) ? d : {
                    disableAllEmails: (0, b.u)(d, "disableAllEmails") ? d.disableAllEmails : void 0,
                    notifyJobApplication: (0, b.u)(d, "notifyJobApplication") ? d.notifyJobApplication : void 0,
                    notifyApplicantRescinded: (0, b.u)(d, "notifyApplicantRescinded") ? d.notifyApplicantRescinded : void 0,
                    notifyNewMessage: (0, b.u)(d, "notifyNewMessage") ? d.notifyNewMessage : void 0,
                    notifyApplicationStatus: (0, b.u)(d, "notifyApplicationStatus") ? d.notifyApplicationStatus : void 0,
                    notifyInviteToJob: (0, b.u)(d, "notifyInviteToJob") ? d.notifyInviteToJob : void 0
                } : void 0,
                privacySettings: (0, b.u)(a, "privacySettings") ? null == (e = a.privacySettings) ? e : {
                    talentHubRestrictions: (0, b.u)(e, "talentHubRestrictions") ? e.talentHubRestrictions : void 0
                } : void 0
            }
        }
        var m = function(a) {
            function f() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function d() {
                    this.constructor = a
                }
                c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
            }(f, a), f.prototype.v1NotificationsSettingsPatchRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/notifications/settings",
                                    schemaPath: "/v1/notifications/settings",
                                    method: "PATCH",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            notificationsSettings: void 0 === a.notificationsSettings ? void 0 : a.notificationsSettings.map(i)
                                        }
                                    }(a.v1NotificationsSettingsPatchRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, f.prototype.v1NotificationsSettingsPatch = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1NotificationsSettingsPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1NotificationsSettingsPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/notifications/settings",
                                    schemaPath: "/v1/notifications/settings",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            notificationChannels: a.notificationChannels
                                        }
                                    }(a.v1NotificationsSettingsPostRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        categories: (0, b.u)(a, "categories") ? a.categories.map(j) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v1NotificationsSettingsPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1NotificationsSettingsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1NotificationsUnsubscribePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/notifications/unsubscribe",
                                    schemaPath: "/v1/notifications/unsubscribe",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            hash: a.hash,
                                            choice: a.choice,
                                            notificationType: a.notificationType
                                        }
                                    }(a.v1NotificationsUnsubscribePostRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, f.prototype.v1NotificationsUnsubscribePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1NotificationsUnsubscribePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1NotificationsValidatePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/notifications/validate",
                                    schemaPath: "/v1/notifications/validate",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            hash: a.hash,
                                            notificationType: a.notificationType
                                        }
                                    }(a.v1NotificationsValidatePostRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g)]
                        }
                    })
                })
            }, f.prototype.v1NotificationsValidatePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1NotificationsValidatePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1SettingsPatchRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/settings",
                                    schemaPath: "/v1/settings",
                                    method: "PATCH",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            settingsType: a.settingsType,
                                            talentHubSettings: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    emailSettings: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            disableAllEmails: a.disableAllEmails,
                                                            notifyJobApplication: a.notifyJobApplication,
                                                            notifyApplicantRescinded: a.notifyApplicantRescinded,
                                                            notifyNewMessage: a.notifyNewMessage,
                                                            notifyApplicationStatus: a.notifyApplicationStatus,
                                                            notifyInviteToJob: a.notifyInviteToJob
                                                        }
                                                    }(a.emailSettings),
                                                    privacySettings: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            talentHubRestrictions: a.talentHubRestrictions
                                                        }
                                                    }(a.privacySettings)
                                                }
                                            }(a.talentHubSettings)
                                        }
                                    }(a.updateCreatorSettingsByUserIdAndSettingsTypeRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                                        settingsType: (0, b.u)(a, "settingsType") ? a.settingsType : void 0,
                                        talentHubSettings: (0, b.u)(a, "talentHubSettings") ? l(a.talentHubSettings) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v1SettingsPatch = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SettingsPatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1SettingsPostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/settings",
                                    schemaPath: "/v1/settings",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            settingsType: a.settingsType
                                        }
                                    }(a.getOrCreateCreatorSettingsByUserIdAndSettingsTypeRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                                        settingsType: (0, b.u)(a, "settingsType") ? a.settingsType : void 0,
                                        isCreated: (0, b.u)(a, "isCreated") ? a.isCreated : void 0,
                                        talentHubSettings: (0, b.u)(a, "talentHubSettings") ? l(a.talentHubSettings) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v1SettingsPost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SettingsPostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1SettingsUserIdUserIdSettingsTypeSettingsTypeDeleteRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1SettingsUserIdUserIdSettingsTypeSettingsTypeDelete.");
                                if (null === a.settingsType || void 0 === a.settingsType) throw new b.w("settingsType", "Required parameter requestParameters.settingsType was null or undefined when calling v1SettingsUserIdUserIdSettingsTypeSettingsTypeDelete.");
                                return d = {}, f = {}, [4, this.request({
                                    path: "/v1/settings/user_id/{userId}/settings_type/{settingsType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("settingsType", "}"), encodeURIComponent(String(a.settingsType))),
                                    schemaPath: "/v1/settings/user_id/{userId}/settings_type/{settingsType}",
                                    method: "DELETE",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        isSuccess: (0, b.u)(a, "isSuccess") ? a.isSuccess : void 0,
                                        settingsType: (0, b.u)(a, "settingsType") ? a.settingsType : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v1SettingsUserIdUserIdSettingsTypeSettingsTypeDelete = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1SettingsUserIdUserIdSettingsTypeSettingsTypeDeleteRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1UnsubscribeUnsubscribePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/unsubscribe/unsubscribe",
                                    schemaPath: "/v1/unsubscribe/unsubscribe",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            hash: a.hash,
                                            unsubscribeType: a.unsubscribeType
                                        }
                                    }(a.v1UnsubscribeUnsubscribePostRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        isSuccess: (0, b.u)(a, "isSuccess") ? a.isSuccess : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v1UnsubscribeUnsubscribePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UnsubscribeUnsubscribePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v1UnsubscribeValidatePostRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/unsubscribe/validate",
                                    schemaPath: "/v1/unsubscribe/validate",
                                    method: "POST",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            hash: a.hash,
                                            unsubscribeType: a.unsubscribeType
                                        }
                                    }(a.v1UnsubscribeValidatePostRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        isValid: (0, b.u)(a, "isValid") ? a.isValid : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v1UnsubscribeValidatePost = function() {
                return d(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v1UnsubscribeValidatePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v2SettingsUserUserIdGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2SettingsUserUserIdGet.");
                                return d = {}, void 0 !== a.maxPageSize && (d.maxPageSize = a.maxPageSize), void 0 !== a.pageToken && (d.pageToken = a.pageToken), f = {}, [4, this.request({
                                    path: "/v2/settings/user/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                    schemaPath: "/v2/settings/user/{userId}",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                                        settings: (0, b.u)(a, "settings") ? a.settings.map(k) : void 0,
                                        nextPageToken: (0, b.u)(a, "nextPageToken") ? a.nextPageToken : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v2SettingsUserUserIdGet = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsUserUserIdGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v2SettingsUserUserIdSettingSettingTypeGetRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2SettingsUserUserIdSettingSettingTypeGet.");
                                if (null === a.settingType || void 0 === a.settingType) throw new b.w("settingType", "Required parameter requestParameters.settingType was null or undefined when calling v2SettingsUserUserIdSettingSettingTypeGet.");
                                return d = {}, f = {}, [4, this.request({
                                    path: "/v2/settings/user/{userId}/setting/{settingType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("settingType", "}"), encodeURIComponent(String(a.settingType))),
                                    schemaPath: "/v2/settings/user/{userId}/setting/{settingType}",
                                    method: "GET",
                                    headers: f,
                                    query: d
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                                        settingType: (0, b.u)(a, "settingType") ? a.settingType : void 0,
                                        settingValue: (0, b.u)(a, "settingValue") ? a.settingValue : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v2SettingsUserUserIdSettingSettingTypeGet = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsUserUserIdSettingSettingTypeGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f.prototype.v2SettingsUserUserIdSettingSettingTypePatchRaw = function(a, c) {
                return d(this, void 0, void 0, function() {
                    var d, f, g;
                    return e(this, function(e) {
                        switch (e.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2SettingsUserUserIdSettingSettingTypePatch.");
                                if (null === a.settingType || void 0 === a.settingType) throw new b.w("settingType", "Required parameter requestParameters.settingType was null or undefined when calling v2SettingsUserUserIdSettingSettingTypePatch.");
                                return d = {}, (f = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v2/settings/user/{userId}/setting/{settingType}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))).replace("{".concat("settingType", "}"), encodeURIComponent(String(a.settingType))),
                                    schemaPath: "/v2/settings/user/{userId}/setting/{settingType}",
                                    method: "PATCH",
                                    headers: f,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            settingType: a.settingType,
                                            settingValue: a.settingValue
                                        }
                                    }(a.updateOrCreateGenericCreatorSettingsByUserIdAndSettingTypeRequest)
                                }, c)];
                            case 1:
                                return g = e.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        userId: (0, b.u)(a, "userId") ? a.userId : void 0,
                                        settingType: (0, b.u)(a, "settingType") ? a.settingType : void 0,
                                        settingValue: (0, b.u)(a, "settingValue") ? a.settingValue : void 0
                                    }
                                })]
                        }
                    })
                })
            }, f.prototype.v2SettingsUserUserIdSettingSettingTypePatch = function(a, b) {
                return d(this, void 0, void 0, function() {
                    return e(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsUserUserIdSettingSettingTypePatchRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, f
        }(b._);
        a.s(["I", 0, {
            Invalid: "GENERIC_CREATOR_SETTING_TYPE_INVALID",
            Theme: "GENERIC_CREATOR_SETTING_TYPE_THEME",
            HomeHomepageUpsell: "GENERIC_CREATOR_SETTING_TYPE_HOME_HOMEPAGE_UPSELL",
            HomeStudioDocumentationUpsell: "GENERIC_CREATOR_SETTING_TYPE_HOME_STUDIO_DOCUMENTATION_UPSELL",
            HomeShowTour: "GENERIC_CREATOR_SETTING_TYPE_HOME_SHOW_TOUR",
            DataSharingDefaults: "GENERIC_CREATOR_SETTING_TYPE_DATA_SHARING_DEFAULTS",
            ShowMinimumSpecBanner: "GENERIC_CREATOR_SETTING_TYPE_SHOW_MINIMUM_SPEC_BANNER",
            HubHomeLastViewedDate: "GENERIC_CREATOR_SETTING_TYPE_HUB_HOME_LAST_VIEWED_DATE",
            CoursesTakeSurveyBanner: "GENERIC_CREATOR_SETTING_TYPE_COURSES_TAKE_SURVEY_BANNER",
            CoursesExploreCoursesBanner: "GENERIC_CREATOR_SETTING_TYPE_COURSES_EXPLORE_COURSES_BANNER",
            HomeAgeVerificationUpsell: "GENERIC_CREATOR_SETTING_TYPE_HOME_AGE_VERIFICATION_UPSELL",
            NotificationsM2Tooltip: "GENERIC_CREATOR_SETTING_TYPE_NOTIFICATIONS_M2_TOOLTIP",
            GroupUnifiedAcknowledgement: "GENERIC_CREATOR_SETTING_TYPE_GROUP_UNIFIED_ACKNOWLEDGEMENT",
            CreatorHubNavPin: "GENERIC_CREATOR_SETTING_TYPE_CREATOR_HUB_NAV_PIN",
            PlayerSupportTranslateAll: "GENERIC_CREATOR_SETTING_TYPE_PLAYER_SUPPORT_TRANSLATE_ALL"
        }, "P", 0, m, "S", 0, {
            Invalid: "NOTIFICATION_PREFERENCE_STATUS_INVALID",
            All: "NOTIFICATION_PREFERENCE_STATUS_ALL",
            Personalized: "NOTIFICATION_PREFERENCE_STATUS_PERSONALIZED",
            None: "NOTIFICATION_PREFERENCE_STATUS_NONE"
        }, "t", 0, {
            Invalid: "UNSUBSCRIBE_CHOICE_INVALID",
            One: "UNSUBSCRIBE_CHOICE_ONE",
            All: "UNSUBSCRIBE_CHOICE_ALL"
        }])
    }, 628520, a => {
        let b = a.i(643766).createContext({});
        a.s(["D", 0, b])
    }, 246481, 693985, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(433659),
            g = a.i(179183),
            h = a.i(365434),
            i = a.i(677484),
            j = a.i(628520),
            k = a.i(657698),
            l = a.i(785517),
            m = a.i(379044),
            n = a.i(364294),
            o = a.i(274438),
            p = a.i(268953),
            q = a.i(144796),
            r = a.i(347419);

        function s(a) {
            return (0, f.g)("MuiDialog", a)
        }
        var t = (0, i.g)("MuiDialog", ["root", "scrollPaper", "scrollBody", "container", "paper", "paperScrollPaper", "paperScrollBody", "paperWidthFalse", "paperWidthXs", "paperWidthSm", "paperWidthMd", "paperWidthLg", "paperWidthXl", "paperFullWidth", "paperFullScreen"]);
        let u = ["aria-describedby", "aria-labelledby", "BackdropComponent", "BackdropProps", "children", "className", "disableEscapeKeyDown", "fullScreen", "fullWidth", "maxWidth", "onBackdropClick", "onClick", "onClose", "open", "PaperComponent", "PaperProps", "scroll", "TransitionComponent", "transitionDuration", "TransitionProps"],
            v = (0, h.s)(m.M, {
                name: "MuiDialog",
                slot: "Backdrop",
                overrides: (a, b) => b.backdrop
            })({
                zIndex: -1
            }),
            w = (0, h.s)(n.M, {
                name: "MuiDialog",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({
                "@media print": {
                    position: "absolute !important"
                }
            }),
            x = (0, h.s)("div", {
                name: "MuiDialog",
                slot: "Container",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.container, b["scroll".concat((0, f.a)(c.scroll))]]
                }
            })(a => {
                let {
                    ownerState: b
                } = a;
                return (0, g._)({
                    height: "100%",
                    "@media print": {
                        height: "auto"
                    },
                    outline: 0
                }, "paper" === b.scroll && {
                    display: "flex",
                    justifyContent: "center",
                    alignItems: "center"
                }, "body" === b.scroll && {
                    overflowY: "auto",
                    overflowX: "hidden",
                    textAlign: "center",
                    "&::after": {
                        content: '""',
                        display: "inline-block",
                        verticalAlign: "middle",
                        height: "100%",
                        width: "0"
                    }
                })
            }),
            y = (0, h.s)(o.M, {
                name: "MuiDialog",
                slot: "Paper",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.paper, b["scrollPaper".concat((0, f.a)(c.scroll))], b["paperWidth".concat((0, f.a)(String(c.maxWidth)))], c.fullWidth && b.paperFullWidth, c.fullScreen && b.paperFullScreen]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, g._)({
                    margin: 32,
                    position: "relative",
                    overflowY: "auto",
                    "@media print": {
                        overflowY: "visible",
                        boxShadow: "none"
                    }
                }, "paper" === c.scroll && {
                    display: "flex",
                    flexDirection: "column",
                    maxHeight: "calc(100% - 64px)"
                }, "body" === c.scroll && {
                    display: "inline-block",
                    verticalAlign: "middle",
                    textAlign: "left"
                }, !c.maxWidth && {
                    maxWidth: "calc(100% - 64px)"
                }, "xs" === c.maxWidth && {
                    maxWidth: "px" === b.breakpoints.unit ? Math.max(b.breakpoints.values.xs, 444) : "max(".concat(b.breakpoints.values.xs).concat(b.breakpoints.unit, ", 444px)"),
                    ["&.".concat(t.paperScrollBody)]: {
                        [b.breakpoints.down(Math.max(b.breakpoints.values.xs, 444) + 64)]: {
                            maxWidth: "calc(100% - 64px)"
                        }
                    }
                }, c.maxWidth && "xs" !== c.maxWidth && {
                    maxWidth: "".concat(b.breakpoints.values[c.maxWidth]).concat(b.breakpoints.unit),
                    ["&.".concat(t.paperScrollBody)]: {
                        [b.breakpoints.down(b.breakpoints.values[c.maxWidth] + 64)]: {
                            maxWidth: "calc(100% - 64px)"
                        }
                    }
                }, c.fullWidth && {
                    width: "calc(100% - 64px)"
                }, c.fullScreen && {
                    margin: 0,
                    width: "100%",
                    maxWidth: "100%",
                    height: "100%",
                    maxHeight: "none",
                    borderRadius: 0,
                    ["&.".concat(t.paperScrollBody)]: {
                        margin: 0,
                        maxWidth: "100%"
                    }
                })
            }),
            z = c.forwardRef(function(a, b) {
                let d = (0, p.u)({
                        props: a,
                        name: "MuiDialog"
                    }),
                    e = (0, k.u)(),
                    i = {
                        enter: e.transitions.duration.enteringScreen,
                        exit: e.transitions.duration.leavingScreen
                    },
                    {
                        "aria-describedby": m,
                        "aria-labelledby": n,
                        BackdropComponent: t,
                        BackdropProps: z,
                        children: A,
                        className: B,
                        disableEscapeKeyDown: C = !1,
                        fullScreen: D = !1,
                        fullWidth: E = !1,
                        maxWidth: F = "sm",
                        onBackdropClick: G,
                        onClick: H,
                        onClose: I,
                        open: J,
                        PaperComponent: K = o.M,
                        PaperProps: L = {},
                        scroll: M = "paper",
                        TransitionComponent: N = r.F,
                        transitionDuration: O = i,
                        TransitionProps: P
                    } = d,
                    Q = (0, f._)(d, u),
                    R = (0, g._)({}, d, {
                        disableEscapeKeyDown: C,
                        fullScreen: D,
                        fullWidth: E,
                        maxWidth: F,
                        scroll: M
                    }),
                    S = (a => {
                        let {
                            classes: b,
                            scroll: c,
                            maxWidth: d,
                            fullWidth: e,
                            fullScreen: g
                        } = a, i = {
                            root: ["root"],
                            container: ["container", "scroll".concat((0, f.a)(c))],
                            paper: ["paper", "paperScroll".concat((0, f.a)(c)), "paperWidth".concat((0, f.a)(String(d))), e && "paperFullWidth", g && "paperFullScreen"]
                        };
                        return (0, h.a)(i, s, b)
                    })(R),
                    T = c.useRef(),
                    U = (0, q.u)(n),
                    V = c.useMemo(() => ({
                        titleId: U
                    }), [U]);
                return (0, l.jsx)(w, (0, g._)({
                    className: (0, h.c)(S.root, B),
                    closeAfterTransition: !0,
                    components: {
                        Backdrop: v
                    },
                    componentsProps: {
                        backdrop: (0, g._)({
                            transitionDuration: O,
                            as: t
                        }, z)
                    },
                    disableEscapeKeyDown: C,
                    onClose: I,
                    open: J,
                    ref: b,
                    onClick: a => {
                        H && H(a), T.current && (T.current = null, G && G(a), I && I(a, "backdropClick"))
                    },
                    ownerState: R
                }, Q, {
                    children: (0, l.jsx)(N, (0, g._)({
                        appear: !0,
                        in: J,
                        timeout: O,
                        role: "presentation"
                    }, P, {
                        children: (0, l.jsx)(x, {
                            className: (0, h.c)(S.container),
                            onMouseDown: a => {
                                T.current = a.target === a.currentTarget
                            },
                            ownerState: R,
                            children: (0, l.jsx)(y, (0, g._)({
                                as: K,
                                elevation: 24,
                                role: "dialog",
                                "aria-describedby": m,
                                "aria-labelledby": U
                            }, L, {
                                className: (0, h.c)(S.paper, L.className),
                                ownerState: R,
                                children: (0, l.jsx)(j.D.Provider, {
                                    value: V,
                                    children: A
                                })
                            }))
                        })
                    }))
                }))
            });
        a.s(["M", 0, z, "d", 0, t], 693985), a.i(860663);
        var A = (0, d.f)({
                name: "Dialog"
            })(function(a) {
                return {
                    paper: (0, b._)({
                        boxShadow: a.elevation.overlay,
                        backgroundColor: a.palette.surface[300]
                    }, a.border.radius.large),
                    xsmallBreakpointWidthOverride: {}
                }
            }),
            B = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.children;
                a.fullScreen;
                var h = a.className,
                    i = a.maxWidth,
                    j = (0, b.a)(a, ["classes", "children", "fullScreen", "className", "maxWidth"]),
                    k = A(void 0, {
                        props: {
                            classes: (0, e.f)(f, h)
                        }
                    });
                return c.default.createElement(z, (0, b._)({}, j, {
                    fullScreen: !1,
                    classes: k.classes,
                    maxWidth: "XSmall" === i ? "Small" : i,
                    ref: d
                }), g)
            });
        a.s(["f", 0, B], 246481)
    }, 148792, a => {
        var b = a.i(246481);
        a.s(["f", () => b.f])
    }, 973649, 197240, 272164, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(433659),
            g = a.i(179183),
            h = a.i(365434),
            i = a.i(677484),
            j = (0, i.g)("MuiDialogTitle", ["root"]);
        a.s(["d", 0, j, "g", 0, function(a) {
            return (0, f.g)("MuiDialogTitle", a)
        }], 197240);
        var k = a.i(785517),
            l = a.i(268953);

        function m(a) {
            return (0, f.g)("MuiDialogContent", a)
        }
        var n = (0, i.g)("MuiDialogContent", ["root", "dividers"]);
        let o = ["className", "dividers"],
            p = (0, h.s)("div", {
                name: "MuiDialogContent",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, c.dividers && b.dividers]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, g._)({
                    flex: "1 1 auto",
                    WebkitOverflowScrolling: "touch",
                    overflowY: "auto",
                    padding: "20px 24px"
                }, c.dividers ? {
                    padding: "16px 24px",
                    borderTop: "1px solid ".concat((b.vars || b).palette.divider),
                    borderBottom: "1px solid ".concat((b.vars || b).palette.divider)
                } : {
                    [".".concat(j.root, " + &")]: {
                        paddingTop: 0
                    }
                })
            }),
            q = c.forwardRef(function(a, b) {
                let c = (0, l.u)({
                        props: a,
                        name: "MuiDialogContent"
                    }),
                    {
                        className: d,
                        dividers: e = !1
                    } = c,
                    i = (0, f._)(c, o),
                    j = (0, g._)({}, c, {
                        dividers: e
                    }),
                    n = (a => {
                        let {
                            classes: b,
                            dividers: c
                        } = a;
                        return (0, h.a)({
                            root: ["root", c && "dividers"]
                        }, m, b)
                    })(j);
                return (0, k.jsx)(p, (0, g._)({
                    className: (0, h.c)(n.root, d),
                    ownerState: j,
                    ref: b
                }, i))
            });
        a.s(["D", 0, q, "d", 0, n], 272164);
        var r = (0, d.f)({
                name: "DialogContent"
            })({
                root: {
                    paddingLeft: 20,
                    paddingRight: 20,
                    paddingBottom: 12
                },
                dividers: {
                    margin: "0 24px",
                    padding: "16px 0"
                }
            }),
            s = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.children,
                    h = a.className,
                    i = (0, b.a)(a, ["classes", "children", "className"]),
                    j = r(void 0, {
                        props: {
                            classes: (0, e.f)(f, h)
                        }
                    });
                return c.default.createElement(q, (0, b._)({}, i, {
                    classes: j.classes,
                    ref: d
                }), g)
            });
        a.s(["f", 0, s], 973649)
    }, 8994, a => {
        var b = a.i(973649);
        a.s(["f", () => b.f])
    }, 898012, a => {
        var b = a.i(179183),
            c = a.i(433659),
            d = a.i(219155),
            e = a.i(611785);
        let f = ["className", "elementType", "ownerState", "externalForwardedProps", "getSlotOwnerState", "internalForwardedProps"],
            g = ["component", "slots", "slotProps"],
            h = ["component"];
        a.s(["u", 0, function(a, i) {
            let {
                className: j,
                elementType: k,
                ownerState: l,
                externalForwardedProps: m,
                getSlotOwnerState: n,
                internalForwardedProps: o
            } = i, p = (0, c._)(i, f), {
                component: q,
                slots: r = {
                    [a]: void 0
                },
                slotProps: s = {
                    [a]: void 0
                }
            } = m, t = (0, c._)(m, g), u = r[a] || k, v = (0, d.r)(s[a], l), w = (0, d.m)((0, b._)({
                className: j
            }, p, {
                externalForwardedProps: "root" === a ? t : void 0,
                externalSlotProps: v
            })), {
                props: {
                    component: x
                },
                internalRef: y
            } = w, z = (0, c._)(w.props, h), A = (0, e.u)(y, null == v ? void 0 : v.ref, i.ref), B = n ? n(z) : {}, C = (0, b._)({}, l, B), D = "root" === a ? x || q : x, E = (0, d.a)(u, (0, b._)({}, "root" === a && !q && !r[a] && o, "root" !== a && !r[a] && o, z, D && {
                as: D
            }, {
                ref: A
            }), C);
            return Object.keys(B).forEach(a => {
                delete E[a]
            }), [u, E]
        }])
    }, 533414, a => {
        var b = a.i(643766);
        let c = b.useLayoutEffect,
            d = (a, d) => (e, f) => {
                var g;
                let h, i = (0, b.useRef)(f),
                    j = (0, b.useCallback)(() => {
                        try {
                            let b = a().getItem(e);
                            return b ? JSON.parse(b) : i.current
                        } catch (a) {
                            return console.warn("Error reading backingStorage (eventName: ".concat(d, ") key “").concat(e, "”:"), a), i.current
                        }
                    }, [e]),
                    [k, l] = (0, b.useState)(() => j());
                (0, b.useEffect)(() => {
                    l(j)
                }, [j]);
                let m = (g = b => {
                    try {
                        let c = b instanceof Function ? b(k) : b,
                            f = JSON.stringify(c),
                            g = a().getItem(e);
                        f !== g && (a().setItem(e, f), l(c), window.dispatchEvent(new CustomEvent(d, {
                            detail: {
                                key: e,
                                newValue: c
                            }
                        })))
                    } catch (a) {
                        console.warn("Error setting backingStorage (eventName: ".concat(d, ") key “").concat(e, "”:"), a)
                    }
                }, h = (0, b.useRef)(() => {
                    throw Error("Cannot call an event callback while rendering")
                }), c(() => {
                    h.current = g
                }, [g]), (0, b.useCallback)(function() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return h.current(...b)
                }, [h]));
                return (0, b.useEffect)(() => {
                    let b = a => {
                            let {
                                key: b,
                                newValue: c
                            } = a.detail;
                            b === e && l(c)
                        },
                        c = b => {
                            let {
                                key: c,
                                newValue: d
                            } = b;
                            b.storageArea === a() && c === e && l(JSON.parse(d))
                        };
                    return window.addEventListener("storage", c), window.addEventListener(d, b), () => {
                        window.removeEventListener("storage", c), window.removeEventListener(d, b)
                    }
                }, [e]), [k, m]
            };
        a.s(["T", 0, a => {
            let c = (0, b.useRef)(a);
            return (0, b.useInsertionEffect)(() => {
                c.current = a
            }), (0, b.useCallback)(function() {
                for (var a = arguments.length, b = Array(a), d = 0; d < a; d++) b[d] = arguments[d];
                return c.current(...b)
            }, [])
        }, "_", 0, (a, b) => d(() => window.sessionStorage, "session-storage")(a, b), "j", 0, (a, b) => d(() => window.localStorage, "local-storage")(a, b), "k", 0, (a, c) => {
            let [d, e] = (0, b.useState)(a);
            return (0, b.useEffect)(() => {
                let b = setTimeout(() => {
                    e(a)
                }, c);
                return () => {
                    clearTimeout(b)
                }
            }, [a, c]), d
        }, "y", 0, (a, c) => {
            let d = (0, b.useRef)(a);
            (0, b.useEffect)(() => {
                d.current = a
            }, [a]), (0, b.useEffect)(() => {
                if (null === c) return;
                let a = setInterval(() => d.current(), c);
                return () => {
                    clearInterval(a)
                }
            }, [c])
        }, "z", 0, a => {
            let c = (0, b.useRef)(void 0);
            return (0, b.useEffect)(() => {
                c.current = a
            }, [a]), c.current
        }])
    }]);
})()

//# debugId=7541f5ff-d88a-da69-e2df-0b605ef96b5f
//# sourceMappingURL=13x7diajk7xfs.js.map