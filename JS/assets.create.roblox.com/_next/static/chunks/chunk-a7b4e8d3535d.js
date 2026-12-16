;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "39d99f17-d447-88a5-1ec1-6861885a8dd9")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 920474, a => {
        var b, c, d, e = ((b = {})[b.Unknown = -1] = "Unknown", b[b.Init = 0] = "Init", b[b.ArchivedExperience = 1] = "ArchivedExperience", b[b.PlayabilityChanged = 2] = "PlayabilityChanged", b[b.NotificationStringCreated = 3] = "NotificationStringCreated", b[b.NotificationStringDeleted = 4] = "NotificationStringDeleted", b[b.NotificationStringUpdated = 5] = "NotificationStringUpdated", b[b.AvatarSettingsAvatarType = 6] = "AvatarSettingsAvatarType", b[b.AvatarSettingsAnimation = 7] = "AvatarSettingsAnimation", b[b.AvatarSettingsCollision = 8] = "AvatarSettingsCollision", b[b.AvatarSettingsScaleHeight = 9] = "AvatarSettingsScaleHeight", b[b.AvatarSettingsScaleWidth = 10] = "AvatarSettingsScaleWidth", b[b.AvatarSettingsScaleHead = 11] = "AvatarSettingsScaleHead", b[b.AvatarSettingsScaleBodyType = 12] = "AvatarSettingsScaleBodyType", b[b.AvatarSettingsScaleProportions = 13] = "AvatarSettingsScaleProportions", b[b.AvatarSettingsBodyParts = 14] = "AvatarSettingsBodyParts", b[b.AvatarSettingsClothing = 15] = "AvatarSettingsClothing", b[b.ExperienceName = 16] = "ExperienceName", b[b.ExperienceDescription = 17] = "ExperienceDescription", b[b.ExperienceGenre = 18] = "ExperienceGenre", b[b.SecuritySettingsHTTPRequests = 19] = "SecuritySettingsHTTPRequests", b[b.SecuritySettingsStudioAccessToAPI = 20] = "SecuritySettingsStudioAccessToAPI", b[b.SecuritySettingsThirdPartySales = 21] = "SecuritySettingsThirdPartySales", b[b.SecuritySettingsThirdPartyTeleports = 22] = "SecuritySettingsThirdPartyTeleports", b[b.ExperienceShutDown = 23] = "ExperienceShutDown", b[b.SocialLinksAdded = 24] = "SocialLinksAdded", b[b.SocialLinksRemoved = 25] = "SocialLinksRemoved", b[b.SocialLinksUpdated = 26] = "SocialLinksUpdated", b[b.SpatialVoice = 27] = "SpatialVoice", b[b.WorldSettingsWorkSpaceGravity = 28] = "WorldSettingsWorkSpaceGravity", b[b.WorldSettingsJumpHeight = 29] = "WorldSettingsJumpHeight", b[b.WorldSettingsJumpPower = 30] = "WorldSettingsJumpPower", b[b.WorldSettingsWalkSpeed = 31] = "WorldSettingsWalkSpeed", b[b.WorldSettingsMaxSlopeAngle = 32] = "WorldSettingsMaxSlopeAngle", b[b.SentUpdate = 33] = "SentUpdate", b[b.SupportedLanguages = 34] = "SupportedLanguages", b[b.AutoTranslationExperienceInformation = 35] = "AutoTranslationExperienceInformation", b[b.AutoTranslationExperienceStringsAndProducts = 36] = "AutoTranslationExperienceStringsAndProducts", b[b.LocalizationSettingsAutomaticTextCapture = 37] = "LocalizationSettingsAutomaticTextCapture", b[b.LocalizationSettingsUserTranslatedContent = 38] = "LocalizationSettingsUserTranslatedContent", b[b.ClearUnmodifiedAutoCaptureEntries = 39] = "ClearUnmodifiedAutoCaptureEntries", b[b.AnalyticsReport = 40] = "AnalyticsReport", b[b.TranslationIconAdded = 41] = "TranslationIconAdded", b[b.TranslationIconDeleted = 42] = "TranslationIconDeleted", b[b.TranslationExperienceName = 43] = "TranslationExperienceName", b[b.TranslationExperienceDescription = 44] = "TranslationExperienceDescription", b[b.TranslationThumbnailAltText = 45] = "TranslationThumbnailAltText", b[b.TranslationThumbnailAdded = 46] = "TranslationThumbnailAdded", b[b.TranslationThumbnailDeleted = 47] = "TranslationThumbnailDeleted", b[b.TranslationThumbnailOrder = 48] = "TranslationThumbnailOrder", b[b.TranslationStringAdded = 49] = "TranslationStringAdded", b[b.TranslationStringDeleted = 50] = "TranslationStringDeleted", b[b.TranslationStringUpdated = 51] = "TranslationStringUpdated", b[b.TranslationBadgeIconDeleted = 52] = "TranslationBadgeIconDeleted", b[b.TranslationBadgeDescription = 53] = "TranslationBadgeDescription", b[b.TranslationBadgeIconAdded = 54] = "TranslationBadgeIconAdded", b[b.TranslationBadgeName = 55] = "TranslationBadgeName", b[b.TranslationDeveloperProductIconDeleted = 56] = "TranslationDeveloperProductIconDeleted", b[b.TranslationDeveloperProductDescription = 57] = "TranslationDeveloperProductDescription", b[b.TranslationDeveloperProductIconAdded = 58] = "TranslationDeveloperProductIconAdded", b[b.TranslationDeveloperProductName = 59] = "TranslationDeveloperProductName", b[b.TranslationGamePassIconDeleted = 60] = "TranslationGamePassIconDeleted", b[b.TranslationGamePassDescription = 61] = "TranslationGamePassDescription", b[b.TranslationGamePassIconAdded = 62] = "TranslationGamePassIconAdded", b[b.TranslationGamePassName = 63] = "TranslationGamePassName", b[b.UserTranslator = 64] = "UserTranslator", b[b.GroupTranslator = 65] = "GroupTranslator", b[b.ExperienceAdvertisement = 66] = "ExperienceAdvertisement", b[b.MonetizationSettingsAccessType = 67] = "MonetizationSettingsAccessType", b[b.MonetizationSettingsRequiresRobux = 68] = "MonetizationSettingsRequiresRobux", b[b.MonetizationSettingsRobuxPrice = 69] = "MonetizationSettingsRobuxPrice", b[b.MonetizationSettingsPlayableDevices = 70] = "MonetizationSettingsPlayableDevices", b[b.MonetizationSettingsAllowPrivateServers = 71] = "MonetizationSettingsAllowPrivateServers", b[b.MonetizationSettingsPrivateServerPrice = 72] = "MonetizationSettingsPrivateServerPrice", b[b.ExperienceSponsor = 73] = "ExperienceSponsor", b[b.BadgeName = 74] = "BadgeName", b[b.BadgeDescription = 75] = "BadgeDescription", b[b.BadgeIcon = 76] = "BadgeIcon", b[b.BadgeCreate = 77] = "BadgeCreate", b[b.DeveloperProductName = 78] = "DeveloperProductName", b[b.DeveloperProductDescription = 79] = "DeveloperProductDescription", b[b.DeveloperProductIcon = 80] = "DeveloperProductIcon", b[b.DeveloperProductPrice = 81] = "DeveloperProductPrice", b[b.DeveloperProductCreate = 82] = "DeveloperProductCreate", b[b.GamePassName = 83] = "GamePassName", b[b.GamePassDescription = 84] = "GamePassDescription", b[b.GamePassIcon = 85] = "GamePassIcon", b[b.GamePassPrice = 86] = "GamePassPrice", b[b.GamePassCreate = 87] = "GamePassCreate", b[b.PermissionsUserAdded = 88] = "PermissionsUserAdded", b[b.PermissionsGroupAdded = 89] = "PermissionsGroupAdded", b[b.PermissionsUserChanged = 90] = "PermissionsUserChanged", b[b.PermissionsUserRemoved = 91] = "PermissionsUserRemoved", b[b.PermissionsGroupChanged = 92] = "PermissionsGroupChanged", b[b.PermissionsGroupRemoved = 93] = "PermissionsGroupRemoved", b[b.TeamCreate = 94] = "TeamCreate", b[b.PlaceIconAutoGenerated = 95] = "PlaceIconAutoGenerated", b[b.PlaceIconChanged = 96] = "PlaceIconChanged", b[b.PlaceIconRemoved = 97] = "PlaceIconRemoved", b[b.PlaceGearGenresOnlyAllowFromExperiencesGenre = 98] = "PlaceGearGenresOnlyAllowFromExperiencesGenre", b[b.PlaceGearGenresAllowAllGearGenres = 99] = "PlaceGearGenresAllowAllGearGenres", b[b.PlaceGearTypes = 100] = "PlaceGearTypes", b[b.PlaceDownloadPermission = 101] = "PlaceDownloadPermission", b[b.PlaceGenre = 102] = "PlaceGenre", b[b.PlaceName = 103] = "PlaceName", b[b.PlaceDescription = 104] = "PlaceDescription", b[b.PlaceMaxVisitorCount = 105] = "PlaceMaxVisitorCount", b[b.PlaceSocialSlotsRobloxOptimized = 106] = "PlaceSocialSlotsRobloxOptimized", b[b.PlaceSocialSlotsDisabled = 107] = "PlaceSocialSlotsDisabled", b[b.PlaceSocialSlotsCustomize = 108] = "PlaceSocialSlotsCustomize", b[b.PlacePermissionsCreatePlaceAPI = 109] = "PlacePermissionsCreatePlaceAPI", b[b.PlacePermissionsSavePlaceAPI = 110] = "PlacePermissionsSavePlaceAPI", b[b.PlaceRevert = 111] = "PlaceRevert", b[b.PlaceShutDown = 112] = "PlaceShutDown", b[b.PlaceRestart = 113] = "PlaceRestart", b[b.PlaceThumbnailAltText = 114] = "PlaceThumbnailAltText", b[b.PlaceThumbnailAdded = 115] = "PlaceThumbnailAdded", b[b.PlaceThumbnailOrder = 116] = "PlaceThumbnailOrder", b[b.PlaceThumbnailDeleted = 117] = "PlaceThumbnailDeleted", b[b.PlaceAdded = 118] = "PlaceAdded", b[b.PlaceRemoved = 119] = "PlaceRemoved", b[b.PlacePublished = 120] = "PlacePublished", b[b.CompletedQuestionnaire = 121] = "CompletedQuestionnaire", b[b.MonetizationSettingsPrivateServerRequiresRobux = 122] = "MonetizationSettingsPrivateServerRequiresRobux", b[b.SecuritySettingsEditableMeshAndTextureAPIAccess = 123] = "SecuritySettingsEditableMeshAndTextureAPIAccess", b[b.PackagePublish = 124] = "PackagePublish", b[b.PackageManualUpdate = 125] = "PackageManualUpdate", b[b.PackageAutoUpdate = 126] = "PackageAutoUpdate", b[b.PackageAutoUpdateToggle = 127] = "PackageAutoUpdateToggle", b[b.RoleCreated = 128] = "RoleCreated", b[b.RoleDeleted = 129] = "RoleDeleted", b[b.RolePermissionsUpdated = 130] = "RolePermissionsUpdated", b[b.RoleNameUpdated = 131] = "RoleNameUpdated", b[b.MemberRemoved = 132] = "MemberRemoved", b[b.MemberInvited = 133] = "MemberInvited", b[b.InviteRevoked = 134] = "InviteRevoked", b[b.MemberJoined = 135] = "MemberJoined", b[b.RoleAssigned = 136] = "RoleAssigned", b[b.RoleUnassigned = 137] = "RoleUnassigned", b[b.GroupIconUpdated = 138] = "GroupIconUpdated", b[b.GroupNameUpdated = 139] = "GroupNameUpdated", b[b.GroupDescriptionUpdated = 140] = "GroupDescriptionUpdated", b[b.GroupSocialLinksUpdated = 141] = "GroupSocialLinksUpdated", b[b.GroupOwnerUpdated = 142] = "GroupOwnerUpdated", b[b.OneTimePayoutSent = 143] = "OneTimePayoutSent", b[b.PayoutsConfigured = 144] = "PayoutsConfigured", b[b.DraftCommit = 145] = "DraftCommit", b[b.ExperiencePermissionsUpdated = 146] = "ExperiencePermissionsUpdated", b[b.ExperienceCreated = 147] = "ExperienceCreated", b[b.AdCreated = 148] = "AdCreated", b[b.PlaceModerated = 149] = "PlaceModerated", b[b.AssetModerated = 150] = "AssetModerated", b[b.EscapeHatchSaveCopyToCloud = 151] = "EscapeHatchSaveCopyToCloud", b[b.RevShareProposalEvent = 152] = "RevShareProposalEvent", b[b.RevShareAllocateUnallocatedEvent = 153] = "RevShareAllocateUnallocatedEvent", b[b.RevShareAcceptEvent = 154] = "RevShareAcceptEvent", b[b.RevShareDeclineEvent = 155] = "RevShareDeclineEvent", b[b.RevShareActivateEvent = 156] = "RevShareActivateEvent", b[b.RevShareCancelEvent = 157] = "RevShareCancelEvent", b),
            f = ((c = {})[c.Universe = 0] = "Universe", c[c.Place = 1] = "Place", c[c.User = 2] = "User", c[c.Badge = 3] = "Badge", c[c.DeveloperProduct = 4] = "DeveloperProduct", c[c.GamePass = 5] = "GamePass", c[c.Group = 6] = "Group", c[c.Robux = 7] = "Robux", c[c.Asset = 8] = "Asset", c),
            g = ((d = {}).ExperienceConfiguration = "Experience Configuration", d.Localization = "Localization", d.Permissions = "Permissions", d.PlaceConfiguration = "Place Configuration", d.PlacePublish = "Place Publish", d.Content = "Content", d);
        let h = new Set([64, 88, 90, 91, 132, 133, 134, 135, 136, 137]);
        a.s(["A", 0, g, "B", 0, {
            "Experience Configuration": "Label.ExperienceConfiguration",
            Localization: "Label.FilterOptionLocalization",
            Permissions: "Label.FilterOptionPermissions",
            "Place Configuration": "Label.FilterOptionPlaceConfiguration",
            "Place Publish": "Label.FilterOptionPlacePublish",
            Content: "Label.FilterOptionContent"
        }, "C", 0, h, "H", 0, e, "I", 0, ["Experience Configuration", "Permissions", "Place Configuration", "Place Publish", "Content"], "q", 0, {
            "Experience Configuration": [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 121, 122, 123, 144, 148, 152, 153, 154, 155, 156, 157],
            Localization: [34, 35, 36, 37, 38, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65],
            Permissions: [88, 89, 90, 91, 92, 93, 94, 146],
            "Place Configuration": [95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 117],
            "Place Publish": [118, 119, 120, 151],
            Content: [147, 149, 150]
        }, "x", 0, f, "z", 0, {
            Private: "Description.ActionPrivate",
            Public: "Description.ActionPublic",
            Friends: "Description.ActionFriendsTitle"
        }])
    }, 582977, 581395, a => {
        var b, c, d = a.i(350703),
            e = a.i(156071),
            f = a.i(415858),
            g = function(a, b) {
                return (g = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function h(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            g(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }

        function i(a, b, c, d) {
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

        function j(a, b) {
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

        function k(a) {
            var b;
            return null == (b = a) ? b : {
                userId: b.userId,
                percentage: b.percentage
            }
        }

        function l(a) {
            if (void 0 !== a) return null === a ? null : {
                userId: a.userId,
                percentage: a.percentage
            }
        }

        function m(a, b) {
            return null == a ? a : {
                payouts: a.payouts.map(k)
            }
        }

        function n(a) {
            var b;
            return null == (b = a) ? b : {
                id: (0, f.u)(b, "id") ? b.id : void 0,
                organizationId: (0, f.u)(b, "organizationId") ? b.organizationId : void 0,
                recipientUserId: (0, f.u)(b, "recipientUserId") ? b.recipientUserId : void 0,
                senderUserId: (0, f.u)(b, "senderUserId") ? b.senderUserId : void 0,
                invitationStatusType: (0, f.u)(b, "invitationStatusType") ? b.invitationStatusType : void 0,
                updatedTime: (0, f.u)(b, "updatedTime") ? new Date(b.updatedTime) : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function o(a, b) {
            return null == a ? a : {
                invitations: a.invitations.map(n),
                pageToken: (0, f.u)(a, "pageToken") ? a.pageToken : void 0
            }
        }

        function p(a) {
            var b, c;
            return null == (b = a) ? b : {
                recipientUserId: b.recipientUserId,
                status: b.status,
                oneTimePayout: (0, f.u)(b, "oneTimePayout") ? null == (c = b.oneTimePayout) ? c : {
                    amount: c.amount,
                    createdAt: new Date(c.createdAt)
                } : void 0
            }
        }

        function q(a, b) {
            return null == a ? a : {
                payouts: a.payouts.map(p)
            }
        }
        var r = {
            Invalid: "Invalid",
            Blue: "Blue",
            LightBlue: "LightBlue",
            Green: "Green",
            LightGreen: "LightGreen",
            Purple: "Purple",
            LightPurple: "LightPurple",
            Yellow: "Yellow",
            LightYellow: "LightYellow",
            Orange: "Orange",
            LightOrange: "LightOrange",
            Red: "Red",
            LightRed: "LightRed",
            Pink: "Pink",
            LightPink: "LightPink",
            Teal: "Teal",
            LightTeal: "LightTeal",
            Standard: "Standard"
        };

        function s(a) {
            var b;
            return null == (b = a) ? b : {
                id: b.id,
                organizationId: b.organizationId,
                name: b.name,
                color: b.color,
                updatedTime: (0, f.u)(b, "updatedTime") ? null === b.updatedTime ? null : new Date(b.updatedTime) : void 0
            }
        }

        function t(a, b) {
            return null == a ? a : {
                roles: a.roles.map(s),
                pageToken: (0, f.u)(a, "pageToken") ? a.pageToken : void 0
            }
        }

        function u(a) {
            var b;
            return null == (b = a) ? b : {
                userId: (0, f.u)(b, "userId") ? b.userId : void 0,
                roles: (0, f.u)(b, "roles") ? null === b.roles ? null : b.roles.map(s) : void 0
            }
        }

        function v(a, b) {
            return null == a ? a : {
                users: a.users.map(u),
                pageToken: (0, f.u)(a, "pageToken") ? a.pageToken : void 0
            }
        }

        function w(a) {
            if (void 0 !== a) return null === a ? null : {
                name: a.name,
                color: a.color
            }
        }

        function x(a) {
            var b;
            return null == (b = a) ? b : {
                universeId: (0, f.u)(b, "UniverseId") ? b.UniverseId : void 0,
                percentage: (0, f.u)(b, "Percentage") ? b.Percentage : void 0
            }
        }

        function y(a) {
            var b;
            return null == (b = a) ? b : {
                isGranted: b.isGranted,
                canEdit: b.canEdit
            }
        }

        function z(a, b) {
            return null == a ? a : {
                permissions: (0, f.A)(a.permissions, y)
            }
        }

        function A(a) {
            var b;
            return null == (b = a) ? b : {
                id: (0, f.u)(b, "id") ? b.id : void 0,
                name: (0, f.u)(b, "name") ? b.name : void 0
            }
        }

        function B(a, b) {
            return null == a ? a : {
                id: a.id,
                groupId: a.groupId
            }
        }

        function C(a) {
            if (void 0 !== a) return null === a ? null : {
                isGranted: a.isGranted
            }
        }

        function D(a, b) {
            return null == a ? a : {
                success: a.success
            }
        }

        function E(a) {
            if (void 0 !== a) return null === a ? null : {
                permissions: (0, f.A)(a.permissions, C)
            }
        }
        var F = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return h(b, a), b.prototype.v1OrganizationsOrganizationIdPayoutsLatestGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsLatestGet.");
                                    return c = {}, a.userIds && (c.userIds = a.userIds), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/payouts/latest".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/payouts/latest",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return q(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsLatestGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdPayoutsLatestGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsSuggestedGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsSuggestedGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/payouts/suggested".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/payouts/suggested",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return q(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsSuggestedGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdPayoutsSuggestedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsUniverseIdGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsUniverseIdGet.");
                                    if (null === a.universeId || void 0 === a.universeId) throw new f.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsUniverseIdGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/payouts/{universeId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/organizations/{organizationId}/payouts/{universeId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return m(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsUniverseIdGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdPayoutsUniverseIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsUniverseIdPatchRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsUniverseIdPatch.");
                                    if (null === a.universeId || void 0 === a.universeId) throw new f.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsUniverseIdPatch.");
                                    if (null === a.updateUniverseRecurringPayoutsRequestModel || void 0 === a.updateUniverseRecurringPayoutsRequestModel) throw new f.w("updateUniverseRecurringPayoutsRequestModel", "Required parameter requestParameters.updateUniverseRecurringPayoutsRequestModel was null or undefined when calling v1OrganizationsOrganizationIdPayoutsUniverseIdPatch.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations/{organizationId}/payouts/{universeId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/organizations/{organizationId}/payouts/{universeId}",
                                        method: "PATCH",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                payouts: a.payouts.map(l)
                                            }
                                        }(a.updateUniverseRecurringPayoutsRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return m(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsUniverseIdPatch = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdPayoutsUniverseIdPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsUniversesGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdPayoutsUniversesGet.");
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.cursor && (c.cursor = a.cursor), void 0 !== a.previous && (c.previous = a.previous), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/payouts/universes".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/payouts/universes",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        var b;
                                        return null == a ? a : {
                                            data: (0, f.u)(a, "data") ? null == (b = a.data) ? b : {
                                                records: (0, f.u)(b, "Records") ? null === b.Records ? null : b.Records.map(x) : void 0,
                                                nextCursor: (0, f.u)(b, "NextCursor") ? b.NextCursor : void 0,
                                                previousCursor: (0, f.u)(b, "PreviousCursor") ? b.PreviousCursor : void 0,
                                                hasMore: (0, f.u)(b, "HasMore") ? b.HasMore : void 0
                                            } : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdPayoutsUniversesGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdPayoutsUniversesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(f._),
            G = (function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                h(b, a), b.prototype.v2GroupsPermissionsCreateassetsGetRaw = function(a) {
                    return i(this, void 0, void 0, function() {
                        var b, c, d;
                        return j(this, function(e) {
                            switch (e.label) {
                                case 0:
                                    return b = {}, c = {}, [4, this.request({
                                        path: "/v2/groups/permissions/createassets",
                                        schemaPath: "/v2/groups/permissions/createassets",
                                        method: "GET",
                                        headers: c,
                                        query: b
                                    }, a)];
                                case 1:
                                    return d = e.sent(), [2, new f.H(d, function(a) {
                                        return null == a ? a : {
                                            data: (0, f.u)(a, "data") ? null === a.data ? null : a.data.map(A) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v2GroupsPermissionsCreateassetsGet = function(a) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return [4, this.v2GroupsPermissionsCreateassetsGetRaw(a)];
                                case 1:
                                    return [4, b.sent().value()];
                                case 2:
                                    return [2, b.sent()]
                            }
                        })
                    })
                }
            }(f._), function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return h(b, a), b.prototype.v1OrganizationsOrganizationIdInvitationsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsGet.");
                                    return c = {}, void 0 !== a.maxPageSize && (c.MaxPageSize = a.maxPageSize), void 0 !== a.pageToken && (c.PageToken = a.pageToken), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/invitations".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/invitations",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return o(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdInvitationsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdDeleteRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdDelete.");
                                    if (null === a.invitationId || void 0 === a.invitationId) throw new f.w("invitationId", "Required parameter requestParameters.invitationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdDelete.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/invitations/{invitationId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("invitationId", "}"), encodeURIComponent(String(a.invitationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/invitations/{invitationId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdDelete = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdInvitationsInvitationIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.invitationId || void 0 === a.invitationId) throw new f.w("invitationId", "Required parameter requestParameters.invitationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdGet.");
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/invitations/{invitationId}".replace("{".concat("invitationId", "}"), encodeURIComponent(String(a.invitationId))).replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/invitations/{invitationId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return n(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdInvitationsInvitationIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdPatchRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.invitationId || void 0 === a.invitationId) throw new f.w("invitationId", "Required parameter requestParameters.invitationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdPatch.");
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdPatch.");
                                    if (null === a.updateInvitationRequestModel || void 0 === a.updateInvitationRequestModel) throw new f.w("updateInvitationRequestModel", "Required parameter requestParameters.updateInvitationRequestModel was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdPatch.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations/{organizationId}/invitations/{invitationId}".replace("{".concat("invitationId", "}"), encodeURIComponent(String(a.invitationId))).replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/invitations/{invitationId}",
                                        method: "PATCH",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                status: a.status
                                            }
                                        }(a.updateInvitationRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdPatch = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdInvitationsInvitationIdPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdRoleIdsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.invitationId || void 0 === a.invitationId) throw new f.w("invitationId", "Required parameter requestParameters.invitationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdRoleIdsGet.");
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsInvitationIdRoleIdsGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/invitations/{invitationId}/roleIds".replace("{".concat("invitationId", "}"), encodeURIComponent(String(a.invitationId))).replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/invitations/{invitationId}/roleIds",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return null == a ? a : {
                                            roleIds: a.roleIds
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsInvitationIdRoleIdsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdInvitationsInvitationIdRoleIdsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdInvitationsPost.");
                                    if (null === a.createInvitationRequestModel || void 0 === a.createInvitationRequestModel) throw new f.w("createInvitationRequestModel", "Required parameter requestParameters.createInvitationRequestModel was null or undefined when calling v1OrganizationsOrganizationIdInvitationsPost.");
                                    return c = {}, void 0 !== a.isSecure && (c.isSecure = a.isSecure), (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations/{organizationId}/invitations".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/invitations",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                recipientUserId: a.recipientUserId,
                                                roleIds: a.roleIds
                                            }
                                        }(a.createInvitationRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return n(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdInvitationsPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdInvitationsPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(f._)),
            H = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return h(b, a), b.prototype.v1OrganizationsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new f.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling v1OrganizationsGet.");
                                    return c = {}, void 0 !== a.groupId && (c.groupId = a.groupId), d = {}, [4, this.request({
                                        path: "/v1/organizations",
                                        schemaPath: "/v1/organizations",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return B(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.createOrganizationRequestModel || void 0 === a.createOrganizationRequestModel) throw new f.w("createOrganizationRequestModel", "Required parameter requestParameters.createOrganizationRequestModel was null or undefined when calling v1OrganizationsPost.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations",
                                        schemaPath: "/v1/organizations",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                groupId: a.groupId
                                            }
                                        }(a.createOrganizationRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return B(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(f._),
            I = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return h(b, a), b.prototype.v1OrganizationsOrganizationIdRolesGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesGet.");
                                    return c = {}, void 0 !== a.maxPageSize && (c.MaxPageSize = a.maxPageSize), void 0 !== a.pageToken && (c.PageToken = a.pageToken), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return t(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesPost.");
                                    if (null === a.createOrUpdateRoleRequestModel || void 0 === a.createOrUpdateRoleRequestModel) throw new f.w("createOrUpdateRoleRequestModel", "Required parameter requestParameters.createOrUpdateRoleRequestModel was null or undefined when calling v1OrganizationsOrganizationIdRolesPost.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: w(a.createOrUpdateRoleRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdDeleteRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdDelete.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdDelete.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles/{roleId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles/{roleId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdDelete = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesRoleIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdInvitationsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdInvitationsGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdInvitationsGet.");
                                    return c = {}, void 0 !== a.maxPageSize && (c.MaxPageSize = a.maxPageSize), void 0 !== a.pageToken && (c.PageToken = a.pageToken), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles/{roleId}/invitations".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles/{roleId}/invitations",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return o(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdInvitationsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesRoleIdInvitationsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdMetadataGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdMetadataGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdMetadataGet.");
                                    return c = {}, void 0 !== a.isDefault && (c.isDefault = a.isDefault), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles/{roleId}/metadata".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles/{roleId}/metadata",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdMetadataGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesRoleIdMetadataGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdMetadataPatchRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdMetadataPatch.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdMetadataPatch.");
                                    if (null === a.createOrUpdateRoleRequestModel || void 0 === a.createOrUpdateRoleRequestModel) throw new f.w("createOrUpdateRoleRequestModel", "Required parameter requestParameters.createOrUpdateRoleRequestModel was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdMetadataPatch.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles/{roleId}/metadata".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles/{roleId}/metadata",
                                        method: "PATCH",
                                        headers: d,
                                        query: c,
                                        body: w(a.createOrUpdateRoleRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return s(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdMetadataPatch = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesRoleIdMetadataPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdPositionPatchRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdPositionPatch.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdPositionPatch.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles/{roleId}/position".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles/{roleId}/position",
                                        method: "PATCH",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                previousRoleId: a.previousRoleId,
                                                nextRoleId: a.nextRoleId
                                            }
                                        }(a.updateRolePositionRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdPositionPatch = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesRoleIdPositionPatchRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdUsersGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdUsersGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdRolesRoleIdUsersGet.");
                                    return c = {}, void 0 !== a.maxPageSize && (c.MaxPageSize = a.maxPageSize), void 0 !== a.pageToken && (c.PageToken = a.pageToken), void 0 !== a.isDefault && (c.isDefault = a.isDefault), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/roles/{roleId}/users".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v1/organizations/{organizationId}/roles/{roleId}/users",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return v(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdRolesRoleIdUsersGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdRolesRoleIdUsersGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v2OrganizationsOrganizationIdRolesRoleIdPermissionsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v2OrganizationsOrganizationIdRolesRoleIdPermissionsGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2OrganizationsOrganizationIdRolesRoleIdPermissionsGet.");
                                    return c = {}, void 0 !== a.isDefault && (c.isDefault = a.isDefault), d = {}, [4, this.request({
                                        path: "/v2/organizations/{organizationId}/roles/{roleId}/permissions".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v2/organizations/{organizationId}/roles/{roleId}/permissions",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v2OrganizationsOrganizationIdRolesRoleIdPermissionsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2OrganizationsOrganizationIdRolesRoleIdPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v2OrganizationsOrganizationIdRolesRoleIdPermissionsPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v2OrganizationsOrganizationIdRolesRoleIdPermissionsPost.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2OrganizationsOrganizationIdRolesRoleIdPermissionsPost.");
                                    if (null === a.updatePermissionsRequestModel || void 0 === a.updatePermissionsRequestModel) throw new f.w("updatePermissionsRequestModel", "Required parameter requestParameters.updatePermissionsRequestModel was null or undefined when calling v2OrganizationsOrganizationIdRolesRoleIdPermissionsPost.");
                                    return c = {}, void 0 !== a.isDefault && (c.isDefault = a.isDefault), void 0 !== a.isSecure && (c.isSecure = a.isSecure), (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v2/organizations/{organizationId}/roles/{roleId}/permissions".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))),
                                        schemaPath: "/v2/organizations/{organizationId}/roles/{roleId}/permissions",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: E(a.updatePermissionsRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.V(e)]
                            }
                        })
                    })
                }, b.prototype.v2OrganizationsOrganizationIdRolesRoleIdPermissionsPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2OrganizationsOrganizationIdRolesRoleIdPermissionsPostRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b
            }(f._),
            J = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return h(b, a), b.prototype.v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdGet.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdGet.");
                                    if (null === a.universeId || void 0 === a.universeId) throw new f.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v2/universes/{universeId}/permissions/organizations/{organizationId}/roles/{roleId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v2/universes/{universeId}/permissions/organizations/{organizationId}/roles/{roleId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPost.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPost.");
                                    if (null === a.universeId || void 0 === a.universeId) throw new f.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPost.");
                                    if (null === a.updatePermissionsRequestModel || void 0 === a.updatePermissionsRequestModel) throw new f.w("updatePermissionsRequestModel", "Required parameter requestParameters.updatePermissionsRequestModel was null or undefined when calling v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPost.");
                                    return c = {}, void 0 !== a.isSecure && (c.isSecure = a.isSecure), (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v2/universes/{universeId}/permissions/organizations/{organizationId}/roles/{roleId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v2/universes/{universeId}/permissions/organizations/{organizationId}/roles/{roleId}",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: E(a.updatePermissionsRequestModel)
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.V(e)]
                            }
                        })
                    })
                }, b.prototype.v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2UniversesUniverseIdPermissionsOrganizationsOrganizationIdRolesRoleIdPostRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.v2UniversesUniverseIdPermissionsResolvedGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new f.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling v2UniversesUniverseIdPermissionsResolvedGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v2/universes/{universeId}/permissions/resolved".replace("{".concat("universeId", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v2/universes/{universeId}/permissions/resolved",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return null == a ? a : {
                                            deleteDataStore: a.deleteDataStore,
                                            deleteDataStoreEntry: a.deleteDataStoreEntry,
                                            edit: a.edit,
                                            publish: a.publish,
                                            listDataStores: a.listDataStores,
                                            manageBans: a.manageBans,
                                            viewAnalytics: a.viewAnalytics,
                                            monetizeExperience: a.monetizeExperience,
                                            createSecrets: a.createSecrets,
                                            deleteSecrets: a.deleteSecrets,
                                            editSecrets: a.editSecrets,
                                            manageWebhooks: a.manageWebhooks,
                                            manageAlerts: a.manageAlerts
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v2UniversesUniverseIdPermissionsResolvedGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v2UniversesUniverseIdPermissionsResolvedGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(f._),
            K = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return h(b, a), b.prototype.v1OrganizationsOrganizationIdUsersGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersGet.");
                                    return c = {}, void 0 !== a.maxPageSize && (c.MaxPageSize = a.maxPageSize), void 0 !== a.pageToken && (c.PageToken = a.pageToken), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return v(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdDeleteRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdDelete.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdDelete.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdDelete = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdInvitationsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdInvitationsGet.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdInvitationsGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}/invitations".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}/invitations",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return n(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdInvitationsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdInvitationsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdPermissionsGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdPermissionsGet.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdPermissionsGet.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}/permissions".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}/permissions",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return null == a ? a : {
                                            isOwner: a.isOwner,
                                            canConfigureOrganization: a.canConfigureOrganization,
                                            assignableRoleIds: a.assignableRoleIds,
                                            canViewRoleSettings: a.canViewRoleSettings,
                                            canViewRolePermissions: a.canViewRolePermissions,
                                            permissionEditableRoleIds: a.permissionEditableRoleIds,
                                            metadataEditableRoleIds: a.metadataEditableRoleIds,
                                            canCreateRoles: a.canCreateRoles,
                                            canDeleteRoles: a.canDeleteRoles,
                                            canManageMembers: a.canManageMembers,
                                            canViewAuditLogs: a.canViewAuditLogs,
                                            canViewAnalytics: a.canViewAnalytics,
                                            canViewExperiences: a.canViewExperiences,
                                            canConfigureRevenueDetails: a.canConfigureRevenueDetails,
                                            canViewRevenueDetails: a.canViewRevenueDetails,
                                            canAdvertiseGroup: a.canAdvertiseGroup,
                                            canViewAssets: a.canViewAssets,
                                            canCreateAssets: a.canCreateAssets,
                                            canConfigureAssets: a.canConfigureAssets,
                                            canManageAssetPermissions: a.canManageAssetPermissions,
                                            canMonetizeAssets: a.canMonetizeAssets,
                                            canManageUniverseBans: a.canManageUniverseBans,
                                            canManageExperienceEvents: a.canManageExperienceEvents,
                                            canManageGroupFeatures: a.canManageGroupFeatures
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdPermissionsGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdPermissionsGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdPost.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdPost.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}",
                                        method: "POST",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdRolesGetRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesGet.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesGet.");
                                    return c = {}, void 0 !== a.maxPageSize && (c.MaxPageSize = a.maxPageSize), void 0 !== a.pageToken && (c.PageToken = a.pageToken), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}/roles".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}/roles",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return t(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdRolesGet = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdRolesGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdDeleteRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdDelete.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdDelete.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdDelete.");
                                    return c = {}, d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}/roles/{roleId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}/roles/{roleId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdDelete = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdPostRaw = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        var c, d, e;
                        return j(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.organizationId || void 0 === a.organizationId) throw new f.w("organizationId", "Required parameter requestParameters.organizationId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdPost.");
                                    if (null === a.roleId || void 0 === a.roleId) throw new f.w("roleId", "Required parameter requestParameters.roleId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdPost.");
                                    if (null === a.userId || void 0 === a.userId) throw new f.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdPost.");
                                    return c = {}, void 0 !== a.isSecure && (c.isSecure = a.isSecure), d = {}, [4, this.request({
                                        path: "/v1/organizations/{organizationId}/users/{userId}/roles/{roleId}".replace("{".concat("organizationId", "}"), encodeURIComponent(String(a.organizationId))).replace("{".concat("roleId", "}"), encodeURIComponent(String(a.roleId))).replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/organizations/{organizationId}/users/{userId}/roles/{roleId}",
                                        method: "POST",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = g.sent(), [2, new f.H(e, function(a) {
                                        return D(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdPost = function(a, b) {
                    return i(this, void 0, void 0, function() {
                        return j(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1OrganizationsOrganizationIdUsersUserIdRolesRoleIdPostRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(f._);
        a.s(["B", 0, F, "G", 0, J, "P", 0, {
            Invalid: "Invalid",
            Open: "Open",
            Accepted: "Accepted",
            Declined: "Declined",
            Deleted: "Deleted"
        }, "R", 0, G, "U", 0, I, "V", 0, K, "_", 0, r, "f", 0, H], 581395);
        var L = a.i(920474);
        let M = new Map([
                ["Facebook", /^\s*((http|https):\/\/)?(www\.)?facebook\.com\/(?:(?:\w)*#!\/)?(?:pages\/)?(?:[?\w-]*\/)?(?:profile\.php\?id=(?=\d.*))?([\w-]*)\s*$/],
                ["Twitter", /^\s*(((http|https):\/\/)?(www\.)?(twitter\.com|x\.com)\/|@)([a-zA-Z0-9_]{1,15})\s*$/],
                ["YouTube", /^((http|https):\/\/)?(www\.)?youtube\.com\/(?!logout(\/|$))[@a-zA-Z0-9\-/_]+$/],
                ["Twitch", /^\s*((http|https):\/\/)?(www\.)?twitch\.tv\/[a-zA-Z0-9\-/_]+\s*$/],
                ["GooglePlus", /{}/],
                ["Discord", /^\s*((http|https):\/\/)?(www\.)?discord\.(gg|io|me|li)\/[a-zA-Z0-9\-_/]+\s*$/],
                ["RobloxGroup", /^\s*(?:https?):\/\/(?:[a-z0-9-]{2,}\.)*(?:roblox(labs)?\.com\/)(?:[Gg]roups\/[Gg]roup\.aspx\?gid=|[Mm]y\/[Gg]roups\.aspx\?gid=|groups\/|communities\/)([\d]+)\s*$/],
                ["Amazon", /^((https?):\/\/)?(www\.)?amazon\.com\/stores\/page\/[\w\-/]+(\?[\w\-/]+(=[\w\-/]*)?(&[\w\-/]+(=[\w\-/]*)?)*)?$/]
            ]),
            N = new Map([
                [d.M.NUMBER_0, "Facebook"],
                [d.M.NUMBER_1, "Twitter"],
                [d.M.NUMBER_2, "YouTube"],
                [d.M.NUMBER_3, "Twitch"],
                [d.M.NUMBER_4, "GooglePlus"],
                [d.M.NUMBER_5, "Discord"],
                [d.M.NUMBER_6, "RobloxGroup"],
                [d.M.NUMBER_7, "Amazon"]
            ]),
            O = new Map([
                [r.Invalid, "A1A2A5"],
                [r.Blue, "00A2FF"],
                [r.LightBlue, "55C1FF"],
                [r.Green, "00B864"],
                [r.LightGreen, "26FF9C"],
                [r.Purple, "9E78EC"],
                [r.LightPurple, "B69AF1"],
                [r.Yellow, "D8A009"],
                [r.LightYellow, "F7C744"],
                [r.Orange, "EF7A36"],
                [r.LightOrange, "F29057"],
                [r.Red, "F2453D"],
                [r.LightRed, "F4645D"],
                [r.Pink, "E245CD"],
                [r.LightPink, "EC83DE"],
                [r.Teal, "00D0D0"],
                [r.LightTeal, "36FFFF"],
                [r.Standard, "FFFFFF"]
            ]),
            P = [r.Blue, r.Green, r.Purple, r.Yellow, r.Orange, r.Red, r.Pink, r.Teal];
        var Q = ((b = Q || {}).Creator = "Creator", b.Content = "Content", b.Membership = "Membership", b.Monetization = "Monetization", b.GroupSettings = "GroupSettings", b.Roles = "Roles", b.GroupMembers = "GroupMembers", b),
            R = ((c = R || {}).CreateOrDeleteRoles = "CreateOrDeleteRoles", c.ConfigureRolesPermissions = "ConfigureRolesPermissions", c.ConfigureRolesSettings = "ConfigureRolesSettings", c.CreateExperience = "CreateExperience", c.UploadAsset = "UploadAsset", c.Invitation = "Invitation", c.ManageMembers = "ManageMembers", c.RoleAssignment = "RoleAssignment", c.SendOneTimePayout = "SendOneTimePayout", c.ConfigureRecurringPayouts = "ConfigureRecurringPayouts", c.GroupInformationUpdate = "GroupInformationUpdate", c.TransferOwnership = "TransferOwnership", c.SpendGroupFunds = "SpendGroupFunds", c.AdCreated = "AdCreated", c.AssetModerated = "AssetModerated", c);
        let S = {
                CreateOrDeleteRoles: [L.H.RoleCreated, L.H.RoleDeleted],
                ConfigureRolesPermissions: [L.H.RolePermissionsUpdated, L.H.ExperiencePermissionsUpdated, e.D.UpdateRoleSetPermissions],
                ConfigureRolesSettings: [L.H.RoleNameUpdated, e.D.UpdateRolesetData, e.D.UpdateRoleSetPosition],
                Invitation: [L.H.MemberInvited, L.H.InviteRevoked],
                ManageMembers: [e.D.JoinGroup, e.D.LeaveGroup, e.D.RemoveMember],
                RoleAssignment: [L.H.RoleAssigned, L.H.RoleUnassigned],
                SendOneTimePayout: [L.H.OneTimePayoutSent],
                GroupInformationUpdate: [e.D.Rename, e.D.UpdateGroupIcon],
                TransferOwnership: [e.D.ChangeOwner],
                CreateExperience: [L.H.ExperienceCreated],
                UploadAsset: [e.D.CreateGroupAsset],
                ConfigureRecurringPayouts: [L.H.PayoutsConfigured],
                AssetModerated: [L.H.AssetModerated, L.H.PlaceModerated],
                SpendGroupFunds: [e.D.SpendGroupFunds],
                AdCreated: [e.D.BuyAd]
            },
            T = new Set([L.H.ExperiencePermissionsUpdated, L.H.ExperienceCreated, L.H.PayoutsConfigured, L.H.PlaceModerated]);
        a.s(["H", 0, "12884901889", "J", 0, N, "L", 0, "invitationGroupId", "O", 0, Q, "P", 0, 2592e6, "R", 0, S, "S", 0, 100, "V", 0, {
            Creator: "Label.FilterOptionCreator",
            Content: "Label.FilterOptionContent",
            Membership: "Label.FilterOptionMembership",
            Monetization: "Label.FilterOptionMonetization",
            GroupSettings: "Label.FilterOptionGroupSettings",
            Roles: "Label.FilterOptionRoles",
            GroupMembers: "Label.FilterOptionGroupMembers",
            CreateOrDeleteRoles: "Label.FilterOptionCreateOrDeleteRoles",
            ConfigureRolesPermissions: "Label.FilterOptionConfigureRolesPermissions",
            ConfigureRolesSettings: "Label.FilterOptionConfigureRolesSettings",
            CreateExperience: "Label.FilterOptionCreateExperience",
            UploadAsset: "Label.FilterOptionUploadAsset",
            Invitation: "Label.FilterOptionInvitation",
            ManageMembers: "Label.FilterOptionManageMembers",
            RoleAssignment: "Label.FilterOptionRoleAssignment",
            SendOneTimePayout: "Label.FilterOptionSendOneTimePayout",
            ConfigureRecurringPayouts: "Label.FilterOptionConfigureRecurringPayouts",
            GroupInformationUpdate: "Label.FilterOptionGroupInformationUpdate",
            TransferOwnership: "Label.FilterOptionTransferOwnership",
            SpendGroupFunds: "Label.FilterOptionSpendGroupFunds",
            AdCreated: "Label.FilterOptionAdCreated",
            AssetModerated: "Label.FilterOptionAssetModerated"
        }, "Z", 0, 100, "f", 0, 20, "g", 0, {
            Creator: [],
            Content: [],
            Membership: ["Roles", "GroupMembers"],
            Monetization: [],
            GroupSettings: [],
            Roles: [],
            GroupMembers: []
        }, "j", 0, {
            Creator: [],
            Content: ["UploadAsset", "CreateExperience", "AssetModerated"],
            Membership: [],
            Monetization: ["SpendGroupFunds", "ConfigureRecurringPayouts", "AdCreated"],
            GroupSettings: ["GroupInformationUpdate", "TransferOwnership"],
            Roles: ["CreateOrDeleteRoles", "ConfigureRolesPermissions", "ConfigureRolesSettings"],
            GroupMembers: ["Invitation", "RoleAssignment", "ManageMembers"]
        }, "k", 0, 3, "p", 0, function(a) {
            return new Date(a.getFullYear(), a.getMonth(), a.getDate(), 23, 59, 59, 999)
        }, "r", 0, O, "s", 0, T, "u", 0, P, "v", 0, M], 582977)
    }]);
})()

//# debugId=39d99f17-d447-88a5-1ec1-6861885a8dd9
//# sourceMappingURL=0vd2yv8-rac1w.js.map