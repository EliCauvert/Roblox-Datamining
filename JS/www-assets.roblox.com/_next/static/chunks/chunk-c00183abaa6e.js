;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d98c09c2-b7a7-78c5-50cc-ef49b27fba01")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 735697, 872199, 891758, 238760, 411083, 998798, 534098, 803878, 609115, 496973, 331721, 74702, 355448, e => {
    "use strict";
    var t, n, i, a, r, o, s, l, d, c, u, I, p, f, v, E, g, h = e.i(245837),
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
                url: `${h.default.apiGatewayUrl}/profile-insights-api/v1/multiProfileInsights`,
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
        y = e.i(358239),
        S = e.i(347330),
        A = ((t = {}).GameDetails = "game_details", t.Profile = "profile", t.Home = "home", t.Games = "games", t.Avatar = "avatar", t.Catalog = "catalog", t.Friends = "friends", t.ItemDetails = "item_details", t.Navigation = "navigation", t.PlaceId = "placeId", t.UserId = "userId", t.ShareLinks = "share_links", t.Chat = "chat", t.GiftCards = "gift_cards", t.NotificationSettings = "notification_settings", t.AccountInfo = "account_info", t.PrivacySettings = "privacy_settings", t.AppPermissionsSettings = "app_permissions_settings", t.ScreentimeSubsettings = "screentime_subsettings", t.BlockedExperiencesSubsettings = "blocked_experiences_subsettings", t.BlockedUsersSubsettings = "blocked_users_subsettings", t.ExperienceChatSubsettings = "experience_chat_subsettings", t.PartySubsettings = "party_subsettings", t.VoiceSubsettings = "voice_subsettings", t.CommunicationSettings = "communication_settings", t.CommunicationSubsettings = "communication_subsettings", t.TradingInventorySubsettings = "trading_inventory_subsettings", t.PrivateServerSubsettings = "private_server_subsettings", t.FriendsContactsSubsettings = "friends_contacts_subsettings", t.VisibilitySubsettings = "visibility_subsettings", t.ParentalControls = "parental_controls", t.SpendingSettings = "spending_settings", t.RobuxSettings = "robux_settings", t.Group = "group", t.ExternalWebUrl = "external_web_link", t.SecurityAlert = "security_alert", t.Fae = "fae", t.Messages = "messages", t.BuyRobux = "buy_robux", t.CurrencyTransfer = "currency_transfer", t.ProfileCard = "profile_card", t.AmpWizard = "amp_wizard", t.SupportCenter = "support_center", t.PlusUpsell = "plus_upsell", t.PlusReferralDashboard = "plus_referral_dashboard", t.PlusOnboarding = "plus_onboarding", t.PlusSubscribe = "plus_subscribe", t.PlusWebview = "plus_webview", t.AcceptGift = "accept_gift", t.Moments = "moments", t.Campaign = "campaign", t.Takeover = "takeover", t),
        D = ((n = {}).Asset = "Asset", n.Bundle = "Bundle", n.Look = "Look", n);
    let L = {
            Fae: "TriggerAgeVerifyRecourse"
        },
        k = {
            Fae: "social/Upsells"
        },
        N = {
            Asset: "/catalog",
            Bundle: "/bundles",
            Look: "/looks"
        },
        b = {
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
        F = {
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
        $ = (e, t, n) => ({
            type: "linkResolved",
            context: "deepLink",
            params: {
                linkType: n,
                linkStatus: e,
                linkId: t
            }
        }),
        w = {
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
        x = (e, t, n) => ({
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
    e.s(["AmpFeatureName", 0, L, "AmpNamespace", 0, k, "CounterEvents", 0, w, "DeepLinkNavigationMap", 0, b, "ItemType", () => D, "ItemTypePathMap", 0, N, "PathPart", () => A, "UrlPart", 0, F, "buildDeepLinkLaunchGameEvent", 0, x, "buildResolveLinkEvent", 0, $], 872199);
    var V = ((i = V || {}).PROFILE_SHARE = "ProfileShare", i.QR_CODE = "QrCode", i),
        U = ((a = U || {}).AVATAR_ITEM_DETAILS = "AvatarItemDetails", a.AVATAR_ITEM_AFFILIATE = "AvatarItemAffiliate", a.CONTENT_POST = "ContentPost", a.EXPERIENCE_INVITE = "ExperienceInvite", a.EXPERIENCE_AFFILIATE = "ExperienceAffiliate", a.FRIEND_INVITE = "FriendInvite", a.NOTIFICATION_EXPERIENCE_INVITE = "NotificationExperienceInvite", a.PROFILE = "Profile", a.SCREENSHOT_INVITE = "ScreenshotInvite", a.SERVER = "Server", a.EXPERIENCE_DETAILS = "ExperienceDetails", a.EXPERIENCE_EVENT = "ExperienceEvent", a),
        O = ((r = O || {}).EXPERIENCE_V2 = "ExperienceV2", r.USER_TRUSTED_CONNECTION = "UserTrustedConnection", r.STUDIO_TRUSTED_CONNECTION = "StudioTrustedConnection", r.MOMENTS = "Moments", r.SCHOOL_INVITE = "SchoolInvite", r.REFERRAL = "Referral", r.LANDING_PAGE = "LandingPage", r);
    e.s(["ShareLinksType", () => U, "ShareLinksTypeV2", () => O], 891758);
    var M = ((o = M || {}).VALID = "Valid", o.EXPIRED = "Expired", o.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", o);
    e.s(["default", 0, M], 238760);
    var X = ((s = X || {}).VALID = "Valid", s.EXPIRED = "Expired", s.CONSUMED = "Consumed", s.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", s.INVALID = "Invalid", s);
    e.s(["default", 0, X], 411083);
    var G = ((l = G || {}).VALID = "Valid", l.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", l.INVALID = "Invalid", l);
    e.s(["default", 0, G], 998798);
    var z = ((d = z || {}).VALID = "Valid", d.EXPIRED = "Expired", d.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", d),
        B = ((c = B || {}).INVALID = "Invalid", c.VALID = "Valid", c.EXPIRED = "Expired", c);
    e.s(["default", 0, B], 534098);
    var H = ((u = H || {}).INVALID = "Invalid", u.EXPIRED = "Expired", u.VALID = "Valid", u);
    e.s(["default", 0, H], 803878);
    var q = ((I = q || {}).Zendesk = "zendesk", I),
        W = ((p = W || {}).INVALID = "Invalid", p.EXPIRED = "Expired", p.VALID = "Valid", p);
    e.s(["default", 0, W], 609115);
    var j = ((f = j || {}).INVALID = "Invalid", f.VALID = "Valid", f);
    e.s(["default", 0, j], 496973);
    var Q = ((v = Q || {}).INVALID = "Invalid", v.EXPIRED = "Expired", v.VALID = "Valid", v);
    e.s(["default", 0, Q], 331721);
    var Z = ((E = Z || {}).INVALID = "Invalid", E.VALID = "Valid", E);
    e.s(["default", 0, Z], 74702);
    var K = ((g = K || {})[g.INVALID = 0] = "INVALID", g[g.PROFILE = 1] = "PROFILE", g[g.HOME = 2] = "HOME", g);
    let J = (e, t, n, i, a, r, o) => ({
            rootPlaceId: e,
            placeId: t,
            gameInstanceId: n,
            playerId: i,
            privateServerLinkCode: a,
            referredByPlayerId: r,
            joinData: o
        }),
        Y = (e, t) => {
            let [n, i] = e.split("?"), a = new URLSearchParams(i);
            return t && (t.launchData && "" !== t.launchData && a.append("launchData", t.launchData), t.experienceEventId && "" !== t.experienceEventId && a.append("eventId", t.experienceEventId)), `${n}?${a.toString()}`
        },
        ee = async e => {
            let t;
            try {
                await Promise.race([e(), new Promise(e => {
                    t = setTimeout(e, 5e3)
                })])
            } catch {} finally {
                clearTimeout(t)
            }
        }, et = e => {
            let {
                userId: t
            } = e.params;
            return t && (window.location.href = `/games/start?userId=${t}`), Promise.resolve(!!t)
        }, en = e => {
            let {
                groupId: t
            } = e.params;
            return t && (window.location.href = `/groups/${t}`), Promise.resolve(!!t)
        }, ei = /\/(\w+)/g, ea = /(\w+)=([^&=]+)/g, er = e => {
            let t = [],
                n = {},
                i = ei.exec(e);
            for (; null != i;) t.push(i[1]), i = ei.exec(e);
            let a = ea.exec(e);
            for (; null != a;) {
                let [, t, i] = a;
                n[t] = i, a = ea.exec(e)
            }
            return {
                path: t,
                params: n,
                url: e
            }
        };
    e.s(["createDeepLinkNavigator", 0, e => {
        let t = {
            [A.Navigation]: t => ((e, t) => {
                let n, {
                        path: i,
                        params: a
                    } = t,
                    r = i[1];
                if (b[r])
                    for (let [e, t] of(n = b[r], Object.entries(a))) n = n.replace(`{${e}}`, t);
                else if (r === A.ItemDetails.valueOf() && a.itemType && a.itemId) n = `${N[a.itemType]}/${a.itemId}`;
                else if (r === A.GameDetails && a.gameId) return e.getPlaceIdFromUniverseId(a.gameId).then(e => !!e && (window.location.href = `${F.Games}/${e}`, !0)).catch(() => !1);
                else if (r === A.Profile || r === A.ProfileCard) a.userId ? n = `${F.Users}/${a.userId}${F.Profile}` : a.groupId && (n = `${F.Groups}/${a.groupId}`);
                else if (r === A.GiftCards) n = F.GiftCards;
                else if (r === A.ShareLinks) {
                    if ("v2" === a.v && void 0 !== a.code) {
                        let n = a.code || "";
                        return e.resolveShareLinksV2(a.code).then(async i => {
                            if ("Referral" === i.data.linkType) {
                                let t = i.data.status,
                                    a = $(t, n, O.REFERRAL);
                                e.sendEvent(a.type, a.context, a.params), "Valid" !== t && e.fireCounter(w.RobloxPlusReferralResolutionFailed);
                                let r = i.data.targetId ? `&referrerId=${i.data.targetId}` : "",
                                    o = "Valid" === t ? `referralCode=${n}${r}` : `referralStatus=${t}`;
                                return window.location.href = `${F.Plus}?ctx=plus_referral&${o}`, !0
                            }
                            if ("LandingPage" === i.data.linkType) {
                                let t = $(i.data.status, n, O.LANDING_PAGE);
                                e.sendEvent(t.type, t.context, t.params);
                                let a = "string" == typeof i.data.targetId ? i.data.targetId.toLowerCase() : "",
                                    r = "" !== a && "." !== a && ".." !== a && !/[/\\]/.test(a);
                                if ("Valid" === i.data.status && r || e.fireCounter(w.LandingPageResolutionFailed), !r) return !1;
                                let o = "Valid" === i.data.status ? `?referrerCode=${n}` : "",
                                    s = `${F.Spotlight}/${encodeURIComponent(a)}${o}`,
                                    l = e.getDeviceMeta();
                                if (null != l && (!l.isDesktop || (0, y.isIos13Ipad)()) && null != (0, S.getCurrentUser)()) {
                                    let e = "Valid" === i.data.status ? `&referrerCode=${n}` : "",
                                        t = `roblox://navigation/takeover?page=${encodeURIComponent(a)}${e}`,
                                        r = `${window.location.origin}${s}${o?"&skipAppRedirect=1":"?skipAppRedirect=1"}`,
                                        l = C.UrlSearchParams.new([
                                            ["pid", "sharelinkv2"],
                                            ["is_retargeting", "false"],
                                            ["af_dp", t],
                                            ["af_web_dp", r],
                                            ["af_force_deeplink", "true"]
                                        ]);
                                    window.location.href = `https://ro.blox.com/Ebh5?${l.toString()}`
                                } else window.location.href = s;
                                return !0
                            }
                            if ("Invalid" === i.data.status) return !1;
                            let r = $(i.data.status, n, O.EXPERIENCE_V2);
                            if (e.sendEvent(r.type, r.context, r.params), "Experience" === i.data.linkType && i.data.targetId) {
                                let t = i.data.customData || "{}";
                                await ee(() => e.launchGame(J(i.data.targetId, i.data.targetId, void 0, void 0, void 0, void 0, {
                                    launchData: t
                                }), x(i.data.targetId, n, i.data.status))), window.location.href = `${F.Games}/${i.data.targetId}`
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
                                let a = "UserTrustedConnection" === i.data.linkType ? O.USER_TRUSTED_CONNECTION : O.STUDIO_TRUSTED_CONNECTION,
                                    r = $(i.data.status, n, a);
                                e.sendEvent(r.type, r.context, r.params), a === O.USER_TRUSTED_CONNECTION && (window.location.href = t.url), window.location.href = `${F.Users}/${i.data.targetId}${F.Profile}?trustedFriendLinkCode=${n}`
                            } else if ("Moments" === i.data.linkType && i.data.targetId) {
                                let a = $(i.data.status, n, O.MOMENTS);
                                e.sendEvent(a.type, a.context, a.params), window.location.href = t.url
                            } else if ("SchoolInvite" === i.data.linkType) {
                                let a = $(i.data.status, n, O.SCHOOL_INVITE);
                                if (e.sendEvent(a.type, a.context, a.params), "Valid" !== i.data.status) return e.fireCounter(w.SchoolInviteResolutionFailed), !1;
                                e.startDeepLinkFlow(t.url) || (window.location.href = t.url)
                            }
                            return !0
                        }).catch(() => !1)
                    }
                    switch (a.type) {
                        case U.EXPERIENCE_INVITE:
                            if (null != a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, U.EXPERIENCE_INVITE).then(async n => {
                                    let i = n?.data?.experienceInviteData;
                                    if (i?.placeId == null) return !1;
                                    let r = $(i.status, t, U.EXPERIENCE_INVITE);
                                    return (e.sendEvent(r.type, r.context, r.params), i.status === M.VALID && i.instanceId) ? (await ee(() => e.launchGame(J(i.placeId, i.placeId, i.instanceId, void 0, void 0, i.inviterId), x(i.placeId.toString(), t, i.status))), window.location.href = `${F.Games}/${i.placeId}`, !0) : (i.status === M.EXPIRED || i.status === M.INVITER_NOT_IN_EXPERIENCE) && (window.localStorage.setItem("ref_info", (0, R.stringToBase64)(_.serialize({
                                        [i.placeId.toString()]: i.inviterId.toString()
                                    }).value)), window.location.href = `${F.Games}/${i.placeId}?experienceInviteLinkId=${a.code}&experienceInviteStatus=${i.status}`, !0)
                                }).catch(() => (e.fireCounter(w.InviteResolutionFailed), !1))
                            }
                            break;
                        case U.NOTIFICATION_EXPERIENCE_INVITE:
                            if (a.code) return e.resolveShareLinks(a.code, U.NOTIFICATION_EXPERIENCE_INVITE).then(t => {
                                let n = t?.data?.notificationExperienceInviteData;
                                if (n?.placeId) {
                                    let t = n.instanceId && n.status === M.VALID,
                                        i = `${F.ExperienceLauncher}placeId=${n.placeId}${n.launchData?`&launchData=${encodeURIComponent(encodeURIComponent(n.launchData))}`:""}${t?`&gameInstanceId=${n.instanceId}`:""}${n.inviterId?`&referredByPlayerId=${n.inviterId}`:""}`;
                                    return !1 !== e.startGameWithDeepLinkUrl(i, n.placeId)
                                }
                                return !1
                            }).catch(() => (e.fireCounter(w.NotificationInviteResolutionFailed), !1));
                            break;
                        case U.FRIEND_INVITE:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, U.FRIEND_INVITE).then(n => {
                                    let i = n?.data?.friendInviteData;
                                    if (i?.senderUserId == null) return !1;
                                    let a = $(i.status, t, U.FRIEND_INVITE);
                                    return e.sendEvent(a.type, a.context, a.params), (i.status === X.VALID || i.status === X.CONSUMED || i.status === X.EXPIRED) && (window.location.href = `${F.Users}/${i.senderUserId}${F.Profile}`, !0)
                                }).catch(() => (e.fireCounter(w.FriendRequestResolutionFailed), !1))
                            }
                            break;
                        case U.PROFILE:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, U.PROFILE).then(n => {
                                    let i = n?.data?.profileLinkResolutionResponseData;
                                    if (i?.userId == null) return !1;
                                    let a = $(i.status, t, U.PROFILE);
                                    if (e.sendEvent(a.type, a.context, a.params), i.status === G.VALID) {
                                        let t = (e => {
                                            switch (e?.toLowerCase()) {
                                                case V.PROFILE_SHARE.toLowerCase():
                                                    return V.PROFILE_SHARE;
                                                case V.QR_CODE.toLowerCase():
                                                default:
                                                    return V.QR_CODE
                                            }
                                        })(e.getQueryParam("source"));
                                        return window.location.href = `${F.Users}/${i.userId}${F.Profile}?friendshipSourceType=${t}`, !0
                                    }
                                    return !1
                                }).catch(() => (e.fireCounter(w.ProfileShareResolutionFailed), !1))
                            }
                            break;
                        case U.SCREENSHOT_INVITE:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, U.SCREENSHOT_INVITE).then(n => {
                                    let i = n?.data?.screenshotInviteData;
                                    if (i?.placeId == null || ![z.EXPIRED, z.INVITER_NOT_IN_EXPERIENCE, z.VALID].includes(i.status)) return !1;
                                    let r = $(i.status, t, U.SCREENSHOT_INVITE);
                                    if (e.sendEvent(r.type, r.context, r.params), i.status === z.EXPIRED || i.status === z.INVITER_NOT_IN_EXPERIENCE) return window.location.href = `${F.Games}/${i.placeId}?experienceInviteLinkId=${a.code}&experienceInviteStatus=${i.status}`, !0;
                                    let o = `${F.ExperienceLauncher}placeId=${i.placeId}`;
                                    return i.launchData && (o += `&launchData=${encodeURIComponent(encodeURIComponent(i.launchData))}`), i.instanceId && (o += `&gameInstanceId=${i.instanceId}`), !1 !== e.startGameWithDeepLinkUrl(o, i.placeId)
                                }).catch(() => (e.fireCounter(w.ScreenshotInviteShareResolutionFailed), !1))
                            }
                            break;
                        case U.SERVER:
                            if (a.code) {
                                let {
                                    code: t
                                } = a;
                                return e.resolveShareLinks(a.code, U.SERVER).then(n => {
                                    let i = n?.data?.privateServerInviteData;
                                    return i?.universeId != null && !![B.VALID, B.EXPIRED].includes(i.status) && (e.getPlaceIdFromUniverseId(i.universeId.toString()).then(n => {
                                        if (!n) return !1;
                                        let a = $(i.status, t, U.SERVER);
                                        return e.sendEvent(a.type, a.context, a.params), window.location.href = `${F.Games}/${n}?privateServerLinkCode=${i.linkCode}`, !0
                                    }).catch(() => !1), !0)
                                }).catch(() => (e.fireCounter(w.PrivateServerLinkResolutionFailed), !1))
                            }
                            break;
                        case U.EXPERIENCE_AFFILIATE: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, U.EXPERIENCE_AFFILIATE).then(n => {
                                let i = n?.data?.experienceAffiliateData;
                                if (i?.status !== j.VALID) return !1;
                                if (i?.universeId == null) {
                                    let n = $(i.status, t, U.EXPERIENCE_AFFILIATE);
                                    if (e.sendEvent(n.type, n.context, n.params), i.fallbackType === K.PROFILE && i.fallbackId) window.location.href = `${F.Users}/${i.fallbackId}${F.Profile}`;
                                    else {
                                        let e = `${window.location.protocol}/${window.location.hostname}${window.location.pathname}?type=${U.EXPERIENCE_AFFILIATE}&code=${a.code}`;
                                        window.location.href = `/?referralUrl=${encodeURIComponent(e)}`
                                    }
                                    return !0
                                }
                                return e.getPlaceIdFromUniverseId(i.universeId.toString()).then(n => {
                                    if (!n) return !1;
                                    let r = $(i.status, t, U.EXPERIENCE_AFFILIATE);
                                    e.sendEvent(r.type, r.context, r.params);
                                    let o = `${window.location.protocol}//${window.location.hostname}${window.location.pathname}?type=${U.EXPERIENCE_AFFILIATE}&code=${a.code}`,
                                        s = `${F.Games}/${n}?shareLinkSourceType=${U.EXPERIENCE_AFFILIATE}&referralUrl=${encodeURIComponent(o)}`;
                                    return s = Y(s, i.joinData), window.location.href = s, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(w.ExperienceDetailsResolutionFailed), !1))
                        }
                        case U.EXPERIENCE_DETAILS: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, U.EXPERIENCE_DETAILS).then(n => {
                                let i = n?.data?.experienceDetailsInviteData;
                                return i?.universeId != null && i.status === H.VALID && e.getPlaceIdFromUniverseId(i.universeId.toString()).then(n => {
                                    if (!n) return !1;
                                    let a = $(i.status, t, U.EXPERIENCE_DETAILS);
                                    return e.sendEvent(a.type, a.context, a.params), window.location.href = `${F.Games}/${n}?shareLinkSourceType=${U.EXPERIENCE_DETAILS}`, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(w.ExperienceDetailsResolutionFailed), !1))
                        }
                        case U.AVATAR_ITEM_DETAILS:
                        case U.AVATAR_ITEM_AFFILIATE: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a, n = a.type === U.AVATAR_ITEM_AFFILIATE ? U.AVATAR_ITEM_AFFILIATE : U.AVATAR_ITEM_DETAILS;
                            return e.resolveShareLinks(a.code, n).then(i => {
                                let r = i?.data?.avatarItemDetailsData;
                                if (r?.itemId == null || "" === r.itemId || "0" === r.itemId || !(r.itemType in F) || r.status !== W.VALID) return !1;
                                let o = r.itemType,
                                    s = $(r.status, t, n);
                                return e.sendEvent(s.type, s.context, s.params), window.location.href = `${F[o]}/${r.itemId}?pid=share&is_retargeting=false&deep_link_value=${a.code}`, !0
                            }).catch(() => (e.fireCounter(n === U.AVATAR_ITEM_AFFILIATE ? w.AvatarItemAffiliateResolutionFailed : w.AvatarItemDetailsResolutionFailed), !1))
                        }
                        case U.CONTENT_POST: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, U.CONTENT_POST).then(n => {
                                let i = n?.data?.contentPostData;
                                if (!i || i.status !== Q.VALID) return !1;
                                let a = $(i.status, t, U.CONTENT_POST);
                                return e.sendEvent(a.type, a.context, a.params), window.location.href = `${F.AppLauncher}${F.ContentPost}?userId=${i.postCreatorId}&postId=${i.postId}`, window.location.href = `${F.Users}/${i.postCreatorId}${F.Profile}`, !0
                            }).catch(() => (e.fireCounter(w.ContentPostResolutionFailed), !1))
                        }
                        case U.EXPERIENCE_EVENT: {
                            if (!a.code) break;
                            let {
                                code: t
                            } = a;
                            return e.resolveShareLinks(a.code, U.EXPERIENCE_EVENT).then(n => {
                                let i = n?.data?.experienceEventData;
                                if (i?.universeId == null || !i.placeId || i.status !== Z.VALID) return !1;
                                let a = $(i.status, t, U.EXPERIENCE_EVENT);
                                e.sendEvent(a.type, a.context, a.params);
                                let r = `${F.ExperienceLauncher}placeId=${i.placeId}`;
                                return r = Y(r, i.joinData), !1 !== e.startGameWithDeepLinkUrl(r, i.placeId)
                            }).catch(() => (e.fireCounter(w.ExperienceEventResolutionFailed), !1))
                        }
                    }
                } else if (r === A.Chat && a.userId) return e.startChat(a.userId), Promise.resolve(!0);
                else if (r === A.ExternalWebUrl) {
                    let t;
                    if (a.domain === q.Zendesk) {
                        let {
                            articleId: n,
                            locale: i
                        } = a;
                        (t = e.getHelpDeskUrl(i, n)) && window.open(t, "_blank")
                    }
                    return Promise.resolve(!!t)
                } else if (r === A.Avatar) n = Object.keys(a).length ? t.url : F.Avatar;
                else if (r === A.Group) a.groupId && (n = a.forumCategoryId && a.forumPostId && a.forumCommentId ? `${F.Groups}/${a.groupId}#!/forums/category-${a.forumCategoryId}/post/post-${a.forumPostId}/comment/${a.forumCommentId}` : `${F.Groups}/${a.groupId}`);
                else if (r === A.SupportCenter) n = a.universeId && a.ticketId ? `${F.SupportCenter}#!/tickets/${a.universeId}/${a.ticketId}` : F.SupportCenter;
                else if (r === A.SecurityAlert) n = a.payload && a.username ? `${F.SecurityAlert}?payload=${a.payload}&username=${a.username}` : `${F.SecurityAlert}?payload=null&username=`;
                else if (r === A.Fae) {
                    let t = e.startAccessManagementUpsell({
                        featureName: L.Fae,
                        namespace: k.Fae
                    });
                    return t ? t.then(() => !0).catch(() => !1) : Promise.resolve(!1)
                } else if (r === A.CurrencyTransfer) {
                    let i = a.transferrequestid ?? a.transferRequestId ?? a.transferrequestId,
                        r = (a.direction ?? a.Direction)?.toLowerCase(),
                        o = a.userid ?? a.userId,
                        s = a.transferorigination ?? a.transferOrigination;
                    if (i || "send" === r && o && s) {
                        let i = e.getDeviceMeta();
                        if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        n = t.url
                    }
                } else if (r === A.AcceptGift) {
                    if (a.giftId) {
                        let i = e.getDeviceMeta();
                        if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        n = t.url
                    }
                } else if (r === A.Moments || r === A.Campaign) {
                    let i = e.getDeviceMeta();
                    if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                    n = t.url
                } else if (r === A.Takeover) {
                    if (a.page) {
                        let i = e.getDeviceMeta();
                        if (i?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        n = t.url
                    }
                } else if (r === A.AmpWizard) n = t.url;
                else if (r === A.PlusUpsell) n = t.url;
                else if (r === A.PlusReferralDashboard) n = t.url;
                else if (r === A.PlusOnboarding) n = t.url;
                else if (r === A.PlusSubscribe) {
                    let e = C.UrlSearchParams.new([..."PlusReferralLandingSheet" === a.surface ? [
                        ["ctx", "plus_referral"]
                    ] : [], ...a.referrer_id ? [
                        ["referrerId", a.referrer_id]
                    ] : []]).toString();
                    n = e ? `${F.Plus}?${e}` : F.Plus
                }
                return n ? window.location.href = n : e.fireCounter(w.NavigationFailed), Promise.resolve(!!n)
            })(e, t),
            [A.PlaceId]: t => ((e, t) => {
                let {
                    params: n
                } = t;
                if (!n.placeId) return Promise.resolve(!1);
                if (n.linkCode) return window.location.href = `${F.Games}/${n.placeId}?privateServerLinkCode=${n.linkCode}`, Promise.resolve(!0);
                if (n.accessCode) return window.location.href = `${F.GameStart}?placeId=${n.placeId}&accessCode=${n.accessCode}`, Promise.resolve(!0);
                if (n.launchData) {
                    let t = `${F.ExperienceLauncher}placeId=${n.placeId}${n.launchData?`&launchData=${n.launchData}`:""}`,
                        i = Number(n.placeId);
                    return Promise.resolve(!1 !== e.startGameWithDeepLinkUrl(t, i))
                }
                return Promise.resolve(!1 !== e.joinMultiplayerGame((0, P.parseFloat)(n.placeId) ?? NaN))
            })(e, t),
            [A.UserId]: et,
            [A.Group]: en
        };
        return {
            navigateToDeepLink: n => {
                if (e.getDeviceMeta()?.isIosApp && e.navigateToHybridFeature) return e.navigateToHybridFeature({
                    feature: "DeepLink",
                    deepLinkUrlPath: n
                }), Promise.resolve(!0);
                if (e.getDeviceMeta()?.isInApp) return window.location.href = n, Promise.resolve(!0);
                let i = er(n),
                    a = t[i.path[0]];
                return a ? a(i) : Promise.resolve(!1)
            }
        }
    }, "parseDeepLink", 0, er], 355448)
}, 958663, e => {
    "use strict";
    let t = null;
    e.s(["getDeepLinkNavigator", 0, () => t, "setDeepLinkNavigator", 0, e => {
        t = e
    }])
}, 817396, e => {
    "use strict";
    e.s(["getHelpDeskUrl", 0, (e, t, n) => {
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
    }])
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
    class g {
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
    let h = function(e, t) {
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
                    I = h(["paint"], e => {
                        for (let t of e) "first-contentful-paint" === t.name && (I.disconnect(), t.startTime < d.firstHiddenTime && (u.value = Math.max(t.startTime - l(), 0), u.entries.push(t), u.navigationId = t.navigationId || u.navigationId, c(!0)))
                    });
                I && (c = r(e, u, C, t.reportAllChanges), a(n => {
                    c = r(e, u = f("FCP", -1, "back-forward-cache", u.navigationId, u.navigationInteractionId, u.navigationURL, i), C, t.reportAllChanges), o(() => {
                        u.value = performance.now() - n.timeStamp, c(!0)
                    })
                })), n && h(["soft-navigation"], n => {
                    n.forEach(n => {
                        s.l && n.navigationId && T(s.l, n), (c = r(e, u = f("FCP", Math.max((n.presentationTime || n.paintTime || 0) - n.startTime, 0), "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime), C, t.reportAllChanges))(!0)
                    })
                }, t)
            })
        },
        S = [.1, .25],
        A = 0,
        D = 1 / 0,
        L = 0,
        k = e => {
            for (let t of e) t.interactionId && (D = Math.min(D, t.interactionId), A = (L = Math.max(L, t.interactionId)) ? (L - D) / 7 + 1 : 0)
        },
        N = () => t ? A : performance.interactionCount ?? 0,
        b = 0;
    class F {
        T() {
            b = N(), this.u.length = 0, this.v.clear()
        }
        M(e) {
            let t = N() - b,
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
        U = [800, 1800],
        O = e => {
            document.prerendering ? R(() => O(e)) : "complete" !== document.readyState ? addEventListener("load", () => O(e), !0) : setTimeout(e)
        };
    e.s(["onCLS", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = p();
        y(_(() => {
            let s, l = f("CLS", 0),
                d = E(t, g),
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
            let T = h(v, p);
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
            "interactionCount" in performance || t || (t = h(["event"], k, {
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
            let g = h(v, p, {
                ...n,
                durationThreshold: n.durationThreshold ?? 40
            });
            s = r(e, l, w, n.reportAllChanges), g && (o.onHidden(() => {
                p(g.takeRecords(), !0)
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
                g = e => {
                    I.l && e.navigationId && T(I.l, e), n || d(!0), v("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime);
                    let t = e.getLargestInteractionContentfulPaint?.();
                    t && m([t])
                },
                m = e => {
                    for (let n of (t.reportAllChanges || s || (e = e.slice(-1)), e)) {
                        if (!n) continue;
                        if ("soft-navigation" === n.entryType) {
                            g(n);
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
            let P = h(_, m);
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
            d = r(e, o, U, t.reportAllChanges);
        O(() => {
            let c = s();
            if (c) {
                let s = c.responseStart;
                o.value = Math.max(s - l(), 0), o.entries = [c], d(!0), a(() => {
                    (d = r(e, o = f("TTFB", 0, "back-forward-cache", o.navigationId, o.navigationInteractionId, o.navigationURL, i), U, t.reportAllChanges))(!0)
                }), n && h(["soft-navigation"], n => {
                    n.forEach(n => {
                        n.navigationId && ((o = f("TTFB", 0, "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime)).entries = [n], (d = r(e, o, U, t.reportAllChanges))(!0))
                    })
                }, t)
            }
        })
    }])
}]);

//# debugId=d98c09c2-b7a7-78c5-50cc-ef49b27fba01
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/06~wh9mo9j4of.js.map