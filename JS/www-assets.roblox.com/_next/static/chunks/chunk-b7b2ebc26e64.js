;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "fabb6562-3911-7f40-4feb-ca6c61f6e5e9")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 735697, 872199, 891758, 238760, 411083, 998798, 534098, 803878, 609115, 496973, 331721, 74702, 355448, 817396, e => {
    "use strict";
    var t, n, i, a, r, o, s, l, d, c, u, I, p, f, v, E, h, g = e.i(245837),
        m = e.i(10224);
    async function T(e) {
        let {
            rankingStrategy: t = "tc_info_boost",
            count: n = 8
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, i = Array.isArray(e) ? e : [e];
        if (0 === i.length) return {
            userInsights: []
        };
        let a = {
                url: `${g.default.apiGatewayUrl}/profile-insights-api/v1/multiProfileInsights`,
                retryable: !0,
                withCredentials: !0
            },
            {
                data: r
            } = await m.post(a, {
                userIds: i,
                rankingStrategy: t,
                count: n
            });
        return r
    }
    e.s(["fetchMultiProfileInsights", 0, T], 735697);
    var _ = e.i(723941),
        P = e.i(645020),
        R = e.i(476752),
        C = e.i(851460),
        y = ((t = {}).GameDetails = "game_details", t.Profile = "profile", t.Home = "home", t.Games = "games", t.Avatar = "avatar", t.Catalog = "catalog", t.Friends = "friends", t.ItemDetails = "item_details", t.Navigation = "navigation", t.PlaceId = "placeId", t.UserId = "userId", t.ShareLinks = "share_links", t.Chat = "chat", t.GiftCards = "gift_cards", t.NotificationSettings = "notification_settings", t.AccountInfo = "account_info", t.PrivacySettings = "privacy_settings", t.AppPermissionsSettings = "app_permissions_settings", t.ScreentimeSubsettings = "screentime_subsettings", t.BlockedExperiencesSubsettings = "blocked_experiences_subsettings", t.BlockedUsersSubsettings = "blocked_users_subsettings", t.ExperienceChatSubsettings = "experience_chat_subsettings", t.PartySubsettings = "party_subsettings", t.VoiceSubsettings = "voice_subsettings", t.CommunicationSettings = "communication_settings", t.CommunicationSubsettings = "communication_subsettings", t.TradingInventorySubsettings = "trading_inventory_subsettings", t.PrivateServerSubsettings = "private_server_subsettings", t.FriendsContactsSubsettings = "friends_contacts_subsettings", t.VisibilitySubsettings = "visibility_subsettings", t.ParentalControls = "parental_controls", t.SpendingSettings = "spending_settings", t.RobuxSettings = "robux_settings", t.Group = "group", t.ExternalWebUrl = "external_web_link", t.SecurityAlert = "security_alert", t.Fae = "fae", t.Messages = "messages", t.BuyRobux = "buy_robux", t.CurrencyTransfer = "currency_transfer", t.ProfileCard = "profile_card", t.AmpWizard = "amp_wizard", t.SupportCenter = "support_center", t.PlusUpsell = "plus_upsell", t.PlusReferralDashboard = "plus_referral_dashboard", t.PlusOnboarding = "plus_onboarding", t.PlusSubscribe = "plus_subscribe", t.PlusWebview = "plus_webview", t.AcceptGift = "accept_gift", t.Moments = "moments", t.Campaign = "campaign", t),
        S = ((n = {}).Asset = "Asset", n.Bundle = "Bundle", n.Look = "Look", n);
    let A = {
            Fae: "TriggerAgeVerifyRecourse"
        },
        L = {
            Fae: "social/Upsells"
        },
        D = {
            Asset: "/catalog",
            Bundle: "/bundles",
            Look: "/looks"
        },
        N = {
            home: "/home",
            games: "/games",
            catalog: "/catalog",
            friends: "/users/friends",
            gift_cards: "/giftcards",
            notification_settings: "/my/account#!/notifications",
            account_info: "/my/account#!/info",
            privacy_settings: "/my/account#!/privacy",
            parental_controls: "/my/account#!/parental-controls",
            spending_settings: "/my/account#!/billing",
            robux_settings: "/my/account#!/robux",
            app_permissions_settings: "/my/account#!/app-permissions",
            screentime_subsettings: "/my/account#!/privacy/Screentime",
            blocked_experiences_subsettings: "/my/account#!/privacy/ContentRestrictions/BlockedExperiences",
            blocked_users_subsettings: "/my/account#!/privacy/BlockedUsers",
            experience_chat_subsettings: "/my/account#!/privacy/Communication/ExperienceChat",
            party_subsettings: "/my/account#!/privacy/Communication/Party",
            voice_subsettings: "/my/account#!/privacy/Communication/Voice",
            communication_settings: "/my/account#!/privacy/Communication",
            communication_subsettings: "/my/account#!/privacy/Communication",
            trading_inventory_subsettings: "/my/account#!/privacy/TradingAndInventory",
            friends_contacts_subsettings: "/my/account#!/privacy/FriendsAndContacts",
            private_server_subsettings: "/my/account#!/privacy/VisibilityAndPrivateServers/PrivateServerPrivacy",
            visibility_subsettings: "/my/account#!/privacy/VisibilityAndPrivateServers/Visibility",
            messages: "/my/messages/#!/inbox",
            buy_robux: "/upgrades/robux",
            plus_webview: "/plus"
        },
        b = {
            Home: "/home",
            Games: "/games",
            Users: "/users",
            Groups: "/groups",
            Profile: "/profile",
            GameStart: "/games/start",
            GiftCards: "/giftcards",
            ExperienceLauncher: "roblox://experiences/start?",
            Asset: "/catalog",
            Bundle: "/bundles",
            Look: "/looks",
            AppLauncher: "roblox://navigation",
            ContentPost: "/content_posts",
            Avatar: "/my/avatar",
            SecurityAlert: "/security-feedback",
            SupportCenter: "/support-center",
            Plus: "/plus",
            Spotlight: "/spotlight"
        },
        k = (e, t, n) => ({
            type: "linkResolved",
            context: "deepLink",
            params: {
                linkType: n,
                linkStatus: e,
                linkId: t
            }
        }),
        F = {
            NavigationFailed: "DeeplinkParserNavigationFailed",
            InviteResolutionFailed: "DeeplinkParserInviteResolutionFailed",
            NotificationInviteResolutionFailed: "DeeplinkParserNotificationInviteResolutionFailed",
            FriendRequestResolutionFailed: "DeeplinkParserFriendRequestResolutionFailed",
            ProfileShareResolutionFailed: "DeeplinkParserProfileShareResolutionFailed",
            ScreenshotInviteShareResolutionFailed: "DeeplinkParserScreenshotInviteShareResolutionFailed",
            PrivateServerLinkResolutionFailed: "DeeplinkParserPrivateServerLinkResolutionFailed",
            ExperienceDetailsResolutionFailed: "DeeplinkParserExperienceDetailsResolutionFailed",
            AvatarItemDetailsResolutionFailed: "DeeplinkParserAvatarItemDetailsResolutionFailed",
            AvatarItemAffiliateResolutionFailed: "DeeplinkParserAvatarItemAffiliateResolutionFailed",
            ExperienceAffiliateResolutionFailed: "DeeplinkParserExperienceAffiliateResolutionFailed",
            ContentPostResolutionFailed: "DeeplinkParserContentPostResolutionFailed",
            ExperienceEventResolutionFailed: "DeeplinkParserExperienceEventResolutionFailed",
            UserTrustedConnectionResolutionFailed: "DeeplinkParserUserTrustedConnectionResolutionFailed",
            StudioTrustedConnectionResolutionFailed: "DeeplinkParserStudioTrustedConnectionResolutionFailed",
            MomentsResolutionFailed: "DeeplinkParserMomentsResolutionFailed",
            SchoolInviteResolutionFailed: "DeeplinkParserSchoolInviteResolutionFailed",
            RobloxPlusReferralResolutionFailed: "DeeplinkParserRobloxPlusReferralResolutionFailed",
            LandingPageResolutionFailed: "DeeplinkParserLandingPageResolutionFailed"
        },
        $ = (e, t, n) => ({
            eventName: "joinGameFromInviteLink",
            ctx: "shareLinks",
            gamePlayIntentEventCtx: "shareLinks",
            properties: {
                linkStatus: n,
                linkType: "ExperienceInvite",
                placeId: e,
                linkId: t
            }
        });
    e.s(["AmpFeatureName", 0, A, "AmpNamespace", 0, L, "CounterEvents", 0, F, "DeepLinkNavigationMap", 0, N, "ItemType", () => S, "ItemTypePathMap", 0, D, "PathPart", () => y, "UrlPart", 0, b, "buildDeepLinkLaunchGameEvent", 0, $, "buildResolveLinkEvent", 0, k], 872199);
    var w = ((i = w || {}).PROFILE_SHARE = "ProfileShare", i.QR_CODE = "QrCode", i),
        x = ((a = x || {}).AVATAR_ITEM_DETAILS = "AvatarItemDetails", a.AVATAR_ITEM_AFFILIATE = "AvatarItemAffiliate", a.CONTENT_POST = "ContentPost", a.EXPERIENCE_INVITE = "ExperienceInvite", a.EXPERIENCE_AFFILIATE = "ExperienceAffiliate", a.FRIEND_INVITE = "FriendInvite", a.NOTIFICATION_EXPERIENCE_INVITE = "NotificationExperienceInvite", a.PROFILE = "Profile", a.SCREENSHOT_INVITE = "ScreenshotInvite", a.SERVER = "Server", a.EXPERIENCE_DETAILS = "ExperienceDetails", a.EXPERIENCE_EVENT = "ExperienceEvent", a),
        V = ((r = V || {}).EXPERIENCE_V2 = "ExperienceV2", r.USER_TRUSTED_CONNECTION = "UserTrustedConnection", r.STUDIO_TRUSTED_CONNECTION = "StudioTrustedConnection", r.MOMENTS = "Moments", r.SCHOOL_INVITE = "SchoolInvite", r.REFERRAL = "Referral", r.LANDING_PAGE = "LandingPage", r);
    e.s(["ShareLinksType", () => x, "ShareLinksTypeV2", () => V], 891758);
    var O = ((o = O || {}).VALID = "Valid", o.EXPIRED = "Expired", o.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", o);
    e.s(["default", 0, O], 238760);
    var U = ((s = U || {}).VALID = "Valid", s.EXPIRED = "Expired", s.CONSUMED = "Consumed", s.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", s.INVALID = "Invalid", s);
    e.s(["default", 0, U], 411083);
    var M = ((l = M || {}).VALID = "Valid", l.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", l.INVALID = "Invalid", l);
    e.s(["default", 0, M], 998798);
    var X = ((d = X || {}).VALID = "Valid", d.EXPIRED = "Expired", d.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", d),
        G = ((c = G || {}).INVALID = "Invalid", c.VALID = "Valid", c.EXPIRED = "Expired", c);
    e.s(["default", 0, G], 534098);
    var z = ((u = z || {}).INVALID = "Invalid", u.EXPIRED = "Expired", u.VALID = "Valid", u);
    e.s(["default", 0, z], 803878);
    var B = ((I = B || {}).Zendesk = "zendesk", I),
        H = ((p = H || {}).INVALID = "Invalid", p.EXPIRED = "Expired", p.VALID = "Valid", p);
    e.s(["default", 0, H], 609115);
    var q = ((f = q || {}).INVALID = "Invalid", f.VALID = "Valid", f);
    e.s(["default", 0, q], 496973);
    var W = ((v = W || {}).INVALID = "Invalid", v.EXPIRED = "Expired", v.VALID = "Valid", v);
    e.s(["default", 0, W], 331721);
    var j = ((E = j || {}).INVALID = "Invalid", E.VALID = "Valid", E);
    e.s(["default", 0, j], 74702);
    var Q = ((h = Q || {})[h.INVALID = 0] = "INVALID", h[h.PROFILE = 1] = "PROFILE", h[h.HOME = 2] = "HOME", h);
    let Z = (e, t, n, i, a, r, o) => ({
            rootPlaceId: e,
            placeId: t,
            gameInstanceId: n,
            playerId: i,
            privateServerLinkCode: a,
            referredByPlayerId: r,
            joinData: o
        }),
        K = (e, t) => {
            let [n, i] = e.split("?"), a = new URLSearchParams(i);
            return t && (t.launchData && "" !== t.launchData && a.append("launchData", t.launchData), t.experienceEventId && "" !== t.experienceEventId && a.append("eventId", t.experienceEventId)), `${n}?${a.toString()}`
        },
        J = async e => {
            let t;
            try {
                await Promise.race([e(), new Promise(e => {
                    t = setTimeout(e, 5e3)
                })])
            } catch {} finally {
                clearTimeout(t)
            }
        }, Y = e => {
            let {
                userId: t
            } = e.params;
            return t && (window.location.href = `/games/start?userId=${t}`), Promise.resolve(!!t)
        }, ee = e => {
            let {
                groupId: t
            } = e.params;
            return t && (window.location.href = `/groups/${t}`), Promise.resolve(!!t)
        }, et = /\/(\w+)/g, en = /(\w+)=([^&=]+)/g, ei = e => {
            let t = [],
                n = {},
                i = et.exec(e);
            for (; null != i;) t.push(i[1]), i = et.exec(e);
            let a = en.exec(e);
            for (; null != a;) {
                let [, t, i] = a;
                n[t] = i, a = en.exec(e)
            }
            return {
                path: t,
                params: n,
                url: e
            }
        };
    e.s(["createDeepLinkNavigator", 0, e => {
        let t = {
            [y.Navigation]: t => ((e, t) => {
                let n, {
                        path: i,
                        params: a
                    } = t,
                    r = i[1];
                if (N[r])
                    for (let [e, t] of(n = N[r], Object.entries(a))) n = n.replace(`{${e}}`, t);
                else if (r === y.ItemDetails.valueOf() && a.itemType && a.itemId) n = `${D[a.itemType]}/${a.itemId}`;
                else if (r === y.GameDetails && a.gameId) return e.getPlaceIdFromUniverseId(a.gameId).then(e => !!e && (window.location.href = `${b.Games}/${e}`, !0)).catch(() => !1);
                else if (r === y.Profile || r === y.ProfileCard) a.userId ? n = `${b.Users}/${a.userId}${b.Profile}` : a.groupId && (n = `${b.Groups}/${a.groupId}`);
                else if (r === y.GiftCards) n = b.GiftCards;
                else if (r === y.ShareLinks) {
                    if ("v2" === a.v && void 0 !== a.code) {
                        let n = a.code || "";
                        return e.resolveShareLinksV2(a.code).then(async i => {
                            if ("Referral" === i.data.linkType) {
                                let t = i.data.status,
                                    a = k(t, n, V.REFERRAL);
                                e.sendEvent(a.type, a.context, a.params), "Valid" !== t && e.fireCounter(F.RobloxPlusReferralResolutionFailed);
                                let r = i.data.targetId ? `&referrerId=${i.data.targetId}` : "",
                                    o = "Valid" === t ? `referralCode=${n}${r}` : `referralStatus=${t}`;
                                return window.location.href = `${b.Plus}?ctx=plus_referral&${o}`, !0
                            }
                            if ("LandingPage" === i.data.linkType) {
                                let t = k(i.data.status, n, V.LANDING_PAGE);
                                e.sendEvent(t.type, t.context, t.params);
                                let a = "string" == typeof i.data.targetId ? i.data.targetId.toLowerCase() : "",
                                    r = "" !== a && "." !== a && ".." !== a && !/[/\\]/.test(a);
                                if ("Valid" === i.data.status && r || e.fireCounter(F.LandingPageResolutionFailed), !r) return !1;
                                let o = "Valid" === i.data.status ? `?referrerCode=${n}` : "";
                                return window.location.href = `${b.Spotlight}/${encodeURIComponent(a)}${o}`, !0
                            }
                            if ("Invalid" === i.data.status) return !1;
                            let r = k(i.data.status, n, V.EXPERIENCE_V2);
                            if (e.sendEvent(r.type, r.context, r.params), "Experience" === i.data.linkType && i.data.targetId) {
                                let t = i.data.customData || "{}";
                                await J(() => e.launchGame(Z(i.data.targetId, i.data.targetId, void 0, void 0, void 0, void 0, {
                                    launchData: t
                                }), $(i.data.targetId, n, i.data.status))), window.location.href = `${b.Games}/${i.data.targetId}`
                            } else if (("StudioEdit" === i.data.linkType || "StudioTeamTest" === i.data.linkType) && i.data.targetId) return e.getUniverseIdFromPlaceId(i.data.targetId).then(t => {
                                let n = t.toString();
                                if (!n) return !1;
                                let r = "StudioTeamTest" === i.data.linkType,
                                    o = {};
                                return "StudioEdit" === i.data.linkType && (a.instanceId && (o.instanceId = a.instanceId), a.annotationId && (o.annotationId = a.annotationId)), !1 !== e.openStudio({
                                    placeId: i.data.targetId,
                                    universeId: n,
                                    startTeamTest: r,
                                    instanceId: o.instanceId,
                                    annotationId: o.annotationId
                                })
                            }).catch(() => !1);
                            else if (("UserTrustedConnection" === i.data.linkType || "StudioTrustedConnection" === i.data.linkType) && i.data.targetId) {
                                if (!(0, P.parseInt)(i.data.targetId)) return !1;
                                let a = "UserTrustedConnection" === i.data.linkType ? V.USER_TRUSTED_CONNECTION : V.STUDIO_TRUSTED_CONNECTION,
                                    r = k(i.data.status, n, a);
                                e.sendEvent(r.type, r.context, r.params), a === V.USER_TRUSTED_CONNECTION && (window.location.href = t.url), window.location.href = `${b.Users}/${i.data.targetId}${b.Profile}?trustedFriendLinkCode=${n}`
                            } else if ("Moments" === i.data.linkType && i.data.targetId) {
                                let a = k(i.data.status, n, V.MOMENTS);
                                e.sendEvent(a.type, a.context, a.params), window.location.href = t.url
                            } else if ("SchoolInvite" === i.data.linkType) {
                                let a = k(i.data.status, n, V.SCHOOL_INVITE);
                                if (e.sendEvent(a.type, a.context, a.params), "Valid" !== i.data.status) return e.fireCounter(F.SchoolInviteResolutionFailed), !1;
                                e.startDeepLinkFlow(t.url) || (window.location.href = t.url)
                            }
                            return !0
                        }).catch(() => !1)
                    }
                    switch (a.type) {
                        case x.EXPERIENCE_INVITE:
                            if (null != a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, x.EXPERIENCE_INVITE).then(async n => {
                                    let i = n?.data?.experienceInviteData;
                                    if (i?.placeId == null) return !1;
                                    let r = k(i.status, t, x.EXPERIENCE_INVITE);
                                    return (e.sendEvent(r.type, r.context, r.params), i.status === O.VALID && i.instanceId) ? (await J(() => e.launchGame(Z(i.placeId, i.placeId, i.instanceId, void 0, void 0, i.inviterId), $(i.placeId.toString(), t, i.status))), window.location.href = `${b.Games}/${i.placeId}`, !0) : (i.status === O.EXPIRED || i.status === O.INVITER_NOT_IN_EXPERIENCE) && (window.localStorage.setItem("ref_info", (0, R.stringToBase64)(_.serialize({
                                        [i.placeId.toString()]: i.inviterId.toString()
                                    }).value)), window.location.href = `${b.Games}/${i.placeId}?experienceInviteLinkId=${a.code}&experienceInviteStatus=${i.status}`, !0)
                                }).catch(() => (e.fireCounter(F.InviteResolutionFailed), !1))
                            }
                            break;
                        case x.NOTIFICATION_EXPERIENCE_INVITE:
                            if (a.code) return e.resolveShareLinks(a.code, x.NOTIFICATION_EXPERIENCE_INVITE).then(t => {
                                let n = t?.data?.notificationExperienceInviteData;
                                if (n?.placeId) {
                                    let t = n.instanceId && n.status === O.VALID,
                                        i = `${b.ExperienceLauncher}placeId=${n.placeId}${n.launchData?`&launchData=${encodeURIComponent(encodeURIComponent(n.launchData))}`:""}${t?`&gameInstanceId=${n.instanceId}`:""}${n.inviterId?`&referredByPlayerId=${n.inviterId}`:""}`;
                                    return !1 !== e.startGameWithDeepLinkUrl(i, n.placeId)
                                }
                                return !1
                            }).catch(() => (e.fireCounter(F.NotificationInviteResolutionFailed), !1));
                            break;
                        case x.FRIEND_INVITE:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, x.FRIEND_INVITE).then(n => {
                                    let i = n?.data?.friendInviteData;
                                    if (i?.senderUserId == null) return !1;
                                    let a = k(i.status, t, x.FRIEND_INVITE);
                                    return e.sendEvent(a.type, a.context, a.params), (i.status === U.VALID || i.status === U.CONSUMED || i.status === U.EXPIRED) && (window.location.href = `${b.Users}/${i.senderUserId}${b.Profile}`, !0)
                                }).catch(() => (e.fireCounter(F.FriendRequestResolutionFailed), !1))
                            }
                            break;
                        case x.PROFILE:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, x.PROFILE).then(n => {
                                    let i = n?.data?.profileLinkResolutionResponseData;
                                    if (i?.userId == null) return !1;
                                    let a = k(i.status, t, x.PROFILE);
                                    if (e.sendEvent(a.type, a.context, a.params), i.status === M.VALID) {
                                        let t = (e => {
                                            switch (e?.toLowerCase()) {
                                                case w.PROFILE_SHARE.toLowerCase():
                                                    return w.PROFILE_SHARE;
                                                case w.QR_CODE.toLowerCase():
                                                default:
                                                    return w.QR_CODE
                                            }
                                        })(e.getQueryParam("source"));
                                        return window.location.href = `${b.Users}/${i.userId}${b.Profile}?friendshipSourceType=${t}`, !0
                                    }
                                    return !1
                                }).catch(() => (e.fireCounter(F.ProfileShareResolutionFailed), !1))
                            }
                            break;
                        case x.SCREENSHOT_INVITE:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, x.SCREENSHOT_INVITE).then(n => {
                                    let i = n?.data?.screenshotInviteData;
                                    if (i?.placeId == null || ![X.EXPIRED, X.INVITER_NOT_IN_EXPERIENCE, X.VALID].includes(i.status)) return !1;
                                    let r = k(i.status, t, x.SCREENSHOT_INVITE);
                                    if (e.sendEvent(r.type, r.context, r.params), i.status === X.EXPIRED || i.status === X.INVITER_NOT_IN_EXPERIENCE) return window.location.href = `${b.Games}/${i.placeId}?experienceInviteLinkId=${a.code}&experienceInviteStatus=${i.status}`, !0;
                                    let o = `${b.ExperienceLauncher}placeId=${i.placeId}`;
                                    return i.launchData && (o += `&launchData=${encodeURIComponent(encodeURIComponent(i.launchData))}`), i.instanceId && (o += `&gameInstanceId=${i.instanceId}`), !1 !== e.startGameWithDeepLinkUrl(o, i.placeId)
                                }).catch(() => (e.fireCounter(F.ScreenshotInviteShareResolutionFailed), !1))
                            }
                            break;
                        case x.SERVER:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, x.SERVER).then(n => {
                                    let i = n?.data?.privateServerInviteData;
                                    return i?.universeId != null && !![G.VALID, G.EXPIRED].includes(i.status) && (e.getPlaceIdFromUniverseId(i.universeId.toString()).then(n => {
                                        if (!n) return !1;
                                        let a = k(i.status, t, x.SERVER);
                                        return e.sendEvent(a.type, a.context, a.params), window.location.href = `${b.Games}/${n}?privateServerLinkCode=${i.linkCode}`, !0
                                    }).catch(() => !1), !0)
                                }).catch(() => (e.fireCounter(F.PrivateServerLinkResolutionFailed), !1))
                            }
                            break;
                        case x.EXPERIENCE_AFFILIATE: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, x.EXPERIENCE_AFFILIATE).then(n => {
                                let i = n?.data?.experienceAffiliateData;
                                if (i?.status !== q.VALID) return !1;
                                if (i?.universeId == null) {
                                    let n = k(i.status, t, x.EXPERIENCE_AFFILIATE);
                                    if (e.sendEvent(n.type, n.context, n.params), i.fallbackType === Q.PROFILE && i.fallbackId) window.location.href = `${b.Users}/${i.fallbackId}${b.Profile}`;
                                    else {
                                        let e = `${window.location.protocol}/${window.location.hostname}${window.location.pathname}?type=${x.EXPERIENCE_AFFILIATE}&code=${a.code}`;
                                        window.location.href = `/?referralUrl=${encodeURIComponent(e)}`
                                    }
                                    return !0
                                }
                                return e.getPlaceIdFromUniverseId(i.universeId.toString()).then(n => {
                                    if (!n) return !1;
                                    let r = k(i.status, t, x.EXPERIENCE_AFFILIATE);
                                    e.sendEvent(r.type, r.context, r.params);
                                    let o = `${window.location.protocol}//${window.location.hostname}${window.location.pathname}?type=${x.EXPERIENCE_AFFILIATE}&code=${a.code}`,
                                        s = `${b.Games}/${n}?shareLinkSourceType=${x.EXPERIENCE_AFFILIATE}&referralUrl=${encodeURIComponent(o)}`;
                                    return s = K(s, i.joinData), window.location.href = s, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(F.ExperienceDetailsResolutionFailed), !1))
                        }
                        case x.EXPERIENCE_DETAILS: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, x.EXPERIENCE_DETAILS).then(n => {
                                let i = n?.data?.experienceDetailsInviteData;
                                return i?.universeId != null && i.status === z.VALID && e.getPlaceIdFromUniverseId(i.universeId.toString()).then(n => {
                                    if (!n) return !1;
                                    let a = k(i.status, t, x.EXPERIENCE_DETAILS);
                                    return e.sendEvent(a.type, a.context, a.params), window.location.href = `${b.Games}/${n}?shareLinkSourceType=${x.EXPERIENCE_DETAILS}`, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(F.ExperienceDetailsResolutionFailed), !1))
                        }
                        case x.AVATAR_ITEM_DETAILS:
                        case x.AVATAR_ITEM_AFFILIATE: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a, n = a.type === x.AVATAR_ITEM_AFFILIATE ? x.AVATAR_ITEM_AFFILIATE : x.AVATAR_ITEM_DETAILS;
                            return e.resolveShareLinks(a.code, n).then(i => {
                                let r = i?.data?.avatarItemDetailsData;
                                if (r?.itemId == null || "" === r.itemId || "0" === r.itemId || !(r.itemType in b) || r.status !== H.VALID) return !1;
                                let o = r.itemType,
                                    s = k(r.status, t, n);
                                return e.sendEvent(s.type, s.context, s.params), window.location.href = `${b[o]}/${r.itemId}?pid=share&is_retargeting=false&deep_link_value=${a.code}`, !0
                            }).catch(() => (e.fireCounter(n === x.AVATAR_ITEM_AFFILIATE ? F.AvatarItemAffiliateResolutionFailed : F.AvatarItemDetailsResolutionFailed), !1))
                        }
                        case x.CONTENT_POST: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, x.CONTENT_POST).then(n => {
                                let i = n?.data?.contentPostData;
                                if (!i || i.status !== W.VALID) return !1;
                                let a = k(i.status, t, x.CONTENT_POST);
                                return e.sendEvent(a.type, a.context, a.params), window.location.href = `${b.AppLauncher}${b.ContentPost}?userId=${i.postCreatorId}&postId=${i.postId}`, window.location.href = `${b.Users}/${i.postCreatorId}${b.Profile}`, !0
                            }).catch(() => (e.fireCounter(F.ContentPostResolutionFailed), !1))
                        }
                        case x.EXPERIENCE_EVENT: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, x.EXPERIENCE_EVENT).then(n => {
                                let i = n?.data?.experienceEventData;
                                if (i?.universeId == null || !i.placeId || i.status !== j.VALID) return !1;
                                let a = k(i.status, t, x.EXPERIENCE_EVENT);
                                e.sendEvent(a.type, a.context, a.params);
                                let r = `${b.ExperienceLauncher}placeId=${i.placeId}`;
                                return r = K(r, i.joinData), !1 !== e.startGameWithDeepLinkUrl(r, i.placeId)
                            }).catch(() => (e.fireCounter(F.ExperienceEventResolutionFailed), !1))
                        }
                    }
                } else if (r === y.Chat && a.userId) return e.startChat(a.userId), Promise.resolve(!0);
                else if (r === y.ExternalWebUrl) {
                    let t;
                    if (a.domain === B.Zendesk) {
                        let {
                            articleId: n,
                            locale: i
                        } = a;
                        (t = e.getHelpDeskUrl(i, n)) && window.open(t, "_blank")
                    }
                    return Promise.resolve(!!t)
                } else if (r === y.Avatar) n = Object.keys(a).length ? t.url : b.Avatar;
                else if (r === y.Group) a.groupId && (n = a.forumCategoryId && a.forumPostId && a.forumCommentId ? `${b.Groups}/${a.groupId}#!/forums/category-${a.forumCategoryId}/post/post-${a.forumPostId}/comment/${a.forumCommentId}` : `${b.Groups}/${a.groupId}`);
                else if (r === y.SupportCenter) n = a.universeId && a.ticketId ? `${b.SupportCenter}#!/tickets/${a.universeId}/${a.ticketId}` : b.SupportCenter;
                else if (r === y.SecurityAlert) n = a.payload && a.username ? `${b.SecurityAlert}?payload=${a.payload}&username=${a.username}` : `${b.SecurityAlert}?payload=null&username=`;
                else if (r === y.Fae) {
                    let t = e.startAccessManagementUpsell({
                        featureName: A.Fae,
                        namespace: L.Fae
                    });
                    return t ? t.then(() => !0).catch(() => !1) : Promise.resolve(!1)
                } else if (r === y.CurrencyTransfer) {
                    let i = a.transferrequestid ?? a.transferRequestId ?? a.transferrequestId,
                        r = (a.direction ?? a.Direction)?.toLowerCase(),
                        o = a.userid ?? a.userId,
                        s = a.transferorigination ?? a.transferOrigination;
                    if (i || "send" === r && o && s) {
                        let i = e.getDeviceMeta();
                        if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        n = t.url
                    }
                } else if (r === y.AcceptGift) {
                    if (a.giftId) {
                        let i = e.getDeviceMeta();
                        if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        n = t.url
                    }
                } else if (r === y.Moments || r === y.Campaign) {
                    let i = e.getDeviceMeta();
                    if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                    n = t.url
                } else if (r === y.AmpWizard) n = t.url;
                else if (r === y.PlusUpsell) n = t.url;
                else if (r === y.PlusReferralDashboard) n = t.url;
                else if (r === y.PlusOnboarding) n = t.url;
                else if (r === y.PlusSubscribe) {
                    let e = C.UrlSearchParams.new([..."PlusReferralLandingSheet" === a.surface ? [
                        ["ctx", "plus_referral"]
                    ] : [], ...a.referrer_id ? [
                        ["referrerId", a.referrer_id]
                    ] : []]).toString();
                    n = e ? `${b.Plus}?${e}` : b.Plus
                }
                return n ? window.location.href = n : e.fireCounter(F.NavigationFailed), Promise.resolve(!!n)
            })(e, t),
            [y.PlaceId]: t => ((e, t) => {
                let {
                    params: n
                } = t;
                if (!n.placeId) return Promise.resolve(!1);
                if (n.linkCode) return window.location.href = `${b.Games}/${n.placeId}?privateServerLinkCode=${n.linkCode}`, Promise.resolve(!0);
                if (n.accessCode) return window.location.href = `${b.GameStart}?placeId=${n.placeId}&accessCode=${n.accessCode}`, Promise.resolve(!0);
                if (n.launchData) {
                    let t = `${b.ExperienceLauncher}placeId=${n.placeId}${n.launchData?`&launchData=${n.launchData}`:""}`,
                        i = Number(n.placeId);
                    return Promise.resolve(!1 !== e.startGameWithDeepLinkUrl(t, i))
                }
                return Promise.resolve(!1 !== e.joinMultiplayerGame((0, P.parseFloat)(n.placeId) ?? NaN))
            })(e, t),
            [y.UserId]: Y,
            [y.Group]: ee
        };
        return {
            navigateToDeepLink: n => {
                if (e.getDeviceMeta()?.isIosApp && e.navigateToHybridFeature) return e.navigateToHybridFeature({
                    feature: "DeepLink",
                    deepLinkUrlPath: n
                }), Promise.resolve(!0);
                if (e.getDeviceMeta()?.isInApp) return window.location.href = n, Promise.resolve(!0);
                let i = ei(n),
                    a = t[i.path[0]];
                return a ? a(i) : Promise.resolve(!1)
            }
        }
    }, "parseDeepLink", 0, ei], 355448), e.s(["getHelpDeskUrl", 0, (e, t, n) => {
        let i = n ?? "https://en.help.roblox.com/hc/";
        return null != e && e && /^[a-zA-Z0-9-_]+$/.test(e) ? i += (e => {
            let t = {
                "zh-cn": "zh-cn",
                zh_cn: "zh-cn",
                "zh-cjv": "zh-cn",
                zh_cjv: "zh-cn",
                "zh-hans": "zh-cn",
                zh_hans: "zh-cn",
                "zh-tw": "zh-tw",
                zh_tw: "zh-tw",
                "zh-hant": "zh-tw",
                zh_hant: "zh-tw",
                "en-us": "en-us",
                en_us: "en-us",
                en: "en-us",
                "en-gb": "en-gb",
                en_gb: "en-gb",
                "fr-ca": "fr-ca",
                fr_ca: "fr-ca",
                nb: "no",
                "nb-no": "no",
                nb_no: "no"
            };
            if (t[e]) return t[e];
            let n = e.split(/[^a-zA-Z0-9]/).filter(Boolean);
            return n[0] ? n[0] : "en"
        })(e) : i += "en-us", t && /^[a-zA-Z0-9]+$/.test(t) && (i += `/articles/${t}`), i
    }], 817396)
}, 777734, e => {
    "use strict";
    let t;
    var n = e.i(868275);
    let i = -1,
        a = e => {
            addEventListener("pageshow", t => {
                t.persisted && (i = t.timeStamp, e(t))
            }, !0)
        },
        r = (e, t, n, i) => {
            let a, r;
            return o => {
                let s;
                t.value >= 0 && (o || i) && ((r = t.value - (a ?? 0)) || void 0 === a) && (a = t.value, t.delta = r, s = t.value, t.rating = s > n[1] ? "poor" : s > n[0] ? "needs-improvement" : "good", e(t))
            }
        },
        o = e => {
            requestAnimationFrame(() => requestAnimationFrame(e))
        },
        s = () => {
            let e = performance.getEntriesByType("navigation")[0];
            if (e && e.responseStart > 0 && e.responseStart < performance.now()) return e
        },
        l = () => s()?.activationStart ?? 0,
        d = -1,
        c = new Set,
        u = () => "hidden" !== document.visibilityState || document.prerendering ? 1 / 0 : 0,
        I = e => {
            if ("hidden" === document.visibilityState) {
                if ("visibilitychange" === e.type)
                    for (let e of c) e();
                isFinite(d) || (d = "visibilitychange" === e.type ? e.timeStamp : 0, removeEventListener("prerenderingchange", I, !0))
            }
        },
        p = function() {
            let e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            if (e && (d = 1 / 0), d < 0) {
                let e = l();
                d = (document.prerendering ? void 0 : globalThis.performance.getEntriesByType("visibility-state").find(t => "hidden" === t.name && t.startTime >= e)?.startTime) ?? u(), addEventListener("visibilitychange", I, !0), addEventListener("prerenderingchange", I, !0), a(() => {
                    setTimeout(() => {
                        d = u()
                    })
                })
            }
            return {
                get firstHiddenTime() {
                    return d
                },
                onHidden(e) {
                    c.add(e)
                }
            }
        },
        f = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : -1,
                n = arguments.length > 2 ? arguments[2] : void 0,
                a = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 0,
                r = arguments.length > 4 ? arguments[4] : void 0,
                o = arguments.length > 5 ? arguments[5] : void 0,
                d = arguments.length > 6 ? arguments[6] : void 0,
                c = s(),
                u = c?.navigationId || 0,
                I = "navigate";
            return n ? I = n : i >= 0 ? I = "back-forward-cache" : c && (document.prerendering || l() > 0 ? I = "prerender" : document.wasDiscarded ? I = "restore" : c.type && (I = c.type.replace(/_/g, "-"))), {
                name: e,
                value: t,
                rating: "good",
                delta: 0,
                entries: [],
                id: `v6-${Date.now()}-${Math.floor(0x82f79cd8fff*Math.random())+1e12}`,
                navigationType: I,
                navigationId: a || u,
                navigationInteractionId: r,
                navigationURL: o || c?.name,
                navigationStartTime: d || 0
            }
        },
        v = new WeakMap;

    function E(e, t) {
        let n = v.get(t);
        return n || (n = new WeakMap, v.set(t, n)), n.get(e) || n.set(e, new t), n.get(e)
    }
    class h {
        h(e) {
            if (e.hadRecentInput) return;
            let t = this.o[0],
                n = this.o.at(-1);
            this.i && t && n && e.startTime - n.startTime < 1e3 && e.startTime - t.startTime < 5e3 ? (this.i += e.value, this.o.push(e)) : (this.i = e.value, this.o = [e]), this.t?.(e)
        }
        constructor() {
            (0, n._)(this, "t", void 0), (0, n._)(this, "i", 0), (0, n._)(this, "o", [])
        }
    }
    let g = function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            try {
                let i = e.filter(e => PerformanceObserver.supportedEntryTypes.includes(e));
                if (i.length > 0) {
                    let e = new PerformanceObserver(e => {
                        queueMicrotask(() => {
                            let n = e.getEntries();
                            i.length > 1 && n.sort((e, t) => e.startTime + e.duration - (t.startTime + t.duration)), t(n)
                        })
                    });
                    for (let t of i) e.observe({
                        type: t,
                        buffered: !0,
                        ...n
                    });
                    return e
                }
            } catch {}
        },
        m = e => globalThis.PerformanceObserver?.supportedEntryTypes.includes("soft-navigation") && "function" == typeof globalThis.PerformanceSoftNavigation?.prototype?.getLargestInteractionContentfulPaint && e && e.reportSoftNavs,
        T = (e, t) => {
            if (e.set(t.navigationId, t), e.size > 2) {
                let t = e.keys().next().value;
                void 0 !== t && e.delete(t)
            }
        },
        _ = e => {
            let t = !1;
            return () => {
                t || (e(), t = !0)
            }
        };
    class P {
        constructor() {
            (0, n._)(this, "l", void 0)
        }
    }
    let R = e => {
            document.prerendering ? addEventListener("prerenderingchange", e, !0) : e()
        },
        C = [1800, 3e3],
        y = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                n = m(t);
            R(() => {
                let s = E(t, P),
                    d = p(),
                    c, u = f("FCP"),
                    I = g(["paint"], e => {
                        for (let t of e) "first-contentful-paint" === t.name && (I.disconnect(), t.startTime < d.firstHiddenTime && (u.value = Math.max(t.startTime - l(), 0), u.entries.push(t), u.navigationId = t.navigationId || u.navigationId, c(!0)))
                    });
                I && (c = r(e, u, C, t.reportAllChanges), a(n => {
                    c = r(e, u = f("FCP", -1, "back-forward-cache", u.navigationId, u.navigationInteractionId, u.navigationURL, i), C, t.reportAllChanges), o(() => {
                        u.value = performance.now() - n.timeStamp, c(!0)
                    })
                })), n && g(["soft-navigation"], n => {
                    n.forEach(n => {
                        s.l && n.navigationId && T(s.l, n), (c = r(e, u = f("FCP", Math.max((n.presentationTime || n.paintTime || 0) - n.startTime, 0), "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime), C, t.reportAllChanges))(!0)
                    })
                }, t)
            })
        },
        S = [.1, .25],
        A = 0,
        L = 1 / 0,
        D = 0,
        N = e => {
            for (let t of e) t.interactionId && (L = Math.min(L, t.interactionId), A = (D = Math.max(D, t.interactionId)) ? (D - L) / 7 + 1 : 0)
        },
        b = () => t ? A : performance.interactionCount ?? 0,
        k = 0;
    class F {
        T() {
            k = b(), this.u.length = 0, this.v.clear()
        }
        M(e) {
            let t = b() - k,
                n = Math.min(this.u.length - 1, Math.floor(t / 50));
            return t && -1 === n && ("soft-navigation" === e || "back-forward-cache" === e) ? {
                _: 8,
                id: -1,
                entries: []
            } : this.u[n]
        }
        h(e) {
            if (this.m?.(e), !e.interactionId && "first-input" !== e.entryType) return;
            let t = this.u.at(-1),
                n = this.v.get(e.interactionId);
            if (n || this.u.length < 10 || e.duration > t._) {
                if (n ? e.duration > n._ ? (n.entries = [e], n._ = e.duration) : e.duration === n._ && e.startTime === n.entries[0].startTime && n.entries.push(e) : (n = {
                        id: e.interactionId,
                        entries: [e],
                        _: e.duration
                    }, this.v.set(n.id, n), this.u.push(n)), this.u.sort((e, t) => t._ - e._), this.u.length > 10)
                    for (let e of this.u.splice(10)) this.v.delete(e.id);
                this.p?.(n)
            }
        }
        constructor() {
            (0, n._)(this, "u", []), (0, n._)(this, "v", new Map), (0, n._)(this, "m", void 0), (0, n._)(this, "p", void 0)
        }
    }
    let $ = e => {
            let t = 1e3 * ("requestIdleCallback" in globalThis),
                n = globalThis.requestIdleCallback || setTimeout,
                i = globalThis.cancelIdleCallback || clearTimeout;
            if ("hidden" === document.visibilityState) e();
            else {
                let a = _(e),
                    r = -1,
                    o = () => {
                        i(r), a()
                    };
                addEventListener("visibilitychange", o, {
                    once: !0,
                    capture: !0
                }), r = n(() => {
                    removeEventListener("visibilitychange", o, {
                        capture: !0
                    }), a()
                }, {
                    timeout: t
                })
            }
        },
        w = [200, 500];
    class x {
        h(e) {
            this.m?.(e)
        }
        constructor() {
            (0, n._)(this, "m", void 0), (0, n._)(this, "l", void 0)
        }
    }
    let V = [2500, 4e3],
        O = [800, 1800],
        U = e => {
            document.prerendering ? R(() => U(e)) : "complete" !== document.readyState ? addEventListener("load", () => U(e), !0) : setTimeout(e)
        };
    e.s(["onCLS", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = p();
        y(_(() => {
            let s, l = f("CLS", 0),
                d = E(t, h),
                c = (n, i, a, o, c) => {
                    l = f("CLS", 0, n, i, a, o, c), d.i = 0, s = r(e, l, S, t.reportAllChanges)
                },
                u = function() {
                    let e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                    d.i > l.value && (l.value = d.i, l.entries = d.o), s(e)
                },
                I = e => {
                    u(!0), c("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime)
                },
                p = e => {
                    for (let t of e) "soft-navigation" !== t.entryType ? d.h(t) : I(t);
                    u()
                },
                v = ["layout-shift"];
            m(t) && v.push("soft-navigation");
            let T = g(v, p);
            T && (s = r(e, l, S, t.reportAllChanges), n.onHidden(() => {
                p(T.takeRecords()), s(!0)
            }), a(() => {
                c("back-forward-cache", l.navigationId, l.navigationInteractionId, l.navigationURL, i), o(s)
            }), setTimeout(s))
        }))
    }, "onFCP", 0, y, "onINP", 0, function(e) {
        let n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
        if (!globalThis.PerformanceEventTiming || !("interactionId" in PerformanceEventTiming.prototype)) return;
        let o = p();
        R(() => {
            "interactionCount" in performance || t || (t = g(["event"], N, {
                durationThreshold: 0
            }));
            let s, l = f("INP"),
                d = E(n, F),
                c = (t, i, a, o, c) => {
                    d.T(), s = r(e, l = f("INP", -1, t, i, a, o, c), w, n.reportAllChanges)
                },
                u = () => {
                    let e = d.M(l.navigationType);
                    e && e._ !== l.value && (l.value = e._, l.entries = e.entries, s())
                },
                I = e => {
                    u(), s(!0), c("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime)
                },
                p = function(e) {
                    let t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    $(() => {
                        for (let t of e) "soft-navigation" !== t.entryType ? d.h(t) : I(t);
                        u(), t && s(!0)
                    })
                },
                v = ["event", "first-input"];
            m(n) && v.push("soft-navigation");
            let h = g(v, p, {
                ...n,
                durationThreshold: n.durationThreshold ?? 40
            });
            s = r(e, l, w, n.reportAllChanges), h && (o.onHidden(() => {
                p(h.takeRecords(), !0)
            }), a(() => {
                c("back-forward-cache", l.navigationId, l.navigationInteractionId, l.navigationURL, i)
            }))
        })
    }, "onLCP", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = !1,
            s = m(t);
        R(() => {
            let d, c = p(),
                u = f("LCP"),
                I = E(t, x),
                v = (i, a, o, s, l) => {
                    d = r(e, u = f("LCP", -1, i, a, o, s, l), V, t.reportAllChanges), n = !1, "soft-navigation" === i && (c = p(!0))
                },
                h = e => {
                    I.l && e.navigationId && T(I.l, e), n || d(!0), v("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime);
                    let t = e.getLargestInteractionContentfulPaint?.();
                    t && m([t])
                },
                m = e => {
                    for (let n of (t.reportAllChanges || s || (e = e.slice(-1)), e)) {
                        if (!n) continue;
                        if ("soft-navigation" === n.entryType) {
                            h(n);
                            continue
                        }
                        let e = 0,
                            t = [],
                            i = n.startTime;
                        if ("largest-contentful-paint" === n.entryType) e = Math.max(n.startTime - l(), 0), I.h(n), t = [n];
                        else if ("interaction-contentful-paint" === n.entryType) {
                            if (!u.navigationId || "interactionId" in n && n.interactionId != u.navigationInteractionId) continue;
                            e = Math.max((i = n.largestContentfulPaint?.renderTime || 0) - n.startTime, 0), n.largestContentfulPaint && (I.h(n.largestContentfulPaint), t = [n.largestContentfulPaint])
                        }
                        i < c.firstHiddenTime && (u.value = e, u.entries = t, d())
                    }
                },
                _ = ["largest-contentful-paint"];
            s && _.push("interaction-contentful-paint", "soft-navigation");
            let P = g(_, m);
            if (P) {
                d = r(e, u, V, t.reportAllChanges);
                let l = ["keydown", "click", "visibilitychange"],
                    c = e => {
                        if (e.isTrusted && !n) {
                            let e = u.id;
                            $(() => {
                                if (!n) {
                                    if (!s)
                                        for (let e of (P.disconnect(), l)) removeEventListener(e, c, {
                                            capture: !0
                                        });
                                    e === u.id && (n = !0, d(!0))
                                }
                            })
                        }
                    };
                for (let e of l) addEventListener(e, c, {
                    capture: !0
                });
                a(a => {
                    v("back-forward-cache", u.navigationId, u.navigationInteractionId, u.navigationURL, i), d = r(e, u, V, t.reportAllChanges), o(() => {
                        u.value = performance.now() - a.timeStamp, n = !0, d(!0)
                    })
                })
            }
        })
    }, "onTTFB", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = m(t),
            o = f("TTFB"),
            d = r(e, o, O, t.reportAllChanges);
        U(() => {
            let c = s();
            if (c) {
                let s = c.responseStart;
                o.value = Math.max(s - l(), 0), o.entries = [c], d(!0), a(() => {
                    (d = r(e, o = f("TTFB", 0, "back-forward-cache", o.navigationId, o.navigationInteractionId, o.navigationURL, i), O, t.reportAllChanges))(!0)
                }), n && g(["soft-navigation"], n => {
                    n.forEach(n => {
                        n.navigationId && ((o = f("TTFB", 0, "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime)).entries = [n], (d = r(e, o, O, t.reportAllChanges))(!0))
                    })
                }, t)
            }
        })
    }])
}]);

//# debugId=fabb6562-3911-7f40-4feb-ca6c61f6e5e9
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0z92j-pzyn12i.js.map