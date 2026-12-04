;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "40c23a25-47ba-6375-1e41-edc6e4c0290a")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 80338, e => {
    "use strict";
    var t = e.i(415858),
        n = function(e, t) {
            return (n = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
            })(e, t)
        };

    function i(e, t, n, i) {
        return new(n || (n = Promise))(function(r, s) {
            function o(e) {
                try {
                    u(i.next(e))
                } catch (e) {
                    s(e)
                }
            }

            function a(e) {
                try {
                    u(i.throw(e))
                } catch (e) {
                    s(e)
                }
            }

            function u(e) {
                var t;
                e.done ? r(e.value) : ((t = e.value) instanceof n ? t : new n(function(e) {
                    e(t)
                })).then(o, a)
            }
            u((i = i.apply(e, t || [])).next())
        })
    }

    function r(e, t) {
        var n, i, r, s = {
                label: 0,
                sent: function() {
                    if (1 & r[0]) throw r[1];
                    return r[1]
                },
                trys: [],
                ops: []
            },
            o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return o.next = a(0), o.throw = a(1), o.return = a(2), "function" == typeof Symbol && (o[Symbol.iterator] = function() {
            return this
        }), o;

        function a(a) {
            return function(u) {
                var c = [a, u];
                if (n) throw TypeError("Generator is already executing.");
                for (; o && (o = 0, c[0] && (s = 0)), s;) try {
                    if (n = 1, i && (r = 2 & c[0] ? i.return : c[0] ? i.throw || ((r = i.return) && r.call(i), 0) : i.next) && !(r = r.call(i, c[1])).done) return r;
                    switch (i = 0, r && (c = [2 & c[0], r.value]), c[0]) {
                        case 0:
                        case 1:
                            r = c;
                            break;
                        case 4:
                            return s.label++, {
                                value: c[1],
                                done: !1
                            };
                        case 5:
                            s.label++, i = c[1], c = [0];
                            continue;
                        case 7:
                            c = s.ops.pop(), s.trys.pop();
                            continue;
                        default:
                            if (!(r = (r = s.trys).length > 0 && r[r.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                s = 0;
                                continue
                            }
                            if (3 === c[0] && (!r || c[1] > r[0] && c[1] < r[3])) {
                                s.label = c[1];
                                break
                            }
                            if (6 === c[0] && s.label < r[1]) {
                                s.label = r[1], r = c;
                                break
                            }
                            if (r && s.label < r[2]) {
                                s.label = r[2], s.ops.push(c);
                                break
                            }
                            r[2] && s.ops.pop(), s.trys.pop();
                            continue
                    }
                    c = t.call(e, s)
                } catch (e) {
                    c = [6, e], i = 0
                } finally {
                    n = r = 0
                }
                if (5 & c[0]) throw c[1];
                return {
                    value: c[0] ? c[1] : void 0,
                    done: !0
                }
            }
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function s(e) {
        var n;
        return null == (n = e) ? n : {
            notificationChannel: (0, t.u)(n, "notificationChannel") ? n.notificationChannel : void 0,
            status: (0, t.u)(n, "status") ? n.status : void 0
        }
    }

    function o(e) {
        if (void 0 !== e) return null === e ? null : {
            notificationChannel: e.notificationChannel,
            status: e.status
        }
    }

    function a(e) {
        var n;
        return null == (n = e) ? n : {
            notificationType: (0, t.u)(n, "notificationType") ? n.notificationType : void 0,
            status: (0, t.u)(n, "status") ? n.status : void 0,
            localizedNotificationTypeName: (0, t.u)(n, "localizedNotificationTypeName") ? n.localizedNotificationTypeName : void 0,
            localizedNotificationTypeDescription: (0, t.u)(n, "localizedNotificationTypeDescription") ? n.localizedNotificationTypeDescription : void 0,
            notificationChannelPreferences: (0, t.u)(n, "notificationChannelPreferences") ? n.notificationChannelPreferences.map(s) : void 0
        }
    }

    function u(e) {
        if (void 0 !== e) return null === e ? null : {
            notificationType: e.notificationType,
            status: e.status,
            localizedNotificationTypeName: e.localizedNotificationTypeName,
            localizedNotificationTypeDescription: e.localizedNotificationTypeDescription,
            notificationChannelPreferences: void 0 === e.notificationChannelPreferences ? void 0 : e.notificationChannelPreferences.map(o)
        }
    }

    function c(e) {
        var n;
        return null == (n = e) ? n : {
            notificationCategoryName: (0, t.u)(n, "notificationCategoryName") ? n.notificationCategoryName : void 0,
            localizedNotificationCategoryName: (0, t.u)(n, "localizedNotificationCategoryName") ? n.localizedNotificationCategoryName : void 0,
            notifications: (0, t.u)(n, "notifications") ? n.notifications.map(a) : void 0
        }
    }

    function l(e) {
        var n;
        return null == (n = e) ? n : {
            settingType: (0, t.u)(n, "settingType") ? n.settingType : void 0,
            settingValue: (0, t.u)(n, "settingValue") ? n.settingValue : void 0
        }
    }

    function d(e, n) {
        var i, r;
        return null == e ? e : {
            emailSettings: (0, t.u)(e, "emailSettings") ? null == (i = e.emailSettings) ? i : {
                disableAllEmails: (0, t.u)(i, "disableAllEmails") ? i.disableAllEmails : void 0,
                notifyJobApplication: (0, t.u)(i, "notifyJobApplication") ? i.notifyJobApplication : void 0,
                notifyApplicantRescinded: (0, t.u)(i, "notifyApplicantRescinded") ? i.notifyApplicantRescinded : void 0,
                notifyNewMessage: (0, t.u)(i, "notifyNewMessage") ? i.notifyNewMessage : void 0,
                notifyApplicationStatus: (0, t.u)(i, "notifyApplicationStatus") ? i.notifyApplicationStatus : void 0,
                notifyInviteToJob: (0, t.u)(i, "notifyInviteToJob") ? i.notifyInviteToJob : void 0
            } : void 0,
            privacySettings: (0, t.u)(e, "privacySettings") ? null == (r = e.privacySettings) ? r : {
                talentHubRestrictions: (0, t.u)(r, "talentHubRestrictions") ? r.talentHubRestrictions : void 0
            } : void 0
        }
    }
    var p = function(e) {
        function s() {
            return null !== e && e.apply(this, arguments) || this
        }
        return function(e, t) {
            if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

            function i() {
                this.constructor = e
            }
            n(e, t), e.prototype = null === t ? Object.create(t) : (i.prototype = t.prototype, new i)
        }(s, e), s.prototype.v1NotificationsSettingsPatchRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/notifications/settings",
                                schemaPath: "/v1/notifications/settings",
                                method: "PATCH",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        notificationsSettings: void 0 === e.notificationsSettings ? void 0 : e.notificationsSettings.map(u)
                                    }
                                }(e.v1NotificationsSettingsPatchRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o)]
                    }
                })
            })
        }, s.prototype.v1NotificationsSettingsPatch = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1NotificationsSettingsPatchRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1NotificationsSettingsPostRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/notifications/settings",
                                schemaPath: "/v1/notifications/settings",
                                method: "POST",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        notificationChannels: e.notificationChannels
                                    }
                                }(e.v1NotificationsSettingsPostRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    categories: (0, t.u)(e, "categories") ? e.categories.map(c) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v1NotificationsSettingsPost = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1NotificationsSettingsPostRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1NotificationsUnsubscribePostRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/notifications/unsubscribe",
                                schemaPath: "/v1/notifications/unsubscribe",
                                method: "POST",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        hash: e.hash,
                                        choice: e.choice,
                                        notificationType: e.notificationType
                                    }
                                }(e.v1NotificationsUnsubscribePostRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o)]
                    }
                })
            })
        }, s.prototype.v1NotificationsUnsubscribePost = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1NotificationsUnsubscribePostRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1NotificationsValidatePostRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/notifications/validate",
                                schemaPath: "/v1/notifications/validate",
                                method: "POST",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        hash: e.hash,
                                        notificationType: e.notificationType
                                    }
                                }(e.v1NotificationsValidatePostRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o)]
                    }
                })
            })
        }, s.prototype.v1NotificationsValidatePost = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1NotificationsValidatePostRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1SettingsPatchRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/settings",
                                schemaPath: "/v1/settings",
                                method: "PATCH",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        settingsType: e.settingsType,
                                        talentHubSettings: function(e) {
                                            if (void 0 !== e) return null === e ? null : {
                                                emailSettings: function(e) {
                                                    if (void 0 !== e) return null === e ? null : {
                                                        disableAllEmails: e.disableAllEmails,
                                                        notifyJobApplication: e.notifyJobApplication,
                                                        notifyApplicantRescinded: e.notifyApplicantRescinded,
                                                        notifyNewMessage: e.notifyNewMessage,
                                                        notifyApplicationStatus: e.notifyApplicationStatus,
                                                        notifyInviteToJob: e.notifyInviteToJob
                                                    }
                                                }(e.emailSettings),
                                                privacySettings: function(e) {
                                                    if (void 0 !== e) return null === e ? null : {
                                                        talentHubRestrictions: e.talentHubRestrictions
                                                    }
                                                }(e.privacySettings)
                                            }
                                        }(e.talentHubSettings)
                                    }
                                }(e.updateCreatorSettingsByUserIdAndSettingsTypeRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    userId: (0, t.u)(e, "userId") ? e.userId : void 0,
                                    settingsType: (0, t.u)(e, "settingsType") ? e.settingsType : void 0,
                                    talentHubSettings: (0, t.u)(e, "talentHubSettings") ? d(e.talentHubSettings) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v1SettingsPatch = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1SettingsPatchRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1SettingsPostRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/settings",
                                schemaPath: "/v1/settings",
                                method: "POST",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        settingsType: e.settingsType
                                    }
                                }(e.getOrCreateCreatorSettingsByUserIdAndSettingsTypeRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    userId: (0, t.u)(e, "userId") ? e.userId : void 0,
                                    settingsType: (0, t.u)(e, "settingsType") ? e.settingsType : void 0,
                                    isCreated: (0, t.u)(e, "isCreated") ? e.isCreated : void 0,
                                    talentHubSettings: (0, t.u)(e, "talentHubSettings") ? d(e.talentHubSettings) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v1SettingsPost = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1SettingsPostRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1SettingsUserIdUserIdSettingsTypeSettingsTypeDeleteRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1SettingsUserIdUserIdSettingsTypeSettingsTypeDelete.");
                            if (null === e.settingsType || void 0 === e.settingsType) throw new t.w("settingsType", "Required parameter requestParameters.settingsType was null or undefined when calling v1SettingsUserIdUserIdSettingsTypeSettingsTypeDelete.");
                            return i = {}, s = {}, [4, this.request({
                                path: "/v1/settings/user_id/{userId}/settings_type/{settingsType}".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))).replace("{".concat("settingsType", "}"), encodeURIComponent(String(e.settingsType))),
                                schemaPath: "/v1/settings/user_id/{userId}/settings_type/{settingsType}",
                                method: "DELETE",
                                headers: s,
                                query: i
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    isSuccess: (0, t.u)(e, "isSuccess") ? e.isSuccess : void 0,
                                    settingsType: (0, t.u)(e, "settingsType") ? e.settingsType : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v1SettingsUserIdUserIdSettingsTypeSettingsTypeDelete = function(e, t) {
            return i(this, void 0, void 0, function() {
                return r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1SettingsUserIdUserIdSettingsTypeSettingsTypeDeleteRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1UnsubscribeUnsubscribePostRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/unsubscribe/unsubscribe",
                                schemaPath: "/v1/unsubscribe/unsubscribe",
                                method: "POST",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        hash: e.hash,
                                        unsubscribeType: e.unsubscribeType
                                    }
                                }(e.v1UnsubscribeUnsubscribePostRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    isSuccess: (0, t.u)(e, "isSuccess") ? e.isSuccess : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v1UnsubscribeUnsubscribePost = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1UnsubscribeUnsubscribePostRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v1UnsubscribeValidatePostRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v1/unsubscribe/validate",
                                schemaPath: "/v1/unsubscribe/validate",
                                method: "POST",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        hash: e.hash,
                                        unsubscribeType: e.unsubscribeType
                                    }
                                }(e.v1UnsubscribeValidatePostRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    isValid: (0, t.u)(e, "isValid") ? e.isValid : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v1UnsubscribeValidatePost = function() {
            return i(this, arguments, void 0, function(e, t) {
                return void 0 === e && (e = {}), r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v1UnsubscribeValidatePostRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v2SettingsUserUserIdGetRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2SettingsUserUserIdGet.");
                            return i = {}, void 0 !== e.maxPageSize && (i.maxPageSize = e.maxPageSize), void 0 !== e.pageToken && (i.pageToken = e.pageToken), s = {}, [4, this.request({
                                path: "/v2/settings/user/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                schemaPath: "/v2/settings/user/{userId}",
                                method: "GET",
                                headers: s,
                                query: i
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    userId: (0, t.u)(e, "userId") ? e.userId : void 0,
                                    settings: (0, t.u)(e, "settings") ? e.settings.map(l) : void 0,
                                    nextPageToken: (0, t.u)(e, "nextPageToken") ? e.nextPageToken : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v2SettingsUserUserIdGet = function(e, t) {
            return i(this, void 0, void 0, function() {
                return r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v2SettingsUserUserIdGetRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v2SettingsUserUserIdSettingSettingTypeGetRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2SettingsUserUserIdSettingSettingTypeGet.");
                            if (null === e.settingType || void 0 === e.settingType) throw new t.w("settingType", "Required parameter requestParameters.settingType was null or undefined when calling v2SettingsUserUserIdSettingSettingTypeGet.");
                            return i = {}, s = {}, [4, this.request({
                                path: "/v2/settings/user/{userId}/setting/{settingType}".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))).replace("{".concat("settingType", "}"), encodeURIComponent(String(e.settingType))),
                                schemaPath: "/v2/settings/user/{userId}/setting/{settingType}",
                                method: "GET",
                                headers: s,
                                query: i
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    userId: (0, t.u)(e, "userId") ? e.userId : void 0,
                                    settingType: (0, t.u)(e, "settingType") ? e.settingType : void 0,
                                    settingValue: (0, t.u)(e, "settingValue") ? e.settingValue : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v2SettingsUserUserIdSettingSettingTypeGet = function(e, t) {
            return i(this, void 0, void 0, function() {
                return r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v2SettingsUserUserIdSettingSettingTypeGetRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s.prototype.v2SettingsUserUserIdSettingSettingTypePatchRaw = function(e, n) {
            return i(this, void 0, void 0, function() {
                var i, s, o;
                return r(this, function(r) {
                    switch (r.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2SettingsUserUserIdSettingSettingTypePatch.");
                            if (null === e.settingType || void 0 === e.settingType) throw new t.w("settingType", "Required parameter requestParameters.settingType was null or undefined when calling v2SettingsUserUserIdSettingSettingTypePatch.");
                            return i = {}, (s = {})["Content-Type"] = "application/json", [4, this.request({
                                path: "/v2/settings/user/{userId}/setting/{settingType}".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))).replace("{".concat("settingType", "}"), encodeURIComponent(String(e.settingType))),
                                schemaPath: "/v2/settings/user/{userId}/setting/{settingType}",
                                method: "PATCH",
                                headers: s,
                                query: i,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        userId: e.userId,
                                        settingType: e.settingType,
                                        settingValue: e.settingValue
                                    }
                                }(e.updateOrCreateGenericCreatorSettingsByUserIdAndSettingTypeRequest)
                            }, n)];
                        case 1:
                            return o = r.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    userId: (0, t.u)(e, "userId") ? e.userId : void 0,
                                    settingType: (0, t.u)(e, "settingType") ? e.settingType : void 0,
                                    settingValue: (0, t.u)(e, "settingValue") ? e.settingValue : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.v2SettingsUserUserIdSettingSettingTypePatch = function(e, t) {
            return i(this, void 0, void 0, function() {
                return r(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.v2SettingsUserUserIdSettingSettingTypePatchRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, s
    }(t._);
    e.s(["P", 0, p, "I", 0, {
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
    }, "S", 0, {
        Invalid: "NOTIFICATION_PREFERENCE_STATUS_INVALID",
        All: "NOTIFICATION_PREFERENCE_STATUS_ALL",
        Personalized: "NOTIFICATION_PREFERENCE_STATUS_PERSONALIZED",
        None: "NOTIFICATION_PREFERENCE_STATUS_NONE"
    }, "t", 0, {
        Invalid: "UNSUBSCRIBE_CHOICE_INVALID",
        One: "UNSUBSCRIBE_CHOICE_ONE",
        All: "UNSUBSCRIBE_CHOICE_ALL"
    }])
}, 628520, e => {
    "use strict";
    let t = e.i(643766).createContext({});
    e.s(["D", 0, t])
}, 246481, 693985, e => {
    "use strict";
    var t = e.i(225226),
        n = e.i(643766),
        i = e.i(231543),
        r = e.i(130933),
        s = e.i(433659),
        o = e.i(179183),
        a = e.i(365434),
        u = e.i(677484),
        c = e.i(628520),
        l = e.i(657698),
        d = e.i(785517),
        p = e.i(379044),
        f = e.i(364294),
        v = e.i(274438),
        h = e.i(268953),
        g = e.i(144796),
        y = e.i(347419);

    function T(e) {
        return (0, s.g)("MuiDialog", e)
    }
    var S = (0, u.g)("MuiDialog", ["root", "scrollPaper", "scrollBody", "container", "paper", "paperScrollPaper", "paperScrollBody", "paperWidthFalse", "paperWidthXs", "paperWidthSm", "paperWidthMd", "paperWidthLg", "paperWidthXl", "paperFullWidth", "paperFullScreen"]);
    let m = ["aria-describedby", "aria-labelledby", "BackdropComponent", "BackdropProps", "children", "className", "disableEscapeKeyDown", "fullScreen", "fullWidth", "maxWidth", "onBackdropClick", "onClick", "onClose", "open", "PaperComponent", "PaperProps", "scroll", "TransitionComponent", "transitionDuration", "TransitionProps"],
        b = (0, a.s)(p.M, {
            name: "MuiDialog",
            slot: "Backdrop",
            overrides: (e, t) => t.backdrop
        })({
            zIndex: -1
        }),
        I = (0, a.s)(f.M, {
            name: "MuiDialog",
            slot: "Root",
            overridesResolver: (e, t) => t.root
        })({
            "@media print": {
                position: "absolute !important"
            }
        }),
        w = (0, a.s)("div", {
            name: "MuiDialog",
            slot: "Container",
            overridesResolver: (e, t) => {
                let {
                    ownerState: n
                } = e;
                return [t.container, t["scroll".concat((0, s.a)(n.scroll))]]
            }
        })(e => {
            let {
                ownerState: t
            } = e;
            return (0, o._)({
                height: "100%",
                "@media print": {
                    height: "auto"
                },
                outline: 0
            }, "paper" === t.scroll && {
                display: "flex",
                justifyContent: "center",
                alignItems: "center"
            }, "body" === t.scroll && {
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
        E = (0, a.s)(v.M, {
            name: "MuiDialog",
            slot: "Paper",
            overridesResolver: (e, t) => {
                let {
                    ownerState: n
                } = e;
                return [t.paper, t["scrollPaper".concat((0, s.a)(n.scroll))], t["paperWidth".concat((0, s.a)(String(n.maxWidth)))], n.fullWidth && t.paperFullWidth, n.fullScreen && t.paperFullScreen]
            }
        })(e => {
            let {
                theme: t,
                ownerState: n
            } = e;
            return (0, o._)({
                margin: 32,
                position: "relative",
                overflowY: "auto",
                "@media print": {
                    overflowY: "visible",
                    boxShadow: "none"
                }
            }, "paper" === n.scroll && {
                display: "flex",
                flexDirection: "column",
                maxHeight: "calc(100% - 64px)"
            }, "body" === n.scroll && {
                display: "inline-block",
                verticalAlign: "middle",
                textAlign: "left"
            }, !n.maxWidth && {
                maxWidth: "calc(100% - 64px)"
            }, "xs" === n.maxWidth && {
                maxWidth: "px" === t.breakpoints.unit ? Math.max(t.breakpoints.values.xs, 444) : "max(".concat(t.breakpoints.values.xs).concat(t.breakpoints.unit, ", 444px)"),
                ["&.".concat(S.paperScrollBody)]: {
                    [t.breakpoints.down(Math.max(t.breakpoints.values.xs, 444) + 64)]: {
                        maxWidth: "calc(100% - 64px)"
                    }
                }
            }, n.maxWidth && "xs" !== n.maxWidth && {
                maxWidth: "".concat(t.breakpoints.values[n.maxWidth]).concat(t.breakpoints.unit),
                ["&.".concat(S.paperScrollBody)]: {
                    [t.breakpoints.down(t.breakpoints.values[n.maxWidth] + 64)]: {
                        maxWidth: "calc(100% - 64px)"
                    }
                }
            }, n.fullWidth && {
                width: "calc(100% - 64px)"
            }, n.fullScreen && {
                margin: 0,
                width: "100%",
                maxWidth: "100%",
                height: "100%",
                maxHeight: "none",
                borderRadius: 0,
                ["&.".concat(S.paperScrollBody)]: {
                    margin: 0,
                    maxWidth: "100%"
                }
            })
        }),
        R = n.forwardRef(function(e, t) {
            let i = (0, h.u)({
                    props: e,
                    name: "MuiDialog"
                }),
                r = (0, l.u)(),
                u = {
                    enter: r.transitions.duration.enteringScreen,
                    exit: r.transitions.duration.leavingScreen
                },
                {
                    "aria-describedby": p,
                    "aria-labelledby": f,
                    BackdropComponent: S,
                    BackdropProps: R,
                    children: _,
                    className: N,
                    disableEscapeKeyDown: P = !1,
                    fullScreen: C = !1,
                    fullWidth: U = !1,
                    maxWidth: A = "sm",
                    onBackdropClick: x,
                    onClick: O,
                    onClose: k,
                    open: D,
                    PaperComponent: H = v.M,
                    PaperProps: G = {},
                    scroll: q = "paper",
                    TransitionComponent: W = y.F,
                    transitionDuration: M = u,
                    TransitionProps: B
                } = i,
                V = (0, s._)(i, m),
                L = (0, o._)({}, i, {
                    disableEscapeKeyDown: P,
                    fullScreen: C,
                    fullWidth: U,
                    maxWidth: A,
                    scroll: q
                }),
                F = (e => {
                    let {
                        classes: t,
                        scroll: n,
                        maxWidth: i,
                        fullWidth: r,
                        fullScreen: o
                    } = e, u = {
                        root: ["root"],
                        container: ["container", "scroll".concat((0, s.a)(n))],
                        paper: ["paper", "paperScroll".concat((0, s.a)(n)), "paperWidth".concat((0, s.a)(String(i))), r && "paperFullWidth", o && "paperFullScreen"]
                    };
                    return (0, a.a)(u, T, t)
                })(L),
                j = n.useRef(),
                Y = (0, g.u)(f),
                z = n.useMemo(() => ({
                    titleId: Y
                }), [Y]);
            return (0, d.jsx)(I, (0, o._)({
                className: (0, a.c)(F.root, N),
                closeAfterTransition: !0,
                components: {
                    Backdrop: b
                },
                componentsProps: {
                    backdrop: (0, o._)({
                        transitionDuration: M,
                        as: S
                    }, R)
                },
                disableEscapeKeyDown: P,
                onClose: k,
                open: D,
                ref: t,
                onClick: e => {
                    O && O(e), j.current && (j.current = null, x && x(e), k && k(e, "backdropClick"))
                },
                ownerState: L
            }, V, {
                children: (0, d.jsx)(W, (0, o._)({
                    appear: !0,
                    in: D,
                    timeout: M,
                    role: "presentation"
                }, B, {
                    children: (0, d.jsx)(w, {
                        className: (0, a.c)(F.container),
                        onMouseDown: e => {
                            j.current = e.target === e.currentTarget
                        },
                        ownerState: L,
                        children: (0, d.jsx)(E, (0, o._)({
                            as: H,
                            elevation: 24,
                            role: "dialog",
                            "aria-describedby": p,
                            "aria-labelledby": Y
                        }, G, {
                            className: (0, a.c)(F.paper, G.className),
                            ownerState: L,
                            children: (0, d.jsx)(c.D.Provider, {
                                value: z,
                                children: _
                            })
                        }))
                    })
                }))
            }))
        });
    e.s(["M", 0, R, "d", 0, S], 693985), e.i(860663);
    var _ = (0, i.f)({
            name: "Dialog"
        })(function(e) {
            return {
                paper: (0, t._)({
                    boxShadow: e.elevation.overlay,
                    backgroundColor: e.palette.surface[300]
                }, e.border.radius.large),
                xsmallBreakpointWidthOverride: {}
            }
        }),
        N = (0, n.forwardRef)(function(e, i) {
            var s = e.classes,
                o = e.children;
            e.fullScreen;
            var a = e.className,
                u = e.maxWidth,
                c = (0, t.a)(e, ["classes", "children", "fullScreen", "className", "maxWidth"]),
                l = _(void 0, {
                    props: {
                        classes: (0, r.f)(s, a)
                    }
                });
            return n.default.createElement(R, (0, t._)({}, c, {
                fullScreen: !1,
                classes: l.classes,
                maxWidth: "XSmall" === u ? "Small" : u,
                ref: i
            }), o)
        });
    e.s(["f", 0, N], 246481)
}, 148792, e => {
    "use strict";
    var t = e.i(246481);
    e.s(["f", () => t.f])
}, 973649, 197240, 272164, e => {
    "use strict";
    var t = e.i(225226),
        n = e.i(643766),
        i = e.i(231543),
        r = e.i(130933),
        s = e.i(433659),
        o = e.i(179183),
        a = e.i(365434),
        u = e.i(677484),
        c = (0, u.g)("MuiDialogTitle", ["root"]);
    e.s(["d", 0, c, "g", 0, function(e) {
        return (0, s.g)("MuiDialogTitle", e)
    }], 197240);
    var l = e.i(785517),
        d = e.i(268953);

    function p(e) {
        return (0, s.g)("MuiDialogContent", e)
    }
    var f = (0, u.g)("MuiDialogContent", ["root", "dividers"]);
    let v = ["className", "dividers"],
        h = (0, a.s)("div", {
            name: "MuiDialogContent",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: n
                } = e;
                return [t.root, n.dividers && t.dividers]
            }
        })(e => {
            let {
                theme: t,
                ownerState: n
            } = e;
            return (0, o._)({
                flex: "1 1 auto",
                WebkitOverflowScrolling: "touch",
                overflowY: "auto",
                padding: "20px 24px"
            }, n.dividers ? {
                padding: "16px 24px",
                borderTop: "1px solid ".concat((t.vars || t).palette.divider),
                borderBottom: "1px solid ".concat((t.vars || t).palette.divider)
            } : {
                [".".concat(c.root, " + &")]: {
                    paddingTop: 0
                }
            })
        }),
        g = n.forwardRef(function(e, t) {
            let n = (0, d.u)({
                    props: e,
                    name: "MuiDialogContent"
                }),
                {
                    className: i,
                    dividers: r = !1
                } = n,
                u = (0, s._)(n, v),
                c = (0, o._)({}, n, {
                    dividers: r
                }),
                f = (e => {
                    let {
                        classes: t,
                        dividers: n
                    } = e;
                    return (0, a.a)({
                        root: ["root", n && "dividers"]
                    }, p, t)
                })(c);
            return (0, l.jsx)(h, (0, o._)({
                className: (0, a.c)(f.root, i),
                ownerState: c,
                ref: t
            }, u))
        });
    e.s(["D", 0, g, "d", 0, f], 272164);
    var y = (0, i.f)({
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
        T = (0, n.forwardRef)(function(e, i) {
            var s = e.classes,
                o = e.children,
                a = e.className,
                u = (0, t.a)(e, ["classes", "children", "className"]),
                c = y(void 0, {
                    props: {
                        classes: (0, r.f)(s, a)
                    }
                });
            return n.default.createElement(g, (0, t._)({}, u, {
                classes: c.classes,
                ref: i
            }), o)
        });
    e.s(["f", 0, T], 973649)
}, 8994, e => {
    "use strict";
    var t = e.i(973649);
    e.s(["f", () => t.f])
}, 898012, e => {
    "use strict";
    var t = e.i(179183),
        n = e.i(433659),
        i = e.i(219155),
        r = e.i(611785);
    let s = ["className", "elementType", "ownerState", "externalForwardedProps", "getSlotOwnerState", "internalForwardedProps"],
        o = ["component", "slots", "slotProps"],
        a = ["component"];
    e.s(["u", 0, function(e, u) {
        let {
            className: c,
            elementType: l,
            ownerState: d,
            externalForwardedProps: p,
            getSlotOwnerState: f,
            internalForwardedProps: v
        } = u, h = (0, n._)(u, s), {
            component: g,
            slots: y = {
                [e]: void 0
            },
            slotProps: T = {
                [e]: void 0
            }
        } = p, S = (0, n._)(p, o), m = y[e] || l, b = (0, i.r)(T[e], d), I = (0, i.m)((0, t._)({
            className: c
        }, h, {
            externalForwardedProps: "root" === e ? S : void 0,
            externalSlotProps: b
        })), {
            props: {
                component: w
            },
            internalRef: E
        } = I, R = (0, n._)(I.props, a), _ = (0, r.u)(E, null == b ? void 0 : b.ref, u.ref), N = f ? f(R) : {}, P = (0, t._)({}, d, N), C = "root" === e ? w || g : w, U = (0, i.a)(m, (0, t._)({}, "root" === e && !g && !y[e] && v, "root" !== e && !y[e] && v, R, C && {
            as: C
        }, {
            ref: _
        }), P);
        return Object.keys(N).forEach(e => {
            delete U[e]
        }), [m, U]
    }])
}, 533414, e => {
    "use strict";
    var t = e.i(643766);
    let n = t.useLayoutEffect,
        i = (e, i) => (r, s) => {
            var o;
            let a, u = (0, t.useRef)(s),
                c = (0, t.useCallback)(() => {
                    try {
                        let t = e().getItem(r);
                        return t ? JSON.parse(t) : u.current
                    } catch (e) {
                        return console.warn("Error reading backingStorage (eventName: ".concat(i, ") key “").concat(r, "”:"), e), u.current
                    }
                }, [r]),
                [l, d] = (0, t.useState)(() => c());
            (0, t.useEffect)(() => {
                d(c)
            }, [c]);
            let p = (o = t => {
                try {
                    let n = t instanceof Function ? t(l) : t,
                        s = JSON.stringify(n),
                        o = e().getItem(r);
                    s !== o && (e().setItem(r, s), d(n), window.dispatchEvent(new CustomEvent(i, {
                        detail: {
                            key: r,
                            newValue: n
                        }
                    })))
                } catch (e) {
                    console.warn("Error setting backingStorage (eventName: ".concat(i, ") key “").concat(r, "”:"), e)
                }
            }, a = (0, t.useRef)(() => {
                throw Error("Cannot call an event callback while rendering")
            }), n(() => {
                a.current = o
            }, [o]), (0, t.useCallback)(function() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return a.current(...t)
            }, [a]));
            return (0, t.useEffect)(() => {
                let t = e => {
                        let {
                            key: t,
                            newValue: n
                        } = e.detail;
                        t === r && d(n)
                    },
                    n = t => {
                        let {
                            key: n,
                            newValue: i
                        } = t;
                        t.storageArea === e() && n === r && d(JSON.parse(i))
                    };
                return window.addEventListener("storage", n), window.addEventListener(i, t), () => {
                    window.removeEventListener("storage", n), window.removeEventListener(i, t)
                }
            }, [r]), [l, p]
        };
    e.s(["k", 0, (e, n) => {
        let [i, r] = (0, t.useState)(e);
        return (0, t.useEffect)(() => {
            let t = setTimeout(() => {
                r(e)
            }, n);
            return () => {
                clearTimeout(t)
            }
        }, [e, n]), i
    }, "y", 0, (e, n) => {
        let i = (0, t.useRef)(e);
        (0, t.useEffect)(() => {
            i.current = e
        }, [e]), (0, t.useEffect)(() => {
            if (null === n) return;
            let e = setInterval(() => i.current(), n);
            return () => {
                clearInterval(e)
            }
        }, [n])
    }, "j", 0, (e, t) => i(() => window.localStorage, "local-storage")(e, t), "z", 0, e => {
        let n = (0, t.useRef)(void 0);
        return (0, t.useEffect)(() => {
            n.current = e
        }, [e]), n.current
    }, "_", 0, (e, t) => i(() => window.sessionStorage, "session-storage")(e, t), "T", 0, e => {
        let n = (0, t.useRef)(e);
        return (0, t.useInsertionEffect)(() => {
            n.current = e
        }), (0, t.useCallback)(function() {
            for (var e = arguments.length, t = Array(e), i = 0; i < e; i++) t[i] = arguments[i];
            return n.current(...t)
        }, [])
    }])
}]);

//# debugId=40c23a25-47ba-6375-1e41-edc6e4c0290a
//# sourceMappingURL=2z6zcd1ou3__b.js.map