;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "fd7c5cf4-5fd3-232a-877d-20aaeedaea26")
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
    }, 693985, 628520, a => {
        var b = a.i(433659),
            c = a.i(179183),
            d = a.i(643766),
            e = a.i(365434),
            f = a.i(677484);
        let g = d.createContext({});
        a.s(["D", 0, g], 628520);
        var h = a.i(657698),
            i = a.i(785517),
            j = a.i(379044),
            k = a.i(364294),
            l = a.i(274438),
            m = a.i(268953),
            n = a.i(144796),
            o = a.i(347419);

        function p(a) {
            return (0, b.g)("MuiDialog", a)
        }
        var q = (0, f.g)("MuiDialog", ["root", "scrollPaper", "scrollBody", "container", "paper", "paperScrollPaper", "paperScrollBody", "paperWidthFalse", "paperWidthXs", "paperWidthSm", "paperWidthMd", "paperWidthLg", "paperWidthXl", "paperFullWidth", "paperFullScreen"]);
        let r = ["aria-describedby", "aria-labelledby", "BackdropComponent", "BackdropProps", "children", "className", "disableEscapeKeyDown", "fullScreen", "fullWidth", "maxWidth", "onBackdropClick", "onClick", "onClose", "open", "PaperComponent", "PaperProps", "scroll", "TransitionComponent", "transitionDuration", "TransitionProps"],
            s = (0, e.s)(j.M, {
                name: "MuiDialog",
                slot: "Backdrop",
                overrides: (a, b) => b.backdrop
            })({
                zIndex: -1
            }),
            t = (0, e.s)(k.M, {
                name: "MuiDialog",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({
                "@media print": {
                    position: "absolute !important"
                }
            }),
            u = (0, e.s)("div", {
                name: "MuiDialog",
                slot: "Container",
                overridesResolver: (a, c) => {
                    let {
                        ownerState: d
                    } = a;
                    return [c.container, c["scroll".concat((0, b.a)(d.scroll))]]
                }
            })(a => {
                let {
                    ownerState: b
                } = a;
                return (0, c._)({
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
            v = (0, e.s)(l.M, {
                name: "MuiDialog",
                slot: "Paper",
                overridesResolver: (a, c) => {
                    let {
                        ownerState: d
                    } = a;
                    return [c.paper, c["scrollPaper".concat((0, b.a)(d.scroll))], c["paperWidth".concat((0, b.a)(String(d.maxWidth)))], d.fullWidth && c.paperFullWidth, d.fullScreen && c.paperFullScreen]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: d
                } = a;
                return (0, c._)({
                    margin: 32,
                    position: "relative",
                    overflowY: "auto",
                    "@media print": {
                        overflowY: "visible",
                        boxShadow: "none"
                    }
                }, "paper" === d.scroll && {
                    display: "flex",
                    flexDirection: "column",
                    maxHeight: "calc(100% - 64px)"
                }, "body" === d.scroll && {
                    display: "inline-block",
                    verticalAlign: "middle",
                    textAlign: "left"
                }, !d.maxWidth && {
                    maxWidth: "calc(100% - 64px)"
                }, "xs" === d.maxWidth && {
                    maxWidth: "px" === b.breakpoints.unit ? Math.max(b.breakpoints.values.xs, 444) : "max(".concat(b.breakpoints.values.xs).concat(b.breakpoints.unit, ", 444px)"),
                    ["&.".concat(q.paperScrollBody)]: {
                        [b.breakpoints.down(Math.max(b.breakpoints.values.xs, 444) + 64)]: {
                            maxWidth: "calc(100% - 64px)"
                        }
                    }
                }, d.maxWidth && "xs" !== d.maxWidth && {
                    maxWidth: "".concat(b.breakpoints.values[d.maxWidth]).concat(b.breakpoints.unit),
                    ["&.".concat(q.paperScrollBody)]: {
                        [b.breakpoints.down(b.breakpoints.values[d.maxWidth] + 64)]: {
                            maxWidth: "calc(100% - 64px)"
                        }
                    }
                }, d.fullWidth && {
                    width: "calc(100% - 64px)"
                }, d.fullScreen && {
                    margin: 0,
                    width: "100%",
                    maxWidth: "100%",
                    height: "100%",
                    maxHeight: "none",
                    borderRadius: 0,
                    ["&.".concat(q.paperScrollBody)]: {
                        margin: 0,
                        maxWidth: "100%"
                    }
                })
            }),
            w = d.forwardRef(function(a, f) {
                let j = (0, m.u)({
                        props: a,
                        name: "MuiDialog"
                    }),
                    k = (0, h.u)(),
                    q = {
                        enter: k.transitions.duration.enteringScreen,
                        exit: k.transitions.duration.leavingScreen
                    },
                    {
                        "aria-describedby": w,
                        "aria-labelledby": x,
                        BackdropComponent: y,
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
                        PaperComponent: K = l.M,
                        PaperProps: L = {},
                        scroll: M = "paper",
                        TransitionComponent: N = o.F,
                        transitionDuration: O = q,
                        TransitionProps: P
                    } = j,
                    Q = (0, b._)(j, r),
                    R = (0, c._)({}, j, {
                        disableEscapeKeyDown: C,
                        fullScreen: D,
                        fullWidth: E,
                        maxWidth: F,
                        scroll: M
                    }),
                    S = (a => {
                        let {
                            classes: c,
                            scroll: d,
                            maxWidth: f,
                            fullWidth: g,
                            fullScreen: h
                        } = a, i = {
                            root: ["root"],
                            container: ["container", "scroll".concat((0, b.a)(d))],
                            paper: ["paper", "paperScroll".concat((0, b.a)(d)), "paperWidth".concat((0, b.a)(String(f))), g && "paperFullWidth", h && "paperFullScreen"]
                        };
                        return (0, e.a)(i, p, c)
                    })(R),
                    T = d.useRef(),
                    U = (0, n.u)(x),
                    V = d.useMemo(() => ({
                        titleId: U
                    }), [U]);
                return (0, i.jsx)(t, (0, c._)({
                    className: (0, e.c)(S.root, B),
                    closeAfterTransition: !0,
                    components: {
                        Backdrop: s
                    },
                    componentsProps: {
                        backdrop: (0, c._)({
                            transitionDuration: O,
                            as: y
                        }, z)
                    },
                    disableEscapeKeyDown: C,
                    onClose: I,
                    open: J,
                    ref: f,
                    onClick: a => {
                        H && H(a), T.current && (T.current = null, G && G(a), I && I(a, "backdropClick"))
                    },
                    ownerState: R
                }, Q, {
                    children: (0, i.jsx)(N, (0, c._)({
                        appear: !0,
                        in: J,
                        timeout: O,
                        role: "presentation"
                    }, P, {
                        children: (0, i.jsx)(u, {
                            className: (0, e.c)(S.container),
                            onMouseDown: a => {
                                T.current = a.target === a.currentTarget
                            },
                            ownerState: R,
                            children: (0, i.jsx)(v, (0, c._)({
                                as: K,
                                elevation: 24,
                                role: "dialog",
                                "aria-describedby": w,
                                "aria-labelledby": U
                            }, L, {
                                className: (0, e.c)(S.paper, L.className),
                                ownerState: R,
                                children: (0, i.jsx)(g.Provider, {
                                    value: V,
                                    children: A
                                })
                            }))
                        })
                    }))
                }))
            });
        a.s(["M", 0, w, "d", 0, q], 693985)
    }, 272164, 197240, a => {
        var b = a.i(433659),
            c = a.i(179183),
            d = a.i(643766),
            e = a.i(365434),
            f = a.i(677484),
            g = (0, f.g)("MuiDialogTitle", ["root"]);
        a.s(["d", 0, g, "g", 0, function(a) {
            return (0, b.g)("MuiDialogTitle", a)
        }], 197240);
        var h = a.i(785517),
            i = a.i(268953);

        function j(a) {
            return (0, b.g)("MuiDialogContent", a)
        }
        var k = (0, f.g)("MuiDialogContent", ["root", "dividers"]);
        let l = ["className", "dividers"],
            m = (0, e.s)("div", {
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
                    ownerState: d
                } = a;
                return (0, c._)({
                    flex: "1 1 auto",
                    WebkitOverflowScrolling: "touch",
                    overflowY: "auto",
                    padding: "20px 24px"
                }, d.dividers ? {
                    padding: "16px 24px",
                    borderTop: "1px solid ".concat((b.vars || b).palette.divider),
                    borderBottom: "1px solid ".concat((b.vars || b).palette.divider)
                } : {
                    [".".concat(g.root, " + &")]: {
                        paddingTop: 0
                    }
                })
            }),
            n = d.forwardRef(function(a, d) {
                let f = (0, i.u)({
                        props: a,
                        name: "MuiDialogContent"
                    }),
                    {
                        className: g,
                        dividers: k = !1
                    } = f,
                    n = (0, b._)(f, l),
                    o = (0, c._)({}, f, {
                        dividers: k
                    }),
                    p = (a => {
                        let {
                            classes: b,
                            dividers: c
                        } = a;
                        return (0, e.a)({
                            root: ["root", c && "dividers"]
                        }, j, b)
                    })(o);
                return (0, h.jsx)(m, (0, c._)({
                    className: (0, e.c)(p.root, g),
                    ownerState: o,
                    ref: d
                }, n))
            });
        a.s(["D", 0, n, "d", 0, k], 272164)
    }, 148792, 246481, 973649, 8994, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(693985);
        a.i(785517), a.i(860663);
        var g = (0, d.f)({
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
            h = (0, c.forwardRef)(function(a, d) {
                var h = a.classes,
                    i = a.children;
                a.fullScreen;
                var j = a.className,
                    k = a.maxWidth,
                    l = (0, b.a)(a, ["classes", "children", "fullScreen", "className", "maxWidth"]),
                    m = g(void 0, {
                        props: {
                            classes: (0, e.f)(h, j)
                        }
                    });
                return c.default.createElement(f.M, (0, b._)({}, l, {
                    fullScreen: !1,
                    classes: m.classes,
                    maxWidth: "XSmall" === k ? "Small" : k,
                    ref: d
                }), i)
            });
        a.s(["f", 0, h], 246481), a.s(["f", 0, h], 148792);
        var i = a.i(272164),
            j = (0, d.f)({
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
            k = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.children,
                    h = a.className,
                    k = (0, b.a)(a, ["classes", "children", "className"]),
                    l = j(void 0, {
                        props: {
                            classes: (0, e.f)(f, h)
                        }
                    });
                return c.default.createElement(i.D, (0, b._)({}, k, {
                    classes: l.classes,
                    ref: d
                }), g)
            });
        a.s(["f", 0, k], 973649), a.s(["f", 0, k], 8994)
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
                            if (!(a instanceof CustomEvent)) return;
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
                            b.storageArea === a() && c === e && l(JSON.parse(null != d ? d : "null"))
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

//# debugId=fd7c5cf4-5fd3-232a-877d-20aaeedaea26
//# sourceMappingURL=0498tktnzf0g-.js.map