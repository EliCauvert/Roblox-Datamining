;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "28a994c2-c425-34e1-b28e-0b46ccc61817")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 889311, a => {
        var b, c = ((b = c || {}).DownloadStudio = "downloadStudio", b.ExportKpiChart = "exportKpiChart", b.ViewComputeTab = "viewComputeTab", b.DateRangeChanged = "dateRangeChanged", b.DataDivisionChanged = "dataDivisionChanged", b.PageBreakdownsToggled = "pageBreakdownsToggled", b.PageVersionAnnotationsToggled = "pageVersionAnnotationsToggled", b.PageFiltersChanged = "pageFiltersChanged", b.ChartTooltipViewed = "chartTooltipViewed", b.PageTabSelected = "pageTabSelected", b.RbxClientRequest = "rbxClientRequest", b.StudioStartAttempt = "studioStartAttempt", b.StudioStartSuccess = "studioStartSuccess", b.ViewTranslatorPortal = "viewTranslatorPortal", b.ViewLocalization = "viewLocalization", b.SelectAddSupportedLanguage = "selectAddSupportedLanguage", b.ManageSupportedLanguage = "manageSupportedLanguage", b.LearnMoreAutomaticQuota = "learnMoreAutomaticQuota", b.ShareLinkTranslators = "shareLinkTranslators", b.SelectInviteTranslators = "selectInviteTranslators", b.InviteTranslatorsModel = "inviteTranslatorsModel", b.DownloadContributorReport = "downloadContributorReport", b.AutomaticTextCaptureToggled = "automaticTextCaptureToggled", b.UseTranslatedContentToggled = "useTranslatedContentToggled", b.AutomaticAssetCaptureToggled = "automaticAssetCaptureToggled", b.UseTranslatedImagesToggled = "useTranslatedImagesToggled", b.ClearAutoCapturedTable = "clearAutoCapturedTable", b.OpenSwitchOffAutomaticTranslationConfirmDialogue = "openSwitchOffAutomaticTranslationConfirmDialogue", b.SwitchOffAutomaticTranslation = "switchOffAutomaticTranslation", b.SwitchOnAutomaticTranslation = "switchOnAutomaticTranslation", b.UpdateUniverseInformation = "updateUniverseInformation", b.SelectAddTranslationEntry = "selectAddTranslationEntry", b.AddTranslationEntry = "addTranslationEntry", b.SearchTranslationEntryList = "searchTranslationEntryList", b.FilterTranslationEntryList = "filterTranslationEntryList", b.FilterTranslationProductList = "filterTranslationProductList", b.UpdateGameProductTranslation = "updateGameProductTranslation", b.UpdateGameProductIcon = "updateGameProductIcon", b.UpdateUniverseIconAndThumbnail = "updateUniverseIconAndThumbnail", b.ViewNotifications = "viewNotifications", b.NotificationStringListLoaded = "notificationStringListLoaded", b.GetNotificationStringsList = "getNotificationStringsList", b.GetNotificationStringsListSuccess = "getNotificationStringsListSuccess", b.GetNotificationStringsListFailure = "getNotificationStringsListFailure", b.GetNotificationString = "getNotificationString", b.GetNotificationStringSuccess = "getNotificationStringSuccess", b.GetNotificationStringFailure = "getNotificationStringFailure", b.ArchiveNotificationContent = "archiveNotificationContent", b.ArchiveNotificationContentSuccess = "archiveNotificationContentSuccess", b.ArchiveNotificationContentFailure = "archiveNotificationContentFailure", b.CopyNotificationContentAssetId = "copyNotificationContentAssetId", b.CreateNotificationContent = "createNotificationContent", b.CreateNotificationContentSuccess = "createNotificationContentSuccess", b.CreateNotificationContentFailure = "createNotificationContentFailure", b.InitiateCreateNotificationContent = "initiateCreateNotificationContent", b.InitiateEditNotificationContent = "initiateEditNotificationContent", b.EditNotificationStringLoaded = "editNotificationStringLoaded", b.EditNotificationContent = "editNotificationContent", b.EditNotificationContentSuccess = "editNotificationContentSuccess", b.EditNotificationContentFailure = "editNotificationContentFailure", b.ViewNotificationCampaignAnalytics = "viewNotificationCampaignAnalytics", b.AssetCreationAttempt = "assetCreationAttempt", b.AssetCreationFailure = "assetCreationFailure", b.EventCreationExposure = "exposedToEventCreation", b.EventCreationInitiated = "initiateEventCreation", b.EventCreationDiscarded = "discardUnsavedEventChanges", b.EventCreationSaveDraft = "saveEventAsDraft", b.EventCreationDeleteDraft = "deleteEventDraft", b.EventCreationPublish = "publishEvent", b.EventCreationLinkCopied = "virtualEventLinkCopied", b.NotificationsSettingsCategoryLoad = "notificationSettingsCategoryLoad", b.NotificationsSettingsLeftNavClick = "notificationSettingsLeftNavClick", b.NotificationsSettingsCategoryCancelClick = "notificationsSettingsCategoryCancelClick", b.DocumentationLanguageChanged = "documentationLanguageChanged", b.ClickMarketplaceOnboardingCountry = "clickMarketplaceOnboardingCountry", b.ImpressionCreatorOpportunityTable = "impressionCreatorOpportunityTable", b.ClickCreatorOpportunityTable = "clickCreatorOpportunityTable", b.ClickShareLinkPromoApplyNow = "clickShareLinkPromoApplyNow", b.RightsManagerSearchClick = "rightsManagerSearchClick", b.RightsManagerSearchResultClick = "rightsManagerSearchResultClick", b.RightsManagerSearchResultSubmitted = "rightsManagerSearchResultSubmitted", b.RightsManagerSearchResultsLoad = "rightsManagerSearchResultsLoad", b.RightsManagerSearchResultsEnd = "rightsManagerSearchResultsEnd", b.DownloadPlayerFeedbackCommentsClick = "downloadPlayerFeedbackCommentsClick", b.PageNotFound = "pageNotFound", b.PageNotFoundReturnButtonClick = "pageNotFoundReturnButtonClick", b.PlayerFeedbackSummaryClick = "playerFeedbackSummaryClick", b.AgeVerificationUpsellBanner = "ageVerificationUpsellBanner", b.AgeVerificationUpsellBannerClick = "ageVerificationUpsellBannerClick", b.AgeVerificationUpsellBannerError = "ageVerificationUpsellBannerError", b.BetaTaxonomyToggle = "betaTaxonomyToggle", b.AssetPrivacyOptOutSurveySubmitted = "assetPrivacyOptOutSurveySubmitted", b.AssetDraftStatusOptOutSurveySubmitted = "assetDraftStatusOptOutSurveySubmitted", b.TalentHubV2JobCardClick = "talentHubV2JobCardClick", b.UnratedExperienceBanner = "unratedExperienceBanner", b.UnratedExperienceBannerClick = "unratedExperienceBannerClick", b.ActivationEligibilityBanner = "activationEligibilityBanner", b.ActivationEligibilityBannerClick = "activationEligibilityBannerClick", b.UnifiedAlertImpression = "unifiedAlertImpression", b.UnifiedAlertClick = "unifiedAlertClick", b.TalentHubV2FilterChange = "talentHubV2FilterChange", b.TalentHubV2ApplyClick = "talentHubV2ApplyClick", b.TalentHubV2StudioCardClick = "talentHubV2StudioCardClick", b.TalentHubV2ProfileSave = "talentHubV2ProfileSave", b.TalentHubV2InboxRowClick = "talentHubV2InboxRowClick", b.TalentHubV2JobsPageView = "talentHubV2JobsPageView", b.TalentHubV2StudiosPageView = "talentHubV2StudiosPageView", b.TalentHubV2StudioProfilePageView = "talentHubV2StudioProfilePageView", b.TalentHubV2TalentProfilePageView = "talentHubV2TalentProfilePageView", b.TalentHubV2InboxPageView = "talentHubV2InboxPageView", b.TalentHubV2PostJobPageView = "talentHubV2PostJobPageView", b.TalentHubV2JobPostSubmit = "talentHubV2JobPostSubmit", b.TalentHubV2JobEditSubmit = "talentHubV2JobEditSubmit", b.CreatorStoreCustomThumbnailUpload = "creatorStoreCustomThumbnailUpload", b.StatusBadgeClick = "statusBadgeClick", b.StatusBadgeImpression = "statusBadgeImpression", b.StatusBadgeTooltipOpen = "statusBadgeTooltipOpen", b.PublishEligibilityBannerImpression = "publishEligibilityBannerImpression", b.PublishEligibilityBannerClick = "publishEligibilityBannerClick", b.TalentHubV2ApplicationSubmit = "talentHubV2ApplicationSubmit", b.TalentHubV2ProfileCreate = "talentHubV2ProfileCreate", b.TalentHubV2ApplicantStatusChange = "talentHubV2ApplicantStatusChange", b.TalentHubV2JobClose = "talentHubV2JobClose", b.TalentHubV2CreateStudioSubmit = "talentHubV2CreateStudioSubmit", b.TalentHubV2CreateStudioSuccess = "talentHubV2CreateStudioSuccess", b.TalentHubV2CreateStudioError = "talentHubV2CreateStudioError", b.TalentHubV2InteractionClick = "talentHubV2InteractionClick", b.ImpactedExperiencesBanner = "impactedExperiencesBanner", b.ImpactedExperiencesBannerClick = "impactedExperiencesBannerClick", b.ImpactedExperiencesFilterClick = "impactedExperiencesFilterClick", b.ImpactedExperienceCardCollaborateClick = "impactedExperienceCardCollaborateClick", b.ImpactedExperiencesLoadMoreClick = "impactedExperiencesLoadMoreClick", b.ImpactedBannerScoutStart = "impactedBannerScoutStart", b.ImpactedBannerScoutFound = "impactedBannerScoutFound", b.ImpactedBannerScoutGaveUp = "impactedBannerScoutGaveUp", b.EstablishTrustDialog = "establishTrustDialog", b.EstablishTrustDialogClick = "establishTrustDialogClick", b.SafetyCollaboratorsImpression = "safetyCollaboratorsImpression", b.SafetyCollaboratorsClick = "safetyCollaboratorsClick", b.SafetyCollaboratorsError = "safetyCollaboratorsError", b.MomentsCreationsAttempt = "momentsCreationsAttempt", b.MomentsCreationsSuccess = "momentsCreationsSuccess", b.MomentsCreationsError = "momentsCreationsError", b.RoadmapDetailFeedbackSubmit = "roadmapDetailFeedbackSubmit", b.RoadmapPageView = "roadmapPageView", b.RoadmapItemClick = "roadmapItemClick", b.RoadmapFilterApplied = "roadmapFilterApplied", b.RoadmapFeedbackOpen = "roadmapFeedbackOpen", b.RoadmapFeedbackClose = "roadmapFeedbackClose", b.RoadmapItemImpression = "roadmapItemImpression", b.RoadmapItemLikeToggle = "roadmapItemLikeToggle", b.CreatorInventoryPageView = "creatorInventoryPageView", b.CreatorInventoryItemImpression = "creatorInventoryItemImpression", b.CreatorInventoryItemClick = "creatorInventoryItemClick", b.CreatorInventorySearch = "creatorInventorySearch", b.CreatorInventoryFilter = "creatorInventoryFilter", b.CreatorInventoryAssetTypeChange = "creatorInventoryAssetTypeChange", b.CreatorInventoryViewChange = "creatorInventoryViewChange", b.CreatorInventoryPagination = "creatorInventoryPagination", b.CreatorInventoryMenuOpen = "creatorInventoryMenuOpen", b.CreatorInventoryMenuAction = "creatorInventoryMenuAction", b.CreatorInventoryRetry = "creatorInventoryRetry", b.CreatorInventorySort = "creatorInventorySort", b.CreatorInventoryResults = "creatorInventoryResults", b.CreatorInventoryBulkUploadAction = "creatorInventoryBulkUploadAction", b.CreatorInventoryBulkUploadBatch = "creatorInventoryBulkUploadBatch", b.CreatorInventoryBulkUploadError = "creatorInventoryBulkUploadError", b.SelectEvictionAckBannerImpression = "selectEvictionAckBannerImpression", b.SelectEvictionAckBannerDetailClick = "selectEvictionAckBannerDetailClick", b.SelectEvictionAckOverlayImpression = "selectEvictionAckOverlayImpression", b.SelectEvictionAckOverlayDetailClick = "selectEvictionAckOverlayDetailClick", b.PromotionalTextEventsAndUpdatesClick = "promotionalTextEventsAndUpdatesClick", b.AvatarBackgroundPreviewImpression = "avatarBackgroundPreviewImpression", b.AvatarBackgroundPreviewClick = "avatarBackgroundPreviewClick", b);
        a.s(["f", 0, c])
    }, 215955, 512229, a => {
        var b = a.i(663624),
            c = a.i(776203),
            d = a.i(252842),
            e = a.i(95656),
            f = a.i(889311);
        let g = "https://ecsv2.".concat("roblox.com"),
            h = "".concat(g, "/CreatorDashboard"),
            i = ["loadPage", f.f.AssetPrivacyOptOutSurveySubmitted, f.f.AssetDraftStatusOptOutSurveySubmitted],
            j = new class {
                setUnifiedLoggerClient(a) {
                    this.unifiedLoggerClient = a
                }
                shouldDoubleWriteToUnifiedLogger(a) {
                    return !(!this.unifiedLoggerClient || i.includes(a.eventType))
                }
                sendEventToUnifiedLogger(a) {
                    var b;
                    if (!this.unifiedLoggerClient) return;
                    let c = {},
                        d = null != (b = a.additionalProperties) ? b : {};
                    Object.keys(d).forEach(a => {
                        let b = d[a];
                        null != b && (c[a] = b.toString())
                    });
                    let e = {
                        eventName: a.eventType,
                        parameters: c
                    };
                    "load" === a.context ? this.unifiedLoggerClient.logImpressionEvent(e) : "hover" === a.context ? this.unifiedLoggerClient.logHoverEvent(e) : "click" === a.context && this.unifiedLoggerClient.logClickEvent(e)
                }
                sendEvent(a) {
                    let b = (0, d.M)("GuestData"),
                        c = null == b ? void 0 : b.split("=")[1],
                        e = {
                            target: "CreatorDashboard",
                            localTime: new Date,
                            eventType: a.eventType,
                            context: a.context,
                            guestId: c,
                            additionalProperties: a.additionalProperties
                        };
                    return this.shouldDoubleWriteToUnifiedLogger(e) && this.sendEventToUnifiedLogger(e), this.tracker.sendEventViaImg(e)
                }
                constructor() {
                    (0, c._)(this, "tracker", void 0), (0, c._)(this, "unifiedLoggerClient", void 0);
                    let a = new e.x({
                        baseUrl: h
                    });
                    this.tracker = new e.P(a)
                }
            };
        a.s(["U", 0, j, "u", 0, g], 512229);
        let k = /experiences\/.+\/(?:access|advanced-settings)\/*$/,
            l = /experiences\/.+\/(associated-items\?activeTab=Pass|passes)\/?/,
            m = /experiences\/.+\/permissions\/*$/,
            n = /store\/.+\/permissions\/*$/,
            o = /events\/.+\/configure\/*$/,
            p = /experiences\/.+\/feedback\/*$/,
            q = /explore\/licenses\/.+\/*$/,
            r = /explore\/licenses\/.+\/.+\/request$/,
            s = /license-manager\/agreements\/.+\/*$/,
            t = /license-manager\/license-listings\/.+\/*$/,
            u = /license-manager\/creator-agreements\/.+\/*$/,
            v = /ip\/ip-library\/.+\/*$/,
            w = /experiences\/[^/]+\/chat\/*$/,
            x = new b.f({
                eventBaseUrl: g,
                product: "CreatorDashboard",
                sessionProductGroup: "CreatorHub"
            }),
            y = /experiences\/\d+\/(analytics|monetization)\/([^/]+)\/*$/,
            z = [{
                regex: /analytics\/*$/,
                matchGroups: [],
                tags: ["analytics", "analytics/home"]
            }, {
                regex: /experiences\/\d+\/overview\/*$/,
                matchGroups: [],
                tags: ["analytics", "analytics/overview", "analytics/overview/experience-overview"]
            }, {
                regex: y,
                matchGroups: ["analytics", "retention"],
                tags: ["analytics", "analytics/overview", "analytics/overview/retention"]
            }, {
                regex: y,
                matchGroups: ["analytics", "engagement"],
                tags: ["analytics", "analytics/overview", "analytics/overview/engagement"]
            }, {
                regex: y,
                matchGroups: ["analytics", "acquisition"],
                tags: ["analytics", "analytics/overview", "analytics/overview/acquisition"]
            }, {
                regex: y,
                matchGroups: ["analytics", "audience"],
                tags: ["analytics", "analytics/overview", "analytics/overview/audience"]
            }, {
                regex: y,
                matchGroups: ["analytics", "economy"],
                tags: ["analytics", "analytics/overview", "analytics/overview/economy"]
            }, {
                regex: y,
                matchGroups: ["analytics", "funnels"],
                tags: ["analytics", "analytics/overview", "analytics/overview/funnels"]
            }, {
                regex: y,
                matchGroups: ["monetization", "overview"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/overview"]
            }, {
                regex: y,
                matchGroups: ["monetization", "developer-products"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/developer-products"]
            }, {
                regex: y,
                matchGroups: ["monetization", "passes"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/passes"]
            }, {
                regex: y,
                matchGroups: ["monetization", "avatar-items"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/avatar-items"]
            }, {
                regex: y,
                matchGroups: ["monetization", "immersive-ads"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/immersive-ads"]
            }, {
                regex: y,
                matchGroups: ["monetization", "subscriptions"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/subscriptions"]
            }, {
                regex: y,
                matchGroups: ["monetization", "engagement-payouts"],
                tags: ["analytics", "analytics/monetization", "analytics/monetization/engagement-payouts"]
            }, {
                regex: y,
                matchGroups: ["analytics", "performance"],
                tags: ["analytics", "analytics/monitoring", "analytics/monitoring/performance"]
            }, {
                regex: y,
                matchGroups: ["analytics", "errors"],
                tags: ["analytics", "analytics/monitoring", "analytics/monitoring/errors"]
            }, {
                regex: y,
                matchGroups: ["analytics", "memory-stores"],
                tags: ["analytics", "analytics/monitoring", "analytics/monitoring/memory-stores"]
            }],
            A = [{
                regex: /group\/members\/*$/,
                tags: ["collaboration", "collaboration/members"]
            }, {
                regex: /group\/roles\/*$/,
                tags: ["collaboration", "collaboration/roles"]
            }, {
                regex: /group\/profile\/*$/,
                tags: ["collaboration", "collaboration/profile"]
            }, {
                regex: /group\/payouts\/*$/,
                tags: ["collaboration", "collaboration/payouts"]
            }, {
                regex: /group\/activity-history\/*$/,
                tags: ["collaboration", "collaboration/activity-history"]
            }],
            B = a => {
                let b = a.getURL(),
                    c = b ? new URL(b).pathname : "",
                    d = z.find(a => {
                        let b = c.match(a.regex);
                        return b && a.matchGroups.every((a, c) => a === b[c + 1])
                    });
                d && d.tags.forEach(b => a.addTag(b));
                let e = A.find(a => c.match(a.regex));
                e && e.tags.forEach(b => a.addTag(b)), c.endsWith("settings/webhooks") ? a.addTag("settings/webhooks") : c.endsWith("settings/preferences") ? a.addTag("settings/preferences") : c.endsWith("roadmap") ? a.addTag("roadmap") : c.endsWith("landing") ? a.addTag("landing") : "/" === c ? a.addTag("homepage") : c.endsWith("creator") ? a.addTag("developerLanding") : k.test(c) ? a.addTag("experiences/access") : (null == b ? void 0 : b.match(l)) ? a.addTag("gamepass") : c.endsWith("activity-history") && !e ? a.addTag("activity-feed") : m.test(c) ? a.addTag("experiences/permissions") : n.test(c) ? a.addTag("asset/permissions") : c.endsWith("events/create") ? a.addTag("events/create") : o.test(c) ? a.addTag("events/configure") : p.test(c) ? a.addTag("player-feedback") : w.test(c) ? a.addTag("experiences/chat") : c.endsWith("rights-manager") || c.endsWith("rights-manager/register") ? a.addTag("rights-manager/register") : c.endsWith("rights-manager/removal-requests") ? a.addTag("rights-manager/removal-requests") : c.endsWith("rights-manager/matches") ? a.addTag("rights-manager/matches") : c.endsWith("license-manager/licenses") ? a.addTag("license-manager/licenses") : c.endsWith("license-manager/matches") ? a.addTag("license-manager/matches") : c.endsWith("license-manager/ip-library") ? a.addTag("license-manager/ip-library") : c.endsWith("license-manager/creator-agreements") ? a.addTag("license-manager/creator-agreements") : t.test(c) ? a.addTag("license-manager/license-listings/view-listing") : s.test(c) ? a.addTag("license-manager/agreements/view-agreement") : u.test(c) ? a.addTag("license-manager/creator-agreements/view-agreement") : c.endsWith("license-manager/ip-library/create") ? a.addTag("license-manager/ip-library/create") : v.test(c) ? a.addTag("license-manager/ip-library/view-family") : c.endsWith("explore/licenses") ? a.addTag("explore/licenses") : q.test(c) ? a.addTag("explore/licenses/view-listing") : r.test(c) && a.addTag("explore/licenses/request")
            };
        x.events.on("pageload", a => {
            B(a)
        }), x.events.on("webvitals", a => {
            B(a)
        }), x.events.on("apivitals", a => {
            B(a)
        }), x.events.on("session", a => {
            let b = a.getURL(),
                c = b ? new URL(b).pathname : "";
            c.endsWith("roadmap") ? a.addTag("roadmap") : c.endsWith("landing") ? a.addTag("landing") : "/" === c ? a.addTag("homepage") : c.endsWith("creator") && a.addTag("developerLanding")
        }), a.s(["f", 0, x], 215955)
    }, 544761, a => {
        var b = a.i(776203);
        class c {
            setURL(a) {
                this.url = a
            }
            getURL() {
                return this.url
            }
            toLogEventObject() {
                var a, b;
                return {
                    product: this.product,
                    eventType: this.eventType,
                    url: this.url,
                    eventName: this.eventName,
                    parameters: this.parameters ? JSON.stringify(this.parameters) : void 0,
                    source: null != (a = this.source) ? a : void 0,
                    sessionId: null != (b = this.sessionId) ? b : void 0
                }
            }
            constructor({
                product: a,
                url: c,
                eventName: d,
                parameters: e,
                source: f,
                sessionId: g
            }) {
                (0, b._)(this, "eventType", "base"), (0, b._)(this, "product", void 0), (0, b._)(this, "url", void 0), (0, b._)(this, "parameters", void 0), (0, b._)(this, "eventName", void 0), (0, b._)(this, "source", void 0), (0, b._)(this, "sessionId", void 0), this.product = a, this.url = c, this.eventName = d, this.parameters = e, this.source = f, this.sessionId = g
            }
        }
        class d extends c {
            toLogEventObject() {
                return {
                    ...super.toLogEventObject(),
                    tags: this.tags.size > 0 ? Array.from(this.tags).join(",") : void 0
                }
            }
            addTag(a) {
                this.tags.add(a)
            }
            constructor({
                product: a,
                url: c,
                eventName: d,
                parameters: e,
                source: f,
                tags: g,
                sessionId: h
            }) {
                super({
                    product: a,
                    url: c,
                    eventName: d,
                    parameters: e,
                    source: f,
                    sessionId: h
                }), (0, b._)(this, "tags", void 0), this.tags = new Set(g)
            }
        }
        a.s(["T", 0, d, "W", 0, class extends d {
            constructor({
                pageContext: a,
                ...c
            }) {
                var d;
                super(void 0 === a ? c : {
                    ...c,
                    parameters: {
                        ...c.parameters,
                        ...void 0 !== a.path ? {
                            path: a.path
                        } : {}
                    },
                    tags: [...null != (d = c.tags) ? d : [], ...a.tags, ...void 0 !== a.rosId ? ["owner: ".concat(a.rosId)] : []]
                }), (0, b._)(this, "eventType", "webvitals"), (0, b._)(this, "pageContext", void 0), this.pageContext = a
            }
        }])
    }, 663624, a => {
        var b = a.i(776203),
            c = a.i(544761),
            d = a.i(252842);
        class e extends c.T {
            toLogEventObject() {
                return {
                    ...super.toLogEventObject(),
                    referralUrl: this.referralUrl
                }
            }
            setReferralUrl(a) {
                this.referralUrl = a
            }
            constructor({
                product: a,
                url: c,
                eventName: d = "pageload",
                parameters: e,
                source: f,
                tags: g,
                sessionId: h,
                referralUrl: i
            }) {
                super({
                    product: a,
                    url: c,
                    eventName: d,
                    parameters: e,
                    source: f,
                    tags: g,
                    sessionId: h
                }), (0, b._)(this, "referralUrl", void 0), (0, b._)(this, "eventType", "pageload"), this.referralUrl = i
            }
        }
        class f extends c.T {
            constructor(...a) {
                super(...a), (0, b._)(this, "eventType", "click")
            }
        }
        class g extends c.T {
            constructor(...a) {
                super(...a), (0, b._)(this, "eventType", "hover")
            }
        }
        class h extends c.T {
            constructor(...a) {
                super(...a), (0, b._)(this, "eventType", "imp")
            }
        }
        class i extends c.T {
            constructor(...a) {
                super(...a), (0, b._)(this, "eventType", "apivitals")
            }
        }
        class j extends c.T {
            constructor(...a) {
                super(...a), (0, b._)(this, "eventType", "error")
            }
        }
        class k extends c.T {
            constructor({
                product: a,
                url: c,
                eventName: d,
                parameters: e,
                source: f,
                sessionId: g
            }) {
                super({
                    product: a,
                    url: c,
                    eventName: d,
                    parameters: e,
                    source: f,
                    sessionId: g
                }), (0, b._)(this, "eventType", "session")
            }
        }
        class l extends c.T {
            constructor(...a) {
                super(...a), (0, b._)(this, "eventType", "formvitals")
            }
        }
        class m {
            constructor(a = {
                baseUrl: ""
            }) {
                (0, b._)(this, "configuration", void 0), (0, b._)(this, "baseUrl", void 0), this.configuration = a, this.baseUrl = a.baseUrl
            }
        }
        class n {
            sendEvent(a) {
                let {
                    localTime: b,
                    target: c,
                    eventType: d,
                    context: e,
                    additionalProperties: f,
                    currentUrl: g,
                    guestId: h,
                    sessionId: i
                } = a, j = b.toISOString(), k = new URL("".concat(this.baseUrl, "/pe"));
                return k.searchParams.append("t", c), k.searchParams.append("evt", d), k.searchParams.append("ctx", e), k.searchParams.append("lt", j), k.searchParams.append("url", g || window.location.href), void 0 !== h && k.searchParams.append("gid", h), void 0 !== i && k.searchParams.append("sid", i), void 0 !== f && Object.keys(f).forEach(a => {
                    var b;
                    k.searchParams.append(a, (null != (b = f[a]) ? b : "").toString())
                }), fetch(k.href, {
                    credentials: "same-origin"
                })
            }
            sendEventViaImg(a, b) {
                let c = this.buildEventUrl(a),
                    d = new Image;
                return d.src = c.href, d.onload = () => {
                    void 0 !== b && b(!0)
                }, d.onerror = () => {
                    void 0 !== b && b(!1)
                }, d
            }
            async sendEventViaFetch(a, b) {
                let c = this.buildEventUrl(a),
                    d = await fetch(c.href, {
                        mode: "cors",
                        credentials: "include",
                        keepalive: !0
                    }).then(a => a.ok, () => !1);
                null == b || b(d)
            }
            buildEventUrl(a) {
                let {
                    localTime: b,
                    target: c,
                    eventType: d,
                    context: e,
                    additionalProperties: f,
                    currentUrl: g,
                    guestId: h,
                    sessionId: i
                } = a, j = b.toISOString(), k = new URL("".concat(this.baseUrl, "/e.png"));
                return k.searchParams.append("t", c), k.searchParams.append("evt", d), k.searchParams.append("ctx", e), k.searchParams.append("lt", j), k.searchParams.append("url", g || window.location.href), void 0 !== h && k.searchParams.append("gid", h), void 0 !== i && k.searchParams.append("sid", i), void 0 !== f && Object.keys(f).forEach(a => {
                    var b;
                    k.searchParams.append(a, (null != (b = f[a]) ? b : "").toString())
                }), k
            }
            constructor(a = new m) {
                (0, b._)(this, "configuration", void 0), (0, b._)(this, "baseUrl", void 0), this.configuration = a, this.baseUrl = a.baseUrl
            }
        }
        let o = "CreatorWeb";
        class p {
            logEvent(a) {
                let {
                    url: b,
                    ...c
                } = a.toLogEventObject(), {
                    viewportWidth: d,
                    viewportHeight: e
                } = {
                    viewportWidth: window.innerWidth,
                    viewportHeight: window.innerHeight
                }, f = {};
                Object.keys(c).forEach(a => {
                    let b = c[a];
                    null != b && (f[a] = b.toString())
                }), this.eventStreamTracker.sendEventViaImg({
                    target: o,
                    eventType: o,
                    localTime: new Date,
                    context: a.eventType,
                    currentUrl: String(b),
                    additionalProperties: {
                        ...f,
                        loggerVersion: "1.15.1",
                        viewportWidth: d,
                        viewportHeight: e
                    }
                })
            }
            constructor({
                eventBaseUrl: a
            }) {
                (0, b._)(this, "eventStreamTracker", void 0), this.eventStreamTracker = new n(new m({
                    baseUrl: "".concat(a, "/").concat(o)
                }))
            }
        }
        let q = "CreatorDashboard";
        class r {
            log(a) {
                let {
                    eventType: b,
                    context: c,
                    properties: e,
                    sessionId: f,
                    currentUrl: g
                } = a, h, i = function(a) {
                    let b = {};
                    for (let [c, d] of Object.entries(a)) void 0 !== d && (b[c] = d);
                    return b
                }(e), j = null == (h = (0, d.M)("GuestData")) ? void 0 : h.split("=")[1], k = {
                    target: q,
                    eventType: b,
                    context: c,
                    currentUrl: g,
                    localTime: new Date,
                    ...void 0 !== f ? {
                        sessionId: f
                    } : {},
                    ...void 0 !== j ? {
                        guestId: j
                    } : {},
                    additionalProperties: i
                };
                this.eventStreamTracker.sendEventViaImg(k)
            }
            constructor({
                eventBaseUrl: a
            }) {
                (0, b._)(this, "eventStreamTracker", void 0), this.eventStreamTracker = new n(new m({
                    baseUrl: "".concat(a, "/").concat(q)
                }))
            }
        }
        class s {
            notify() {
                this.listeners.forEach(a => a())
            }
            constructor(a = () => performance.now(), c = () => "".concat(window.location.pathname).concat(window.location.search)) {
                (0, b._)(this, "now", void 0), (0, b._)(this, "getInitialUrl", void 0), (0, b._)(this, "navigation", void 0), (0, b._)(this, "committedNavigation", void 0), (0, b._)(this, "nextId", 0), (0, b._)(this, "settledId", void 0), (0, b._)(this, "listeners", new Set), (0, b._)(this, "subscribe", a => (this.listeners.add(a), () => {
                    this.listeners.delete(a)
                })), (0, b._)(this, "getSnapshot", () => (this.navigation || (this.navigation = {
                    id: this.nextId++,
                    url: this.getInitialUrl(),
                    startedAt: 0,
                    type: "initial",
                    isNavigating: !1
                }, this.committedNavigation = this.navigation), this.navigation)), (0, b._)(this, "start", a => {
                    this.getSnapshot(), this.navigation = {
                        id: this.nextId++,
                        url: a,
                        startedAt: this.now(),
                        type: "client",
                        isNavigating: !0
                    }, this.notify()
                }), (0, b._)(this, "complete", a => {
                    var b;
                    (null == (b = this.navigation) ? void 0 : b.url) === a && (this.navigation = {
                        ...this.navigation,
                        isNavigating: !1
                    }, this.committedNavigation = this.navigation, this.notify())
                }), (0, b._)(this, "cancel", (a, b) => {
                    var c;
                    (null == (c = this.navigation) ? void 0 : c.url) === b && (this.navigation = this.committedNavigation, this.notify())
                }), (0, b._)(this, "claim", a => {
                    var b;
                    return (null == (b = this.navigation) ? void 0 : b.id) === a && !this.navigation.isNavigating && this.settledId !== a && (this.settledId = a, !0)
                }), this.now = a, this.getInitialUrl = c
            }
        }
        class t {
            logEvent(a) {
                let b = a.toLogEventObject();
                console.table([{
                    localTime: new Date,
                    ...b
                }])
            }
        }
        class u {
            static parseCookieValue() {
                let a = (0, d.M)("UnifiedLoggerSession");
                return a ? decodeURIComponent(a).split("&").reduce((a, b) => {
                    let [c, d] = b.split("=");
                    return a[c] = JSON.parse(d), a
                }, {}) : {}
            }
            initCacheFromCookies() {
                let a = u.parseCookieValue()[this.productName];
                if (void 0 !== a) return {
                    ...a,
                    timestamp: Date.now()
                }
            }
            getOrCreateSessionId() {
                try {
                    let a = Date.now();
                    if (this.isSessionCached(a)) {
                        if (this.cache && this.isSessionActive(a)) return this.cache.lastActivity = a, this.cache.sessionId;
                        return this.refreshSessionIdIfNeeded(a)
                    }
                    if (this.cache = this.initCacheFromCookies(), !this.cache || !this.isSessionActive(a)) return this.refreshSessionId(a);
                    return this.cache.lastActivity = a, this.updateCookie(), this.cache.sessionId
                } catch (a) {
                    return console.error("fail to get session_id"), ""
                }
            }
            isSessionActive(a) {
                return !!this.cache && a - this.cache.lastActivity < this.inactiveSessionExpireTime
            }
            isSessionCached(a) {
                return !!this.cache && a - this.cache.timestamp < this.cacheExpiryTime
            }
            refreshSessionId(a) {
                let b = d.L.generateRandomUuid(),
                    c = Date.now();
                return this.cache = {
                    sessionId: b,
                    lastActivity: c,
                    timestamp: a
                }, this.onSessionRefresh(b), this.updateCookie(), b
            }
            refreshSessionIdIfNeeded(a) {
                let b = this.initCacheFromCookies();
                if (!b) return this.refreshSessionId(a);
                let {
                    sessionId: c,
                    lastActivity: d
                } = b;
                return a - d > this.inactiveSessionExpireTime ? this.refreshSessionId(a) : (this.cache = {
                    sessionId: c,
                    lastActivity: a,
                    timestamp: a
                }, this.updateCookie(), c)
            }
            updateCookie() {
                if (!this.cache) return;
                let a = u.parseCookieValue();
                a[this.productName] = this.cache, (0, d.d)("UnifiedLoggerSession", Object.entries(a).map(a => {
                    let [b, {
                        sessionId: c,
                        lastActivity: d
                    }] = a;
                    return "".concat(b, "=").concat(JSON.stringify({
                        sessionId: c,
                        lastActivity: d
                    }))
                }).join("&"), {
                    domain: function() {
                        let {
                            hostname: a
                        } = window.location, b = (a || "").split(".");
                        return 4 === b.length && b.every(a => parseInt(a, 10) >= 0) || b.length <= 2 ? a : b[b.length - 1].length + b[b.length - 2].length <= 5 && b.length >= 3 ? b.length > 3 ? ".".concat(b.slice(1).join(".")) : b.join(".") : ".".concat(b.slice(1).join("."))
                    }(),
                    path: "/",
                    "max-age": 86400
                })
            }
            constructor({
                productName: a,
                cacheExpiryTime: c = 5e3,
                inactiveSessionExpireTime: d = 18e5,
                onSessionRefresh: e = () => {}
            }) {
                (0, b._)(this, "productName", void 0), (0, b._)(this, "cache", void 0), (0, b._)(this, "cacheExpiryTime", void 0), (0, b._)(this, "inactiveSessionExpireTime", void 0), (0, b._)(this, "onSessionRefresh", void 0), this.productName = a, this.cacheExpiryTime = c, this.inactiveSessionExpireTime = d, this.onSessionRefresh = e
            }
        }

        function v(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            if (!a) return "";
            let c = new URL(a);
            return c.hash = "", b && (c.search = ""), c.href
        }
        a.s(["f", 0, class {
            getEventLoggers() {
                return this.eventLoggers
            }
            trackPageLoad() {
                if (!this.isAutoCollectEnabled) {
                    let a;
                    this.isAutoCollectEnabled = !0, window.history.pushState = (a = window.history.pushState, function() {
                        for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                        let e = a.apply(this, c),
                            f = new Event("pushState");
                        return window.dispatchEvent(f), e
                    }), window.addEventListener("pushState", () => {
                        setTimeout(() => {
                            this.logPageLoadEvent()
                        })
                    }), window.addEventListener("popstate", () => {
                        setTimeout(() => {
                            this.logPageLoadEvent()
                        })
                    }), this.logPageLoadEvent()
                }
            }
            logEventToLogger(a) {
                this.commonEventParameters && (a.parameters = {
                    ...this.commonEventParameters,
                    ...a.parameters
                }), this.eventLoggers.forEach(b => {
                    b.logEvent(a)
                })
            }
            logEvent(a) {
                switch (a.eventType) {
                    case "pageload":
                        this.logPageLoadEvent();
                        break;
                    case "click":
                        this.logClickEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags
                        });
                        break;
                    case "impression":
                        this.logImpressionEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags
                        });
                        break;
                    case "hover":
                        this.logHoverEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags
                        });
                        break;
                    case "webvitals":
                        this.logWebVitalsEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags,
                            pageContext: a.pageContext
                        });
                        break;
                    case "apivitals":
                        this.logApiVitalsEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags
                        });
                        break;
                    case "formvitals":
                        this.logFormVitalsEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags
                        });
                        break;
                    case "error":
                        this.logErrorEvent({
                            eventName: a.eventName,
                            parameters: a.parameters,
                            tags: a.tags
                        });
                        break;
                    case "session":
                        this.logSessionEvent({
                            eventName: a.eventName,
                            sessionId: a.sessionId,
                            parameters: a.parameters,
                            tags: a.tags
                        })
                }
            }
            currentUrl() {
                return v(window.location.href, this.omitUrlQuery)
            }
            logPageLoadEvent() {
                var a;
                let b = this.currentUrl();
                if (b === this.lastPageLoadUrl) return;
                let c = this.sessionService.getOrCreateSessionId(),
                    d = new e({
                        product: this.product,
                        url: b,
                        sessionId: c,
                        referralUrl: null != (a = this.referrer) ? a : v(document.referrer, this.omitUrlQuery),
                        parameters: {
                            browserLocale: navigator.language,
                            navigationType: void 0 === this.lastPageLoadUrl ? "initial" : "client"
                        }
                    });
                this.events.emit("pageload", d), this.logEventToLogger(d), this.referrer = b, this.lastPageLoadUrl = b
            }
            logClickEvent(a) {
                let {
                    eventName: b,
                    parameters: c,
                    tags: d
                } = a, e = this.currentUrl(), g = this.sessionService.getOrCreateSessionId(), h = new f({
                    product: this.product,
                    url: e,
                    sessionId: g,
                    eventName: b,
                    parameters: c,
                    tags: d
                });
                this.events.emit("click", h), this.logEventToLogger(h)
            }
            logImpressionEvent(a) {
                let {
                    eventName: b,
                    parameters: c,
                    tags: d
                } = a, e = this.currentUrl(), f = this.sessionService.getOrCreateSessionId(), g = new h({
                    product: this.product,
                    url: e,
                    sessionId: f,
                    eventName: b,
                    parameters: c,
                    tags: d
                });
                this.events.emit("impression", g), this.logEventToLogger(g)
            }
            logHoverEvent(a) {
                let {
                    eventName: b,
                    parameters: c,
                    tags: d
                } = a, e = this.currentUrl(), f = this.sessionService.getOrCreateSessionId(), h = new g({
                    product: this.product,
                    url: e,
                    sessionId: f,
                    eventName: b,
                    parameters: c,
                    tags: d
                });
                this.events.emit("hover", h), this.logEventToLogger(h)
            }
            logPageSettledEvent(a) {
                let {
                    navigationId: b,
                    page: c,
                    outcome: d
                } = a;
                if (!this.pageSettledTracker.claim(b)) return;
                let e = this.pageSettledTracker.getSnapshot();
                this.logWebVitalsEvent({
                    eventName: "pageSettled",
                    parameters: {
                        page: c,
                        durationMs: String(Math.round(performance.now() - e.startedAt)),
                        outcome: d,
                        navigationType: e.type,
                        navigationId: String(b)
                    }
                })
            }
            logWebVitalsEvent(a) {
                let {
                    eventName: b,
                    parameters: d,
                    tags: e,
                    pageContext: f
                } = a, g = this.currentUrl(), h = this.sessionService.getOrCreateSessionId(), i = new c.W({
                    product: this.product,
                    url: g,
                    sessionId: h,
                    eventName: b,
                    parameters: d,
                    tags: e,
                    pageContext: f
                });
                this.events.emit("webvitals", i), this.logEventToLogger(i)
            }
            logApiVitalsEvent(a) {
                let {
                    eventName: b,
                    parameters: c,
                    tags: d
                } = a, e = this.currentUrl(), f = this.sessionService.getOrCreateSessionId(), g = new i({
                    product: this.product,
                    url: e,
                    sessionId: f,
                    eventName: b,
                    parameters: c,
                    tags: d
                });
                this.events.emit("apivitals", g), this.logEventToLogger(g)
            }
            logFormVitalsEvent(a) {
                let {
                    eventName: b,
                    parameters: c,
                    tags: d
                } = a, e = this.currentUrl(), f = this.sessionService.getOrCreateSessionId(), g = new l({
                    product: this.product,
                    url: e,
                    sessionId: f,
                    eventName: b,
                    parameters: c,
                    tags: d
                });
                this.events.emit("formvitals", g), this.logEventToLogger(g)
            }
            logErrorEvent(a) {
                let {
                    eventName: b,
                    parameters: c,
                    tags: d
                } = a, e = this.currentUrl(), f = this.sessionService.getOrCreateSessionId(), g = new j({
                    product: this.product,
                    url: e,
                    sessionId: f,
                    eventName: b,
                    parameters: c,
                    tags: d
                });
                this.events.emit("error", g), this.logEventToLogger(g)
            }
            logHostRoutedEvent(a) {
                let {
                    eventType: b,
                    context: c,
                    properties: d,
                    hostProperties: e = {}
                } = a, f = this.currentUrl(), g = this.sessionService.getOrCreateSessionId();
                this.hostRoutedEventStreamLogger.log({
                    eventType: b,
                    context: c,
                    properties: {
                        ...e,
                        ...this.commonEventParameters,
                        ...d
                    },
                    sessionId: g,
                    currentUrl: f
                })
            }
            logSessionEvent(a) {
                let {
                    eventName: b,
                    sessionId: c,
                    parameters: d,
                    tags: e
                } = a, f = this.currentUrl(), g = new k({
                    product: this.product,
                    url: f,
                    eventName: b,
                    sessionId: c,
                    parameters: d,
                    tags: e
                });
                this.events.emit("session", g), this.logEventToLogger(g)
            }
            onPageLoadEvent(a) {
                this.events.on("pageload", a)
            }
            constructor({
                eventBaseUrl: a,
                product: c,
                commonEventParameters: d,
                debugMode: e,
                eventLogger: f,
                sessionProductGroup: g,
                disableSession: h = !1,
                omitUrlQuery: i = !1
            }) {
                let j;
                (0, b._)(this, "eventLoggers", []), (0, b._)(this, "debugMode", !1), (0, b._)(this, "product", void 0), (0, b._)(this, "commonEventParameters", void 0), (0, b._)(this, "sessionProductGroup", void 0), (0, b._)(this, "sessionService", void 0), (0, b._)(this, "hostRoutedEventStreamLogger", void 0), (0, b._)(this, "disableSession", void 0), (0, b._)(this, "lastPageLoadUrl", void 0), (0, b._)(this, "referrer", void 0), (0, b._)(this, "omitUrlQuery", void 0), (0, b._)(this, "isAutoCollectEnabled", !1), (0, b._)(this, "events", (j = {}, {
                    on(a, b) {
                        let c = j[a];
                        c ? c.push(b) : j[a] = [b]
                    },
                    off(a, b) {
                        let c = j[a];
                        c && (j[a] = c.filter(a => a !== b))
                    },
                    emit(a, b) {
                        for (var c, d = arguments.length, e = Array(d > 2 ? d - 2 : 0), f = 2; f < d; f++) e[f - 2] = arguments[f];
                        (null != (c = j[a]) ? c : []).forEach(a => {
                            a(b, ...e)
                        })
                    }
                })), (0, b._)(this, "pageSettledTracker", new s), (0, b._)(this, "onSessionRefresh", a => {
                    this.logSessionEvent({
                        eventName: "sessionStart",
                        sessionId: a
                    })
                }), this.eventLoggers.push(null != f ? f : new p({
                    eventBaseUrl: a
                })), this.debugMode = !!e, this.product = c, this.commonEventParameters = d, this.sessionProductGroup = null != g ? g : c, this.debugMode && this.eventLoggers.push(new t), this.hostRoutedEventStreamLogger = new r({
                    eventBaseUrl: a
                }), this.disableSession = h, this.omitUrlQuery = i, this.sessionService = this.disableSession ? {
                    getOrCreateSessionId: () => {}
                } : new u({
                    productName: this.sessionProductGroup,
                    onSessionRefresh: this.onSessionRefresh
                })
            }
        }])
    }]);
})()

//# debugId=28a994c2-c425-34e1-b28e-0b46ccc61817
//# sourceMappingURL=1faz6wu83aly1.js.map