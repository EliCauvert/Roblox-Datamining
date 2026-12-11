;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "b03b4f14-9823-4828-da31-1d10804cec6d")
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
    }, 39873, a => {
        var b = a.i(179183);
        a.i(643766), a.i(433659);
        var c = a.i(357967),
            d = a.i(785517),
            e = a.i(520240),
            f = a.i(830793);

        function g(a) {
            let b = (0, e.a)(a);
            return a !== b && b.styles ? (b.styles.match(/^@layer\s+[^{]*$/) || (b.styles = "@layer global{".concat(b.styles, "}")), b) : a
        }

        function h(a) {
            let {
                styles: b,
                themeId: c,
                defaultTheme: h = {}
            } = a, i = (0, f.u)(h), j = c && i[c] || i, k = "function" == typeof b ? b(j) : b;
            return j.modularCssLayers && (k = Array.isArray(k) ? k.map(a => g("function" == typeof a ? a(j) : a)) : g(k)), (0, d.jsx)(e.G, {
                styles: k
            })
        }
        a.s(["G", 0, function(a) {
            return (0, d.jsx)(h, (0, b._)({}, a, {
                defaultTheme: c.d,
                themeId: c.T
            }))
        }, "a", 0, h])
    }, 555825, a => {
        var b = a.i(677484),
            c = a.i(433659),
            d = (0, b.g)("MuiMenuItem", ["root", "focusVisible", "dense", "disabled", "divider", "gutters", "selected"]);
        a.s(["g", 0, function(a) {
            return (0, c.g)("MuiMenuItem", a)
        }, "m", 0, d])
    }, 696053, a => {
        var b = a.i(225226),
            c = "https://cdn.foundation.roblox.com/current/fonts/builder-sans/",
            d = "https://cdn.foundation.roblox.com/current/fonts/builder-mono/",
            e = "https://cdn.foundation.roblox.com/current/fonts/builder-extended/",
            f = "'Builder Sans'",
            g = "'Builder Mono'",
            h = [f, "Helvetica", "Arial", "san-serif"].join(", "),
            i = [g, "monospace"].join(", "),
            j = {
                fontFamily: f,
                fontWeight: 400,
                fontStyle: "normal"
            },
            k = {
                fontFamily: f,
                fontWeight: 600,
                fontStyle: "normal"
            },
            l = {
                fontFamily: f,
                fontWeight: 700,
                fontStyle: "normal"
            },
            m = {
                fontFamily: g,
                fontWeight: 400,
                fontStyle: "normal"
            },
            n = "'Builder Extended'",
            o = [n, "Helvetica", "Arial", "san-serif"].join(", "),
            p = {
                fontFamily: n,
                fontWeight: 700,
                fontStyle: "normal"
            },
            q = [(0, b._)((0, b._)({}, j), {
                src: "url(".concat(c, "BuilderSans-Regular.woff2) format('woff2'), url(").concat(c, "BuilderSans-Regular.woff) format('woff')"),
                fontDisplay: "swap"
            }), (0, b._)((0, b._)({}, k), {
                src: "url(".concat(c, "BuilderSans-SemiBold.woff2) format('woff2'), url(").concat(c, "BuilderSans-SemiBold.woff) format('woff')"),
                fontDisplay: "swap"
            }), (0, b._)((0, b._)({}, l), {
                src: "url(".concat(c, "BuilderSans-Bold.woff2) format('woff2'), url(").concat(c, "BuilderSans-Bold.woff) format('woff')"),
                fontDisplay: "swap"
            }), (0, b._)((0, b._)({}, m), {
                src: "url(".concat(d, "BuilderMono-Regular.woff2) format('woff2'), url(").concat(d, "BuilderMono-Regular.woff) format('woff')"),
                fontDisplay: "swap"
            }), (0, b._)((0, b._)({}, p), {
                src: "url(".concat(e, "BuilderExtended-Bold.woff2) format('woff2'), url(").concat(e, "BuilderExtended-Bold.woff) format('woff')"),
                fontDisplay: "swap"
            })],
            r = {
                100: "8px",
                125: "10px",
                150: "12px",
                175: "14px",
                200: "16px",
                250: "20px",
                300: "24px",
                350: "28px",
                400: "32px",
                500: "40px",
                600: "48px",
                700: "56px",
                800: "64px",
                900: "72px",
                1e3: "80px",
                1100: "88px",
                1200: "96px"
            },
            s = {
                Display: {
                    Large: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[1e3],
                        lineHeight: "100%"
                    }),
                    Medium: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[800],
                        lineHeight: "100%"
                    }),
                    Small: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[500],
                        lineHeight: "120%"
                    })
                },
                Heading: {
                    Large: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[350],
                        lineHeight: "130%"
                    }),
                    Medium: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[300],
                        lineHeight: "135%"
                    }),
                    Small: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[250],
                        lineHeight: "120%"
                    })
                },
                Title: {
                    Large: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[200],
                        lineHeight: "140%"
                    }),
                    Medium: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[175],
                        lineHeight: "140%"
                    }),
                    Small: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[150],
                        lineHeight: "130%"
                    })
                },
                Label: {
                    ExtraLarge: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[200],
                        lineHeight: "100%"
                    }),
                    Large: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[200],
                        lineHeight: "100%"
                    }),
                    Medium: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[175],
                        lineHeight: "100%"
                    }),
                    Small: (0, b._)((0, b._)({}, l), {
                        fontFamily: h,
                        fontSize: r[150],
                        lineHeight: "100%"
                    })
                },
                Body: {
                    Large: (0, b._)((0, b._)({}, j), {
                        fontFamily: h,
                        fontSize: r[200],
                        lineHeight: "140%"
                    }),
                    Medium: (0, b._)((0, b._)({}, j), {
                        fontFamily: h,
                        fontSize: r[175],
                        lineHeight: "140%"
                    }),
                    Small: (0, b._)((0, b._)({}, j), {
                        fontFamily: h,
                        fontSize: r[150],
                        lineHeight: "130%"
                    })
                },
                Caption: {
                    Large: (0, b._)((0, b._)({}, k), {
                        fontFamily: h,
                        fontSize: r[150],
                        lineHeight: "130%"
                    }),
                    Small: (0, b._)((0, b._)({}, k), {
                        fontFamily: h,
                        fontSize: r[125],
                        lineHeight: "140%"
                    })
                },
                Hero: {
                    Large: (0, b._)((0, b._)({}, p), {
                        fontFamily: o,
                        fontSize: r[800],
                        lineHeight: "120%"
                    })
                }
            };

        function t(a, c) {
            return (0, b._)({}, s[a][c])
        }
        var u = {
                captionHeader: t("Title", "Medium"),
                captionBody: t("Body", "Medium"),
                captionSmall: t("Caption", "Small"),
                footer: t("Body", "Medium"),
                code: (0, b._)((0, b._)({}, m), {
                    fontFamily: i,
                    fontSize: r[200],
                    lineHeight: "140%"
                }),
                codeDense: (0, b._)((0, b._)({}, m), {
                    fontFamily: i,
                    fontSize: r[175],
                    lineHeight: "140%"
                }),
                chip: t("Label", "Medium"),
                largeLabel1: t("Body", "Large"),
                largeLabel2: t("Label", "ExtraLarge"),
                legalDisclaimer: t("Caption", "Large"),
                smallLabel1: t("Body", "Medium"),
                smallLabel2: t("Label", "Medium"),
                buttonLarge: t("Label", "ExtraLarge"),
                buttonMedium: t("Label", "ExtraLarge"),
                buttonSmall: t("Label", "Medium"),
                tooltip: t("Label", "Medium"),
                alertTitle: t("Label", "ExtraLarge"),
                tableHead: t("Label", "Medium"),
                avatarLetter: t("Heading", "Small"),
                hero: t("Hero", "Large")
            },
            v = (0, b._)({
                h1: t("Heading", "Large"),
                h2: t("Heading", "Medium"),
                h3: t("Heading", "Medium"),
                h4: t("Heading", "Medium"),
                h5: t("Heading", "Small"),
                h6: t("Title", "Large"),
                subtitle1: t("Heading", "Small"),
                subtitle2: t("Title", "Large"),
                body1: t("Body", "Large"),
                body2: t("Body", "Medium"),
                caption: u.captionBody,
                overline: t("Body", "Medium"),
                button: u.buttonMedium,
                fontWeightBold: 700,
                fontWeightLight: 300,
                fontWeightMedium: 500,
                fontWeightRegular: 400,
                htmlFontSize: 16,
                fontFamily: h
            }, u);
        a.s(["I", 0, q, "U", 0, v])
    }, 220311, a => {
        var b, c = ((b = c || {}).Home = "CreatorDashboard.Home", b.RoadMap = "CreatorDashboard.RoadMap", b.Features = "CreatorDashboard.Features", b.Landing = "CreatorDashboard.Landing", b.Navigation = "CreatorDashboard.Navigation", b.Metadata = "CreatorDashboard.Metadata", b.LogIn = "CreatorDashboard.LogIn", b.SignUp = "CreatorDashboard.SignUp", b.DevEx = "CreatorDashboard.DevEx", b.Wallet = "CreatorDashboard.Wallet", b.TaxDocumentation = "CreatorDashboard.TaxDocumentation", b.Controls = "CreatorDashboard.Controls", b.Error = "CreatorDashboard.Error", b.Creations = "CreatorDashboard.Creations", b.AgreementsManager = "CreatorDashboard.AgreementsManager", b.AssetTypes = "CreatorDashboard.AssetTypes", b.DevStatsGame = "CreatorDashboard.DevStatsGame", b.DevStatsExport = "CreatorDashboard.DevStatsExport", b.DevStatsPremium = "CreatorDashboard.EngagementPayout", b.DeveloperQuestionnaire = "CreatorDashboard.DeveloperQuestionnaire", b.Analytics = "CreatorDashboard.Analytics", b.AudienceReach = "CreatorDashboard.AudienceReach", b.ExperienceDetails = "Feature.ExperienceDetails", b.ExperienceAlerts = "CreatorDashboard.ExperienceAlerts", b.ImmersiveAdsAnalytics = "CreatorDashboard.ImmersiveAdsAnalytics", b.AdsUnifiedAttribution = "CreatorDashboard.AdsUnifiedAttribution", b.AdIntegration = "CreatorDashboard.AdIntegration", b.Insights = "CreatorDashboard.Insights", b.AvatarAnalytics = "CreatorDashboard.AvatarAnalytics", b.StoreAnalytics = "CreatorDashboard.StoreAnalytics", b.ShareLinkAnalytics = "CreatorDashboard.ShareLinkAnalytics", b.ComputeTelemetry = "CreatorDashboard.ComputeTelemetry", b.GameLocalization = "CreatorDashboard.GameLocalization", b.GameLocalizationLanguages = "CreatorDashboard.GameLocalizationLanguages", b.GameLocalizationReports = "CreatorDashboard.GameLocalizationReports", b.GameLocalizationSettings = "CreatorDashboard.GameLocalizationSettings", b.GameLocalizationTranslators = "CreatorDashboard.GameLocalizationTranslators", b.GameLocalizationTableManagement = "CreatorDashboard.GameLocalizationTableManagement", b.GameTranslation = "CreatorDashboard.GameTranslation", b.GameInfoTranslation = "CreatorDashboard.GameInfoTranslation", b.GameStringTranslation = "CreatorDashboard.GameStringTranslation", b.GameImageTranslation = "CreatorDashboard.GameImageTranslation", b.GameProductTranslation = "CreatorDashboard.GameProductTranslation", b.ConfigureItem = "CreatorDashboard.ConfigureItem", b.OpenCloud = "CreatorDashboard.OpenCloud", b.OAuth = "CreatorDashboard.OAuth", b.ScopeSystem = "CreatorDashboard.ScopeSystem", b.AgreementsUpdate = "CreatorDashboard.AgreementsUpdate", b.AssetAnalytics = "CreatorDashboard.AssetAnalytics", b.UniverseConfigAndExperimentation = "CreatorDashboard.UniverseConfigAndExperimentation", b.Table = "CreatorDashboard.Table", b.TranslatorPortal = "CreatorDashboard.TranslatorPortal", b.Badges = "CreatorDashboard.Badges", b.DeveloperProducts = "CreatorDashboard.DeveloperProducts", b.SocialLinks = "CreatorDashboard.SocialLinks", b.Updates = "CreatorDashboard.Updates", b.Places = "CreatorDashboard.Places", b.PlaceThumbnails = "CreatorDashboard.PlaceThumbnails", b.GenreType = "CreatorDashboard.GenreType", b.AssetUpload = "CreatorDashboard.AssetUpload", b.AssetPermissions = "CreatorDashboard.AssetPermissions", b.Access = "CreatorDashboard.Access", b.Secrets = "CreatorDashboard.Secrets", b.PlaceAccess = "CreatorDashboard.PlaceAccess", b.Passes = "CreatorDashboard.Passes", b.ActivityFeed = "CreatorDashboard.ActivityFeed", b.VersionHistory = "CreatorDashboard.VersionHistory", b.Notifications = "CreatorDashboard.Notifications", b.DeveloperItem = "CreatorDashboard.DeveloperItem", b.Settings = "CreatorDashboard.Settings", b.SendrNotificationPreferences = "Notifications.Preferences", b.CloudServices = "CreatorDashboard.CloudServices", b.Community = "CreatorDashboard.Community", b.Preferences = "CreatorDashboard.Preferences", b.ExperienceSubscriptions = "CreatorDashboard.DeveloperSubscriptions", b.Commerce = "CreatorDashboard.Commerce", b.CreatorAccount = "CreatorDashboard.CreatorAccount", b.Advanced = "CreatorDashboard.Advanced", b.RightsPortal = "CreatorDashboard.RightsPortal", b.Transactions = "CreatorDashboard.Transactions", b.DataCollection = "CreatorDashboard.DataCollection", b.DataCollectionSettings = "CreatorDashboard.DataCollectionSettings", b.DataCollectionTerms = "CreatorDashboard.DataCollectionTerms", b.MarketplaceOnboarding = "CreatorDashboard.MarketplaceOnboarding", b.Organization = "CreatorDashboard.Organization", b.CommunicationSettings = "CreatorDashboard.CommunicationSettings", b.UnifiedNavigation = "CreatorDocumentation.Navigation", b.DeveloperLanding = "CreatorDashboard.DeveloperLanding", b.Payouts = "CreatorDashboard.Payouts", b.RevenueShareAgreements = "CreatorDashboard.RevenueShareAgreements", b.DataSharingSettingsV2 = "CreatorDashboard.DataSharingSettingsV2", b.PriceOptimization = "CreatorDashboard.PriceOptimization", b.SafetyControls = "CreatorDashboard.SafetyControls", b.AntiCheat = "CreatorDashboard.AntiCheat", b.ShareLinksManagement = "CreatorDashboard.ShareLinksManagament", b.ShareLinkPromo = "CreatorDashboard.ShareLinkPromo", b.FiatPaidAccess = "CreatorDashboard.FiatPaidAccess", b.PublicPublish = "CreatorDashboard.PublicReach", b.Genres = "Experience.Genre", b.OwnershipTransfer = "CreatorDashboard.OwnershipTransfer", b.DocsAssistant = "Feature.QNAB", b.AssetPrivacy = "CreatorDashboard.AssetPrivacy", b.AssetDraftStatus = "CreatorDashboard.AssetDraftStatus", b.AffiliateProgram = "CreatorDashboard.AffiliateProgram", b.PlayerFeedback = "CreatorDashboard.PlayerFeedback", b.RegionalPricing = "CreatorDashboard.RegionalPricing", b.AnalyticsAssistant = "CreatorDashboard.AnalyticsAssistant", b.Matchmaking = "CreatorDashboard.CustomMatchmaking", b.Licenses = "CreatorDashboard.Licenses", b.Permissions = "CreatorDashboard.Permissions", b.ReferralRewards = "CreatorDashboard.ReferralRewards", b.DynamicPriceCheck = "CreatorDashboard.DynamicPriceCheck", b.NotApproved = "Feature.NotApproved", b.Moderation = "Feature.Moderation", b.AppealsPortal = "Feature.AppealsPortal", b.DashboardModeration = "CreatorDashboard.Moderation", b.Environments = "CreatorDashboard.Environments", b.PageTitles = "CreatorDashboard.PageTitles", b.CreatorRewards = "CreatorDashboard.CreatorRewards", b.CreatorRewardsLanding = "CreatorDashboard.CreatorRewardsLanding", b.ExperienceReleases = "CreatorDashboard.ExperienceReleases", b.Variants = "CreatorDashboard.Variants", b.ServerManagement = "CreatorDashboard.ServerManagement", b.Safety = "CreatorDashboard.Safety", b.CommonUIControls = "CommonUI.Controls", b.CommonUIMessages = "CommonUI.Messages", b.Taxonomy = "CreatorDashboard.Taxonomy", b.RecommendationService = "CreatorDashboard.RecommendationService", b.DataStoresManager = "CreatorDashboard.DataStoresManager", b.AccessPolicy = "CreatorDashboard.AccessPolicy", b.Groups = "Feature.Groups", b.GroupManagement = "Feature.GroupManagement", b.Privacy = "Feature.Privacy", b.ManagedPricing = "CreatorDashboard.ManagedPricing", b.HardCodedPrices = "CreatorDashboard.HardCodedPrices", b.SocialLinksAgeVerificationUpsell = "Feature.SocialLinks", b.PurchaseError = "IAPExperience.PurchaseError", b.TalentHubV2 = "CreatorDashboard.TalentHubV2", b.Leaderboards = "CreatorDashboard.Leaderboards", b.PersonalizedShop = "CreatorDashboard.PersonalizedShop", b.PresetChat = "CreatorDashboard.PresetChat", b.Publishing = "CreatorDashboard.Publishing", b.ItemModel = "Feature.ItemModel", b.ProductTrials = "CreatorDashboard.ProductTrials", b.ComputeFunctions = "CreatorDashboard.ComputeFunctions", b.AnalyticsObservability = "CreatorDashboard.AnalyticsObservability", b);
        a.s(["f", 0, c])
    }, 881670, a => {
        var b = a.i(220311);
        a.s(["f", () => b.f])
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

//# debugId=b03b4f14-9823-4828-da31-1d10804cec6d
//# sourceMappingURL=24qtrsyjykmld.js.map