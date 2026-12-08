;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "bac42162-256d-4934-4708-757013525716")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 884399, a => {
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
        var g = b._;

        function h() {
            return null !== g && g.apply(this, arguments) || this
        }

        function i(a) {
            var c;
            return null == (c = a) ? c : {
                updateFriendsAboutMyActivity: (0, b.u)(c, "updateFriendsAboutMyActivity") ? c.updateFriendsAboutMyActivity : void 0,
                whoCanJoinMeInExperiences: (0, b.u)(c, "whoCanJoinMeInExperiences") ? c.whoCanJoinMeInExperiences : void 0,
                whoCanTradeWithMe: (0, b.u)(c, "whoCanTradeWithMe") ? c.whoCanTradeWithMe : void 0,
                whoCanSeeMyInventory: (0, b.u)(c, "whoCanSeeMyInventory") ? c.whoCanSeeMyInventory : void 0,
                whoCanChatWithMeInExperiences: (0, b.u)(c, "whoCanChatWithMeInExperiences") ? c.whoCanChatWithMeInExperiences : void 0,
                whoCanWhisperChatWithMeInExperiences: (0, b.u)(c, "whoCanWhisperChatWithMeInExperiences") ? c.whoCanWhisperChatWithMeInExperiences : void 0,
                whoCanChatWithMeInApp: (0, b.u)(c, "whoCanChatWithMeInApp") ? c.whoCanChatWithMeInApp : void 0,
                whoCanGroupChatWithMeInApp: (0, b.u)(c, "whoCanGroupChatWithMeInApp") ? c.whoCanGroupChatWithMeInApp : void 0,
                doNotDisturb: (0, b.u)(c, "doNotDisturb") ? c.doNotDisturb : void 0,
                whoCanPartyWithMe: (0, b.u)(c, "whoCanPartyWithMe") ? c.whoCanPartyWithMe : void 0,
                whoCanUsePartyChatWithMe: (0, b.u)(c, "whoCanUsePartyChatWithMe") ? c.whoCanUsePartyChatWithMe : void 0,
                whoCanUsePartyVoiceWithMe: (0, b.u)(c, "whoCanUsePartyVoiceWithMe") ? c.whoCanUsePartyVoiceWithMe : void 0,
                allowAIRephrase: (0, b.u)(c, "allowAIRephrase") ? c.allowAIRephrase : void 0,
                allowThirdPartySummary: (0, b.u)(c, "allowThirdPartySummary") ? c.allowThirdPartySummary : void 0
            }
        }

        function j(a) {
            if (void 0 !== a) return null === a ? null : {
                startTimeMinutes: a.startTimeMinutes,
                endTimeMinutes: a.endTimeMinutes
            }
        }

        function k(a) {
            if (void 0 !== a) return null === a ? null : {
                channelName: a.channelName,
                setting: a.setting
            }
        }

        function l(a) {
            if (void 0 !== a) return null === a ? null : {
                channelSettings: void 0 === a.channelSettings ? void 0 : null === a.channelSettings ? null : a.channelSettings.map(k)
            }
        }
        d(h, g), h.prototype.accountInsightsGetParentEmailsRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/account-insights/parent-emails",
                                schemaPath: "/v1/account-insights/parent-emails",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, h.prototype.accountInsightsGetParentEmails = function() {
            return e(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.accountInsightsGetParentEmailsRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        }, h.prototype.accountInsightsGetUserAgeGroupRaw = function(a, c) {
            return e(this, void 0, void 0, function() {
                var d, e, g;
                return f(this, function(f) {
                    switch (f.label) {
                        case 0:
                            return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                path: "/v1/account-insights/age-group",
                                schemaPath: "/v1/account-insights/age-group",
                                method: "GET",
                                headers: e,
                                query: d
                            }, c)];
                        case 1:
                            return g = f.sent(), [2, new b.V(g)]
                    }
                })
            })
        }, h.prototype.accountInsightsGetUserAgeGroup = function() {
            return e(this, arguments, void 0, function(a, b) {
                return void 0 === a && (a = {}), f(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.accountInsightsGetUserAgeGroupRaw(a, b)];
                        case 1:
                            return c.sent(), [2]
                    }
                })
            })
        };
        var m = function(a) {
            function c() {
                return null !== a && a.apply(this, arguments) || this
            }
            return d(c, a), c.prototype.userSettingsApiGetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.requestedUserSettings && (d.requestedUserSettings = a.requestedUserSettings), e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings",
                                    schemaPath: "/v1/user-settings",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGet = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetMetadataRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings/metadata",
                                    schemaPath: "/v1/user-settings/metadata",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetMetadata = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiGetMetadataRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetPlatformSettingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.requestedUserPlatformSettings && (d.requestedUserPlatformSettings = a.requestedUserPlatformSettings), e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings/platform",
                                    schemaPath: "/v1/user-settings/platform",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetPlatformSettings = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiGetPlatformSettingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetSettingsAndOptionsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.requestedUserSettings && (d.requestedUserSettings = a.requestedUserSettings), e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings/settings-and-options",
                                    schemaPath: "/v1/user-settings/settings-and-options",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetSettingsAndOptions = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiGetSettingsAndOptionsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetSettingsAndOptionsSubsetRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, void 0 !== a.requestedUserSettings && (d.requestedUserSettings = a.requestedUserSettings), e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v2/user-settings/settings-and-options-subset",
                                    schemaPath: "/v2/user-settings/settings-and-options-subset",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiGetSettingsAndOptionsSubset = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiGetSettingsAndOptionsSubsetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiSetGlobalPrivacyControlRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings/gpc",
                                    schemaPath: "/v1/user-settings/gpc",
                                    method: "POST",
                                    headers: e,
                                    query: d
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiSetGlobalPrivacyControl = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiSetGlobalPrivacyControlRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiUpdateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings",
                                    schemaPath: "/v1/user-settings",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            phoneNumberDiscoverability: a.phoneNumberDiscoverability,
                                            contentAgeRestriction: a.contentAgeRestriction,
                                            privateServerJoinRestriction: a.privateServerJoinRestriction,
                                            themeType: a.themeType,
                                            canUploadContacts: a.canUploadContacts,
                                            whoCanChatWithMe: a.whoCanChatWithMe,
                                            whoCanChatWithMeInExperiences: a.whoCanChatWithMeInExperiences,
                                            whoCanWhisperChatWithMeInExperiences: a.whoCanWhisperChatWithMeInExperiences,
                                            whoCanChatWithMeInApp: a.whoCanChatWithMeInApp,
                                            whoCanGroupChatWithMeInApp: a.whoCanGroupChatWithMeInApp,
                                            whoCanJoinMeInExperiences: a.whoCanJoinMeInExperiences,
                                            voiceChatOptIn: a.voiceChatOptIn,
                                            IsOptedInThroughUpsell: a.isOptedInThroughUpsell,
                                            whoCanSeeMyInventory: a.whoCanSeeMyInventory,
                                            whoCanSeeMySocialNetworks: a.whoCanSeeMySocialNetworks,
                                            whoCanTradeWithMe: a.whoCanTradeWithMe,
                                            tradeQualityFilter: a.tradeQualityFilter,
                                            xboxCrossPlayStatusIsEnabled: a.xboxCrossPlayStatusIsEnabled,
                                            privateServerInvitePrivacy: a.privateServerInvitePrivacy,
                                            privateServerPrivacy: a.privateServerPrivacy,
                                            boundAuthTokenValidation: a.boundAuthTokenValidation,
                                            updateFriendsAboutMyActivity: a.updateFriendsAboutMyActivity,
                                            friendSuggestions: a.friendSuggestions,
                                            allowSellShareData: a.allowSellShareData,
                                            allowPersonalizedAdvertising: a.allowPersonalizedAdvertising,
                                            allowVoiceDataUsage: a.allowVoiceDataUsage,
                                            dailyScreenTimeLimit: a.dailyScreenTimeLimit,
                                            enablePurchases: a.enablePurchases,
                                            whoCanOneOnOnePartyWithMe: a.whoCanOneOnOnePartyWithMe,
                                            whoCanGroupPartyWithMe: a.whoCanGroupPartyWithMe,
                                            whoCanSeeMyOnlineStatus: a.whoCanSeeMyOnlineStatus,
                                            doNotDisturb: a.doNotDisturb,
                                            doNotDisturbTimeWindow: j(a.doNotDisturbTimeWindow),
                                            allowEnableEmailNotifications: a.allowEnableEmailNotifications,
                                            allowAnnouncementsEmailNotifications: a.allowAnnouncementsEmailNotifications,
                                            allowMarketingEmailNotifications: a.allowMarketingEmailNotifications,
                                            allowEnableExperienceNotifications: a.allowEnableExperienceNotifications,
                                            eppEnrollmentStatus: a.eppEnrollmentStatus,
                                            allowSensitiveIssues: a.allowSensitiveIssues,
                                            allowFacialAgeEstimation: a.allowFacialAgeEstimation,
                                            allowCrossAgeGroupStudioCollaboration: a.allowCrossAgeGroupStudioCollaboration,
                                            whoCanPartyWithMe: a.whoCanPartyWithMe,
                                            whoCanUsePartyChatWithMe: a.whoCanUsePartyChatWithMe,
                                            whoCanUsePartyVoiceWithMe: a.whoCanUsePartyVoiceWithMe,
                                            allowAIRephrase: a.allowAIRephrase,
                                            allowThirdPartySummary: a.allowThirdPartySummary,
                                            accountTheme: a.accountTheme
                                        }
                                    }(a.userSettingsApiUpdateRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiUpdate = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiUpdateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.userSettingsApiUpdatePlatformSettingsRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/user-settings/platform",
                                    schemaPath: "/v1/user-settings/platform",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            palisadesCrossPlayStatusIsEnabled: a.palisadesCrossPlayStatusIsEnabled
                                        }
                                    }(a.userSettingsApiUpdatePlatformSettingsRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), this.isJsonMime(g.headers.get("content-type")) ? [2, new b.H(g)] : [2, new b.U(g)]
                        }
                    })
                })
            }, c.prototype.userSettingsApiUpdatePlatformSettings = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userSettingsApiUpdatePlatformSettingsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c.prototype.v2UserSettingsApiUpdateRaw = function(a, c) {
                return e(this, void 0, void 0, function() {
                    var d, e, g;
                    return f(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v2/user-settings",
                                    schemaPath: "/v2/user-settings",
                                    method: "POST",
                                    headers: e,
                                    query: d,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            aggregatedDesktopNotifications: a.aggregatedDesktopNotifications,
                                            allowEnablePushNotifications: a.allowEnablePushNotifications,
                                            allowExperienceEventsNotifications: l(a.allowExperienceEventsNotifications),
                                            allowRobloxCommunityEventsNotifications: l(a.allowRobloxCommunityEventsNotifications),
                                            allowPartyInvitationsNotifications: l(a.allowPartyInvitationsNotifications),
                                            allowChatMessagesNotifications: l(a.allowChatMessagesNotifications),
                                            allowConnectionRequestReceivedNotifications: l(a.allowConnectionRequestReceivedNotifications),
                                            allowConnectionRequestAcceptedNotifications: l(a.allowConnectionRequestAcceptedNotifications),
                                            allowContactsOnRobloxNotifications: l(a.allowContactsOnRobloxNotifications),
                                            allowMarketingEmailNotifications: a.allowMarketingEmailNotifications,
                                            doNotDisturb: a.doNotDisturb,
                                            doNotDisturbTimeWindow: j(a.doNotDisturbTimeWindow),
                                            allowGroupAnnouncementsNotifications: l(a.allowGroupAnnouncementsNotifications),
                                            allowForumPostSubscriptionNotifications: l(a.allowForumPostSubscriptionNotifications),
                                            allowForumPostRepliesNotifications: l(a.allowForumPostRepliesNotifications),
                                            allowForumPostCommentsNotifications: l(a.allowForumPostCommentsNotifications),
                                            allowRecommendedExperienceNotifications: l(a.allowRecommendedExperienceNotifications),
                                            allowExperienceInvitationNotifications: l(a.allowExperienceInvitationNotifications),
                                            allowRecommendedItemsNotifications: l(a.allowRecommendedItemsNotifications),
                                            allowPromotionalOffersNotifications: l(a.allowPromotionalOffersNotifications),
                                            allowNewsAndAnnouncementsNotifications: l(a.allowNewsAndAnnouncementsNotifications),
                                            allowAIRephrase: a.allowAIRephrase,
                                            allowThirdPartySummary: a.allowThirdPartySummary,
                                            allowPresetChat: a.allowPresetChat,
                                            accountTheme: a.accountTheme
                                        }
                                    }(a.v2UserSettingsApiUpdateRequest)
                                }, c)];
                            case 1:
                                return g = f.sent(), [2, new b.H(g, function(a) {
                                    return null == a ? a : {
                                        cascadingSettingUpdates: (0, b.u)(a, "cascadingSettingUpdates") ? null === a.cascadingSettingUpdates ? null : a.cascadingSettingUpdates.map(i) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, c.prototype.v2UserSettingsApiUpdate = function() {
                return e(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), f(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UserSettingsApiUpdateRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, c
        }(b._);
        a.s(["f", 0, m])
    }, 730530, a => {
        let b = a => a;
        a.s(["O", 0, a => {
            let {
                translate: b
            } = a;
            return (a, c) => {
                let {
                    key: d
                } = a;
                return b(d, c)
            }
        }, "Q", 0, (a, b) => ({
            key: a,
            namespace: b
        }), "i", 0, a => b(a), "o", 0, a => ({
            key: a,
            namespace: void 0
        }), "q", 0, b, "t", 0, a => {
            let {
                translateHTML: b
            } = a;
            return (a, c, d) => {
                let {
                    key: e
                } = a;
                return b(e, c, d)
            }
        }])
    }, 185915, a => {
        a.s(["f", 0, function(a) {
            return a && "object" == typeof a && "response" in a ? a.response : a && "object" == typeof a && "json" in a ? a : null
        }])
    }, 759283, 253536, a => {
        var b = a.i(218701),
            c = a.i(307529),
            d = a.i(251622),
            e = a.i(260022);
        let f = "".concat((0, e.H)("global"), "/docs/reference/engine/classes/Player#GetJoinData"),
            g = (0, e.h)("developerArticleProductsInGamePurchasesUrl", "production", "global"),
            h = (0, e.h)("developerArticleBadgesSpecialGameAwardsUrl", "production", "global"),
            i = "".concat((0, e.H)("global"), "/docs/production/monetization/game-passes"),
            j = (0, e.h)("developerArticleCreateVipServerUrl", "production", "global"),
            k = "".concat((0, e.H)("global"), "/docs/production/publishing/publish-experiences-and-places#release-to-the-public"),
            l = "".concat((0, e.H)("global"), "/docs/projects/assets/privacy"),
            m = "".concat((0, e.H)("global"), "/docs/projects/assets/draft-status"),
            n = "".concat((0, e.H)("global"), "/docs/parts/models#distribute-models"),
            o = "".concat((0, e.H)("global"), "/docs/art/marketplace/publishing-to-marketplace#sale-location"),
            p = "".concat((0, e.H)("global"), "/docs/production/monetization/subscriptions#creating-subscriptions"),
            q = "".concat((0, e.H)("global"), "/docs/production/game-design/subscription-design#bundles"),
            r = "".concat((0, e.H)("global"), "/docs/production/monetization/subscriptions#earning-with-subscriptions"),
            s = (0, e.h)("robloxCommunityStandardsUrl", "production", "global"),
            t = "".concat((0, e.H)("global"), "/docs/art/marketplace/marketplace-policy#ugc-program-guidelines"),
            u = "".concat((0, e.H)("global"), "/docs/art/marketplace/marketplace-fees-and-commissions#publishing-advance"),
            v = "".concat((0, e.H)("global"), "/docs/production/publishing/account-verification");
        (0, e.H)("global"), (0, e.H)("global");
        let w = (0, e.h)("ugcSubscriptionTermsOfUseUrl", "production", "global"),
            x = (0, e.h)("robloxTermsOfUseUrl", "production", "global"),
            y = (0, e.h)("advertisingStandardsUrl", "production", "global"),
            z = "".concat((0, e.H)("global"), "/docs/production/publishing/account-verification"),
            A = "".concat((0, e.H)("global"), "/docs/production/monetization/avatar-creation-token");
        a.s(["F", 0, z, "G", 0, u, "I", 0, j, "K", 0, y, "L", 0, m, "M", 0, v, "P", 0, t, "T", 0, "https://about.roblox.com/newsroom/2025/09/roblox-moments-user-generated-discovery", "U", 0, l, "V", 0, x, "W", 0, r, "X", 0, A, "Y", 0, g, "Z", 0, n, "d", 0, p, "e", 0, f, "i", 0, o, "j", 0, h, "k", 0, k, "l", 0, q, "q", 0, i, "v", 0, s, "x", 0, w], 253536);
        let B = {
                [c.f.Place]: d.U.Game,
                [c.f.SharedExperiences]: d.U.Game,
                [c.f.MyExperiences]: d.U.Game,
                [c.f.ShareLink]: d.U.Game,
                [c.f.Moments]: d.U.Game,
                [c.f.TShirt]: d.U.CatalogAsset,
                [c.f.Shirt]: d.U.CatalogAsset,
                [c.f.Pants]: d.U.CatalogAsset,
                [c.f.Hat]: d.U.CatalogAsset,
                [c.f.HairAccessory]: d.U.CatalogAsset,
                [c.f.FaceAccessory]: d.U.CatalogAsset,
                [c.f.NeckAccessory]: d.U.CatalogAsset,
                [c.f.ShoulderAccessory]: d.U.CatalogAsset,
                [c.f.FrontAccessory]: d.U.CatalogAsset,
                [c.f.BackAccessory]: d.U.CatalogAsset,
                [c.f.WaistAccessory]: d.U.CatalogAsset,
                [c.f.TShirtAccessory]: d.U.CatalogAsset,
                [c.f.ShirtAccessory]: d.U.CatalogAsset,
                [c.f.PantsAccessory]: d.U.CatalogAsset,
                [c.f.JacketAccessory]: d.U.CatalogAsset,
                [c.f.SweaterAccessory]: d.U.CatalogAsset,
                [c.f.ShortsAccessory]: d.U.CatalogAsset,
                [c.f.DressSkirtAccessory]: d.U.CatalogAsset,
                [c.f.EmoteAnimation]: d.U.CatalogAsset,
                [c.f.EyebrowAccessory]: d.U.CatalogAsset,
                [c.f.EyelashAccessory]: d.U.CatalogAsset,
                [c.f.FaceMakeup]: d.U.CatalogAsset,
                [c.f.LipMakeup]: d.U.CatalogAsset,
                [c.f.EyeMakeup]: d.U.CatalogAsset,
                [c.f.AvatarBackground]: d.U.CatalogAsset,
                [c.f.AvatarLooks]: d.U.CatalogAsset,
                [c.f.Showcase]: d.U.CatalogAsset,
                [c.f.AllCatalogAsset]: d.U.CatalogAsset,
                [c.f.Decal]: d.U.LibraryAsset,
                [c.f.Image]: d.U.LibraryAsset,
                [c.f.Audio]: d.U.LibraryAsset,
                [c.f.Model]: d.U.LibraryAsset,
                [c.f.Mesh]: d.U.LibraryAsset,
                [c.f.MeshPart]: d.U.LibraryAsset,
                [c.f.Plugin]: d.U.LibraryAsset,
                [c.f.Animation]: d.U.LibraryAsset,
                [c.f.FontFamily]: d.U.LibraryAsset,
                [c.f.Video]: d.U.LibraryAsset,
                [c.f.Event]: d.U.Event,
                [c.f.PastEvent]: d.U.Event,
                [c.f.DraftEvent]: d.U.Event,
                [c.f.UpcomingEvent]: d.U.Event,
                [c.f.StorePreviewVideo]: d.U.LibraryAsset,
                [c.f.GamePreviewVideo]: d.U.LibraryAsset,
                [c.f.TextDocument]: d.U.LibraryAsset,
                [c.f.AssetPermissionRequests]: d.U.Game
            },
            C = {
                [d.U.Game]: "experiences",
                [d.U.CatalogAsset]: "catalog",
                [d.U.LibraryAsset]: "library",
                [d.U.Bundle]: "bundle",
                [d.U.Badge]: "badges",
                [d.U.GamePass]: "passes",
                [d.U.DeveloperProduct]: "developer-products",
                [d.U.TranslatorGame]: "experiences",
                [d.U.Places]: "places",
                [d.U.CreatedPlaces]: "places",
                [d.U.Event]: "events",
                [d.U.Notifications]: "notifications",
                [d.U.ExperienceSubscription]: "experience-subscriptions",
                [d.U.Advanced]: "advanced",
                [d.U.AvatarCreationToken]: "avatar-creation-tokens",
                [d.U.ReferralRewards]: "referral-reward-details",
                [d.U.Environment]: "environments",
                [d.U.Look]: "look",
                [d.U.Alert]: "alerts",
                [d.U.Journey]: "analytics/journeys",
                [d.U.DataCapture]: "data-captures"
            },
            D = {
                [d.U.Game]: b.V.gameIcon,
                [d.U.CatalogAsset]: b.V.assetThumbnail,
                [d.U.LibraryAsset]: b.V.assetThumbnail,
                [d.U.Bundle]: b.V.bundleThumbnail,
                [d.U.Badge]: b.V.badgeIcon,
                [d.U.GamePass]: b.V.gamePassIcon,
                [d.U.DeveloperProduct]: b.V.developerProductIcon,
                [d.U.TranslatorGame]: b.V.gameIcon,
                [d.U.Places]: b.V.placeIcon,
                [d.U.CreatedPlaces]: b.V.placeIcon,
                [d.U.Event]: b.V.universeThumbnail,
                [d.U.Notifications]: b.V.assetThumbnail,
                [d.U.ExperienceSubscription]: b.V.assetThumbnail,
                [d.U.Advanced]: b.V.assetThumbnail,
                [d.U.AvatarCreationToken]: b.V.bundleThumbnail,
                [d.U.ReferralRewards]: b.V.assetThumbnail,
                [d.U.Environment]: b.V.universeThumbnail,
                [d.U.Alert]: b.V.universeThumbnail,
                [d.U.Journey]: b.V.universeThumbnail,
                [d.U.DataCapture]: b.V.universeThumbnail,
                [d.U.Look]: b.V.assetThumbnail
            },
            E = {
                [d.U.Game]: b.X.AutoGenerated,
                [d.U.Bundle]: b.X.AutoGenerated,
                [d.U.CatalogAsset]: b.X.PlaceHolder,
                [d.U.LibraryAsset]: b.X.AutoGenerated,
                [d.U.Badge]: b.X.AutoGenerated,
                [d.U.GamePass]: b.X.AutoGenerated,
                [d.U.DeveloperProduct]: b.X.AutoGenerated,
                [d.U.TranslatorGame]: b.X.PlaceHolder,
                [d.U.Places]: b.X.AutoGenerated,
                [d.U.CreatedPlaces]: b.X.AutoGenerated,
                [d.U.Event]: b.X.PlaceHolder,
                [d.U.Notifications]: b.X.AutoGenerated,
                [d.U.ExperienceSubscription]: b.X.AutoGenerated,
                [d.U.Advanced]: b.X.AutoGenerated,
                [d.U.AvatarCreationToken]: b.X.AutoGenerated,
                [d.U.ReferralRewards]: b.X.AutoGenerated,
                [d.U.Environment]: b.X.AutoGenerated,
                [d.U.Look]: b.X.AutoGenerated,
                [d.U.Alert]: b.X.AutoGenerated,
                [d.U.Journey]: b.X.AutoGenerated,
                [d.U.DataCapture]: b.X.AutoGenerated
            },
            F = {
                [c.f.Place]: "Label.Games",
                [c.f.MyExperiences]: "Label.Games",
                [c.f.SharedExperiences]: "Label.Games",
                [c.f.TShirt]: "Label.TShirts",
                [c.f.Shirt]: "Label.Shirts",
                [c.f.Pants]: "Label.Pants",
                [c.f.Hat]: "Label.Hats",
                [c.f.HairAccessory]: "Label.HairAccessories",
                [c.f.FaceAccessory]: "Label.FaceAccessories",
                [c.f.NeckAccessory]: "Label.NeckAccessories",
                [c.f.ShoulderAccessory]: "Label.ShoulderAccessories",
                [c.f.FrontAccessory]: "Label.FrontAccessories",
                [c.f.BackAccessory]: "Label.BackAccessories",
                [c.f.WaistAccessory]: "Label.WaistAccessories",
                [c.f.TShirtAccessory]: "Label.TShirts",
                [c.f.ShirtAccessory]: "Label.Shirts",
                [c.f.PantsAccessory]: "Label.Pants",
                [c.f.JacketAccessory]: "Label.Jackets",
                [c.f.SweaterAccessory]: "Label.Sweaters",
                [c.f.ShortsAccessory]: "Label.ShortsAccessories",
                [c.f.DressSkirtAccessory]: "Label.Skirts",
                [c.f.EmoteAnimation]: "Label.Emote",
                [c.f.EyebrowAccessory]: "Label.EyebrowAccessories",
                [c.f.EyelashAccessory]: "Label.EyelashAccessories",
                [c.f.FaceMakeup]: "Label.FaceMakeupAccessories",
                [c.f.LipMakeup]: "Label.LipMakeupAccessories",
                [c.f.EyeMakeup]: "Label.EyeMakeupAccessories",
                [c.f.AvatarBackground]: "Label.Backgrounds",
                [c.f.AvatarLooks]: "Label.Avatars",
                [c.f.Showcase]: "Label.Showcases",
                [c.f.AllCatalogAsset]: "Label.AllAssetTypes",
                [c.f.Decal]: "Label.Decals",
                [c.f.Image]: "Label.Images",
                [c.f.Audio]: "Label.Audios",
                [c.f.Model]: "Label.Models",
                [c.f.Mesh]: "Label.Meshes",
                [c.f.MeshPart]: "Label.MeshParts",
                [c.f.Plugin]: "Label.Plugins",
                [c.f.FontFamily]: "Label.FontFamily",
                [c.f.Animation]: "Label.Animations",
                [c.f.Video]: "Label.Videos",
                [c.f.Event]: "Label.Events",
                [c.f.PastEvent]: "Label.PastEvents",
                [c.f.DraftEvent]: "Label.DraftEvents",
                [c.f.UpcomingEvent]: "Label.UpcomingEvents",
                [c.f.ShareLink]: "Label.ShareLinks",
                [c.f.Moments]: "Label.Moments",
                [c.f.StorePreviewVideo]: "Label.StorePreviewVideo",
                [c.f.GamePreviewVideo]: "Label.GamePreviewVideo",
                [c.f.TextDocument]: "Label.TextDocuments",
                [c.f.AssetPermissionRequests]: "Label.Requests"
            },
            G = {
                [c.f.Place]: "Label.Games",
                [c.f.MyExperiences]: "Label.Games",
                [c.f.SharedExperiences]: "Label.Games",
                [c.f.TShirt]: "Label.TShirt",
                [c.f.Shirt]: "Label.Shirt",
                [c.f.Pants]: "Label.Pants",
                [c.f.Hat]: "Label.Hat",
                [c.f.HairAccessory]: "Label.HairAccessory",
                [c.f.FaceAccessory]: "Label.FaceAccessory",
                [c.f.NeckAccessory]: "Label.NeckAccessory",
                [c.f.ShoulderAccessory]: "Label.ShoulderAccessory",
                [c.f.FrontAccessory]: "Label.FrontAccessory",
                [c.f.BackAccessory]: "Label.BackAccessory",
                [c.f.WaistAccessory]: "Label.WaistAccessory",
                [c.f.TShirtAccessory]: "Label.TShirt",
                [c.f.ShirtAccessory]: "Label.Shirt",
                [c.f.PantsAccessory]: "Label.Pants",
                [c.f.JacketAccessory]: "Label.Jacket",
                [c.f.SweaterAccessory]: "Label.Sweater",
                [c.f.ShortsAccessory]: "Label.ShortsAccessories",
                [c.f.DressSkirtAccessory]: "Label.Skirt",
                [c.f.EmoteAnimation]: "Label.Emote",
                [c.f.EyebrowAccessory]: "Label.EyebrowAccessory",
                [c.f.EyelashAccessory]: "Label.EyelashAccessory",
                [c.f.FaceMakeup]: "Label.FaceMakeup",
                [c.f.LipMakeup]: "Label.LipMakeup",
                [c.f.EyeMakeup]: "Label.EyeMAkeup",
                [c.f.AvatarBackground]: "Label.AvatarBackground",
                [c.f.AvatarLooks]: "Label.Avatars",
                [c.f.Showcase]: "Label.Showcase",
                [c.f.AllCatalogAsset]: "Label.AllAssetTypes",
                [c.f.Decal]: "Label.Decal",
                [c.f.Image]: "Label.Image",
                [c.f.Audio]: "Label.Audios",
                [c.f.Model]: "Label.Model",
                [c.f.Mesh]: "Label.Mesh",
                [c.f.MeshPart]: "Label.MeshPart",
                [c.f.Plugin]: "Label.Plugin",
                [c.f.Animation]: "Label.Animation",
                [c.f.FontFamily]: "Label.FontFamily",
                [c.f.Video]: "Label.Video",
                [c.f.Event]: "Label.Event",
                [c.f.PastEvent]: "Label.PastEvent",
                [c.f.DraftEvent]: "Label.DraftEvent",
                [c.f.UpcomingEvent]: "Label.UpcomingEvent",
                [c.f.ShareLink]: "Label.ShareLink",
                [c.f.Moments]: "Label.Moments",
                [c.f.StorePreviewVideo]: "Label.StorePreviewVideo",
                [c.f.GamePreviewVideo]: "Label.GamePreviewVideo",
                [c.f.TextDocument]: "Label.TextDocument",
                [c.f.AssetPermissionRequests]: "Label.Requests"
            },
            H = {
                [d.U.Game]: "Label.Games",
                [d.U.CatalogAsset]: "Label.AvatarItems",
                [d.U.Bundle]: "Label.AvatarItem",
                [d.U.LibraryAsset]: "Label.DevelopmentItems",
                [d.U.Badge]: "Label.Badges",
                [d.U.GamePass]: "Label.GamePasses",
                [d.U.DeveloperProduct]: "Label.DeveloperProducts",
                [d.U.TranslatorGame]: "Label.TranslatorGame",
                [d.U.Places]: "Label.Places",
                [d.U.CreatedPlaces]: "Label.Places",
                [d.U.Event]: "Label.Events",
                [d.U.Notifications]: "Label.Notifications",
                [d.U.ExperienceSubscription]: "Label.Subscriptions",
                [d.U.Advanced]: "Header.Title",
                [d.U.AvatarCreationToken]: "Label.AvatarCreationTokens",
                [d.U.ReferralRewards]: "Label.ReferralRewards",
                [d.U.Environment]: "Label.Environments",
                [d.U.Look]: "Label.Looks",
                [d.U.Alert]: "Heading.Alerts",
                [d.U.Journey]: "Heading.Journeys",
                [d.U.DataCapture]: "Heading.DataCaptures"
            },
            I = {
                [d.U.Game]: "Label.Game",
                [d.U.CatalogAsset]: "Label.AvatarItem",
                [d.U.Bundle]: "Label.AvatarItem",
                [d.U.LibraryAsset]: "Label.DevelopmentItem",
                [d.U.Badge]: "Label.Badge",
                [d.U.GamePass]: "Label.GamePass",
                [d.U.DeveloperProduct]: "Label.DeveloperProduct",
                [d.U.TranslatorGame]: "Label.TranslatorGame",
                [d.U.Places]: "Label.Place",
                [d.U.CreatedPlaces]: "Label.Places",
                [d.U.Event]: "Label.Event",
                [d.U.Notifications]: "Label.Notifications",
                [d.U.ExperienceSubscription]: "Label.Subscription",
                [d.U.Advanced]: "Header.Title",
                [d.U.AvatarCreationToken]: "Label.Token",
                [d.U.ReferralRewards]: "Label.ReferralRewards",
                [d.U.Environment]: "Label.Environment",
                [d.U.Look]: "Label.Looks",
                [d.U.Alert]: "Heading.Alert",
                [d.U.Journey]: "Heading.Journey",
                [d.U.DataCapture]: "Heading.DataCapture"
            },
            J = {
                [d.U.Game]: "Heading.Game",
                [d.U.CatalogAsset]: "Heading.AvatarItem",
                [d.U.Bundle]: "Heading.AvatarItem",
                [d.U.LibraryAsset]: "Heading.DevelopmentItem",
                [d.U.Badge]: "Heading.Badge",
                [d.U.GamePass]: "Heading.Pass",
                [d.U.DeveloperProduct]: "Heading.DeveloperProduct",
                [d.U.TranslatorGame]: "Heading.TranslatorGame",
                [d.U.Places]: "Heading.Place",
                [d.U.CreatedPlaces]: "Heading.Place",
                [d.U.Event]: "Heading.Event",
                [d.U.Notifications]: "Heading.Notifications.CreateContent",
                [d.U.ExperienceSubscription]: "Heading.Subscription",
                [d.U.Advanced]: "Header.Title",
                [d.U.AvatarCreationToken]: "Label.AvatarCreationToken",
                [d.U.ReferralRewards]: "Heading.ReferralRewards",
                [d.U.Environment]: "Heading.Environment",
                [d.U.Look]: "Heading.Looks",
                [d.U.Alert]: "Heading.Alert",
                [d.U.Journey]: "Heading.Journey",
                [d.U.DataCapture]: "Heading.DataCapture"
            },
            K = {
                [d.U.Game]: null,
                [d.U.CatalogAsset]: null,
                [d.U.Bundle]: null,
                [d.U.LibraryAsset]: null,
                [d.U.Badge]: "badges/create",
                [d.U.GamePass]: "passes/create",
                [d.U.DeveloperProduct]: "developer-products/create",
                [d.U.ReferralRewards]: "referral-reward-details/create",
                [d.U.TranslatorGame]: null,
                [d.U.Places]: null,
                [d.U.CreatedPlaces]: null,
                [d.U.Event]: "events/create",
                [d.U.Notifications]: null,
                [d.U.ExperienceSubscription]: "experience-subscriptions/create",
                [d.U.Advanced]: null,
                [d.U.AvatarCreationToken]: "avatar-creation-tokens/create",
                [d.U.Environment]: "environments/create",
                [d.U.Look]: "looks/create",
                [d.U.Alert]: "alerts/create",
                [d.U.Journey]: "analytics/journeys/create",
                [d.U.DataCapture]: "observability/data-captures/create"
            },
            L = {
                [d.U.Game]: null,
                [d.U.CatalogAsset]: null,
                [d.U.Bundle]: null,
                [d.U.LibraryAsset]: null,
                [d.U.Badge]: "badges/reorder",
                [d.U.ReferralRewards]: null,
                [d.U.GamePass]: null,
                [d.U.DeveloperProduct]: null,
                [d.U.TranslatorGame]: null,
                [d.U.Places]: null,
                [d.U.CreatedPlaces]: null,
                [d.U.Event]: null,
                [d.U.Notifications]: null,
                [d.U.ExperienceSubscription]: null,
                [d.U.Advanced]: null,
                [d.U.AvatarCreationToken]: null,
                [d.U.Environment]: null,
                [d.U.Look]: null,
                [d.U.Alert]: null,
                [d.U.Journey]: null,
                [d.U.DataCapture]: null
            },
            M = {
                [d.U.Badge]: h,
                [d.U.DeveloperProduct]: g,
                [d.U.GamePass]: i,
                [d.U.CatalogAsset]: o,
                [d.U.ExperienceSubscription]: p,
                [d.U.AvatarCreationToken]: A,
                [d.U.Look]: void 0
            };
        a.s(["A", 0, 3e3, "I", 0, E, "K", 0, B, "M", 0, F, "Y", 0, L, "Z", 0, "fulfilled", "b", 0, G, "e", 0, C, "h", 0, -1, "j", 0, D, "l", 0, "rejected", "m", 0, I, "n", 0, M, "r", 0, K, "w", 0, H, "x", 0, J], 759283)
    }, 921394, a => {
        var b = a.i(643766),
            c = a.i(533414),
            d = a.i(80338),
            e = a.i(415858),
            f = a.i(884399);
        let g = (a, b) => "".concat(b, "/").concat(a),
            h = "light",
            i = "dark";
        var j, k = ((j = {}).Dark = "Dark", j.Light = "Light", j.StudioDark = "StudioDark", j.StudioLight = "StudioLight", j.SyncWWW = "SyncWWW", j.SyncDevice = "SyncDevice", j);
        let l = d.I.Theme,
            m = "Dark",
            n = a => Object.values(k).includes(a),
            o = async function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                if (b <= 0) return null;
                try {
                    let {
                        settingValue: c = ""
                    } = await a.getGenericCreatorSetting(b, l);
                    if (n(c)) return c
                } catch (a) {}
                return null
            }, p = async function(a, b) {
                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0;
                if (c <= 0) return null;
                try {
                    let {
                        settingValue: d = ""
                    } = await a.updateGenericCreatorSetting(c, l, b);
                    if (n(d)) return d
                } catch (a) {}
                return null
            }, q = async (a, b) => {
                switch (b) {
                    case k.Dark:
                    case k.StudioDark:
                        return i;
                    case k.Light:
                    case k.StudioLight:
                        return h;
                    case k.SyncDevice:
                        var c;
                        return (null == (c = window) ? void 0 : c.matchMedia("(prefers-color-scheme: dark)")).matches ? i : h;
                    case k.SyncWWW:
                        return await (async a => {
                            let b = await a.getUserSetting("themeType");
                            return "Dark" === ("string" == typeof b ? JSON.parse(b) : b).themeType ? i : h
                        })(a);
                    default:
                        return i
                }
            }, r = (0, b.createContext)({
                themeMode: i,
                themeOption: m,
                updateThemeMode: () => Promise.resolve(!1)
            });
        a.s(["Q", 0, k, "g", 0, () => {
            let a = (0, b.useContext)(r);
            if (!a) throw Error("useThemeMode must be used within a ThemeProvider");
            return a
        }, "w", 0, a => {
            let {
                currentUser: j,
                bedev2BaseUrl: l,
                children: n
            } = a, [s, t] = (0, c.j)("creator-hub-theme-option", m), [u, v] = (0, c.j)("creator-hub-theme-mode", i), w = (0, b.useRef)(null), x = (0, b.useRef)(null), y = (0, b.useRef)(!1), z = (0, b.useMemo)(() => {
                let a;
                return a = new d.P(new e.x({
                    basePath: g("creator-settings", l),
                    credentials: "include",
                    enableMrRouter: !0
                })), {
                    getGenericCreatorSetting: (b, c) => a.v2SettingsUserUserIdSettingSettingTypeGet({
                        userId: b,
                        settingType: c
                    }),
                    updateGenericCreatorSetting: (b, c, d) => a.v2SettingsUserUserIdSettingSettingTypePatch({
                        userId: b,
                        settingType: c,
                        updateOrCreateGenericCreatorSettingsByUserIdAndSettingTypeRequest: {
                            settingValue: d
                        }
                    })
                }
            }, [l]), A = (0, b.useMemo)(() => {
                let a;
                return a = new f.f(new e.x({
                    basePath: g("user-settings-api", l),
                    credentials: "include",
                    enableMrRouter: !0
                })), {
                    getUserSetting: b => a.userSettingsApiGet({
                        requestedUserSettings: b
                    })
                }
            }, [l]), B = (0, b.useCallback)(async a => {
                try {
                    let b = function(a) {
                        switch (a) {
                            case k.StudioDark:
                                return i;
                            case k.StudioLight:
                                return h;
                            default:
                                return null
                        }
                    }(a);
                    if (b) return t(a), v(b), y.current = !0, !0;
                    let c = await p(z, a, null == j ? void 0 : j.id);
                    if (null !== c) {
                        let a = await q(A, c);
                        return t(c), v(a), !0
                    }
                } catch (a) {}
                return !1
            }, [z, null == j ? void 0 : j.id, v, t, A]), C = (0, b.useMemo)(() => ({
                themeOption: s,
                themeMode: u,
                updateThemeMode: B
            }), [u, s, B]);
            return (0, b.useEffect)(() => {
                (async () => {
                    if (y.current) return;
                    let a = await o(z, null == j ? void 0 : j.id);
                    if (null !== a && !y.current) {
                        let b = await q(A, a);
                        t(a), v(b)
                    }
                })()
            }, [z, null == j ? void 0 : j.id, v, t, A]), (0, b.useEffect)(() => (w.current || (w.current = window.matchMedia("(prefers-color-scheme: dark)")), x.current || (x.current = a => {
                v(a.matches ? i : h)
            }), s === k.SyncDevice && w.current.addEventListener("change", x.current), () => {
                w.current && x.current && w.current.removeEventListener("change", x.current)
            }), [v, s]), b.default.createElement(r.Provider, {
                value: C
            }, n)
        }])
    }]);
})()

//# debugId=bac42162-256d-4934-4708-757013525716
//# sourceMappingURL=15ppke0kvgwd6.js.map