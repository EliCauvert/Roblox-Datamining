;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "02ad9ffd-a47b-1c99-810d-d060bf39e348")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 887545, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = (0, d.f)({
                name: "Label"
            })(function(a, c) {
                var d = {
                        alignItems: "center",
                        backgroundColor: a.palette.states.selected,
                        borderRadius: 4,
                        color: a.palette.content.standard,
                        display: "inline-flex",
                        lineHeight: "20px",
                        paddingLeft: c.hasIcon ? 4 : 6,
                        paddingRight: 6,
                        textTransform: "none"
                    },
                    e = function(a) {
                        var b = a.severity,
                            c = a.theme;
                        if ("text" === a.variant) {
                            var d = {
                                backgroundColor: "transparent"
                            };
                            return "default" === b && (d.color = c.palette.content.muted), "success" === b && (d.color = c.palette.content.alert.active), "info" === b && (d.color = c.palette.content.alert.inform), "warning" === b && (d.color = c.palette.components.label.warningText), "error" === b && (d.color = c.palette.content.alert.important), d
                        }
                        return "success" === b ? {
                            background: c.palette.components.label.activeFill,
                            color: c.palette.components.label.activeContent
                        } : "info" === b ? {
                            background: c.palette.components.label.informFill,
                            color: c.palette.components.label.informContent
                        } : "warning" === b ? {
                            background: c.palette.components.label.noticeFill,
                            color: c.palette.components.label.noticeContent
                        } : "error" === b ? {
                            background: c.palette.components.label.importantFill,
                            color: c.palette.components.label.importantContent
                        } : {}
                    }({
                        theme: a,
                        severity: c.severity,
                        variant: c.variant
                    });
                return {
                    iconSize: {
                        boxSizing: "content-box",
                        height: 12,
                        marginRight: 4,
                        width: 12
                    },
                    root: (0, b._)((0, b._)({}, d), e)
                }
            }),
            g = (0, c.forwardRef)(function(a, b) {
                var d = a.icon,
                    g = a.severity,
                    h = a.variant,
                    i = a.labelText,
                    j = a.classes,
                    k = a.className,
                    l = c.default.isValidElement(d),
                    m = f({
                        hasIcon: l,
                        severity: void 0 === g ? "default" : g,
                        variant: void 0 === h ? "contained" : h
                    }, {
                        props: {
                            classes: (0, e.f)(j, k)
                        }
                    }),
                    n = m.classes,
                    o = n.root,
                    p = n.iconSize,
                    q = m.cx,
                    r = l ? c.default.cloneElement(d, {
                        className: q(d.props.className, p)
                    }) : null;
                return c.default.createElement("div", {
                    className: o,
                    ref: b
                }, r, i)
            });
        a.s(["f", 0, g], 887545)
    }, 118413, a => {
        var b = a.i(366157);
        let c = (0, b.f)({
                namespace: "creator-analytics",
                name: "ownershipWatermarkV4Enabled",
                defaultValue: !1
            }),
            d = (0, b.f)({
                namespace: "creator-analytics",
                name: "analyticsChartLoadEventstreamEnabled",
                defaultValue: !1
            }),
            e = (0, b.f)({
                namespace: "creator-analytics",
                name: "isLimitedAnalyticsAdminMonitoringNavigationEnabled",
                defaultValue: !1
            }),
            f = (0, b.f)({
                namespace: "creator-analytics",
                name: "visibleAssetIdInPersonalizationEnabled",
                defaultValue: !1
            }),
            g = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentationTemplatesEnabled",
                defaultValue: !1
            }),
            h = (0, b.f)({
                namespace: "creator-analytics",
                name: "isCustomMetricsBackendEnabled",
                defaultValue: !1
            }),
            i = (0, b.f)({
                namespace: "creator-analytics",
                name: "isCustomMetricMdeEnabled",
                defaultValue: !1
            }),
            j = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentTargetingEnabled",
                defaultValue: !0
            }),
            k = (0, b.f)({
                namespace: "creator-analytics",
                name: "isTargetingConfigsEnabled",
                defaultValue: !0
            }),
            l = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentNullControlValueEnabled",
                defaultValue: !0
            }),
            m = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentRolloutEnabled",
                defaultValue: !0
            }),
            n = (0, b.f)({
                namespace: "creator-analytics",
                name: "IsGeneralBreakGlassBannerEnabled",
                defaultValue: !1
            }),
            o = (0, b.f)({
                namespace: "creator-analytics",
                name: "IsMonetizationBreakGlassBannerEnabled",
                defaultValue: !1
            }),
            p = (0, b.f)({
                namespace: "creator-analytics",
                name: "isPlayerFeedbackExampleCommentsEnabled",
                defaultValue: !1
            }),
            q = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAnalyticsAssistantSummaryReportChatEnabled",
                defaultValue: !1
            }),
            r = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAnalyticsAssistantChatHistoryEnabled",
                defaultValue: !1
            }),
            s = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAnalyticsAssistantChatEnabled",
                defaultValue: !1
            }),
            t = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAnalyticsAssistantStreamSilenceRecoveryEnabled",
                defaultValue: !1
            }),
            u = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAnalyticsAssistantIssueBannerEnabled",
                defaultValue: !1
            }),
            v = (0, b.f)({
                namespace: "creator-analytics",
                name: "showCreatorRewardsReportingDisclaimer",
                defaultValue: !1
            }),
            w = (0, b.f)({
                namespace: "creator-analytics",
                name: "isRotraceMetricEnabled",
                defaultValue: !1
            }),
            x = (0, b.f)({
                namespace: "creator-analytics",
                name: "isTelemetryMigrationEnabled",
                defaultValue: !1
            }),
            y = (0, b.f)({
                namespace: "creator-analytics",
                name: "showVideoServiceDashboard",
                defaultValue: !1
            }),
            z = (0, b.f)({
                namespace: "creator-analytics",
                name: "isTreemapColorBySiblingProportionEnabled",
                defaultValue: !1
            }),
            A = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAssistantChartOverflowMenuEnabled",
                defaultValue: !1
            }),
            B = (0, b.f)({
                namespace: "creator-analytics",
                name: "isAnalyticsMetricAwareYAxisFormatterEnabled",
                defaultValue: !1
            }),
            C = (0, b.f)({
                namespace: "creator-analytics",
                name: "isCustomDashboardsLocalStorageEnabled",
                defaultValue: !1
            }),
            D = (0, b.f)({
                namespace: "creator-analytics",
                name: "isJourneyEventsEnabled",
                defaultValue: !0
            }),
            E = (0, b.f)({
                namespace: "creator-analytics",
                name: "isClientSessionsEnabled",
                defaultValue: !1
            }),
            F = (0, b.f)({
                namespace: "creator-analytics",
                name: "isEhdResultsEnabled",
                defaultValue: !1
            }),
            G = (0, b.f)({
                namespace: "creator-analytics",
                name: "isEhdResultsAlwaysFetched",
                defaultValue: !1
            }),
            H = (0, b.f)({
                namespace: "creator-analytics",
                name: "isMetricVariantChartStateEnabled",
                defaultValue: !1
            }),
            I = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentSegmentationEnabled",
                defaultValue: !1
            }),
            J = (0, b.f)({
                namespace: "creator-analytics",
                name: "deferAnalyticsDataUntilVisible",
                defaultValue: !1
            }),
            K = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentSampleSizeEnabled",
                defaultValue: !1
            }),
            L = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentMetricsV2Enabled",
                defaultValue: !1
            }),
            M = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentLiftChartEnabled",
                defaultValue: !1
            }),
            N = (0, b.f)({
                namespace: "creator-analytics",
                name: "isExperimentSignificanceCaasEnabled",
                defaultValue: !1
            }),
            O = (0, b.f)({
                namespace: "creator-analytics",
                name: "isClientSessionDetailsV2Enabled",
                defaultValue: !1
            }),
            P = (0, b.f)({
                namespace: "creator-analytics",
                name: "isObservabilityDataCapturesEnabled",
                defaultValue: !1
            }),
            Q = (0, b.f)({
                namespace: "creator-analytics",
                name: "observabilityInsightMock",
                defaultValue: ""
            }),
            R = (0, b.f)({
                namespace: "creator-analytics",
                name: "observabilityInsightMockSessionList",
                defaultValue: ""
            }),
            S = (0, b.f)({
                namespace: "creator-analytics",
                name: "isRaqiv2RequestQueryEnabled",
                defaultValue: !1
            });
        a.s(["$", 0, Q, "C", 0, M, "D", 0, u, "E", 0, I, "G", 0, d, "H", 0, g, "I", 0, c, "J", 0, t, "L", 0, w, "P", 0, P, "R", 0, L, "S", 0, m, "T", 0, v, "U", 0, l, "V", 0, x, "W", 0, z, "X", 0, p, "Y", 0, S, "Z", 0, J, "a", 0, s, "b", 0, B, "c", 0, y, "d", 0, K, "e", 0, o, "f", 0, k, "i", 0, F, "j", 0, j, "k", 0, G, "l", 0, H, "m", 0, h, "n", 0, f, "o", 0, r, "p", 0, n, "q", 0, i, "r", 0, E, "s", 0, e, "t", 0, R, "u", 0, N, "v", 0, q, "w", 0, A, "x", 0, D, "y", 0, C, "z", 0, O])
    }, 97782, a => {
        var b = a.i(730530),
            c = a.i(881670);
        let d = {
                path: "/monetization/overview",
                pathPattern: /\/monetization\/overview/,
                title: (0, b.Q)("Heading.Monetization", c.f.Analytics)
            },
            e = {
                path: "/dashboard/analytics",
                pathPattern: /\/dashboard\/analytics/,
                title: (0, b.Q)("Heading.Analytics", c.f.Navigation)
            },
            f = {
                path: "/experiments",
                pathPattern: /\/experiments(?!\/)/,
                title: (0, b.Q)("Heading.Experiments", c.f.Navigation)
            },
            g = {
                path: "/monetization/developer-products",
                pathPattern: /\/monetization\/developer-products/,
                title: (0, b.Q)("Label.DeveloperProducts", c.f.Navigation),
                group: d
            },
            h = {
                path: "/monetization/passes",
                pathPattern: /\/monetization\/passes/,
                title: (0, b.Q)("Label.GamePasses", c.f.Navigation),
                group: d
            },
            i = {
                path: "/monetization/avatar-items",
                pathPattern: /\/monetization\/avatar-items/,
                title: (0, b.Q)("Label.ThirdPartyAvatarItemCommissions", c.f.Navigation),
                group: d
            },
            j = {
                path: "/creations/catalog",
                pathPattern: /\/creations\/catalog/,
                title: (0, b.Q)("Heading.ItemAnalytics", c.f.Analytics)
            },
            k = {
                path: "/monetization/immersive-ads",
                pathPattern: /\/monetization\/immersive-ads/,
                title: (0, b.Q)("Heading.Ads", c.f.Navigation),
                group: d
            },
            l = {
                path: "/monetization/subscriptions",
                pathPattern: /\/monetization\/subscriptions/,
                title: (0, b.Q)("Heading.Subscriptions", c.f.Navigation),
                group: d
            },
            m = {
                path: "/analytics/memory-stores",
                pathPattern: /\/analytics\/memory-stores/,
                title: (0, b.Q)("Heading.MemoryStores", c.f.Navigation)
            },
            n = {
                path: "/analytics/queue-service",
                pathPattern: /\/analytics\/queue-service/,
                title: (0, b.Q)("Heading.QueueService", c.f.Navigation)
            },
            o = {
                path: "/analytics/data-stores",
                pathPattern: /\/analytics\/data-stores/,
                title: (0, b.Q)("Heading.DataStores", c.f.Navigation)
            },
            p = {
                path: "/analytics/http-service",
                pathPattern: /\/analytics\/http-service/,
                title: (0, b.Q)("Heading.HttpService", c.f.Navigation)
            },
            q = {
                path: "/analytics/messaging-service",
                pathPattern: /\/analytics\/messaging-service/,
                title: (0, b.Q)("Heading.MessagingService", c.f.Navigation)
            },
            r = {
                path: "/analytics/speech-to-text",
                pathPattern: /\/analytics\/speech-to-text/,
                title: (0, b.Q)("Heading.SpeechToText", c.f.Navigation)
            },
            s = {
                path: "/analytics/text-to-speech",
                pathPattern: /\/analytics\/text-to-speech/,
                title: (0, b.Q)("Heading.TextToSpeech", c.f.Navigation)
            },
            t = {
                path: "/analytics/video-service",
                pathPattern: /\/analytics\/video-service/,
                title: (0, b.Q)("Heading.VideoService", c.f.Navigation)
            },
            u = {
                path: "/analytics/badge-service",
                pathPattern: /\/analytics\/badge-service/,
                title: (0, b.Q)("Heading.BadgeService", c.f.Navigation)
            },
            v = {
                path: "/monetization/creator-rewards",
                pathPattern: /\/monetization\/creator-rewards/,
                title: (0, b.Q)("Heading.CreatorRewards", c.f.Navigation),
                group: d
            },
            w = {
                path: "/monetization/roblox-plus",
                pathPattern: /\/monetization\/roblox-plus/,
                title: (0, b.Q)("Heading.RobloxPlusDeveloperProgram", c.f.Navigation),
                group: d
            },
            x = {
                path: "/analytics/performance",
                pathPattern: /\/analytics\/performance/,
                title: (0, b.Q)("Heading.Performance", c.f.Navigation)
            },
            y = {
                path: "/analytics/crashes",
                pathPattern: /\/analytics\/crashes/,
                title: (0, b.Q)("Heading.Crashes", c.f.Analytics)
            },
            z = {
                path: "/analytics/errors",
                pathPattern: /\/analytics\/errors/,
                title: (0, b.Q)("Heading.ErrorReport", c.f.Navigation)
            },
            A = {
                path: "/analytics/audience",
                pathPattern: /\/analytics\/audience/,
                title: (0, b.Q)("Heading.Demographics", c.f.Navigation)
            },
            B = {
                path: "/analytics/economy",
                pathPattern: /\/analytics\/economy/,
                title: (0, b.Q)("Heading.Economy", c.f.Navigation)
            },
            C = {
                path: "/analytics/funnels",
                pathPattern: /\/analytics\/funnels/,
                title: (0, b.Q)("Heading.Funnels", c.f.Navigation)
            },
            D = {
                path: "/analytics/explore",
                pathPattern: /\/analytics\/explore/,
                title: (0, b.Q)("Heading.Explore", c.f.Navigation)
            },
            E = {
                path: "/analytics/dashboards",
                pathPattern: /\/analytics\/dashboards/,
                title: (0, b.Q)("Heading.CustomDashboards", c.f.Navigation)
            },
            F = {
                path: "/analytics/retention",
                pathPattern: /\/analytics\/retention/,
                title: (0, b.Q)("Heading.Retention", c.f.Navigation)
            },
            G = {
                path: "/analytics/engagement",
                pathPattern: /\/analytics\/engagement/,
                title: (0, b.Q)("Heading.Engagement", c.f.Navigation)
            },
            H = {
                path: "/analytics/acquisition",
                pathPattern: /\/analytics\/acquisition/,
                title: (0, b.Q)("Heading.Acquisition", c.f.Navigation),
                group: e
            },
            I = {
                path: "/analytics/acquisition?tab=homeRecommendations",
                pathPattern: /\/analytics\/acquisition\?tab=homeRecommendations/,
                title: (0, b.Q)("Heading.Acquisition", c.f.Navigation),
                group: e
            },
            J = {
                path: "/analytics/custom",
                pathPattern: /\/analytics\/custom/,
                title: (0, b.Q)("Heading.CustomEvents", c.f.Navigation)
            },
            K = {
                path: "/analytics/journeys",
                pathPattern: /\/analytics\/journeys/,
                title: (0, b.Q)("Heading.Journeys", c.f.Navigation)
            },
            L = {
                path: "/analytics/journeys/create",
                pathPattern: /\/analytics\/journeys\/create/,
                title: (0, b.Q)("Heading.JourneyEventsConfigCreate", c.f.Navigation)
            },
            M = {
                path: "/analytics/journeys/edit",
                pathPattern: /\/analytics\/journeys\/edit/,
                title: (0, b.Q)("Heading.JourneyEventsConfigCreate", c.f.Navigation)
            },
            N = {
                path: "/analytics/journeys/view",
                pathPattern: /\/analytics\/journeys\/view/,
                title: (0, b.Q)("Heading.Journeys", c.f.Navigation)
            },
            O = {
                path: "/feedback",
                pathPattern: /\/feedback/,
                title: (0, b.Q)("Heading.Feedback", c.f.PlayerFeedback)
            },
            P = {
                path: "/configs/history",
                pathPattern: /\/configs\/history/,
                title: (0, b.Q)("Heading.ConfigsHistory", c.f.Navigation),
                titleOverrideForIAM2: (0, b.Q)("Heading.ConfigHistory", c.f.Navigation)
            },
            Q = {
                path: "/configs",
                pathPattern: /\/configs(?!\/)/,
                title: (0, b.Q)("Heading.Configs", c.f.Navigation)
            },
            R = {
                path: "/configs/config-create",
                pathPattern: /\/configs\/config-create/,
                title: (0, b.Q)("Heading.ConfigCreate", c.f.Navigation)
            },
            S = {
                path: "/alerts",
                pathPattern: /\/alerts(?!\/)/,
                title: (0, b.Q)("Heading.Alerts", c.f.Navigation)
            },
            T = {
                path: "/alerts/create",
                pathPattern: /\/alerts\/create/,
                title: (0, b.Q)("Heading.CreateAlert", c.f.ExperienceAlerts)
            },
            U = {
                path: "/alerts",
                pathPattern: /\/alerts\/\d+\/configure$/,
                title: (0, b.Q)("Heading.ConfigureAlert", c.f.Navigation)
            },
            V = {
                path: "/matchmaking",
                pathPattern: /\/matchmaking/,
                title: (0, b.Q)("Heading.CustomMatchmaking", c.f.Matchmaking)
            },
            W = {
                path: "/monetization/commerce",
                pathPattern: /\/monetization\/commerce/,
                title: (0, b.Q)("Heading.Commerce", c.f.Navigation),
                group: d
            },
            X = {
                path: "/analytics/assistant",
                pathPattern: /\/analytics\/assistant/,
                title: (0, b.Q)("Heading.Assistant", c.f.Analytics)
            },
            Y = {
                path: "/analytics/agent",
                pathPattern: /\/analytics\/agent/,
                title: (0, b.Q)("Heading.Assistant", c.f.Analytics)
            },
            Z = {
                path: "/analytics/ai-chat",
                pathPattern: /\/analytics\/ai-chat/,
                title: (0, b.Q)("Heading.Assistant", c.f.Analytics)
            },
            $ = {
                path: "/experiments/experiment-create",
                pathPattern: /\/experiments\/experiment-create/,
                title: (0, b.Q)("Heading.ExperimentsCreate", c.f.Navigation),
                titleOverrideForIAM2: (0, b.o)("Heading.Experimentation"),
                group: f
            },
            _ = {
                path: "/recommendation-service",
                pathPattern: /\/recommendation-service/,
                title: (0, b.Q)("Heading.RecommendationService", c.f.Navigation)
            },
            aa = {
                path: "/safety/overview",
                pathPattern: /\/safety\/overview/,
                title: (0, b.Q)("Heading.SafetyOverview", c.f.Analytics),
                titleOverrideForIAM2: (0, b.Q)("Heading.Safety", c.f.Navigation)
            },
            ab = {
                path: "/overview",
                pathPattern: /\/overview(?![/\w])/,
                title: (0, b.Q)("Heading.Overview", c.f.Navigation)
            },
            ac = {
                path: "/thumbnails",
                pathPattern: /\/places\/\d+\/thumbnails$/,
                title: (0, b.Q)("Heading.Thumbnails", c.f.Navigation)
            },
            ad = {
                path: "/notifications",
                pathPattern: /\/notifications/,
                title: (0, b.Q)("Heading.Notifications", c.f.Navigation)
            },
            ae = {
                path: "/analytics/generative-ai",
                pathPattern: /\/analytics\/generative-ai/,
                title: (0, b.Q)("Heading.GenerativeAI", c.f.Navigation)
            },
            af = {
                path: "/monetization/avatar-creation-tokens",
                pathPattern: /\/monetization\/avatar-creation-tokens/,
                title: (0, b.Q)("Heading.AvatarCreationTokens", c.f.AvatarAnalytics),
                titleOverrideForIAM2: (0, b.Q)("Heading.AvatarCreationTokens", c.f.Navigation),
                group: d
            },
            ag = [I, H, G, F, d, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, ae, v, w, x, y, z, A, B, C, K, L, M, N, D, E, J, X, Y, Z, O, P, Q, R, V, W, aa, ab, e, f, $, _, ac, ad, T, U, S, af];
        a.s(["Ap", 0, f, "Bt", 0, m, "Cu", 0, s, "D2", 0, t, "DH", 0, W, "Em", 0, V, "FO", 0, H, "IQ", 0, n, "Iv", 0, D, "Iw", 0, O, "Kh", 0, k, "N$", 0, I, "Np", 0, J, "PS", 0, T, "P_", 0, G, "Pu", 0, z, "Q3", 0, Y, "Vs", 0, q, "Xe", 0, x, "Ya", 0, C, "aQ", 0, y, "bm", 0, F, "bw", 0, $, "c3", 0, ab, "dX", 0, E, "du", 0, d, "e_", 0, M, "fX", 0, h, "g1", 0, U, "gX", 0, A, "ib", 0, e, "is", 0, w, "j$", 0, i, "jY", 0, p, "jc", 0, o, "jd", 0, aa, "k7", 0, r, "kL", 0, L, "kg", 0, af, "ko", 0, N, "l9", 0, Z, "m2", 0, Q, "md", 0, u, "nu", 0, P, "p_", 0, ae, "pj", 0, _, "rJ", 0, ad, "rS", 0, K, "rf", 0, S, "t", 0, l, "th", 0, v, "uv", 0, g, "vH", 0, B, "xG", 0, X, "xL", 0, function(a) {
            return ag.find(b => b.pathPattern.test(a))
        }])
    }, 894854, a => {
        var b = a.i(893949);
        a.s(["f", () => b.U])
    }, 767112, a => {
        var b = a.i(726474);
        a.s(["f", 0, b])
    }, 174528, 271773, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(260241),
            e = a.i(776203),
            f = a.i(813428),
            g = a.i(903351),
            h = a.i(910272),
            i = a.i(415858),
            j = function(a, b) {
                return (j = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function k(a, b, c, d) {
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

        function l(a, b) {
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

        function m(a) {
            if (void 0 !== a) return null === a ? null : {
                userId: a.userId,
                featureName: a.featureName,
                namespace: a.namespace
            }
        }
        "function" == typeof SuppressedError && SuppressedError;
        var n = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return function(a, b) {
                if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                function c() {
                    this.constructor = a
                }
                j(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
            }(b, a), b.prototype.accessManagementAPIGetFeatureAccessRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.featureNames && (c.featureNames = a.featureNames), void 0 !== a.namespace && (c.namespace = a.namespace), void 0 !== a.extraParameters && (c.extraParameters = a.extraParameters), d = {}, [4, this.request({
                                    path: "/v1/feature-access",
                                    schemaPath: "/v1/feature-access",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetFeatureAccess = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIGetFeatureAccessRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetPairwiseFeatureAccessRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.featureName && (c.featureName = a.featureName), void 0 !== a.namespace && (c.namespace = a.namespace), void 0 !== a.targetUserId && (c.targetUserId = a.targetUserId), a.otherUserIds && (c.otherUserIds = a.otherUserIds), d = {}, [4, this.request({
                                    path: "/v1/pairwise-feature-access",
                                    schemaPath: "/v1/pairwise-feature-access",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetPairwiseFeatureAccess = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIGetPairwiseFeatureAccessRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetRCCOwnerFeatureAccessRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.featureNames && (c.featureNames = a.featureNames), void 0 !== a.namespace && (c.namespace = a.namespace), void 0 !== a.extraParameters && (c.extraParameters = a.extraParameters), d = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), [4, this.request({
                                    path: "/v1/rcc-owner-feature-access",
                                    schemaPath: "/v1/rcc-owner-feature-access",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetRCCOwnerFeatureAccess = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIGetRCCOwnerFeatureAccessRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetRCCUserFeatureAccessRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.featureNames && (c.featureNames = a.featureNames), void 0 !== a.userId && (c.userId = a.userId), void 0 !== a.namespace && (c.namespace = a.namespace), void 0 !== a.extraParameters && (c.extraParameters = a.extraParameters), d = {}, void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), void 0 !== a.robloxGameId && null !== a.robloxGameId && (d["Roblox-Game-Id"] = String(a.robloxGameId)), [4, this.request({
                                    path: "/v1/rcc-user-feature-access",
                                    schemaPath: "/v1/rcc-user-feature-access",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetRCCUserFeatureAccess = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIGetRCCUserFeatureAccessRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetRCCUserFeatureEvaluationRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json", void 0 !== a.robloxPlaceId && null !== a.robloxPlaceId && (d["Roblox-Place-Id"] = String(a.robloxPlaceId)), void 0 !== a.robloxGameId && null !== a.robloxGameId && (d["Roblox-Game-Id"] = String(a.robloxGameId)), [4, this.request({
                                    path: "/v1/rcc-user-feature-evaluation",
                                    schemaPath: "/v1/rcc-user-feature-evaluation",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            requests: void 0 === a.requests ? void 0 : null === a.requests ? null : a.requests.map(m)
                                        }
                                    }(a.accessManagementAPIGetRCCUserFeatureEvaluationRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetRCCUserFeatureEvaluation = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIGetRCCUserFeatureEvaluationRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetUpsellFeatureAccessRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.featureName && (c.featureName = a.featureName), void 0 !== a.namespace && (c.namespace = a.namespace), void 0 !== a.extraParameters && (c.extraParameters = a.extraParameters), void 0 !== a.successfulActions && (c.successfulActions = a.successfulActions), d = {}, [4, this.request({
                                    path: "/v1/upsell-feature-access",
                                    schemaPath: "/v1/upsell-feature-access",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIGetUpsellFeatureAccess = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIGetUpsellFeatureAccessRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIPostPairwiseFeatureAccessRaw = function(a, b) {
                return k(this, void 0, void 0, function() {
                    var c, d, e;
                    return l(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json", [4, this.request({
                                    path: "/v1/pairwise-feature-access",
                                    schemaPath: "/v1/pairwise-feature-access",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            featureName: a.featureName,
                                            namespace: a.namespace,
                                            targetUserId: a.targetUserId,
                                            otherUserIds: a.otherUserIds
                                        }
                                    }(a.accessManagementAPIPostPairwiseFeatureAccessRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new i.V(e)]
                        }
                    })
                })
            }, b.prototype.accessManagementAPIPostPairwiseFeatureAccess = function() {
                return k(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), l(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.accessManagementAPIPostPairwiseFeatureAccessRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b
        }(i._);
        a.s(["f", 0, n], 271773);
        var o = a.i(884399);
        let p = new Map,
            q = new Map,
            r = a => {
                let b = q.get(a);
                return b || (b = new o.f(new i.x({
                    basePath: a,
                    credentials: "include",
                    enableMrRouter: !0
                })), q.set(a, b)), b
            },
            s = () => !("u" < typeof navigator) && !!navigator.globalPrivacyControl;
        class t {
            updateCookiePreferences(a) {
                this.currentCookiePreferences = {
                    ...a
                }
            }
            hasCookiePreferencesChanged() {
                return Array.from(new Set([...Object.keys(this.currentCookiePreferences), ...Object.keys(this.initialCookiePreferences)])).some(a => this.currentCookiePreferences[a] !== this.initialCookiePreferences[a])
            }
            getGpcState() {
                let a = s(),
                    b = this.hasCookiePreferencesChanged();
                return {
                    isGpcDetected: a,
                    initialGpcState: this.initialGpcState,
                    hasUserMadeCookieChanges: b,
                    scenario: a ? b ? "signal-with-changes" : "signal-honored" : "no-signal"
                }
            }
            initializeEvidon(a) {
                var b;
                let c;
                a && ((async a => {
                    var b, c;
                    if (a && (null == (c = window.evidon) || null == (b = c.notice) ? void 0 : b.showOptions)) try {
                        window.evidon.notice.showOptions()
                    } catch (a) {
                        console.error("Failed to call Evidon API:", a)
                    }
                })(a).catch(a => {
                    console.error("Failed to call Evidon API:", a)
                }), this.evidonCleanup = (b = () => {}, c = () => {
                    try {
                        var a, c;
                        (null == (c = window.evidon) || null == (a = c.notice) ? void 0 : a.userGpcEnabled) !== void 0 && b(window.evidon.notice.userGpcEnabled)
                    } catch (a) {
                        console.error("Failed to extract GPC signal from Evidon event:", a)
                    }
                }, window.addEventListener("evidon-consent-change", c), () => {
                    window.removeEventListener("evidon-consent-change", c)
                }))
            }
            cleanup() {
                this.evidonCleanup && (this.evidonCleanup(), this.evidonCleanup = null)
            }
            constructor(a = {}) {
                (0, e._)(this, "initialGpcState", void 0), (0, e._)(this, "evidonCleanup", null), (0, e._)(this, "initialCookiePreferences", void 0), (0, e._)(this, "currentCookiePreferences", void 0), this.initialGpcState = s(), this.initialCookiePreferences = {
                    ...a
                }, this.currentCookiePreferences = {
                    ...a
                }
            }
        }
        var u = a.i(79187),
            v = a.i(446475),
            w = a.i(47277),
            x = a.i(870999),
            y = a.i(67243),
            z = a.i(814975);
        let A = (0, y.f)()(() => ({
                container: {
                    textAlign: "center",
                    paddingTop: "20px",
                    paddingBottom: "20px",
                    width: "100%",
                    marginTop: "0",
                    marginBottom: "0"
                },
                link: {
                    textDecoration: "none",
                    display: "inline-flex",
                    alignItems: "center",
                    cursor: "pointer",
                    "&:hover": {
                        textDecoration: "underline"
                    },
                    "&:visited": {
                        color: "inherit"
                    }
                },
                icon: {
                    marginLeft: "8px",
                    verticalAlign: "middle",
                    height: "16px",
                    width: "auto"
                }
            })),
            B = "Title.GpcDetected",
            C = "Body.GpcDetectedSettingDisabledIneligible",
            D = "Body.GpcDetectedSettingDisabledEligible",
            E = "Body.GpcDetectedSettingEnabledIneligible",
            F = "Body.GpcMissingSettingIneligible",
            G = (0, y.f)()(() => ({
                modalLink: {
                    color: "inherit",
                    textDecoration: "none",
                    "&:hover": {
                        textDecoration: "underline"
                    },
                    "&:focus": {
                        textDecoration: "underline"
                    }
                },
                inlineLink: {
                    display: "inline-flex",
                    alignItems: "center"
                },
                inlineIcon: {
                    marginLeft: "8px",
                    height: "16px",
                    width: "auto",
                    verticalAlign: "middle"
                }
            })),
            H = a => {
                var d, e;
                let {
                    gpcState: h,
                    modalData: i,
                    translate: j,
                    translateHTML: k,
                    handleClose: l,
                    privacyPreferencesUrl: m,
                    modalLinkClass: n
                } = a, {
                    user: o
                } = (0, z.f)(), p = !!o, q = null != (d = null == i ? void 0 : i.isAdsSellShareDataEnabled) && d, r = null != (e = null == i ? void 0 : i.canUserManageAdsSettings) && e, s = (0, c.useCallback)(a => {
                    window.location.pathname.includes("/my/account") && (a.preventDefault(), window.location.href = m)
                }, [m]), t = (0, c.useCallback)(a => (0, b.jsx)(v.f, {
                    href: "https://en.help.roblox.com/hc/articles/28943243301780",
                    target: "_blank",
                    rel: "noreferrer",
                    className: n,
                    children: a
                }), [n]), u = (0, c.useCallback)(a => (0, b.jsx)(v.f, {
                    href: m,
                    className: n,
                    onClick: s,
                    children: a
                }), [m, n, s]), w = (0, c.useMemo)(() => (0, b.jsx)("br", {}), []), x = (0, c.useCallback)((a, d) => {
                    let e = (j(a, {
                            link: "",
                            hrefEnd: ""
                        }) || "").replaceAll(/{link}/g, "").replaceAll(/{hrefEnd}/g, ""),
                        f = e.split(/{aTagWithHref}|{aTagEnd}/),
                        g = a => {
                            let d = a.split(/{lineBreak}/);
                            return 1 === d.length ? a : (0, b.jsx)(b.Fragment, {
                                children: d.map((a, e) => {
                                    let f = "linebreak-".concat(e, "-").concat(a.substring(0, 10));
                                    return (0, b.jsxs)(c.Fragment, {
                                        children: [a, e < d.length - 1 && w]
                                    }, f)
                                })
                            })
                        };
                    return 3 === f.length ? (0, b.jsxs)(b.Fragment, {
                        children: [g(f[0]), d(f[1]), g(f[2])]
                    }) : g(e)
                }, [j, w]);
                return (0, b.jsxs)(b.Fragment, {
                    children: [(0, b.jsxs)(f.K, {
                        children: [(0, b.jsx)(f.F, {
                            className: "text-heading-small",
                            children: h.isGpcDetected ? j(B) || "" : j("Title.NoGpcDetected") || ""
                        }), (0, b.jsx)("div", {
                            className: "text-body-medium",
                            children: (() => {
                                if (!p) {
                                    let a = [{
                                            opening: "aTagStart",
                                            closing: "aTagEnd",
                                            content: t
                                        }],
                                        b = {
                                            lineBreak: w
                                        };
                                    return h.isGpcDetected ? q ? k(E, a, b) : k(C, a, b) : k(F, a, b)
                                }
                                if (!h.isGpcDetected) return r ? x("Body.GpcMissingSettingEligible", u) : k(F, [{
                                    opening: "aTagStart",
                                    closing: "aTagEnd",
                                    content: t
                                }], {
                                    lineBreak: w
                                });
                                if (q) return r ? x("Body.GpcDetectedSettingEnabledEligible", u) : k(E, [{
                                    opening: "aTagStart",
                                    closing: "aTagEnd",
                                    content: t
                                }], {
                                    lineBreak: w
                                });
                                let a = r ? {
                                    tags: [{
                                        opening: "aTagWithHref",
                                        closing: "aTagEnd",
                                        content: u
                                    }],
                                    args: {
                                        lineBreak: w
                                    }
                                } : {
                                    tags: [{
                                        opening: "aTagStart",
                                        closing: "aTagEnd",
                                        content: t
                                    }],
                                    args: {
                                        lineBreak: w
                                    }
                                };
                                if ("signal-with-changes" === h.scenario) return r ? x(D, u) : k(C, a.tags, a.args);
                                let b = r ? D : C;
                                return r ? x(b, u) : k(b, a.tags, a.args)
                            })()
                        })]
                    }), (0, b.jsx)(f.c, {
                        className: "width-full",
                        children: (0, b.jsx)(g.f, {
                            className: "width-full",
                            size: "Large",
                            variant: "Emphasis",
                            onClick: l,
                            children: j("Action.Ok") || ""
                        })
                    })]
                })
            },
            I = a => {
                let {
                    inline: e = !1
                } = a, {
                    translate: g,
                    translateHTML: j
                } = (0, u.A)(), k = (0, u.z)(), l = (0, d.a)().preferences, m = (0, c.useRef)(null), o = (0, c.useRef)(!1), [q, s] = (0, c.useState)(!1), {
                    classes: {
                        container: v
                    }
                } = A(), {
                    classes: y
                } = G(), C = (0, c.useCallback)(() => {
                    if ("u" < typeof document) return {};
                    let a = document.cookie.split("; ").find(a => a.startsWith("RBXcb="));
                    if (!a) return {};
                    let b = a.substring(6),
                        c = b;
                    try {
                        c = decodeURIComponent(b)
                    } catch (a) {}
                    let d = {};
                    return c.split("&").forEach(a => {
                        let [b, c] = a.split("=");
                        b && (d[b] = "true" === c)
                    }), d
                }, []), [D, E] = (0, c.useState)({
                    isGpcDetected: !1,
                    initialGpcState: !1,
                    hasUserMadeCookieChanges: !1,
                    scenario: "no-signal"
                });
                (0, c.useEffect)(() => () => {
                    m.current && m.current.cleanup()
                }, []), (0, c.useEffect)(() => {
                    if (q && !o.current) {
                        let a = C();
                        m.current = new t(Object.keys(a).length > 0 ? a : l), o.current = !0, E(m.current.getGpcState())
                    }
                }, [q, l, C]), (0, c.useEffect)(() => {
                    if (m.current) {
                        let a = C(),
                            b = Object.keys(a).length > 0 ? a : l;
                        m.current.updateCookiePreferences(b);
                        let c = m.current.getGpcState();
                        E(a => a.scenario !== c.scenario || a.isGpcDetected !== c.isGpcDetected || a.hasUserMadeCookieChanges !== c.hasUserMadeCookieChanges ? c : a)
                    }
                }, [l, C]), (0, c.useEffect)(() => {
                    if (!m.current) return;
                    let a = setInterval(() => {
                        if (m.current) {
                            let a = C(),
                                b = Object.keys(a).length > 0 ? a : l;
                            m.current.updateCookiePreferences(b);
                            let c = m.current.getGpcState();
                            E(a => a.scenario !== c.scenario || a.isGpcDetected !== c.isGpcDetected || a.hasUserMadeCookieChanges !== c.hasUserMadeCookieChanges ? c : a)
                        }
                    }, 2e3);
                    return () => clearInterval(a)
                }, [l, C]);
                let {
                    user: F
                } = (0, z.f)(), I = !!F, {
                    data: J,
                    isLoading: K
                } = (a => {
                    let {
                        showModal: b,
                        gpcTrackerRef: c,
                        userSettingsApiBaseUrl: d,
                        apiGatewayBaseUrl: e,
                        isAuthenticated: f
                    } = a;
                    return (0, h.f)({
                        queryKey: ["yourPrivacyChoicesModal", b],
                        queryFn: async () => {
                            var a, b, g;
                            let h = null != (a = null == f ? void 0 : f()) && a,
                                j = null != (b = null == (g = c.current) ? void 0 : g.getGpcState()) ? b : {
                                    isGpcDetected: !1,
                                    scenario: "no-signal"
                                },
                                {
                                    isGpcDetected: k
                                } = j;
                            h && k && await (async a => {
                                let b = r(a);
                                try {
                                    await b.userSettingsApiSetGlobalPrivacyControl()
                                } catch (b) {
                                    let a = b instanceof Error ? b.message : "Unknown error";
                                    throw Error("Failed to set Global Privacy Control: ".concat(a), {
                                        cause: b
                                    })
                                }
                            })(d);
                            let l = !1;
                            if (h) try {
                                let {
                                    access: a
                                } = await (async (a, b, c) => {
                                    let d, e, f = (d = "".concat(a, "/access-management"), (e = p.get(d)) || (e = new n(new i.x({
                                        basePath: d,
                                        credentials: "include",
                                        enableMrRouter: !0
                                    })), p.set(d, e)), e);
                                    try {
                                        let a = await f.accessManagementAPIGetUpsellFeatureAccessRaw({
                                            featureName: b,
                                            namespace: c
                                        });
                                        return await a.raw.json()
                                    } catch (b) {
                                        let a = b instanceof Error ? b.message : "Unknown error";
                                        throw Error("Failed to check feature access: ".concat(a), {
                                            cause: b
                                        })
                                    }
                                })(e, "ShouldShowAdsSettings", "account_management/UserSettingsPolicy");
                                l = "Granted" === a
                            } catch (a) {
                                console.error("Failed to check feature access:", a)
                            }
                            let m = !1;
                            if (h) try {
                                let a = await (async a => {
                                    let b = r(a);
                                    try {
                                        return await b.userSettingsApiGet({
                                            requestedUserSettings: "allowSellShareData"
                                        })
                                    } catch (b) {
                                        let a = b instanceof Error ? b.message : "Unknown error";
                                        throw Error("Failed to get user settings: ".concat(a), {
                                            cause: b
                                        })
                                    }
                                })(d);
                                m = "Enabled" === a.allowSellShareData
                            } catch (a) {
                                console.error("Failed to get user settings:", a)
                            } else if ("u" > typeof document) {
                                let a = document.cookie.split("; ").find(a => a.trim().startsWith("RBXcb="));
                                if (a) {
                                    let b = a.substring(6),
                                        c = b;
                                    try {
                                        c = decodeURIComponent(b)
                                    } catch (a) {}
                                    let d = c.split("&"),
                                        e = d.some(a => {
                                            let [b, c] = a.split("=");
                                            return "GoogleAnalytics" === b && "true" === c
                                        }),
                                        f = d.some(a => {
                                            let [b, c] = a.split("=");
                                            return "RBXSource" === b && "true" === c
                                        });
                                    (e || f) && (m = !0)
                                }
                            } return {
                                isGpcDetected: k,
                                canUserManageAdsSettings: l,
                                isAdsSellShareDataEnabled: m,
                                scenario: j.scenario
                            }
                        },
                        enabled: b,
                        gcTime: 0
                    })
                })({
                    showModal: q,
                    gpcTrackerRef: m,
                    userSettingsApiBaseUrl: (0, c.useMemo)(() => "".concat("https://apis.roblox.com", "/user-settings-api"), []),
                    apiGatewayBaseUrl: (0, c.useMemo)(() => "https://apis.roblox.com", []),
                    isAuthenticated: () => I
                }), L = (0, c.useMemo)(() => k.locale ? (0, u.f)(k.locale) : "en_us", [k.locale]), M = (0, c.useMemo)(() => {
                    let a = "/my/account#!/privacy/AdPreferences?locale=".concat(L);
                    return "https://www.roblox.com".concat(a)
                }, [L]), N = (0, c.useCallback)(a => {
                    a.preventDefault(), s(!0)
                }, []), O = (0, c.useCallback)(() => {
                    s(!1)
                }, []), P = g("Label.YourPrivacyChoices") || "", Q = (0, b.jsx)("button", {
                    type: "button",
                    onClick: N,
                    style: {
                        display: "inline-flex",
                        alignItems: "center",
                        background: "none",
                        border: "none",
                        padding: 0,
                        cursor: "pointer",
                        color: "inherit"
                    },
                    children: (0, b.jsxs)(w.f, {
                        variant: "footer",
                        color: "secondary",
                        component: "span",
                        children: [P, (0, b.jsx)("img", {
                            src: "".concat("https://assets.create.roblox.com/c3ff699370237e700358bf26912e82cf9cc581a1/assets", "/navigation/privacy_icon.png"),
                            alt: "",
                            style: {
                                marginLeft: "8px",
                                height: "16px",
                                width: "auto",
                                verticalAlign: "middle"
                            }
                        })]
                    })
                });
                return (0, b.jsxs)(b.Fragment, {
                    children: [e ? Q : (0, b.jsx)(x.f, {
                        classes: {
                            root: v
                        },
                        container: !0,
                        justifyContent: "center",
                        item: !0,
                        children: Q
                    }), (0, b.jsx)(f.N, {
                        open: q,
                        onOpenChange: O,
                        size: "Small",
                        isModal: !0,
                        hasCloseAffordance: !0,
                        closeLabel: g("Action.Close"),
                        children: (0, b.jsx)(f.d, {
                            children: K ? (0, b.jsxs)(f.K, {
                                children: [(0, b.jsx)(f.F, {
                                    className: "text-heading-small",
                                    children: g(B) || ""
                                }), (0, b.jsx)("div", {
                                    className: "text-body-medium",
                                    children: g("Description.Loading") || ""
                                })]
                            }) : (0, b.jsx)(H, {
                                gpcState: D,
                                modalData: J,
                                translate: g,
                                translateHTML: j,
                                handleClose: O,
                                privacyPreferencesUrl: M,
                                modalLinkClass: y.modalLink
                            })
                        })
                    })]
                })
            };
        a.s(["default", 0, a => {
            let {
                inline: c = !1
            } = a;
            try {
                return (0, b.jsx)(I, {
                    inline: c
                })
            } catch (a) {
                return console.error("Error rendering PrivacyChoicesFooterLink:", a), null
            }
        }], 174528)
    }, 86027, a => {
        var b = a.i(118413),
            c = a.i(726474);
        a.s(["E", 0, async a => c.dashboard.getServerManagementUrl(a, await (0, b.r)({
            universeId: a
        })), "Y", 0, a => a.includes("/observability/server-management")])
    }]);
})()

//# debugId=02ad9ffd-a47b-1c99-810d-d060bf39e348
//# sourceMappingURL=37hn962p5juot.js.map