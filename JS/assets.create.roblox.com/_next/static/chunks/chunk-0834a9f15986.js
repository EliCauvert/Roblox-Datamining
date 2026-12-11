;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "8544e143-3730-2d81-24d0-bb5bc3e53517")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 602635, a => {
        var b = a.i(776203),
            c = a.i(643766),
            d = a.i(314505),
            e = a.i(798731),
            f = a.i(67243),
            g = a.i(47277),
            h = a.i(870999),
            i = a.i(563947),
            j = a.i(455599),
            k = a.i(215680),
            l = a.i(828200),
            m = a.i(350898),
            n = a.i(522612),
            o = a.i(534516),
            p = a.i(433285),
            q = a.i(779767),
            r = a.i(170397),
            s = a.i(67422),
            t = a.i(52973),
            u = a.i(702467),
            v = a.i(39278),
            w = a.i(882541),
            x = a.i(104552),
            y = a.i(973136),
            z = a.i(161603),
            A = a.i(30322),
            B = a.i(399853),
            C = a.i(785280),
            D = a.i(566384),
            E = a.i(446475),
            F = a.i(223937),
            G = a.i(892700),
            H = a.i(461153),
            I = a.i(377673),
            J = a.i(183746),
            K = a.i(7618),
            L = a.i(157784),
            M = a.i(468718),
            N = a.i(888699),
            O = a.i(508434),
            P = a.i(255241),
            Q = a.i(670093),
            R = a.i(466e3),
            S = a.i(236072),
            T = a.i(814877),
            U = a.i(221380),
            V = a.i(144512),
            W = a.i(970095),
            X = a.i(775444),
            Y = a.i(455390),
            Z = a.i(717976),
            $ = a.i(219617),
            _ = a.i(969492),
            aa = a.i(954447),
            ab = a.i(465439),
            ac = a.i(997967),
            ad = a.i(870883),
            ae = a.i(846340),
            af = a.i(106863),
            ag = a.i(964212),
            ah = a.i(23029),
            ai = a.i(676550),
            aj = a.i(463655),
            ak = a.i(620637),
            al = a.i(673386),
            am = a.i(297871),
            an = a.i(672014),
            ao = a.i(381082),
            ap = a.i(518636),
            aq = a.i(425633),
            ar = a.i(189508),
            as = a.i(450620),
            at = a.i(859439),
            au = a.i(429686),
            av = a.i(662127),
            aw = a.i(442621),
            ax = a.i(712920),
            ay = a.i(7151),
            az = a.i(46378),
            aA = a.i(909231),
            aB = a.i(78748),
            aC = a.i(203252),
            aD = a.i(310846),
            aE = a.i(973100),
            aF = a.i(190020),
            aG = a.i(282206),
            aH = a.i(776949),
            aI = a.i(467419),
            aJ = a.i(447843),
            aK = a.i(672044),
            aL = a.i(632952),
            aM = a.i(658618),
            aN = a.i(47252),
            aO = a.i(973343),
            aP = a.i(128252),
            aQ = a.i(458451),
            aR = a.i(79187),
            aS = a.i(533414),
            aT = a.i(910272),
            aU = a.i(463146),
            aV = a.i(60584),
            aW = a.i(228096),
            aX = a.i(947024),
            aY = a.i(415858),
            aZ = a.i(110592),
            a$ = a.i(220100),
            a_ = a.i(663624),
            a0 = a.i(335020),
            a1 = a.i(296699),
            a2 = a.i(354650),
            a3 = a.i(962310),
            a4 = a.i(307640),
            a5 = a.i(903351),
            a6 = a.i(249024),
            a7 = a.i(590404),
            a8 = a.i(437987),
            a9 = a.i(303433),
            ba = a.i(865811),
            bb = a.i(813428),
            bc = a.i(94331),
            bd = a.i(218701),
            be = a.i(860663),
            bf = a.i(16782),
            bg = a.i(969013),
            bh = a.i(372617),
            bi = a.i(638281),
            bj = a.i(581577),
            bk = a.i(252842),
            bl = a.i(81849),
            bm = a.i(658867),
            bn = a.i(623054),
            bo = a.i(764665),
            bp = a.i(576205),
            bq = a.i(132437),
            br = a.i(57504),
            bs = a.i(899196),
            bt = a.i(460423);
        let bu = (0, c.createContext)({
            environment: "production",
            robloxEnvironment: "production",
            target: "global",
            currentProduct: "CreatorHub",
            enableAssistant: !1,
            disableProducts: null,
            creatorEventsVariant: null,
            drawerVariant: "fullScreen",
            navigationDropdownTabs: null,
            enableNotificationsM2: !1,
            enableTalentHubV2M2: !1,
            creatorHubSearchIxpParams: e.i,
            isCompact: !1,
            signalRCrossTab: {
                enabled: !1,
                isFetched: !1
            },
            useStaticTranslations: !1,
            enableGroupModeration: !1,
            creatorWalletsNavigation: void 0,
            enableNavigationReorder: !1,
            homeDrawerOpen: !1,
            toggleHomeDrawerOpen: () => {
                throw Error("Not implemented")
            },
            productNavigationDrawerOpen: !1,
            toggleProductNavigationDrawer: () => {
                throw Error("Not implemented")
            },
            sendEvent: () => {
                throw Error("Not implemented")
            }
        });

        function bv() {
            return (0, c.useContext)(bu)
        }
        bu.displayName = "NavigationConfigsContext";
        let bw = (0, f.f)()(() => ({
                scroll: {
                    overflowY: "scroll",
                    overflowX: "hidden",
                    scrollbarColor: "grey transparent",
                    scrollbarWidth: "thin",
                    "&::-webkit-scrollbar": {
                        width: 6
                    },
                    "&::-webkit-scrollbar-thumb": {
                        background: "grey",
                        borderRadius: "10rem"
                    },
                    "&::-webkit-scrollbar-track": {
                        background: "transparent"
                    }
                }
            })),
            bx = "rail",
            by = "header",
            bz = "content",
            bA = "creator-hub-main-content",
            bB = "var(--size-1800)",
            bC = "var(--time-200)",
            bD = "var(--ease-standard-out)",
            bE = "calc(".concat(bC, " * 0.12)"),
            bF = "calc(".concat(bC, " * 0.35)"),
            bG = "opacity calc(".concat(bC, " * 0.65) ").concat(bD, " ").concat(bF),
            bH = "opacity ".concat(bE, " linear"),
            bI = ["Documentation", "Assistant"],
            bJ = "creator-hub-rail-icon-only";

        function bK(a, b) {
            return "production" === b ? "luobu" === a ? "roblox.qq.com" : "roblox.com" : "staging" === b ? "luobu" === a ? "robloxlabs.cn" : "sitetest1.robloxlabs.com" : "luobu" === a ? "luobutest.robloxlabs.cn" : "sitetest3.robloxlabs.com"
        }

        function bL(a, b, c) {
            return "production" === c ? "luobu" === b ? "https://apis.api.robloxdev.cn/".concat(a) : "https://apis.roblox.com/".concat(a) : "staging" === c ? "luobu" === b ? "https://apis.robloxlabs.cn/".concat(a) : "https://apis.sitetest1.robloxlabs.com/".concat(a) : "luobu" === b ? "https://apis.luobutest.robloxlabs.cn/".concat(a) : "https://apis.sitetest3.robloxlabs.com/".concat(a)
        }
        let bM = "https://create.roblox.com",
            bN = "https://create.sitetest1.robloxlabs.com",
            bO = "https://create.sitetest3.robloxlabs.com",
            bP = "https://create.robloxdev.cn",
            bQ = "https://create.robloxlabs.cn",
            bR = "https://create.luobutest.robloxlabs.cn",
            bS = (a, b) => "luobu" === a ? "production" === b ? "https://create.robloxdev.cn/" : "sitetest1" === b || "development" === b ? "https://create.robloxlabs.cn/" : "https://create.luobutest.robloxlabs.cn/" : "production" === b ? "https://create.roblox.com/" : "https://create.".concat("development" === b ? "sitetest1" : b, ".robloxlabs.com/");

        function bT(a, b) {
            return "luobu" === a ? "production" === b ? "roblox.qq.com" : "sitetest1" === b || "development" === b ? "robloxlabs.cn" : "luobutest.robloxlabs.cn" : "production" === b ? "roblox.com" : "".concat("development" === b ? "sitetest1" : b, ".robloxlabs.com")
        }

        function bU(a, b, c) {
            return "production" === c ? "luobu" === b ? "https://apis.api.robloxdev.cn/".concat(a) : "https://apis.roblox.com/".concat(a) : "luobu" === b ? "sitetest1" === c || "development" === c ? "https://apis.robloxlabs.cn/".concat(a) : "https://apis.luobutest.robloxlabs.cn/".concat(a) : "https://apis.".concat("development" === c ? "sitetest1" : c, ".robloxlabs.com/").concat(a)
        }

        function bV(a, b, c) {
            return "production" === c ? "luobu" === b ? "https://".concat(a, ".api.robloxdev.cn").concat(a) : "https://".concat(a, ".roblox.com") : "luobu" === b ? "sitetest1" === c || "development" === c ? "https://".concat(a, ".robloxlabs.cn") : "https://".concat(a, ".luobutest.robloxlabs.cn") : "https://".concat(a, ".").concat("development" === c ? "sitetest1" : c, ".robloxlabs.com")
        }
        let bW = ["creatorHome", "groupList", aX.j.CreatorHub],
            bX = "Home",
            bY = "CreatorDashboard",
            bZ = "Store",
            b$ = "Updates",
            b_ = "Advertise";

        function b0(a) {
            return ["CreatorHub", "Home", "CreatorDashboard", "RoadMap", "Explore"].includes(a)
        }
        let b1 = /^[a-z]{2}-[a-z]{2}$/,
            b2 = () => {
                let {
                    target: a,
                    robloxEnvironment: b,
                    currentProduct: e
                } = bv(), f = (0, d.usePathname)();
                return (0, c.useMemo)(() => {
                    var c;
                    let d = ["Documentation", "Assistant"].includes(e),
                        g = bS(a, b),
                        h = null != (c = null == f ? void 0 : f.split("/").filter(Boolean)) ? c : [],
                        i = "docs" === h[0] ? h[1] : h[0],
                        j = i && b1.test(i) ? "".concat(i, "/") : "",
                        k = b0(e) ? "/" : g,
                        l = "Store" === e ? "/" : "".concat(g, "store/"),
                        m = "Talent" === e ? "/" : "".concat(g, "talent/"),
                        n = d ? "/".concat(j) : "".concat(g, "docs/"),
                        o = "".concat(g, "docs/").concat(j),
                        p = "production" === b ? "https://devforum.roblox.com" : "sitetest3" === b ? "https://devforum.sitetest3.robloxlabs.com/" : "https://devforum.sitetest1.robloxlabs.com/",
                        q = "Advertise" === e ? "/" : "".concat(g, "advertise"),
                        r = "https://".concat(bT(a, b), "/");
                    return {
                        Dashboard: {
                            home: k,
                            updates: "".concat(k, "updates"),
                            finances: "".concat(k, "dashboard/devex"),
                            groupPayouts: "".concat(k, "dashboard/group/payouts"),
                            creations: "".concat(k, "dashboard/creations"),
                            collaborations: "".concat(k, "dashboard/group"),
                            avatarItems: "".concat(k, "dashboard/creations/avatar-items"),
                            developerItems: "".concat(k, "dashboard/creations/development-items"),
                            apiKeys: "".concat(k, "dashboard/credentials"),
                            oAuth: "".concat(k, "dashboard/credentials?activeTab=OAuthTab"),
                            shareLinks: "".concat(k, "dashboard/creations/share-links"),
                            analytics: "".concat(k, "dashboard/analytics"),
                            createGroups: "".concat(k, "dashboard/group/create"),
                            groupMembers: "".concat(k, "dashboard/group/members"),
                            groupActivityHistory: "".concat(k, "dashboard/group/activity-history"),
                            groupRoles: "".concat(k, "dashboard/group/roles"),
                            creatorSettings: "".concat(k, "settings/preferences"),
                            devEx: "".concat(k, "dashboard/devex"),
                            financeOverview: "".concat(k, "dashboard/finance/overview"),
                            robloxWallet: "".concat(k, "dashboard/roblox-wallet"),
                            payouts: "".concat(k, "dashboard/transactions?paymentType=Payouts"),
                            transactions: "".concat(k, "dashboard/transactions"),
                            intellectualProperty: "".concat(k, "dashboard/ip"),
                            translations: "".concat(k, "dashboard/translator-portal"),
                            roadmap: "".concat(k, "updates/roadmap"),
                            groupProfile: "".concat(k, "dashboard/group/profile"),
                            licenses: "".concat(k, "explore/licenses"),
                            build: "".concat(k, "creator-programs"),
                            groupModeration: "".concat(k, "dashboard/group/moderation")
                        },
                        Store: {
                            home: "Store" === e ? "/models" : l,
                            models: "".concat(l, "models"),
                            plugins: "".concat(l, "category/plugins"),
                            audio: "".concat(l, "audio"),
                            decals: "".concat(l, "category/2d/decals")
                        },
                        Talent: {
                            home: m
                        },
                        Documentation: {
                            home: n,
                            absoluteHome: o,
                            assistant: "".concat(d ? "" : "".concat(g, "docs"), "/assistant"),
                            studio: "".concat(n, "studio"),
                            engine: "".concat(n, "reference/engine"),
                            cloud: "".concat(n, "cloud"),
                            create: "".concat(n, "platform"),
                            createExperiences: "".concat(n, "experiences"),
                            createAvatar: "".concat(n, "avatar"),
                            createAssets: "".concat(n, "assets"),
                            createSamples: "".concat(n, "samples"),
                            scaleAnalytics: "".concat(n, "production/analytics"),
                            monetize: "".concat(n, "monetize"),
                            newToRobloxGetStarted: "".concat(n, "get-started"),
                            newToRobloxTutorials: "".concat(n, "tutorials"),
                            communityCreatorPrograms: "".concat(n, "creator-programs"),
                            communityEducators: "".concat(n, "education/educator-onboarding/landing"),
                            communityGuidelinesAndPolicies: "".concat(n, "safety")
                        },
                        Forum: {
                            home: p
                        },
                        Ads: {
                            home: q
                        },
                        Roblox: {
                            home: r,
                            accountSettings: "".concat(r, "my/account"),
                            sponsoredItems: "".concat(r, "sponsorships/list"),
                            getGroupSponsoredItems: a => "".concat(r, "sponsorships/list/group/").concat(a),
                            getCommunitiesUrl: a => "".concat(r, "communities/").concat(a)
                        }
                    }
                }, [e, a, b, f])
            },
            b3 = "User",
            b4 = "Group",
            b5 = "Priority",
            b6 = "Recent",
            b7 = "CreatedAt",
            b8 = "Alphabetically",
            b9 = "/dashboard/creations",
            ca = new Set(["virtual", "audienceReach"]),
            cb = new Set([b9, "".concat(b9, "/share-links"), "".concat(b9, "/avatar-items"), "".concat(b9, "/development-items"), "".concat(b9, "/moments"), "".concat(b9, "/requests"), "/credentials", "/dashboard/creations/upload", "/", "/dashboard/analytics", "/dashboard/group/profile", "/dashboard/group/members", "/dashboard/group/activity-history", "/dashboard/group/payouts", "/dashboard/group/roles"]),
            cc = (0, c.createContext)(null),
            cd = () => {
                let a = (0, c.useContext)(cc);
                if (null === a) throw Error("useWorkspaces must be used within a WorkspaceProvider");
                return a
            },
            ce = a => {
                var b, d;
                let {
                    children: e
                } = a, f = (0, aP.useRouter)(), {
                    pathname: g
                } = f, {
                    user: h
                } = (0, aQ.s)(), {
                    data: i,
                    isLoading: j,
                    refetch: k
                } = (() => {
                    let {
                        target: a,
                        robloxEnvironment: b
                    } = bv(), {
                        user: d
                    } = (0, aQ.s)(), e = (0, c.useMemo)(() => new aX.k(new aY.x({
                        basePath: bU("creator-home-api", a, b),
                        credentials: "include",
                        enableMrRouter: !0
                    })), [b, a]);
                    return (0, aT.f)({
                        queryKey: bW,
                        enabled: !!d,
                        queryFn: () => e.groupsListGroups({
                            surface: aX.j.CreatorHub
                        })
                    })
                })(), {
                    currentProduct: l
                } = bv(), {
                    data: m,
                    isLoading: n
                } = (a => {
                    let {
                        target: b,
                        robloxEnvironment: d
                    } = bv(), e = (0, c.useMemo)(() => new aZ.h(new aY.x({
                        basePath: bV("users", b, d),
                        credentials: "include",
                        enableMrRouter: !0
                    })), [d, b]);
                    return (0, aT.f)({
                        queryKey: ["User", a],
                        queryFn: () => void 0 !== a ? e.v1UsersUserIdGet({
                            userId: a
                        }) : aU.V
                    })
                })(null == h ? void 0 : h.id), {
                    Dashboard: {
                        creations: o
                    }
                } = b2(), [p, q] = (0, aS.j)("workspaceSort", b8), [r, s] = (0, aS.j)("creatorHubGroup.".concat(null == h ? void 0 : h.id), null), [t, u] = (0, aS.j)("creatorHubGroupData.".concat(null == h ? void 0 : h.id), {}), v = (0, c.useMemo)(() => {
                    var a;
                    return null != (a = null == i ? void 0 : i.groups) ? a : []
                }, [null == i ? void 0 : i.groups]), w = (0, c.useMemo)(() => {
                    var a, b, c, d, e;
                    return {
                        creatorId: null != (a = null == m ? void 0 : m.id) ? a : 0,
                        creatorName: null == m ? void 0 : m.name,
                        creatorType: b3,
                        priority: null != (b = null == (d = t.user) ? void 0 : d.priority) ? b : 0,
                        createdAt: null != (c = null == m ? void 0 : m.created) ? c : 0,
                        lastSelected: null == (e = t.user) ? void 0 : e.lastSelected
                    }
                }, [null == m ? void 0 : m.created, null == m ? void 0 : m.id, null == m ? void 0 : m.name, null == (b = t.user) ? void 0 : b.lastSelected, null == (d = t.user) ? void 0 : d.priority]), x = (0, c.useMemo)(() => {
                    if (n || j) return null;
                    let a = v.map(a => {
                        var b, c, d, e;
                        return {
                            creatorId: a.id,
                            creatorName: a.name,
                            creatorType: b4,
                            createdAt: a.createdAt,
                            priority: null != (b = null == (d = t[a.id]) ? void 0 : d.priority) ? b : 0,
                            lastSelected: null != (c = null == (e = t[a.id]) ? void 0 : e.lastSelected) ? c : 0
                        }
                    });
                    return p === b7 && (a = a.sort((a, b) => a.createdAt < b.createdAt ? -1 : 1)), p === b5 && (a = a.sort((a, b) => b.priority - a.priority)), p === b6 && (a = a.sort((a, b) => b.lastSelected - a.lastSelected)), p === b8 && (a = a.sort((a, b) => {
                        var c, d;
                        return (null != (c = a.creatorName) ? c : "").toLowerCase() < (null != (d = b.creatorName) ? d : "").toLowerCase() ? -1 : 1
                    })), [w, ...a]
                }, [n, j, v, w, p, t]), y = (0, c.useMemo)(() => {
                    var a;
                    return null === r ? w : null != (a = null == x ? void 0 : x.find(a => {
                        let {
                            creatorId: b,
                            creatorType: c
                        } = a;
                        return r === b && "Group" === c
                    })) ? a : w
                }, [w, r, x]), z = (0, c.useCallback)(a => {
                    let b;
                    "Group" === a.creatorType ? s(a.creatorId) : s(null);
                    let c = "User" === a.creatorType ? "user" : a.creatorId;
                    u(a => {
                        let b = {
                            lastSelected: Date.now(),
                            priority: 1
                        };
                        if (a[c]) {
                            let {
                                priority: d,
                                lastSelected: e
                            } = a[c];
                            "number" != typeof d || Number.isNaN(d) || "number" != typeof e || Number.isNaN(e) || (b.priority = d * (1 + Math.log10(1 + 10 / Math.max(Date.now() - e, 864e5))))
                        }
                        return {
                            ...a,
                            [c]: b
                        }
                    }), b = f.query.tab, g && (cb.has(g) || g && g.startsWith("/dashboard/group/") || "/dashboard/transactions" === g && "string" == typeof b && ca.has(b)) || l !== bY || aP.default.push({
                        pathname: o
                    })
                }, [o, g, f.query.tab, l, s, u]), A = (0, c.useCallback)(a => {
                    s(a)
                }, [s]);
                (0, c.useEffect)(() => {
                    if (f.isReady && "string" == typeof f.query.groupId && !j && (null == h ? void 0 : h.id)) {
                        let a = parseInt(f.query.groupId, 10);
                        Number.isNaN(a) || s(a);
                        let b = {
                            ...f.query
                        };
                        delete b.groupId, aP.default.push({
                            query: b
                        }, void 0, {
                            shallow: !0
                        })
                    }
                }, [j, f.isReady, f.query, f.query.groupId, s, null == h ? void 0 : h.id]);
                let B = (0, c.useMemo)(() => ({
                    workspaces: x,
                    currentWorkspace: y,
                    sort: p,
                    isLoading: j && n,
                    setSort: q,
                    refreshWorkspaces: k,
                    setCurrentWorkspace: z,
                    setWorkspaceByGroupId: A
                }), [y, j, n, k, z, q, A, p, x]);
                return c.default.createElement(cc.Provider, {
                    value: B
                }, e)
            },
            cf = a => a.metaKey || a.ctrlKey || a.shiftKey || a.altKey || 0 !== a.button,
            cg = (0, f.f)()(a => ({
                container: {
                    display: "flex",
                    flexDirection: "column",
                    gap: 8
                },
                itemBox: {
                    display: "flex",
                    width: "100%",
                    alignItems: "center",
                    borderRadius: 8,
                    minHeight: 40,
                    height: 40,
                    padding: "0 12px 0 0",
                    boxSizing: "border-box"
                },
                label: {
                    flex: "1 1 0",
                    minWidth: 0,
                    paddingLeft: 12,
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap",
                    lineHeight: "20px",
                    fontSize: 14
                },
                heading: {
                    fontWeight: 600,
                    color: a.palette.content.standard,
                    lineHeight: "20px"
                },
                nestedLabel: {
                    paddingLeft: 24,
                    fontWeight: 400,
                    color: a.palette.content.muted
                },
                trailing: {
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "flex-end",
                    flexShrink: 0,
                    height: 24,
                    paddingLeft: 8,
                    gap: 4,
                    color: a.palette.content.muted,
                    "& .MuiSvgIcon-root": {
                        color: "inherit"
                    }
                },
                link: {
                    textDecoration: "none",
                    color: "inherit",
                    cursor: "pointer",
                    "&:hover": {
                        backgroundColor: a.palette.states.hover
                    },
                    "&:active:hover": {
                        backgroundColor: a.palette.states.selected
                    }
                },
                selected: {
                    backgroundColor: a.palette.states.selected,
                    "&:hover": {
                        backgroundColor: a.palette.states.hover
                    },
                    "&:active:hover": {
                        backgroundColor: a.palette.states.selected
                    }
                },
                list: {
                    display: "flex",
                    flexDirection: "column",
                    gap: 8,
                    margin: 0,
                    padding: 0
                }
            })),
            ch = a => {
                let {
                    href: b,
                    external: d,
                    toolKey: e,
                    className: f,
                    ariaCurrent: g,
                    onClick: h,
                    children: i
                } = a, j = {
                    href: b,
                    className: f,
                    "aria-current": g,
                    onClick: (0, c.useCallback)(a => h(a, e), [h, e])
                };
                return d && b.startsWith("http") ? c.default.createElement("a", {
                    ...j,
                    target: "_blank",
                    rel: "noreferrer"
                }, i) : b.startsWith("http") ? c.default.createElement("a", j, i) : c.default.createElement(a$.default, j, i)
            },
            ci = a => {
                let {
                    onToolSelect: b,
                    tool: d,
                    selectedKey: e
                } = a, {
                    cx: f,
                    classes: {
                        container: i,
                        label: j,
                        heading: k,
                        nestedLabel: l,
                        itemBox: m,
                        trailing: n,
                        link: o,
                        selected: p,
                        list: q
                    }
                } = cg(), r = (0, c.useCallback)((a, c) => {
                    var e, f, g;
                    cf(a.nativeEvent) || (b(c), null == (g = d.items) || null == (f = g.find(a => a.key === c)) || null == (e = f.onClick) || e.call(f))
                }, [b, d.items]), s = d.href, t = e === d.key, u = c.default.createElement(g.f, {
                    variant: "smallLabel2",
                    classes: {
                        root: f(j, k)
                    }
                }, d.label), v = d.adornment ? c.default.createElement("span", {
                    className: n
                }, d.adornment) : null;
                return c.default.createElement(h.f, {
                    classes: {
                        root: i
                    }
                }, s ? c.default.createElement(ch, {
                    href: s,
                    external: d.external,
                    toolKey: d.key,
                    className: f(m, o, t && p),
                    ariaCurrent: t ? "page" : void 0,
                    onClick: r
                }, u, v) : c.default.createElement("div", {
                    className: m
                }, u, v), d.items && d.items.length > 0 ? c.default.createElement("div", {
                    className: q
                }, d.items.map(a => {
                    let b = e === a.key;
                    return c.default.createElement(ch, {
                        key: a.key,
                        href: a.href,
                        external: a.external,
                        toolKey: a.key,
                        className: f(m, o, b && p),
                        ariaCurrent: b ? "page" : void 0,
                        onClick: r
                    }, c.default.createElement(g.f, {
                        variant: "smallLabel1",
                        classes: {
                            root: f(j, l)
                        }
                    }, a.label), a.adornment ? c.default.createElement("span", {
                        className: n
                    }, a.adornment) : null)
                })) : null)
            },
            cj = (0, f.f)()((a, b) => {
                let {
                    isFirst: c
                } = b;
                return {
                    container: {
                        display: "flex",
                        flexDirection: "column"
                    },
                    divider: {
                        paddingTop: c ? 7 : 16,
                        paddingBottom: c ? 8 : 16,
                        paddingLeft: 0,
                        paddingRight: 0,
                        flexShrink: 0
                    },
                    columnsRow: {
                        display: "flex",
                        flexDirection: "row",
                        alignItems: "flex-start",
                        columnGap: 16,
                        margin: 0,
                        padding: 0
                    },
                    column: {
                        display: "flex",
                        flexDirection: "column",
                        flex: "1 1 0",
                        minWidth: 0,
                        gap: 8,
                        margin: 0,
                        padding: 0
                    }
                }
            }),
            ck = a => {
                var b, c;
                return 1 + (null != (b = null == (c = a.items) ? void 0 : c.length) ? b : 0)
            },
            cl = a => {
                let {
                    onToolSelect: b,
                    columns: d,
                    tools: e,
                    selectedKey: f,
                    isFirst: g = !1
                } = a, {
                    classes: {
                        container: h,
                        divider: j,
                        columnsRow: k,
                        column: l
                    }
                } = cj({
                    isFirst: g
                }), m = (0, c.useMemo)(() => e.filter(a => !!a), [e]), n = (0, c.useMemo)(() => ((a, b) => {
                    if (b <= 1 || a.length <= 1) return [a];
                    let c = a.reduce((a, b) => a + ck(b), 0),
                        d = 0,
                        e = 1,
                        f = 1 / 0;
                    for (let b = 0; b < a.length - 1; b += 1) {
                        let g = Math.abs((d += ck(a[b])) - (c - d));
                        g <= f && (f = g, e = b + 1)
                    }
                    return [a.slice(0, e), a.slice(e)]
                })(m, d), [m, d]);
                return 0 === m.length ? null : c.default.createElement("div", {
                    className: h
                }, c.default.createElement("div", {
                    className: j
                }, c.default.createElement(i.f, null)), c.default.createElement("div", {
                    className: k
                }, n.map(a => c.default.createElement("div", {
                    key: a.map(a => a.key).join("-"),
                    className: l
                }, a.map(a => c.default.createElement(ci, {
                    onToolSelect: b,
                    key: a.key,
                    tool: a,
                    selectedKey: f
                }))))))
            },
            cm = a => a.length > 1 && a.endsWith("/") ? a.slice(0, -1) : a,
            cn = "https://create.roblox.com",
            co = a => new URL(a.split("#")[0] || "/", cn),
            cp = (0, f.f)()(a => ({
                container: {
                    display: "flex",
                    flexDirection: "column",
                    width: 430,
                    maxWidth: 430,
                    height: "100%",
                    gap: 0,
                    borderLeft: "1px ".concat(a.palette.components.divider, " solid"),
                    borderRight: "1px ".concat(a.palette.components.divider, " solid"),
                    padding: "16px 16px 0px 16px"
                },
                header: {
                    position: "relative",
                    display: "flex",
                    alignItems: "center",
                    height: 40,
                    minHeight: 40,
                    paddingLeft: 12,
                    paddingRight: 8
                },
                title: {
                    overflow: "hidden",
                    color: "var(--color-content-emphasis)",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap",
                    fontFamily: 'var(--Config-Text-Font, "Builder Sans")',
                    fontSize: 16,
                    fontStyle: "normal",
                    fontWeight: 700,
                    lineHeight: "140%",
                    margin: 0
                },
                closeButton: {
                    position: "absolute",
                    right: 0,
                    top: "50%",
                    transform: "translateY(-50%)",
                    color: "var(--color-content-default)"
                },
                sections: {
                    flex: "0 0 auto"
                }
            })),
            cq = a => {
                let {
                    onToolSelect: b,
                    onClose: d
                } = a, {
                    cx: e,
                    classes: {
                        container: f,
                        header: i,
                        title: m,
                        closeButton: n,
                        sections: o
                    }
                } = cp(), {
                    classes: {
                        scroll: p
                    }
                } = bw(), q = function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "",
                        {
                            Dashboard: b,
                            Documentation: d,
                            Store: e,
                            Ads: f,
                            Roblox: g,
                            Forum: h
                        } = b2(),
                        {
                            currentWorkspace: i
                        } = cd(),
                        k = i.creatorType === b4,
                        {
                            creatorWalletsNavigation: l,
                            disableProducts: m
                        } = bv(),
                        {
                            translate: n
                        } = (0, aR.A)(),
                        o = (0, aS.k)(a, 100),
                        p = (0, c.useMemo)(() => {
                            let a, c;
                            return a = {
                                financeOverview: b.financeOverview,
                                robloxWallet: b.robloxWallet
                            }, c = {
                                overview: n("Heading.Overview"),
                                wallet: n("Heading.RobloxWallet")
                            }, (null == l ? void 0 : l.visible) ? {
                                overview: {
                                    key: "financeOverview",
                                    label: c.overview,
                                    href: a.financeOverview
                                },
                                wallet: {
                                    key: "robloxWallet",
                                    label: c.wallet,
                                    href: a.robloxWallet,
                                    ...l.onWalletClick ? {
                                        onClick: l.onWalletClick
                                    } : {}
                                }
                            } : {}
                        }, [l, b.financeOverview, b.robloxWallet, n]),
                        q = (0, c.useMemo)(() => ({
                            creations: {
                                key: "creations",
                                label: n("Heading.Creations"),
                                href: b.creations,
                                items: [{
                                    key: "experience",
                                    label: n("Heading.Experiences"),
                                    href: b.creations
                                }, {
                                    key: "avatarItems",
                                    label: n("Title.AvatarItems"),
                                    href: b.avatarItems
                                }, {
                                    key: "developerItems",
                                    label: n("Label.DevelopmentItems"),
                                    href: b.developerItems
                                }, {
                                    key: "shareLinks",
                                    label: n("Heading.ShareLinks"),
                                    href: b.shareLinks
                                }]
                            },
                            apiKeys: {
                                key: "apiKeys",
                                label: n("Heading.APIKeys"),
                                href: b.apiKeys
                            },
                            oAuth2: {
                                key: "oAuth2",
                                label: n("Heading.OAuth2"),
                                href: b.oAuth
                            },
                            finance: {
                                key: "finance",
                                label: n("Heading.Finance"),
                                href: k ? b.groupPayouts : b.finances,
                                items: [...p.overview ? [p.overview] : [], ...k ? [] : [{
                                    key: "devEx",
                                    label: n("Heading.DevEx"),
                                    href: b.devEx
                                }], {
                                    key: "payouts",
                                    label: n("Heading.Payouts"),
                                    href: b.payouts
                                }, ...p.wallet ? [p.wallet] : [], {
                                    key: "transactions",
                                    label: n("Heading.Transactions"),
                                    href: b.transactions
                                }]
                            },
                            analytics: {
                                key: "analytics",
                                label: n("Heading.Analytics"),
                                href: b.analytics
                            },
                            learn: {
                                key: "learn",
                                label: n("Heading.Learn"),
                                href: d.home,
                                items: [{
                                    key: "getStarted",
                                    label: n("Title.GetStarted"),
                                    href: d.newToRobloxGetStarted
                                }, {
                                    key: "tutorials",
                                    label: n("Title.Tutorials"),
                                    href: d.newToRobloxTutorials
                                }, {
                                    key: "engineReference",
                                    label: n("Label.EngineReference"),
                                    href: d.engine
                                }, {
                                    key: "openCloudReference",
                                    label: n("Label.OpenCloudReference"),
                                    href: d.cloud
                                }]
                            },
                            ...(null == m ? void 0 : m.includes("Store")) ? {} : {
                                store: {
                                    key: "store",
                                    label: n("Heading.Store"),
                                    href: e.home,
                                    items: [{
                                        key: "models",
                                        label: n("Title.Models"),
                                        href: e.models
                                    }, {
                                        key: "plugins",
                                        label: n("Heading.Plugins"),
                                        href: e.plugins
                                    }, {
                                        key: "audio",
                                        label: n("Title.Audio"),
                                        href: e.audio
                                    }, {
                                        key: "decals",
                                        label: n("Label.Decals"),
                                        href: e.decals
                                    }]
                                }
                            },
                            translation: {
                                key: "translation",
                                label: n("Heading.Translation"),
                                href: b.translations
                            },
                            licenses: {
                                key: "licenses",
                                label: n("Heading.Licenses"),
                                href: b.licenses
                            },
                            ads: {
                                key: "ads",
                                label: n("Title.Ads"),
                                href: f.home,
                                external: !0,
                                items: [{
                                    key: "adsManager",
                                    label: n("Heading.AdsManager"),
                                    href: f.home
                                }, {
                                    key: "sponsoredItems",
                                    label: n("Heading.SponsoredItems"),
                                    href: "Group" === i.creatorType ? g.getGroupSponsoredItems(i.creatorId) : g.sponsoredItems,
                                    external: !0,
                                    adornment: c.default.createElement(j.f, {
                                        fontSize: "small"
                                    })
                                }]
                            },
                            collaboration: {
                                key: "collaboration",
                                label: n("Heading.Collaboration"),
                                href: b.groupProfile,
                                items: [{
                                    key: "members",
                                    label: n("Label.Members"),
                                    href: b.groupMembers
                                }, {
                                    key: "roles",
                                    label: n("Label.Roles"),
                                    href: b.groupRoles
                                }, {
                                    key: "activityHistory",
                                    label: n("Label.ActivityHistory"),
                                    href: b.groupActivityHistory
                                }]
                            },
                            intellectualProperty: {
                                key: "intellectualProperty",
                                label: n("Heading.IP"),
                                href: b.intellectualProperty
                            },
                            forum: {
                                key: "forum",
                                label: n("Heading.Forums"),
                                href: h.home
                            },
                            roadmap: {
                                key: "roadmap",
                                label: n("Heading.Roadmap"),
                                href: b.roadmap
                            },
                            changelog: {
                                key: "changelog",
                                label: n("Heading.Changelog"),
                                href: b.updates
                            },
                            creatorPrograms: {
                                key: "creatorPrograms",
                                label: n("Title.CreatorPrograms"),
                                href: b.build
                            }
                        }), [n, b.creations, b.avatarItems, b.developerItems, b.shareLinks, b.apiKeys, b.oAuth, b.devEx, b.finances, b.groupPayouts, b.payouts, b.transactions, b.analytics, b.translations, b.licenses, b.groupProfile, b.groupMembers, b.groupRoles, b.groupActivityHistory, b.intellectualProperty, b.roadmap, b.updates, b.build, d.home, d.newToRobloxGetStarted, d.newToRobloxTutorials, d.engine, d.cloud, m, e.home, e.models, e.plugins, e.audio, e.decals, f.home, i.creatorType, k, i.creatorId, g, h.home, p.overview, p.wallet]);
                    return (0, c.useMemo)(() => ((a, b) => {
                        if (b.length < 1) return a;
                        let c = b.toLowerCase(),
                            d = {},
                            e = a => {
                                let b = a.split(" ");
                                return a.toLowerCase().startsWith(c) || b.some(a => a.toLowerCase().startsWith(c))
                            };
                        return Object.entries(a).forEach(a => {
                            let [b, c] = a;
                            if (e(c.label)) {
                                d[b] = c;
                                return
                            }
                            if (c.items) {
                                let a = c.items.filter(a => {
                                    let {
                                        label: b
                                    } = a;
                                    return e(b)
                                });
                                a.length > 0 && (d[b] = {
                                    ...c,
                                    items: a
                                })
                            }
                        }), d
                    })(q, o), [o, q])
                }(), {
                    asPath: r
                } = (0, aP.useRouter)(), {
                    translate: s
                } = (0, aR.A)(), {
                    currentWorkspace: {
                        creatorType: t
                    }
                } = cd(), u = (0, c.useCallback)(a => {
                    b(a)
                }, [b]), v = (0, c.useRef)(null), [w, x] = (0, c.useState)(2);
                (0, c.useEffect)(() => {
                    if (!v.current) return;
                    let a = new ResizeObserver(() => {
                        let a = v.current;
                        if (!a) return;
                        let {
                            right: b
                        } = a.getBoundingClientRect(), c = document.body.clientWidth - b;
                        x(a => 1 === a && c > 222 ? 2 : 2 === a && c <= 16 ? 1 : a)
                    });
                    return a.observe(document.body), () => {
                        a.unobserve(document.body)
                    }
                }, []);
                let y = (0, c.useMemo)(() => [q.creations, q.apiKeys, q.oAuth2, q.store, q.licenses, q.translation], [q.apiKeys, q.creations, q.licenses, q.oAuth2, q.store, q.translation]),
                    z = (0, c.useMemo)(() => {
                        let a = [q.finance, q.analytics];
                        return t === b4 && a.push(q.collaboration), a.push(q.ads), t === b3 && a.push(q.intellectualProperty), a
                    }, [t, q.ads, q.analytics, q.collaboration, q.finance, q.intellectualProperty]),
                    A = (0, c.useMemo)(() => [q.learn, q.forum, q.changelog, q.creatorPrograms, q.roadmap], [q.changelog, q.creatorPrograms, q.forum, q.learn, q.roadmap]),
                    B = (0, c.useMemo)(() => {
                        var a;
                        let b, c, d;
                        return a = [...y, ...z, ...A].filter(a => !!a).flatMap(a => {
                            var b, c;
                            return [...a.href ? [{
                                key: a.key,
                                href: a.href
                            }] : [], ...null != (b = null == (c = a.items) ? void 0 : c.map(a => ({
                                key: a.key,
                                href: a.href
                            }))) ? b : []]
                        }), b = null, c = -1, d = -1, a.forEach(a => {
                            let {
                                key: e,
                                href: f
                            } = a;
                            if (!((a, b) => {
                                    try {
                                        let c = new URL(b.split("#")[0] || "/", cn),
                                            d = co(a);
                                        if ("create.roblox.com" !== d.host && d.host !== c.host) return !1;
                                        let e = cm(c.pathname),
                                            f = cm(d.pathname);
                                        if (!(e === f || "/" !== f && e.startsWith("".concat(f, "/")))) return !1;
                                        for (let [a, b] of d.searchParams.entries())
                                            if (c.searchParams.get(a) !== b) return !1;
                                        return !0
                                    } catch (a) {
                                        return !1
                                    }
                                })(f, r)) return;
                            let {
                                pathLength: g,
                                queryCount: h
                            } = (a => {
                                try {
                                    let b = co(a),
                                        c = cm(b.pathname);
                                    return {
                                        pathLength: "/" === c ? 0 : c.length,
                                        queryCount: [...b.searchParams].length
                                    }
                                } catch (a) {
                                    return {
                                        pathLength: 0,
                                        queryCount: 0
                                    }
                                }
                            })(f);
                            (g > c || g === c && h >= d) && (c = g, d = h, b = e)
                        }), b
                    }, [r, y, A, z]);
                return c.default.createElement(h.f, {
                    ref: v,
                    classes: {
                        root: e(f, p)
                    }
                }, c.default.createElement(h.f, {
                    classes: {
                        root: i
                    }
                }, c.default.createElement(g.f, {
                    variant: "h2",
                    classes: {
                        root: m
                    }
                }, s("Heading.AllTools")), c.default.createElement(k.f, {
                    className: n,
                    "aria-label": s("AriaLabel.Close"),
                    onClick: d,
                    color: "secondary"
                }, c.default.createElement(l.f, null))), c.default.createElement(h.f, {
                    classes: {
                        root: o
                    }
                }, c.default.createElement(cl, {
                    isFirst: !0,
                    columns: w,
                    onToolSelect: u,
                    selectedKey: B,
                    tools: y
                }), c.default.createElement(cl, {
                    columns: w,
                    onToolSelect: u,
                    selectedKey: B,
                    tools: z
                }), c.default.createElement(cl, {
                    columns: w,
                    onToolSelect: u,
                    selectedKey: B,
                    tools: A
                })))
            };
        var cr, cs, ct, cu, cv, cw, cx, cy, cz, cA = ((cr = {}).Load = "load", cr.Click = "click", cr.Hover = "hover", cr.Impression = "impression", cr.Error = "error", cr),
            cB = ((cs = {}).BellIcon = "bellIcon", cs.ClickOutside = "clickOutside", cs);
        let cC = "knowledge",
            cD = a => {
                let b = {
                    hasUnSeenNotifications: String(a.hasUnSeenNotifications)
                };
                return void 0 !== a.unreadNotificationCount && (b.unreadNotificationCount = String(a.unreadNotificationCount)), void 0 !== a.notificationsCount && (b.notificationsCount = String(a.notificationsCount)), b
            },
            cE = {
                eventType: "loadNav",
                context: "load"
            },
            cF = a => ({
                eventType: "clickNavTab",
                context: "click",
                eventValue: a
            }),
            cG = a => ({
                eventType: "clickNavPrimaryRail",
                context: "click",
                eventValue: a
            }),
            cH = {
                eventType: "clickNavMenuIcon",
                context: "click"
            },
            cI = {
                eventType: "clickCreatorIcon",
                context: "click"
            },
            cJ = {
                eventType: "clickNavBackToCreator",
                context: "click"
            },
            cK = {
                eventType: "OpenNavUserMenuButton",
                context: "click"
            },
            cL = {
                eventType: "settingsEntryPointClicked",
                context: "click"
            },
            cM = {
                eventType: "ClickCopyUserId",
                context: "click"
            },
            cN = {
                eventType: "ClickNavSwitchAccounts",
                context: "click"
            },
            cO = {
                eventType: "ClickNavLogOut",
                context: "click"
            },
            cP = (a, b) => ({
                eventType: "ClickNavDropdownMenuItemTab",
                context: "click",
                eventValue: "".concat(a, ".").concat(b)
            }),
            cQ = (a, b) => {
                var c, d, e, f, g, h, i, j;
                return {
                    id: a.notificationId,
                    type: a.notificationType,
                    title: null != (c = null == (h = a.creatorStreamNotificationContent) ? void 0 : h.title) ? c : "",
                    notificationGroupIndex: null != (d = null == b ? void 0 : b.toString()) ? d : "",
                    clickAction: null != (e = null == (i = a.creatorStreamNotificationContent) ? void 0 : i.clickAction) ? e : "",
                    referenceId: null != (f = a.referenceId) ? f : "",
                    read: null != (g = null == (j = a.read) ? void 0 : j.toString()) ? g : "false",
                    productTeam: cC
                }
            },
            cR = a => {
                let b = {};
                return a.forEach(a => {
                    let {
                        notificationType: c,
                        notificationId: d
                    } = a;
                    b[c] ? b[c] = "".concat(b[c], ",").concat(d) : b[c] = d
                }), {
                    eventType: "ViewNotifications",
                    context: "impression",
                    parameters: {
                        ...b,
                        productTeam: cC
                    }
                }
            },
            cS = a => ({
                eventType: "NotificationBellIconImpression",
                context: "impression",
                parameters: {
                    ...cD(a),
                    productTeam: cC
                }
            }),
            cT = a => ({
                eventType: "downloadStudioOpenOrDownload",
                context: "click",
                ...a ? {
                    parameters: {
                        downloadCode: a
                    }
                } : {}
            }),
            cU = "workplaceSelector";

        function cV(a, b) {
            switch (b.type) {
                case "setPrimaryRailOpen":
                    if (b.payload) return {
                        ...a,
                        primaryRailOpen: b.payload
                    };
                    return {
                        ...a, primaryRailOpen: b.payload, allToolsOpen: !1, learnOpen: !1
                    };
                case "setPrimaryRailCompact":
                    return {
                        ...a, primaryRailCompact: b.payload
                    };
                case "setIconOnly":
                    return {
                        ...a, iconOnly: b.payload, primaryRailCompact: "persistent" === a.drawerVariant && b.payload
                    };
                case "setScreenSize": {
                    let c = "large" === b.payload ? "persistent" : "temporary",
                        d = "persistent" === c ? a.iconOnly : a.hasSecondaryRail;
                    return {
                        ...a,
                        allToolsOpen: !1,
                        drawerVariant: c,
                        primaryRailCompact: d,
                        primaryRailOpen: "temporary" !== c,
                        screenSize: b.payload
                    }
                }
                case "setSecondaryRail": {
                    let c = {
                        drawerVariant: "large" === a.screenSize ? "persistent" : "temporary",
                        hasSecondaryRail: b.payload
                    };
                    return "large" !== a.screenSize && (c.primaryRailCompact = b.payload), {
                        ...a,
                        ...c
                    }
                }
                case "setAllTools": {
                    let c = {
                        allToolsOpen: b.payload
                    };
                    return b.payload && (c.learnOpen = !1), "small" === a.screenSize && (c.primaryRailCompact = b.payload || a.hasSecondaryRail), {
                        ...a,
                        ...c
                    }
                }
                case "setLearn": {
                    let {
                        allToolsOpen: c,
                        primaryRailCompact: d
                    } = a;
                    return b.payload && (c = !1), "small" === a.screenSize && (d = b.payload || a.hasSecondaryRail), {
                        ...a,
                        primaryRailCompact: d,
                        allToolsOpen: c,
                        learnOpen: b.payload
                    }
                }
                case "setLearnNavigatedFromCreatorHub":
                    return {
                        ...a, learnNavigatedFromCreatorHub: !0, learnOpen: !0
                    };
                default:
                    return a
            }
        }
        let cW = (0, c.createContext)({
                primaryRailOpen: !1,
                primaryRailCompact: !1,
                iconOnly: !1,
                hasSecondaryRail: !1,
                drawerVariant: "persistent",
                enableCollapsedLabels: !1,
                learnOpen: !1,
                allToolsOpen: !1,
                isReady: !1,
                shouldAnimate: !1,
                setHasSecondaryRail: () => {},
                setPrimaryRailCompact: () => {},
                setIconOnly: () => {},
                setPrimaryRailOpen: () => {},
                setAllToolsOpen: () => {},
                setLearnOpen: () => {},
                setLearnNavigatedFromCreatorHub: () => {}
            }),
            cX = () => (0, c.useContext)(cW),
            cY = a => {
                let {
                    children: b
                } = a, d = (0, m.f)(a => a.breakpoints.down("Large")), e = (0, m.f)(a => a.breakpoints.down("Medium")), [f, g] = (0, c.useState)(!1), [h, i] = (0, c.useState)(!1), j = (0, c.useRef)({
                    committed: null,
                    unmountTimer: null
                }), k = "large";
                e ? k = "small" : d && (k = "medium");
                let [l, n] = (0, c.useReducer)(cV, (a => {
                    let {
                        screenSize: b
                    } = a, c = "large" === b ? "persistent" : "temporary", d = (() => {
                        try {
                            return "true" === localStorage.getItem(bJ)
                        } catch (a) {
                            return !1
                        }
                    })();
                    return {
                        primaryRailOpen: "large" === b,
                        primaryRailCompact: "persistent" === c && d,
                        iconOnly: d,
                        drawerVariant: c,
                        hasSecondaryRail: !1,
                        allToolsOpen: !1,
                        learnOpen: !1,
                        learnNavigatedFromCreatorHub: !1,
                        screenSize: b
                    }
                })({
                    screenSize: k
                }));
                (0, c.useEffect)(() => {
                    n({
                        type: "setScreenSize",
                        payload: k
                    })
                }, [k]);
                let o = (0, c.useCallback)(() => {
                        i(!0), setTimeout(() => i(!1), 200)
                    }, []),
                    p = (0, c.useCallback)(a => {
                        let b = j.current;
                        if (b.unmountTimer && (clearTimeout(b.unmountTimer), b.unmountTimer = null), null === b.committed) {
                            b.committed = a, n({
                                type: "setSecondaryRail",
                                payload: a
                            }), setTimeout(() => g(!0));
                            return
                        }
                        a ? (b.committed || o(), b.committed = !0, n({
                            type: "setSecondaryRail",
                            payload: !0
                        })) : b.unmountTimer = setTimeout(() => {
                            b.committed = !1, o(), n({
                                type: "setSecondaryRail",
                                payload: !1
                            })
                        }, 50)
                    }, [o]),
                    q = (0, c.useCallback)(a => {
                        n({
                            type: "setLearn",
                            payload: a
                        })
                    }, []),
                    r = (0, c.useCallback)(a => {
                        n({
                            type: "setAllTools",
                            payload: a
                        })
                    }, []),
                    s = (0, c.useCallback)(a => {
                        n({
                            type: "setPrimaryRailOpen",
                            payload: a
                        })
                    }, []),
                    t = (0, c.useCallback)(a => {
                        o(), n({
                            type: "setPrimaryRailCompact",
                            payload: a
                        })
                    }, [o]),
                    u = (0, c.useCallback)(a => {
                        o(), n({
                            type: "setIconOnly",
                            payload: a
                        })
                    }, [o]),
                    v = (0, c.useCallback)(() => {
                        n({
                            type: "setLearnNavigatedFromCreatorHub"
                        })
                    }, []),
                    w = (0, c.useMemo)(() => ({
                        ...l,
                        iconOnly: "persistent" === l.drawerVariant && l.iconOnly,
                        enableCollapsedLabels: "temporary" === l.drawerVariant,
                        isReady: f,
                        shouldAnimate: h,
                        setHasSecondaryRail: p,
                        setPrimaryRailCompact: t,
                        setIconOnly: u,
                        setPrimaryRailOpen: s,
                        setLearnOpen: q,
                        setLearnNavigatedFromCreatorHub: v,
                        setAllToolsOpen: r
                    }), [f, h, r, p, u, q, v, t, s, l]);
                return c.default.createElement(cW.Provider, {
                    value: w
                }, b)
            };

        function cZ(a, b, c) {
            let {
                eventValue: d,
                eventType: e,
                context: f,
                parameters: g
            } = c, h = "".concat(b, ".").concat(e);
            d && (h = "".concat(h, ".").concat(d)), f === cA.Load || f === cA.Impression ? a.logImpressionEvent({
                eventName: h,
                parameters: g
            }) : f === cA.Hover ? a.logHoverEvent({
                eventName: h,
                parameters: g
            }) : f === cA.Error ? a.logErrorEvent({
                eventName: h,
                parameters: g
            }) : a.logClickEvent({
                eventName: h,
                parameters: g
            })
        }
        let c$ = (0, c.createContext)(null);
        c$.displayName = "EventContext";
        let c_ = a => {
                let {
                    children: b
                } = a, d, {
                    currentProduct: e,
                    robloxEnvironment: f,
                    target: g
                } = bv(), h = (d = bT(g, f), "https://ecsv2.".concat(d)), i = (0, c.useMemo)(() => new a_.f({
                    eventBaseUrl: h,
                    product: "CreatorHubShell",
                    sessionProductGroup: "CreatorHub"
                }), [h]), j = (0, c.useCallback)(a => {
                    cZ(i, e, a)
                }, [e, i]);
                return c.default.createElement(c$.Provider, {
                    value: j
                }, b)
            },
            c0 = (a, b) => (0, aT.f)({
                queryKey: ["workspaceThumbnail", a, b],
                queryFn: b > 0 ? async () => {
                    var c;
                    return null != (c = (await bd.O.getThumbnailImage(a, b)).imageUrl) ? c : null
                } : aU.V,
                retry: !1,
                staleTime: 1 / 0
            }),
            c1 = a => {
                var b, d;
                let {
                    creator: e,
                    className: f
                } = a, g = null != (b = e.creatorId) ? b : 0, h = e.creatorType === b4 ? bd.V.groupIcon : bd.V.avatarHeadshot, i = null != (d = e.creatorName) ? d : "avatar", j = e.creatorType === b4, {
                    data: k,
                    isLoading: l,
                    isError: m
                } = c0(h, g), o = l || m ? void 0 : k;
                return j ? c.default.createElement("span", {
                    className: (0, a0.q)(f, "inline-flex shrink-0 [overflow:hidden] radius-xsmall")
                }, o ? c.default.createElement("img", {
                    alt: i,
                    className: "size-full [object-fit:cover]",
                    src: o
                }) : c.default.createElement(bd.x, {
                    alt: i,
                    containerClass: "size-full",
                    imgClassName: "size-full [object-fit:cover]",
                    targetId: g,
                    type: h
                })) : o ? c.default.createElement(n.f, {
                    className: f,
                    variant: "circular",
                    alt: i,
                    src: o
                }) : c.default.createElement(n.f, {
                    className: f,
                    variant: "circular",
                    alt: i
                }, c.default.createElement(bd.x, {
                    targetId: g,
                    type: h,
                    alt: i
                }))
            },
            c2 = (0, f.f)()(a => ({
                root: {
                    width: "100%",
                    height: "100%",
                    display: "grid",
                    gridTemplateColumns: "auto 1fr auto",
                    alignItems: "center",
                    gap: 18
                },
                avatar: {
                    height: 20,
                    width: 20,
                    minHeight: 20,
                    minWidth: 20,
                    maxHeight: 20,
                    maxWidth: 20
                },
                label: {
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    lineHeight: "unset",
                    transition: bG,
                    [a.breakpoints.up("Large")]: {
                        fontSize: 14
                    }
                },
                hiddenLabel: {
                    opacity: 0,
                    transition: bH
                }
            })),
            c3 = a => {
                let {
                    workspace: b,
                    variant: d = "smallLabel2",
                    collapsed: e = !1,
                    centerIcon: f = !1
                } = a, {
                    cx: i,
                    classes: {
                        root: j,
                        label: k,
                        hiddenLabel: l,
                        avatar: m
                    }
                } = c2();
                return f ? c.default.createElement("span", {
                    className: "flex size-full items-center justify-center"
                }, c.default.createElement(c1, {
                    creator: b,
                    className: m
                })) : c.default.createElement(h.f, {
                    classes: {
                        root: j
                    }
                }, c.default.createElement(c1, {
                    creator: b,
                    className: m
                }), c.default.createElement(h.f, {
                    sx: {
                        overflow: "hidden",
                        display: "flex",
                        flexDirection: "column"
                    }
                }, c.default.createElement(g.f, {
                    variant: d,
                    title: b.creatorName,
                    classes: {
                        root: i(k, {
                            [l]: e
                        })
                    },
                    noWrap: !0
                }, b.creatorName)))
            },
            c4 = [{
                value: b5,
                labelKey: "Label.Priority"
            }, {
                value: b6,
                labelKey: "Label.RecentlyUsed"
            }, {
                value: b7,
                labelKey: "Label.DateCreated"
            }, {
                value: b8,
                labelKey: "Label.Alphabetically"
            }],
            c5 = a => {
                let {
                    label: b,
                    isChecked: d,
                    value: e,
                    onSortUpdate: f
                } = a, g = (0, c.useCallback)(() => {
                    f(e)
                }, [f, e]);
                return c.default.createElement(a1.d, {
                    isChecked: d,
                    title: b,
                    value: e,
                    onSelect: g
                })
            },
            c6 = a => {
                let {
                    sortBy: b,
                    onSortUpdate: d
                } = a, {
                    translate: e
                } = (0, aR.A)();
                return c.default.createElement(a1.k, {
                    className: "max-width-[min(220px,var(--radix-popover-content-available-width))]",
                    size: "Small"
                }, c.default.createElement(a1.T, {
                    title: e("Label.SortGroupsBy")
                }, c4.map(a => c.default.createElement(c5, {
                    key: a.value,
                    isChecked: b === a.value,
                    label: e(a.labelKey),
                    value: a.value,
                    onSortUpdate: d
                }))))
            },
            c7 = a => "".concat(a.creatorType, "-").concat(a.creatorId),
            c8 = a => {
                var b, d;
                let {
                    workspace: e,
                    currentWorkspace: f,
                    youLabel: g,
                    settingsLabel: h,
                    settingsHref: i,
                    rowRef: j,
                    isFallbackTabStop: k,
                    onClose: l,
                    onSelect: m
                } = a, n = e.creatorType === f.creatorType && e.creatorId === f.creatorId, o = e.creatorType === b3, p = e.creatorType === b4, q = n && p, r = (a => {
                    var b;
                    let {
                        data: c,
                        isLoading: d,
                        isError: e
                    } = c0(a.creatorType === b4 ? bd.V.groupIcon : bd.V.avatarHeadshot, null != (b = a.creatorId) ? b : 0);
                    return d || e ? void 0 : null != c ? c : void 0
                })(e), s = (0, c.useCallback)(() => {
                    n ? l() : m(e)
                }, [n, l, m, e]), t = (0, c.useCallback)(a => {
                    a.stopPropagation(), l()
                }, [l]), u = /^https?:\/\//.test(i), v = (0, c.useRef)(null);
                return (0, c.useLayoutEffect)(() => {
                    var a, b;
                    k && (null == (b = v.current) || null == (a = b.querySelector('[role="menuitemcheckbox"], [role="menuitem"]')) || a.setAttribute("tabindex", "0"))
                }), c.default.createElement("div", {
                    ref: n ? j : v,
                    className: "relative"
                }, c.default.createElement(a1.d, {
                    isChecked: n,
                    leading: c.default.createElement(a1.E, {
                        alt: null != (b = e.creatorName) ? b : "",
                        src: r,
                        type: p ? "Media" : "Avatar"
                    }),
                    title: null != (d = e.creatorName) ? d : "",
                    trailing: o ? c.default.createElement(a1.K, {
                        label: g,
                        type: "Badge",
                        variant: "Neutral"
                    }) : q ? c.default.createElement("span", {
                        "aria-hidden": !0,
                        className: "inline-flex size-800 shrink-0"
                    }) : void 0,
                    value: c7(e),
                    onSelect: s
                }), q ? c.default.createElement("span", {
                    className: "absolute right-[var(--size-200)] top-[50%] [transform:translateY(-50%)]"
                }, u ? c.default.createElement(a4.f, {
                    ariaLabel: h,
                    as: "a",
                    href: i,
                    icon: "icon-regular-gear",
                    size: "Small",
                    variant: "Utility",
                    onClick: t
                }) : c.default.createElement(a4.f, {
                    ariaLabel: h,
                    asChild: !0,
                    icon: "icon-regular-gear",
                    size: "Small",
                    variant: "Utility",
                    onClick: t
                }, c.default.createElement(a$.default, {
                    href: i
                }))) : null)
            },
            c9 = a => {
                let {
                    workspaces: b,
                    currentWorkspace: d,
                    sortBy: e,
                    isSortMenuOpen: f,
                    searchText: g,
                    sortPopoverClassName: h,
                    menuCardRef: i,
                    sortButtonRef: j,
                    sortContentRef: k,
                    onSearchChange: l,
                    onSearchKeyDown: m,
                    onSortOpenChange: n,
                    onSortSelect: o,
                    onCreate: p,
                    onClose: q,
                    onSelect: r
                } = a, {
                    translate: s
                } = (0, aR.A)(), {
                    Dashboard: t
                } = b2(), u = (0, c.useRef)(null), v = [b.find(a => a.creatorType === b3), ...b.filter(a => a.creatorType === b4)].filter(a => null != a), w = v.filter(a => {
                    var b;
                    return "" === g || (null != (b = a.creatorName) ? b : "").toLowerCase().includes(g.toLowerCase())
                }), x = v.length >= 10, y = "" !== g && 0 === w.length, z = w.some(a => a.creatorType === d.creatorType && a.creatorId === d.creatorId), A = w[0], B = z || void 0 === A ? void 0 : c7(A);
                (0, c.useLayoutEffect)(() => {
                    let a = u.current;
                    "function" == typeof(null == a ? void 0 : a.scrollIntoView) && a.scrollIntoView({
                        block: "nearest"
                    })
                }, []);
                let C = (0, c.useCallback)(a => {
                    var b;
                    a.preventDefault();
                    let c = a.currentTarget;
                    c instanceof HTMLElement && (null == (b = c.querySelector('[role="menuitemcheckbox"][aria-checked="true"]')) || b.focus())
                }, []);
                return c.default.createElement("div", {
                    ref: i,
                    className: "shrink-0 width-[min(262px,var(--radix-popover-content-available-width))]"
                }, c.default.createElement(a1.k, {
                    className: (0, a0.q)("flex width-full min-height-0 flex-col clip", "max-height-[min(450px,var(--radix-popover-content-available-height))]"),
                    size: "Medium"
                }, x ? c.default.createElement("div", {
                    className: "flex shrink-0 items-center gap-small padding-bottom-small"
                }, c.default.createElement("div", {
                    className: "grow-1 min-width-0"
                }, c.default.createElement(a2.f, {
                    "aria-label": s("Label.Search"),
                    placeholder: s("Label.Search"),
                    size: "Small",
                    value: g,
                    onChange: l,
                    onKeyDown: m
                })), c.default.createElement(a3.V, {
                    open: f,
                    onOpenChange: n
                }, c.default.createElement(a3.J, {
                    asChild: !0
                }, c.default.createElement(a4.f, {
                    ref: j,
                    ariaLabel: s("Label.SortBy"),
                    icon: "icon-regular-two-arrows-down-and-up",
                    size: "Small",
                    variant: "Utility"
                })), c.default.createElement(a3.T, {
                    align: "start",
                    "aria-label": s("Label.SortGroupsBy"),
                    className: (0, a0.q)("outline-none", h),
                    alignOffset: -9,
                    collisionPadding: 8,
                    side: "right",
                    sideOffset: 17,
                    onOpenAutoFocus: C
                }, c.default.createElement("div", {
                    ref: k
                }, c.default.createElement(c6, {
                    sortBy: e,
                    onSortUpdate: o
                }))))) : null, c.default.createElement("div", {
                    className: (0, a0.q)("[scrollbar-color:grey_transparent] [scrollbar-width:thin] [&::-webkit-scrollbar]:w-[6px] [&::-webkit-scrollbar-thumb]:rounded-[10rem] [&::-webkit-scrollbar-thumb]:bg-[grey] [&::-webkit-scrollbar-track]:bg-transparent", "scroll-y min-height-0 grow-1")
                }, w.map(a => c.default.createElement(c8, {
                    key: c7(a),
                    currentWorkspace: d,
                    rowRef: u,
                    isFallbackTabStop: B === c7(a),
                    settingsHref: t.groupProfile,
                    settingsLabel: s("Label.Settings"),
                    workspace: a,
                    youLabel: s("Label.You"),
                    onClose: q,
                    onSelect: r
                })), y ? c.default.createElement("div", {
                    className: "padding-small text-body-small content-muted"
                }, c.default.createElement("span", null, s("Label.NoResultsFoundTryAgain"))) : null), c.default.createElement("div", {
                    className: "shrink-0 padding-top-small"
                }, c.default.createElement(a5.f, {
                    className: "width-full",
                    size: "Small",
                    variant: "Standard",
                    onClick: p
                }, s("Action.CreateAGroup")))))
            },
            da = {
                alignSelf: "center",
                width: "var(--size-1400)"
            },
            db = "[z-index:1300!important]",
            dc = a => {
                var b;
                let {
                    currentWorkspace: d,
                    workspaces: e,
                    sortBy: f,
                    collapsed: g,
                    onCreate: h,
                    onSortUpdate: i,
                    onWorkspaceSelect: j,
                    onMenuOpenChange: k
                } = a, {
                    translate: l
                } = (0, aR.A)(), [m, n] = (0, c.useState)(!1), [o, p] = (0, c.useState)(!1), [q, r] = (0, c.useState)(""), s = (0, c.useRef)(null), t = (0, c.useRef)(null), u = (0, c.useRef)(null), v = (0, c.useRef)(null), {
                    currentProduct: w,
                    sendEvent: x
                } = bv(), {
                    drawerVariant: y,
                    enableCollapsedLabels: z,
                    isReady: A
                } = cX(), [B, C] = (0, c.useState)(!g);
                g && B ? C(!1) : g || B || A || C(!0), (0, c.useEffect)(() => {
                    if (g || B) return;
                    let a = setTimeout(() => C(!0), 200);
                    return () => clearTimeout(a)
                }, [g, B]);
                let D = (0, c.useCallback)(() => {
                        r(""), p(!1), n(!1), null == k || k(!1)
                    }, [k]),
                    E = (0, c.useCallback)(() => {
                        n(!0), null == k || k(!0), x((a => {
                            let {
                                surfaceProduct: b,
                                entrySource: c
                            } = a;
                            return {
                                eventType: "creatorHubGroupEntryImpression",
                                context: "impression",
                                parameters: {
                                    surfaceProduct: b,
                                    entrySource: c
                                }
                            }
                        })({
                            surfaceProduct: w,
                            entrySource: cU
                        }))
                    }, [w, k, x]);
                (0, c.useEffect)(() => () => null == k ? void 0 : k(!1), [k]);
                let F = (0, c.useCallback)(a => {
                        if (!a && o) {
                            let a = v.current,
                                b = document.activeElement,
                                c = a => {
                                    var b, c, d;
                                    return a instanceof Node && (null != (b = null == (c = u.current) ? void 0 : c.contains(a)) ? b : null == (d = s.current) ? void 0 : d.contains(a))
                                };
                            if (c(a) || c(b)) return
                        }
                        a ? E() : D()
                    }, [D, o, E]),
                    G = (0, c.useCallback)(a => {
                        "Escape" === a.key && a.stopPropagation()
                    }, []),
                    H = (0, c.useCallback)(() => {
                        D(), x((a => {
                            let {
                                surfaceProduct: b,
                                entrySource: c
                            } = a;
                            return {
                                eventType: "creatorHubGroupEntryClick",
                                context: "click",
                                parameters: {
                                    surfaceProduct: b,
                                    entrySource: c
                                }
                            }
                        })({
                            surfaceProduct: w,
                            entrySource: cU
                        })), h()
                    }, [D, h, w, x]),
                    I = (0, c.useCallback)(a => {
                        var b;
                        p(a), a || null == (b = t.current) || b.focus()
                    }, []),
                    J = (0, c.useCallback)(() => {
                        var a;
                        p(!1), null == (a = t.current) || a.focus()
                    }, []),
                    K = (0, c.useCallback)(a => {
                        i(a), J()
                    }, [J, i]);
                (0, c.useEffect)(() => {
                    let a = a => {
                        v.current = a.target
                    };
                    return window.addEventListener("pointerdown", a, !0), () => window.removeEventListener("pointerdown", a, !0)
                }, []), (0, c.useEffect)(() => {
                    if (!o) return;
                    let a = a => {
                        "Escape" === a.key && (a.preventDefault(), a.stopPropagation(), J())
                    };
                    return window.addEventListener("keydown", a, !0), () => window.removeEventListener("keydown", a, !0)
                }, [J, o]);
                let L = (0, c.useCallback)(a => {
                        D(), j(a)
                    }, [D, j]),
                    M = (0, c.useCallback)(a => {
                        r(a.target.value)
                    }, []),
                    N = (0, c.useCallback)(a => {
                        "Escape" !== a.key && a.stopPropagation()
                    }, []),
                    O = (0, c.useCallback)(a => {
                        var b, c;
                        a.preventDefault(), null == (c = s.current) || null == (b = c.querySelector('[role="menuitemcheckbox"][aria-checked="true"]')) || b.focus()
                    }, []),
                    P = c.default.createElement(c9, {
                        currentWorkspace: d,
                        isSortMenuOpen: o,
                        menuCardRef: s,
                        searchText: q,
                        sortButtonRef: t,
                        sortContentRef: u,
                        sortBy: f,
                        sortPopoverClassName: "temporary" === y ? db : void 0,
                        workspaces: e,
                        onClose: D,
                        onCreate: H,
                        onSearchChange: M,
                        onSearchKeyDown: N,
                        onSelect: L,
                        onSortOpenChange: I,
                        onSortSelect: K
                    }),
                    Q = g && z;
                return c.default.createElement("div", {
                    className: Q ? void 0 : "width-full",
                    style: Q ? da : void 0
                }, c.default.createElement(a3.V, {
                    open: m,
                    onOpenChange: F
                }, c.default.createElement(a3.J, {
                    className: (0, a0.q)("group/interactable clip radius-medium relative flex height-[40px] min-height-[40px] max-height-[40px] items-center padding-y-none stroke-none bg-none content-inherit cursor-pointer text-align-x-left [transition:padding-left_200ms_var(--ease-standard-out)] focus-visible:[outline:2px_solid_var(--color-system-emphasis)] focus-visible:[outline-offset:-2px]", Q ? "width-full min-width-[0px] padding-left-[0px] padding-right-[0px] justify-center" : "width-full padding-right-[28px]", g && !Q && "padding-left-[var(--size-250)]", !g && "padding-left-[var(--size-350)]")
                }, c.default.createElement("span", {
                    "aria-hidden": !0,
                    className: "pointer-events-none absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)]"
                }), c.default.createElement(c3, {
                    centerIcon: g && z,
                    collapsed: g,
                    variant: "smallLabel2",
                    workspace: d
                }), B ? c.default.createElement(a6.f, {
                    "aria-hidden": !0,
                    className: "content-emphasis pointer-events-none absolute right-[12px] top-[50%] [transform:translateY(-50%)]",
                    name: m ? "icon-filled-chevron-small-up" : "icon-filled-chevron-small-down",
                    size: "Small"
                }) : null), c.default.createElement(a3.T, {
                    align: "start",
                    "aria-label": null != (b = d.creatorName) ? b : l("Label.SortGroupsBy"),
                    className: (0, a0.q)("outline-none", "temporary" === y && db),
                    collisionPadding: 8,
                    side: "bottom",
                    sideOffset: 4,
                    onKeyDown: G,
                    onOpenAutoFocus: O
                }, m ? P : null)))
            },
            dd = (0, f.f)()(() => ({
                loading: {
                    height: "42px"
                }
            })),
            de = a => {
                let {
                    collapsed: b,
                    onMenuOpenChange: d
                } = a, {
                    classes: {
                        loading: e
                    }
                } = dd(), {
                    Dashboard: {
                        createGroups: f
                    }
                } = b2(), {
                    sort: g,
                    setSort: h,
                    workspaces: i,
                    currentWorkspace: j,
                    isLoading: k,
                    setCurrentWorkspace: l
                } = cd(), m = (0, c.useCallback)(() => {
                    /^https?:\/\//.test(f) ? window.location.assign(f) : aP.default.push(f)
                }, [f]);
                return null === i || k ? c.default.createElement("div", {
                    className: e
                }, c.default.createElement(o.f, {
                    color: "secondary"
                })) : c.default.createElement(dc, {
                    collapsed: b,
                    currentWorkspace: j,
                    workspaces: i,
                    sortBy: g,
                    onSortUpdate: h,
                    onCreate: m,
                    onWorkspaceSelect: l,
                    onMenuOpenChange: d
                })
            },
            df = new Set(["GB", "GG", "IM", "JE"]),
            dg = a => {
                if (!a) return !1;
                let b = a.trim().toUpperCase().replace("_", "-");
                if ("GBP" === b || df.has(b)) return !0;
                try {
                    let b = new Intl.Locale(a.replace("_", "-")).maximize().region;
                    return null != b && df.has(b)
                } catch (a) {
                    return !1
                }
            },
            dh = () => {
                let {
                    locale: a
                } = (0, aR.z)();
                return dg(a) || !("u" < typeof navigator) && dg(navigator.language)
            },
            di = () => {
                let a = dh();
                return c.default.createElement(a6.f, {
                    name: a ? "icon-regular-circle-british-pound-sign" : "icon-regular-circle-dollar-sign",
                    size: "Medium"
                })
            },
            dj = () => {
                let a = dh();
                return c.default.createElement(a6.f, {
                    name: a ? "icon-filled-circle-british-pound-sign" : "icon-filled-circle-dollar-sign",
                    size: "Medium"
                })
            },
            dk = ["Home", "Creations", "Learn", "Store", "Forum", "Updates", "MainDivider", "Finances", "Analytics", "Collaboration", "Ads", "ToolsDivider"],
            dl = ["Home", "Creations", "Analytics", "Finances", "Ads", "MainDivider", "Learn", "Store", "Forum", "Updates", "Collaboration", "ToolsDivider"],
            dm = "var(--size-1000)",
            dn = "var(--padding-small)",
            dp = "var(--gap-xsmall)",
            dq = "var(--size-250)",
            dr = "var(--size-350)",
            ds = "var(--gap-small)",
            dt = "var(--size-1400)",
            du = "calc(".concat(dq, " + var(--icon-size-medium) + var(--size-100))"),
            dv = "calc(".concat(du, " + var(--size-350) + var(--padding-small))"),
            dw = "calc((".concat(dt, " - var(--icon-size-medium)) / 2)"),
            dx = "calc((".concat(bB, " - var(--icon-size-medium)) / 2)"),
            dy = function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return b.map(a => "".concat(a, " ").concat(bC, " ").concat(bD)).join(", ")
            },
            dz = (0, f.f)()(a => ({
                railContainer: {
                    display: "flex",
                    position: "relative",
                    zIndex: 200,
                    height: "100%",
                    flexDirection: "column",
                    flexWrap: "nowrap",
                    padding: "0 var(--padding-medium) ".concat(dn),
                    gap: dp,
                    backgroundColor: a.palette.navigation.default,
                    width: 224,
                    scrollbarWidth: "none",
                    overscrollBehavior: "none"
                },
                railContainerTransition: {
                    transition: dy("width", "padding", "gap")
                },
                railContainerIconOnly: {
                    width: bB,
                    padding: "0 var(--padding-large) ".concat(dn),
                    gap: dp
                },
                railContainerLabeledCollapse: {
                    width: bB,
                    paddingLeft: 0,
                    paddingRight: 0
                },
                railContainerLabels: {
                    gap: ds
                },
                railContainerSticky: {
                    minHeight: 0,
                    overflowX: "hidden",
                    overflowY: "auto"
                },
                railBody: {
                    display: "flex",
                    flexDirection: "column",
                    gap: dp,
                    flex: "1 1 auto",
                    minHeight: dm,
                    overflowY: "auto",
                    overflowX: "hidden",
                    overscrollBehavior: "none",
                    scrollbarWidth: "none",
                    "&::-webkit-scrollbar": {
                        display: "none"
                    }
                },
                railHeader: {
                    display: "flex",
                    flexDirection: "column",
                    flexShrink: 0,
                    gap: ds
                },
                railFooter: {
                    display: "flex",
                    flexDirection: "column",
                    flexShrink: 0,
                    gap: dp
                },
                headerContainer: {
                    width: "100%",
                    minHeight: "64px",
                    paddingTop: "12px",
                    display: "flex",
                    alignSelf: "flex-start",
                    alignItems: "center"
                },
                header: {
                    justifyContent: "flex-start",
                    paddingLeft: dr,
                    textWrap: "nowrap",
                    transition: dy("opacity", "padding-left"),
                    "&:hover": {
                        backgroundColor: "unset"
                    }
                },
                headerCompact: {
                    paddingLeft: dq
                },
                headerLabeledCollapse: {
                    paddingLeft: dx
                },
                headerCollapseIcon: {
                    height: "fit-content"
                },
                railItemWrapper: {
                    display: "flex",
                    width: "100%",
                    minHeight: dm,
                    margin: 0,
                    padding: 0,
                    alignItems: "center",
                    ...a.border.radius.medium
                },
                railItemWrapperLabels: {
                    flexShrink: 0,
                    height: dm,
                    minHeight: "unset"
                },
                railItemWrapperCaption: {
                    alignSelf: "center",
                    width: dt,
                    height: dv
                },
                railItemWrapperTransition: {
                    transition: dy("width", "height")
                },
                railItemNoHover: {
                    "&:hover": {
                        backgroundColor: "transparent"
                    }
                },
                railItem: {
                    width: "100%",
                    minWidth: "unset",
                    minHeight: dm,
                    paddingLeft: dr,
                    justifyContent: "flex-start",
                    alignItems: "center",
                    textWrap: "nowrap",
                    wordBreak: "break-all"
                },
                railItemLabels: {
                    height: "100%",
                    minHeight: "unset",
                    paddingTop: dq,
                    paddingBottom: 0,
                    alignItems: "flex-start"
                },
                railItemCaption: {
                    paddingLeft: dw
                },
                railItemTransition: {
                    transition: dy("padding-left")
                },
                railItemBottom: {
                    marginTop: "auto"
                },
                startIcon: {
                    marginLeft: 0,
                    marginRight: 0
                },
                railItemIconOnly: {
                    width: dm,
                    height: dm,
                    minWidth: dm,
                    minHeight: dm,
                    padding: 0,
                    paddingLeft: dq,
                    justifyContent: "flex-start",
                    alignItems: "center",
                    ...a.border.radius.medium,
                    "&:hover": {
                        backgroundColor: "transparent"
                    }
                },
                caption: {
                    position: "absolute",
                    top: du,
                    left: 0,
                    width: dt,
                    boxSizing: "border-box",
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap",
                    textAlign: "center",
                    opacity: 1,
                    pointerEvents: "none"
                },
                captionTransition: {
                    transition: bG
                },
                captionHidden: {
                    opacity: 0,
                    transition: bH
                },
                label: {
                    opacity: 1,
                    paddingLeft: "var(--size-450)",
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap",
                    maxWidth: 200,
                    [a.breakpoints.up("Large")]: {
                        fontSize: 14
                    }
                },
                labelInIconRow: {
                    lineHeight: "var(--icon-size-medium)"
                },
                labelResizing: {
                    textOverflow: "clip"
                },
                labelTransition: {
                    transition: bG
                },
                labelHidden: {
                    opacity: 0,
                    maxWidth: 0,
                    paddingLeft: 0,
                    transition: "".concat(bH, ", max-width 0ms ").concat(bC, ", padding-left 0ms ").concat(bC)
                },
                headerLabel: {
                    fontSize: 22,
                    textTransform: "uppercase"
                }
            })),
            dA = a => {
                let {
                    icon: b,
                    href: d,
                    label: e,
                    compact: f,
                    enableAnimation: h = !1,
                    onClick: i
                } = a, {
                    cx: j,
                    classes: {
                        header: k,
                        headerCompact: l,
                        headerContainer: m,
                        headerLabeledCollapse: n,
                        startIcon: o,
                        headerLabel: q,
                        labelTransition: r,
                        labelHidden: s,
                        label: t
                    }
                } = dz(), {
                    enableCollapsedLabels: u
                } = cX();
                return c.default.createElement("div", {
                    className: m
                }, c.default.createElement(p.f, {
                    href: d,
                    onClick: i,
                    variant: "text",
                    disableRipple: !0,
                    classes: {
                        root: j(k, {
                            [l]: f,
                            [n]: f && u
                        }),
                        startIcon: o
                    },
                    color: "primary",
                    startIcon: b,
                    fullWidth: f
                }, c.default.createElement(g.f, {
                    variant: "hero",
                    classes: {
                        root: j(t, q, {
                            [r]: h,
                            [s]: f
                        })
                    }
                }, e)))
            },
            dB = a => {
                if (!c.default.isValidElement(a)) return a;
                let {
                    size: b,
                    label: d,
                    children: e
                } = a.props;
                return "string" == typeof d ? "small" === b || "medium" === b ? a : c.default.cloneElement(a, {
                    size: "XSmall"
                }) : null == e ? a : c.default.cloneElement(a, {
                    children: c.default.Children.map(e, dB)
                })
            },
            dC = c.default.forwardRef(function(a, b) {
                let {
                    onClick: d,
                    icon: e,
                    active: f = !1,
                    activeIcon: h,
                    label: i,
                    ariaLabel: j,
                    tooltip: k,
                    adornment: l,
                    compact: m = !1,
                    bottom: n = !1,
                    fixedIcon: o = !1,
                    iconOnlyHover: s = !1,
                    disableTooltip: t = !1,
                    enableAnimation: u = !1,
                    href: v
                } = a, w, {
                    enableCollapsedLabels: x,
                    iconOnly: y,
                    isReady: z,
                    shouldAnimate: A
                } = cX(), B = m || y || o, C = x && B, D = B && !x, E = null != k ? k : "string" == typeof i ? i : void 0, F = !t && (D || C) && !A && !!E, {
                    cx: G,
                    classes: {
                        railItem: H,
                        railItemBottom: I,
                        railItemWrapper: J,
                        railItemWrapperLabels: K,
                        railItemWrapperCaption: L,
                        railItemWrapperTransition: M,
                        railItemNoHover: N,
                        railItemIconOnly: O,
                        railItemLabels: P,
                        railItemCaption: Q,
                        railItemTransition: R,
                        startIcon: S,
                        labelTransition: T,
                        labelHidden: U,
                        labelInIconRow: V,
                        labelResizing: W,
                        label: X,
                        caption: Y,
                        captionTransition: Z,
                        captionHidden: $
                    }
                } = dz(), _ = (0, c.useCallback)(a => {
                    v && cf(a) || d(a)
                }, [v, d]), aa = f && h ? h : e, ab = {
                    onClick: _,
                    variant: "text",
                    disableRipple: !0,
                    "aria-label": null != j ? j : D ? E : void 0,
                    classes: {
                        root: G({
                            [O]: D,
                            [H]: !D,
                            [P]: x,
                            [Q]: C,
                            [R]: u,
                            [N]: !s,
                            "radius-medium hover:bg-shift-200 active:bg-shift-300": s && !f,
                            "radius-medium bg-shift-200 hover:bg-shift-300 active:bg-shift-300": s && f
                        }),
                        startIcon: S
                    },
                    color: "inherit",
                    startIcon: aa
                }, ac = c.default.createElement(c.default.Fragment, null, c.default.createElement(g.f, {
                    classes: {
                        root: G(X, {
                            [T]: z,
                            [U]: B,
                            [V]: x,
                            [W]: A
                        })
                    },
                    variant: "smallLabel2"
                }, i), x && c.default.createElement("span", {
                    "aria-hidden": !0,
                    className: G(Y, "text-caption-small text-align-x-center text-truncate-end text-no-wrap", {
                        [Z]: z,
                        [$]: !C
                    })
                }, i), !B && l && c.default.createElement("span", {
                    className: "margin-left-auto flex shrink-0 items-center"
                }, dB(l)));
                return w = null != v && v.startsWith("http") ? c.default.createElement(p.f, {
                    ...ab,
                    component: "a",
                    href: v
                }, ac) : null != v ? c.default.createElement(p.f, {
                    ...ab,
                    component: a$.default,
                    href: v,
                    prefetch: !1
                }, ac) : c.default.createElement(p.f, ab, ac), c.default.createElement("div", {
                    ref: b,
                    className: G(J, {
                        [K]: x,
                        [L]: C,
                        [M]: x && u,
                        [I]: n,
                        "hover:bg-shift-200 active:bg-shift-300": !s && !f,
                        "bg-shift-200 hover:bg-shift-300 active:bg-shift-300": f && !s,
                        "content-emphasis": f,
                        "content-default": !f
                    })
                }, c.default.createElement(q.f, {
                    title: F ? E : "",
                    disableFocusListener: !F,
                    disableHoverListener: !F,
                    placement: "right",
                    TransitionComponent: r.f,
                    TransitionProps: {
                        timeout: 100,
                        style: {
                            transformOrigin: "left center"
                        }
                    },
                    slotProps: {
                        tooltip: {
                            className: "text-body-small",
                            style: {
                                marginLeft: 8
                            }
                        }
                    }
                }, w))
            }),
            dD = "var(--ease-standard-out)",
            dE = "var(--time-50)",
            dF = "var(--time-200)",
            dG = "calc(".concat(dF, " - ").concat(dE, ")"),
            dH = a => {
                let {
                    enableAnimation: b,
                    onClick: d
                } = a, {
                    iconOnly: e,
                    primaryRailCompact: f,
                    isReady: g,
                    shouldAnimate: h
                } = cX(), {
                    translate: i
                } = (0, aR.A)(), [j, k] = (0, c.useState)(!1), l = i("Action.LogInAllTools"), m = i("Action.LogIn"), n = e || f, o = n && !h;
                !o && j && k(!1);
                let p = b ? n ? "width ".concat(dG, " ").concat(dD, ", opacity ").concat(dE, " ").concat(dD, " ").concat(dG) : "width ".concat(dG, " ").concat(dD, " ").concat(dE, ", opacity ").concat(dE, " ").concat(dD) : "none",
                    q = b ? n ? "opacity ".concat(dE, " ").concat(dD, " ").concat(dG) : "opacity ".concat(dE, " ").concat(dD) : "none",
                    r = g ? n ? "opacity ".concat(dE, " ").concat(dD) : "opacity ".concat(dE, " ").concat(dD, " ").concat(dF) : "none",
                    s = c.default.createElement("div", {
                        className: "relative width-full min-height-1000"
                    }, c.default.createElement("div", {
                        "aria-hidden": !0,
                        className: "absolute top-[0] left-[0] [z-index:0] height-1000 bg-action-standard radius-medium pointer-events-none ".concat(n ? "width-1000" : "width-full"),
                        style: {
                            opacity: +!n,
                            transition: p
                        }
                    }), c.default.createElement(a5.f, {
                        variant: "Standard",
                        size: "Medium",
                        onClick: d,
                        "aria-label": n ? m : void 0,
                        className: "relative [z-index:1] width-full min-height-1000 height-1000 min-width-0 padding-none clip bg-none hover:bg-none active:bg-none"
                    }, c.default.createElement("span", {
                        "aria-hidden": !0,
                        className: "absolute left-[var(--size-250)] top-[50%] size-500 [z-index:1] [transform:translateY(-50%)] flex items-center justify-center content-emphasis pointer-events-none",
                        style: {
                            opacity: +!!n,
                            transition: q
                        }
                    }, c.default.createElement(a6.f, {
                        name: "icon-regular-arrow-right-to-portrait-rectangle",
                        size: "Medium"
                    })), c.default.createElement("span", {
                        className: "relative [z-index:1] block width-full padding-x-medium text-label-medium text-truncate-end text-no-wrap content-action-standard ".concat(n ? "text-align-x-left" : "text-align-x-center"),
                        style: {
                            opacity: +!n,
                            transition: r
                        }
                    }, l)));
                return c.default.createElement("div", {
                    className: "flex width-full min-height-1000 items-center radius-medium ".concat(o ? "hover:bg-shift-200 active:bg-shift-300 content-emphasis" : "")
                }, c.default.createElement(a7.W, {
                    position: "right-center",
                    title: m,
                    delayDurationMs: 100,
                    hasBeak: !0,
                    open: o && j,
                    onOpenChange: a => {
                        o && k(a)
                    }
                }, c.default.createElement(a7.y, {
                    asChild: !0
                }, s)))
            },
            dI = ["/dashboard/devex", "/dashboard/transactions", "/dashboard/account-information", "/dashboard/billing", "/dashboard/payments", "/dashboard/revenue-share-agreements", "/dashboard/group/payouts", "/dashboard/group/revenue-share-agreements"],
            dJ = ["/dashboard/finance/analytics", "/dashboard/finance/overview", "/dashboard/roblox-wallet"],
            dK = a => {
                let {
                    pathname: b,
                    isAuth: d,
                    isLoading: e,
                    stickyFooter: f = !1,
                    stickyHeader: g = !1,
                    openStudio: i,
                    sendEvent: j,
                    login: k,
                    onWorkspaceMenuOpenChange: l
                } = a, {
                    cx: n,
                    classes: {
                        railBody: o,
                        railContainer: p,
                        railHeader: q,
                        railContainerIconOnly: r,
                        railContainerLabeledCollapse: y,
                        railContainerLabels: z,
                        railContainerSticky: A,
                        railContainerTransition: B,
                        railFooter: C
                    }
                } = dz(), {
                    classes: {
                        scroll: D
                    }
                } = bw(), {
                    iconOnly: E,
                    primaryRailCompact: F,
                    drawerVariant: G,
                    enableCollapsedLabels: H,
                    allToolsOpen: I,
                    learnOpen: J,
                    isReady: K,
                    shouldAnimate: L,
                    setIconOnly: M,
                    setLearnOpen: N,
                    setAllToolsOpen: O,
                    setPrimaryRailOpen: P
                } = cX(), {
                    creatorWalletsNavigation: Q,
                    currentProduct: R,
                    disableProducts: S,
                    enableNavigationReorder: T
                } = bv(), {
                    currentWorkspace: {
                        creatorType: U
                    }
                } = cd(), {
                    translate: V
                } = (0, aR.A)(), W = (0, m.f)(a => a.breakpoints.down("Medium")), [X, Y] = (0, c.useState)(E);
                (0, c.useEffect)(() => {
                    if (E === X) return;
                    let a = setTimeout(() => Y(E), 47 * !!L);
                    return () => clearTimeout(a)
                }, [E, L, X]);
                let {
                    Dashboard: Z,
                    Store: $,
                    Forum: _,
                    Ads: aa,
                    Roblox: ab,
                    Documentation: ac
                } = b2(), ad = ["Documentation", "Assistant"].includes(R), [ae, af] = (0, c.useState)(null), ag = (0, c.useCallback)((a, b) => {
                    j(cG(a)), null != b && af(b), "temporary" === G && "Learn" !== a && P(!1), "Learn" === a ? ad && N(!0) : N(!1)
                }, [G, j, N, P, ad]), ah = (0, c.useMemo)(() => {
                    if (J) return "Documentation";
                    if (b.startsWith(Z.updates)) return b$;
                    if (R === bY) {
                        let a;
                        if (b.startsWith(Z.creations)) return "Creations";
                        if (b.startsWith(Z.analytics)) return "Analytics";
                        if (a = (null == Q ? void 0 : Q.visible) === !0, dI.includes(b) || a && dJ.some(a => b === a || b.startsWith("".concat(a, "/")))) return "Finances";
                        if (b.startsWith(Z.collaborations)) return "Collaboration"
                    }
                    return [bX, "Documentation", bZ, "Forum", b_, b$, "Talent"].includes(R) ? R : null
                }, [J, R, b, Z.creations, Z.analytics, Z.collaborations, Z.updates, null == Q ? void 0 : Q.visible]);
                null != ae && ah === ae && af(null);
                let ai = null != ae ? ae : ah;
                if ((0, c.useEffect)(() => {
                        let a = aP.default.events;
                        if (!a) return;
                        let b = () => {
                            af(null)
                        };
                        return a.on("routeChangeError", b), () => {
                            a.off("routeChangeError", b)
                        }
                    }, []), e) return c.default.createElement(h.f, {
                    classes: {
                        root: n(D, p, {
                            [B]: K,
                            [r]: F || E,
                            [y]: H && (F || E)
                        })
                    }
                }, c.default.createElement(dA, {
                    compact: F,
                    icon: c.default.createElement(s.f, null),
                    label: V("Label.Creator"),
                    onClick: () => ag("Header"),
                    href: Z.home
                }));
                let aj = {
                        Home: c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(w.f, null),
                            active: "Home" === ai,
                            activeIcon: c.default.createElement(v.f, null),
                            label: V("Heading.Home"),
                            onClick: () => ag("Home", "Home"),
                            href: Z.home
                        }),
                        Creations: d && c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-folder",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-folder",
                                size: "Medium"
                            }),
                            active: "Creations" === ai,
                            label: V("Heading.Creations"),
                            onClick: () => ag("Creations", "Creations"),
                            href: Z.creations
                        }),
                        Learn: c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-book-open",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-book-open",
                                size: "Medium"
                            }),
                            active: "Documentation" === ai,
                            label: V("Heading.Learn"),
                            onClick: () => ag("Learn", "Documentation"),
                            href: ac.home
                        }),
                        Store: !(null == S ? void 0 : S.includes(bZ)) && c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-shopping-basket",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-shopping-basket",
                                size: "Medium"
                            }),
                            active: "Store" === ai,
                            label: V("Heading.Store"),
                            onClick: () => ag("Store", "Store"),
                            href: $.home
                        }),
                        Forum: c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(u.f, null),
                            activeIcon: c.default.createElement(t.f, null),
                            active: "Forum" === ai,
                            label: V("Heading.Forums"),
                            onClick: () => ag("Forum", "Forum"),
                            href: _.home
                        }),
                        Updates: c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-megaphone-cheer",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-megaphone-cheer",
                                size: "Medium"
                            }),
                            active: ai === b$,
                            label: V("Heading.Updates"),
                            onClick: () => ag(b$, b$),
                            href: Z.updates
                        }),
                        Finances: d && c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(di, null),
                            activeIcon: c.default.createElement(dj, null),
                            active: "Finances" === ai,
                            label: V("Heading.Finances"),
                            onClick: () => ag("Finances", "Finances"),
                            href: U === b4 ? Z.groupPayouts : Z.finances
                        }),
                        Analytics: d && c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-chart-three-vertical-bars",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-chart-three-vertical-bars",
                                size: "Medium"
                            }),
                            active: "Analytics" === ai,
                            label: V("Title.Analytics"),
                            onClick: () => ag("Analytics", "Analytics"),
                            href: Z.analytics
                        }),
                        Collaboration: d && U === b4 && c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-two-people",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-two-people",
                                size: "Medium"
                            }),
                            active: "Collaboration" === ai,
                            label: V("Heading.Collaboration"),
                            onClick: () => ag("Collaboration", "Collaboration"),
                            href: Z.groupProfile
                        }),
                        Ads: d && c.default.createElement(dC, {
                            enableAnimation: K && L,
                            compact: F,
                            active: ai === b_,
                            icon: c.default.createElement(a6.f, {
                                name: "icon-regular-circle-line-target-cursor",
                                size: "Medium"
                            }),
                            activeIcon: c.default.createElement(a6.f, {
                                name: "icon-filled-circle-line-target-cursor",
                                size: "Medium"
                            }),
                            label: V("Heading.Ads"),
                            onClick: () => ag("Ads", b_),
                            href: aa.home
                        }),
                        MainDivider: d && "temporary" !== G && c.default.createElement("div", {
                            className: "padding-y-small width-full"
                        }, c.default.createElement(a8.f, null)),
                        ToolsDivider: d && "temporary" !== G && c.default.createElement("div", {
                            className: "padding-y-small width-full"
                        }, c.default.createElement(a8.f, null))
                    },
                    ak = d ? c.default.createElement(de, {
                        collapsed: F,
                        onMenuOpenChange: l
                    }) : null,
                    al = c.default.createElement(c.default.Fragment, null, c.default.createElement(dA, {
                        compact: F,
                        enableAnimation: K,
                        icon: c.default.createElement(s.f, null),
                        label: V("Label.Creator"),
                        onClick: () => ag("Header"),
                        href: Z.home
                    }), g && ak),
                    am = c.default.createElement(c.default.Fragment, null, !g && ak, (T ? dl : dk).map(a => c.default.createElement(c.default.Fragment, {
                        key: a
                    }, aj[a])), d ? c.default.createElement(dC, {
                        enableAnimation: K && L,
                        compact: F,
                        icon: c.default.createElement(a6.f, {
                            name: "icon-regular-three-dots-horizontal",
                            size: "Medium"
                        }),
                        label: V("Heading.AllTools"),
                        onClick: () => {
                            j(cG("AllTools")), O(!I)
                        }
                    }) : H ? c.default.createElement(dC, {
                        enableAnimation: K && L,
                        compact: F,
                        icon: c.default.createElement(a6.f, {
                            name: "icon-regular-arrow-right-to-portrait-rectangle",
                            size: "Medium"
                        }),
                        label: V("Action.LogIn"),
                        onClick: () => {
                            j(cG("AllToolsLogin")), k()
                        }
                    }) : c.default.createElement(dH, {
                        enableAnimation: K && L,
                        onClick: () => {
                            j(cG("AllToolsLogin")), k()
                        }
                    })),
                    an = c.default.createElement(c.default.Fragment, null, c.default.createElement(dC, {
                        enableAnimation: K && L,
                        bottom: !0,
                        compact: F,
                        icon: c.default.createElement(s.f, null),
                        label: V("Label.RobloxWebsite"),
                        onClick: () => ag("RobloxWebsite"),
                        href: ab.home
                    }), !W && c.default.createElement(dC, {
                        enableAnimation: K && L,
                        compact: F,
                        icon: c.default.createElement(x.f, null),
                        label: V("Heading.Studio"),
                        onClick: () => {
                            ag("studio"), i()
                        }
                    }), "persistent" === G && c.default.createElement(dC, {
                        enableAnimation: K && L,
                        compact: F,
                        icon: c.default.createElement(a6.f, {
                            name: E ? "icon-regular-sidebar" : "icon-filled-sidebar",
                            size: "Medium"
                        }),
                        label: V(X ? "Label.Show" : "Label.HideSidebar"),
                        tooltip: X ? V("Label.ShowSidebar") : void 0,
                        onClick: () => {
                            let a = !E;
                            j({
                                eventType: "clickNavPrimaryRailCollapse",
                                context: "click",
                                eventValue: a ? "collapse" : "expand"
                            }), M(a);
                            try {
                                localStorage.setItem(bJ, String(a))
                            } catch (a) {}
                        }
                    })),
                    ao = g || f,
                    ap = c.default.createElement(c.default.Fragment, null, !g && al, am, !f && an);
                return c.default.createElement(h.f, {
                    classes: {
                        root: n({
                            [D]: !ao
                        }, p, {
                            [A]: ao,
                            [B]: K,
                            [r]: F || E,
                            [y]: H && (F || E),
                            [z]: H
                        })
                    }
                }, g && c.default.createElement("div", {
                    "data-testid": "primary-rail-header",
                    className: q
                }, al), ao ? c.default.createElement("div", {
                    "data-testid": "primary-rail-body",
                    className: n(o, {
                        [z]: H
                    })
                }, ap) : ap, f && c.default.createElement("div", {
                    "data-testid": "primary-rail-footer",
                    className: n(C, {
                        [z]: H
                    })
                }, an))
            },
            dL = (0, f.f)()(a => ({
                container: {
                    gridArea: bx,
                    zIndex: 1049
                },
                rails: {
                    display: "flex",
                    height: "100%",
                    flexDirection: "row",
                    flexWrap: "nowrap",
                    maxWidth: 700,
                    borderRight: "1px solid ".concat(a.palette.components.divider)
                },
                railsTransition: {
                    transition: "all ".concat(a.transitions.duration.shortest, "ms ease-out")
                },
                railsClosed: {
                    maxWidth: 0
                },
                drawer: {
                    zIndex: 100
                },
                drawerPaper: {
                    backgroundColor: a.palette.navigation.default,
                    backgroundImage: "none",
                    overflow: "hidden",
                    borderRight: "none"
                },
                docked: {
                    height: "100%",
                    ["& > .".concat(y.f.root)]: {
                        position: "relative",
                        borderRight: "none"
                    }
                },
                secondaryRail: {
                    position: "relative",
                    height: "100%",
                    width: 216,
                    padding: "var(--padding-small) var(--padding-medium)",
                    minWidth: 0,
                    borderLeft: "1px solid ".concat(a.palette.components.divider),
                    overscrollBehavior: "none",
                    overflowY: "scroll",
                    overflowX: "hidden",
                    scrollbarWidth: "none",
                    "&::-webkit-scrollbar": {
                        display: "none"
                    }
                },
                experienceSecondaryRail: {
                    width: 235
                },
                largeSecondaryRail: {
                    width: 330
                },
                mediumSecondaryRail: {
                    width: 293
                }
            })),
            dM = {
                disableEnforceFocus: !0
            },
            dN = a => {
                let {
                    pathname: b,
                    secondarySize: d = "small",
                    openStudio: e,
                    sendEvent: f,
                    children: g
                } = a, {
                    primaryRailOpen: i,
                    primaryRailCompact: j,
                    iconOnly: k,
                    allToolsOpen: l,
                    drawerVariant: m,
                    enableCollapsedLabels: n,
                    setHasSecondaryRail: o,
                    setPrimaryRailOpen: p,
                    setAllToolsOpen: q
                } = cX(), r = !!g, {
                    login: s,
                    isFetched: t,
                    user: u
                } = (0, aQ.s)(), v = (0, c.useMemo)(() => {
                    let a = a => {
                        a.style.transition = "none"
                    };
                    return {
                        onEntering: a,
                        onExiting: a
                    }
                }, []), w = (0, c.useMemo)(() => ({
                    onEntering: a => {
                        a.style.transition = "left ".concat(bC, " ").concat(bD)
                    },
                    onExiting: a => {
                        a.style.transition = "none"
                    }
                }), []), {
                    cx: x,
                    classes: {
                        container: y,
                        rails: A,
                        drawerPaper: B,
                        drawer: C,
                        railsClosed: D,
                        docked: E,
                        secondaryRail: F,
                        experienceSecondaryRail: G,
                        mediumSecondaryRail: H,
                        largeSecondaryRail: I
                    }
                } = dL(), J = (0, c.useCallback)(() => {
                    q(!1), "temporary" === m && p(!1)
                }, [m, q, p]), K = (0, c.useCallback)((a, b) => {
                    let c;
                    f((c = {
                        productName: a
                    }, b && (c.searchTerm = b), {
                        eventType: "clickNavAllTools",
                        context: "click",
                        parameters: c
                    })), J()
                }, [J, f]);
                (0, c.useEffect)(() => {
                    o(r)
                }, [r, o]);
                let [L, M] = (0, c.useState)(!1), N = L ? dM : void 0;
                return c.default.createElement(h.f, {
                    classes: {
                        root: y
                    }
                }, c.default.createElement(z.f, {
                    open: i,
                    variant: m,
                    onClose: () => p(!1),
                    classes: {
                        docked: E
                    },
                    ModalProps: N,
                    SlideProps: v,
                    PaperProps: {
                        classes: {
                            root: B
                        }
                    }
                }, c.default.createElement(h.f, {
                    className: x(A, x({
                        [D]: !i
                    }))
                }, c.default.createElement(h.f, null, c.default.createElement(dK, {
                    isAuth: !!u,
                    isLoading: !t,
                    login: s,
                    pathname: b,
                    openStudio: e,
                    sendEvent: f,
                    stickyFooter: n,
                    stickyHeader: n,
                    onWorkspaceMenuOpenChange: M
                })), g && c.default.createElement(h.f, {
                    classes: {
                        root: x(F, {
                            [G]: "experience" === d,
                            [H]: "medium" === d,
                            [I]: "large" === d
                        })
                    }
                }, g)), c.default.createElement(z.f, {
                    disablePortal: !0,
                    open: l,
                    onClose: J,
                    classes: {
                        root: C
                    },
                    ModalProps: N,
                    SlideProps: w,
                    PaperProps: {
                        classes: {
                            root: B
                        },
                        sx: {
                            left: j || k ? bB : 224,
                            transition: "left ".concat(bC, " ").concat(bD)
                        }
                    }
                }, c.default.createElement(cq, {
                    onToolSelect: K,
                    onClose: () => q(!1)
                }))))
            },
            dO = (0, c.createContext)({}),
            dP = a => {
                let {
                    children: b
                } = a, {
                    environment: d,
                    target: e
                } = bv(), f = (0, c.useMemo)(() => {
                    let a = bL("creator-notifications", e, d);
                    return new bg.f(new aY.x({
                        robloxSiteDomain: bK(e, d),
                        basePath: a,
                        credentials: "include",
                        enableMrRouter: !0
                    }))
                }, [d, e]), g = (0, c.useMemo)(() => ({
                    notificationClient: f
                }), [f]);
                return c.default.createElement(dO.Provider, {
                    value: g
                }, b)
            },
            dQ = () => {
                let a = (0, c.useContext)(dO);
                if (null == a.notificationClient) throw Error("useNotificationClient must be used within a NotificationClientProvider");
                return a
            },
            dR = new class {
                on(a, b) {
                    this.listeners[a].add(b)
                }
                removeListener(a, b) {
                    this.listeners[a].delete(b)
                }
                emit(a, b) {
                    "allNotificationsRead" === a ? this.listeners[a].forEach(a => {
                        a("")
                    }) : void 0 !== b && this.listeners[a].forEach(a => {
                        a(b)
                    })
                }
                constructor() {
                    (0, b._)(this, "listeners", {
                        newNotification: new Set,
                        notificationRead: new Set,
                        notificationUnread: new Set,
                        allNotificationsRead: new Set
                    })
                }
            },
            dS = a => {
                let {
                    content: b
                } = a, {
                    translate: d
                } = (0, aR.A)();
                return c.default.createElement("span", null, d(b))
            },
            dT = (0, c.createContext)({
                anchorRef: null,
                buttonId: "",
                isLastMovementKeyboard: !1,
                isMenuOpen: !1,
                menuId: "",
                tab: null,
                setIsMenuOpen: () => {
                    throw Error("Not implemented")
                },
                onMouseEnterMenu: () => {
                    throw Error("Not implemented")
                },
                onMouseLeaveMenu: () => {
                    throw Error("Not implemented")
                },
                onKeyDownMenu: () => {
                    throw Error("Not implemented")
                }
            });
        dT.displayName = "TopNavigationDropdownTab";
        let dU = a => {
                let {
                    anchorRef: b,
                    buttonId: d,
                    children: e,
                    isLastMovementKeyboard: f,
                    isMenuOpen: g,
                    menuId: h,
                    tab: i,
                    setIsMenuOpen: j,
                    onMouseEnterMenu: k,
                    onMouseLeaveMenu: l,
                    onKeyDownMenu: m
                } = a, n = (0, c.useMemo)(() => ({
                    anchorRef: b,
                    buttonId: d,
                    isLastMovementKeyboard: f,
                    isMenuOpen: g,
                    menuId: h,
                    tab: i,
                    setIsMenuOpen: j,
                    onMouseEnterMenu: k,
                    onMouseLeaveMenu: l,
                    onKeyDownMenu: m
                }), [b, d, f, g, h, i, j, k, l, m]);
                return c.default.createElement(dT.Provider, {
                    value: n
                }, e)
            },
            dV = (0, f.f)()((a, b) => {
                let {
                    menuMinWidth: c
                } = b;
                return {
                    menu: {
                        minWidth: c
                    }
                }
            }),
            dW = (0, f.f)()(() => ({
                menuList: {
                    pointerEvents: "auto"
                },
                popoverStyle: {
                    pointerEvents: "none"
                }
            })),
            dX = (a, b) => null != a && null !== b,
            dY = (a, b) => "" === b || "/" === b ? a : "".concat(a, "/").concat(b.replace(/^\//, "")),
            dZ = a => {
                let {
                    items: b
                } = a, {
                    anchorRef: d,
                    buttonId: e,
                    isLastMovementKeyboard: f,
                    isMenuOpen: g,
                    menuId: h,
                    tab: j,
                    setIsMenuOpen: k,
                    onMouseEnterMenu: l,
                    onMouseLeaveMenu: m,
                    onKeyDownMenu: n
                } = (0, c.useContext)(dT), {
                    sendEvent: o
                } = bv(), {
                    classes: {
                        popoverStyle: p,
                        menuList: q
                    }
                } = dW(), r = (0, c.useCallback)(() => {
                    k(!1)
                }, [k]), s = (0, c.useCallback)(a => {
                    dX(a.path, j) && (o(cP(j.key, a.path)), setTimeout(() => {
                        r(), window.open(dY(j.href, a.path), "_self")
                    }, 100))
                }, [r, o, j]);
                return c.default.createElement(A.f, {
                    anchorOrigin: {
                        vertical: "bottom",
                        horizontal: "left"
                    },
                    transformOrigin: {
                        vertical: "top",
                        horizontal: "left"
                    },
                    MenuListProps: {
                        classes: {
                            root: q
                        },
                        onMouseEnter: l,
                        onMouseLeave: m,
                        onKeyDown: n
                    },
                    PopoverClasses: {
                        root: p
                    },
                    anchorEl: d,
                    id: h,
                    open: g,
                    onClose: r,
                    disableAutoFocusItem: !f,
                    "aria-labelledby": e,
                    role: "menu",
                    variant: "menu"
                }, b.map((a, d) => [...a.map(a => c.default.createElement(B.f, {
                    role: "menuitem",
                    onClick: b => {
                        b.preventDefault(), s(a)
                    },
                    key: a.title,
                    component: "a",
                    href: dX(a.path, j) ? dY(j.href, a.path) : void 0
                }, a.title)), d < b.length - 1 ? c.default.createElement(i.f, null) : null]))
            },
            d$ = (0, f.f)()(a => ({
                listItem: {
                    paddingTop: a.spacing(1.5),
                    paddingBottom: a.spacing(1.5)
                },
                dividerContainer: {
                    padding: a.spacing(.5, 0)
                }
            })),
            d_ = a => {
                let {
                    translatedItems: b,
                    tab: d
                } = a, {
                    classes: {
                        listItem: e,
                        dividerContainer: f
                    }
                } = d$(), {
                    sendEvent: h
                } = bv(), j = (0, c.useCallback)(a => {
                    h(cP(d.key, a.path)), setTimeout(() => {
                        window.open(dY(d.href, a.path), "_self")
                    }, 100)
                }, [h, d]);
                return c.default.createElement(C.f, null, b.map((a, h) => c.default.createElement(c.default.Fragment, {
                    key: a[0].path
                }, a.map(a => c.default.createElement(D.f, {
                    key: a.path,
                    onClick: () => j(a),
                    classes: {
                        root: e
                    }
                }, c.default.createElement(E.f, {
                    href: dY(d.href, a.path),
                    color: "inherit",
                    underline: "none"
                }, c.default.createElement(g.f, {
                    color: "primary",
                    variant: "largeLabel1"
                }, a.title)))), h !== b.length - 1 && c.default.createElement("div", {
                    className: f
                }, c.default.createElement(i.f, null)))))
            },
            d0 = [
                [{
                    translationKey: "Heading.Licenses",
                    path: "/explore/licenses"
                }, {
                    translationKey: "Heading.Roadmap",
                    path: "/roadmap"
                }]
            ],
            d1 = a => {
                let {
                    tab: b
                } = a, {
                    translate: d
                } = (0, aR.A)(), {
                    isCompact: e
                } = bv(), f = (0, c.useMemo)(() => d0.map(a => a.map(a => ({
                    path: a.path,
                    title: d(a.translationKey)
                }))), [d]);
                return e ? c.default.createElement(d_, {
                    translatedItems: f,
                    tab: b
                }) : c.default.createElement(dZ, {
                    items: f
                })
            };
        var d2 = ((ct = {}).Dropdown = "Dropdown", ct.Basic = "Basic", ct);
        let d3 = {
                key: "CreatorHub",
                title: "Heading.Creator",
                href: bM,
                path: ""
            },
            d4 = {
                icon: c.default.createElement(M.f, null),
                activeIcon: c.default.createElement(L.f, null),
                key: "Home",
                title: "Heading.Home",
                href: bM,
                path: "/"
            },
            d5 = {
                icon: c.default.createElement(M.f, null),
                activeIcon: c.default.createElement(L.f, null),
                key: "Home",
                title: "Heading.Home",
                href: bN,
                path: "/"
            },
            d6 = {
                icon: c.default.createElement(M.f, null),
                activeIcon: c.default.createElement(L.f, null),
                key: "Home",
                title: "Heading.Home",
                href: bO,
                path: "/"
            },
            d7 = {
                icon: c.default.createElement(O.f, null),
                activeIcon: c.default.createElement(N.f, null),
                key: "Documentation",
                title: "Heading.Learn",
                href: "".concat(bM, "/docs"),
                path: "/docs"
            },
            d8 = {
                key: "Assistant",
                title: "Heading.Assistant",
                href: "".concat(bM, "/docs/assistant"),
                path: "/docs/assistant"
            },
            d9 = {
                icon: c.default.createElement(O.f, null),
                activeIcon: c.default.createElement(N.f, null),
                key: "Documentation",
                title: "Heading.Learn",
                href: "".concat(bN, "/docs"),
                path: "/docs"
            },
            ea = {
                icon: c.default.createElement(O.f, null),
                activeIcon: c.default.createElement(N.f, null),
                key: "Documentation",
                title: "Heading.Learn",
                href: "".concat(bO, "/docs"),
                path: "/docs"
            },
            eb = {
                icon: c.default.createElement(P.f, null),
                activeIcon: c.default.createElement(P.f, null),
                key: "Explore",
                title: "Heading.Explore",
                href: bM,
                dropdownContentComponent: d1,
                path: "/",
                tabPath: "/explore/licenses"
            },
            ec = {
                icon: c.default.createElement(P.f, null),
                activeIcon: c.default.createElement(P.f, null),
                key: "Explore",
                title: "Heading.Explore",
                href: bN,
                dropdownContentComponent: d1,
                path: "/",
                tabPath: "/explore/licenses"
            },
            ed = {
                icon: c.default.createElement(P.f, null),
                activeIcon: c.default.createElement(P.f, null),
                key: "Explore",
                title: "Heading.Explore",
                href: bO,
                dropdownContentComponent: d1,
                path: "/",
                tabPath: "/explore/licenses"
            },
            ee = {
                icon: c.default.createElement(R.f, null),
                activeIcon: c.default.createElement(Q.f, null),
                key: "Forum",
                title: "Heading.Forums",
                href: "https://devforum.roblox.com/"
            },
            ef = {
                icon: c.default.createElement(R.f, null),
                activeIcon: c.default.createElement(Q.f, null),
                key: "Forum",
                title: "Heading.Forums",
                href: "https://forum.robloxdev.cn/"
            },
            eg = {
                icon: c.default.createElement(R.f, null),
                activeIcon: c.default.createElement(Q.f, null),
                key: "Forum",
                title: "Heading.Forums",
                href: "https://devforum.sitetest1.robloxlabs.com"
            },
            eh = {
                icon: c.default.createElement(R.f, null),
                activeIcon: c.default.createElement(Q.f, null),
                key: "Forum",
                title: "Heading.Forums",
                href: "https://devforum.sitetest3.robloxlabs.com"
            },
            ei = {
                icon: c.default.createElement(S.f, null),
                activeIcon: c.default.createElement(S.f, null),
                key: "CreatorEvents",
                title: "Heading.CreatorEvents",
                href: "https://events.roblox.com"
            },
            ej = {
                key: "Community",
                title: "Label.Community",
                href: "https://devforum.roblox.com",
                type: "Dropdown",
                dropdownContentComponent: () => {
                    let {
                        anchorRef: a,
                        isMenuOpen: b,
                        setIsMenuOpen: d,
                        tab: e
                    } = (0, c.useContext)(dT), {
                        sendEvent: f
                    } = bv(), [g, h] = (0, c.useState)(), {
                        classes: {
                            menu: i
                        }
                    } = dV({
                        menuMinWidth: g
                    }), j = (null == e ? void 0 : e.subTabs) || [];
                    (0, c.useEffect)(() => {
                        a && h(a.getBoundingClientRect().width)
                    }, [a]);
                    let k = (0, c.useCallback)(a => {
                        f(cP((null == e ? void 0 : e.key) || "", a.key)), setTimeout(() => {
                            window.open(a.href, "_self")
                        }, 100)
                    }, [e, f]);
                    return c.default.createElement(A.f, {
                        PaperProps: {
                            className: i
                        },
                        anchorOrigin: {
                            vertical: "bottom",
                            horizontal: "left"
                        },
                        transformOrigin: {
                            vertical: "top",
                            horizontal: "left"
                        },
                        open: b,
                        anchorEl: a,
                        onClose: () => d(!1),
                        variant: "menu"
                    }, j.map(a => c.default.createElement(B.f, {
                        component: "a",
                        href: a.href,
                        onClick: b => {
                            b.preventDefault(), k(a)
                        },
                        key: a.key,
                        value: a.key
                    }, c.default.createElement(dS, {
                        content: a.title
                    }))))
                },
                subTabs: [ee, ei]
            },
            ek = [d4, {
                icon: c.default.createElement(G.f, null),
                activeIcon: c.default.createElement(F.f, null),
                key: "CreatorDashboard",
                title: "Heading.Dashboard",
                href: "".concat(bM, "/dashboard/creations"),
                path: "/dashboard/creations"
            }, d7, eb, {
                icon: c.default.createElement(I.f, null),
                activeIcon: c.default.createElement(H.f, null),
                key: "Store",
                title: "Heading.Store",
                href: "".concat(bM, "/store"),
                path: "/store"
            }, {
                icon: c.default.createElement(K.f, null),
                activeIcon: c.default.createElement(J.f, null),
                key: "CommunityEvents",
                title: "Heading.CommunityEvents",
                href: "".concat(bM, "/events"),
                path: "/events"
            }, ee],
            el = [d5, {
                icon: c.default.createElement(G.f, null),
                activeIcon: c.default.createElement(F.f, null),
                key: "CreatorDashboard",
                title: "Heading.Dashboard",
                href: "".concat(bN, "/dashboard/creations"),
                path: "/dashboard/creations"
            }, d9, ec, {
                icon: c.default.createElement(I.f, null),
                activeIcon: c.default.createElement(H.f, null),
                key: "Store",
                title: "Heading.Store",
                href: "".concat(bN, "/store"),
                path: "/store"
            }, {
                icon: c.default.createElement(K.f, null),
                activeIcon: c.default.createElement(J.f, null),
                key: "CommunityEvents",
                title: "Heading.CommunityEvents",
                href: "".concat(bN, "/events"),
                path: "/events"
            }, eg],
            em = [d6, {
                icon: c.default.createElement(G.f, null),
                activeIcon: c.default.createElement(F.f, null),
                key: "CreatorDashboard",
                title: "Heading.Dashboard",
                href: "".concat(bO, "/dashboard/creations"),
                path: "/dashboard/creations"
            }, ea, ed, {
                icon: c.default.createElement(I.f, null),
                activeIcon: c.default.createElement(H.f, null),
                key: "Store",
                title: "Heading.Store",
                href: "".concat(bO, "/store"),
                path: "/store"
            }, {
                icon: c.default.createElement(K.f, null),
                activeIcon: c.default.createElement(J.f, null),
                key: "CommunityEvents",
                title: "Heading.CommunityEvents",
                href: "".concat(bO, "/events"),
                path: "/events"
            }, eh],
            en = [{
                icon: c.default.createElement(G.f, null),
                activeIcon: c.default.createElement(F.f, null),
                key: "CreatorDashboard",
                title: "Heading.Dashboard",
                href: "".concat(bQ, "/creations")
            }, ef],
            eo = [{
                icon: c.default.createElement(G.f, null),
                activeIcon: c.default.createElement(F.f, null),
                key: "CreatorDashboard",
                title: "Heading.Dashboard",
                href: "".concat(bR, "/creations")
            }, ef],
            ep = [{
                icon: c.default.createElement(G.f, null),
                activeIcon: c.default.createElement(F.f, null),
                key: "CreatorDashboard",
                title: "Heading.Dashboard",
                href: "".concat(bP, "/creations")
            }, ef],
            eq = [d3, ...ek, d8].reduce((a, b) => (a.set(b.key, b.title), a), new Map),
            er = [d3, {
                key: "Advertise",
                title: "Heading.AdsManager",
                href: bM,
                path: "/advertise"
            }, {
                key: "Talent",
                title: "Heading.Talent",
                href: bM,
                path: "/talent"
            }, ...ek].reduce((a, b) => (a.set(b.key, b), a), new Map),
            es = "Small",
            et = (0, f.f)()(a => ({
                container: {
                    borderRadius: 8,
                    height: "100%",
                    display: "flex",
                    justifyContent: "center",
                    alignItems: "center"
                },
                expanded: {
                    backgroundColor: a.palette.states.focus
                },
                hidden: {
                    display: "none",
                    pointerEvents: "none"
                },
                gridContainer: {
                    [a.breakpoints.down("Medium")]: {
                        paddingTop: 4,
                        paddingBottom: 4
                    }
                },
                popperContent: {
                    zIndex: a.zIndex.drawer + 2,
                    padding: 0,
                    right: 0,
                    top: 60,
                    position: "fixed"
                },
                bellButtonContainer: {
                    position: "relative",
                    display: "inlineflex",
                    alignItems: "center"
                },
                badge: {
                    position: "absolute",
                    top: 3,
                    left: 20,
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                    minWidth: 16,
                    minHeight: 16,
                    paddingLeft: 4,
                    paddingRight: 4,
                    pointerEvents: "none"
                }
            })),
            eu = (0, f.f)()(a => ({
                container: {
                    borderRadius: 8,
                    display: "flex",
                    flexDirection: "column",
                    transition: "all"
                },
                subNotif: {
                    transition: "all",
                    transitionDuration: "500ms",
                    marginBottom: 6
                },
                notExpanded: {
                    pointerEvents: "none",
                    opacity: "0"
                },
                rootNotif: {
                    zIndex: 1
                },
                bundleLabel: {
                    display: "flex",
                    flexDirection: "row",
                    justifyContent: "space-between",
                    paddingTop: 2,
                    paddingBottom: 2,
                    height: 22,
                    transition: "all",
                    transitionDuration: "500ms"
                },
                hidden: {
                    height: 0,
                    opacity: 0,
                    pointerEvents: "none",
                    padding: 0
                },
                bundleDecorationContainer: {
                    display: "flex",
                    flexDirection: "column",
                    alignItems: "center",
                    transition: "all",
                    transitionDuration: "500ms"
                },
                decorationTop: {
                    height: 8,
                    width: "96%",
                    borderRadius: "0px 0px 4px 4px",
                    backgroundColor: a.palette.surface[400],
                    marginTop: 1
                },
                decorationBottom: {
                    height: 8,
                    width: "92%",
                    borderRadius: "0px 0px 4px 4px",
                    backgroundColor: a.palette.surface[400],
                    marginTop: 1
                },
                paddingBottom: {
                    paddingBottom: 6
                }
            })),
            ev = ["get", "put", "post", "delete", "options", "head", "patch", "trace"],
            ew = (0, aY.a)({}),
            ex = async function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 5e3,
                    c = a.method.toLowerCase();
                if (!ev.includes(c)) throw Error("Unsupported notification CTA HTTP method: ".concat(a.method));
                let d = new AbortController,
                    e = setTimeout(() => d.abort(), b);
                try {
                    var f, g;
                    let {
                        response: b
                    } = await ew.request(c, a.url, {
                        credentials: "include",
                        headers: null != (f = a.headers) ? f : void 0,
                        body: null != (g = a.body) ? g : void 0,
                        bodySerializer: a => a,
                        parseAs: "stream",
                        signal: d.signal
                    });
                    if (!b.ok) throw Error("Notification CTA request failed with status ".concat(b.status))
                } finally {
                    clearTimeout(e)
                }
            }, ey = {
                development: "roblox-studio",
                production: "roblox-studio",
                sitetest1: "roblox-studio-sitetest1",
                sitetest2: "roblox-studio-sitetest2",
                sitetest3: "roblox-studio-sitetest3"
            }, ez = a => {
                a.stopPropagation()
            }, eA = a => {
                let {
                    button: b,
                    onCtaClick: d
                } = a, e, {
                    action: f,
                    httpRequest: g,
                    timeoutMs: h,
                    buttonText: i,
                    successText: j,
                    errorText: k
                } = b, {
                    launchStudioAction: l,
                    dialog: m
                } = (() => {
                    let {
                        open: a,
                        dialog: b
                    } = (() => {
                        let {
                            user: a
                        } = (0, aQ.s)(), {
                            locale: b
                        } = (0, aR.z)(), {
                            translate: c
                        } = (0, aR.A)(), {
                            target: d,
                            robloxEnvironment: e,
                            sendEvent: f
                        } = bv(), {
                            isCompatible: g,
                            open: h,
                            dialog: i
                        } = (0, bj.T)({
                            "Action.DownloadStudio": c("Action.DownloadStudio"),
                            "Message.CheckingStudio": c("Message.CheckingStudio") || c("Label.CheckingForStudio"),
                            "Message.OpenStudioError": c("Message.OpenStudioError") || c("Error.UnexpectedError"),
                            "Message.StartYourCreation": c("Message.StartYourCreation") || c("Label.GetStartedWithStudio")
                        }, {
                            startAttempt: a => f({
                                eventType: "studioStartAttempt",
                                context: "click",
                                parameters: {
                                    task: a.task
                                }
                            }),
                            startSuccess: (a, b) => f(function(a) {
                                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                                    c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                return {
                                    eventType: "studioStartSuccess",
                                    context: "click",
                                    parameters: {
                                        task: a,
                                        hasAuthCode: String(b),
                                        authCodeHash: c
                                    }
                                }
                            }(a.task, null == b ? void 0 : b.hasAuthCode, null == b ? void 0 : b.authCodeHash)),
                            download: (a, b) => {
                                (null == b ? void 0 : b.getDownloadCode) ? b.getDownloadCode().then(a => f(cT(a))).catch(() => f(cT())): f(cT())
                            }
                        });
                        return {
                            isCompatible: g,
                            dialog: i,
                            open: c => h(c, {
                                userId: null == a ? void 0 : a.id,
                                locale: null != b ? b : aR.v.English,
                                protocolScheme: "luobu" === d && (0, bk.W)() === bk.o.Windows ? "roblox-studio-qq" : ey[e],
                                distributorType: "Global"
                            })
                        }
                    })();
                    return {
                        launchStudioAction: (0, c.useCallback)(b => {
                            let {
                                actionType: c,
                                parameters: d
                            } = b;
                            switch (c) {
                                case "OpenStudioDefault":
                                    a({
                                        task: bj.e.Default
                                    });
                                    return;
                                case "OpenStudioReturnFromLogin":
                                    a({
                                        task: bj.e.ReturnFromLogin
                                    });
                                    return;
                                case "OpenStudioViewAsset": {
                                    let c = null == d ? void 0 : d.assetId;
                                    if (!c) return void console.error("OpenStudioViewAsset notification action missing assetId", b);
                                    a({
                                        task: bj.e.ViewAsset,
                                        assetId: c
                                    });
                                    return
                                }
                                case "OpenStudioEditPlace": {
                                    let c = null == d ? void 0 : d.placeId,
                                        e = null == d ? void 0 : d.universeId;
                                    if (!c || !e) return void console.error("OpenStudioEditPlace notification action missing placeId/universeId", b);
                                    a({
                                        task: bj.e.EditPlace,
                                        placeId: c,
                                        universeId: e
                                    });
                                    return
                                }
                                default:
                                    console.error("Unsupported notification action type", c)
                            }
                        }, [a]),
                        dialog: b
                    }
                })(), {
                    mutate: n,
                    reset: o,
                    isPending: p,
                    isSuccess: q,
                    isError: r,
                    submittedAt: s
                } = (0, aV.f)({
                    onError: a => console.error("Notification button click error", a),
                    mutationFn: a => {
                        let {
                            httpRequest: b,
                            timeoutMs: c
                        } = a;
                        return ex(b, c)
                    }
                }), t = (0, c.useCallback)(a => {
                    if (a.stopPropagation(), a.preventDefault(), null == d || d(b), g) {
                        if ("get" === g.method.toLowerCase()) return void window.open(g.url, "_blank", "noopener");
                        n({
                            httpRequest: g,
                            timeoutMs: h
                        })
                    } else f && l(f)
                }, [f, b, l, g, h, n, d]);
                return q ? e = j : r && (e = k), c.default.createElement(c.default.Fragment, null, c.default.createElement(a5.f, {
                    variant: "Standard",
                    size: "Small",
                    className: "grow basis-0",
                    isLoading: p,
                    isDisabled: p,
                    onClick: t
                }, i), e && "u" > typeof document ? (0, be.createPortal)(c.default.createElement(a9.f, {
                    key: s,
                    title: e,
                    shouldAutoDismiss: !0,
                    onClose: o,
                    onClick: ez
                }), document.body) : null, m)
            };
        eA.displayName = "NotificationCtaButtonContent";
        let eB = () => null;
        eB.displayName = "HiddenFallback";
        let eC = a => {
            let {
                button: b,
                onCtaClick: d
            } = a;
            return c.default.createElement(bi.f, {
                fallback: c.default.createElement(eB, null)
            }, c.default.createElement(eA, {
                button: b,
                onCtaClick: d
            }))
        };
        eC.displayName = "NotificationCtaButton";
        var eD = ((cu = eD || {})[cu.Invalid = 0] = "Invalid", cu[cu.Universe = 1] = "Universe", cu[cu.User = 2] = "User", cu[cu.Static = 3] = "Static", cu[cu.Asset = 4] = "Asset", cu[cu.Group = 5] = "Group", cu);
        let eE = {
                CampaignFilledNeutral: c.default.createElement(ah.f, {
                    color: "action"
                }),
                CheckFilledPositive: c.default.createElement(ag.f, {
                    color: "success"
                }),
                CopyrightNeutral: c.default.createElement(af.f, {
                    color: "action"
                }),
                CopyrightWarning: c.default.createElement(af.f, {
                    color: "warning"
                }),
                CopyrightNegative: c.default.createElement(af.f, {
                    color: "error"
                }),
                CreateFilledEmphasis: c.default.createElement(ae.f, {
                    color: "info"
                }),
                CreateFilledNeutral: c.default.createElement(ae.f, {
                    color: "action"
                }),
                CreateFilledWarning: c.default.createElement(ae.f, {
                    color: "warning"
                }),
                EditOffFilledNegative: c.default.createElement(ad.f, {
                    color: "error"
                }),
                ErrorFilledError: c.default.createElement(ac.f, {
                    color: "error"
                }),
                EventNeutral: c.default.createElement(S.f, {
                    color: "action"
                }),
                HappyFilledNeutral: c.default.createElement(ab.f, {
                    color: "action"
                }),
                NotificationBell: c.default.createElement(aa.f, {
                    color: "action"
                }),
                PlayArrowFilledEmphasis: c.default.createElement(_.f, {
                    color: "primary"
                }),
                PlayArrowFilledNeutral: c.default.createElement(_.f, {
                    color: "action"
                }),
                PlayArrowFilledWarning: c.default.createElement(_.f, {
                    color: "warning"
                }),
                PlayDisabledFilledNegative: c.default.createElement(_.f, {
                    color: "error"
                }),
                TranslateFilledNeutral: c.default.createElement($.f, {
                    color: "action"
                }),
                UpdateFilledEmphasis: c.default.createElement(Z.f, {
                    color: "primary"
                }),
                UpdateFilledNegative: c.default.createElement(Z.f, {
                    color: "error"
                }),
                UpdateFilledPositive: c.default.createElement(Z.f, {
                    color: "success"
                }),
                UpdateFilledWarning: c.default.createElement(Z.f, {
                    color: "warning"
                }),
                VideoCamFilledNeutral: c.default.createElement(Y.f, {
                    color: "action"
                }),
                VideoCamFilledEmphasis: c.default.createElement(Y.f, {
                    color: "primary"
                }),
                WarningFilledWarning: c.default.createElement(X.f, {
                    color: "warning"
                }),
                PersonAdd: c.default.createElement(W.f, {
                    color: "info"
                }),
                InfoFilledEmphasis: c.default.createElement(V.f, {
                    color: "info"
                }),
                InfoFilledNeutral: c.default.createElement(V.f, {
                    color: "action"
                }),
                PeopleFilled: c.default.createElement(J.f, {
                    color: "action"
                }),
                AttachMoney: c.default.createElement(U.f, {
                    color: "action"
                }),
                BarChartNeutral: c.default.createElement(T.f, {
                    color: "action"
                }),
                GiftBoxRegular: c.default.createElement(a6.f, {
                    name: "icon-regular-gift-box",
                    size: "XLarge"
                })
            },
            eF = {
                FilledBell: c.default.createElement(a6.f, {
                    name: "icon-filled-bell",
                    size: "XLarge",
                    className: "content-emphasis",
                    style: {
                        fontSize: 28
                    }
                }),
                FilledAlert: c.default.createElement(a6.f, {
                    name: "icon-filled-triangle-exclamation",
                    size: "XLarge",
                    className: "content-emphasis",
                    style: {
                        fontSize: 28
                    }
                }),
                FilledTriangleExclamation: c.default.createElement(a6.f, {
                    name: "icon-filled-triangle-exclamation",
                    size: "XLarge",
                    className: "content-emphasis",
                    style: {
                        fontSize: 28
                    }
                }),
                FilledClock: c.default.createElement(a6.f, {
                    name: "icon-filled-clock",
                    size: "XLarge",
                    className: "content-emphasis",
                    style: {
                        fontSize: 28
                    }
                }),
                FilledDocumentCircleSlash: c.default.createElement(a6.f, {
                    name: "icon-filled-document-circle-slash",
                    size: "XLarge",
                    className: "content-emphasis",
                    style: {
                        fontSize: 28
                    }
                }),
                GiftBoxRegular: c.default.createElement(a6.f, {
                    name: "icon-regular-gift-box",
                    size: "XLarge",
                    className: "content-emphasis",
                    style: {
                        fontSize: 28
                    }
                })
            },
            eG = a => {
                let {
                    targetId: b = "RegularBell",
                    enableNotificationsM2: d = !1
                } = a, {
                    translate: e
                } = (0, aR.A)(), f = null;
                return f = d ? eF[b] || eF.FilledBell : eE[b] || eE.NotificationBell, c.default.cloneElement(f, {
                    alt: e("Label.Icon"),
                    style: {
                        fontSize: 28
                    }
                })
            },
            eH = (0, f.f)()(() => ({
                m2Thumbnail: {
                    width: 48,
                    height: 48
                },
                m1Thumbnail: {
                    width: 24,
                    height: 24
                }
            })),
            eI = a => {
                let {
                    size: b
                } = a;
                return c.default.createElement("svg", {
                    width: b,
                    height: b,
                    viewBox: "0 0 48 48",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg"
                }, c.default.createElement("g", {
                    clipPath: "url(#clip0_430_46)"
                }, c.default.createElement("path", {
                    d: "M40.5 0H7.5C3.35786 0 0 3.35786 0 7.5V40.5C0 44.6421 3.35786 48 7.5 48H40.5C44.6421 48 48 44.6421 48 40.5V7.5C48 3.35786 44.6421 0 40.5 0Z",
                    fill: "#335FFF"
                }), c.default.createElement("path", {
                    d: "M13.6274 6L6 34.4663L34.4663 42.0938L42.0938 13.6274L13.6274 6ZM26.9591 29.0916L19.0046 26.9591L21.1371 19.0046L29.0947 21.1371L26.9591 29.0916Z",
                    fill: "#F7F7F8"
                })), c.default.createElement("defs", null, c.default.createElement("clipPath", {
                    id: "clip0_430_46"
                }, c.default.createElement("rect", {
                    width: "48",
                    height: "48",
                    fill: "white"
                }))))
            },
            eJ = a => {
                let {
                    children: b
                } = a, {
                    classes: d,
                    cx: e
                } = eH();
                return c.default.createElement("div", {
                    className: e("bg-surface-300 radius-medium flex items-center justify-center", d.m2Thumbnail)
                }, b)
            },
            eK = a => {
                let {
                    targetType: b,
                    targetId: d,
                    enableNotificationsM2: e
                } = a, {
                    translate: f
                } = (0, aR.A)(), {
                    classes: g
                } = eH();
                if ("RobloxLogo" === d) return c.default.createElement(eI, {
                    size: 48
                });
                switch (b) {
                    case eD.Universe:
                        if (e) return c.default.createElement(eJ, null, c.default.createElement(bd.x, {
                            "data-target-id": d,
                            targetId: Number(d),
                            type: bd.V.gameIcon,
                            imgClassName: "radius-medium",
                            alt: f("Label.UniverseThumbnailAltString")
                        }));
                        return c.default.createElement(n.f, {
                            alt: f("Label.UniverseThumbnailAltString"),
                            variant: "rounded",
                            className: g.m1Thumbnail
                        }, c.default.createElement(bd.x, {
                            targetId: Number(d),
                            type: bd.V.gameIcon,
                            imgClassName: "radius-medium",
                            alt: f("Label.UniverseThumbnailAltString")
                        }));
                    case eD.User:
                        if (e) return c.default.createElement(n.f, {
                            className: g.m2Thumbnail
                        }, c.default.createElement(bd.x, {
                            "data-target-id": d,
                            targetId: Number(d),
                            type: bd.V.avatarHeadshot,
                            imgClassName: "radius-medium",
                            alt: f("Label.AvatarThumbnail")
                        }));
                        return c.default.createElement(n.f, {
                            alt: f("Label.AvatarThumbnail"),
                            variant: "rounded",
                            className: g.m1Thumbnail
                        }, c.default.createElement(bd.x, {
                            targetId: Number(d),
                            type: bd.V.avatarHeadshot,
                            imgClassName: "radius-medium",
                            alt: f("Label.AvatarThumbnail")
                        }));
                    case eD.Static:
                        return c.default.createElement(eJ, null, c.default.createElement(eG, {
                            targetId: d,
                            enableNotificationsM2: e
                        }));
                    case eD.Asset:
                        return c.default.createElement(eJ, null, c.default.createElement(bd.x, {
                            "data-target-id": d,
                            targetId: Number(d),
                            type: bd.V.assetThumbnail,
                            imgClassName: "radius-medium",
                            alt: f("Label.AssetIconAltString")
                        }));
                    case eD.Group:
                        return c.default.createElement(eJ, null, c.default.createElement(bd.x, {
                            "data-target-id": d,
                            targetId: Number(d),
                            type: bd.V.groupIcon,
                            imgClassName: "radius-medium",
                            alt: f("Label.GroupIconAltString")
                        }));
                    default:
                        return c.default.createElement(eJ, null, c.default.createElement(eG, {
                            enableNotificationsM2: e
                        }))
                }
            },
            eL = "env(safe-area-inset-bottom, 0px)",
            eM = (0, f.f)()(a => ({
                skeleton: {
                    position: "fixed",
                    height: "100vh",
                    display: "flex",
                    width: 500,
                    flexDirection: "column",
                    right: 0,
                    top: 0,
                    zIndex: a.zIndex.modal,
                    [a.breakpoints.down("Medium")]: {
                        width: "100%"
                    },
                    pointerEvents: "none"
                },
                skeletonTray: {
                    flex: 1,
                    overflow: "hidden",
                    marginTop: 60
                },
                outerContainer: {
                    pointerEvents: "all",
                    backgroundColor: a.palette.surface[300],
                    borderRadius: 12,
                    flexGrow: 0,
                    display: "flex",
                    flexDirection: "column",
                    overflow: "hidden",
                    height: "calc(100% - 24px)",
                    margin: 12,
                    [a.breakpoints.down("Medium")]: {
                        height: "100%",
                        margin: 0
                    }
                },
                listContainer: {
                    flex: 1,
                    paddingLeft: 6,
                    paddingRight: 6,
                    columnGap: 6,
                    paddingTop: 6
                },
                notificationContainer: {
                    marginBottom: 6
                },
                bottomLoader: {
                    height: 60
                },
                fullCenter: {
                    flex: 1
                },
                snackbarContainer: {
                    position: "absolute",
                    width: "100%"
                },
                snackbarContent: {
                    padding: "6px 16px 6px  16px",
                    backgroundColor: a.palette.actionV2.primaryBrand.fill,
                    color: a.palette.content.static.light,
                    borderRadius: 6,
                    cursor: "pointer"
                },
                scrollableY: {
                    height: "100%",
                    overflowY: "auto",
                    overflowX: "hidden",
                    scrollbarWidth: "thin",
                    scrollbarColor: "transparent transparent",
                    scrollbarGutter: "auto",
                    "&::-webkit-scrollbar": {
                        width: 6,
                        position: "absolute"
                    },
                    "&::-webkit-scrollbar-thumb": {
                        borderRadius: "10rem",
                        transition: "background 0.2s ease"
                    },
                    "&::-webkit-scrollbar-track": {
                        background: "transparent",
                        position: "absolute",
                        right: 0
                    },
                    "&:hover": {
                        scrollbarColor: "".concat(a.palette.states.focusVisible, " transparent"),
                        "&::-webkit-scrollbar-thumb": {
                            background: a.palette.states.focusVisible
                        }
                    }
                },
                notificationsM2: {
                    marginTop: 0,
                    marginBottom: 12,
                    marginRight: 12,
                    marginLeft: 0,
                    maxHeight: 688,
                    minHeight: 300,
                    width: "min(360px, calc(100vw - 12px - 12px))",
                    overflowX: "hidden",
                    boxSizing: "content-box",
                    height: "calc(100vh - 72px) !important",
                    "@supports (height: 100dvh)": {
                        height: "calc(100dvh - 72px - ".concat(eL, ") !important")
                    },
                    overflowY: "auto",
                    [a.breakpoints.down(es)]: {
                        maxHeight: 712,
                        height: "calc(100vh - 72px) !important",
                        "@supports (height: 100dvh)": {
                            height: "calc(100dvh - 62px - ".concat(eL, ") !important"),
                            boxSizing: "border-box",
                            maxHeight: "none"
                        },
                        marginTop: 2,
                        marginLeft: 0,
                        marginRight: 0,
                        marginBottom: 0,
                        width: "100vw"
                    }
                },
                scrollableYM2: {
                    width: "100%",
                    overflowY: "auto",
                    scrollbarWidth: "thin",
                    scrollbarColor: "transparent transparent",
                    scrollbarGutter: "auto",
                    "&::-webkit-scrollbar-thumb": {
                        background: "transparent"
                    },
                    "&:hover::-webkit-scrollbar-thumb": {
                        background: "var(--color-shift-400)"
                    },
                    "&:hover": {
                        scrollbarColor: "var(--color-shift-400) transparent"
                    }
                },
                listContainerM2: {
                    flex: 1,
                    overflowY: "auto",
                    overflowX: "hidden",
                    scrollbarWidth: "thin",
                    scrollbarColor: "transparent transparent",
                    scrollbarGutter: "auto",
                    "&::-webkit-scrollbar": {
                        width: 6,
                        position: "absolute"
                    },
                    "&::-webkit-scrollbar-thumb": {
                        borderRadius: "10rem",
                        transition: "background 0.2s ease"
                    }
                },
                emptyStateHeader: {
                    marginTop: 30,
                    marginBottom: 8
                },
                errorStateHeader: {
                    marginTop: 20
                },
                emptyStateDescription: {
                    marginTop: 0,
                    paddingLeft: 30,
                    paddingRight: 30,
                    textAlign: "center",
                    marginBottom: 28
                },
                retryButton: {
                    minWidth: 70
                },
                snackbarM2Wrapper: {
                    position: "absolute !important",
                    display: "flex !important",
                    justifyContent: "center !important",
                    alignItems: "center !important",
                    top: 0,
                    left: 0,
                    right: 0,
                    zIndex: a.zIndex.modal
                },
                snackbarM2: {
                    marginTop: 20,
                    cursor: "pointer",
                    width: "auto !important",
                    position: "static !important",
                    zIndex: a.zIndex.modal,
                    minWidth: "0 !important",
                    transition: "none !important",
                    transform: "none !important"
                },
                tooltipContent: {
                    "> span:first-child": {
                        visibility: "visible !important",
                        top: "22px !important"
                    }
                }
            })),
            eN = "calc(var(--font-size-350) * 1.4)",
            eO = (0, f.f)()(a => ({
                card: {
                    borderRadius: 8,
                    backgroundColor: "transparent"
                },
                container: {
                    backgroundColor: a.palette.surface[400],
                    padding: "8px 12px 8px 8px",
                    flexWrap: "nowrap",
                    gap: 4,
                    minHeight: 52,
                    alignItems: "center"
                },
                containerMultiLine: {
                    alignItems: "flex-start"
                },
                readIconContainer: {
                    height: "100%",
                    display: "flex",
                    justifyContent: "center",
                    flexDirection: "column",
                    alignItems: "center",
                    padding: 5
                },
                readIcon: {
                    borderRadius: "100%"
                },
                notificationText: {
                    overflow: "hidden"
                },
                truncatedText: {
                    overflow: "hidden",
                    display: "-webkit-box",
                    WebkitLineClamp: 2,
                    WebkitBoxOrient: "vertical",
                    wordBreak: "break-word"
                },
                disabledDot: {
                    backgroundColor: a.palette.states.disabled
                },
                rightSection: {
                    gap: 2,
                    flexWrap: "nowrap",
                    alignItems: "center"
                },
                badgeContainer: {
                    width: 16,
                    height: 16,
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center"
                },
                timeText: {
                    whiteSpace: "nowrap",
                    fontSize: 14,
                    lineHeight: 1.4
                },
                menuButton: {
                    padding: 2,
                    width: 20,
                    height: 20,
                    "&:hover": {
                        backgroundColor: "transparent"
                    }
                },
                root: {
                    maxWidth: 360,
                    outlineOffset: -5,
                    [a.breakpoints.down(es)]: {
                        width: "100%"
                    }
                },
                contentWrapper: {
                    display: "flex",
                    padding: "16px 20px"
                },
                linkWrapper: {
                    maxWidth: 360
                },
                clickable: {
                    cursor: "pointer"
                },
                content: {
                    marginLeft: 12,
                    flex: 1
                },
                title: {
                    flex: 1,
                    marginTop: 0,
                    marginBottom: 2
                },
                titleOnly: {
                    WebkitLineClamp: 4
                },
                titleMeta: {
                    height: eN
                },
                readIndicator: {
                    position: "relative",
                    marginRight: 8,
                    width: 4,
                    marginLeft: 0
                },
                isOnOverflowingList: {
                    marginRight: -11
                },
                overflowBtn: {
                    height: "20px !important",
                    width: "20px !important",
                    position: "relative"
                },
                overflowBtnClickable: {
                    position: "absolute !important",
                    top: "calc(16px + (".concat(eN, " - 20px) / 2)"),
                    right: 20,
                    pointerEvents: "auto",
                    cursor: "pointer",
                    zIndex: 2
                },
                overflowBtnClickableWrapper: {
                    position: "absolute",
                    top: 0,
                    right: 0
                },
                overflowBtnHidden: {
                    visibility: "hidden",
                    opacity: 0,
                    right: 0,
                    transition: "visibility 0s, opacity 0.3s ease-in-out",
                    pointerEvents: "none"
                },
                overflowMenu: {
                    minWidth: 180,
                    marginRight: 8,
                    marginTop: 40,
                    padding: 4
                },
                overflowMenuPortal: {
                    zIndex: "".concat(a.zIndex.drawer + 3, " !important")
                }
            })),
            eP = a => {
                var b, d;
                let {
                    notification: e,
                    onNotificationClick: f,
                    children: g
                } = a;
                return (null == e || null == (b = e.creatorStreamNotificationContent) ? void 0 : b.clickAction) ? c.default.createElement(ak.f, {
                    onClick: f
                }, c.default.createElement(E.f, {
                    href: null == e || null == (d = e.creatorStreamNotificationContent) ? void 0 : d.clickAction,
                    color: "inherit",
                    target: "_blank",
                    underline: "none"
                }, g)) : c.default.createElement(c.default.Fragment, null, g)
            },
            eQ = "relative content-default flex focus-visible:bg-surface-200 focus-visible:outline-focus -margin-top-xsmall margin-bottom-xsmall",
            eR = a => {
                let {
                    className: b,
                    ariaHidden: d
                } = a, {
                    translate: e
                } = (0, aR.A)(), {
                    cx: f
                } = eO();
                return c.default.createElement(a4.f, {
                    size: "Large",
                    as: "button",
                    variant: "Utility",
                    icon: "icon-filled-three-dots-vertical",
                    ariaLabel: e("Label.NotificationMenuAria"),
                    "aria-hidden": d,
                    className: f("shrink-0", b)
                })
            },
            eS = (0, c.forwardRef)((a, b) => {
                var d, e, f, i, j, k, l, m, n, o, p, q, r, s, t, u;
                let {
                    notificationContent: v,
                    reportNewUnseenNotifFrontier: w,
                    markReadStatus: x,
                    notificationGroupIndex: y,
                    enableNotificationsM2: z = !1,
                    unseenNotifFrontierIndex: C,
                    isListOverflowing: D
                } = a, F, G, H, {
                    translate: I
                } = (0, aR.A)(), {
                    sendEvent: J
                } = bv(), {
                    classes: K,
                    cx: L
                } = eO(), [M, N] = (0, c.useState)(null), [O, P] = (0, c.useState)(!1), [Q, R] = (0, c.useState)(!1), S = (0, c.useRef)(null), T = (0, c.useRef)(null), U = (0, c.useRef)(null), V = (0, c.useCallback)(a => {
                    T.current = a, b && "current" in b && (b.current = a)
                }, [b]), W = (0, c.useCallback)(() => {
                    x && v.notificationId && !v.read && x(v.notificationId, !0)
                }, [x, v.notificationId, v.read]), X = (0, c.useCallback)(() => {
                    J({
                        eventType: "clickNotification",
                        context: "click",
                        parameters: cQ(v, y)
                    })
                }, [v, y, J]), Y = (0, c.useCallback)(() => {
                    X(), W()
                }, [W, X]), Z = (0, c.useCallback)(a => {
                    var b;
                    J({
                        eventType: "clickNotificationCtaButton",
                        context: "click",
                        parameters: {
                            ...cQ(v, y),
                            buttonText: null != (b = a.buttonText) ? b : ""
                        }
                    }), W()
                }, [W, v, y, J]), $ = function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "Label.ElapsedTime",
                        {
                            translate: d
                        } = (0, aR.A)(),
                        e = (0, c.useCallback)(() => {
                            let c = function(a) {
                                    if (!a) return {
                                        translationKey: ""
                                    };
                                    let b = Math.floor(Date.now() / 1e3) - a;
                                    return b < 60 ? {
                                        translationKey: "Now"
                                    } : b < 3600 ? {
                                        translationKey: "Minutes",
                                        translationKeyParam: "minutes",
                                        paramValue: Math.floor(b / 60)
                                    } : b < 86400 ? {
                                        translationKey: "Hours",
                                        translationKeyParam: "hours",
                                        paramValue: Math.floor(b / 3600)
                                    } : b < 604800 ? {
                                        translationKey: "Days",
                                        translationKeyParam: "days",
                                        paramValue: Math.floor(b / 86400)
                                    } : b < 2628e3 ? {
                                        translationKey: "Weeks",
                                        translationKeyParam: "weeks",
                                        paramValue: Math.floor(b / 604800)
                                    } : b < 31536e3 ? {
                                        translationKey: "Months",
                                        translationKeyParam: "months",
                                        paramValue: Math.floor(b / 2628e3)
                                    } : {
                                        translationKey: "Years",
                                        translationKeyParam: "years",
                                        paramValue: Math.floor(b / 31536e3)
                                    }
                                }(Math.round(a)),
                                e = {};
                            return c.translationKeyParam && c.paramValue && (e[c.translationKeyParam] = c.paramValue.toString()), d("".concat(b).concat(c.translationKey), e)
                        }, [a, d, b]),
                        [f, g] = (0, c.useState)(() => e()),
                        h = (0, c.useCallback)(() => {
                            g(e())
                        }, [e]);
                    return (0, c.useEffect)(() => {
                        h()
                    }, [h]), (0, c.useEffect)(() => {
                        let b, c = function(a) {
                            if (!a) return null;
                            let b = Math.floor(Date.now() / 1e3) - a;
                            return b < 3600 ? 6e4 : b < 86400 ? 864e5 : null
                        }(Math.round(a));
                        return null != c && (b = setTimeout(() => {
                            h()
                        }, c)), () => {
                            clearTimeout(b)
                        }
                    }, [a, h, f]), f
                }((null != (d = v.createdUtcTimeInMs) ? d : 0) / 1e3, "Label.ElapsedTimeShort");
                F = (0, c.useRef)({}), G = (0, c.useRef)(null), H = (0, c.useMemo)(() => {
                    let a = () => {
                        var a, b, c, d, e, f, g, h;
                        v && J({
                            eventType: "NotificationItemImpression",
                            context: "impression",
                            parameters: {
                                id: v.notificationId,
                                type: v.notificationType,
                                title: null != (a = null == (f = v.creatorStreamNotificationContent) ? void 0 : f.title) ? a : "",
                                notificationGroupIndex: null != (b = null == y ? void 0 : y.toString()) ? b : "",
                                clickAction: null != (c = null == (g = v.creatorStreamNotificationContent) ? void 0 : g.clickAction) ? c : "",
                                referenceId: null != (d = v.referenceId) ? d : "",
                                read: null != (e = null == (h = v.read) ? void 0 : h.toString()) ? e : "false",
                                productTeam: cC
                            }
                        })
                    };
                    return {
                        debounced: () => {
                            G.current && window.clearTimeout(G.current), G.current = window.setTimeout(a, 100)
                        },
                        cancel: () => {
                            G.current && (window.clearTimeout(G.current), G.current = null)
                        }
                    }
                }, [v, J, y]), (0, c.useEffect)(() => {
                    let a = U.current;
                    if (!a || !v) return;
                    let b = new IntersectionObserver(a => {
                            a.forEach(a => {
                                if (a.isIntersecting) {
                                    var b;
                                    let a = null != (b = v.notificationId) ? b : "",
                                        c = F.current[a];
                                    (!c || Date.now() - c >= 6e4) && H.debounced(), F.current[a] = Date.now()
                                }
                            })
                        }, {
                            root: null,
                            rootMargin: "0px",
                            threshold: .5
                        }),
                        c = new IntersectionObserver(a => {
                            a.forEach(a => {
                                if (a.isIntersecting) {
                                    var b;
                                    let a = null != (b = v.notificationId) ? b : "";
                                    z && void 0 !== y && void 0 !== C && y < C && (null == w || w(a))
                                }
                            })
                        }, {
                            root: null,
                            rootMargin: "0px",
                            threshold: .8
                        });
                    return b.observe(a), c.observe(a), () => {
                        b.unobserve(a), b.disconnect(), c.unobserve(a), c.disconnect(), H.cancel()
                    }
                }, [U, v, H, y, w, z, C]);
                let _ = (0, c.useCallback)(a => {
                        a && !Q && J({
                            eventType: "openNotificationOverflowMenu",
                            context: "click",
                            parameters: cQ(v, y)
                        }), R(a)
                    }, [Q, v, y, J]),
                    aa = (0, c.useCallback)(() => {
                        N(null)
                    }, []),
                    ab = (0, c.useCallback)(a => {
                        a.stopPropagation(), a.preventDefault(), aa()
                    }, [aa]),
                    ac = (0, c.useCallback)(a => {
                        J(a ? {
                            eventType: "clickNotificationMarkAsRead",
                            context: "click",
                            parameters: cQ(v, y)
                        } : {
                            eventType: "clickNotificationMarkAsUnread",
                            context: "click",
                            parameters: cQ(v, y)
                        }), x && v.notificationId && x(v.notificationId, a), R(!1)
                    }, [x, v, y, J]),
                    ad = !v.read,
                    ae = (0, c.useCallback)(() => {
                        ac(!v.read)
                    }, [ac, v.read]),
                    {
                        sanitizedNotificationTitle: af,
                        plainNotificationTitle: ag,
                        sanitizedNotificationBody: ah,
                        plainNotificationBody: ak
                    } = (0, c.useMemo)(() => {
                        var a, b;
                        let c = {
                                ALLOWED_TAGS: ["b", "i", "u", "s", "br"],
                                ALLOWED_ATTR: []
                            },
                            d = bh.f.sanitize("".concat(null == v || null == (a = v.creatorStreamNotificationContent) ? void 0 : a.title), c),
                            e = bh.f.sanitize("".concat(null == v || null == (b = v.creatorStreamNotificationContent) ? void 0 : b.body), c),
                            f = d.replaceAll(/<[^>]*>?/g, "").trim(),
                            g = e.replaceAll(/<[^>]*>?/g, "").trim();
                        return {
                            sanitizedNotificationTitle: d,
                            plainNotificationTitle: f,
                            sanitizedNotificationBody: e,
                            plainNotificationBody: g
                        }
                    }, [null == (f = v.creatorStreamNotificationContent) ? void 0 : f.title, null == (i = v.creatorStreamNotificationContent) ? void 0 : i.body]),
                    al = !!(null == v || null == (j = v.creatorStreamNotificationContent) ? void 0 : j.body);
                if ((0, c.useEffect)(() => {
                        if (S.current) {
                            let a = parseFloat(getComputedStyle(S.current).lineHeight) || 19.6;
                            P(S.current.offsetHeight > 1.5 * a || al)
                        }
                    }, [af, al]), z) {
                    let a = !v.read,
                        b = !!(null == v || null == (p = v.creatorStreamNotificationContent) ? void 0 : p.clickAction),
                        d = !ak,
                        e = c.default.createElement("div", {
                            ref: U,
                            className: L("flex", K.contentWrapper)
                        }, c.default.createElement(eK, {
                            targetType: null == v || null == (q = v.creatorStreamNotificationContent) ? void 0 : q.targetType,
                            targetId: null == v || null == (r = v.creatorStreamNotificationContent) ? void 0 : r.targetId,
                            enableNotificationsM2: z
                        }), c.default.createElement("div", {
                            className: L(K.content, "min-width-0")
                        }, c.default.createElement("div", {
                            className: "flex relative"
                        }, c.default.createElement("h4", {
                            className: L(K.title, K.truncatedText, "text-title-medium", {
                                [K.titleOnly]: d,
                                "content-emphasis": ad,
                                "content-muted": !ad
                            }),
                            title: ag,
                            dangerouslySetInnerHTML: {
                                __html: af
                            }
                        }), c.default.createElement("div", {
                            className: L("flex items-center shrink-0", K.titleMeta)
                        }, c.default.createElement("div", {
                            className: L("padding-left-small padding-right-small no-wrap text-no-wrap text-body-small", {
                                "content-default": ad,
                                "content-muted": !ad
                            })
                        }, $), a && c.default.createElement(ai.f, {
                            className: K.readIndicator,
                            variant: "dot"
                        }), c.default.createElement(eR, {
                            className: L(K.overflowBtnHidden, K.overflowBtn),
                            ariaHidden: !0
                        }))), ak && c.default.createElement("p", {
                            title: ak,
                            className: L(K.truncatedText, "margin-none text-body-medium", {
                                "content-default": ad,
                                "content-muted": !ad
                            }),
                            dangerouslySetInnerHTML: {
                                __html: ah
                            }
                        }), !!(null == v || null == (t = v.creatorStreamNotificationContent) || null == (s = t.buttons) ? void 0 : s.length) && c.default.createElement("div", {
                            className: "flex gap-small padding-top-medium"
                        }, v.creatorStreamNotificationContent.buttons.map(a => c.default.createElement(eC, {
                            key: a.buttonText,
                            button: a,
                            onCtaClick: Z
                        }))))),
                        f = c.default.createElement(a3.V, {
                            open: Q,
                            onOpenChange: _
                        }, c.default.createElement(a3.J, {
                            asChild: !0
                        }, c.default.createElement("div", {
                            className: K.overflowBtnClickableWrapper
                        }, c.default.createElement(eR, {
                            className: L("padding-large", K.overflowBtnClickable, K.overflowBtn),
                            ariaHidden: !1
                        }))), c.default.createElement(a3.T, {
                            side: "bottom",
                            align: "end",
                            className: K.overflowMenuPortal,
                            ariaLabel: I("Label.Menu")
                        }, c.default.createElement("div", {
                            role: "none",
                            tabIndex: -1,
                            onClick: a => {
                                a.stopPropagation(), a.preventDefault()
                            },
                            onKeyDown: a => {
                                ("Enter" === a.key || " " === a.key) && (a.stopPropagation(), a.preventDefault())
                            }
                        }, c.default.createElement(a1.k, {
                            size: "Medium",
                            "aria-label": I("Label.ActionsForContent", {
                                content: I(ad ? "Label.MarkAsRead" : "Label.MarkAsUnread")
                            }),
                            className: L("bg-surface-200 radius-medium", K.overflowMenu)
                        }, c.default.createElement(a1.d, {
                            className: "radius-medium",
                            value: ad ? "mark-as-read" : "mark-as-unread",
                            title: I(ad ? "Label.MarkAsRead" : "Label.MarkAsUnread"),
                            "aria-label": I(ad ? "Label.MarkAsRead" : "Label.MarkAsUnread"),
                            tabIndex: 0,
                            onSelect: ae,
                            onKeyDown: a => {
                                var b, c;
                                "Enter" === a.key || " " === a.key ? (a.preventDefault(), ae(), null == (b = T.current) || b.focus()) : ("Tab" === a.key || "ArrowDown" === a.key || "ArrowUp" === a.key || "ArrowLeft" === a.key || "ArrowRight" === a.key || "Escape" === a.key) && (null == (c = T.current) || c.focus())
                            }
                        })))));
                    return b ? c.default.createElement("div", {
                        className: L(eQ, "hover:bg-surface-200", K.root, {
                            [K.isOnOverflowingList]: D
                        })
                    }, c.default.createElement("div", {
                        className: "relative width-full"
                    }, c.default.createElement(E.f, {
                        tabIndex: 0,
                        ref: V,
                        href: null == (u = v.creatorStreamNotificationContent) ? void 0 : u.clickAction,
                        target: "_blank",
                        underline: "none",
                        className: "focus-visible:block focus-visible:bg-surface-200 focus-visible:outline-focus",
                        color: "inherit",
                        onClick: Y
                    }, e), f)) : c.default.createElement("div", {
                        tabIndex: 0,
                        role: "alert",
                        ref: V,
                        className: L(eQ, K.root, {
                            [K.isOnOverflowingList]: D
                        })
                    }, c.default.createElement("div", {
                        className: "relative width-full"
                    }, e, f))
                }
                return c.default.createElement(aj.f, {
                    classes: {
                        root: K.card
                    }
                }, c.default.createElement(eP, {
                    notification: v,
                    onNotificationClick: X
                }, c.default.createElement(h.f, {
                    ref: U,
                    className: L(K.container, O && K.containerMultiLine),
                    container: !0,
                    onClick: () => {
                        x && !v.read && x(v.notificationId, !0)
                    }
                }, c.default.createElement(h.f, {
                    item: !0,
                    XSmall: "auto"
                }, c.default.createElement(eK, {
                    targetType: null == v || null == (k = v.creatorStreamNotificationContent) ? void 0 : k.targetType,
                    targetId: null == v || null == (l = v.creatorStreamNotificationContent) ? void 0 : l.targetId,
                    enableNotificationsM2: z
                })), c.default.createElement(h.f, {
                    item: !0,
                    XSmall: !0,
                    className: K.notificationText,
                    zeroMinWidth: !0
                }, c.default.createElement(h.f, {
                    container: !0,
                    direction: "column"
                }, c.default.createElement(g.f, {
                    ref: S,
                    variant: "body1",
                    className: K.truncatedText,
                    dangerouslySetInnerHTML: {
                        __html: af
                    }
                }), (null == v || null == (m = v.creatorStreamNotificationContent) ? void 0 : m.body) && c.default.createElement(g.f, {
                    variant: "body2",
                    color: "secondary",
                    className: K.truncatedText
                }, v.creatorStreamNotificationContent.body))), c.default.createElement(h.f, {
                    item: !0,
                    XSmall: "auto"
                }, c.default.createElement(h.f, {
                    container: !0,
                    alignItems: "center",
                    className: K.rightSection
                }, c.default.createElement("div", {
                    className: K.badgeContainer
                }, !v.read && (null == v || null == (n = v.creatorStreamNotificationContent) ? void 0 : n.clickAction) && c.default.createElement(ai.f, {
                    variant: "dot"
                }), !(null == v || null == (o = v.creatorStreamNotificationContent) ? void 0 : o.clickAction) && c.default.createElement(ai.f, {
                    variant: "dot",
                    classes: {
                        badge: K.disabledDot
                    }
                })), c.default.createElement(g.f, {
                    color: "secondary",
                    className: K.timeText
                }, $))))), c.default.createElement(A.f, {
                    id: "notification-menu-".concat(null != y ? y : 0, "-").concat(null != (e = v.createdUtcTimeInMs) ? e : 0),
                    variant: "modal",
                    anchorEl: M,
                    open: !!M,
                    onClose: aa,
                    anchorOrigin: {
                        vertical: "bottom",
                        horizontal: "right"
                    },
                    transformOrigin: {
                        vertical: "top",
                        horizontal: "right"
                    },
                    MenuListProps: {
                        "aria-labelledby": I("Label.NotificationMenuAria")
                    }
                }, c.default.createElement(B.f, {
                    variant: "standardMenu",
                    onClick: ab
                }, c.default.createElement(g.f, {
                    variant: "body1",
                    color: "primary"
                }, I("Action.TurnOffNotifications")))))
            });
        eS.displayName = "Notification";
        let eT = a => {
                let {
                    notificationGroup: b,
                    notificationGroupIndex: d,
                    markReadStatus: e
                } = a, {
                    classes: f
                } = eu(), [i, j] = (0, c.useState)(!1), k = (0, c.useRef)(null), [l, m] = (0, c.useState)(0);
                (0, c.useEffect)(() => {
                    var a;
                    m((null == (a = k.current) ? void 0 : a.offsetHeight) || 0), k.current && (k.current.style.height = "0px", k.current.style.transition = "all 500ms")
                }, []);
                let n = () => {
                    j(!i), k.current && (k.current.style.height = i ? "0px" : "".concat(l, "px"))
                };
                return 0 === b.children.length ? c.default.createElement(eS, {
                    markReadStatus: e,
                    enableNotificationsM2: !1,
                    notificationGroupIndex: d,
                    notificationContent: b.titleNotification
                }) : c.default.createElement(h.f, {
                    className: f.container
                }, c.default.createElement("div", {
                    className: "".concat(f.bundleLabel, " ").concat(i ? "" : f.hidden)
                }, c.default.createElement(g.f, {
                    variant: "footer"
                }, "Bundle"), c.default.createElement(g.f, {
                    variant: "footer",
                    color: "info",
                    onClick: n
                }, "Show Less")), c.default.createElement(h.f, {
                    onClick: () => {
                        i || n(), b.titleNotification.read || e(b.titleNotification.notificationId, !0)
                    },
                    className: "".concat(f.rootNotif, " ").concat(i ? f.paddingBottom : "")
                }, c.default.createElement(eS, {
                    enableNotificationsM2: !1,
                    notificationContent: b.titleNotification
                }), c.default.createElement("div", {
                    className: "".concat(f.bundleDecorationContainer, " ").concat(i ? f.hidden : "")
                }, c.default.createElement("div", {
                    className: f.decorationTop
                }), b.children.length > 1 && c.default.createElement("div", {
                    className: f.decorationBottom
                }))), c.default.createElement("div", {
                    ref: k
                }, b.children.map((a, b) => c.default.createElement("div", {
                    key: a.notificationId,
                    className: "".concat(f.bundleDecorationContainer, " ").concat(i ? "" : f.notExpanded),
                    style: {
                        transform: i ? "translateY(0%)" : "translateY(-".concat((b + 1) * 110, "%)"),
                        zIndex: -b - 1
                    }
                }, c.default.createElement(eS, {
                    enableNotificationsM2: !1,
                    notificationContent: a
                })))))
            },
            eU = a => {
                let {
                    size: b,
                    enableNotificationsM2: d
                } = a, e = (0, al.i)();
                return d ? c.default.createElement("svg", {
                    width: b,
                    height: b,
                    viewBox: "0 0 62 53",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg"
                }, c.default.createElement("path", {
                    d: "M28.5365 2.7375C29.5246 1.0875 31.9949 1.0875 32.983 2.7375L59.662 47.2875C60.6501 48.9375 59.415 51 57.4387 51H4.08078C2.10456 51 0.869423 48.9375 1.85753 47.2875L28.5365 2.7375Z",
                    stroke: e.palette.content.standard,
                    strokeWidth: "3",
                    strokeLinecap: "round",
                    strokeLinejoin: "round"
                }), c.default.createElement("circle", {
                    cx: "30.6846",
                    cy: "38.8516",
                    r: "2.375",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M30.6846 30.75V19.5",
                    stroke: e.palette.content.standard,
                    strokeWidth: "3",
                    strokeLinecap: "round"
                })) : c.default.createElement("svg", {
                    width: b,
                    height: b,
                    viewBox: "0 0 96 96",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg"
                }, c.default.createElement("path", {
                    opacity: "0.7",
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M8 42C8 57.44 20.56 70 36 70C40.5891 70 44.9237 68.8905 48.7498 66.9256C51.1395 64.5674 52.9104 61.5717 53.3346 58.6658C54.2226 51.5538 54.2226 44.4458 53.3346 37.3318C52.4966 31.5958 46.4046 25.5038 40.6666 24.6658C37.1106 24.2218 33.5546 23.9998 30.0006 23.9998C26.4446 23.9998 22.8886 24.2218 19.3346 24.6658C16.4289 25.0902 13.4324 26.8619 11.0733 29.2524C9.10912 33.078 8 37.4118 8 42ZM30.0006 64.3638C36.1066 64.3638 45.6546 56.0358 46.7226 55.0858C47.6226 54.2858 47.7026 52.9058 46.9046 52.0058C46.1026 51.1058 44.7246 51.0238 43.8246 51.8238C40.2646 54.9838 33.3626 59.9998 30.0006 59.9998C26.6366 59.9998 19.7366 54.9838 16.1766 51.8238C15.2746 51.0238 13.8986 51.1058 13.0966 52.0058C12.2966 52.9058 12.3766 54.2858 13.2766 55.0858C14.3466 56.0358 23.8926 64.3638 30.0006 64.3638ZM23.4546 41.4538C23.4546 39.6458 21.9886 38.1818 20.1806 38.1818C18.3746 38.1818 16.9106 39.6458 16.9106 41.4538C16.9106 43.2618 18.3746 44.7258 20.1806 44.7258C21.9886 44.7258 23.4546 43.2618 23.4546 41.4538ZM43.0906 41.4538C43.0906 39.6458 41.6246 38.1818 39.8186 38.1818C38.0126 38.1818 36.5446 39.6458 36.5446 41.4538C36.5446 43.2618 38.0126 44.7258 39.8186 44.7258C41.6246 44.7258 43.0906 43.2618 43.0906 41.4538Z",
                    fill: e.palette.content.muted
                }), c.default.createElement("path", {
                    opacity: "0.7",
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M74.1684 12.292C76.4464 9.746 79.4864 8 83.8184 8C89.4784 8 93.3164 10.926 93.3164 16.13V16.208C93.3164 21.222 89.8204 23.31 85.4904 24.146L85.0724 26.73H81.1944L80.3224 20.308L80.5124 20.122C85.4904 19.93 87.5044 18.562 87.5044 16.36V16.284C87.5044 14.422 86.0984 13.282 83.7024 13.282C81.4244 13.282 79.4864 14.23 77.6624 16.092L74.1684 12.292ZM86 36.0008H80V30.0008H86V36.0008Z",
                    fill: e.palette.content.muted
                }), c.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M36 70C20.56 70 8 57.44 8 42C8 26.56 20.56 14 36 14C51.44 14 64 26.56 64 42C64 57.44 51.44 70 36 70ZM62.508 63.266C67.186 57.44 70 50.052 70 42C70 23.222 54.778 8 36 8C17.222 8 2 23.222 2 42C2 60.778 17.222 76 36 76C43.116 76 49.712 73.808 55.172 70.072L71.93 86.828C73.88 88.782 77.046 88.782 79 86.828C80.954 84.874 80.954 81.71 79 79.758L62.508 63.266Z",
                    fill: e.palette.content.muted
                }))
            },
            eV = a => {
                let {
                    size: b,
                    enableNotificationsM2: d
                } = a, e = (0, al.i)();
                return d ? c.default.createElement("svg", {
                    width: "121",
                    height: "121",
                    viewBox: "0 0 121 121",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg"
                }, c.default.createElement("path", {
                    d: "M92.0911 1.1032L3.2259 24.9146C1.6255 25.3434 0.675757 26.9884 1.10458 28.5888L24.9159 117.454C25.3448 119.054 26.9898 120.004 28.5902 119.575L117.455 95.7639C119.056 95.3351 120.005 93.6901 119.577 92.0897L95.7653 3.22452C95.3365 1.62412 93.6915 0.674375 92.0911 1.1032Z",
                    stroke: e.palette.components.divider,
                    strokeOpacity: "1",
                    strokeWidth: "2"
                }), c.default.createElement("path", {
                    d: "M71.7557 45.5874C73.8177 43.5252 77.3407 44.5027 78.0457 47.3325L87.1957 84.0964C87.6637 85.9744 86.0067 87.6964 84.1117 87.3004L46.1737 79.3764C43.2557 78.7674 42.1817 75.1614 44.2887 73.0544L71.7557 45.5874ZM72.1497 81.7364L84.1407 84.2414L81.2517 72.6354L72.1497 81.7364ZM58.1897 78.8204L68.6407 81.0034L80.4057 69.2378L77.8887 59.1226L58.1897 78.8204ZM75.1357 48.0571C74.9947 47.4912 74.2887 47.2961 73.8767 47.7085L46.4097 75.1754C45.9887 75.5964 46.2047 76.3184 46.7877 76.4404L54.7427 78.1014C54.8077 77.9884 54.8877 77.8814 54.9837 77.7854L77.0437 55.7251L75.1357 48.0571Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M26.4535 72.1214C31.3395 61.6564 41.1115 60.5319 47.0685 60.9829C47.8945 61.0455 48.5135 61.7655 48.4515 62.5913C48.3895 63.4172 47.6695 64.0364 46.8435 63.9741C41.3605 63.5589 33.2655 64.6238 29.1725 73.3914C28.8215 74.1414 27.9285 74.4654 27.1785 74.1144C26.4275 73.7644 26.1035 72.8724 26.4535 72.1214Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M31.0469 50.9712C32.1509 50.9712 33.0469 51.8668 33.0469 52.9712C33.0469 54.0758 32.1509 54.9712 31.0469 54.9712C29.9419 54.9712 29.0469 54.0758 29.0469 52.9712C29.0469 51.8668 29.9419 50.9712 31.0469 50.9712Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M42.0519 46.2212C44.2639 46.2212 46.0579 48.0148 46.0579 50.2271C46.0579 52.4393 44.2639 54.2329 42.0519 54.2329C39.8399 54.2328 38.0469 52.4392 38.0469 50.2271C38.0469 48.0149 39.8399 46.2213 42.0519 46.2212Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M54.6738 29.8218C55.0058 29.0632 55.8898 28.7176 56.6478 29.0493C57.4068 29.3815 57.7528 30.2661 57.4208 31.0249C53.8728 39.136 57.2078 46.9044 59.2838 49.7105C59.7768 50.3764 59.6358 51.3155 58.9698 51.8081C58.3038 52.3006 57.3647 52.1604 56.8717 51.4946C54.3987 48.1521 50.5538 39.2404 54.6738 29.8218Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M72.6631 28.3198C73.4481 28.0552 74.3001 28.4766 74.5651 29.2612C74.8291 30.0462 74.4071 30.8978 73.6221 31.1626C70.1381 32.3376 68.0011 35.206 66.9011 38.1548C66.3541 39.6218 66.0881 41.0519 66.0391 42.1958C66.0151 42.7679 66.0461 43.2391 66.1081 43.5894C66.1761 43.9655 66.2591 44.0875 66.2471 44.0718C66.7441 44.7343 66.6091 45.6743 65.9471 46.1714C65.2851 46.6681 64.3451 46.5339 63.8481 45.8716C63.4591 45.3537 63.2621 44.708 63.1561 44.1196C63.0461 43.5025 63.0111 42.8033 63.0421 42.0679C63.1051 40.5955 63.4391 38.8546 64.0911 37.106C65.3901 33.6224 68.0521 29.8752 72.6631 28.3198Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M27.4829 40.5728C29.1049 40.573 30.4199 41.8875 30.4199 43.5093C30.4199 45.131 29.1049 46.4456 27.4829 46.4458C25.8619 46.4458 24.5469 45.1311 24.5469 43.5093C24.5469 41.8874 25.8619 40.5728 27.4829 40.5728Z",
                    fill: e.palette.content.standard
                }), c.default.createElement("path", {
                    d: "M37.7586 34.1626C37.9196 33.5625 38.5365 33.206 39.1365 33.3667L44.0395 34.6802C44.6395 34.841 44.9965 35.458 44.8355 36.0581L43.5216 40.9614C43.3606 41.5615 42.7435 41.9181 42.1435 41.7573L37.2405 40.4429C36.6405 40.2821 36.2845 39.6651 36.4445 39.065L37.7586 34.1626Z",
                    fill: e.palette.content.standard
                })) : c.default.createElement("svg", {
                    width: b,
                    height: b,
                    viewBox: "0 0 96 96",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg"
                }, c.default.createElement("path", {
                    d: "M12.2034 86.9165L48.3634 73.9965C53.8834 72.0365 55.4834 64.9565 51.3234 60.7965L33.2034 42.6765C29.0434 38.5165 22.0034 40.1165 20.0034 45.6365L7.08344 81.7965C5.96344 84.9965 9.00344 88.0365 12.2034 86.9165Z",
                    fill: e.palette.content.muted
                }), c.default.createElement("path", {
                    d: "M56.4834 49.7565L76.7234 29.5165C78.6834 27.5565 81.8434 27.5565 83.8034 29.5165L84.0434 29.7565C85.2034 30.9165 87.1234 30.9165 88.2834 29.7565C89.4434 28.5965 89.4434 26.6765 88.2834 25.5165L88.0434 25.2765C83.7634 20.9965 76.7634 20.9965 72.4834 25.2765L52.2434 45.5165C51.0834 46.6765 51.0834 48.5965 52.2434 49.7565C53.4034 50.9165 55.3234 50.9165 56.4834 49.7565Z",
                    fill: e.palette.content.muted
                }), c.default.createElement("path", {
                    d: "M36.4834 29.2765L36.2434 29.5165C35.0834 30.6765 35.0834 32.5965 36.2434 33.7565C37.4034 34.9165 39.3234 34.9165 40.4834 33.7565L40.7234 33.5165C45.0034 29.2365 45.0034 22.2365 40.7234 17.9565L40.5234 17.7565C39.3234 16.5565 37.4034 16.5565 36.2434 17.7565C35.0834 18.9165 35.0834 20.8365 36.2434 21.9965L36.4834 22.2365C38.4034 24.1565 38.4034 27.3565 36.4834 29.2765Z",
                    fill: e.palette.content.muted
                }), c.default.createElement("path", {
                    d: "M64.4834 49.2765L60.2434 53.5165C59.0834 54.6765 59.0834 56.5965 60.2434 57.7565C61.4034 58.9165 63.3234 58.9165 64.4834 57.7565L68.7234 53.5165C70.6834 51.5565 73.8434 51.5565 75.8034 53.5165L80.1234 57.8365C81.2834 58.9965 83.2034 58.9965 84.3634 57.8365C85.5234 56.6765 85.5234 54.7565 84.3634 53.5965L80.0434 49.2765C75.7234 44.9965 68.7634 44.9965 64.4834 49.2765Z",
                    fill: e.palette.content.muted
                }), c.default.createElement("path", {
                    d: "M56.4834 25.2765L44.2434 37.5165C43.0834 38.6765 43.0834 40.5965 44.2434 41.7565C45.4034 42.9165 47.3234 42.9165 48.4834 41.7565L60.7234 29.5165C65.0034 25.2365 65.0034 18.2365 60.7234 13.9565L56.4834 9.7165C55.3234 8.5565 53.4034 8.5565 52.2434 9.7165C51.0834 10.8765 51.0834 12.7965 52.2434 13.9565L56.4834 18.1965C58.4034 20.1565 58.4034 23.3565 56.4834 25.2765Z",
                    fill: e.palette.content.muted
                }))
            },
            eW = (0, f.f)()({
                header: {
                    paddingLeft: 12,
                    paddingRight: 6,
                    paddingTop: 12,
                    display: "flex",
                    flexDirection: "row",
                    justifyContent: "space-between",
                    alignItems: "center"
                },
                markAllAsReadButton: {
                    padding: 8
                },
                iconButton: {
                    padding: 4
                },
                headerM2: {
                    flex: 1
                },
                markAllAsReadButtonM2: {
                    marginTop: 5
                },
                settingsButtonM2: {
                    marginTop: 5,
                    marginRight: -2
                }
            }),
            eX = a => {
                let {
                    notifications: b,
                    newNotificationExists: d,
                    userId: e,
                    markAllAsRead: f,
                    setExpanded: i,
                    onSettingsClick: j,
                    markAllIsDisabled: l = 0 === b.length,
                    markAllReadRef: m = null,
                    enableNotificationsM2: n = !1
                } = a, {
                    translate: o
                } = (0, aR.A)(), {
                    sendEvent: q,
                    environment: r,
                    target: s
                } = bv(), {
                    notificationClient: t
                } = dQ(), {
                    classes: u,
                    cx: v
                } = eW(), w = (0, c.useCallback)(() => {
                    var a, c;
                    j ? j() : window.open("".concat("luobu" === s ? "production" === r ? bP : "staging" === r ? bQ : bR : (null == (c = window) || null == (a = c.location) ? void 0 : a.origin) ? window.location.host.startsWith("devforum") || window.location.host.startsWith("music") ? window.location.origin.replace(/(devforum|music)/, "create") : window.location.origin : "production" === r ? bM : "staging" === r ? bN : bO, "/settings/notifications"), "_self"), i(!1), q({
                        eventType: "ClickNotificationSettingsButton",
                        context: "click",
                        parameters: {
                            ...cD({
                                hasUnSeenNotifications: d,
                                unreadNotificationCount: b.filter(a => !a.titleNotification.read).length,
                                notificationsCount: b.length
                            }),
                            productTeam: cC
                        }
                    })
                }, [r, j, q, i, s, d, b]), x = (0, c.useCallback)(() => {
                    try {
                        null == t || t.creatorStreamNotificationsMarkAllCreatorStreamNotificationsRead({
                            userId: e,
                            creatorStreamNotificationsMarkAllCreatorStreamNotificationsReadRequest: {
                                notificationChannel: 8
                            }
                        })
                    } catch (a) {
                        console.error("Failed to mark all as read", a)
                    }
                    f(), q({
                        eventType: "MarkAllNotificationsRead",
                        context: "click",
                        parameters: {
                            ...cD({
                                hasUnSeenNotifications: d,
                                unreadNotificationCount: b.filter(a => !a.titleNotification.read).length,
                                notificationsCount: b.length
                            }),
                            productTeam: cC
                        }
                    })
                }, [e, t, f, q, d, b]);
                return n ? c.default.createElement("div", {
                    className: "flex padding-left-xlarge padding-right-medium flex-row items-center justify-items-center"
                }, c.default.createElement("h2", {
                    className: v(u.headerM2, "padding-top-large padding-bottom-medium margin-none text-heading-small content-emphasis")
                }, o("Heading.NotificationTray")), c.default.createElement(a5.f, {
                    className: u.markAllAsReadButtonM2,
                    variant: "Utility",
                    size: "Medium",
                    isDisabled: l,
                    ref: m,
                    onClick: x
                }, o("Label.MarkAllRead")), c.default.createElement(a4.f, {
                    icon: "icon-regular-gear",
                    size: "Medium",
                    variant: "Utility",
                    className: u.settingsButtonM2,
                    ariaLabel: o("Action.Settings"),
                    onClick: w
                })) : c.default.createElement(h.f, {
                    className: u.header
                }, c.default.createElement(g.f, {
                    variant: "h6"
                }, o("Heading.NotificationTray")), c.default.createElement("div", null, c.default.createElement(p.f, {
                    size: "small",
                    variant: "text",
                    color: "secondary",
                    className: u.markAllAsReadButton,
                    onClick: x
                }, o("Action.MarkAllAsRead")), c.default.createElement(k.f, {
                    "aria-label": o("Action.Settings"),
                    onClick: w
                }, c.default.createElement(am.f, {
                    color: "secondary"
                }))))
            },
            eY = a => {
                let {
                    handler: b
                } = a, d = (0, c.useRef)(null);
                return (0, c.useEffect)(() => {
                    let a = d.current;
                    if (!a) return;
                    let c = new IntersectionObserver(a => {
                        a.forEach(a => {
                            a.isIntersecting && b()
                        })
                    }, {
                        root: null,
                        threshold: .9
                    });
                    return c.observe(a), () => c.disconnect()
                }, [d, b]), c.default.createElement("div", {
                    ref: d,
                    style: {
                        height: 0,
                        width: 0,
                        opacity: 0
                    }
                })
            },
            eZ = c.default.forwardRef((a, b) => {
                let {
                    failedToLoadPage: d,
                    loadingMoreNotifs: e,
                    avoidLoadingMoreNotifs: f,
                    notifications: g,
                    newNotificationExists: h,
                    userId: i,
                    markAllAsRead: j,
                    setExpanded: k,
                    onSettingsClick: l,
                    markReadStatus: m,
                    listRef: n,
                    freshNotificationsSnackbar: o = {
                        count: 0,
                        show: !1,
                        close: () => {},
                        onScrollToTop: () => {}
                    },
                    failedMarkingNotification: p,
                    setFailedMarkingNotification: q,
                    retryNotifications: r,
                    setNewUnseenNotifFrontier: s,
                    reportNewUnseenNotifFrontier: t,
                    listScrollRef: u,
                    unseenNotifFrontierIndex: v,
                    trayContentFirstFocusableElRef: w,
                    showNewLookTooltip: x
                } = a, {
                    count: y = 0,
                    show: z = !1,
                    close: A = () => {},
                    onScrollToTop: B
                } = o, {
                    translate: C
                } = (0, aR.A)(), [D, E] = (0, c.useState)(!1), {
                    classes: F,
                    cx: G
                } = eM(), [H, I] = (0, c.useState)(!1), J = (0, c.useCallback)(a => {
                    n.current = a, E(!!a)
                }, [n]), K = (0, c.useCallback)(() => {
                    let a = n.current;
                    a && I(a.scrollHeight > a.clientHeight)
                }, [n]);
                (0, c.useEffect)(() => {
                    let a = n.current;
                    if (!a) return;
                    K();
                    let b = new ResizeObserver(K);
                    return b.observe(a), () => b.disconnect()
                }, [n, K, g.length, e]);
                let L = G("flex flex-col items-center justify-center", F.listContainerM2),
                    M = (0, c.useCallback)(() => {
                        n.current && (n.current.scrollTo({
                            top: 0,
                            behavior: "smooth"
                        }), B())
                    }, [n, B]),
                    N = (0, c.useCallback)(() => {
                        s(g[0].titleNotification.notificationId)
                    }, [s, g]);
                (0, c.useEffect)(() => {
                    let a = n.current;
                    if (!a) return;
                    let b = () => {
                            (null == u ? void 0 : u.current) && (u.current = {
                                scrollTop: a.scrollTop,
                                scrollHeight: a.scrollHeight
                            })
                        },
                        c = () => {
                            requestAnimationFrame(b)
                        };
                    return b(), a.addEventListener("scroll", b), a.addEventListener("focusin", c), () => {
                        a.removeEventListener("scroll", b), a.removeEventListener("focusin", c)
                    }
                }, [n, D, u]);
                let O = null,
                    P = !1;
                g && 0 !== g.length ? O = c.default.createElement("div", {
                    ref: J,
                    className: G(F.scrollableY, F.scrollableYM2)
                }, c.default.createElement(eY, {
                    handler: N
                }), g.map((a, b) => {
                    let d = {
                        notificationContent: a.titleNotification,
                        notificationGroupIndex: b,
                        markReadStatus: m,
                        enableNotificationsM2: !0,
                        isListOverflowing: H,
                        reportNewUnseenNotifFrontier: t,
                        unseenNotifFrontierIndex: v
                    };
                    return 0 === b ? c.default.createElement(eS, {
                        ...d,
                        key: a.titleNotification.notificationId,
                        ref: w
                    }) : c.default.createElement(eS, {
                        key: a.titleNotification.notificationId,
                        ...d
                    })
                }), e && !f && c.default.createElement("div", {
                    className: "flex items-center justify-center padding-large"
                }, c.default.createElement(ba.f, {
                    size: "Medium",
                    variant: "Indeterminate",
                    ariaLabel: C("Label.LoadingMore"),
                    value: 50
                }))) : e ? O = c.default.createElement("div", {
                    className: L
                }, c.default.createElement(ba.f, {
                    size: "Large",
                    variant: "Indeterminate",
                    ariaLabel: C("Label.Loading"),
                    value: 50
                })) : d ? (P = !0, O = c.default.createElement("div", {
                    className: L
                }, c.default.createElement("div", {
                    className: "flex flex-col items-center gap-2"
                }, c.default.createElement(eU, {
                    enableNotificationsM2: !0,
                    size: 72
                }), c.default.createElement("h4", {
                    className: G(F.emptyStateHeader, F.errorStateHeader, "text-heading-small content-emphasis")
                }, C("Label.SomethingWentWrong") || "Something went wrong"), c.default.createElement("p", {
                    className: G(F.emptyStateDescription, "text-body-medium content-default")
                }, C("Description.NotificationsFailed") || "Notifications failed to load")), c.default.createElement(a5.f, {
                    className: F.retryButton,
                    variant: "Standard",
                    size: "Medium",
                    onClick: a => {
                        a.preventDefault(), a.stopPropagation(), r()
                    }
                }, C("Label.Retry") || "Retry"))) : O = c.default.createElement("div", {
                    className: L
                }, c.default.createElement(eV, {
                    enableNotificationsM2: !0,
                    size: 128
                }), c.default.createElement("h2", {
                    className: G(F.emptyStateHeader, "text-heading-small content-emphasis")
                }, C("Label.NoNotificationsAvailable")), c.default.createElement("p", {
                    className: G(F.emptyStateDescription, "text-body-medium content-default")
                }, C("Description.NoNotificationsAvailable")));
                let Q = !P && (d || p),
                    R = (0, c.useMemo)(() => 0 === y ? "" : C(1 === y ? "Label.OneNewNotification" : "Message.NewNotificationsWithCount", {
                        count: Math.min(10, y) + (y >= 10 ? "+" : "")
                    }), [y, C]),
                    S = (0, c.useMemo)(() => 0 === g.length, [g]),
                    T = c.default.createElement("div", {
                        ref: b,
                        "aria-label": C("Label.NotificationTray") || "Notification Tray",
                        className: G("shadow-transient-high radius-large stroke-standard stroke-muted bg-surface-100 border-color-standard border border-radius-large relative flex flex-col", F.notificationsM2)
                    }, Q && c.default.createElement(a9.f, {
                        onClose: () => q(!1),
                        shouldAutoDismiss: !0,
                        title: C("Message.GenericError")
                    }), z && y > 0 && c.default.createElement("div", {
                        className: F.snackbarM2Wrapper
                    }, c.default.createElement(a9.f, {
                        className: F.snackbarM2,
                        title: R,
                        shouldAutoDismiss: !0,
                        onClose: A,
                        onClick: a => {
                            a.stopPropagation(), null === a.target.closest("button") && M()
                        },
                        onKeyDown: a => {
                            a.stopPropagation(), ("Enter" === a.key || " " === a.key) && M()
                        }
                    })), c.default.createElement(eX, {
                        markAllIsDisabled: S,
                        markAllReadRef: S ? void 0 : w,
                        notifications: g,
                        newNotificationExists: h,
                        userId: i,
                        markAllAsRead: j,
                        setExpanded: k,
                        onSettingsClick: l,
                        enableNotificationsM2: !0
                    }), O);
                return c.default.createElement(a7.W, {
                    hasBeak: !0,
                    delayDurationMs: 0,
                    open: x,
                    onOpenChange: () => {},
                    title: C("Message.NotificationsHasNewLookTitle"),
                    description: C("Message.NotificationsHasNewLookDescription"),
                    position: "left-start",
                    contentClassName: G("padding-top-[var(--size-150)] padding-bottom-small", F.tooltipContent)
                }, c.default.createElement(a7.y, {
                    asChild: !0
                }, T))
            });
        eZ.displayName = "NotificationListM2";
        var e$ = ((cv = e$ || {}).Refresh = "refresh", cv.Paginate = "paginate", cv.ReloadAll = "reloadAll", cv);
        let e_ = c.default.forwardRef((a, b) => {
            let {
                failedToLoad: d,
                listRef: e,
                loadingTray: f,
                markAllAsRead: i,
                newNotificationExists: j,
                noMoreNotifications: k,
                notifications: l,
                setNewNotificationExists: m,
                setNotifications: n,
                userId: q,
                loadPage: r,
                setExpanded: s,
                onSettingsClick: t,
                enableNotificationsM2: u,
                freshNotificationsSnackbar: v,
                reportNewUnseenNotifFrontier: w,
                setNewUnseenNotifFrontier: x,
                listScrollRef: y,
                unseenNotifFrontierIndex: z,
                expanded: A,
                trayContentFirstFocusableElRef: B,
                showNewLookTooltip: C
            } = a, {
                translate: D
            } = (0, aR.A)(), {
                classes: E,
                cx: F
            } = eM(), {
                notificationClient: G
            } = dQ(), [H, I] = (0, c.useState)(!1), J = d && 0 === l.length, K = !J && !k && (!l || 0 === l.length), L = !J && !K, M = (0, c.useCallback)(() => {
                m(!1), n([]), r(e$.ReloadAll)
            }, [r, m, n]), N = (0, c.useCallback)(() => {
                n(a => a.map(a => {
                    var b;
                    let c = structuredClone(a);
                    return c.titleNotification.read = !0, null == (b = c.children) || b.forEach(a => {
                        a.read = !0
                    }), c
                }))
            }, [n]), O = (0, c.useCallback)((a, b) => {
                n(c => c.map(c => c.titleNotification.notificationId !== b ? c : {
                    ...c,
                    titleNotification: {
                        ...c.titleNotification,
                        read: a
                    }
                }))
            }, [n]), P = (0, c.useCallback)(async (a, b) => {
                try {
                    await (null == G ? void 0 : G.creatorStreamNotificationsMarkCreatorStreamNotificationsRead({
                        userId: q,
                        notificationId: a,
                        creatorStreamNotificationsMarkCreatorStreamNotificationsReadRequest: {
                            status: b
                        }
                    }, {
                        keepalive: !0
                    })), O(b, a), I(!1)
                } catch (a) {
                    I(!0)
                }
            }, [G, O, q]);
            return ((0, c.useEffect)(() => {
                let a = a => O(!0, a),
                    b = a => O(!1, a);
                return dR.on("notificationRead", a), dR.on("notificationUnread", b), dR.on("allNotificationsRead", N), () => {
                    dR.removeListener("notificationRead", a), dR.removeListener("notificationUnread", b), dR.removeListener("allNotificationsRead", N)
                }
            }, [N, O]), (0, c.useEffect)(() => {
                if (!L) return () => {};
                let a = () => {
                        if (e.current) {
                            let {
                                scrollHeight: a,
                                scrollTop: b,
                                clientHeight: c
                            } = e.current;
                            a - b - c <= 250 && r(e$.Paginate)
                        }
                    },
                    b = e.current;
                return b && b.addEventListener("scroll", a), () => {
                    b && b.removeEventListener("scroll", a)
                }
            }, [L, e, r]), u) ? c.default.createElement(eZ, {
                ref: b,
                showNewLookTooltip: C,
                trayContentFirstFocusableElRef: B,
                expanded: A,
                reportNewUnseenNotifFrontier: w,
                avoidLoadingMoreNotifs: k,
                failedToLoadPage: d,
                loadingMoreNotifs: f,
                notifications: l,
                newNotificationExists: j,
                userId: q,
                markAllAsRead: i,
                setExpanded: s,
                onSettingsClick: t,
                markReadStatus: P,
                failedMarkingNotification: H,
                setFailedMarkingNotification: I,
                retryNotifications: M,
                listRef: e,
                freshNotificationsSnackbar: v,
                setNewUnseenNotifFrontier: x,
                listScrollRef: y,
                unseenNotifFrontierIndex: z
            }) : c.default.createElement("div", {
                ref: b,
                className: E.skeleton
            }, c.default.createElement("div", {
                className: E.skeletonTray
            }, c.default.createElement("div", {
                className: E.outerContainer
            }, c.default.createElement("div", {
                className: E.snackbarContainer
            }, c.default.createElement(an.f, {
                anchorOrigin: {
                    horizontal: "center",
                    vertical: "top"
                },
                open: j,
                autoHideDuration: 6e3,
                className: E.snackbarContainer,
                onClick: M
            }, c.default.createElement("div", {
                className: E.snackbarContent
            }, c.default.createElement(g.f, {
                variant: "body1"
            }, D("Action.ViewNewNotifications"))))), c.default.createElement(eX, {
                notifications: l,
                newNotificationExists: j,
                userId: q,
                markAllAsRead: i,
                setExpanded: s,
                onSettingsClick: t,
                enableNotificationsM2: u,
                markAllIsDisabled: 0 === l.length
            }), J && c.default.createElement(h.f, {
                container: !0,
                justifyContent: "center",
                alignItems: "center",
                flexDirection: "column",
                spacing: 3,
                className: E.fullCenter
            }, c.default.createElement(h.f, {
                container: !0,
                justifyContent: "center",
                alignItems: "center",
                flexDirection: "column",
                spacing: .5,
                item: !0
            }, c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(eU, {
                size: 128
            })), c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(g.f, {
                variant: "h4"
            }, D("Label.NotificationLoadFail"))), c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(g.f, {
                variant: "body2",
                color: "secondary"
            }, D("Label.NotificationRetrySuggestion")))), c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(p.f, {
                color: "primary",
                variant: "outlined",
                onClick: M
            }, D("Action.NotificationRefresh")))), K && c.default.createElement(h.f, {
                container: !0,
                justifyContent: "center",
                alignItems: "center",
                className: E.fullCenter
            }, c.default.createElement(o.f, null)), L && l.length > 0 && c.default.createElement(h.f, {
                ref: e,
                className: F(E.listContainer, E.scrollableY)
            }, l.map((a, b) => c.default.createElement(h.f, {
                className: E.notificationContainer,
                key: "group-".concat(a.titleNotification.notificationId)
            }, ("None" === a.groupingType || "Summarized" === a.groupingType) && c.default.createElement(eS, {
                enableNotificationsM2: null != u && u,
                reportNewUnseenNotifFrontier: w,
                notificationContent: a.titleNotification,
                notificationGroupIndex: b,
                markReadStatus: P
            }), "Bundled" === a.groupingType && c.default.createElement(eT, {
                notificationGroup: a,
                notificationGroupIndex: b,
                markReadStatus: P
            }))), f && c.default.createElement(h.f, {
                container: !0,
                justifyContent: "center",
                alignItems: "center",
                className: E.bottomLoader
            }, c.default.createElement(o.f, null))), L && 0 === l.length && c.default.createElement(h.f, {
                container: !0,
                justifyContent: "center",
                alignItems: "center",
                flexDirection: "column",
                spacing: .5,
                className: E.fullCenter
            }, c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(eV, {
                size: 128
            })), c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(g.f, {
                variant: "h4",
                color: "secondary"
            }, D("Label.NoNotificationsAvailable")))))))
        });
        e_.displayName = "NotificationList";
        let e0 = a => {
                let {
                    count: b
                } = a, {
                    classes: d,
                    cx: e
                } = et(), {
                    translate: f
                } = (0, aR.A)(), g = (0, c.useMemo)(() => b >= 99 ? "99+" : b.toString(), [b]), h = (0, c.useMemo)(() => f("Message.UnreadNotificationsWithCount", {
                    count: g
                }) || "".concat(b, " unread"), [b, g, f]);
                return 0 === b ? null : c.default.createElement("span", {
                    tabIndex: -1,
                    className: e(d.badge, "padding-x-xsmall radius-circle text-label-small content-emphasis bg-system-emphasis"),
                    "aria-label": h
                }, g)
            },
            e1 = a => {
                let {
                    userId: b,
                    size: d = "large",
                    onSettingsClick: e,
                    sendEvent: f,
                    enableNotificationsM2: g
                } = a, {
                    classes: i,
                    cx: j
                } = et(), {
                    translate: l
                } = (0, aR.A)(), {
                    notificationClient: n
                } = dQ(), [o, p] = (0, aS.j)("NotificationTrayNewLookSeen.".concat(b), "false"), [q, r] = (0, c.useState)(!1), [s, t] = (0, c.useState)(!1), [u, v] = (0, c.useState)([]), [w, x] = (0, c.useState)(""), [y, z] = (0, c.useState)(!1), [A, B] = (0, c.useState)(!1), [C, D] = (0, c.useState)(!1), [E, F] = (0, c.useState)(0), [G, H] = (0, c.useState)(0), [I, J] = (0, c.useState)(!1), [K, L] = (0, c.useState)(void 0), [M, N] = (0, c.useState)(!1), O = (0, c.useRef)({
                    scrollTop: 0,
                    scrollHeight: 0
                }), P = (0, c.useRef)(!0), Q = (0, c.useRef)(!1), R = (0, c.useRef)(null), S = (0, c.useRef)(null), T = (0, c.useRef)(null), U = (0, c.useRef)(null), V = (0, c.useRef)(0), W = (0, c.useRef)(""), X = (0, c.useRef)(!0), Y = (0, c.useRef)(!1), Z = (0, c.useRef)({}), $ = (0, c.useRef)({}), _ = (0, c.useRef)(!1), ab = (0, c.useRef)(!1), ac = (0, c.useRef)(!1), ad = (0, c.useRef)(q), ae = (0, c.useRef)(null), af = (0, c.useRef)(null), {
                    reportNewUnseenNotifFrontier: ag,
                    setLastSeenNotificationId: ah,
                    setNewUnseenNotifFrontier: aj,
                    unseenNotifFrontierIndex: ak,
                    lastSeenNotificationId: al
                } = function(a) {
                    var b;
                    let {
                        notifications: d,
                        userId: e
                    } = a, [f, g] = (0, c.useState)(null == (b = d[0]) ? void 0 : b.titleNotification.notificationId), [h, i] = (0, aS.j)("NotificationTraySeen.".concat(e), ""), j = (0, c.useCallback)(a => {
                        a && g(a)
                    }, [g]), k = (0, c.useMemo)(() => d.findIndex(a => a.titleNotification.notificationId === (null != f ? f : h)), [f, h, d]), l = (0, c.useCallback)(function() {
                        let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : null != f ? f : void 0;
                        void 0 !== a && (g(a), i(a))
                    }, [f, g, i]);
                    return {
                        reportNewUnseenNotifFrontier: j,
                        lastSeenNotificationId: h,
                        setLastSeenNotificationId: i,
                        setNewUnseenNotifFrontier: l,
                        unseenNotifFrontierIndex: k
                    }
                }({
                    notifications: u,
                    userId: b
                }), am = (0, m.f)(a => a.breakpoints.down("Medium")), an = (0, m.f)(a => a.breakpoints.down(es)), ap = (a => {
                    let [b, d] = (0, c.useState)(0), e = (0, c.useCallback)(() => {
                        let a = document.getElementById(bA);
                        a ? d(Math.max(0, window.innerWidth - a.getBoundingClientRect().right)) : d(0)
                    }, []);
                    return (0, c.useLayoutEffect)(() => {
                        if (a) return e(), window.addEventListener("resize", e), () => window.removeEventListener("resize", e)
                    }, [a, e]), a ? b : 0
                })(!!g && q && !an), aq = (0, c.useCallback)(() => {
                    v(a => a.map(a => {
                        let b = structuredClone(a);
                        return b.titleNotification.read = !0, b.children = b.children.map(a => {
                            let b = structuredClone(a);
                            return b.read = !0, b
                        }), b
                    }))
                }, []), ar = (0, c.useCallback)(async a => {
                    if (!y && (!C || a !== e$.Paginate) && !Z.current[a]) try {
                        var c, d, e, h;
                        Z.current[a] = !0, P.current = !1, z(!0), B(!1);
                        let i = X.current,
                            j = 0 === u.length || a === e$.Refresh || a === e$.ReloadAll || !W.current,
                            k = j ? "" : W.current,
                            l = await (null == n ? void 0 : n.creatorStreamNotificationsGetCreatorStreamNotificationsByUser({
                                userId: b,
                                count: 15,
                                notificationChannel: 8,
                                cursor: k || void 0,
                                fullRefresh: i || void 0
                            }));
                        i && (X.current = !1);
                        let m = (a => {
                                if (!a || !a.length) return [];
                                let b = [];
                                return a.forEach(a => {
                                    let c = {
                                        type: a.notificationType,
                                        groupingType: "None",
                                        titleNotification: a,
                                        children: []
                                    };
                                    b.push(c)
                                }), b
                            })(null == l ? void 0 : l.creatorStreamNotifications),
                            o = [],
                            p = {
                                merged: [],
                                freshNotifications: []
                            };
                        switch (a) {
                            case e$.Paginate:
                                v(a => ((o = [...a, ...m]).length > 150 + G && D(!0), o)), m && 0 !== m.length && (null == l ? void 0 : l.nextCursor) || D(!0), W.current = null != (e = null == l ? void 0 : l.nextCursor) ? e : "";
                                break;
                            case e$.ReloadAll:
                                v(m), ad.current && m.length > 0 && aj(m[0].titleNotification.notificationId), H(0), D(!(null == l ? void 0 : l.nextCursor) || m.length >= 150), W.current = null != (h = null == l ? void 0 : l.nextCursor) ? h : "", requestAnimationFrame(() => {
                                    T.current && (T.current.scrollTop = 0)
                                });
                                break;
                            case e$.Refresh:
                                let q, r;
                                (null == l ? void 0 : l.nextCursor) || D(!0), q = new Set(u.map(a => a.titleNotification.notificationId)), o = (p = {
                                    merged: [...r = m.filter(a => !q.has(a.titleNotification.notificationId)), ...u],
                                    freshNotifications: r
                                }).merged, H(a => a + p.freshNotifications.length), v(o), p.freshNotifications.length > 0 && (F(a => I ? a + p.freshNotifications.length : p.freshNotifications.length), ad.current && J(!0));
                                break;
                            default:
                                throw Error("Invalid loadNotificationsType: ".concat(String(a)))
                        }!g && j && (null == m ? void 0 : m.length) > 0 && m[0].titleNotification.notificationId && x(m[0].titleNotification.notificationId), B(!1), g || (0 !== u.length ? f(cR(null != (c = null == l ? void 0 : l.creatorStreamNotifications) ? c : [])) : L(null != (d = null == l ? void 0 : l.creatorStreamNotifications) ? d : []))
                    } catch (a) {
                        B(!0)
                    } finally {
                        Z.current[a] = !1, z(!1), N(!0), ac.current = ad.current && a === e$.Refresh
                    }
                }, [g, aj, y, G, C, n, u, f, I, b]), as = (0, c.useCallback)(a => {
                    let b = $.current[a];
                    b && clearTimeout(b), $.current[a] = setTimeout(async () => {
                        delete $.current[a], await ar(a)
                    }, 250)
                }, [ar]), at = (0, c.useCallback)(a => {
                    g || x(a), g && as(e$.Refresh)
                }, [g, as, x]), au = (0, c.useMemo)(() => !am && "true" !== o && u.length > 0, [am, o, u.length]);
                (0, c.useEffect)(() => {
                    !g && q && u.length > 0 && ah(null == u ? void 0 : u[0].titleNotification.notificationId)
                }, [g, q, u, ah]), (0, c.useLayoutEffect)(() => {
                    g && ad.current && ac.current && requestAnimationFrame(() => {
                        requestAnimationFrame(() => {
                            if (T.current)
                                if (O.current.scrollTop > 0) {
                                    let a = T.current.scrollHeight - O.current.scrollHeight;
                                    T.current.scrollTop = O.current.scrollTop + a
                                } else aj(u[0].titleNotification.notificationId);
                            ac.current = !1
                        })
                    })
                }, [g, u, aj]), (0, c.useEffect)(() => {
                    !g && !_.current && q && K && (_.current = !0, f(cR(K)))
                }, [g, q, K, f]), (0, c.useEffect)(() => {
                    I || F(0)
                }, [I, F]), (0, c.useEffect)(() => {
                    var a, b, c, d;
                    if (ad.current = q, !ab.current && q && (ae.current = Date.now(), af.current = null, u.length > 0 && aj(u[0].titleNotification.notificationId), Y.current && (null == (a = S.current) || a.focus()), T.current && (T.current.scrollTop = 0, O.current = {
                            scrollTop: 0,
                            scrollHeight: T.current.scrollHeight
                        })), ab.current && !q) {
                        let a;
                        J(!1), ac.current = !1, aj(void 0);
                        let e = ae.current ? Date.now() - ae.current : void 0,
                            g = null != (b = af.current) ? b : cB.ClickOutside;
                        f((d = {
                            hasUnSeenNotifications: !1,
                            unreadNotificationCount: u.filter(a => !a.titleNotification.read).length,
                            notificationsCount: u.length
                        }, a = {}, void 0 !== e && (a.durationMs = e.toString()), g && (a.source = g), {
                            eventType: "CloseNotificationTray",
                            context: "click",
                            parameters: {
                                ...a,
                                ...cD(d),
                                productTeam: cC
                            }
                        })), ae.current = null, af.current = null, Y.current && (null == (c = U.current) || c.focus())
                    }
                    ab.current = q, Y.current = !1
                }, [q, u, aj, f, J, F, ag]), (0, c.useEffect)(() => {
                    t(!!w && al !== w)
                }, [al, w]), (0, c.useEffect)(() => {
                    let a = setInterval(() => {
                        X.current = !0
                    }, 36e5);
                    return () => {
                        clearInterval(a)
                    }
                }, []);
                let av = (0, c.useCallback)(function() {
                        let a = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                        s && v([]), r(b => {
                            var c;
                            return b ? (af.current = cB.BellIcon, "true" !== o && p("true")) : (f({
                                eventType: "OpenNotificationTray",
                                context: "click",
                                parameters: {
                                    ...cD({
                                        hasUnSeenNotifications: s,
                                        unreadNotificationCount: u.filter(a => !a.titleNotification.read).length,
                                        notificationsCount: u.length
                                    }),
                                    productTeam: cC
                                }
                            }), t(!1), a && (Y.current = !0, null == (c = S.current) || c.focus())), !b
                        })
                    }, [s, u, f, o, p]),
                    aw = (0, c.useCallback)(() => {
                        r(!1), "true" !== o && p("true")
                    }, [o, p]);
                (0, c.useEffect)(() => {
                    let a;
                    return !am && g && au && !q && u.length > 0 && (av(), a = setTimeout(() => {
                        p("true")
                    }, 8e3)), () => {
                        a && clearTimeout(a)
                    }
                }, [am, g, au, u.length, q, av, p]), (0, c.useEffect)(() => {
                    let a = a => {
                        U.current && U.current.contains(a.target) ? av() : R.current && !R.current.contains(a.target) && q && aw()
                    };
                    return document.addEventListener("click", a), () => {
                        document.removeEventListener("click", a)
                    }
                }, [q, av, aw]), (0, c.useEffect)(() => (dR.on("newNotification", at), () => {
                    dR.removeListener("newNotification", at)
                }), [at]), (0, c.useEffect)(() => {
                    A || y || 0 !== u.length || C || as(e$.ReloadAll)
                }, [A, y, as, u, C]);
                let ax = q ? aa.f : ao.f;
                (0, c.useEffect)(() => {
                    if (M && !Q.current) {
                        var a, b;
                        let c = null == u || null == (b = u[0]) || null == (a = b.titleNotification) ? void 0 : a.notificationId;
                        Q.current = !0, f(cS({
                            hasUnSeenNotifications: !!(c && al !== c),
                            unreadNotificationCount: u.filter(a => !a.titleNotification.read).length,
                            notificationsCount: u.length
                        }))
                    }
                }, [M, al, u, f]);
                let ay = (0, c.useRef)(!1);
                (0, c.useEffect)(() => {
                    w && s && !q && !ay.current && f(cS({
                        hasUnSeenNotifications: s,
                        unreadNotificationCount: u.filter(a => !a.titleNotification.read).length,
                        notificationsCount: u.length
                    })), ay.current = s
                }, [s, w, q, u, f]);
                let az = (0, c.useMemo)(() => {
                    if (ad.current && 0 === O.current.scrollTop) return 0;
                    let a = u.findIndex(a => a.titleNotification.notificationId === al),
                        b = Math.min(-1 === a ? u.length : a, 99);
                    return V.current = b, b
                }, [al, u]);
                return g ? c.default.createElement(c.default.Fragment, null, c.default.createElement("div", {
                    className: i.bellButtonContainer
                }, c.default.createElement("div", {
                    className: "relative"
                }, c.default.createElement(a4.f, {
                    variant: "OverMedia",
                    ref: U,
                    size: "Medium",
                    icon: "icon-regular-bell",
                    ariaLabel: l("Heading.Notifications"),
                    onKeyDown: a => {
                        ("Enter" === a.key || " " === a.key) && (a.preventDefault(), av(!0))
                    }
                }), c.default.createElement(e0, {
                    count: az
                }))), (0, be.createPortal)(c.default.createElement("div", {
                    tabIndex: -1,
                    role: "dialog",
                    className: i.popperContent,
                    onKeyDown: a => {
                        "Escape" === a.key && (aw(), Y.current = !0)
                    },
                    style: {
                        display: q ? "block" : "none",
                        right: ap
                    }
                }, c.default.createElement(e_, {
                    ref: R,
                    showNewLookTooltip: au,
                    trayContentFirstFocusableElRef: S,
                    unseenNotifFrontierIndex: ak,
                    listScrollRef: O,
                    reportNewUnseenNotifFrontier: ag,
                    setNewUnseenNotifFrontier: aj,
                    failedToLoad: A,
                    listRef: T,
                    expanded: q,
                    loadPage: as,
                    loadingTray: y || P.current,
                    markAllAsRead: aq,
                    newNotificationExists: s,
                    noMoreNotifications: C,
                    notifications: u,
                    setNewNotificationExists: t,
                    setNotifications: v,
                    userId: b,
                    setExpanded: r,
                    onSettingsClick: e,
                    enableNotificationsM2: g,
                    freshNotificationsSnackbar: {
                        count: E,
                        show: I,
                        close: () => J(!1),
                        onScrollToTop: () => {
                            J(!1)
                        }
                    }
                })), document.body)) : c.default.createElement("div", {
                    "data-testid": "notification-bell",
                    className: i.gridContainer
                }, c.default.createElement(h.f, {
                    className: i.container
                }, c.default.createElement(k.f, {
                    "aria-label": l("Heading.Notifications"),
                    color: "secondary",
                    size: d,
                    ref: U,
                    className: j(q ? i.expanded : null)
                }, s && c.default.createElement(ai.f, {
                    variant: "dot",
                    color: "primary"
                }, c.default.createElement(ax, null)), !s && c.default.createElement(ax, null))), q && c.default.createElement(e_, {
                    showNewLookTooltip: au,
                    trayContentFirstFocusableElRef: S,
                    unseenNotifFrontierIndex: ak,
                    listScrollRef: O,
                    reportNewUnseenNotifFrontier: ag,
                    setNewUnseenNotifFrontier: aj,
                    ref: R,
                    failedToLoad: A,
                    listRef: T,
                    loadPage: as,
                    loadingTray: y,
                    markAllAsRead: aq,
                    newNotificationExists: s,
                    noMoreNotifications: C,
                    notifications: u,
                    setNewNotificationExists: t,
                    setNotifications: v,
                    userId: b,
                    expanded: q,
                    setExpanded: r,
                    onSettingsClick: e,
                    enableNotificationsM2: g,
                    freshNotificationsSnackbar: {
                        count: E,
                        show: I,
                        close: () => J(!1),
                        onScrollToTop: () => {
                            F(0), J(!1)
                        }
                    }
                }))
            },
            e2 = a => {
                let {
                    children: b
                } = a, {
                    environment: d,
                    signalRCrossTab: e
                } = bv();
                return (0, bf.p)((0, c.useCallback)((a, b) => {
                    if ("CreatorHubTray" === a) {
                        let a = JSON.parse(b);
                        if (!(null == a ? void 0 : a.Action)) {
                            "production" !== d && console.warn("Empty Notification Tray SignalR Message:", b);
                            return
                        }(!a.Action || "New" === a.Action) && a.NotificationId ? dR.emit("newNotification", a.NotificationId) : "MarkRead" === a.Action && a.NotificationId ? dR.emit("notificationRead", a.NotificationId) : "MarkUnread" === a.Action && a.NotificationId ? dR.emit("notificationUnread", a.NotificationId) : "MarkAllRead" === a.Action ? dR.emit("allNotificationsRead") : "production" !== d && console.warn("Unhandled Notification Tray message:", a)
                    }
                }, [d]), (0, bf.A)(d), {
                    crossTab: {
                        enabled: e.enabled,
                        isLoading: !e.isFetched
                    }
                }), c.default.createElement(c.default.Fragment, null, b)
            },
            e3 = a => {
                let {
                    user: b,
                    ...d
                } = a, {
                    sendEvent: e,
                    enableNotificationsM2: f
                } = bv();
                return null !== b && b.id ? c.default.createElement(dP, null, c.default.createElement(e2, null, c.default.createElement(e1, {
                    userId: b.id,
                    sendEvent: e,
                    enableNotificationsM2: f,
                    ...d
                }))) : null
            },
            e4 = a => {
                let {
                    user: b
                } = a, {
                    translate: d
                } = (0, aR.A)(), {
                    Documentation: {
                        assistant: e
                    }
                } = b2(), {
                    currentProduct: f,
                    analyticsAssistantChatHref: g,
                    analyticsAssistantChatUniverseId: h,
                    sendEvent: i
                } = bv();
                return b && (null != g || bI.includes(f)) ? c.default.createElement(k.f, {
                    color: "secondary",
                    size: "medium",
                    "aria-label": d("Heading.Assistant"),
                    onClick: () => {
                        if (null != g) {
                            let a;
                            i({
                                eventType: "clickNavAssistant",
                                context: "click",
                                ...(a = null == h ? void 0 : h.toString()) ? {
                                    parameters: {
                                        universeId: a
                                    }
                                } : {}
                            }), aP.default.push(g);
                            return
                        }
                        aP.default.push(e)
                    }
                }, c.default.createElement(a6.f, {
                    name: "icon-regular-nebula"
                })) : null
            },
            e5 = a => {
                let {
                    text: b,
                    onSelect: d,
                    href: e,
                    disabled: f
                } = a, g = {
                    title: b,
                    value: b,
                    onSelect: d,
                    disabled: f,
                    className: f ? "pointer-events-none" : void 0
                };
                return c.default.createElement(a3.I, {
                    asChild: !0
                }, e ? c.default.createElement(a1.d, {
                    as: "a",
                    href: e,
                    ...g
                }) : c.default.createElement(a1.d, g))
            },
            e6 = (a, b) => {
                let c = {
                    ...a
                };
                if (b && c.path && c.tabPath) c.href = b;
                else if (b && c.path) c.href = "".concat(b).concat(c.path);
                else if (b && ("Forum" === c.key || "Music" === c.key)) {
                    let a = b.match(/sitetest(\d)/);
                    a && (c.href = c.href.replace(/roblox.com/, "sitetest".concat(a[1], ".robloxlabs.com")).replace(/sitetest\d/, "sitetest".concat(a[1])))
                }
                return c
            };

        function e7(a, b) {
            var c;
            let d = d3;
            return a && (d = null != (c = er.get(a)) ? c : d3), e6(d, b).href
        }
        let e8 = "creatorHubSwitchedAccounts",
            e9 = "RBXASBlob",
            fa = "RBXASBlobSynced";
        var fb = ((cw = {}).CheckLoaded = "checkLoadedRequest", cw.ReadLocalStorage = "readLocalStorageRequest", cw.SetLocalStorage = "setLocalStorageRequest", cw),
            fc = ((cx = {}).Loaded = "loaded", cx.LocalStorageValue = "localStorageValue", cx.SetLocalStorageValueAck = "setLocalStorageValueAck", cx);
        class fd extends Error {
            constructor(a, c) {
                super("Operation: ".concat(a, " timed out after ").concat(c, " ms.")), (0, b._)(this, "operation", void 0), this.name = "TimeoutError", this.operation = a
            }
        }

        function fe(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 2e4;
            return new Promise((d, e) => {
                let f, g = setTimeout(() => {
                    null == f || f(), e(new fd(a, c))
                }, c);
                b({
                    onSuccess: a => {
                        clearTimeout(g), d(a)
                    },
                    onError: a => {
                        clearTimeout(g), e(a)
                    },
                    onTimeout: a => {
                        f = a
                    }
                })
            })
        }
        let ff = (a, b) => "https://www.".concat(bK(a, b)),
            fg = (a, b) => {
                if (document) {
                    let d = document.getElementById("account-switcher-frame");
                    if (null === d) {
                        var c;
                        let d;
                        return {
                            accountSwitcherFrame: ((d = document.createElement("iframe")).id = "account-switcher-frame", d.style.cssText = "position: fixed; top: 0; left: 0; width: 0; height: 0; border: none;", d.src = "".concat(ff(a, b), "/account-switcher/iframe"), d.sandbox = "allow-scripts allow-same-origin allow-popups", (null == (c = document) ? void 0 : c.body) ? document.body.appendChild(d) : null),
                            wasCreated: !0
                        }
                    }
                    return {
                        accountSwitcherFrame: d instanceof HTMLIFrameElement ? d : null,
                        wasCreated: !1
                    }
                }
                return {
                    accountSwitcherFrame: null,
                    wasCreated: !1
                }
            };

        function fh(a, b, c, d) {
            var e;
            null == a || null == (e = a.contentWindow) || e.postMessage(d, ff(b, c))
        }

        function fi(a, b, c, d, e) {
            let f = ff(b, c),
                g = null == a ? void 0 : a.contentWindow,
                h = a => {
                    if (a.origin !== f || a.source !== g) return;
                    let b = a.data;
                    if ((null == b ? void 0 : b.msg) === "dataFromAccountSwitcherFrame") {
                        let a = b.data;
                        (null == a ? void 0 : a.type) === d && e(a, h)
                    }
                };
            return window.addEventListener("message", h), h
        }
        async function fj(a, b) {
            let {
                accountSwitcherFrame: c,
                wasCreated: d
            } = fg(a, b);
            return d ? fe("checkAccountSwitcherFrameReady", d => {
                let {
                    onSuccess: e,
                    onTimeout: f
                } = d, g = fi(c, a, b, fc.Loaded, (a, b) => {
                    window.removeEventListener("message", b), e(c)
                });
                f(() => {
                    window.removeEventListener("message", g)
                }), fh(c, a, b, {
                    msg: fb.CheckLoaded
                })
            }) : c
        }
        async function fk(a, b) {
            let c = await fj(a, b);
            return fe("readRBXASBlob", d => {
                let {
                    onSuccess: e,
                    onTimeout: f
                } = d, g = fi(c, a, b, fc.LocalStorageValue, (a, b) => {
                    if (a.key === e9) {
                        let c = null !== a.value ? a.value.replaceAll('"', "") : "";
                        window.removeEventListener("message", b), e(c)
                    }
                });
                f(() => {
                    window.removeEventListener("message", g)
                }), fh(c, a, b, {
                    msg: fb.ReadLocalStorage,
                    key: e9
                })
            })
        }
        async function fl(a, b, c) {
            let d = await fj(a, b);
            return fe("syncRBXASBlob", e => {
                let {
                    onSuccess: f,
                    onTimeout: g
                } = e, h = !1, i = !1, j = fi(d, a, b, fc.SetLocalStorageValueAck, (a, b) => {
                    a.key === e9 ? h = !0 : a.key === fa && (i = !0), h && i && (window.removeEventListener("message", b), f())
                });
                g(() => {
                    window.removeEventListener("message", j)
                }), fh(d, a, b, {
                    msg: fb.SetLocalStorage,
                    key: e9,
                    value: '"'.concat(c, '"')
                }), fh(d, a, b, {
                    msg: fb.SetLocalStorage,
                    key: fa,
                    value: "true"
                })
            })
        }
        let fm = "accountSwitcher_";

        function fn() {
            let {
                target: a,
                robloxEnvironment: b
            } = bv();
            return (0, c.useMemo)(() => new bl.f(new aY.x({
                basePath: bU("account-switcher", a, b),
                credentials: "include",
                enableMrRouter: !0
            })), [a, b])
        }

        function fo(a) {
            var b;
            let c = fn(),
                {
                    user: d,
                    isFetched: e
                } = (0, aQ.s)(),
                {
                    target: f,
                    environment: g
                } = bv();
            return (0, aT.f)({
                enabled: (null == a ? void 0 : a.enabled) && e && null !== d,
                queryFn: async () => {
                    let a = await fk(f, g),
                        b = await c.accountSwitchGetLoggedInUsersMetadata({
                            post: {
                                encryptedUsersDataBlob: a,
                                removeInvalidActiveUser: !1
                            }
                        });
                    return b.encryptedUsersDataBlob && a !== b.encryptedUsersDataBlob && await fl(f, g, b.encryptedUsersDataBlob), b
                },
                queryKey: ["".concat(fm, "getLoggedInUsersMetadata")],
                retry: null == a ? void 0 : a.retry,
                staleTime: null != (b = null == a ? void 0 : a.staleTime) ? b : 1e4
            })
        }
        let fp = a => {
                var b, d, e, f;
                let {
                    isLoaded: g,
                    isOpen: h,
                    setIsOpen: i,
                    setSnackbarConfig: j
                } = a, {
                    translate: k
                } = (0, aR.A)(), {
                    currentProduct: l,
                    target: m,
                    environment: o,
                    sendEvent: p
                } = bv(), {
                    mutate: q,
                    isPending: r,
                    isSuccess: s,
                    variables: t
                } = function(a, b) {
                    let c = (0, aW.d)(),
                        d = fn(),
                        {
                            translate: e
                        } = (0, aR.A)(),
                        {
                            currentProduct: f,
                            target: g,
                            environment: h,
                            sendEvent: i
                        } = bv(),
                        [, j] = (0, aS._)(e8, null);
                    return (0, aV.f)({
                        mutationFn: async a => {
                            let b = await fk(g, h),
                                c = await d.accountSwitch({
                                    post: {
                                        ...a,
                                        encryptedUsersDataBlob: b
                                    }
                                });
                            if (!c.encryptedUsersDataBlob) throw Error("Switch accounts failed: encryptedUsersDataBlob was null");
                            if (c.errors && c.errors.length > 0) throw Error("Switch accounts failed: ".concat(c.errors.map(a => "Error code ".concat(a.code, ": ").concat(a.message)).join(", ")));
                            return await fl(g, h, c.encryptedUsersDataBlob), {
                                ...c,
                                encryptedUsersDataBlob: c.encryptedUsersDataBlob
                            }
                        },
                        onError: (d, f) => {
                            var g, h;
                            i((a => {
                                let {
                                    switchedFromUserId: b,
                                    switchedToUserId: c,
                                    error: d
                                } = a;
                                return {
                                    eventType: "SwitchAccountsFailed",
                                    context: "error",
                                    parameters: {
                                        switchedFromUserId: b,
                                        switchedToUserId: c,
                                        error: d
                                    }
                                }
                            })({
                                switchedFromUserId: null != (g = f.switchedFromUserId) ? g : "",
                                switchedToUserId: null != (h = f.switchedToUserId) ? h : "",
                                error: d.toString()
                            })), a(!1), b({
                                title: e("Message.AccountSwitchFailed"),
                                isError: !0
                            }), c.resetQueries({
                                queryKey: ["".concat(fm, "getLoggedInUsersMetadata")]
                            })
                        },
                        onSuccess: (a, b) => {
                            var c, d;
                            i((a => {
                                let {
                                    switchedFromUserId: b,
                                    switchedToUserId: c
                                } = a;
                                return {
                                    eventType: "SwitchAccountsSuccess",
                                    context: "click",
                                    parameters: {
                                        switchedFromUserId: b,
                                        switchedToUserId: c
                                    }
                                }
                            })({
                                switchedFromUserId: null != (c = b.switchedFromUserId) ? c : "",
                                switchedToUserId: null != (d = b.switchedToUserId) ? d : ""
                            })), j({
                                switchedFromUserId: Number(b.switchedFromUserId),
                                switchedToUserId: Number(b.switchedToUserId)
                            }), setTimeout(() => {
                                window.open(e7(f, window.location.origin), "_self")
                            }, 100)
                        },
                        mutationKey: ["".concat(fm, "useSwitchAccounts")]
                    })
                }(i, j), {
                    data: u,
                    isSuccess: v,
                    error: w
                } = fo({
                    enabled: g && h
                }), [x, y] = (0, c.useState)(!1), z = r || s, A = "https://www.".concat(bK(m, o), "/login?returnUrl=").concat(encodeURIComponent(e7(l, window.location.origin))), B = null != (b = null == u || null == (e = u.loggedInUsersMetadata) ? void 0 : e.map(a => a.userId).sort((a, b) => Number(null != a ? a : 0) - Number(null != b ? b : 0)).join(",")) ? b : "";
                (0, c.useEffect)(() => {
                    h && w && (p((a => {
                        let {
                            error: b
                        } = a;
                        return {
                            eventType: "AccountSwitcherGetUsersMetadataFailed",
                            context: "error",
                            parameters: {
                                error: b
                            }
                        }
                    })({
                        error: w.toString()
                    })), j({
                        title: k("Message.AccountSwitchFailed"),
                        isError: !0
                    }), i(!1))
                }, [h, w, p, i, j, k]), (0, c.useEffect)(() => {
                    h && v && p((a => {
                        let {
                            userIdsViewedCsv: b
                        } = a;
                        return {
                            eventType: "AccountSwitcherDialogImpression",
                            context: "impression",
                            parameters: {
                                userIdsViewedCsv: b
                            }
                        }
                    })({
                        userIdsViewedCsv: B
                    }))
                }, [v, h, p, B]);
                let C = (0, c.useCallback)(a => {
                        a || y(!1), i(a)
                    }, [i]),
                    D = (0, c.useCallback)(a => {
                        var b, c;
                        p((a => {
                            let {
                                switchedFromUserId: b,
                                switchedToUserId: c,
                                userIdsViewedCsv: d
                            } = a;
                            return {
                                eventType: "ClickSwitchAccountsButton",
                                context: "click",
                                parameters: {
                                    switchedFromUserId: b,
                                    switchedToUserId: c,
                                    userIdsViewedCsv: d
                                }
                            }
                        })({
                            switchedFromUserId: null != (b = null == u || null == (c = u.activeUserId) ? void 0 : c.toString()) ? b : "",
                            switchedToUserId: a.toString(),
                            userIdsViewedCsv: B
                        })), q({
                            switchedFromUserId: null == u ? void 0 : u.activeUserId,
                            switchedToUserId: a.toString()
                        })
                    }, [null == u ? void 0 : u.activeUserId, p, q, B]),
                    E = (0, c.useCallback)(() => {
                        y(!0), p((a => {
                            let {
                                userIdsViewedCsv: b
                            } = a;
                            return {
                                eventType: "ClickAccountSwitcherAddAccount",
                                context: "click",
                                parameters: {
                                    userIdsViewedCsv: b
                                }
                            }
                        })({
                            userIdsViewedCsv: B
                        })), setTimeout(() => {
                            window.open(A, "_self")
                        }, 100)
                    }, [A, p, B]),
                    F = (0, c.useCallback)(a => (null == u ? void 0 : u.activeUserId) === a ? c.default.createElement(a6.f, {
                        name: "icon-filled-circle-check",
                        size: "Medium",
                        className: "content-emphasis outline-none",
                        "data-testid": "active-user-icon"
                    }) : z && (null == t ? void 0 : t.switchedToUserId) === a ? c.default.createElement("div", {
                        className: "flex justify-center items-center min-width-500 min-height-500"
                    }, c.default.createElement(ba.f, {
                        ariaLabel: "Switching Accounts",
                        variant: "Indeterminate",
                        size: "Small",
                        "data-testid": "loading-switch-accounts"
                    })) : void 0, [z, null == u ? void 0 : u.activeUserId, null == t ? void 0 : t.switchedToUserId]),
                    G = (0, c.useMemo)(() => {
                        var a;
                        let b = null != (a = null == u ? void 0 : u.loggedInUsersMetadata) ? a : [],
                            c = null == u ? void 0 : u.activeUserId;
                        return [...b].sort((a, b) => {
                            var d, e;
                            return a.userId === c ? -1 : b.userId === c ? 1 : (null != (d = a.username) ? d : "").localeCompare(null != (e = b.username) ? e : "")
                        })
                    }, [null == u ? void 0 : u.loggedInUsersMetadata, null == u ? void 0 : u.activeUserId]),
                    H = !v || !g,
                    I = (null != (d = null == u || null == (f = u.loggedInUsersMetadata) ? void 0 : f.length) ? d : 0) >= 5,
                    J = z || I || H || x;
                return c.default.createElement(bb.N, {
                    isModal: !0,
                    open: h,
                    size: "Medium",
                    hasCloseAffordance: !0,
                    closeLabel: k("Action.Close"),
                    hasMarginBottom: !1,
                    hasMarginTop: !1,
                    onOpenChange: C
                }, c.default.createElement(bb.d, null, c.default.createElement(bb.F, {
                    className: "flex items-center text-heading-large padding-x-xlarge margin-none padding-top-medium min-height-1800"
                }, k("Heading.SwitchAccounts")), c.default.createElement(bb.K, {
                    className: "!padding-x-none flex flex-col medium:min-width-[480px]"
                }, H ? c.default.createElement("div", {
                    className: "fill flex justify-center items-center min-height-2000"
                }, c.default.createElement(ba.f, {
                    ariaLabel: "Loading Account Switcher",
                    variant: "Indeterminate",
                    size: "Medium"
                })) : c.default.createElement(bc.S, null, G.map(a => {
                    var b, d, e, f;
                    let g = null != (b = null == (f = a.displayName) ? void 0 : f.trim()) ? b : "",
                        h = "" === g ? k("Label.Avatar") : g;
                    return c.default.createElement(bc.I, {
                        isContained: !0,
                        divider: "None",
                        key: a.userId,
                        onSelect: (null == u ? void 0 : u.activeUserId) === a.userId ? void 0 : () => D(Number(a.userId)),
                        leading: c.default.createElement(n.f, {
                            alt: h,
                            className: "min-width-1200 min-height-1200"
                        }, c.default.createElement(bd.x, {
                            targetId: Number(null != (d = a.userId) ? d : 0),
                            type: bd.V.avatarHeadshot,
                            alt: h
                        })),
                        trailing: F(null != (e = a.userId) ? e : ""),
                        title: a.displayName,
                        metadata: "@".concat(a.username),
                        className: (0, a0.q)("padding-x-xlarge", z && "pointer-events-none")
                    })
                }))), I && c.default.createElement(a8.f, null), c.default.createElement(bb.c, {
                    className: "flex flex-col padding-top-xlarge gap-medium"
                }, I && c.default.createElement("div", {
                    className: "text-caption-medium"
                }, k("Message.AccountLimitReached")), c.default.createElement(a5.f, {
                    as: "a",
                    isDisabled: J,
                    variant: "Standard",
                    href: A,
                    onClick: J ? void 0 : E,
                    className: "fill",
                    "data-testid": "add-account-button"
                }, k("Action.AddAccount")))))
            },
            fq = a => {
                let {
                    config: b,
                    setConfig: d
                } = a;
                if (void 0 === b) return null;
                let {
                    title: e,
                    isError: f
                } = b;
                return c.default.createElement(a9.f, {
                    shouldAutoDismiss: !0,
                    icon: f ? "icon-regular-triangle-exclamation" : void 0,
                    onClose: () => d(void 0),
                    title: e
                })
            },
            fr = () => {
                var a;
                if (!window.navigator) return !1;
                let b = null != (a = window.navigator.userAgent) ? a : "";
                return /RobloxApp\/|ROBLOX\s+\w+\s+App/i.test(b)
            },
            fs = a => {
                var b;
                let {
                    desktopDropdownContent: d,
                    isAccountSwitcherFrameLoaded: e,
                    isAccountSwitcherEnabled: f,
                    isAccountSwitcherSupported: g,
                    onLogout: h,
                    setIsDialogOpen: i,
                    setIsLogoutInProgress: j,
                    setIsPopoverOpen: k,
                    setSnackbarConfig: l
                } = a, m, n, {
                    translate: o
                } = (0, aR.A)(), {
                    currentProduct: p,
                    target: q,
                    robloxEnvironment: r,
                    sendEvent: s
                } = bv(), {
                    logout: t,
                    user: u
                } = (0, aQ.s)(), v = (m = bS(q, r), n = b0(p) ? "/" : m, "".concat(n, "settings/preferences")), w = (0, c.useCallback)(() => {
                    s(cL)
                }, [s]), x = (0, c.useCallback)(() => {
                    (null == u ? void 0 : u.id) && (s(cM), navigator.clipboard.writeText(u.id.toString())), l({
                        title: o("Message.UserIdCopied"),
                        isError: !1
                    }), k(!1)
                }, [s, k, l, o, u]), y = (0, c.useCallback)(() => {
                    s(cN), i(!0)
                }, [s, i]), z = (0, c.useCallback)(async () => {
                    s(cO), j(!0);
                    try {
                        localStorage.removeItem(bJ)
                    } catch (a) {}
                    try {
                        await t()
                    } catch (a) {}
                    h && h(), j(!1)
                }, [t, h, s, j]), A = !fr();
                return c.default.createElement(a1.k, {
                    size: "Medium",
                    className: "min-width-[260px]"
                }, c.default.createElement(a1.T, null, c.default.createElement(a1.U, {
                    title: o("Label.SignedInAs", {
                        username: null != (b = null == u ? void 0 : u.name) ? b : ""
                    }),
                    disabled: !0
                }), c.default.createElement(e5, {
                    text: o("Heading.Settings"),
                    onSelect: w,
                    href: v
                })), c.default.createElement(a1.Z, null), d && d.length > 0 && c.default.createElement(c.default.Fragment, null, c.default.createElement(a1.T, null, d), c.default.createElement(a1.Z, null)), c.default.createElement(a1.T, null, c.default.createElement(e5, {
                    key: "CopyUserId",
                    text: o("Action.CopyUserId"),
                    onSelect: x
                }), g && (!e || f) ? c.default.createElement(e5, {
                    key: "SwitchAccounts",
                    text: o("Action.SwitchAccounts"),
                    onSelect: y
                }) : null), A && c.default.createElement(c.default.Fragment, null, c.default.createElement(a1.Z, null), c.default.createElement(a1.T, null, c.default.createElement(e5, {
                    key: "LogOut",
                    text: o("Action.LogOut"),
                    onSelect: z
                }))))
            },
            ft = a => {
                let {
                    isOpen: b,
                    switchedFromUserId: d,
                    switchedToUserId: e
                } = a, {
                    translate: f
                } = (0, aR.A)(), {
                    sendEvent: g
                } = bv(), [h, i] = (0, c.useState)(!1);
                (0, c.useEffect)(() => {
                    b && g((a => {
                        var b;
                        let {
                            switchedFromUserId: c,
                            switchedToUserId: d
                        } = a;
                        return {
                            eventType: "RefreshDialogImpression",
                            context: "impression",
                            parameters: {
                                switchedFromUserId: c.toString(),
                                switchedToUserId: null != (b = null == d ? void 0 : d.toString()) ? b : ""
                            }
                        }
                    })({
                        switchedFromUserId: d,
                        switchedToUserId: e
                    }))
                }, [b, g, d, e]);
                let j = (0, c.useCallback)(() => {
                        g((a => {
                            var b;
                            let {
                                switchedFromUserId: c,
                                switchedToUserId: d
                            } = a;
                            return {
                                eventType: "ClickRefreshButton",
                                context: "click",
                                parameters: {
                                    switchedFromUserId: c.toString(),
                                    switchedToUserId: null != (b = null == d ? void 0 : d.toString()) ? b : ""
                                }
                            }
                        })({
                            switchedFromUserId: d,
                            switchedToUserId: e
                        })), i(!0), setTimeout(() => {
                            window.location.reload()
                        }, 100)
                    }, [g, d, e]),
                    k = (0, c.useCallback)(a => {
                        a.preventDefault()
                    }, []);
                return c.default.createElement(bb.N, {
                    isModal: !0,
                    open: b,
                    size: "Small",
                    hasCloseAffordance: !1
                }, c.default.createElement(bb.d, {
                    onOpenAutoFocus: k
                }, c.default.createElement(bb.F, {
                    className: "text-heading-medium padding-x-large padding-top-large margin-none outline-none"
                }, f("Heading.RefreshNeeded")), c.default.createElement(bb.K, {
                    className: "padding-top-xsmall"
                }, f("Message.ThisPageWillRefresh")), c.default.createElement(bb.c, {
                    className: "flex"
                }, c.default.createElement(a5.f, {
                    variant: "Emphasis",
                    isDisabled: h,
                    onClick: h ? void 0 : j,
                    className: "fill",
                    "data-testid": "refresh-dialog-button"
                }, f("Action.Ok")))))
            },
            fu = "flex justify-center items-center min-width-1900 min-height-1200",
            fv = a => {
                var b;
                let {
                    desktopDropdownContent: d,
                    onLogout: e
                } = a, {
                    ready: f,
                    translate: g
                } = (0, aR.A)(), {
                    currentProduct: h,
                    sendEvent: i
                } = bv(), {
                    login: j,
                    user: k,
                    isFetched: l
                } = (0, aQ.s)(), {
                    data: m,
                    isSuccess: n
                } = (a => {
                    let {
                        target: b,
                        robloxEnvironment: d
                    } = bv(), e = (0, c.useMemo)(() => new aZ.h(new aY.x({
                        basePath: bV("users", b, d),
                        credentials: "include",
                        enableMrRouter: !0
                    })), [d, b]);
                    return (0, aT.f)({
                        enabled: null == a ? void 0 : a.enabled,
                        queryKey: ["AuthenticatedUser"],
                        queryFn: async () => {
                            try {
                                var a, b;
                                let c = await e.v1UsersAuthenticatedGet();
                                return {
                                    id: null != (a = c.id) ? a : 0,
                                    name: null != (b = c.name) ? b : "",
                                    displayName: c.displayName
                                }
                            } catch (a) {
                                if ("object" == typeof a && null !== a && "name" in a && "ResponseError" === a.name && "response" in a && void 0 !== a.response && 401 === a.response.status) return null;
                                throw a
                            }
                        },
                        refetchOnWindowFocus: null == a ? void 0 : a.refetchOnWindowFocus
                    })
                })({
                    enabled: l && null !== k && "Forum" !== h,
                    refetchOnWindowFocus: !0
                }), o = !fr() && !(() => {
                    var a;
                    if (!window.navigator) return !1;
                    let b = null != (a = window.navigator.userAgent) ? a : "",
                        c = /iPhone|iPad|iPod/i.test(b),
                        d = /Macintosh/i.test(b) && window.navigator.maxTouchPoints > 1;
                    return c || d
                })() && !(() => {
                    var a, b;
                    if (!window.navigator) return !1;
                    let c = null != (a = window.navigator.userAgent) ? a : "",
                        d = null != (b = window.navigator.vendor) ? b : "";
                    return /apple/i.test(d) && /Version\/([0-9._]+).*Safari/i.test(c) && !/crios|fxios|edgios|opera|opt\//i.test(c) && !/Mobi|Android|iPhone|iPad|iPod/i.test(c) && !(/Macintosh/i.test(c) && navigator.maxTouchPoints > 1)
                })(), [p, q] = (0, c.useState)(!1), [r, s] = (0, c.useState)(!1), {
                    isLoaded: t,
                    isEnabled: u
                } = function(a) {
                    let {
                        target: b,
                        environment: d
                    } = bv(), [e, f] = (0, c.useState)(!1), [g, h] = (0, c.useState)(!1);
                    return (0, c.useEffect)(() => {
                        if (!a) return;
                        let {
                            accountSwitcherFrame: c,
                            wasCreated: e
                        } = fg(b, d);
                        fi(c, b, d, fc.Loaded, (a, b) => {
                            let {
                                enabled: c
                            } = a;
                            f(!0), h(c), window.removeEventListener("message", b)
                        }), e || fh(c, b, d, {
                            msg: fb.CheckLoaded
                        })
                    }, [a, b, d]), {
                        isLoaded: e,
                        isEnabled: g
                    }
                }(o && r);
                fo({
                    enabled: o && t
                });
                let [v, w] = (0, c.useState)(void 0), [x, y] = (0, c.useState)(0), [z, A] = (0, c.useState)(!1), [B, C] = (0, aS._)(e8, null), D = !l || z;
                (0, c.useEffect)(() => {
                    l && n && (null == k ? void 0 : k.id) !== (null == m ? void 0 : m.id) && y(2)
                }, [null == m ? void 0 : m.id, n, l, null == k ? void 0 : k.id]), (0, c.useEffect)(() => {
                    var a;
                    l && f && null !== B && (null == k ? void 0 : k.id) !== (null == B ? void 0 : B.switchedFromUserId) && ((null == k ? void 0 : k.id) === (null == B ? void 0 : B.switchedToUserId) && w({
                        title: g("Message.YouSwitchedTo", {
                            username: null != (a = k.name) ? a : ""
                        }),
                        isError: !1
                    }), C(null))
                }, [f, l, C, B, g, null == k ? void 0 : k.id, null == k ? void 0 : k.name]);
                let E = (0, c.useCallback)(a => {
                        y(+!!a)
                    }, []),
                    F = (0, c.useCallback)(a => {
                        "Tab" === a.key && q(!1)
                    }, []),
                    G = (0, c.useCallback)(a => {
                        a && (i(cK), s(!0)), q(a)
                    }, [i]);
                return D ? c.default.createElement("div", {
                    className: fu
                }, c.default.createElement(ba.f, {
                    ariaLabel: "Loading Navigation",
                    variant: "Indeterminate",
                    size: "Medium"
                })) : null === k ? c.default.createElement("div", {
                    className: fu
                }, c.default.createElement(a5.f, {
                    size: "Large",
                    variant: "Utility",
                    onClick: () => j()
                }, g("Action.LogIn"))) : c.default.createElement(c.default.Fragment, null, c.default.createElement(fq, {
                    config: v,
                    setConfig: w
                }), c.default.createElement(fp, {
                    isLoaded: t,
                    isOpen: 1 === x,
                    setIsOpen: E,
                    setSnackbarConfig: w
                }), c.default.createElement(ft, {
                    isOpen: 2 === x,
                    switchedFromUserId: k.id,
                    switchedToUserId: null == m ? void 0 : m.id
                }), c.default.createElement("div", {
                    className: fu
                }, c.default.createElement(a3.V, {
                    open: p,
                    onOpenChange: G
                }, c.default.createElement(a3.J, {
                    asChild: !0
                }, c.default.createElement(a5.f, {
                    size: "Large",
                    variant: "Utility"
                }, c.default.createElement(c1, {
                    creator: {
                        creatorId: null != (b = k.id) ? b : 0,
                        creatorName: k.name,
                        creatorType: b3
                    }
                }))), c.default.createElement(a3.T, {
                    side: "bottom",
                    align: "end",
                    ariaLabel: g("Label.NavigationMenu"),
                    onKeyDown: F
                }, c.default.createElement(fs, {
                    desktopDropdownContent: d,
                    isAccountSwitcherFrameLoaded: t,
                    isAccountSwitcherEnabled: u,
                    isAccountSwitcherSupported: o,
                    onLogout: e,
                    setIsDialogOpen: E,
                    setIsLogoutInProgress: A,
                    setIsPopoverOpen: q,
                    setSnackbarConfig: w
                })))))
            },
            fw = a => {
                let {
                    menuItems: b,
                    onLogout: d
                } = a, e = null == b ? void 0 : b.map(a => {
                    let {
                        href: b,
                        onClick: d,
                        label: e
                    } = a;
                    return c.default.createElement(e5, {
                        key: b,
                        text: e,
                        onSelect: d,
                        href: b
                    })
                });
                return c.default.createElement(fv, {
                    desktopDropdownContent: e,
                    onLogout: d
                })
            },
            fx = (0, f.f)()(a => ({
                header: {
                    fontSize: "24px",
                    fontWeight: 600,
                    gridArea: by,
                    display: "flex",
                    flexDirection: "row",
                    alignItems: "center",
                    padding: "12px 32px",
                    justifyContent: "center",
                    width: "100%",
                    [a.breakpoints.down("Medium")]: {
                        padding: "8px 20px"
                    }
                },
                container: {
                    maxWidth: 1928,
                    display: "flex",
                    flexDirection: "row",
                    alignItems: "center",
                    justifyContent: "space-between",
                    flex: 1
                },
                subItem: {
                    height: "100%",
                    display: "flex",
                    gap: 3,
                    flexDirection: "row",
                    alignItems: "center"
                },
                title: {
                    marginLeft: "-8px",
                    display: "flex",
                    flexDirection: "row",
                    alignItems: "center",
                    gap: 8,
                    [a.breakpoints.down("Medium")]: {
                        gap: 4
                    }
                },
                hamburgerTitle: {
                    marginLeft: "0px"
                }
            })),
            fy = [{
                path: "https://www.roblox.com/info/terms",
                title: "Label.Terms"
            }, {
                path: "https://www.roblox.com/info/privacy",
                title: "Label.Privacy"
            }, {
                path: "https://www.roblox.com/info/accessibility",
                title: "Label.Accessibility"
            }, {
                path: "https://www.roblox.com/info/help",
                title: "Label.Support"
            }],
            fz = [...fy, {
                path: "https://en.help.roblox.com/hc/de/articles/4401758349844-Impressum",
                title: "Label.Impressum"
            }],
            fA = {
                path: "https://www.youtube.com/@RobloxCreators",
                title: "YouTube",
                icon: av.f
            },
            fB = [{
                path: "https://x.com/Roblox",
                title: "X",
                icon: ar.f
            }, {
                path: "https://www.facebook.com/Roblox/",
                title: "Facebook",
                icon: as.f
            }, {
                path: "https://www.linkedin.com/company/roblox",
                title: "LinkedIn",
                icon: at.f
            }, {
                path: "https://www.instagram.com/roblox/",
                title: "Instagram",
                icon: au.f
            }, fA],
            fC = (0, f.f)()(a => ({
                root: {
                    backgroundColor: a.palette.surface[0],
                    width: "100%",
                    [a.breakpoints.down("Medium")]: {
                        padding: "24px"
                    }
                },
                container: {
                    width: "100%",
                    maxWidth: "1920px",
                    padding: "24px 0px",
                    alignItems: "center",
                    flexWrap: "nowrap",
                    [a.breakpoints.down("Medium")]: {
                        padding: "0px",
                        flexDirection: "column",
                        gap: "16px"
                    }
                },
                separator: {
                    margin: "0 8px"
                },
                companyInfo: {
                    display: "flex",
                    flexWrap: "nowrap",
                    marginRight: "auto",
                    gap: "12px",
                    [a.breakpoints.down("Large")]: {
                        gap: "0px",
                        flexDirection: "column"
                    },
                    [a.breakpoints.down("Medium")]: {
                        margin: "auto",
                        alignItems: "center"
                    }
                },
                copyright: {
                    [a.breakpoints.down("Medium")]: {
                        textAlign: "center"
                    }
                },
                links: {
                    [a.breakpoints.down("Medium")]: {
                        display: "flex",
                        flexWrap: "wrap",
                        justifyContent: "center"
                    }
                },
                social: {
                    margin: "0 24px",
                    gap: "12px",
                    textAlign: "end",
                    [a.breakpoints.down("Medium")]: {
                        margin: "0px"
                    }
                }
            }));

        function fD() {}

        function fE(a) {
            let {
                className: b,
                behavior: d,
                additionalLinks: e
            } = a, {
                translate: f
            } = (0, aR.A)(), {
                nativeName: i
            } = (0, aR.z)(), {
                environment: j,
                target: l
            } = bv(), m = (0, c.useMemo)(() => {
                var a;
                return null != (a = null == d ? void 0 : d.settingsLink) ? a : "https://".concat(bK(l, j), "/my/account")
            }, [null == d ? void 0 : d.settingsLink, j, l]), {
                classes: {
                    root: o,
                    container: p,
                    separator: q,
                    companyInfo: r,
                    copyright: s,
                    links: t,
                    social: u
                },
                cx: v
            } = fC();
            return c.default.createElement(h.f, {
                classes: {
                    root: v(o, b)
                },
                container: !0,
                justifyContent: "center"
            }, c.default.createElement(h.f, {
                className: p,
                container: !0
            }, c.default.createElement(h.f, {
                className: r
            }, c.default.createElement(g.f, {
                className: s,
                variant: "footer",
                color: "secondary"
            }, f("Description.CopyrightMessage", {
                copyrightYear: "".concat((0, bk.O)())
            })), c.default.createElement(h.f, {
                className: t
            }, ((null == d ? void 0 : d.showGermanyOnlyLink) === !0 ? fz : fy).reduce((a, b, d, e) => {
                let {
                    path: h,
                    title: i
                } = b;
                return a.push(c.default.createElement(E.f, {
                    key: "link-".concat(i),
                    href: h,
                    target: "_blank",
                    color: "inherit"
                }, c.default.createElement(g.f, {
                    key: i,
                    variant: "footer",
                    color: "secondary"
                }, f(i)))), d < e.length - 1 && a.push(c.default.createElement(g.f, {
                    key: "separator-".concat(i),
                    className: q,
                    variant: "footer",
                    color: "secondary"
                }, "·")), a
            }, []), e && c.default.createElement(c.default.Fragment, null, c.default.createElement(g.f, {
                className: q,
                variant: "footer",
                color: "secondary"
            }, "·"), e))), c.default.createElement(h.f, {
                className: u
            }, fB.map(a => {
                let {
                    path: b,
                    title: e,
                    icon: f
                } = a;
                return c.default.createElement(E.f, {
                    key: e,
                    href: "YouTube" === e && (null == d ? void 0 : d.youTubeLink) ? d.youTubeLink : b,
                    target: "_blank",
                    color: "inherit"
                }, c.default.createElement(k.f, {
                    "aria-label": e,
                    color: "default"
                }, c.default.createElement(f, null)))
            })), c.default.createElement(h.f, null, c.default.createElement(E.f, {
                href: m,
                target: "_blank",
                color: "inherit"
            }, c.default.createElement(aw.f, {
                size: "large",
                color: "secondary",
                variant: "outlined",
                label: i,
                avatar: c.default.createElement(n.f, {
                    alt: "language"
                }, c.default.createElement(P.f, null)),
                onClick: fD
            })))))
        }
        let fF = [{
                title: "Label.CreatorHub",
                links: [{
                    path: "https://create.roblox.com",
                    title: "Heading.Home"
                }, {
                    path: "https://create.roblox.com/dashboard/creations",
                    title: "Heading.Dashboard"
                }, {
                    path: "https://create.roblox.com/docs",
                    title: "Heading.Learn"
                }, {
                    path: "https://create.roblox.com/store",
                    title: "Heading.Store"
                }, {
                    path: "https://create.roblox.com/roadmap",
                    title: "Heading.Roadmap"
                }]
            }, {
                title: "Heading.Community",
                links: [{
                    path: "https://devforum.roblox.com",
                    title: "Heading.Forums"
                }, {
                    path: "https://events.roblox.com",
                    title: "Heading.CreatorEvents"
                }, {
                    path: "https://devforum.roblox.com/c/updates/announcements/36",
                    title: "Label.Announcements"
                }, {
                    path: "https://create.roblox.com/talent",
                    title: "Heading.Talent"
                }]
            }, {
                title: "Heading.Roblox",
                links: [{
                    path: "https://www.roblox.com",
                    title: "Label.RobloxWebsite"
                }, {
                    path: "https://corp.roblox.com/newsroom",
                    title: "Label.News"
                }, {
                    path: "https://careers.roblox.com",
                    title: "Label.Careers"
                }, {
                    path: "https://corp.roblox.com",
                    title: "Label.About"
                }]
            }, {
                title: "Label.Support",
                links: [{
                    path: "https://www.roblox.com/info/help",
                    title: "Label.HelpCenter"
                }, {
                    path: "https://www.roblox.com/info/accessibility",
                    title: "Label.Accessibility"
                }, {
                    path: "https://corp.roblox.com/safety-civility-resources",
                    title: "Label.SafetyCivility"
                }, {
                    path: "https://corp.roblox.com/contact",
                    title: "Label.Contact"
                }]
            }, {
                title: "Heading.Explore",
                links: [{
                    path: "https://advertise.roblox.com",
                    title: "Label.Advertise"
                }, {
                    path: "https://brands.roblox.com",
                    title: "Label.Brands"
                }, {
                    path: "https://education.roblox.com",
                    title: "Label.Education"
                }, {
                    path: "https://create.roblox.com/explore/licenses",
                    title: "Heading.Licenses"
                }]
            }],
            fG = (0, f.f)()(a => ({
                root: {
                    backgroundColor: a.palette.surface[0],
                    width: "100%",
                    padding: "0px 24px",
                    [a.breakpoints.down("Medium")]: {
                        padding: "24px 24px 0px"
                    }
                },
                container: {
                    display: "flex",
                    padding: "24px 0px",
                    gap: "24px",
                    [a.breakpoints.down("Medium")]: {
                        width: "375px",
                        flexDirection: "column",
                        gap: "0px"
                    }
                },
                accordion: {
                    background: "inherit"
                }
            }));

        function fH(a) {
            let {
                className: b
            } = a, {
                translate: d
            } = (0, aR.A)(), {
                disableProducts: e
            } = bv(), {
                classes: {
                    root: f,
                    container: i,
                    accordion: j
                },
                cx: k
            } = fG(), l = (0, c.useMemo)(() => (null == e ? void 0 : e.includes("Store")) ? fF.map(a => ({
                ...a,
                links: a.links.filter(a => "Heading.Store" !== a.title)
            })) : fF, [e]), n = (0, m.f)(a => a.breakpoints.down("Medium"));
            return c.default.createElement(h.f, {
                classes: {
                    root: k(f, b)
                },
                container: !0,
                alignItems: "center",
                justifyContent: "center"
            }, c.default.createElement(h.f, {
                className: i
            }, n ? l.map(a => {
                let {
                    title: b,
                    links: e
                } = a;
                return c.default.createElement(ax.f, {
                    key: b,
                    className: j,
                    square: !0
                }, c.default.createElement(ay.f, null, c.default.createElement(g.f, {
                    variant: "subtitle2"
                }, d(b))), c.default.createElement(az.f, null, c.default.createElement(C.f, null, e.map(a => {
                    let {
                        path: b,
                        title: e
                    } = a;
                    return c.default.createElement(aA.f, {
                        key: e,
                        dense: !0
                    }, c.default.createElement(E.f, {
                        href: b,
                        color: "inherit"
                    }, c.default.createElement(g.f, {
                        variant: "footer"
                    }, d(e))))
                }))))
            }) : l.map(a => {
                let {
                    title: b,
                    links: e
                } = a;
                return c.default.createElement(C.f, {
                    key: b
                }, c.default.createElement(aA.f, {
                    dense: !0
                }, c.default.createElement(g.f, {
                    variant: "captionHeader"
                }, d(b))), e.map(a => {
                    let {
                        path: b,
                        title: e
                    } = a;
                    return c.default.createElement(aA.f, {
                        key: e,
                        dense: !0
                    }, c.default.createElement(E.f, {
                        href: b,
                        color: "inherit"
                    }, c.default.createElement(g.f, {
                        variant: "footer"
                    }, d(e))))
                }))
            })))
        }
        class fI extends aY._ {
            async loadBehavior(a) {
                return (await this.request({
                    path: "/v1/bundles/".concat(a),
                    schemaPath: "/v1/bundles/{behavior}",
                    method: "GET",
                    headers: {}
                })).json()
            }
            constructor(a) {
                super(new aY.x({
                    basePath: a,
                    credentials: "include",
                    enableMrRouter: !0
                }))
            }
        }
        let fJ = {
                showGermanyOnlyLink: !1
            },
            fK = aR.v.German,
            fL = (0, f.f)()(a => ({
                root: {
                    display: "flex",
                    flexDirection: "column",
                    flex: 1,
                    minWidth: 0,
                    gridArea: bz,
                    padding: "0px 32px",
                    alignItems: "center",
                    overscrollBehavior: "auto contain",
                    [a.breakpoints.down("Medium")]: {
                        padding: "0px 20px"
                    }
                },
                banner: {
                    width: "calc(100% + 64px)",
                    [a.breakpoints.down("Medium")]: {
                        width: "calc(100% + 40px)"
                    }
                },
                content: {
                    alignSelf: "center",
                    display: "flex",
                    flex: 1,
                    flexDirection: "column",
                    justifyContent: "space-between",
                    maxWidth: 1920,
                    paddingTop: "16px",
                    position: "relative",
                    width: "100%",
                    [a.breakpoints.down("Medium")]: {
                        paddingTop: "8px"
                    }
                },
                sticky: {
                    maxWidth: 1920,
                    position: "sticky",
                    paddingBottom: "16px",
                    top: 0,
                    width: "100%",
                    zIndex: a.zIndex.mobileStepper
                }
            })),
            fM = c.default.forwardRef((a, b) => {
                let {
                    children: d,
                    stickyContent: e,
                    usePublicFooter: f,
                    banner: g,
                    id: i,
                    additionalLinks: j
                } = a, k = function() {
                    let {
                        currentProduct: a
                    } = bv(), {
                        Dashboard: b,
                        Roblox: d
                    } = b2(), {
                        data: e,
                        isError: f
                    } = (() => {
                        let {
                            target: a,
                            robloxEnvironment: b
                        } = bv(), d = (0, c.useMemo)(() => new fI(bU("guac-v2", a, b)), [b, a]);
                        return (0, aT.f)({
                            queryKey: ["guac", "loadBehavior"],
                            queryFn: () => d.loadBehavior("creator-hub-footer-link")
                        })
                    })(), {
                        data: g,
                        isError: h
                    } = (() => {
                        let {
                            target: a,
                            robloxEnvironment: b
                        } = bv(), d = (0, c.useMemo)(() => new bm.J(new aY.x({
                            basePath: bV("locale", a, b),
                            credentials: "include",
                            enableMrRouter: !0
                        })), [b, a]);
                        return (0, aT.f)({
                            queryKey: ["locale", "supportedLocalesForCreators"],
                            queryFn: () => d.v1LocalesUserLocalizationLocusSupportedLocalesGet()
                        })
                    })();
                    return (0, c.useMemo)(() => {
                        let c = ["Documentation", "Assistant"].includes(a) ? b.creatorSettings : d.accountSettings,
                            i = fA.path;
                        if (f && h) return {
                            showGermanyOnlyLink: !0,
                            youTubeLink: i,
                            settingsLink: c
                        };
                        if (e) return {
                            settingsLink: c,
                            youTubeLink: i,
                            ...e
                        };
                        if (g) {
                            var j;
                            let a = null == (j = g.generalExperience) ? void 0 : j.locale;
                            return {
                                settingsLink: c,
                                youTubeLink: i,
                                showGermanyOnlyLink: void 0 !== a && (0, aR.a)(a) === fK
                            }
                        }
                        return {
                            ...fJ,
                            youTubeLink: i,
                            settingsLink: c
                        }
                    }, [b.creatorSettings, d.accountSettings, a, e, f, h, g])
                }(), {
                    cx: l,
                    classes: {
                        root: m,
                        content: n,
                        sticky: o,
                        banner: p
                    }
                } = fL(), {
                    classes: {
                        scroll: q
                    }
                } = bw();
                return c.default.createElement(h.f, {
                    ref: b,
                    id: i,
                    classes: {
                        root: l(m, q)
                    }
                }, e && c.default.createElement(h.f, {
                    classes: {
                        root: o
                    }
                }, e), g && c.default.createElement(h.f, {
                    classes: {
                        root: p
                    }
                }, g), c.default.createElement(h.f, {
                    id: bA,
                    classes: {
                        root: n
                    }
                }, d), f && c.default.createElement(fH, null), c.default.createElement(fE, {
                    behavior: k,
                    additionalLinks: j
                }))
            });
        fM.displayName = "PageContent";
        let fN = (0, f.f)()(() => ({
                container: {
                    display: "grid",
                    height: "100vh",
                    width: "100vw",
                    overflow: "hidden",
                    gridTemplateAreas: '\n      "'.concat(bx, " ").concat(by, '"\n      "').concat(bx, " ").concat(bz, '"\n    '),
                    gridTemplateRows: "auto 1fr",
                    gridTemplateColumns: "auto 1fr"
                }
            })),
            fO = a => {
                let {
                    children: b
                } = a, {
                    classes: {
                        container: e
                    }
                } = fN(), f = (0, d.usePathname)(), {
                    drawerVariant: g,
                    setPrimaryRailOpen: i,
                    setAllToolsOpen: j
                } = cX();
                return (0, c.useEffect)(() => {
                    "temporary" === g && i(!1), j(!1)
                }, [i, f, g, j]), c.default.createElement(h.f, {
                    classes: {
                        root: e
                    }
                }, b)
            },
            fP = a => {
                let {
                    children: b
                } = a, {
                    useStaticTranslations: d,
                    target: f,
                    environment: g,
                    currentProduct: h,
                    creatorHubSearchIxpParams: i
                } = bv(), j = bK(f, g);
                return c.default.createElement(e.j, {
                    robloxSiteDomain: j,
                    currentProduct: h,
                    creatorHubSearchIxpParams: i
                }, c.default.createElement(e.c, null, c.default.createElement(fO, null, c.default.createElement(d ? e.l : e.d, null), b)))
            },
            fQ = a => {
                let {
                    children: b
                } = a;
                return c.default.createElement(c_, null, c.default.createElement(ce, null, c.default.createElement(fP, null, b)))
            };

        function fR(a) {
            var b;
            return a ? "Forum" === a ? "Heading.DeveloperForum" : null != (b = eq.get(a)) ? b : d3.title : d3.title
        }
        fQ.Header = a => {
            let {
                children: b,
                menuItems: d,
                onLogout: f
            } = a, {
                cx: i,
                classes: {
                    header: j,
                    subItem: l,
                    title: m,
                    hamburgerTitle: n,
                    container: o
                }
            } = fx(), {
                primaryRailOpen: p,
                drawerVariant: q,
                setPrimaryRailOpen: r
            } = cX(), {
                user: s
            } = (0, aQ.s)(), {
                enableNotificationsM2: t
            } = bv();
            return c.default.createElement(h.f, {
                classes: {
                    root: j
                }
            }, c.default.createElement(h.f, {
                classes: {
                    root: o
                }
            }, c.default.createElement(h.f, {
                classes: {
                    root: i(m, {
                        [n]: "persistent" === q && !1
                    })
                }
            }, c.default.createElement(k.f, {
                color: "secondary",
                "aria-label": "menu",
                onClick: () => r(!p)
            }, p ? c.default.createElement(ap.f, null) : c.default.createElement(aq.f, null)), c.default.createElement(g.f, {
                variant: "h3"
            }, b)), c.default.createElement(h.f, {
                classes: {
                    root: l
                }
            }, c.default.createElement(e4, {
                user: s
            }), c.default.createElement(e.S, {
                enableNotificationsM2: t
            }), c.default.createElement(e3, {
                user: s,
                size: "medium"
            }), c.default.createElement(fw, {
                onLogout: f,
                menuItems: d
            }))))
        }, fQ.PageContent = fM, fQ.Rail = a => {
            let {
                children: b,
                ...d
            } = a, e = (() => {
                let a = (0, c.useContext)(c$);
                if (null === a) throw Error("useEventProvider must be used within EventProvider");
                return a
            })(), {
                pathname: f
            } = (0, aP.useRouter)();
            return c.default.createElement(dN, {
                pathname: f,
                sendEvent: e,
                ...d
            }, b)
        };
        let fS = a => {
                let {
                    navigationDropdownTabs: b,
                    ...d
                } = a;
                return (function(a) {
                    var b, d, e, f;
                    let {
                        target: g,
                        environment: h,
                        disableProducts: i,
                        creatorEventsVariant: j,
                        position: k
                    } = a, l = (0, c.useMemo)(() => {
                        var a;
                        return a = "luobu" === g ? "production" === h ? ep : "staging" === h ? en : eo : "production" === h ? ek : "staging" === h ? el : em, i ? a.filter(a => !i.includes(a.key)) : a
                    }, [i, h, g]), m = null == (b = window) ? void 0 : b.location.origin;
                    ((null == (d = window) ? void 0 : d.location.host.startsWith("devforum")) || (null == (e = window) ? void 0 : e.location.host.startsWith("music"))) && (m = null == m ? void 0 : m.replace(/(devforum|music)/, "create"));
                    let n = (f = m, l.map(a => e6(a, f)));
                    if ("luobu" === g) return l;
                    let o = n.findIndex(a => "Forum" === a.key);
                    return "dropdown" === j ? "topNav" === k ? n = n.map(a => "Forum" === a.key ? ej : a) : n.splice(o + 1, 0, ei) : "tab" === j && n.splice(o + 1, 0, ei), n
                })(d).map(a => ({
                    ...a,
                    type: (null == b ? void 0 : b.includes(a.key)) ? d2.Dropdown : "Basic"
                }))
            },
            fT = /^\/docs\/([a-z]{2}-[a-z]{2,3})/,
            fU = (0, f.f)()(a => ({
                button: {
                    paddingTop: "18px",
                    paddingBottom: "18px",
                    paddingLeft: "10px",
                    paddingRight: "4px",
                    "&:focus-visible": {
                        outline: "".concat(a.palette.content.standard, " auto"),
                        outlineOffset: "-8px"
                    }
                },
                title: {
                    textTransform: "none"
                },
                selected: {
                    color: a.palette.content.standard
                },
                unselected: {
                    color: a.palette.content.muted
                }
            })),
            fV = a => {
                let {
                    tab: b,
                    focused: d
                } = a, {
                    sendEvent: e
                } = bv(), {
                    translate: f
                } = (0, aR.A)(), h = f(b.title), [i, j] = (0, c.useState)(!1), [k, l] = (0, c.useState)(!1), [m, n] = (0, c.useState)(!1), [o, q] = (0, c.useState)(!1), r = "top-navigation-dropdown-tab-button-".concat(b.key), s = "top-navigation-dropdown-tab-menu-".concat(b.key), {
                    classes: {
                        selected: t,
                        unselected: u,
                        button: v,
                        title: w
                    },
                    cx: x
                } = fU(), y = (0, c.useRef)(null), z = (0, c.useCallback)(() => {
                    j(!1), e(cF(b.key)), setTimeout(() => {
                        let a, c = (null == (a = window.location.pathname.match(fT)) ? void 0 : a[1]) || "",
                            d = b.tabPath ? "".concat(b.href).concat(b.tabPath) : b.href,
                            e = c ? "".concat(d, "/").concat(c) : d;
                        window.open(e, "_self")
                    }, 100)
                }, [e, b.href, b.key, b.tabPath]), A = (0, c.useCallback)(() => {
                    e({
                        eventType: "ClickNavDropdownTab",
                        context: "click",
                        eventValue: b.key
                    }), j(!0)
                }, [e, b.key]), B = (0, c.useCallback)(() => {
                    j(!1)
                }, []), C = (0, c.useCallback)(() => {
                    q(!1), l(!0), A()
                }, [A]), D = (0, c.useCallback)(() => {
                    l(!1), m || B()
                }, [m, B]), E = (0, c.useCallback)(() => {
                    q(!1), n(!0), A()
                }, [A]), F = (0, c.useCallback)(() => {
                    n(!1), k || B()
                }, [k, B]), G = (0, c.useCallback)(() => {
                    o ? A() : z()
                }, [o, z, A]), H = a => "Escape" === a.key || "Tab" === a.key, I = (0, c.useCallback)(a => {
                    q(!0), H(a) && B()
                }, [B]), J = (0, c.useCallback)(a => {
                    q(!0), H(a) && B()
                }, [B]);
                return c.default.createElement(c.default.Fragment, null, h && c.default.createElement(p.f, {
                    onClick: G,
                    onMouseEnter: C,
                    onMouseLeave: D,
                    onKeyDown: I,
                    ref: y,
                    className: v,
                    disableFocusRipple: !0,
                    id: r,
                    "aria-expanded": i,
                    "aria-haspopup": "true",
                    "aria-controls": i ? s : void 0
                }, c.default.createElement(g.f, {
                    className: x(w, d ? t : u),
                    variant: "largeLabel1"
                }, h), c.default.createElement(aB.f, {
                    className: d ? t : u
                })), b.dropdownContentComponent && c.default.createElement(dU, {
                    anchorRef: y.current,
                    buttonId: r,
                    isLastMovementKeyboard: o,
                    isMenuOpen: i,
                    menuId: s,
                    tab: b,
                    setIsMenuOpen: j,
                    onMouseEnterMenu: E,
                    onMouseLeaveMenu: F,
                    onKeyDownMenu: J
                }, c.default.createElement(b.dropdownContentComponent)))
            },
            fW = a => a.split("-").reduce((a, b) => {
                var c;
                return a + (null != (c = b[0]) ? c : "").toUpperCase() + b.slice(1)
            }, ""),
            fX = (0, f.f)()({
                flex: {
                    display: "flex"
                },
                justifyContentCenter: {
                    justifyContent: "center"
                },
                justifyContentFlexStart: {
                    justifyContent: "flex-start"
                },
                justifyContentFlexEnd: {
                    justifyContent: "flex-end"
                },
                justifyContentSpaceBetween: {
                    justifyContent: "space-between"
                },
                justifyContentSpaceAround: {
                    justifyContent: "space-around"
                },
                justifyContentSpaceEvenly: {
                    justifyContent: "space-evenly"
                },
                alignItemsCenter: {
                    alignItems: "center"
                },
                alignItemsFlexStart: {
                    alignItems: "flex-start"
                },
                alignItemsFlexEnd: {
                    alignItems: "flex-end"
                },
                flexDirectionRow: {
                    flexDirection: "row"
                },
                flexDirectionColumn: {
                    flexDirection: "column"
                },
                flexWrapWrap: {
                    flexWrap: "wrap"
                },
                flexWrapWrapReverse: {
                    flexWrap: "wrap-reverse"
                },
                flexWrapNoWrap: {
                    flexWrap: "nowrap"
                }
            }),
            fY = (0, c.forwardRef)((a, b) => {
                let {
                    classes: d,
                    flexDirection: e,
                    flexWrap: f,
                    justifyContent: g,
                    alignItems: h,
                    children: i
                } = a, {
                    classes: {
                        flex: j,
                        ...k
                    },
                    cx: l
                } = fX();
                return c.default.createElement("div", {
                    ref: b,
                    className: l(j, null == d ? void 0 : d.root, k["flexDirection".concat(fW(null != e ? e : ""))], k["flexWrap".concat(fW(null != f ? f : ""))], k["alignItems".concat(fW(null != h ? h : ""))], k["justifyContent".concat(fW(null != g ? g : ""))])
                }, i)
            });
        fY.displayName = "Flex";
        let fZ = (0, f.f)()(a => ({
                drawerPaper: {
                    width: "100%",
                    [a.breakpoints.up("Medium")]: {
                        width: 340
                    }
                },
                drawerPaperBelowAppBar: {
                    width: 340,
                    backgroundColor: a.palette.navigation.default,
                    [a.breakpoints.down("Medium")]: {
                        maxWidth: "90%"
                    },
                    scrollbarColor: "grey transparent",
                    scrollbarWidth: "thin",
                    "&::-webkit-scrollbar": {
                        width: 6
                    },
                    "&::-webkit-scrollbar-thumb": {
                        background: "grey",
                        borderRadius: "10rem"
                    },
                    "&::-webkit-scrollbar-track": {
                        background: "transparent"
                    }
                },
                backdrop: {
                    backgroundColor: a.palette.backdropOverlay
                }
            })),
            f$ = a => {
                let {
                    open: b,
                    className: d,
                    onClose: e,
                    children: f
                } = a, {
                    classes: {
                        drawerPaper: g,
                        drawerPaperBelowAppBar: h,
                        backdrop: i
                    }
                } = fZ(), {
                    drawerVariant: j
                } = bv(), k = "belowAppBar" === j;
                return c.default.createElement(z.f, {
                    className: d,
                    anchor: "left",
                    variant: k ? "temporary" : "persistent",
                    open: b,
                    onClose: e,
                    classes: {
                        paper: k ? h : g
                    },
                    ModalProps: {
                        slotProps: {
                            backdrop: {
                                classes: {
                                    root: i
                                }
                            }
                        }
                    }
                }, f)
            },
            f_ = (0, f.f)()(a => ({
                root: {
                    width: "100%",
                    height: 60,
                    backgroundColor: a.palette.navigation.default,
                    padding: a.spacing(0, 1.5)
                },
                drawerPaper: {
                    width: "100%",
                    [a.breakpoints.up("Medium")]: {
                        width: 340
                    }
                }
            })),
            f0 = a => {
                let {
                    className: b,
                    children: d
                } = a, {
                    classes: {
                        root: e
                    },
                    cx: f
                } = f_();
                return c.default.createElement(h.f, {
                    className: f(e, b),
                    container: !0,
                    alignItems: "center",
                    wrap: "nowrap"
                }, d)
            },
            f1 = (0, f.f)()(a => ({
                heading: {
                    padding: a.spacing(0, 0, 0, .5)
                }
            })),
            f2 = a => {
                let {
                    header: b,
                    onClickClose: d
                } = a, {
                    classes: {
                        heading: e
                    }
                } = f1();
                return c.default.createElement(f0, null, c.default.createElement(h.f, {
                    container: !0,
                    alignItems: "center",
                    wrap: "nowrap",
                    justifyContent: "space-between"
                }, c.default.createElement(h.f, {
                    container: !0,
                    alignItems: "center"
                }, c.default.createElement(a6.f, {
                    name: "icon-regular-tilt",
                    size: "Medium",
                    className: "margin-x-[var(--size-300)]"
                }), c.default.createElement(g.f, {
                    className: e,
                    variant: "h5"
                }, b)), c.default.createElement(h.f, {
                    item: !0
                }, c.default.createElement(k.f, {
                    color: "secondary",
                    "aria-label": "close",
                    onClick: d,
                    size: "large"
                }, c.default.createElement(l.f, null)))))
            },
            f3 = (0, f.f)()(a => ({
                drawerContent: {
                    padding: a.spacing(0, 3)
                },
                backButtonContainer: {
                    padding: a.spacing(1, 3)
                },
                dividerContainer: {
                    padding: a.spacing(0, 3)
                }
            })),
            f4 = a => {
                let {
                    open: b,
                    onClickClose: d,
                    onClickBack: e,
                    children: f,
                    backButtonKey: h,
                    productKey: j = "CreatorHub"
                } = a, {
                    classes: {
                        drawerContent: k,
                        backButtonContainer: l,
                        dividerContainer: m
                    }
                } = f3(), {
                    translate: n
                } = (0, aR.A)(), o = fR(j);
                return c.default.createElement(f$, {
                    open: b,
                    onClose: d
                }, c.default.createElement(f2, {
                    header: c.default.createElement(dS, {
                        content: o
                    }),
                    onClickClose: d
                }), c.default.createElement(fY, {
                    flexDirection: "row",
                    alignItems: "center",
                    classes: {
                        root: l
                    }
                }, c.default.createElement(p.f, {
                    startIcon: c.default.createElement(aC.f, null),
                    onClick: e,
                    color: "secondary",
                    "aria-label": n("Action.Back")
                }, c.default.createElement(g.f, {
                    variant: "captionHeader",
                    color: "primary"
                }, n(h)))), c.default.createElement("div", {
                    className: m
                }, c.default.createElement(i.f, null)), c.default.createElement("div", {
                    className: k
                }, f))
            },
            f5 = (0, f.f)()(a => ({
                drawerContent: {
                    padding: a.spacing(2, 3)
                }
            })),
            f6 = a => {
                let {
                    open: b,
                    onClickClose: d,
                    children: e,
                    productKey: f = "CreatorHub"
                } = a, {
                    classes: {
                        drawerContent: g
                    }
                } = f5(), h = fR(f);
                return c.default.createElement(f$, {
                    open: b,
                    onClose: d
                }, c.default.createElement(f2, {
                    header: c.default.createElement(dS, {
                        content: h
                    }),
                    onClickClose: d
                }), c.default.createElement("div", {
                    className: g
                }, e))
            },
            f7 = (0, f.f)()(a => ({
                listItem: {
                    padding: a.spacing(1.5, 1)
                },
                listItemNew: {
                    borderRadius: 8,
                    paddingTop: 12,
                    paddingBottom: 12,
                    ["& .".concat(aE.f.root, ", & .").concat(aF.f.root)]: {
                        color: a.palette.text.secondary
                    },
                    "&:hover": {
                        backgroundColor: a.palette.action.hover,
                        ["& .".concat(aE.f.root, ", & .").concat(aF.f.root)]: {
                            color: a.palette.text.primary
                        }
                    },
                    ["&.".concat(aD.f.selected, ", &.").concat(aD.f.selected, ":hover")]: {
                        backgroundColor: a.palette.action.selected,
                        ["& .".concat(aE.f.root)]: {
                            fontWeight: a.typography.fontWeightMedium
                        },
                        ["& .".concat(aE.f.root, ", & .").concat(aF.f.root)]: {
                            color: a.palette.text.primary
                        }
                    }
                },
                listItemIcon: {
                    minWidth: 40
                }
            })),
            f8 = a => {
                let {
                    open: b,
                    onClickClose: d
                } = a, {
                    environment: e,
                    target: f,
                    currentProduct: h,
                    disableProducts: i,
                    creatorEventsVariant: j,
                    drawerVariant: k,
                    navigationDropdownTabs: l,
                    sendEvent: m
                } = bv(), n = fS({
                    target: f,
                    environment: e,
                    position: "drawer",
                    disableProducts: i,
                    creatorEventsVariant: j,
                    navigationDropdownTabs: l
                }), {
                    classes: {
                        listItem: o,
                        listItemNew: p,
                        listItemIcon: q
                    }
                } = f7(), [r, s] = (0, c.useState)(new Map), t = (0, c.useCallback)(a => {
                    m({
                        eventType: "clickNavList",
                        context: "click",
                        eventValue: a.key
                    }), a.type === d2.Dropdown && a.dropdownContentComponent ? s(b => new Map(b).set(a.key, !0)) : (s(new Map), setTimeout(() => {
                        let b = a.tabPath ? "".concat(a.href).concat(a.tabPath) : a.href;
                        window.open(b, "_self")
                    }, 100))
                }, [m, s]), u = (0, c.useCallback)(a => {
                    s(b => new Map(b).set(a, !1))
                }, []), v = (0, c.useCallback)(() => {
                    s(new Map), d()
                }, [d]), w = "belowAppBar" === k;
                return c.default.createElement(f6, {
                    open: b,
                    onClickClose: v,
                    productKey: "CreatorHub"
                }, c.default.createElement(C.f, null, n.map(a => {
                    let {
                        icon: d
                    } = a, {
                        activeIcon: e
                    } = a;
                    e = e || d;
                    let f = a.tabPath ? "".concat(a.href).concat(a.tabPath) : a.href;
                    return c.default.createElement(c.default.Fragment, {
                        key: a.key
                    }, c.default.createElement(D.f, {
                        onClick: b => {
                            b.preventDefault(), t(a)
                        },
                        className: w ? p : o,
                        selected: h === a.key
                    }, w && null != d && c.default.createElement(aG.f, {
                        className: q
                    }, h === a.key ? e : d), c.default.createElement(E.f, {
                        href: f,
                        color: "inherit",
                        target: "_blank",
                        underline: "none",
                        tabIndex: -1
                    }, c.default.createElement(g.f, {
                        color: "primary",
                        variant: "largeLabel1"
                    }, c.default.createElement(dS, {
                        content: a.title
                    })))), a.type === d2.Dropdown && a.dropdownContentComponent && c.default.createElement(f4, {
                        open: b && (r.get(a.key) || !1),
                        onClickBack: () => u(a.key),
                        onClickClose: v,
                        productKey: "CreatorHub",
                        backButtonKey: a.title
                    }, c.default.createElement(a.dropdownContentComponent, {
                        tab: a
                    })))
                })))
            },
            f9 = (0, f.f)()(a => ({
                drawerContent: {
                    padding: a.spacing(2, 3),
                    flexGrow: 1
                }
            })),
            ga = a => {
                let {
                    open: b,
                    onClickClose: d,
                    onClickBack: e,
                    children: f
                } = a, {
                    classes: {
                        drawerContent: g
                    }
                } = f9();
                return c.default.createElement(f$, {
                    open: b,
                    onClose: d
                }, c.default.createElement(f0, null, c.default.createElement(h.f, {
                    container: !0,
                    alignItems: "center",
                    wrap: "nowrap",
                    justifyContent: "space-between"
                }, c.default.createElement(h.f, {
                    container: !0,
                    alignItems: "center"
                }, c.default.createElement(p.f, {
                    startIcon: c.default.createElement(aH.f, null),
                    onClick: e
                }, c.default.createElement(dS, {
                    content: "Heading.Creator"
                }))), c.default.createElement(h.f, {
                    item: !0
                }, c.default.createElement(k.f, {
                    color: "secondary",
                    "aria-label": "close",
                    onClick: d,
                    size: "large"
                }, c.default.createElement(l.f, null))))), c.default.createElement("div", {
                    className: g
                }, f))
            },
            gb = (0, f.f)()(a => ({
                root: {
                    width: "100%",
                    height: 60,
                    backgroundColor: a.palette.navigation.global,
                    padding: "0 48px 0 36px",
                    [a.breakpoints.down("XLarge")]: {
                        padding: "0 32px 0 20px"
                    },
                    [a.breakpoints.down("Medium")]: {
                        padding: "0 24px 0 12px"
                    }
                },
                headerButton: {
                    color: a.palette.content.standard,
                    display: "inline-flex",
                    justifyContent: "center",
                    alignItems: "center",
                    gap: 10,
                    "&:hover": {
                        textDecoration: "none"
                    }
                },
                tabClass: {
                    textTransform: "none",
                    padding: "0 12px",
                    [a.breakpoints.up("XXLarge")]: {
                        padding: "0 20px"
                    },
                    opacity: 1,
                    minWidth: 0,
                    "&:focus-visible": {
                        outline: "".concat(a.palette.content.standard, " auto"),
                        outlineOffset: "-8px"
                    }
                },
                header: {
                    borderBottom: "1px solid ".concat(a.palette.surface.outline),
                    width: "100%",
                    position: "sticky",
                    top: "0px",
                    zIndex: a.zIndex.drawer + 1
                },
                heading: {
                    whiteSpace: "nowrap",
                    fontSize: 22,
                    textTransform: "uppercase",
                    padding: "0 20px 0 0",
                    [a.breakpoints.down("XLarge")]: {
                        padding: "0 16px 0 6px"
                    }
                }
            })),
            gc = (0, f.f)()(a => ({
                tabs: {
                    padding: "6px 0"
                },
                tab: {
                    minWidth: 0,
                    [a.breakpoints.down("Medium")]: {
                        paddingLeft: 10,
                        paddingRight: 10
                    }
                },
                labelIcon: {
                    display: "inline-block",
                    verticalAlign: "middle",
                    marginTop: -8,
                    marginRight: 8,
                    [a.breakpoints.down("Large")]: {
                        marginTop: -6,
                        marginRight: 0
                    }
                },
                labelText: {
                    [a.breakpoints.down("Large")]: {
                        display: "none"
                    }
                }
            }));
        var gd = ((cy = gd || {}).disableProducts = "disableProducts", cy.enableLuobu = "enableLuobu", cy.creatorEventsVariant = "creatorEventsVariant", cy.enableAssistant = "enableAssistant", cy.enableNotificationsM2 = "enableNotificationsM2", cy.updateIA2026Q4 = "UpdatedIA", cy),
            ge = ((cz = ge || {}).enableTalentHubV2M2 = "enableTalentHubV2M2", cz);
        let gf = bn.z.object({
                enableNavigationReorder: bo.z.boolean().default(!1),
                enableNotificationsM2: bo.z.boolean().nullable().default(!1),
                enableAssistant: bo.z.boolean().default(!1),
                disableProducts: bp.z.array(bq.z.string()).nullable().default(null),
                enableLuobu: bo.z.boolean().nullable().default(null),
                creatorEventsVariant: bq.z.string().nullable().default(null),
                enableTalentHubV2M2: br.z.union([bo.z.boolean(), bs.z.number()]).nullable().default(!1),
                creatorHubSearchIxpParams: bs.z.number().nullable().default(e.i)
            }),
            gg = bn.z.object({
                enableNavigationReorder: bo.z.boolean().default(!1),
                disableProducts: bp.z.array(bq.z.string()).default([]),
                enableLuobu: bo.z.boolean().default(!1),
                enableNotificationsM2: bo.z.boolean().default(!1),
                enableAssistant: bo.z.boolean().default(!1),
                creatorEventsVariant: bq.z.string().nullable().default(null),
                layoutVariant: bq.z.string().nullable().default(null),
                enableTalentHubV2M2: br.z.union([bo.z.boolean(), bs.z.number()]).default(!1),
                creatorHubSearchIxpParams: bs.z.number().nullable().default(e.i)
            }),
            gh = bt.z.preprocess(a => null != a ? a : void 0, bo.z.boolean().optional()).catch(void 0),
            gi = bt.z.preprocess(a => null != a ? a : void 0, bs.z.number().optional()).catch(void 0),
            gj = bt.z.preprocess(a => null != a ? a : void 0, bq.z.string().optional()).catch(void 0),
            gk = bn.z.object({
                UpdatedIA: gh,
                disableProducts: bt.z.preprocess(a => null != a ? a : void 0, bp.z.array(bq.z.string()).optional()).catch(void 0),
                enableLuobu: gh,
                enableNotificationsM2: gh,
                enableAssistant: gh,
                creatorEventsVariant: gj,
                layoutVariant: gj
            }).catch({}),
            gl = bn.z.object({
                searchVersion: gi
            }).catch({}),
            gm = bn.z.object({
                enableTalentHubV2M2: bt.z.preprocess(a => null != a ? a : void 0, br.z.union([bo.z.boolean(), bs.z.number()]).optional()).catch(void 0)
            }).catch({}),
            gn = "_navigation_v3",
            go = gf.parse({});
        async function gp(a, b, c, d) {
            let e = bL("product-experimentation-platform", b, c),
                f = Object.values(d).join(","),
                g = "".concat(e, "/v1/projects/1/layers/").concat(a, "/values?parameters=").concat(f),
                h = await fetch(g, {
                    credentials: "include"
                });
            return await h.json()
        }
        let gq = c.useLayoutEffect,
            gr = new Map;

        function gs(a, b, d) {
            let e = (0, c.useMemo)(() => (function(a, b) {
                let c, d = (c = bK(a, b), "https://ecsv2.".concat(c)),
                    e = gr.get(d);
                if (e) return e;
                let f = new a_.f({
                    eventBaseUrl: d,
                    product: "CreatorHubShell",
                    sessionProductGroup: "CreatorHub"
                });
                return gr.set(d, f), f
            })(b, d), [d, b]);
            return (0, c.useCallback)(b => {
                cZ(e, a, b)
            }, [a, e])
        }
        let gt = {
                enabled: !1,
                isFetched: !1
            },
            gu = ((0, f.f)()(a => ({
                column: {
                    padding: "16px 24px"
                },
                footer: {
                    backgroundColor: a.palette.navigation.default,
                    width: "100%",
                    padding: "32px 0",
                    [a.breakpoints.down("XXLarge")]: {
                        padding: "24px 0"
                    },
                    [a.breakpoints.down("XLarge")]: {
                        padding: "24px 40px"
                    }
                }
            })), (0, f.f)()(a => ({
                title: {
                    color: a.palette.text.disabled
                },
                column: {
                    padding: "16px 24px"
                }
            })), (0, f.f)()(a => ({
                logo: {
                    color: a.palette.text.primary
                }
            })), "navTreeLabel"),
            gv = "navTreeContentWithTrailing",
            gw = "navTreeExpandOnly",
            gx = "var(--gap-xsmall)",
            gy = "var(--padding-medium)",
            gz = (0, f.f)()(a => ({
                root: {
                    display: "flex",
                    flexDirection: "column",
                    gap: gx,
                    ["& .".concat(aL.f.groupTransition)]: {
                        paddingTop: "var(--padding-xsmall)",
                        marginLeft: 0
                    },
                    ["& .".concat(gu)]: {
                        paddingLeft: gy
                    },
                    ["& .".concat(aL.f.groupTransition, " .").concat(gu)]: {
                        paddingLeft: "calc(".concat(gy, " * 2)")
                    },
                    ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(gu)]: {
                        paddingLeft: "calc(".concat(gy, " * 3)")
                    },
                    ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(gu)]: {
                        paddingLeft: "calc(".concat(gy, " * 4)")
                    },
                    ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(gu)]: {
                        paddingLeft: "calc(".concat(gy, " * 5)")
                    },
                    ["& .".concat(aL.f.content)]: {
                        minHeight: 40,
                        height: "auto",
                        padding: 0,
                        gap: 0,
                        borderRadius: 8,
                        flexDirection: "row-reverse",
                        alignItems: "center",
                        boxSizing: "border-box",
                        cursor: "pointer",
                        position: "relative",
                        ["& .".concat(aL.f.label)]: {
                            padding: 0,
                            flex: 1,
                            minWidth: 0,
                            alignSelf: "stretch",
                            display: "flex",
                            position: "static"
                        }
                    },
                    ["& .".concat(aL.f.iconContainer)]: {
                        width: 0,
                        minWidth: 0,
                        margin: 0,
                        padding: 0,
                        overflow: "hidden",
                        color: "var(--color-content-default)"
                    },
                    ["& .".concat(aL.f.iconContainer, ":not(:empty)")]: {
                        display: "flex",
                        width: 24,
                        minWidth: 24,
                        height: 24,
                        margin: 0,
                        marginRight: 4,
                        padding: 0,
                        overflow: "visible",
                        paddingLeft: 8,
                        flexShrink: 0,
                        alignItems: "center",
                        justifyContent: "center",
                        alignSelf: "center",
                        boxSizing: "content-box",
                        position: "relative",
                        zIndex: 1,
                        "& .MuiSvgIcon-root": {
                            display: "block",
                            fontSize: "24px !important",
                            width: "24px !important",
                            height: "24px !important",
                            color: "inherit"
                        }
                    },
                    ["& .".concat(aL.f.content, ".").concat(gv, " .").concat(aL.f.iconContainer, ":not(:empty)")]: {
                        paddingLeft: 4
                    },
                    ["& .".concat(aL.f.iconContainer, ":empty")]: {
                        width: 0,
                        minWidth: 0,
                        margin: 0,
                        padding: 0
                    },
                    ["&& .".concat(aL.f.content, ".").concat(gw, "[data-focused]:not([data-selected])")]: {
                        backgroundColor: "transparent"
                    },
                    ["&& .".concat(aL.f.content, ":hover, && .").concat(aL.f.content, ".").concat(gw, "[data-focused]:not([data-selected]):hover, && .").concat(aL.f.content, "[data-selected], && .").concat(aL.f.content, "[data-selected][data-focused], && .").concat(aL.f.content, "[data-focused]:not(.").concat(gw, ")")]: {
                        backgroundColor: "var(--color-shift-200)"
                    },
                    ["&& .".concat(aL.f.content, ":active:hover, && .").concat(aL.f.content, ".").concat(gw, "[data-focused]:not([data-selected]):active:hover, && .").concat(aL.f.content, "[data-selected]:hover, && .").concat(aL.f.content, "[data-selected][data-focused]:hover, && .").concat(aL.f.content, "[data-focused]:not(.").concat(gw, "):hover")]: {
                        backgroundColor: "var(--color-shift-300)"
                    },
                    ["& .".concat(aL.f.label)]: {
                        padding: 0,
                        flex: 1,
                        minWidth: 0,
                        alignSelf: "stretch",
                        display: "flex",
                        fontSize: a.typography.fontSize
                    },
                    ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.label, ", & .").concat(aL.f.groupTransition, " [data-selected] .").concat(aL.f.label)]: {
                        color: "var(--color-content-default)"
                    },
                    ["& .".concat(aK.f.wrapperInner)]: {
                        display: "flex",
                        flexDirection: "column",
                        gap: gx
                    }
                },
                collapseIcon: {
                    transform: "rotate(-90deg)",
                    color: "inherit"
                },
                expandIcon: {
                    transform: "rotate(90deg)",
                    color: "inherit"
                }
            })),
            gA = (0, f.f)()(() => ({
                link: {
                    fontWeight: "inherit",
                    color: "inherit",
                    textDecoration: "none",
                    display: "flex",
                    flex: 1,
                    width: "100%",
                    minWidth: 0,
                    minHeight: 40,
                    alignItems: "center",
                    alignSelf: "stretch",
                    padding: "8px 4px 8px 0",
                    boxSizing: "border-box",
                    position: "static",
                    "&::after": {
                        content: '""',
                        position: "absolute",
                        inset: 0
                    }
                },
                linkWithExpandIcon: {
                    paddingRight: 0
                },
                contentRow: {
                    display: "flex",
                    alignItems: "center",
                    width: "100%",
                    minWidth: 0,
                    flex: 1,
                    minHeight: 40,
                    padding: "8px 4px 8px 0",
                    boxSizing: "border-box"
                },
                contentRowInsideLink: {
                    padding: 0,
                    minHeight: 0
                },
                contentRowWithExpandIcon: {
                    paddingRight: 0
                },
                label: {
                    flex: "1 1 0",
                    minWidth: 0,
                    "[data-selected] &": {
                        fontWeight: "inherit"
                    }
                },
                trailing: {
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "flex-end",
                    alignSelf: "center",
                    flexShrink: 0,
                    height: 24,
                    paddingLeft: 8,
                    gap: 4,
                    color: "var(--color-content-default)",
                    "& > .MuiSvgIcon-root": {
                        display: "block",
                        fontSize: 16,
                        width: 16,
                        height: 16,
                        padding: 4,
                        boxSizing: "content-box",
                        color: "inherit"
                    }
                },
                category: {
                    display: "-webkit-box",
                    overflow: "hidden",
                    "-webkit-box-orient": "vertical",
                    WebkitLineClamp: 2,
                    color: "var(--color-content-emphasis)",
                    textOverflow: "ellipsis",
                    whiteSpace: "normal",
                    overflowWrap: "anywhere",
                    fontFamily: 'var(--Config-Text-Font, "Builder Sans")',
                    fontSize: 14,
                    fontStyle: "normal",
                    fontWeight: 600,
                    lineHeight: "20px",
                    "[data-selected] &": {
                        fontWeight: 600
                    }
                },
                subheading: {
                    display: "-webkit-box",
                    overflow: "hidden",
                    "-webkit-box-orient": "vertical",
                    WebkitLineClamp: 2,
                    color: "var(--color-content-default)",
                    textOverflow: "ellipsis",
                    whiteSpace: "normal",
                    overflowWrap: "anywhere",
                    fontFamily: 'var(--Config-Text-Font, "Builder Sans")',
                    fontSize: 14,
                    fontStyle: "normal",
                    fontWeight: 400,
                    lineHeight: "20px",
                    "[data-selected] &": {
                        fontWeight: 400,
                        color: "var(--color-content-default)"
                    }
                }
            })),
            gB = a => {
                cf(a.nativeEvent) && a.stopPropagation()
            },
            gC = {
                timeout: 100,
                easing: {
                    enter: "ease-out",
                    exit: "ease-out"
                }
            };
        a.s(["$", 0, () => {
            let {
                currentProduct: a
            } = bv(), b = fR(a);
            return c.default.createElement(dS, {
                content: b
            })
        }, "E", 0, bW, "G", 0, a => {
            let {
                currentProduct: b,
                drawerVariant: d,
                analyticsAssistantChatHref: e,
                analyticsAssistantChatUniverseId: f,
                children: g
            } = a, h = bv(), i = gs(b, h.target, h.environment), j = (0, c.useMemo)(() => ({
                ...h,
                currentProduct: b,
                drawerVariant: null != d ? d : h.drawerVariant,
                analyticsAssistantChatHref: e,
                analyticsAssistantChatUniverseId: f,
                sendEvent: i
            }), [e, f, h, b, d, i]);
            return c.default.createElement(bu.Provider, {
                value: j
            }, g)
        }, "J", 0, e3, "K", 0, a => {
            let {
                children: b,
                onExpanded: d,
                onCollapsed: e,
                defaultExpanded: f,
                defaultSelected: g,
                selected: h,
                onNodeSelect: i
            } = a, {
                classes: {
                    root: j,
                    expandIcon: k,
                    collapseIcon: l
                }
            } = gz(), [m, n] = (0, c.useState)(null != f ? f : []), o = (0, c.useCallback)((a, b) => {
                d && b.filter(a => !m.includes(a)).forEach(d), e && m.filter(a => !b.includes(a)).forEach(e), n(b)
            }, [m, e, d]), p = (0, c.useCallback)((a, b) => {
                i && a && b && i(a, b)
            }, [i]);
            return c.default.createElement(aM.f, {
                variant: "default",
                defaultExpandIcon: c.default.createElement(aN.f, {
                    classes: {
                        root: k
                    }
                }),
                defaultCollapseIcon: c.default.createElement(aN.f, {
                    classes: {
                        root: l
                    }
                }),
                classes: {
                    root: j
                },
                expandedItems: m,
                onExpandedItemsChange: o,
                defaultSelectedItems: g,
                selectedItems: null != h ? h : null,
                onSelectedItemsChange: p
            }, b)
        }, "L", 0, cX, "b", 0, a => {
            let {
                environment: b,
                robloxEnvironment: f,
                target: g,
                currentProduct: h,
                compactBreakpoint: i,
                drawerVariant: j = "fullScreen",
                children: k,
                signalRCrossTab: l = gt,
                useStaticTranslations: n = !1,
                enableGroupModeration: o = !1,
                analyticsAssistantChatHref: p,
                analyticsAssistantChatUniverseId: q,
                creatorWalletsNavigation: r,
                enableNavigationReorder: s
            } = a, t = (0, c.useContext)(bu), u = (0, m.f)(a => a.breakpoints.down(null != i ? i : "Large")), v = null != f ? f : "development" === b ? "sitetest3" : "staging" === b ? "sitetest1" : "production", w = null != r ? r : t.creatorWalletsNavigation, [x, y] = (0, c.useState)({
                enableNavigationReorder: !1,
                enableAssistant: !1,
                disableProducts: ["CommunityEvents"],
                enableLuobu: !1,
                creatorEventsVariant: null,
                enableNotificationsM2: !1,
                enableTalentHubV2M2: !1,
                creatorHubSearchIxpParams: e.i
            }), z = null != s ? s : x.enableNavigationReorder, [A, B] = (0, c.useState)(["Explore"]), [C, D] = (0, c.useState)(!0), E = "global" === g && !C;
            (0, c.useEffect)(() => {
                if ("luobu" === g) return;
                let a = !1;
                return (async function(a) {
                    try {
                        var b;
                        let c = await fetch("".concat(a, "/v1/bundles/creator-hub-store"), {
                            credentials: "include"
                        });
                        if (!c.ok) return !0;
                        return b = await c.json(), "object" != typeof b || null === b || !("showCreatorStoreLink" in b) || !1 !== b.showCreatorStoreLink
                    } catch (a) {
                        return !0
                    }
                })(bU("guac-v2", g, v)).then(b => {
                    a || D(b)
                }), () => {
                    a = !0
                }
            }, [v, g]), gq(() => {
                let {
                    enableNavigationReorder: a,
                    creatorEventsVariant: c,
                    enableAssistant: d,
                    enableNotificationsM2: e,
                    enableTalentHubV2M2: f,
                    creatorHubSearchIxpParams: h
                } = function(a, b) {
                    var c;
                    let d = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : go,
                        e = null != (c = function(a) {
                            try {
                                let b = window.localStorage.getItem(a);
                                return b ? JSON.parse(b) : null
                            } catch (b) {
                                return console.warn("Error reading localStorage key “".concat(a, "”:"), b), null
                            }
                        }(gn)) ? c : d;
                    return (async function(a, b) {
                        let c = await async function(a, b, c) {
                            let [d, e, f, g] = await Promise.allSettled([gp("CreatorHub.Navigation", a, b, c), gp("CreatorHub.Navigation.User", a, b, c), gp("CreatorHub.CreatorDocumentation.Search.UserId", a, b, {
                                searchVersion: "searchVersion"
                            }), gp("CreatorHub.TalentHub.UserId", a, b, ge)]);
                            return "fulfilled" === d.status && "fulfilled" === e.status && "fulfilled" === f.status && "fulfilled" === g.status ? {
                                ixpParamsValue: gk.parse(d.value),
                                ixpParamsByUserValue: gk.parse(e.value),
                                ixpParamsCreatorHubSearchValue: gl.parse(f.value),
                                ixpParamsTalentHubValue: gm.parse(g.value)
                            } : null
                        }(a, b, gd);
                        if (c) {
                            var d, e, f;
                            let {
                                ixpParamsValue: a,
                                ixpParamsByUserValue: b,
                                ixpParamsCreatorHubSearchValue: g,
                                ixpParamsTalentHubValue: h
                            } = c;
                            return gg.parse({
                                enableNavigationReorder: !0 === a.UpdatedIA,
                                disableProducts: null != (d = a.disableProducts) ? d : b.disableProducts,
                                enableLuobu: a.enableLuobu || b.enableLuobu,
                                enableNotificationsM2: a.enableNotificationsM2 || b.enableNotificationsM2,
                                enableAssistant: a.enableAssistant || b.enableAssistant,
                                creatorEventsVariant: null != (e = a.creatorEventsVariant) ? e : b.creatorEventsVariant,
                                layoutVariant: null != (f = a.layoutVariant) ? f : b.layoutVariant,
                                enableTalentHubV2M2: h.enableTalentHubV2M2,
                                creatorHubSearchIxpParams: g.searchVersion
                            })
                        }
                        return null
                    })(a, b).then(a => (function(a, b) {
                        try {
                            window.localStorage.setItem(a, JSON.stringify(b))
                        } catch (b) {
                            console.warn("Error setting localStorage key “".concat(a, "”:"), b)
                        }
                    })(gn, null != a ? a : d)), e
                }(g, b);
                y({
                    ...x,
                    enableNavigationReorder: a,
                    creatorEventsVariant: c,
                    enableAssistant: d,
                    enableNotificationsM2: e,
                    enableTalentHubV2M2: f,
                    creatorHubSearchIxpParams: h
                }), "dropdown" === c && B(a => [...a, "Community"])
            }, []);
            let F = gs(h, g, b),
                G = function() {
                    let a = (0, d.usePathname)(),
                        [b, e] = (0, c.useState)({
                            home: !1,
                            product: !1,
                            pathname: a
                        }),
                        f = b.pathname === a,
                        g = (0, c.useCallback)((b, c) => {
                            e(d => {
                                if (!c) return d.home || d.product ? {
                                    home: !1,
                                    product: !1,
                                    pathname: a
                                } : d;
                                let e = d.pathname === a ? d : {
                                    home: !1,
                                    product: !1,
                                    pathname: a
                                };
                                return e === d && d[b] ? d : {
                                    ...e,
                                    [b]: !0
                                }
                            })
                        }, [a]),
                        h = (0, c.useCallback)(a => g("home", a), [g]),
                        i = (0, c.useCallback)(a => g("product", a), [g]);
                    return {
                        homeDrawerOpen: f && b.home,
                        toggleHomeDrawerOpen: h,
                        productNavigationDrawerOpen: f && b.product,
                        toggleProductNavigationDrawer: i
                    }
                }(),
                H = (0, c.useMemo)(() => {
                    var a;
                    let b = null != (a = x.disableProducts) ? a : [];
                    return E && !b.includes(bZ) ? [...b, bZ] : x.disableProducts
                }, [E, x.disableProducts]),
                I = (0, c.useMemo)(() => {
                    var a;
                    return {
                        environment: b,
                        robloxEnvironment: v,
                        target: g,
                        currentProduct: h,
                        ...x,
                        disableProducts: H,
                        enableTalentHubV2M2: !0 === x.enableTalentHubV2M2 || 1 === x.enableTalentHubV2M2,
                        useStaticTranslations: n,
                        drawerVariant: j,
                        navigationDropdownTabs: A,
                        enableNotificationsM2: null != (a = x.enableNotificationsM2) && a,
                        isCompact: u,
                        signalRCrossTab: l,
                        enableGroupModeration: o,
                        analyticsAssistantChatHref: p,
                        analyticsAssistantChatUniverseId: q,
                        creatorWalletsNavigation: w,
                        enableNavigationReorder: z,
                        ...G,
                        sendEvent: F
                    }
                }, [b, v, g, h, x, H, j, A, u, l, o, p, q, w, z, G, F, n]);
            return c.default.createElement(bu.Provider, {
                value: I
            }, c.default.createElement(cY, null, k))
        }, "c", 0, a => {
            let {
                onClick: b,
                persistent: d = !1
            } = a, {
                classes: {
                    labelIcon: e,
                    tabs: f,
                    tab: g,
                    labelText: h
                }
            } = gc(), {
                currentProduct: i,
                enableAssistant: j
            } = bv();
            return d || j ? c.default.createElement(aJ.f, {
                onClick: b,
                className: f,
                value: i,
                TabIndicatorProps: {
                    hidden: !0
                }
            }, c.default.createElement(aI.f, {
                value: d8.key,
                className: g,
                label: c.default.createElement("div", null, c.default.createElement(a6.f, {
                    name: "icon-regular-nebula",
                    className: e,
                    size: "Medium"
                }), c.default.createElement("span", {
                    className: h
                }, c.default.createElement(dS, {
                    content: d8.title
                }))),
                component: "a",
                href: d8.href
            })) : null
        }, "d", 0, ["CreatorDashboard.Navigation", "CreatorDocumentation.Navigation", "CreatorDashboard.Controls", "CreatorDashboard.AssetTypes", "CreatorDocumentation.Search"], "p", 0, fQ, "q", 0, a => {
            let {
                nodeId: b,
                href: d,
                label: e,
                children: f,
                adornment: h,
                variant: i = "smallLabel1",
                classes: j,
                slotProps: k,
                disableSelection: l,
                onClick: m,
                ...n
            } = a, {
                cx: o,
                classes: {
                    link: p,
                    linkWithExpandIcon: q,
                    contentRow: r,
                    contentRowInsideLink: s,
                    contentRowWithExpandIcon: t,
                    label: u,
                    trailing: v,
                    category: w,
                    subheading: x
                }
            } = gA(), y = "smallLabel2" === i, z = h ? dB(h) : void 0, A = null != l ? l : null == d, B = c.default.Children.count(f) > 0, C = (0, c.useCallback)(a => {
                let b = a.target instanceof Element ? a.target : null;
                B && (null == b ? void 0 : b.closest(".".concat(aL.f.iconContainer))) || null == m || m(a)
            }, [B, m]), D = c.default.createElement("div", {
                className: o(r, d ? s : void 0, B ? t : void 0)
            }, c.default.createElement(g.f, {
                classes: {
                    root: o(gu, u, y ? w : x)
                },
                variant: i
            }, e), z ? c.default.createElement("span", {
                className: o("navTreeTrailing", v)
            }, z) : null);
            return d && (D = c.default.createElement(a$.default, {
                className: o(p, B ? q : void 0),
                href: d,
                onClick: gB
            }, D)), c.default.createElement(aO.f, {
                nodeId: b,
                label: D,
                classes: {
                    ...j,
                    content: o(null == j ? void 0 : j.content, h ? gv : void 0, A ? gw : void 0)
                },
                slotProps: {
                    ...k,
                    groupTransition: gC
                },
                ...n,
                onClick: C,
                disableSelection: A
            }, f)
        }, "r", 0, fH, "u", 0, bv, "v", 0, fw, "w", 0, fE, "x", 0, a => {
            let {
                rightContent: b,
                bottomContent: d,
                compactProductSidebarNavigation: e,
                className: f
            } = a, {
                classes: {
                    root: i,
                    tabClass: j,
                    header: l,
                    headerButton: m,
                    heading: n
                },
                cx: o
            } = gb(), {
                homeDrawerOpen: p,
                productNavigationDrawerOpen: q,
                environment: r,
                target: t,
                currentProduct: u,
                disableProducts: v,
                creatorEventsVariant: w,
                navigationDropdownTabs: x,
                isCompact: y,
                sendEvent: z,
                toggleHomeDrawerOpen: A,
                toggleProductNavigationDrawer: B
            } = bv(), C = (0, c.useMemo)(() => "production" === r ? d4.href : "staging" === r ? d5.href : d6.href, [r]), D = fS({
                target: t,
                environment: r,
                position: "topNav",
                disableProducts: v,
                creatorEventsVariant: w,
                navigationDropdownTabs: x
            }), F = fR(u), G = u === bX ? bY : u;
            (0, c.useEffect)(() => {
                z(cE)
            }, [z]);
            let H = (0, c.useCallback)(a => {
                    z(cF(a.key)), setTimeout(() => {
                        window.open(a.href, "_self")
                    }, 100)
                }, [z]),
                I = (0, c.useMemo)(() => D.filter(a => y || "Home" !== a.key).map(a => {
                    let b = a.title,
                        d = c.default.createElement(aI.f, {
                            className: j,
                            component: "a",
                            href: a.href,
                            onClick: b => {
                                b.preventDefault(), H(a)
                            },
                            key: a.key,
                            value: a.key,
                            tabIndex: 0,
                            label: c.default.createElement(dS, {
                                content: b
                            })
                        });
                    return a.type === d2.Dropdown ? c.default.createElement(fV, {
                        focused: a.key === G,
                        key: a.key,
                        tab: a
                    }) : d
                }), [y, D, H, j, G]);
            if (y) return c.default.createElement("header", {
                className: l
            }, c.default.createElement(h.f, {
                className: o(i, f),
                component: "nav",
                container: !0,
                direction: "row",
                alignItems: "center",
                justifyContent: "space-between",
                wrap: "nowrap"
            }, c.default.createElement(h.f, {
                item: !0,
                XSmall: "auto"
            }, c.default.createElement(h.f, {
                container: !0,
                alignItems: "center",
                wrap: "nowrap"
            }, c.default.createElement(k.f, {
                color: "secondary",
                onClick: () => {
                    null != e ? B(!q) : A(!p), z(cH)
                },
                "aria-label": "menu",
                size: "large"
            }, c.default.createElement(aq.f, null)), c.default.createElement(E.f, {
                classes: {
                    root: m
                },
                href: e7(u, window.location.origin)
            }, c.default.createElement(g.f, {
                variant: "h5",
                className: n
            }, c.default.createElement(dS, {
                content: F
            }))))), c.default.createElement(h.f, {
                container: !0,
                justifyContent: "flex-end",
                wrap: "nowrap"
            }, b)), d, c.default.createElement(h.f, {
                id: "top-navigation-drawer"
            }, e ? c.default.createElement(ga, {
                open: q,
                onClickClose: () => {
                    B(!1)
                },
                onClickBack: () => {
                    A(!0), z(cJ)
                }
            }, e) : null, c.default.createElement(f8, {
                open: p,
                onClickClose: () => {
                    A(!1)
                }
            })));
            let J = (null == D ? void 0 : D.find(a => a.key === G && a.type === d2.Dropdown)) !== void 0;
            return c.default.createElement("header", {
                className: l
            }, c.default.createElement(h.f, {
                className: o(i, f),
                component: "nav",
                container: !0,
                direction: "row",
                alignItems: "center",
                justifyContent: "space-between",
                wrap: "nowrap"
            }, c.default.createElement(h.f, {
                item: !0
            }, c.default.createElement(h.f, {
                container: !0,
                alignItems: "center",
                wrap: "nowrap"
            }, c.default.createElement(E.f, {
                onClick: () => {
                    z(cI)
                },
                classes: {
                    root: m
                },
                href: C
            }, c.default.createElement(s.f, null), c.default.createElement(g.f, {
                variant: "hero",
                className: n
            }, c.default.createElement(dS, {
                content: "Label.Creator"
            }))), c.default.createElement(h.f, {
                item: !0,
                XSmall: "auto"
            }, c.default.createElement(aJ.f, {
                value: !J && G,
                TabIndicatorProps: {
                    hidden: !0
                }
            }, I)))), c.default.createElement(h.f, {
                XSmall: "auto",
                item: !0
            }, b)), d)
        }, "y", 0, cd])
    }, 798731, 372617, a => {
        var b = a.i(694612),
            c = a.i(776203),
            d = a.i(79187),
            e = a.i(643766),
            f = a.i(458451),
            g = a.i(37819),
            h = a.i(67243),
            i = a.i(446475),
            j = a.i(47277),
            k = a.i(882541),
            l = a.i(702467),
            m = a.i(304420),
            n = a.i(979688),
            o = a.i(597749),
            p = a.i(221644),
            q = a.i(263652),
            r = a.i(629380),
            s = a.i(909231),
            t = a.i(282206),
            u = a.i(85121),
            v = a.i(442621),
            w = a.i(474939),
            x = a.i(215680),
            y = a.i(324726),
            z = a.i(828200),
            A = a.i(47252),
            B = a.i(203252),
            C = a.i(785280),
            D = a.i(870999),
            E = a.i(646555),
            F = a.i(148792),
            G = a.i(8994),
            H = a.i(626890),
            I = a.i(235543),
            J = a.i(563947),
            K = a.i(350898),
            L = a.i(872334);
        a.i(433285);
        var M = a.i(663624),
            N = a.i(209754),
            O = a.i(425454),
            P = a.i(533414),
            Q = a.i(415858),
            R = function(a, b) {
                return (R = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function S(a, b, c, d) {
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

        function T(a, b) {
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

        function U(a) {
            var b, c;
            return null == (b = a) ? b : {
                elasticsearchDocumentId: (0, Q.u)(b, "elasticsearchDocumentId") ? b.elasticsearchDocumentId : void 0,
                identifier: (0, Q.u)(b, "identifier") ? b.identifier : void 0,
                title: (0, Q.u)(b, "title") ? b.title : void 0,
                displayedSummary: (0, Q.u)(b, "displayedSummary") ? b.displayedSummary : void 0,
                documentationContentType: (0, Q.u)(b, "documentationContentType") ? b.documentationContentType : void 0,
                documentationSubType: (0, Q.u)(b, "documentationSubType") ? b.documentationSubType : void 0,
                documentationThirdType: (0, Q.u)(b, "documentationThirdType") ? b.documentationThirdType : void 0,
                resultTargetReference: (0, Q.u)(b, "resultTargetReference") ? b.resultTargetReference : void 0,
                reference: (0, Q.u)(b, "reference") ? b.reference : void 0,
                tags: (0, Q.u)(b, "tags") ? b.tags : void 0,
                labels: (0, Q.u)(b, "labels") ? b.labels : void 0,
                highlightedTitle: (0, Q.u)(b, "highlightedTitle") ? b.highlightedTitle : void 0,
                highlightedDisplayedSummary: (0, Q.u)(b, "highlightedDisplayedSummary") ? b.highlightedDisplayedSummary : void 0,
                createdAtUtc: (0, Q.u)(b, "createdAtUtc") ? b.createdAtUtc : void 0,
                updatedAtUtc: (0, Q.u)(b, "updatedAtUtc") ? b.updatedAtUtc : void 0,
                views: (0, Q.u)(b, "views") ? b.views : void 0,
                clicks: (0, Q.u)(b, "clicks") ? b.clicks : void 0,
                author: (0, Q.u)(b, "author") ? null == (c = b.author) ? c : {
                    userId: (0, Q.u)(c, "userId") ? c.userId : void 0,
                    name: (0, Q.u)(c, "name") ? c.name : void 0,
                    displayName: (0, Q.u)(c, "displayName") ? c.displayName : void 0,
                    avatarUrl: (0, Q.u)(c, "avatarUrl") ? c.avatarUrl : void 0
                } : void 0,
                locale: (0, Q.u)(b, "locale") ? b.locale : void 0
            }
        }

        function V(a) {
            var b, c;
            return null == (b = a) ? b : {
                elasticsearchDocumentId: (0, Q.u)(b, "elasticsearchDocumentId") ? b.elasticsearchDocumentId : void 0,
                identifier: (0, Q.u)(b, "identifier") ? b.identifier : void 0,
                title: (0, Q.u)(b, "title") ? b.title : void 0,
                displayedSummary: (0, Q.u)(b, "displayedSummary") ? b.displayedSummary : void 0,
                contentType: (0, Q.u)(b, "contentType") ? b.contentType : void 0,
                subType: (0, Q.u)(b, "subType") ? b.subType : void 0,
                thirdType: (0, Q.u)(b, "thirdType") ? b.thirdType : void 0,
                resultTargetReference: (0, Q.u)(b, "resultTargetReference") ? b.resultTargetReference : void 0,
                breadcrumb: (0, Q.u)(b, "breadcrumb") ? b.breadcrumb : void 0,
                entityId: (0, Q.u)(b, "entityId") ? b.entityId : void 0,
                entityName: (0, Q.u)(b, "entityName") ? b.entityName : void 0,
                creatorName: (0, Q.u)(b, "creatorName") ? b.creatorName : void 0,
                highlightedTitle: (0, Q.u)(b, "highlightedTitle") ? b.highlightedTitle : void 0,
                highlightedDisplayedSummary: (0, Q.u)(b, "highlightedDisplayedSummary") ? b.highlightedDisplayedSummary : void 0,
                highlightedBreadcrumb: (0, Q.u)(b, "highlightedBreadcrumb") ? b.highlightedBreadcrumb : void 0,
                tags: (0, Q.u)(b, "tags") ? b.tags : void 0,
                labels: (0, Q.u)(b, "labels") ? b.labels : void 0,
                deprecated: (0, Q.u)(b, "deprecated") ? b.deprecated : void 0,
                createdAtUtc: (0, Q.u)(b, "createdAtUtc") ? b.createdAtUtc : void 0,
                updatedAtUtc: (0, Q.u)(b, "updatedAtUtc") ? b.updatedAtUtc : void 0,
                views: (0, Q.u)(b, "views") ? b.views : void 0,
                clicks: (0, Q.u)(b, "clicks") ? b.clicks : void 0,
                author: (0, Q.u)(b, "author") ? null == (c = b.author) ? c : {
                    userId: (0, Q.u)(c, "userId") ? c.userId : void 0,
                    name: (0, Q.u)(c, "name") ? c.name : void 0,
                    displayName: (0, Q.u)(c, "displayName") ? c.displayName : void 0,
                    avatarUrl: (0, Q.u)(c, "avatarUrl") ? c.avatarUrl : void 0
                } : void 0,
                locale: (0, Q.u)(b, "locale") ? b.locale : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function W(a, b) {
            return null == a ? a : {
                seconds: (0, Q.u)(a, "seconds") ? a.seconds : void 0,
                nanos: (0, Q.u)(a, "nanos") ? a.nanos : void 0
            }
        }

        function X(a) {
            if (void 0 !== a) return null === a ? null : {
                seconds: a.seconds,
                nanos: a.nanos
            }
        }

        function Y(a) {
            var b;
            return null == (b = a) ? b : {
                userId: (0, Q.u)(b, "userId") ? b.userId : void 0,
                isOpenToWork: (0, Q.u)(b, "isOpenToWork") ? b.isOpenToWork : void 0,
                jobTypes: (0, Q.u)(b, "jobTypes") ? b.jobTypes : void 0,
                skillTypes: (0, Q.u)(b, "skillTypes") ? b.skillTypes : void 0,
                yearsOfExperience: (0, Q.u)(b, "yearsOfExperience") ? b.yearsOfExperience : void 0,
                latestJobRole: (0, Q.u)(b, "latestJobRole") ? b.latestJobRole : void 0,
                isVerified: (0, Q.u)(b, "isVerified") ? b.isVerified : void 0,
                createdUtc: (0, Q.u)(b, "createdUtc") ? W(b.createdUtc) : void 0,
                updatedUtc: (0, Q.u)(b, "updatedUtc") ? W(b.updatedUtc) : void 0
            }
        }

        function Z(a, b) {
            return null == a ? a : {
                searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(Y) : void 0,
                hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                hasTotalHits: (0, Q.u)(a, "hasTotalHits") ? a.hasTotalHits : void 0,
                totalHits: (0, Q.u)(a, "totalHits") ? a.totalHits : void 0
            }
        }

        function $(a) {
            var b;
            return null == (b = a) ? b : {
                jobId: (0, Q.u)(b, "jobId") ? b.jobId : void 0,
                jobPosterId: (0, Q.u)(b, "jobPosterId") ? b.jobPosterId : void 0,
                title: (0, Q.u)(b, "title") ? b.title : void 0,
                description: (0, Q.u)(b, "description") ? b.description : void 0,
                requirements: (0, Q.u)(b, "requirements") ? b.requirements : void 0,
                paymentDescription: (0, Q.u)(b, "paymentDescription") ? b.paymentDescription : void 0,
                jobTypes: (0, Q.u)(b, "jobTypes") ? b.jobTypes : void 0,
                paymentTypes: (0, Q.u)(b, "paymentTypes") ? b.paymentTypes : void 0,
                skillTypes: (0, Q.u)(b, "skillTypes") ? b.skillTypes : void 0,
                publishedUtc: (0, Q.u)(b, "publishedUtc") ? W(b.publishedUtc) : void 0,
                expiresUtc: (0, Q.u)(b, "expiresUtc") ? W(b.expiresUtc) : void 0,
                minAgeRequirement: (0, Q.u)(b, "minAgeRequirement") ? b.minAgeRequirement : void 0,
                isVerifiedRequirement: (0, Q.u)(b, "isVerifiedRequirement") ? b.isVerifiedRequirement : void 0,
                isVerified: (0, Q.u)(b, "isVerified") ? b.isVerified : void 0,
                paymentAmount: (0, Q.u)(b, "paymentAmount") ? b.paymentAmount : void 0,
                paymentAmountType: (0, Q.u)(b, "paymentAmountType") ? b.paymentAmountType : void 0
            }
        }

        function _(a) {
            var b;
            return null == (b = a) ? b : {
                teamId: (0, Q.u)(b, "teamId") ? b.teamId : void 0,
                isPublic: (0, Q.u)(b, "isPublic") ? b.isPublic : void 0,
                name: (0, Q.u)(b, "name") ? b.name : void 0,
                description: (0, Q.u)(b, "description") ? b.description : void 0,
                isOpenToWork: (0, Q.u)(b, "isOpenToWork") ? b.isOpenToWork : void 0,
                isOpenToHire: (0, Q.u)(b, "isOpenToHire") ? b.isOpenToHire : void 0,
                interestDescriptionForWork: (0, Q.u)(b, "interestDescriptionForWork") ? b.interestDescriptionForWork : void 0,
                interestDescriptionForHire: (0, Q.u)(b, "interestDescriptionForHire") ? b.interestDescriptionForHire : void 0,
                jobTypes: (0, Q.u)(b, "jobTypes") ? b.jobTypes : void 0,
                skillTypes: (0, Q.u)(b, "skillTypes") ? b.skillTypes : void 0,
                isVerified: (0, Q.u)(b, "isVerified") ? b.isVerified : void 0,
                createdUtc: (0, Q.u)(b, "createdUtc") ? W(b.createdUtc) : void 0,
                updatedUtc: (0, Q.u)(b, "updatedUtc") ? W(b.updatedUtc) : void 0
            }
        }
        var aa = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return function(a, b) {
                    if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                    function c() {
                        this.constructor = a
                    }
                    R(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
                }(b, a), b.prototype.searchSearchCreatorHubRaw = function(a, b) {
                    return S(this, void 0, void 0, function() {
                        var c, d, e;
                        return T(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/search",
                                        schemaPath: "/v1/search",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                query: a.query,
                                                contentType: a.contentType,
                                                subType: a.subType,
                                                thirdType: a.thirdType,
                                                entityId: a.entityId,
                                                isFuzzyMatch: a.isFuzzyMatch,
                                                locale: a.locale,
                                                limit: a.limit,
                                                cursor: a.cursor,
                                                searchSessionId: a.searchSessionId
                                            }
                                        }(a.searchSearchCreatorHubRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new Q.H(e, function(a) {
                                        return null == a ? a : {
                                            searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                            totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                            nextCursor: (0, Q.u)(a, "nextCursor") ? a.nextCursor : void 0,
                                            results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(V) : void 0,
                                            isQueryUnderstandApplied: (0, Q.u)(a, "isQueryUnderstandApplied") ? a.isQueryUnderstandApplied : void 0,
                                            tookMs: (0, Q.u)(a, "tookMs") ? a.tookMs : void 0,
                                            locale: (0, Q.u)(a, "locale") ? a.locale : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.searchSearchCreatorHub = function() {
                    return S(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), T(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.searchSearchCreatorHubRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.searchSearchDocSiteRaw = function(a, b) {
                    return S(this, void 0, void 0, function() {
                        var c, d, e;
                        return T(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/search/docsite",
                                        schemaPath: "/v1/search/docsite",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                keyword: a.keyword,
                                                isFuzzyMatch: a.isFuzzyMatch,
                                                documentationContentType: a.documentationContentType,
                                                documentationSubType: a.documentationSubType,
                                                documentationThirdType: a.documentationThirdType,
                                                searchSessionId: a.searchSessionId,
                                                tag: a.tag,
                                                locale: a.locale,
                                                labels: a.labels,
                                                pageIndex: a.pageIndex,
                                                pageSize: a.pageSize
                                            }
                                        }(a.searchSearchDocSiteRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new Q.H(e, function(a) {
                                        return null == a ? a : {
                                            searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                            totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                            results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(U) : void 0,
                                            hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                                            hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                                            nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                                            isSemantic: (0, Q.u)(a, "isSemantic") ? a.isSemantic : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.searchSearchDocSite = function() {
                    return S(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), T(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.searchSearchDocSiteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentApplicationsRaw = function(a, b) {
                    return S(this, void 0, void 0, function() {
                        var c, d, e;
                        return T(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/search/talent/applications",
                                        schemaPath: "/v1/search/talent/applications",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                searchSessionId: a.searchSessionId,
                                                pageIndex: a.pageIndex,
                                                pageSize: a.pageSize,
                                                keyword: a.keyword,
                                                jobId: a.jobId,
                                                hasIsInvited: a.hasIsInvited,
                                                isInvited: a.isInvited,
                                                hasIsArchived: a.hasIsArchived,
                                                isArchived: a.isArchived,
                                                jobApplicantName: a.jobApplicantName,
                                                jobPosterName: a.jobPosterName,
                                                hasIsApplicantVerified: a.hasIsApplicantVerified,
                                                isApplicantVerified: a.isApplicantVerified,
                                                jobPosterTalentType: a.jobPosterTalentType,
                                                jobApplicantTalentType: a.jobApplicantTalentType,
                                                experienceStartUtcFrom: X(a.experienceStartUtcFrom),
                                                experienceStartUtcTo: X(a.experienceStartUtcTo),
                                                jobPosterId: a.jobPosterId,
                                                jobApplicantId: a.jobApplicantId,
                                                sortByAttributeScore: a.sortByAttributeScore,
                                                sortByCreatedUtc: a.sortByCreatedUtc,
                                                sortByUpdatedUtc: a.sortByUpdatedUtc
                                            }
                                        }(a.searchSearchTalentApplicationsRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new Q.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentApplications = function() {
                    return S(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), T(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.searchSearchTalentApplicationsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentCreatorsRaw = function(a, b) {
                    return S(this, void 0, void 0, function() {
                        var c, d, e;
                        return T(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/search/talent/creators",
                                        schemaPath: "/v1/search/talent/creators",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                searchSessionId: a.searchSessionId,
                                                pageIndex: a.pageIndex,
                                                pageSize: a.pageSize,
                                                keyword: a.keyword,
                                                hasIsOpenToWork: a.hasIsOpenToWork,
                                                isOpenToWork: a.isOpenToWork,
                                                hasIsPublic: a.hasIsPublic,
                                                isPublic: a.isPublic,
                                                hasIsVerified: a.hasIsVerified,
                                                isVerified: a.isVerified,
                                                sortUpdatedUtc: a.sortUpdatedUtc,
                                                experienceStartUtcFrom: X(a.experienceStartUtcFrom),
                                                experienceStartUtcTo: X(a.experienceStartUtcTo),
                                                sortByAttributeScore: a.sortByAttributeScore
                                            }
                                        }(a.searchSearchTalentCreatorsRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new Q.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentCreators = function() {
                    return S(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), T(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.searchSearchTalentCreatorsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentJobsRaw = function(a, b) {
                    return S(this, void 0, void 0, function() {
                        var c, d, e;
                        return T(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/search/talent/jobs",
                                        schemaPath: "/v1/search/talent/jobs",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                searchSessionId: a.searchSessionId,
                                                pageIndex: a.pageIndex,
                                                pageSize: a.pageSize,
                                                keyword: a.keyword,
                                                hasIsVerified: a.hasIsVerified,
                                                isVerified: a.isVerified,
                                                hasIsVerifiedRequirement: a.hasIsVerifiedRequirement,
                                                isVerifiedRequirement: a.isVerifiedRequirement,
                                                minAgeRequirementLowerThreshold: a.minAgeRequirementLowerThreshold,
                                                minAgeRequirementHigherThreshold: a.minAgeRequirementHigherThreshold,
                                                paymentAmountType: a.paymentAmountType,
                                                paymentAmountMin: a.paymentAmountMin,
                                                paymentAmountMax: a.paymentAmountMax,
                                                sortPublishedUtc: a.sortPublishedUtc,
                                                jobPosterId: a.jobPosterId,
                                                sortByAttributeScore: a.sortByAttributeScore,
                                                filterExpiredJobs: a.filterExpiredJobs
                                            }
                                        }(a.searchSearchTalentJobsRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new Q.H(e, function(a) {
                                        return null == a ? a : {
                                            searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                            totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                            results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map($) : void 0,
                                            hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                                            hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                                            nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                                            hasTotalHits: (0, Q.u)(a, "hasTotalHits") ? a.hasTotalHits : void 0,
                                            totalHits: (0, Q.u)(a, "totalHits") ? a.totalHits : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentJobs = function() {
                    return S(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), T(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.searchSearchTalentJobsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentTeamsRaw = function(a, b) {
                    return S(this, void 0, void 0, function() {
                        var c, d, e;
                        return T(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/search/talent/team",
                                        schemaPath: "/v1/search/talent/team",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                searchSessionId: a.searchSessionId,
                                                pageIndex: a.pageIndex,
                                                pageSize: a.pageSize,
                                                keyword: a.keyword,
                                                hasIsOpenToWork: a.hasIsOpenToWork,
                                                isOpenToWork: a.isOpenToWork,
                                                hasIsOpenToHire: a.hasIsOpenToHire,
                                                isOpenToHire: a.isOpenToHire,
                                                hasIsPublic: a.hasIsPublic,
                                                isPublic: a.isPublic,
                                                hasIsVerified: a.hasIsVerified,
                                                isVerified: a.isVerified,
                                                sortUpdatedUtc: a.sortUpdatedUtc
                                            }
                                        }(a.searchSearchTalentTeamsRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new Q.H(e, function(a) {
                                        return null == a ? a : {
                                            searchSessionId: (0, Q.u)(a, "searchSessionId") ? a.searchSessionId : void 0,
                                            totalResults: (0, Q.u)(a, "totalResults") ? a.totalResults : void 0,
                                            results: (0, Q.u)(a, "results") ? null === a.results ? null : a.results.map(_) : void 0,
                                            hasTotalResults: (0, Q.u)(a, "hasTotalResults") ? a.hasTotalResults : void 0,
                                            hasNextResultIndex: (0, Q.u)(a, "hasNextResultIndex") ? a.hasNextResultIndex : void 0,
                                            nextResultIndex: (0, Q.u)(a, "nextResultIndex") ? a.nextResultIndex : void 0,
                                            hasTotalHits: (0, Q.u)(a, "hasTotalHits") ? a.hasTotalHits : void 0,
                                            totalHits: (0, Q.u)(a, "totalHits") ? a.totalHits : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.searchSearchTalentTeams = function() {
                    return S(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), T(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.searchSearchTalentTeamsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(Q._),
            ab = a.i(894432),
            ac = a.i(903351),
            ad = a.i(249024),
            ae = a.i(590404),
            af = a.i(307640),
            ag = a.i(220100),
            ah = a.i(252842),
            ai = a.i(218701);

        function aj(a, b) {
            (null == b || b > a.length) && (b = a.length);
            for (var c = 0, d = Array(b); c < b; c++) d[c] = a[c];
            return d
        }
        let ak = Object.entries,
            al = Object.setPrototypeOf,
            am = Object.isFrozen,
            an = Object.getPrototypeOf,
            ao = Object.getOwnPropertyDescriptor,
            ap = Object.freeze,
            aq = Object.seal,
            ar = Object.create,
            as = "u" > typeof Reflect && Reflect,
            at = as.apply,
            au = as.construct;
        ap || (ap = function(a) {
            return a
        }), aq || (aq = function(a) {
            return a
        }), at || (at = function(a, b) {
            for (var c = arguments.length, d = Array(c > 2 ? c - 2 : 0), e = 2; e < c; e++) d[e - 2] = arguments[e];
            return a.apply(b, d)
        }), au || (au = function(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            return new a(...c)
        });
        let av = aP(Array.prototype.forEach),
            aw = aP(Array.prototype.lastIndexOf),
            ax = aP(Array.prototype.pop),
            ay = aP(Array.prototype.push),
            az = aP(Array.prototype.splice),
            aA = Array.isArray,
            aB = aP(String.prototype.toLowerCase),
            aC = aP(String.prototype.toString),
            aD = aP(String.prototype.match),
            aE = aP(String.prototype.replace),
            aF = aP(String.prototype.indexOf),
            aG = aP(String.prototype.trim),
            aH = aP(Number.prototype.toString),
            aI = aP(Boolean.prototype.toString),
            aJ = "u" < typeof BigInt ? null : aP(BigInt.prototype.toString),
            aK = "u" < typeof Symbol ? null : aP(Symbol.prototype.toString),
            aL = aP(Object.prototype.hasOwnProperty),
            aM = aP(Object.prototype.toString),
            aN = aP(RegExp.prototype.test),
            aO = (bf = TypeError, function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return au(bf, b)
            });

        function aP(a) {
            return function(b) {
                b instanceof RegExp && (b.lastIndex = 0);
                for (var c = arguments.length, d = Array(c > 1 ? c - 1 : 0), e = 1; e < c; e++) d[e - 1] = arguments[e];
                return at(a, b, d)
            }
        }

        function aQ(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : aB;
            if (al && al(a, null), !aA(b)) return a;
            let d = b.length;
            for (; d--;) {
                let e = b[d];
                if ("string" == typeof e) {
                    let a = c(e);
                    a !== e && (am(b) || (b[d] = a), e = a)
                }
                a[e] = !0
            }
            return a
        }

        function aR(a) {
            let b = ar(null);
            for (let d of ak(a)) {
                var c = function(a) {
                    if (Array.isArray(a)) return a
                }(d) || function(a) {
                    var b = null == a ? null : "u" > typeof Symbol && a[Symbol.iterator] || a["@@iterator"];
                    if (null != b) {
                        var c, d, e, f, g = [],
                            h = !0,
                            i = !1;
                        try {
                            e = (b = b.call(a)).next, !1;
                            for (; !(h = (c = e.call(b)).done) && (g.push(c.value), 2 !== g.length); h = !0);
                        } catch (a) {
                            i = !0, d = a
                        } finally {
                            try {
                                if (!h && null != b.return && (f = b.return(), Object(f) !== f)) return
                            } finally {
                                if (i) throw d
                            }
                        }
                        return g
                    }
                }(d) || function(a) {
                    if (a) {
                        if ("string" == typeof a) return aj(a, 2);
                        var b = ({}).toString.call(a).slice(8, -1);
                        return "Object" === b && a.constructor && (b = a.constructor.name), "Map" === b || "Set" === b ? Array.from(a) : "Arguments" === b || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(b) ? aj(a, 2) : void 0
                    }
                }(d) || function() {
                    throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }();
                let e = c[0],
                    f = c[1];
                aL(a, e) && (aA(f) ? b[e] = function(a) {
                    for (let b = 0; b < a.length; b++) aL(a, b) || (a[b] = null);
                    return a
                }(f) : f && "object" == typeof f && f.constructor === Object ? b[e] = aR(f) : b[e] = f)
            }
            return b
        }

        function aS(a, b) {
            for (; null !== a;) {
                let c = ao(a, b);
                if (c) {
                    if (c.get) return aP(c.get);
                    if ("function" == typeof c.value) return aP(c.value)
                }
                a = an(a)
            }
            return function() {
                return null
            }
        }
        let aT = ap(["a", "abbr", "acronym", "address", "area", "article", "aside", "audio", "b", "bdi", "bdo", "big", "blink", "blockquote", "body", "br", "button", "canvas", "caption", "center", "cite", "code", "col", "colgroup", "content", "data", "datalist", "dd", "decorator", "del", "details", "dfn", "dialog", "dir", "div", "dl", "dt", "element", "em", "fieldset", "figcaption", "figure", "font", "footer", "form", "h1", "h2", "h3", "h4", "h5", "h6", "head", "header", "hgroup", "hr", "html", "i", "img", "input", "ins", "kbd", "label", "legend", "li", "main", "map", "mark", "marquee", "menu", "menuitem", "meter", "nav", "nobr", "ol", "optgroup", "option", "output", "p", "picture", "pre", "progress", "q", "rp", "rt", "ruby", "s", "samp", "search", "section", "select", "shadow", "slot", "small", "source", "spacer", "span", "strike", "strong", "style", "sub", "summary", "sup", "table", "tbody", "td", "template", "textarea", "tfoot", "th", "thead", "time", "tr", "track", "tt", "u", "ul", "var", "video", "wbr"]),
            aU = ap(["svg", "a", "altglyph", "altglyphdef", "altglyphitem", "animatecolor", "animatemotion", "animatetransform", "circle", "clippath", "defs", "desc", "ellipse", "enterkeyhint", "exportparts", "filter", "font", "g", "glyph", "glyphref", "hkern", "image", "inputmode", "line", "lineargradient", "marker", "mask", "metadata", "mpath", "part", "path", "pattern", "polygon", "polyline", "radialgradient", "rect", "stop", "style", "switch", "symbol", "text", "textpath", "title", "tref", "tspan", "view", "vkern"]),
            aV = ap(["feBlend", "feColorMatrix", "feComponentTransfer", "feComposite", "feConvolveMatrix", "feDiffuseLighting", "feDisplacementMap", "feDistantLight", "feDropShadow", "feFlood", "feFuncA", "feFuncB", "feFuncG", "feFuncR", "feGaussianBlur", "feImage", "feMerge", "feMergeNode", "feMorphology", "feOffset", "fePointLight", "feSpecularLighting", "feSpotLight", "feTile", "feTurbulence"]),
            aW = ap(["animate", "color-profile", "cursor", "discard", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "foreignobject", "hatch", "hatchpath", "mesh", "meshgradient", "meshpatch", "meshrow", "missing-glyph", "script", "set", "solidcolor", "unknown", "use"]),
            aX = ap(["math", "menclose", "merror", "mfenced", "mfrac", "mglyph", "mi", "mlabeledtr", "mmultiscripts", "mn", "mo", "mover", "mpadded", "mphantom", "mroot", "mrow", "ms", "mspace", "msqrt", "mstyle", "msub", "msup", "msubsup", "mtable", "mtd", "mtext", "mtr", "munder", "munderover", "mprescripts"]),
            aY = ap(["maction", "maligngroup", "malignmark", "mlongdiv", "mscarries", "mscarry", "msgroup", "mstack", "msline", "msrow", "semantics", "annotation", "annotation-xml", "mprescripts", "none"]),
            aZ = ap(["#text"]),
            a$ = ap(["accept", "action", "align", "alt", "autocapitalize", "autocomplete", "autopictureinpicture", "autoplay", "background", "bgcolor", "border", "capture", "cellpadding", "cellspacing", "checked", "cite", "class", "clear", "color", "cols", "colspan", "command", "commandfor", "controls", "controlslist", "coords", "crossorigin", "datetime", "decoding", "default", "dir", "disabled", "disablepictureinpicture", "disableremoteplayback", "download", "draggable", "enctype", "enterkeyhint", "exportparts", "face", "for", "headers", "height", "hidden", "high", "href", "hreflang", "id", "inert", "inputmode", "integrity", "ismap", "kind", "label", "lang", "list", "loading", "loop", "low", "max", "maxlength", "media", "method", "min", "minlength", "multiple", "muted", "name", "nonce", "noshade", "novalidate", "nowrap", "open", "optimum", "part", "pattern", "placeholder", "playsinline", "popover", "popovertarget", "popovertargetaction", "poster", "preload", "pubdate", "radiogroup", "readonly", "rel", "required", "rev", "reversed", "role", "rows", "rowspan", "spellcheck", "scope", "selected", "shape", "size", "sizes", "slot", "span", "srclang", "start", "src", "srcset", "step", "style", "summary", "tabindex", "title", "translate", "type", "usemap", "valign", "value", "width", "wrap", "xmlns"]),
            a_ = ap(["accent-height", "accumulate", "additive", "alignment-baseline", "amplitude", "ascent", "attributename", "attributetype", "azimuth", "basefrequency", "baseline-shift", "begin", "bias", "by", "class", "clip", "clippathunits", "clip-path", "clip-rule", "color", "color-interpolation", "color-interpolation-filters", "color-profile", "color-rendering", "cx", "cy", "d", "dx", "dy", "diffuseconstant", "direction", "display", "divisor", "dur", "edgemode", "elevation", "end", "exponent", "fill", "fill-opacity", "fill-rule", "filter", "filterunits", "flood-color", "flood-opacity", "font-family", "font-size", "font-size-adjust", "font-stretch", "font-style", "font-variant", "font-weight", "fx", "fy", "g1", "g2", "glyph-name", "glyphref", "gradientunits", "gradienttransform", "height", "href", "id", "image-rendering", "in", "in2", "intercept", "k", "k1", "k2", "k3", "k4", "kerning", "keypoints", "keysplines", "keytimes", "lang", "lengthadjust", "letter-spacing", "kernelmatrix", "kernelunitlength", "lighting-color", "local", "marker-end", "marker-mid", "marker-start", "markerheight", "markerunits", "markerwidth", "maskcontentunits", "maskunits", "max", "mask", "mask-type", "media", "method", "mode", "min", "name", "numoctaves", "offset", "operator", "opacity", "order", "orient", "orientation", "origin", "overflow", "paint-order", "path", "pathlength", "patterncontentunits", "patterntransform", "patternunits", "points", "preservealpha", "preserveaspectratio", "primitiveunits", "r", "rx", "ry", "radius", "refx", "refy", "repeatcount", "repeatdur", "restart", "result", "rotate", "scale", "seed", "shape-rendering", "slope", "specularconstant", "specularexponent", "spreadmethod", "startoffset", "stddeviation", "stitchtiles", "stop-color", "stop-opacity", "stroke-dasharray", "stroke-dashoffset", "stroke-linecap", "stroke-linejoin", "stroke-miterlimit", "stroke-opacity", "stroke", "stroke-width", "style", "surfacescale", "systemlanguage", "tabindex", "tablevalues", "targetx", "targety", "transform", "transform-origin", "text-anchor", "text-decoration", "text-rendering", "textlength", "type", "u1", "u2", "unicode", "values", "viewbox", "visibility", "version", "vert-adv-y", "vert-origin-x", "vert-origin-y", "width", "word-spacing", "wrap", "writing-mode", "xchannelselector", "ychannelselector", "x", "x1", "x2", "xmlns", "y", "y1", "y2", "z", "zoomandpan"]),
            a0 = ap(["accent", "accentunder", "align", "bevelled", "close", "columnalign", "columnlines", "columnspacing", "columnspan", "denomalign", "depth", "dir", "display", "displaystyle", "encoding", "fence", "frame", "height", "href", "id", "largeop", "length", "linethickness", "lquote", "lspace", "mathbackground", "mathcolor", "mathsize", "mathvariant", "maxsize", "minsize", "movablelimits", "notation", "numalign", "open", "rowalign", "rowlines", "rowspacing", "rowspan", "rspace", "rquote", "scriptlevel", "scriptminsize", "scriptsizemultiplier", "selection", "separator", "separators", "stretchy", "subscriptshift", "supscriptshift", "symmetric", "voffset", "width", "xmlns"]),
            a1 = ap(["xlink:href", "xml:id", "xlink:title", "xml:space", "xmlns:xlink"]),
            a2 = aq(/{{[\w\W]*|^[\w\W]*}}/g),
            a3 = aq(/<%[\w\W]*|^[\w\W]*%>/g),
            a4 = aq(/\${[\w\W]*/g),
            a5 = aq(/^data-[\-\w.\u00B7-\uFFFF]+$/),
            a6 = aq(/^aria-[\-\w]+$/),
            a7 = aq(/^(?:(?:(?:f|ht)tps?|mailto|tel|callto|sms|cid|xmpp|matrix):|[^a-z]|[a-z+.\-]+(?:[^a-z+.\-:]|$))/i),
            a8 = aq(/^(?:\w+script|data):/i),
            a9 = aq(/[\u0000-\u0020\u00A0\u1680\u180E\u2000-\u2029\u205F\u3000]/g),
            ba = aq(/^html$/i),
            bb = aq(/^[a-z][.\w]*(-[.\w]+)+$/i),
            bc = function(a, b) {
                if ("object" != typeof a || "function" != typeof a.createPolicy) return null;
                let c = null,
                    d = "data-tt-policy-suffix";
                b && b.hasAttribute(d) && (c = b.getAttribute(d));
                let e = "dompurify" + (c ? "#" + c : "");
                try {
                    return a.createPolicy(e, {
                        createHTML: a => a,
                        createScriptURL: a => a
                    })
                } catch (a) {
                    return console.warn("TrustedTypes policy " + e + " could not be created."), null
                }
            },
            bd = function() {
                return {
                    afterSanitizeAttributes: [],
                    afterSanitizeElements: [],
                    afterSanitizeShadowDOM: [],
                    beforeSanitizeAttributes: [],
                    beforeSanitizeElements: [],
                    beforeSanitizeShadowDOM: [],
                    uponSanitizeAttribute: [],
                    uponSanitizeElement: [],
                    uponSanitizeShadowNode: []
                }
            };
        var be = function a() {
            let b, c = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "u" < typeof window ? null : window,
                d = b => a(b);
            if (d.version = "3.4.5", d.removed = [], !c || !c.document || 9 !== c.document.nodeType || !c.Element) return d.isSupported = !1, d;
            let e = c.document,
                f = e,
                g = f.currentScript,
                h = c.DocumentFragment,
                i = c.HTMLTemplateElement,
                j = c.Node,
                k = c.Element,
                l = c.NodeFilter,
                m = c.NamedNodeMap,
                n = void 0 === m ? c.NamedNodeMap || c.MozNamedAttrMap : m,
                o = c.HTMLFormElement,
                p = c.DOMParser,
                q = c.trustedTypes,
                r = k.prototype,
                s = aS(r, "cloneNode"),
                t = aS(r, "remove"),
                u = aS(r, "nextSibling"),
                v = aS(r, "childNodes"),
                w = aS(r, "parentNode"),
                x = j && j.prototype ? aS(j.prototype, "nodeType") : null;
            if ("function" == typeof i) {
                let a = e.createElement("template");
                a.content && a.content.ownerDocument && (e = a.content.ownerDocument)
            }
            let y = "",
                z = e,
                A = z.implementation,
                B = z.createNodeIterator,
                C = z.createDocumentFragment,
                D = z.getElementsByTagName,
                E = f.importNode,
                F = bd();
            d.isSupported = "function" == typeof ak && "function" == typeof w && A && void 0 !== A.createHTMLDocument;
            let G = a7,
                H = null,
                I = aQ({}, [...aT, ...aU, ...aV, ...aX, ...aZ]),
                J = null,
                K = aQ({}, [...a$, ...a_, ...a0, ...a1]),
                L = Object.seal(ar(null, {
                    tagNameCheck: {
                        writable: !0,
                        configurable: !1,
                        enumerable: !0,
                        value: null
                    },
                    attributeNameCheck: {
                        writable: !0,
                        configurable: !1,
                        enumerable: !0,
                        value: null
                    },
                    allowCustomizedBuiltInElements: {
                        writable: !0,
                        configurable: !1,
                        enumerable: !0,
                        value: !1
                    }
                })),
                M = null,
                N = null,
                O = Object.seal(ar(null, {
                    tagCheck: {
                        writable: !0,
                        configurable: !1,
                        enumerable: !0,
                        value: null
                    },
                    attributeCheck: {
                        writable: !0,
                        configurable: !1,
                        enumerable: !0,
                        value: null
                    }
                })),
                P = !0,
                Q = !0,
                R = !1,
                S = !0,
                T = !1,
                U = !0,
                V = !1,
                W = !1,
                X = !1,
                Y = !1,
                Z = !1,
                $ = !1,
                _ = !0,
                aa = !1,
                ab = "user-content-",
                ac = !0,
                ad = !1,
                ae = {},
                af = null,
                ag = aQ({}, ["annotation-xml", "audio", "colgroup", "desc", "foreignobject", "head", "iframe", "math", "mi", "mn", "mo", "ms", "mtext", "noembed", "noframes", "noscript", "plaintext", "script", "style", "svg", "template", "thead", "title", "video", "xmp"]),
                ah = null,
                ai = aQ({}, ["audio", "video", "img", "source", "image", "track"]),
                aj = null,
                al = aQ({}, ["alt", "class", "for", "id", "label", "name", "pattern", "placeholder", "role", "summary", "title", "value", "style", "xmlns"]),
                am = "http://www.w3.org/1998/Math/MathML",
                an = "http://www.w3.org/2000/svg",
                ao = "http://www.w3.org/1999/xhtml",
                aq = ao,
                as = !1,
                at = null,
                au = aQ({}, [am, an, ao], aC),
                aP = aQ({}, ["mi", "mo", "mn", "ms", "mtext"]),
                be = aQ({}, ["annotation-xml"]),
                bf = aQ({}, ["title", "style", "font", "a", "script"]),
                bg = null,
                bh = ["application/xhtml+xml", "text/html"],
                bi = null,
                bj = null,
                bk = e.createElement("form"),
                bl = function(a) {
                    return a instanceof RegExp || a instanceof Function
                },
                bm = function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    if (bj && bj === a) return;
                    a && "object" == typeof a || (a = {}), a = aR(a), bi = "application/xhtml+xml" === (bg = -1 === bh.indexOf(a.PARSER_MEDIA_TYPE) ? "text/html" : a.PARSER_MEDIA_TYPE) ? aC : aB, H = aL(a, "ALLOWED_TAGS") && aA(a.ALLOWED_TAGS) ? aQ({}, a.ALLOWED_TAGS, bi) : I, J = aL(a, "ALLOWED_ATTR") && aA(a.ALLOWED_ATTR) ? aQ({}, a.ALLOWED_ATTR, bi) : K, at = aL(a, "ALLOWED_NAMESPACES") && aA(a.ALLOWED_NAMESPACES) ? aQ({}, a.ALLOWED_NAMESPACES, aC) : au, aj = aL(a, "ADD_URI_SAFE_ATTR") && aA(a.ADD_URI_SAFE_ATTR) ? aQ(aR(al), a.ADD_URI_SAFE_ATTR, bi) : al, ah = aL(a, "ADD_DATA_URI_TAGS") && aA(a.ADD_DATA_URI_TAGS) ? aQ(aR(ai), a.ADD_DATA_URI_TAGS, bi) : ai, af = aL(a, "FORBID_CONTENTS") && aA(a.FORBID_CONTENTS) ? aQ({}, a.FORBID_CONTENTS, bi) : ag, M = aL(a, "FORBID_TAGS") && aA(a.FORBID_TAGS) ? aQ({}, a.FORBID_TAGS, bi) : aR({}), N = aL(a, "FORBID_ATTR") && aA(a.FORBID_ATTR) ? aQ({}, a.FORBID_ATTR, bi) : aR({}), ae = !!aL(a, "USE_PROFILES") && (a.USE_PROFILES && "object" == typeof a.USE_PROFILES ? aR(a.USE_PROFILES) : a.USE_PROFILES), P = !1 !== a.ALLOW_ARIA_ATTR, Q = !1 !== a.ALLOW_DATA_ATTR, R = a.ALLOW_UNKNOWN_PROTOCOLS || !1, S = !1 !== a.ALLOW_SELF_CLOSE_IN_ATTR, T = a.SAFE_FOR_TEMPLATES || !1, U = !1 !== a.SAFE_FOR_XML, V = a.WHOLE_DOCUMENT || !1, Y = a.RETURN_DOM || !1, Z = a.RETURN_DOM_FRAGMENT || !1, $ = a.RETURN_TRUSTED_TYPE || !1, X = a.FORCE_BODY || !1, _ = !1 !== a.SANITIZE_DOM, aa = a.SANITIZE_NAMED_PROPS || !1, ac = !1 !== a.KEEP_CONTENT, ad = a.IN_PLACE || !1, G = ! function(a) {
                        try {
                            return aN(a, ""), !0
                        } catch (a) {
                            return !1
                        }
                    }(a.ALLOWED_URI_REGEXP) ? a7 : a.ALLOWED_URI_REGEXP, aq = "string" == typeof a.NAMESPACE ? a.NAMESPACE : ao, aP = aL(a, "MATHML_TEXT_INTEGRATION_POINTS") && a.MATHML_TEXT_INTEGRATION_POINTS && "object" == typeof a.MATHML_TEXT_INTEGRATION_POINTS ? aR(a.MATHML_TEXT_INTEGRATION_POINTS) : aQ({}, ["mi", "mo", "mn", "ms", "mtext"]), be = aL(a, "HTML_INTEGRATION_POINTS") && a.HTML_INTEGRATION_POINTS && "object" == typeof a.HTML_INTEGRATION_POINTS ? aR(a.HTML_INTEGRATION_POINTS) : aQ({}, ["annotation-xml"]);
                    let c = aL(a, "CUSTOM_ELEMENT_HANDLING") && a.CUSTOM_ELEMENT_HANDLING && "object" == typeof a.CUSTOM_ELEMENT_HANDLING ? aR(a.CUSTOM_ELEMENT_HANDLING) : ar(null);
                    if (L = ar(null), aL(c, "tagNameCheck") && bl(c.tagNameCheck) && (L.tagNameCheck = c.tagNameCheck), aL(c, "attributeNameCheck") && bl(c.attributeNameCheck) && (L.attributeNameCheck = c.attributeNameCheck), aL(c, "allowCustomizedBuiltInElements") && "boolean" == typeof c.allowCustomizedBuiltInElements && (L.allowCustomizedBuiltInElements = c.allowCustomizedBuiltInElements), T && (Q = !1), Z && (Y = !0), ae && (H = aQ({}, aZ), J = ar(null), !0 === ae.html && (aQ(H, aT), aQ(J, a$)), !0 === ae.svg && (aQ(H, aU), aQ(J, a_), aQ(J, a1)), !0 === ae.svgFilters && (aQ(H, aV), aQ(J, a_), aQ(J, a1)), !0 === ae.mathMl && (aQ(H, aX), aQ(J, a0), aQ(J, a1))), O.tagCheck = null, O.attributeCheck = null, aL(a, "ADD_TAGS") && ("function" == typeof a.ADD_TAGS ? O.tagCheck = a.ADD_TAGS : aA(a.ADD_TAGS) && (H === I && (H = aR(H)), aQ(H, a.ADD_TAGS, bi))), aL(a, "ADD_ATTR") && ("function" == typeof a.ADD_ATTR ? O.attributeCheck = a.ADD_ATTR : aA(a.ADD_ATTR) && (J === K && (J = aR(J)), aQ(J, a.ADD_ATTR, bi))), aL(a, "ADD_URI_SAFE_ATTR") && aA(a.ADD_URI_SAFE_ATTR) && aQ(aj, a.ADD_URI_SAFE_ATTR, bi), aL(a, "FORBID_CONTENTS") && aA(a.FORBID_CONTENTS) && (af === ag && (af = aR(af)), aQ(af, a.FORBID_CONTENTS, bi)), aL(a, "ADD_FORBID_CONTENTS") && aA(a.ADD_FORBID_CONTENTS) && (af === ag && (af = aR(af)), aQ(af, a.ADD_FORBID_CONTENTS, bi)), ac && (H["#text"] = !0), V && aQ(H, ["html", "head", "body"]), H.table && (aQ(H, ["tbody"]), delete M.tbody), a.TRUSTED_TYPES_POLICY) {
                        if ("function" != typeof a.TRUSTED_TYPES_POLICY.createHTML) throw aO('TRUSTED_TYPES_POLICY configuration option must provide a "createHTML" hook.');
                        if ("function" != typeof a.TRUSTED_TYPES_POLICY.createScriptURL) throw aO('TRUSTED_TYPES_POLICY configuration option must provide a "createScriptURL" hook.');
                        y = (b = a.TRUSTED_TYPES_POLICY).createHTML("")
                    } else void 0 === b && (b = bc(q, g)), null !== b && "string" == typeof y && (y = b.createHTML(""));
                    ap && ap(a), bj = a
                },
                bn = aQ({}, [...aU, ...aV, ...aW]),
                bo = aQ({}, [...aX, ...aY]),
                bp = function(a) {
                    let b = w(a);
                    b && b.tagName || (b = {
                        namespaceURI: aq,
                        tagName: "template"
                    });
                    let c = aB(a.tagName),
                        d = aB(b.tagName);
                    return !!at[a.namespaceURI] && (a.namespaceURI === an ? b.namespaceURI === ao ? "svg" === c : b.namespaceURI === am ? "svg" === c && ("annotation-xml" === d || aP[d]) : !!bn[c] : a.namespaceURI === am ? b.namespaceURI === ao ? "math" === c : b.namespaceURI === an ? "math" === c && be[d] : !!bo[c] : a.namespaceURI === ao ? (b.namespaceURI !== an || !!be[d]) && (b.namespaceURI !== am || !!aP[d]) && !bo[c] && (bf[c] || !bn[c]) : "application/xhtml+xml" === bg && !!at[a.namespaceURI])
                },
                bq = function(a) {
                    ay(d.removed, {
                        element: a
                    });
                    try {
                        w(a).removeChild(a)
                    } catch (b) {
                        t(a)
                    }
                },
                br = function(a, b) {
                    try {
                        ay(d.removed, {
                            attribute: b.getAttributeNode(a),
                            from: b
                        })
                    } catch (a) {
                        ay(d.removed, {
                            attribute: null,
                            from: b
                        })
                    }
                    if (b.removeAttribute(a), "is" === a)
                        if (Y || Z) try {
                            bq(b)
                        } catch (a) {} else try {
                            b.setAttribute(a, "")
                        } catch (a) {}
                },
                bs = function(a) {
                    let c = null,
                        d = null;
                    if (X) a = "<remove></remove>" + a;
                    else {
                        let b = aD(a, /^[\r\n\t ]+/);
                        d = b && b[0]
                    }
                    "application/xhtml+xml" === bg && aq === ao && (a = '<html xmlns="http://www.w3.org/1999/xhtml"><head></head><body>' + a + "</body></html>");
                    let f = b ? b.createHTML(a) : a;
                    if (aq === ao) try {
                        c = new p().parseFromString(f, bg)
                    } catch (a) {}
                    if (!c || !c.documentElement) {
                        c = A.createDocument(aq, "template", null);
                        try {
                            c.documentElement.innerHTML = as ? y : f
                        } catch (a) {}
                    }
                    let g = c.body || c.documentElement;
                    return (a && d && g.insertBefore(e.createTextNode(d), g.childNodes[0] || null), aq === ao) ? D.call(c, V ? "html" : "body")[0] : V ? c.documentElement : g
                },
                bt = function(a) {
                    return B.call(a.ownerDocument || a, a, l.SHOW_ELEMENT | l.SHOW_COMMENT | l.SHOW_TEXT | l.SHOW_PROCESSING_INSTRUCTION | l.SHOW_CDATA_SECTION, null)
                },
                bu = function(a) {
                    a.normalize();
                    let b = B.call(a.ownerDocument || a, a, l.SHOW_TEXT | l.SHOW_COMMENT | l.SHOW_CDATA_SECTION | l.SHOW_PROCESSING_INSTRUCTION, null),
                        c = b.nextNode();
                    for (; c;) {
                        let a = c.data;
                        av([a2, a3, a4], b => {
                            a = aE(a, b, " ")
                        }), c.data = a, c = b.nextNode()
                    }
                },
                bv = function(a) {
                    return a instanceof o && ("string" != typeof a.nodeName || "string" != typeof a.textContent || "function" != typeof a.removeChild || !(a.attributes instanceof n) || "function" != typeof a.removeAttribute || "function" != typeof a.setAttribute || "string" != typeof a.namespaceURI || "function" != typeof a.insertBefore || "function" != typeof a.hasChildNodes)
                },
                bw = function(a) {
                    if (!x || "object" != typeof a || null === a) return !1;
                    try {
                        return "number" == typeof x(a)
                    } catch (a) {
                        return !1
                    }
                };

            function bx(a, b, c) {
                av(a, a => {
                    a.call(d, b, c, bj)
                })
            }
            let by = function(a) {
                    let b = null;
                    if (bx(F.beforeSanitizeElements, a, null), bv(a)) return bq(a), !0;
                    let c = bi(a.nodeName);
                    if (bx(F.uponSanitizeElement, a, {
                            tagName: c,
                            allowedTags: H
                        }), U && a.hasChildNodes() && !bw(a.firstElementChild) && aN(/<[/\w!]/g, a.innerHTML) && aN(/<[/\w!]/g, a.textContent) || U && a.namespaceURI === ao && "style" === c && bw(a.firstElementChild) || 7 === a.nodeType || U && 8 === a.nodeType && aN(/<[/\w]/g, a.data)) return bq(a), !0;
                    if (M[c] || !(O.tagCheck instanceof Function && O.tagCheck(c)) && !H[c]) {
                        if (!M[c] && bB(c) && (L.tagNameCheck instanceof RegExp && aN(L.tagNameCheck, c) || L.tagNameCheck instanceof Function && L.tagNameCheck(c))) return !1;
                        if (ac && !af[c]) {
                            let b = w(a) || a.parentNode,
                                c = v(a) || a.childNodes;
                            if (c && b) {
                                let d = c.length;
                                for (let e = d - 1; e >= 0; --e) {
                                    let d = s(c[e], !0);
                                    b.insertBefore(d, u(a))
                                }
                            }
                        }
                        return bq(a), !0
                    }
                    return a instanceof k && !bp(a) || ("noscript" === c || "noembed" === c || "noframes" === c) && aN(/<\/no(script|embed|frames)/i, a.innerHTML) ? (bq(a), !0) : (T && 3 === a.nodeType && (b = a.textContent, av([a2, a3, a4], a => {
                        b = aE(b, a, " ")
                    }), a.textContent !== b && (ay(d.removed, {
                        element: a.cloneNode()
                    }), a.textContent = b)), bx(F.afterSanitizeElements, a, null), !1)
                },
                bz = function(a, b, c) {
                    if (N[b] || _ && ("id" === b || "name" === b) && (c in e || c in bk)) return !1;
                    let d = J[b] || O.attributeCheck instanceof Function && O.attributeCheck(b, a);
                    if (Q && !N[b] && aN(a5, b));
                    else if (P && aN(a6, b));
                    else if (!d || N[b]) {
                        if (!(bB(a) && (L.tagNameCheck instanceof RegExp && aN(L.tagNameCheck, a) || L.tagNameCheck instanceof Function && L.tagNameCheck(a)) && (L.attributeNameCheck instanceof RegExp && aN(L.attributeNameCheck, b) || L.attributeNameCheck instanceof Function && L.attributeNameCheck(b, a)) || "is" === b && L.allowCustomizedBuiltInElements && (L.tagNameCheck instanceof RegExp && aN(L.tagNameCheck, c) || L.tagNameCheck instanceof Function && L.tagNameCheck(c)))) return !1
                    } else if (aj[b]);
                    else if (aN(G, aE(c, a9, "")));
                    else if (("src" === b || "xlink:href" === b || "href" === b) && "script" !== a && 0 === aF(c, "data:") && ah[a]);
                    else if (R && !aN(a8, aE(c, a9, "")));
                    else if (c) return !1;
                    return !0
                },
                bA = aQ({}, ["annotation-xml", "color-profile", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "missing-glyph"]),
                bB = function(a) {
                    return !bA[aB(a)] && aN(bb, a)
                },
                bC = function(a) {
                    bx(F.beforeSanitizeAttributes, a, null);
                    let c = a.attributes;
                    if (!c || bv(a)) return;
                    let e = {
                            attrName: "",
                            attrValue: "",
                            keepAttr: !0,
                            allowedAttributes: J,
                            forceKeepAttr: void 0
                        },
                        f = c.length;
                    for (; f--;) {
                        let g = c[f],
                            h = g.name,
                            i = g.namespaceURI,
                            j = g.value,
                            k = bi(h),
                            l = "value" === h ? j : aG(j);
                        if (e.attrName = k, e.attrValue = l, e.keepAttr = !0, e.forceKeepAttr = void 0, bx(F.uponSanitizeAttribute, a, e), l = e.attrValue, aa && ("id" === k || "name" === k) && 0 !== aF(l, ab) && (br(h, a), l = ab + l), U && aN(/((--!?|])>)|<\/(style|script|title|xmp|textarea|noscript|iframe|noembed|noframes)/i, l) || "attributename" === k && aD(l, "href")) {
                            br(h, a);
                            continue
                        }
                        if (e.forceKeepAttr) continue;
                        if (!e.keepAttr || !S && aN(/\/>/i, l)) {
                            br(h, a);
                            continue
                        }
                        T && av([a2, a3, a4], a => {
                            l = aE(l, a, " ")
                        });
                        let m = bi(a.nodeName);
                        if (!bz(m, k, l)) {
                            br(h, a);
                            continue
                        }
                        if (b && "object" == typeof q && "function" == typeof q.getAttributeType)
                            if (i);
                            else switch (q.getAttributeType(m, k)) {
                                case "TrustedHTML":
                                    l = b.createHTML(l);
                                    break;
                                case "TrustedScriptURL":
                                    l = b.createScriptURL(l)
                            }
                        if (l !== j) try {
                            i ? a.setAttributeNS(i, h, l) : a.setAttribute(h, l), bv(a) ? bq(a) : ax(d.removed)
                        } catch (b) {
                            br(h, a)
                        }
                    }
                    bx(F.afterSanitizeAttributes, a, null)
                },
                bD = function(a) {
                    let b = null,
                        c = bt(a);
                    for (bx(F.beforeSanitizeShadowDOM, a, null); b = c.nextNode();) bx(F.uponSanitizeShadowNode, b, null), by(b), bC(b), b.content instanceof h && bD(b.content);
                    bx(F.afterSanitizeShadowDOM, a, null)
                },
                bE = function(a) {
                    if (1 === a.nodeType && a.shadowRoot instanceof h) {
                        let b = a.shadowRoot;
                        bE(b), bD(b)
                    }
                    let b = a.childNodes;
                    if (!b) return;
                    let c = [];
                    for (let a of (av(b, a => {
                            ay(c, a)
                        }), c)) bE(a)
                };
            return d.sanitize = function(a) {
                let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    e = null,
                    g = null,
                    i = null,
                    j = null;
                if ((as = !a) && (a = "<!-->"), "string" != typeof a && !bw(a) && "string" != typeof(a = function(a) {
                        switch (typeof a) {
                            case "string":
                                return a;
                            case "number":
                                return aH(a);
                            case "boolean":
                                return aI(a);
                            case "bigint":
                                return aJ ? aJ(a) : "0";
                            case "symbol":
                                return aK ? aK(a) : "Symbol()";
                            case "undefined":
                            default:
                                return aM(a);
                            case "function":
                            case "object": {
                                if (null === a) return aM(a);
                                let b = aS(a, "toString");
                                if ("function" == typeof b) {
                                    let c = b(a);
                                    return "string" == typeof c ? c : aM(c)
                                }
                                return aM(a)
                            }
                        }
                    }(a))) throw aO("dirty is not a string, aborting");
                if (!d.isSupported) return a;
                if (W || bm(c), d.removed = [], "string" == typeof a && (ad = !1), ad) {
                    let b = a.nodeName;
                    if ("string" == typeof b) {
                        let a = bi(b);
                        if (!H[a] || M[a]) throw aO("root node is forbidden and cannot be sanitized in-place")
                    }
                    bE(a)
                } else if (bw(a)) 1 === (g = (e = bs("<!---->")).ownerDocument.importNode(a, !0)).nodeType && "BODY" === g.nodeName || "HTML" === g.nodeName ? e = g : e.appendChild(g), bE(g);
                else {
                    if (!Y && !T && !V && -1 === a.indexOf("<")) return b && $ ? b.createHTML(a) : a;
                    if (!(e = bs(a))) return Y ? null : $ ? y : ""
                }
                e && X && bq(e.firstChild);
                let k = bt(ad ? a : e);
                for (; i = k.nextNode();) by(i), bC(i), i.content instanceof h && bD(i.content);
                if (ad) return T && bu(a), a;
                if (Y) {
                    if (T && bu(e), Z)
                        for (j = C.call(e.ownerDocument); e.firstChild;) j.appendChild(e.firstChild);
                    else j = e;
                    return (J.shadowroot || J.shadowrootmode) && (j = E.call(f, j, !0)), j
                }
                let l = V ? e.outerHTML : e.innerHTML;
                return V && H["!doctype"] && e.ownerDocument && e.ownerDocument.doctype && e.ownerDocument.doctype.name && aN(ba, e.ownerDocument.doctype.name) && (l = "<!DOCTYPE " + e.ownerDocument.doctype.name + ">\n" + l), T && av([a2, a3, a4], a => {
                    l = aE(l, a, " ")
                }), b && $ ? b.createHTML(l) : l
            }, d.setConfig = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                bm(a), W = !0
            }, d.clearConfig = function() {
                bj = null, W = !1
            }, d.isValidAttribute = function(a, b, c) {
                return bj || bm({}), bz(bi(a), bi(b), c)
            }, d.addHook = function(a, b) {
                "function" == typeof b && ay(F[a], b)
            }, d.removeHook = function(a, b) {
                if (void 0 !== b) {
                    let c = aw(F[a], b);
                    return -1 === c ? void 0 : az(F[a], c, 1)[0]
                }
                return ax(F[a])
            }, d.removeHooks = function(a) {
                F[a] = []
            }, d.removeAllHooks = function() {
                F = bd()
            }, d
        }();
        a.s(["f", 0, be], 372617);
        var bf, bg, bh, bi, bj, bk, bl, bm, bn, bo, bp, bq = a.i(128252),
            br = a.i(80338),
            bs = ((bg = bs || {}).Common = "CreatorDocumentation.Common", bg.APIReference = "CreatorDocumentation.APIReference", bg.Navigation = "CreatorDocumentation.Navigation", bg.Search = "CreatorDocumentation.Search", bg);

        function bt(a) {
            return new M.f({
                eventBaseUrl: "https://ecsv2.".concat(a),
                product: "CreatorDashboard",
                sessionProductGroup: "CreatorHub"
            })
        }
        let bu = [];
        for (let a = 0; a < 256; ++a) bu.push((a + 256).toString(16).slice(1));
        let bv = new Uint8Array(16);

        function bw(a, b, c) {
            return crypto.randomUUID ? crypto.randomUUID() : function(a) {
                var b, c, d;
                let e = null != (b = null != (c = (a = a || {}).random) ? c : null == (d = a.rng) ? void 0 : d.call(a)) ? b : crypto.getRandomValues(bv);
                if (e.length < 16) throw Error("Random bytes length must be >= 16");
                return e[6] = 15 & e[6] | 64, e[8] = 63 & e[8] | 128,
                    function(a) {
                        let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                        return (bu[a[b + 0]] + bu[a[b + 1]] + bu[a[b + 2]] + bu[a[b + 3]] + "-" + bu[a[b + 4]] + bu[a[b + 5]] + "-" + bu[a[b + 6]] + bu[a[b + 7]] + "-" + bu[a[b + 8]] + bu[a[b + 9]] + "-" + bu[a[b + 10]] + bu[a[b + 11]] + bu[a[b + 12]] + bu[a[b + 13]] + bu[a[b + 14]] + bu[a[b + 15]]).toLowerCase()
                    }(e)
            }(a)
        }
        let bx = {
            click: "logClickEvent",
            impression: "logImpressionEvent",
            hover: "logHoverEvent"
        };

        function by(a, b) {
            console.warn("[@rbx/barista-telemetry] ".concat(a.name, ": ").concat(b, " (").concat(a.definedIn, ")"))
        }

        function bz() {
            try {
                return !1
            } catch (a) {
                return !1
            }
        }
        let bA = {
            searchQueryEnded: {
                name: "DocsSearch_QueryEnded",
                kind: "impression",
                definedIn: "namespaces/creator-knowledge/search-quality.yml",
                params: {
                    searchSessionId: {
                        type: "string"
                    },
                    searchTaskId: {
                        type: "string"
                    },
                    currentProduct: {
                        type: "string"
                    },
                    locale: {
                        type: "string"
                    },
                    refPageUrl: {
                        type: "string"
                    },
                    searchVersion: {
                        type: "integer"
                    },
                    queryId: {
                        type: "string"
                    },
                    queryIndex: {
                        type: "integer",
                        optional: !0
                    },
                    isFirstQuery: {
                        type: "boolean"
                    },
                    previousQueryId: {
                        type: "string",
                        optional: !0
                    },
                    relationToPrevious: {
                        type: "enum",
                        values: ["first", "sameQuery", "extended", "edited", "rewritten", "filterChanged"]
                    },
                    query: {
                        type: "string"
                    },
                    queryNormalized: {
                        type: "string"
                    },
                    queryLength: {
                        type: "integer"
                    },
                    queryWordCount: {
                        type: "integer"
                    },
                    queryLengthBucket: {
                        type: "enum",
                        values: ["1to3", "4to10", "11to25", "26plus"]
                    },
                    querySource: {
                        type: "enum",
                        values: ["typed", "recommendation"]
                    },
                    typeFilter: {
                        type: "string"
                    },
                    isSemantic: {
                        type: "boolean"
                    },
                    numResults: {
                        type: "integer"
                    },
                    numStoreResults: {
                        type: "integer"
                    },
                    resultState: {
                        type: "enum",
                        values: ["none", "some"]
                    },
                    resultUrls: {
                        type: "list",
                        separator: "|"
                    },
                    settled: {
                        type: "boolean"
                    },
                    dwellMs: {
                        type: "duration",
                        unit: "ms"
                    },
                    selectionCount: {
                        type: "integer"
                    },
                    hasSelection: {
                        type: "boolean"
                    },
                    hasResultSelection: {
                        type: "boolean"
                    },
                    sectionsShown: {
                        type: "enum",
                        optional: !0,
                        values: ["none", "hub", "learn", "store", "hubLearn", "hubStore", "learnStore", "all"]
                    },
                    lastSelectionSection: {
                        type: "enum",
                        optional: !0,
                        values: ["hub", "learn", "store", "askAssistant"]
                    },
                    firstSelectionTarget: {
                        type: "enum",
                        optional: !0,
                        values: ["result", "storeResult", "searchInStore", "storeCategoryTile", "askAssistant"]
                    },
                    firstSelectionPosition: {
                        type: "integer",
                        optional: !0
                    },
                    firstSelectionPositionBucket: {
                        type: "enum",
                        optional: !0,
                        values: ["1", "2", "3", "4to5", "6to10", "11plus"]
                    },
                    msToFirstSelection: {
                        type: "duration",
                        optional: !0,
                        unit: "ms"
                    },
                    endReason: {
                        type: "enum",
                        values: ["extended", "edited", "rewritten", "filterChanged", "cleared", "closed", "pageHidden"]
                    }
                }
            },
            searchSessionEnded: {
                name: "DocsSearch_SessionEnded",
                kind: "impression",
                definedIn: "namespaces/creator-knowledge/search-quality.yml",
                params: {
                    searchSessionId: {
                        type: "string"
                    },
                    searchTaskId: {
                        type: "string"
                    },
                    currentProduct: {
                        type: "string"
                    },
                    locale: {
                        type: "string"
                    },
                    refPageUrl: {
                        type: "string"
                    },
                    searchVersion: {
                        type: "integer"
                    },
                    openInteraction: {
                        type: "enum",
                        optional: !0,
                        values: ["landingSearchButton", "shortcut", "navSearchIcon"]
                    },
                    closeInteraction: {
                        type: "enum",
                        optional: !0,
                        values: ["kbEscape", "modalClickOut", "searchCompleted", "shortcut"]
                    },
                    outcome: {
                        type: "enum",
                        values: ["success", "assistantHandoff", "nullStateSelection", "dismissed", "pageHidden", "empty"]
                    },
                    successAt: {
                        type: "enum",
                        values: ["firstQuery", "laterQuery", "none"]
                    },
                    numQueries: {
                        type: "integer"
                    },
                    numQueriesBucket: {
                        type: "enum",
                        values: ["0", "1", "2", "3", "4plus"]
                    },
                    numSelections: {
                        type: "integer"
                    },
                    successQueryIndex: {
                        type: "integer",
                        optional: !0
                    },
                    durationMs: {
                        type: "duration",
                        unit: "ms"
                    },
                    msToSuccess: {
                        type: "duration",
                        optional: !0,
                        unit: "ms"
                    },
                    firstQuery: {
                        type: "string",
                        optional: !0
                    },
                    finalQuery: {
                        type: "string",
                        optional: !0
                    },
                    previousSessionId: {
                        type: "string",
                        optional: !0
                    },
                    msSincePreviousSession: {
                        type: "duration",
                        optional: !0,
                        unit: "ms"
                    },
                    previousSessionOutcome: {
                        type: "enum",
                        optional: !0,
                        values: ["success", "assistantHandoff", "nullStateSelection", "dismissed", "pageHidden", "empty"]
                    },
                    searchedAgainAfter: {
                        type: "enum",
                        values: ["notAfterSuccess", "under10s", "10to30s", "30to60s", "60to120s"]
                    }
                }
            },
            searchResultSelected: {
                name: "DocsSearch_ResultSelected",
                kind: "click",
                definedIn: "namespaces/creator-knowledge/search-quality.yml",
                params: {
                    searchSessionId: {
                        type: "string"
                    },
                    searchTaskId: {
                        type: "string"
                    },
                    currentProduct: {
                        type: "string"
                    },
                    locale: {
                        type: "string"
                    },
                    refPageUrl: {
                        type: "string"
                    },
                    searchVersion: {
                        type: "integer"
                    },
                    selectionId: {
                        type: "string"
                    },
                    queryId: {
                        type: "string",
                        optional: !0
                    },
                    section: {
                        type: "enum",
                        values: ["hub", "learn", "store", "recentlyVisited", "askAssistant"]
                    },
                    target: {
                        type: "enum",
                        values: ["result", "storeResult", "searchInStore", "storeCategoryTile", "askAssistant", "recentlyVisited"]
                    },
                    position: {
                        type: "integer",
                        optional: !0
                    },
                    resultUrl: {
                        type: "string",
                        optional: !0
                    },
                    opensNewTab: {
                        type: "boolean"
                    }
                }
            },
            searchResultReturned: {
                name: "DocsSearch_ResultReturned",
                kind: "impression",
                definedIn: "namespaces/creator-knowledge/search-quality.yml",
                params: {
                    searchSessionId: {
                        type: "string"
                    },
                    searchTaskId: {
                        type: "string"
                    },
                    currentProduct: {
                        type: "string"
                    },
                    locale: {
                        type: "string"
                    },
                    refPageUrl: {
                        type: "string"
                    },
                    searchVersion: {
                        type: "integer"
                    },
                    selectionId: {
                        type: "string"
                    },
                    queryId: {
                        type: "string",
                        optional: !0
                    },
                    section: {
                        type: "enum",
                        values: ["hub", "learn", "store", "recentlyVisited", "askAssistant"]
                    },
                    target: {
                        type: "enum",
                        values: ["result", "storeResult", "searchInStore", "storeCategoryTile", "askAssistant", "recentlyVisited"]
                    },
                    resultUrl: {
                        type: "string",
                        optional: !0
                    },
                    msToReturn: {
                        type: "duration",
                        unit: "ms"
                    },
                    returnBucket: {
                        type: "enum",
                        values: ["under10s", "10to30s", "30to60s"]
                    }
                }
            },
            searchPerformed: {
                name: "DocsSearch_Performed",
                kind: "click",
                definedIn: "namespaces/creator-knowledge/search.yml",
                params: {
                    interaction: {
                        type: "enum",
                        values: ["input"]
                    },
                    query: {
                        type: "string"
                    },
                    locale: {
                        type: "string"
                    },
                    currentProduct: {
                        type: "string"
                    },
                    refPageUrl: {
                        type: "string"
                    },
                    searchSessionId: {
                        type: "string"
                    },
                    typeFilter: {
                        type: "string"
                    },
                    topicFilters: {
                        type: "string"
                    },
                    source: {
                        type: "enum",
                        values: ["search"]
                    },
                    isRecommended: {
                        type: "boolean"
                    },
                    isSemantic: {
                        type: "boolean"
                    },
                    isQueryUnderstandApplied: {
                        type: "boolean",
                        optional: !0
                    },
                    numResults: {
                        type: "integer"
                    },
                    numCategories: {
                        type: "integer"
                    },
                    resultCategories: {
                        type: "list",
                        separator: "|"
                    },
                    resultTitles: {
                        type: "list",
                        separator: "|"
                    },
                    resultUrls: {
                        type: "list",
                        separator: "|"
                    },
                    storeSearchCategories: {
                        type: "list",
                        optional: !0,
                        separator: "|"
                    }
                }
            },
            searchDialogOpened: {
                name: "DocsSearch_DialogOpened",
                kind: "click",
                definedIn: "namespaces/creator-knowledge/search.yml",
                params: {
                    interaction: {
                        type: "enum",
                        optional: !0,
                        values: ["landingSearchButton", "shortcut", "navSearchIcon"]
                    },
                    locale: {
                        type: "string"
                    },
                    currentProduct: {
                        type: "string"
                    },
                    refPageUrl: {
                        type: "string"
                    },
                    searchSessionId: {
                        type: "string"
                    }
                }
            }
        };

        function bB(a, b) {
            return Object.values(a).includes(b)
        }
        let bC = {
                All: "",
                LuaAPI: O.DocumentationContentType.LuaAPI,
                Article: O.DocumentationContentType.Article,
                CloudAPI: O.DocumentationContentType.CloudAPI,
                Video: O.DocumentationContentType.Video,
                DevForum: O.DocumentationContentType.DevForum,
                CreatorHub: "CreatorHub",
                Store: "Store"
            },
            bD = "Learn",
            bE = "Store",
            bF = a => a === bC.CreatorHub ? "Hub" : a === bC.Store ? bE : bD,
            bG = {
                Guide: O.DocumentationSubType.Guide,
                Education: O.DocumentationSubType.Education
            },
            bH = {
                Class: O.DocumentationSubType.Class,
                DataType: O.DocumentationSubType.DataType,
                Enum: O.DocumentationSubType.Enum,
                Global: O.DocumentationSubType.Global,
                Library: O.DocumentationSubType.Library
            },
            bI = {
                CloudApi: O.DocumentationSubType.CloudAPI,
                Legacy: O.DocumentationSubType.Legacy,
                V1: O.DocumentationSubType.V1,
                V2: O.DocumentationSubType.V2,
                Features: O.DocumentationSubType.Features,
                Instruction: "Instruction"
            },
            bJ = {
                Announcements: O.DocumentationSubType.Announcements,
                RobloxStaff: O.DocumentationSubType.RobloxStaff,
                CommunityResources: O.DocumentationSubType.CommunityResources,
                CommunityTutorials: O.DocumentationSubType.CommunityTutorials
            },
            bK = {
                Endpoint: O.DocumentationThirdType.Endpoint,
                API: O.DocumentationThirdType.API,
                Resource: O.DocumentationThirdType.Resource
            },
            bL = {
                Property: O.DocumentationThirdType.Property,
                Event: O.DocumentationThirdType.Event,
                Method: O.DocumentationThirdType.Method,
                Function: O.DocumentationThirdType.Function,
                Callback: O.DocumentationThirdType.Callback,
                Constant: O.DocumentationThirdType.Constant,
                Constructor: O.DocumentationThirdType.Constructor,
                MathOperation: O.DocumentationThirdType.MathOperation,
                EnumItem: O.DocumentationThirdType.EnumItem,
                CodeSample: O.DocumentationThirdType.CodeSample
            };

        function bM(a) {
            return bB(bC, a) ? a : null
        }

        function bN(a) {
            return bB(bG, a) || bB(bH, a) || bB(bI, a) || bB(bJ, a) ? a : null
        }

        function bO(a) {
            return bB(bK, a) || bB(bL, a) ? a : null
        }
        var bP = ((bh = {}).DialogClosed = "DocsSearch_DialogClosed", bh.DialogOpened = "DocsSearch_DialogOpened", bh.Performed = "DocsSearch_Performed", bh.ResultClicked = "DocsSearch_ResultClicked", bh.AskAssistantClicked = "DocsSearch_AskAssistant_Clicked", bh.AskAssistantImpression = "DocsSearch_AskAssistant_Impression", bh.CategoryClicked = "DocsSearch_Category_Clicked", bh.CategoryCleared = "DocsSearch_Category_Cleared", bh.QueryCleared = "DocsSearch_Query_Cleared", bh.RecentlyVisitedClicked = "DocsSearch_RecentlyVisited_Clicked", bh.RecentlyVisitedDeleted = "DocsSearch_RecentlyVisited_Deleted", bh.RecentlyVisitedImpression = "DocsSearch_RecentlyVisited_Impression", bh.RecommendationClicked = "DocsSearch_RecommendedSearch_Clicked", bh.RecommendationImpression = "DocsSearch_RecommendedSearch_Impression", bh.ResultItemImpression = "DocsSearch_ResultItem_Impression", bh.SearchInStoreClicked = "DocsSearch_SearchInStore_Clicked", bh.StoreCategoryTileClicked = "DocsSearch_StoreCategoryTile_Clicked", bh),
            bQ = ((bi = {}).Search = "search", bi.SearchResults = "searchResults", bi),
            bR = ((bj = {}).ClearQueryButton = "clearQueryButton", bj.Click = "click", bj.ClickCategoryPill = "click:categoryPill", bj.ClickCategoryTitle = "click:categoryTitle", bj.ClickWithCtrl = "click:ctrl", bj.ClickWithCmd = "click:cmd", bj.ClickWithShift = "click:shift", bj.ClickMiddle = "click:middle", bj.Input = "input", bj.KeyboardBackspace = "kbBackspace", bj.KeyboardEnter = "kbEnter", bj.KeyboardEnterWithCtrl = "kbEnter:ctrl", bj.KeyboardEnterWithCmd = "kbEnter:cmd", bj.KeyboardEnterCategoryPill = "kbEnter:categoryPill", bj.KeyboardEnterCategoryTitle = "kbEnter:categoryTitle", bj.KeyboardEscape = "kbEscape", bj.ModalClickOut = "modalClickOut", bj.LandingSearchButton = "landingSearchButton", bj.SearchCompleted = "searchCompleted", bj.NavSearchIcon = "navSearchIcon", bj.Shortcut = "shortcut", bj);
        let bS = "rbx.creatorHubSearch.task",
            bT = "rbx.creatorHubSearch.picks",
            bU = "rbxSearchPick",
            bV = ["success", "assistantHandoff", "nullStateSelection", "dismissed", "pageHidden", "empty"],
            bW = {
                maxes: [3, 10, 25],
                labels: ["1to3", "4to10", "11to25", "26plus"]
            },
            bX = {
                maxes: [1, 2, 3, 5, 10],
                labels: ["1", "2", "3", "4to5", "6to10", "11plus"]
            },
            bY = {
                maxes: [0, 1, 2, 3],
                labels: ["0", "1", "2", "3", "4plus"]
            },
            bZ = {
                maxes: [1e4, 3e4, 6e4],
                labels: ["under10s", "10to30s", "30to60s", "60to120s"]
            },
            b$ = {
                maxes: [1e4, 3e4],
                labels: ["under10s", "10to30s", "30to60s"]
            },
            b_ = ["landingSearchButton", "shortcut", "navSearchIcon"],
            b0 = ["kbEscape", "modalClickOut", "searchCompleted", "shortcut"],
            b1 = (a, b) => a.find(a => a === b),
            b2 = a => a.trim().toLowerCase().replaceAll(/\s+/g, " "),
            b3 = (a, b) => {
                if (a.text === b.text) return "filterChanged";
                if (b.text.startsWith(a.text)) return "extended";
                let c = new Set(a.text.split(" ").filter(a => a.length >= 2)),
                    d = b.text.split(" ").some(a => c.has(a)),
                    e = a.text.length >= 3 && b.text.startsWith(a.text.slice(0, 3));
                return d || e ? "edited" : "rewritten"
            },
            b4 = (a, b) => a ? a.text === b.text && a.filter === b.filter ? "sameQuery" : b3(a, b) : "first",
            b5 = a => {
                if (a.storeSearchCategory) return "store";
                let b = bF(a.documentationContentType);
                return "Hub" === b ? "hub" : b === bE ? "store" : "learn"
            },
            b6 = a => {
                if (a) try {
                    let b = new URL(a, window.location.origin);
                    return b.origin === window.location.origin ? b.pathname : void 0
                } catch (a) {
                    return
                }
            },
            b7 = /^\/docs(?=\/|$)/,
            b8 = /^\/[a-z]{2}-[a-z0-9]{2}(?=\/|$)/,
            b9 = a => a.replace(b7, "").replace(b8, "").replace(/\/$/, "") || "/",
            ca = a => {
                let b;
                try {
                    var c;
                    b = JSON.parse(null != (c = window.sessionStorage.getItem(bT)) ? c : "{}")
                } catch (a) {
                    return {}
                }
                let d = {};
                return "object" == typeof b && null !== b && Object.entries(b).forEach(b => {
                    let [c, e] = b;
                    "object" == typeof e && null !== e && "from" in e && "string" == typeof e.from && "at" in e && "number" == typeof e.at && "ids" in e && "object" == typeof e.ids && a - e.at <= 6e4 && (d[c] = e)
                }), d
            },
            cb = a => {
                try {
                    Object.keys(a).length > 0 ? window.sessionStorage.setItem(bT, JSON.stringify(a)) : window.sessionStorage.removeItem(bT)
                } catch (a) {}
            },
            cc = a => {
                if ("object" == typeof a && null !== a && bU in a) {
                    let b = a[bU];
                    return "string" == typeof b ? b : void 0
                }
            },
            cd = cc(window.history.state),
            ce = a => {
                let b = window.history.state,
                    c = Object.fromEntries(Object.entries("object" == typeof b && null !== b ? b : {}).filter(a => {
                        let [b] = a;
                        return b !== bU
                    }));
                try {
                    window.history.replaceState(a ? {
                        ...c,
                        [bU]: a
                    } : c, "")
                } catch (a) {}
            },
            cf = !1,
            cg = (a, b) => {
                var c;
                let {
                    maxes: d,
                    labels: e
                } = b, f = d.findIndex(b => a <= b);
                return null != (c = e[-1 === f ? d.length : f]) ? c : e[0]
            },
            ch = a => void 0 === a ? void 0 : Number(a) + 1,
            ci = a => {
                try {
                    a()
                } catch (a) {
                    (0, N.y)(a)
                }
            };
        class cj {
            attach() {
                let a = a => {
                        var b;
                        let {
                            eventName: c,
                            parameters: d
                        } = a, e = c ? this.handlers[c] : void 0, f = null == d ? void 0 : d.searchSessionId;
                        e && (c === bP.DialogOpened || f === (null == (b = this.session) ? void 0 : b.id)) && ci(() => e(null != d ? d : {}))
                    },
                    b = () => ci(() => this.endSession("pageHidden")),
                    c = a => ci(() => {
                        a.persisted && this.restorable && !this.session && this.openSession(this.restorable), a.persisted && this.checkReturn()
                    }),
                    d = () => ci(() => this.checkReturn());
                !cf && (cf = !0, (() => {
                    var a, b, c;
                    let [d] = null != (a = null == (b = (c = performance).getEntriesByType) ? void 0 : b.call(c, "navigation")) ? a : [];
                    return void 0 !== d && "type" in d && "back_forward" === d.type
                })() && ci(() => this.checkReturn(cd)));
                let e = () => ci(() => this.onVisibilityChange());
                return this.logger.events.on("click", a), window.addEventListener("pagehide", b), window.addEventListener("pageshow", c), window.addEventListener("popstate", d), document.addEventListener("visibilitychange", e), () => {
                    this.logger.events.off("click", a), window.removeEventListener("pagehide", b), window.removeEventListener("pageshow", c), window.removeEventListener("popstate", d), document.removeEventListener("visibilitychange", e)
                }
            }
            showResults(a) {
                ci(() => this.show(a))
            }
            setSearchVersion(a) {
                this.searchVersion = a
            }
            clearQuery() {
                ci(() => this.endQuery("cleared"))
            }
            show(a) {
                var b, c, d;
                let {
                    isError: e,
                    ...f
                } = a, g = this.session, h = b2(f.query), i = "".concat(h, "|").concat(f.typeFilter);
                if (!g || !h) return;
                let j = !0 === e && 0 === f.results.length;
                if ((null == (b = g.active) ? void 0 : b.key) === i) {
                    j || (g.active.results = f.results, g.active.isSemantic = null != (d = f.isSemantic) ? d : g.active.isSemantic);
                    return
                }
                let k = Date.now(),
                    {
                        active: l
                    } = g,
                    m = {
                        text: h,
                        filter: f.typeFilter
                    };
                if (l && !j && !f.isRecommended && this.continues(l, h, m.filter, k)) {
                    l.key = i, l.text = h, l.query = f.query.trim(), l.results = f.results, l.isSemantic = f.isSemantic, l.isRecommended = f.isRecommended, l.shownAt = k, l.hiddenAt = document.hidden ? k : void 0, l.hiddenMs = 0, l.relation = b4(this.lastSettled, m);
                    return
                }
                l && this.endQuery(b3({
                    text: l.text,
                    filter: l.typeFilter
                }, m)), j || (g.active = {
                    ...f,
                    id: bw(),
                    key: i,
                    query: f.query.trim(),
                    text: h,
                    shownAt: k,
                    hiddenAt: document.hidden ? k : void 0,
                    hiddenMs: 0,
                    relation: b4(this.lastSettled, m),
                    previousQueryId: null == (c = this.lastSettled) ? void 0 : c.id,
                    selections: 0,
                    resultPicked: !1
                })
            }
            continues(a, b, c, d) {
                let e = b.startsWith(a.text),
                    f = a.text.startsWith(b) && b.length >= 3;
                return 0 === a.selections && a.typeFilter === c && d - a.shownAt <= 3e4 && 2e3 > this.visibleDwell(a, d) && (e || f)
            }
            visibleDwell(a, b) {
                let c = void 0 === a.hiddenAt ? 0 : b - a.hiddenAt;
                return b - a.shownAt - a.hiddenMs - c
            }
            onVisibilityChange() {
                var a;
                let b = null == (a = this.session) ? void 0 : a.active;
                if (!b) return;
                let c = Date.now();
                document.hidden ? null != b.hiddenAt || (b.hiddenAt = c) : void 0 !== b.hiddenAt && (b.hiddenMs += c - b.hiddenAt, b.hiddenAt = void 0)
            }
            openSession(a) {
                var b, c;
                this.endSession("closed"), this.restorable = void 0;
                let d = Date.now(),
                    e = this.readTask(d);
                this.lastSettled = "string" == typeof(null == e || null == (c = e.lastQuery) ? void 0 : c.text) ? e.lastQuery : void 0, this.session = {
                    id: a.searchSessionId,
                    taskId: null != (b = null == e ? void 0 : e.taskId) ? b : bw(),
                    openedAt: d,
                    context: {
                        currentProduct: a.currentProduct,
                        locale: a.locale,
                        refPageUrl: a.refPageUrl
                    },
                    openInteraction: b1(b_, a.interaction),
                    previous: e && {
                        id: e.sessionId,
                        endedAt: e.endedAt,
                        outcome: b1(bV, e.outcome)
                    },
                    settledCount: 0,
                    selections: 0,
                    assistant: !1,
                    nullState: !1
                }
            }
            select(a) {
                var b, c;
                let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    e = this.session;
                if (!e) return;
                let f = Date.now();
                e.selections += 1, "recentlyVisited" === a && (e.nullState = !0), "askAssistant" === a && (e.assistant = !0);
                let g = e.active,
                    h = "recentlyVisited" === a || void 0 !== d.query && b2(d.query) !== (null == g ? void 0 : g.text) ? void 0 : g,
                    i = d.url && h ? h.results.findIndex(a => a.url === d.url) : -1,
                    j = -1 === i || null == h ? void 0 : h.results[i],
                    k = -1 === i ? d.position : i + 1,
                    l = this.sectionOfPick(a, j, d.url);
                h && "recentlyVisited" !== a && ("askAssistant" !== a && (null != e.success || (e.success = {
                    at: f,
                    queryIndex: e.settledCount + 1
                })), h.selections += 1, h.resultPicked || (h.resultPicked = "result" === a || "storeResult" === a), h.lastSection = "recentlyVisited" === l ? void 0 : l, null != h.first || (h.first = {
                    target: a,
                    position: k,
                    at: f
                }));
                let m = /:(ctrl|cmd|shift|middle)$/.test(null != (b = d.interaction) ? b : "") || "result" === a && !!(null == (c = d.url) ? void 0 : c.startsWith("http")),
                    n = bw();
                this.telemetry.searchResultSelected({
                    ...this.ids(e),
                    selectionId: n,
                    queryId: null == h ? void 0 : h.id,
                    section: l,
                    target: a,
                    position: k,
                    resultUrl: d.url,
                    opensNewTab: m
                });
                let o = b6(d.url),
                    p = window.location.pathname;
                if (!m && void 0 !== o && b9(o) !== b9(p)) {
                    let {
                        searchSessionId: b,
                        searchTaskId: c,
                        currentProduct: g,
                        locale: i
                    } = this.ids(e), j = {
                        selectionId: n,
                        queryId: null == h ? void 0 : h.id,
                        section: l,
                        target: a,
                        resultUrl: d.url,
                        from: p,
                        at: f,
                        ids: {
                            searchSessionId: b,
                            searchTaskId: c,
                            currentProduct: g,
                            locale: i
                        },
                        searchVersion: this.searchVersion
                    };
                    cb({
                        ...ca(f),
                        [n]: j
                    }), ce(n)
                }
            }
            sectionOfPick(a, b, c) {
                if ("recentlyVisited" === a || "askAssistant" === a) return a;
                if ("result" !== a) return "store";
                if (b) return b5(b);
                let d = b6(c);
                return void 0 === d || b7.test(d) || b8.test(d) ? "learn" : "hub"
            }
            checkReturn() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : cc(window.history.state),
                    b = Date.now(),
                    c = ca(b),
                    d = void 0 === a ? void 0 : c[a],
                    e = (null == d ? void 0 : d.from) === window.location.pathname ? d : void 0;
                if (e) {
                    let a = b - e.at;
                    this.telemetry.searchResultReturned({
                        ...e.ids,
                        refPageUrl: e.from,
                        searchVersion: e.searchVersion,
                        selectionId: e.selectionId,
                        queryId: e.queryId,
                        section: e.section,
                        target: e.target,
                        resultUrl: e.resultUrl,
                        msToReturn: a,
                        returnBucket: cg(a, b$)
                    }), delete c[e.selectionId], ce()
                }
                cb(c)
            }
            endQuery(a) {
                var b;
                let c, d = this.session,
                    e = null == d ? void 0 : d.active;
                if (!d || !e) return;
                d.active = void 0;
                let f = Date.now(),
                    g = this.visibleDwell(e, f),
                    h = g >= 2e3 || e.selections > 0 || "closed" === a || "pageHidden" === a;
                h && (d.settledCount += 1, c = d.settledCount, null != d.firstQuery || (d.firstQuery = e.query), d.finalQuery = e.query, this.lastSettled = {
                    id: e.id,
                    text: e.text,
                    filter: e.typeFilter
                });
                let {
                    first: i
                } = e;
                this.telemetry.searchQueryEnded({
                    ...this.ids(d),
                    queryId: e.id,
                    queryIndex: c,
                    isFirstQuery: 1 === c,
                    previousQueryId: e.previousQueryId,
                    relationToPrevious: e.relation,
                    query: e.query,
                    queryNormalized: e.text,
                    queryLength: e.query.length,
                    queryWordCount: e.text.split(" ").length,
                    queryLengthBucket: cg(e.query.length, bW),
                    querySource: e.isRecommended ? "recommendation" : "typed",
                    typeFilter: e.typeFilter,
                    isSemantic: null != (b = e.isSemantic) ? b : e.results.some(a => a.isSemantic),
                    numResults: e.results.length,
                    numStoreResults: e.results.filter(a => a.storeSearchCategory).length,
                    resultState: e.results.length > 0 ? "some" : "none",
                    resultUrls: e.results.map(a => a.url),
                    settled: h,
                    dwellMs: g,
                    selectionCount: e.selections,
                    hasSelection: e.selections > 0,
                    hasResultSelection: e.resultPicked,
                    sectionsShown: (a => {
                        let b = new Set(a.map(b5)),
                            [c, d, e] = [b.has("hub"), b.has("learn"), b.has("store")];
                        return c && d && e ? "all" : c ? d ? "hubLearn" : e ? "hubStore" : "hub" : d ? e ? "learnStore" : "learn" : e ? "store" : "none"
                    })(e.results),
                    lastSelectionSection: e.lastSection,
                    firstSelectionTarget: null == i ? void 0 : i.target,
                    firstSelectionPosition: null == i ? void 0 : i.position,
                    firstSelectionPositionBucket: (null == i ? void 0 : i.position) ? cg(i.position, bX) : void 0,
                    msToFirstSelection: i && i.at - e.shownAt,
                    endReason: a
                })
            }
            endSession(a, b) {
                let c = this.session;
                if (!c) return;
                this.endQuery(a), this.session = void 0, this.restorable = "pageHidden" === a ? {
                    searchSessionId: c.id,
                    ...c.context,
                    ...c.openInteraction ? {
                        interaction: c.openInteraction
                    } : {}
                } : void 0;
                let d = Date.now(),
                    e = this.outcomeOf(c, a),
                    {
                        success: f,
                        previous: g
                    } = c,
                    h = g && c.openedAt - g.endedAt,
                    i = "none";
                f && (i = 1 === f.queryIndex ? "firstQuery" : "laterQuery"), this.telemetry.searchSessionEnded({
                    ...this.ids(c),
                    openInteraction: c.openInteraction,
                    closeInteraction: b,
                    outcome: e,
                    successAt: i,
                    numQueries: c.settledCount,
                    numQueriesBucket: cg(c.settledCount, bY),
                    numSelections: c.selections,
                    successQueryIndex: null == f ? void 0 : f.queryIndex,
                    durationMs: d - c.openedAt,
                    msToSuccess: f && f.at - c.openedAt,
                    firstQuery: c.firstQuery,
                    finalQuery: c.finalQuery,
                    previousSessionId: null == g ? void 0 : g.id,
                    msSincePreviousSession: h,
                    previousSessionOutcome: null == g ? void 0 : g.outcome,
                    searchedAgainAfter: (null == g ? void 0 : g.outcome) === "success" && void 0 !== h ? cg(h, bZ) : "notAfterSuccess"
                });
                let j = {
                    taskId: c.taskId,
                    sessionId: c.id,
                    endedAt: d,
                    outcome: e,
                    lastQuery: this.lastSettled
                };
                try {
                    window.sessionStorage.setItem(bS, JSON.stringify(j))
                } catch (a) {}
            }
            outcomeOf(a, b) {
                return a.success ? "success" : a.assistant ? "assistantHandoff" : a.nullState ? "nullStateSelection" : "pageHidden" === b ? "pageHidden" : a.settledCount > 0 ? "dismissed" : "empty"
            }
            readTask(a) {
                try {
                    var b;
                    let c = JSON.parse(null != (b = window.sessionStorage.getItem(bS)) ? b : "null");
                    return "object" == typeof c && null !== c && "taskId" in c && "string" == typeof c.taskId && "sessionId" in c && "string" == typeof c.sessionId && "endedAt" in c && "number" == typeof c.endedAt && a - c.endedAt <= 12e4 ? c : void 0
                } catch (a) {
                    return
                }
            }
            ids(a) {
                return {
                    searchSessionId: a.id,
                    searchTaskId: a.taskId,
                    ...a.context,
                    searchVersion: this.searchVersion
                }
            }
            constructor(a) {
                (0, c._)(this, "logger", void 0), (0, c._)(this, "searchVersion", 1), (0, c._)(this, "session", void 0), (0, c._)(this, "lastSettled", void 0), (0, c._)(this, "restorable", void 0), (0, c._)(this, "telemetry", void 0), (0, c._)(this, "handlers", {
                    [bP.DialogOpened]: a => this.openSession(a),
                    [bP.DialogClosed]: a => this.endSession("closed", b1(b0, a.interaction)),
                    [bP.ResultClicked]: a => this.select(a.storeSearchCategory ? "storeResult" : "result", {
                        url: a.resultUrl,
                        position: ch(a.rank),
                        interaction: a.interaction
                    }),
                    [bP.SearchInStoreClicked]: a => this.select("searchInStore", {
                        query: a.query,
                        url: a.resultUrl,
                        interaction: a.interaction
                    }),
                    [bP.StoreCategoryTileClicked]: a => this.select("storeCategoryTile", {
                        position: ch(a.positionIndex),
                        query: a.query,
                        url: a.resultUrl,
                        interaction: a.interaction
                    }),
                    [bP.AskAssistantClicked]: a => this.select("askAssistant", {
                        interaction: a.interaction
                    }),
                    [bP.RecentlyVisitedClicked]: a => this.select("recentlyVisited", {
                        position: ch(a.rank),
                        url: a.visitedUrl,
                        interaction: a.interaction
                    })
                }), this.logger = a, this.telemetry = function(a) {
                    let b = {};
                    for (let [c, d] of Object.entries(bA)) b[c] = b => (function(a, b, c) {
                        try {
                            ! function(a, b, c) {
                                if (!a) return;
                                c = null != c ? c : {};
                                let d = bz(),
                                    e = {};
                                for (let [a, f] of Object.entries(b.params)) {
                                    let g = c[a];
                                    if (null == g) {
                                        d && !f.optional && by(b, "".concat(a, " is missing"));
                                        continue
                                    }
                                    e[a] = function(a, b) {
                                        switch (a.type) {
                                            case "integer":
                                            case "duration":
                                                return "number" == typeof b && Number.isFinite(b) ? String(Math.round(b)) : String(b);
                                            case "list":
                                                var c;
                                                return Array.isArray(b) ? b.map(String).join(null != (c = a.separator) ? c : "|") : String(b);
                                            default:
                                                return String(b)
                                        }
                                    }(f, g)
                                }
                                let f = bx[b.kind],
                                    g = a[f];
                                if ("function" != typeof g) {
                                    d && by(b, "its logger has no ".concat(f, ", so it isn't sent"));
                                    return
                                }
                                g.call(a, {
                                    eventName: b.name,
                                    parameters: e
                                })
                            }(a, b, c)
                        } catch (a) {
                            var d;
                            d = b.name, bz() && console.warn("[@rbx/barista-telemetry] ".concat(d, " failed, so nothing was sent:"), a)
                        }
                    })(a, d, null != b ? b : {});
                    return b
                }(a)
            }
        }
        let ck = "sitetest3.robloxlabs.com";

        function cl(a) {
            return "https://create.".concat(a)
        }

        function cm(a, b) {
            return "".concat("roblox.qq.com" === b ? "https://apis.api.robloxdev.cn" : "https://apis.".concat(b), "/").concat(a)
        }
        let cn = (0, e.createContext)({
            robloxSiteDomain: ck,
            eventLogger: bt(ck),
            currentProduct: "CreatorDashboard",
            creatorHubSearchIxpParams: 1
        });

        function co() {
            return (0, e.useContext)(cn)
        }
        cn.displayName = "SearchConfigContext";
        var cp = ((bk = {}).Search = "Search", bk);
        let cq = {
                Search: {
                    code: ["KeyK"],
                    modifier: ["ctrlKey", "metaKey"]
                }
            },
            cr = (0, e.createContext)({
                searchSessionId: "uninitialized",
                searchDialogOpen: !1,
                setSearchDialogOpenWithEvent: () => {
                    throw Error("Not implemented")
                },
                toggleSearchDialogOpenWithEvent: () => {
                    throw Error("Not implemented")
                }
            });

        function cs() {
            return (0, e.useContext)(cr)
        }
        cr.displayName = "NavigationSearch";
        let ct = a => {
            var c, d, e;
            let f = Error(a);
            if ((null == (e = b.default) || null == (d = e.env) || null == (c = d.environment) ? void 0 : c.toLowerCase()) === "development") throw f;
            console.error(f), (0, N.y)(f)
        };

        function cu(a) {
            let {
                documentationContentType: b,
                documentationSubType: c,
                documentationThirdType: d
            } = a;
            if (null === b) return [];
            if (b === bC.CreatorHub) return ["Label.CreatorHub"];
            if (b === bC.CloudAPI) {
                let a = ["Label.Cloud"],
                    b = {
                        [bI.Legacy]: "Label.CloudAPIVersionLegacy",
                        [bI.V1]: "Label.CloudAPIVersionV1",
                        [bI.V2]: "Label.CloudAPIVersionV2",
                        [bI.Features]: "Label.CloudAPIVersionFeatures"
                    };
                if (null === c || !b[c]) return a;
                a.push(b[c]);
                let e = {
                    [bK.Endpoint]: "Label.CloudAPITypeEndpoint",
                    [bK.API]: "Label.CloudAPITypeAPI",
                    [bK.Resource]: "Label.CloudAPITypeResource"
                };
                return null !== d && e[d] && a.push(e[d]), a
            }
            return []
        }

        function cv(a) {
            return Array.isArray ? Array.isArray(a) : "[object Array]" === cC(a)
        }

        function cw(a) {
            return null == a ? "" : function(a) {
                if ("string" == typeof a) return a;
                if ("bigint" == typeof a) return a.toString();
                let b = a + "";
                return "0" == b && 1 / a == -1 / 0 ? "-0" : b
            }(a)
        }

        function cx(a) {
            return "string" == typeof a
        }

        function cy(a) {
            return "number" == typeof a
        }

        function cz(a) {
            return "object" == typeof a
        }

        function cA(a) {
            return null != a
        }

        function cB(a) {
            return !a.trim().length
        }

        function cC(a) {
            return null == a ? void 0 === a ? "[object Undefined]" : "[object Null]" : Object.prototype.toString.call(a)
        }
        let cD = "Invalid doc index: must be a non-negative integer within the bounds of the docs array",
            cE = Object.prototype.hasOwnProperty;
        class cF {
            get(a) {
                return this._keyMap[a]
            }
            keys() {
                return this._keys
            }
            toJSON() {
                return JSON.stringify(this._keys)
            }
            constructor(a) {
                this._keys = [], this._keyMap = {};
                let b = 0;
                a.forEach(a => {
                    let c = cG(a);
                    this._keys.push(c), this._keyMap[c.id] = c, b += c.weight
                }), this._keys.forEach(a => {
                    a.weight /= b
                })
            }
        }

        function cG(a) {
            let b = null,
                c = null,
                d = null,
                e = 1,
                f = null;
            if (cx(a) || cv(a)) d = a, b = cH(a), c = cI(a);
            else {
                var g;
                if (!cE.call(a, "name")) throw Error("Missing name property in key");
                let h = a.name;
                if (d = h, cE.call(a, "weight") && void 0 !== a.weight && (e = a.weight) <= 0) {
                    let a;
                    throw Error((a = cI(h), "Property 'weight' in key '".concat(a, "' must be a positive integer")))
                }
                b = cH(h), c = cI(h), f = null != (g = a.getFn) ? g : null
            }
            return {
                path: b,
                id: c,
                weight: e,
                src: d,
                getFn: f
            }
        }

        function cH(a) {
            return cv(a) ? a : a.split(".")
        }

        function cI(a) {
            return cv(a) ? a.join(".") : a
        }
        let cJ = Object.freeze({
            isCaseSensitive: !1,
            ignoreDiacritics: !1,
            includeScore: !1,
            keys: [],
            shouldSort: !0,
            sortFn: (a, b) => a.score === b.score ? a.idx < b.idx ? -1 : 1 : a.score < b.score ? -1 : 1,
            includeMatches: !1,
            findAllMatches: !1,
            minMatchCharLength: 1,
            location: 0,
            threshold: .6,
            distance: 100,
            useExtendedSearch: !1,
            useTokenSearch: !1,
            tokenize: void 0,
            tokenMatch: "any",
            getFn: function(a, b) {
                let c = [],
                    d = !1,
                    e = (a, b, f, g) => {
                        if (cA(a))
                            if (b[f]) {
                                var h, i;
                                let j = a[b[f]];
                                if (!cA(j)) return;
                                if (f === b.length - 1 && (cx(j) || cy(j) || !0 === (h = j) || !1 === h || cz(i = h) && null !== i && "[object Boolean]" == cC(h) || "bigint" == typeof j)) c.push(void 0 !== g ? {
                                    v: cw(j),
                                    i: g
                                } : cw(j));
                                else if (cv(j)) {
                                    d = !0;
                                    for (let a = 0, c = j.length; a < c; a += 1) e(j[a], b, f + 1, a)
                                } else b.length && e(j, b, f + 1, g)
                            } else c.push(void 0 !== g ? {
                                v: a,
                                i: g
                            } : a)
                    };
                return e(a, cx(b) ? b.split(".") : b, 0), d ? c : c[0]
            },
            ignoreLocation: !1,
            ignoreFieldNorm: !1,
            fieldNormWeight: 1
        });
        class cK {
            setSources() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
                this.docs = a
            }
            setIndexRecords() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
                this.records = a
            }
            setKeys() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
                this.keys = a, this._keysMap = {}, a.forEach((a, b) => {
                    this._keysMap[a.id] = b
                })
            }
            create() {
                if (this.isCreated || !this.docs.length) return;
                this.isCreated = !0;
                let a = this.docs.length;
                this.records = Array(a);
                let b = 0;
                if (cx(this.docs[0]))
                    for (let c = 0; c < a; c++) {
                        let a = this._createStringRecord(this.docs[c], c);
                        a && (this.records[b++] = a)
                    } else
                        for (let c = 0; c < a; c++) this.records[b++] = this._createObjectRecord(this.docs[c], c);
                this.records.length = b, this.norm.clear()
            }
            add(a, b) {
                if (!Number.isInteger(b) || b < 0) throw Error(cD);
                if (cx(a)) {
                    let c = this._createStringRecord(a, b);
                    return c && this.records.push(c), c
                }
                let c = this._createObjectRecord(a, b);
                return this.records.push(c), c
            }
            removeAt(a) {
                if (!Number.isInteger(a) || a < 0) throw Error(cD);
                for (let b = 0, c = this.records.length; b < c; b += 1)
                    if (this.records[b].i === a) {
                        this.records.splice(b, 1);
                        break
                    } for (let b = 0, c = this.records.length; b < c; b += 1) this.records[b].i > a && (this.records[b].i -= 1)
            }
            removeAll(a) {
                let b = new Set;
                for (let c of a) Number.isInteger(c) && c >= 0 && b.add(c);
                if (0 === b.size) return;
                this.records = this.records.filter(a => !b.has(a.i));
                let c = Array.from(b).sort((a, b) => a - b);
                for (let a of this.records) {
                    let b = 0,
                        d = c.length;
                    for (; b < d;) {
                        let e = b + d >>> 1;
                        c[e] < a.i ? b = e + 1 : d = e
                    }
                    a.i -= b
                }
            }
            getValueForItemAtKeyId(a, b) {
                return a[this._keysMap[b]]
            }
            size() {
                return this.records.length
            }
            _createStringRecord(a, b) {
                return !cA(a) || cB(a) ? null : {
                    v: a,
                    i: b,
                    n: this.norm.get(a)
                }
            }
            _createObjectRecord(a, b) {
                let c = {
                    i: b,
                    $: {}
                };
                for (let b = 0, d = this.keys.length; b < d; b++) {
                    let d = this.keys[b],
                        e = d.getFn ? d.getFn(a) : this.getFn(a, d.path);
                    if (cA(e)) {
                        if (cv(e)) {
                            let a = [];
                            for (let b = 0, c = e.length; b < c; b += 1) {
                                let c = e[b];
                                if (cA(c)) {
                                    if (cx(c)) {
                                        if (!cB(c)) {
                                            let d = {
                                                v: c,
                                                i: b,
                                                n: this.norm.get(c)
                                            };
                                            a.push(d)
                                        }
                                    } else if (cA(c.v)) {
                                        let b = cx(c.v) ? c.v : cw(c.v);
                                        if (!cB(b)) {
                                            let d = {
                                                v: b,
                                                i: c.i,
                                                n: this.norm.get(b)
                                            };
                                            a.push(d)
                                        }
                                    }
                                }
                            }
                            c.$[b] = a
                        } else if (cx(e) && !cB(e)) {
                            let a = {
                                v: e,
                                n: this.norm.get(e)
                            };
                            c.$[b] = a
                        }
                    }
                }
                return c
            }
            toJSON() {
                return {
                    keys: this.keys.map(a => {
                        let {
                            getFn: b,
                            ...c
                        } = a;
                        return c
                    }),
                    records: this.records
                }
            }
            constructor({
                getFn: a = cJ.getFn,
                fieldNormWeight: b = cJ.fieldNormWeight
            } = {}) {
                this.norm = function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 1,
                        b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 3,
                        c = new Map,
                        d = Math.pow(10, b);
                    return {
                        get(b) {
                            let e = 1,
                                f = !1;
                            for (let a = 0; a < b.length; a++) 32 === b.charCodeAt(a) ? f || (e++, f = !0) : f = !1;
                            if (c.has(e)) return c.get(e);
                            let g = Math.round(d / Math.pow(e, .5 * a)) / d;
                            return c.set(e, g), g
                        },
                        clear() {
                            c.clear()
                        }
                    }
                }(b, 3), this.getFn = a, this.isCreated = !1, this.docs = [], this.keys = [], this._keysMap = {}, this.setIndexRecords()
            }
        }

        function cL(a, b) {
            let {
                getFn: c = cJ.getFn,
                fieldNormWeight: d = cJ.fieldNormWeight
            } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, e = new cK({
                getFn: c,
                fieldNormWeight: d
            });
            return e.setKeys(a.map(cG)), e.setSources(b), e.create(), e
        }

        function cM(a) {
            if (a.length <= 1) return a;
            a.sort((a, b) => a[0] - b[0] || a[1] - b[1]);
            let b = [a[0]];
            for (let c = 1, d = a.length; c < d; c += 1) {
                let d = b[b.length - 1],
                    e = a[c];
                e[0] <= d[1] + 1 ? d[1] = Math.max(d[1], e[1]) : b.push(e)
            }
            return b
        }
        let cN = {
                ł: "l",
                Ł: "L",
                đ: "d",
                Đ: "D",
                ø: "o",
                Ø: "O",
                ħ: "h",
                Ħ: "H",
                ŧ: "t",
                Ŧ: "T",
                ı: "i",
                ß: "ss"
            },
            cO = RegExp("[" + Object.keys(cN).join("") + "]", "g"),
            cP = "function" == typeof String.prototype.normalize ? a => a.normalize("NFD").replace(/[\u0300-\u036F\u0483-\u0489\u0591-\u05BD\u05BF\u05C1\u05C2\u05C4\u05C5\u05C7\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06DC\u06DF-\u06E4\u06E7\u06E8\u06EA-\u06ED\u0711\u0730-\u074A\u07A6-\u07B0\u07EB-\u07F3\u07FD\u0816-\u0819\u081B-\u0823\u0825-\u0827\u0829-\u082D\u0859-\u085B\u08D3-\u08E1\u08E3-\u0903\u093A-\u093C\u093E-\u094F\u0951-\u0957\u0962\u0963\u0981-\u0983\u09BC\u09BE-\u09C4\u09C7\u09C8\u09CB-\u09CD\u09D7\u09E2\u09E3\u09FE\u0A01-\u0A03\u0A3C\u0A3E-\u0A42\u0A47\u0A48\u0A4B-\u0A4D\u0A51\u0A70\u0A71\u0A75\u0A81-\u0A83\u0ABC\u0ABE-\u0AC5\u0AC7-\u0AC9\u0ACB-\u0ACD\u0AE2\u0AE3\u0AFA-\u0AFF\u0B01-\u0B03\u0B3C\u0B3E-\u0B44\u0B47\u0B48\u0B4B-\u0B4D\u0B56\u0B57\u0B62\u0B63\u0B82\u0BBE-\u0BC2\u0BC6-\u0BC8\u0BCA-\u0BCD\u0BD7\u0C00-\u0C04\u0C3E-\u0C44\u0C46-\u0C48\u0C4A-\u0C4D\u0C55\u0C56\u0C62\u0C63\u0C81-\u0C83\u0CBC\u0CBE-\u0CC4\u0CC6-\u0CC8\u0CCA-\u0CCD\u0CD5\u0CD6\u0CE2\u0CE3\u0D00-\u0D03\u0D3B\u0D3C\u0D3E-\u0D44\u0D46-\u0D48\u0D4A-\u0D4D\u0D57\u0D62\u0D63\u0D82\u0D83\u0DCA\u0DCF-\u0DD4\u0DD6\u0DD8-\u0DDF\u0DF2\u0DF3\u0E31\u0E34-\u0E3A\u0E47-\u0E4E\u0EB1\u0EB4-\u0EB9\u0EBB\u0EBC\u0EC8-\u0ECD\u0F18\u0F19\u0F35\u0F37\u0F39\u0F3E\u0F3F\u0F71-\u0F84\u0F86\u0F87\u0F8D-\u0F97\u0F99-\u0FBC\u0FC6\u102B-\u103E\u1056-\u1059\u105E-\u1060\u1062-\u1064\u1067-\u106D\u1071-\u1074\u1082-\u108D\u108F\u109A-\u109D\u135D-\u135F\u1712-\u1714\u1732-\u1734\u1752\u1753\u1772\u1773\u17B4-\u17D3\u17DD\u180B-\u180D\u1885\u1886\u18A9\u1920-\u192B\u1930-\u193B\u1A17-\u1A1B\u1A55-\u1A5E\u1A60-\u1A7C\u1A7F\u1AB0-\u1ABE\u1B00-\u1B04\u1B34-\u1B44\u1B6B-\u1B73\u1B80-\u1B82\u1BA1-\u1BAD\u1BE6-\u1BF3\u1C24-\u1C37\u1CD0-\u1CD2\u1CD4-\u1CE8\u1CED\u1CF2-\u1CF4\u1CF7-\u1CF9\u1DC0-\u1DF9\u1DFB-\u1DFF\u20D0-\u20F0\u2CEF-\u2CF1\u2D7F\u2DE0-\u2DFF\u302A-\u302F\u3099\u309A\uA66F-\uA672\uA674-\uA67D\uA69E\uA69F\uA6F0\uA6F1\uA802\uA806\uA80B\uA823-\uA827\uA880\uA881\uA8B4-\uA8C5\uA8E0-\uA8F1\uA8FF\uA926-\uA92D\uA947-\uA953\uA980-\uA983\uA9B3-\uA9C0\uA9E5\uAA29-\uAA36\uAA43\uAA4C\uAA4D\uAA7B-\uAA7D\uAAB0\uAAB2-\uAAB4\uAAB7\uAAB8\uAABE\uAABF\uAAC1\uAAEB-\uAAEF\uAAF5\uAAF6\uABE3-\uABEA\uABEC\uABED\uFB1E\uFE00-\uFE0F\uFE20-\uFE2F]/g, "").replace(cO, a => cN[a]) : a => a;
        class cQ {
            searchIn(a) {
                let {
                    isCaseSensitive: b,
                    ignoreDiacritics: c,
                    includeMatches: d
                } = this.options;
                if (a = b ? a : a.toLowerCase(), a = c ? cP(a) : a, this.pattern === a) {
                    let b = {
                        isMatch: !0,
                        score: 0
                    };
                    return d && (b.indices = [
                        [0, a.length - 1]
                    ]), b
                }
                let {
                    location: e,
                    distance: f,
                    threshold: g,
                    findAllMatches: h,
                    minMatchCharLength: i,
                    ignoreLocation: j
                } = this.options, k = [], l = 0, m = !1;
                this.chunks.forEach(b => {
                    let {
                        pattern: c,
                        alphabet: n,
                        startIndex: o
                    } = b, {
                        isMatch: p,
                        score: q,
                        indices: r
                    } = function(a, b, c) {
                        let d, {
                            location: e = cJ.location,
                            distance: f = cJ.distance,
                            threshold: g = cJ.threshold,
                            findAllMatches: h = cJ.findAllMatches,
                            minMatchCharLength: i = cJ.minMatchCharLength,
                            includeMatches: j = cJ.includeMatches,
                            ignoreLocation: k = cJ.ignoreLocation
                        } = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {};
                        if (b.length > 32) throw Error("Pattern length exceeds max of 32.");
                        let l = b.length,
                            m = a.length,
                            n = Math.max(0, Math.min(e, m)),
                            o = g,
                            p = n,
                            q = (a, b) => {
                                let c = a / l;
                                if (k) return c;
                                let d = Math.abs(n - b);
                                return f ? c + d / f : d ? 1 : c
                            },
                            r = i > 1 || j,
                            s = r ? Array(m) : [];
                        for (;
                            (d = a.indexOf(b, p)) > -1;)
                            if (o = Math.min(q(0, d), o), p = d + l, r) {
                                let a = 0;
                                for (; a < l;) s[d + a] = 1, a += 1
                            } p = -1;
                        let t = [],
                            u = 1,
                            v = 0,
                            w = l + m,
                            x = 1 << l - 1;
                        for (let b = 0; b < l; b += 1) {
                            let d = 0,
                                e = w;
                            for (; d < e;) q(b, n + e) <= o ? d = e : w = e, e = Math.floor((w - d) / 2 + d);
                            w = e;
                            let f = Math.max(1, n - e + 1),
                                g = h ? m : Math.min(n + e, m) + l,
                                i = Array(g + 2);
                            i[g + 1] = (1 << b) - 1;
                            for (let d = g; d >= f; d -= 1) {
                                let e = d - 1,
                                    g = c[a[e]];
                                if (i[d] = (i[d + 1] << 1 | 1) & g, b && (i[d] |= (t[d + 1] | t[d]) << 1 | 1 | t[d + 1]), i[d] & x && (u = q(b, e)) <= o) {
                                    if (o = u, p = e, v = b, p <= n) break;
                                    f = Math.max(1, 2 * n - p)
                                }
                            }
                            if (q(b + 1, n) > o) break;
                            t = i
                        }
                        if (r && p >= 0) {
                            let b = Math.min(m - 1, p + l - 1 + v);
                            for (let d = p; d <= b; d += 1) c[a[d]] && (s[d] = 1)
                        }
                        let y = {
                            isMatch: p >= 0,
                            score: Math.max(.001, u)
                        };
                        if (r) {
                            let a = function() {
                                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [],
                                    b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : cJ.minMatchCharLength,
                                    c = [],
                                    d = -1,
                                    e = -1,
                                    f = 0;
                                for (let g = a.length; f < g; f += 1) {
                                    let g = a[f];
                                    g && -1 === d ? d = f : g || -1 === d || ((e = f - 1) - d + 1 >= b && c.push([d, e]), d = -1)
                                }
                                return a[f - 1] && f - d >= b && c.push([d, f - 1]), c
                            }(s, i);
                            a.length ? j && (y.indices = a) : y.isMatch = !1
                        }
                        return y
                    }(a, c, n, {
                        location: e + o,
                        distance: f,
                        threshold: g,
                        findAllMatches: h,
                        minMatchCharLength: i,
                        includeMatches: d,
                        ignoreLocation: j
                    });
                    p && (m = !0), l += q, p && r && k.push(...r)
                });
                let n = {
                    isMatch: m,
                    score: m ? l / this.chunks.length : 1
                };
                return m && d && (n.indices = cM(k)), n
            }
            constructor(a, {
                location: b = cJ.location,
                threshold: c = cJ.threshold,
                distance: d = cJ.distance,
                includeMatches: e = cJ.includeMatches,
                findAllMatches: f = cJ.findAllMatches,
                minMatchCharLength: g = cJ.minMatchCharLength,
                isCaseSensitive: h = cJ.isCaseSensitive,
                ignoreDiacritics: i = cJ.ignoreDiacritics,
                ignoreLocation: j = cJ.ignoreLocation
            } = {}) {
                if (this.options = {
                        location: b,
                        threshold: c,
                        distance: d,
                        includeMatches: e,
                        findAllMatches: f,
                        minMatchCharLength: g,
                        isCaseSensitive: h,
                        ignoreDiacritics: i,
                        ignoreLocation: j
                    }, a = h ? a : a.toLowerCase(), a = i ? cP(a) : a, this.pattern = a, this.chunks = [], !this.pattern.length) return;
                let k = (a, b) => {
                        this.chunks.push({
                            pattern: a,
                            alphabet: function(a) {
                                let b = {};
                                for (let c = 0, d = a.length; c < d; c += 1) {
                                    let e = a.charAt(c);
                                    b[e] = (b[e] || 0) | 1 << d - c - 1
                                }
                                return b
                            }(a),
                            startIndex: b
                        })
                    },
                    l = this.pattern.length;
                if (l > 32) {
                    let a = 0,
                        b = l % 32,
                        c = l - b;
                    for (; a < c;) k(this.pattern.substr(a, 32), a), a += 32;
                    if (b) {
                        let a = l - 32;
                        k(this.pattern.substr(a), a)
                    }
                } else k(this.pattern, 0)
            }
        }
        let cR = new Set(["fuzzy", "include"]),
            cS = [{
                type: "exact",
                multiRegex: /^="(.*)"$/,
                singleRegex: /^=(.*)$/,
                create: a => ({
                    type: "exact",
                    search(b) {
                        let c = b === a;
                        return {
                            isMatch: c,
                            score: +!c,
                            indices: [0, a.length - 1]
                        }
                    }
                })
            }, {
                type: "include",
                multiRegex: /^'"(.*)"$/,
                singleRegex: /^'(.*)$/,
                create: a => ({
                    type: "include",
                    search(b) {
                        let c, d = 0,
                            e = [],
                            f = a.length;
                        for (;
                            (c = b.indexOf(a, d)) > -1;) d = c + f, e.push([c, d - 1]);
                        let g = !!e.length;
                        return {
                            isMatch: g,
                            score: +!g,
                            indices: e
                        }
                    }
                })
            }, {
                type: "prefix-exact",
                multiRegex: /^\^"(.*)"$/,
                singleRegex: /^\^(.*)$/,
                create: a => ({
                    type: "prefix-exact",
                    search(b) {
                        let c = b.startsWith(a);
                        return {
                            isMatch: c,
                            score: +!c,
                            indices: [0, a.length - 1]
                        }
                    }
                })
            }, {
                type: "inverse-prefix-exact",
                multiRegex: /^!\^"(.*)"$/,
                singleRegex: /^!\^(.*)$/,
                create: a => ({
                    type: "inverse-prefix-exact",
                    search(b) {
                        let c = !b.startsWith(a);
                        return {
                            isMatch: c,
                            score: +!c,
                            indices: [0, b.length - 1]
                        }
                    }
                })
            }, {
                type: "inverse-suffix-exact",
                multiRegex: /^!"(.*)"\$$/,
                singleRegex: /^!(.*)\$$/,
                create: a => ({
                    type: "inverse-suffix-exact",
                    search(b) {
                        let c = !b.endsWith(a);
                        return {
                            isMatch: c,
                            score: +!c,
                            indices: [0, b.length - 1]
                        }
                    }
                })
            }, {
                type: "suffix-exact",
                multiRegex: /^"(.*)"\$$/,
                singleRegex: /^(.*)\$$/,
                create: a => ({
                    type: "suffix-exact",
                    search(b) {
                        let c = b.endsWith(a);
                        return {
                            isMatch: c,
                            score: +!c,
                            indices: [b.length - a.length, b.length - 1]
                        }
                    }
                })
            }, {
                type: "inverse-exact",
                multiRegex: /^!"(.*)"$/,
                singleRegex: /^!(.*)$/,
                create: a => ({
                    type: "inverse-exact",
                    search(b) {
                        let c = -1 === b.indexOf(a);
                        return {
                            isMatch: c,
                            score: +!c,
                            indices: [0, b.length - 1]
                        }
                    }
                })
            }, {
                type: "fuzzy",
                multiRegex: /^"(.*)"$/,
                singleRegex: /^(.*)$/,
                create: function(a) {
                    var b, c, d, e, f, g, h, i, j;
                    let k = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        l = new cQ(a, {
                            location: null != (b = k.location) ? b : cJ.location,
                            threshold: null != (c = k.threshold) ? c : cJ.threshold,
                            distance: null != (d = k.distance) ? d : cJ.distance,
                            includeMatches: null != (e = k.includeMatches) ? e : cJ.includeMatches,
                            findAllMatches: null != (f = k.findAllMatches) ? f : cJ.findAllMatches,
                            minMatchCharLength: null != (g = k.minMatchCharLength) ? g : cJ.minMatchCharLength,
                            isCaseSensitive: null != (h = k.isCaseSensitive) ? h : cJ.isCaseSensitive,
                            ignoreDiacritics: null != (i = k.ignoreDiacritics) ? i : cJ.ignoreDiacritics,
                            ignoreLocation: null != (j = k.ignoreLocation) ? j : cJ.ignoreLocation
                        });
                    return {
                        type: "fuzzy",
                        search: a => l.searchIn(a)
                    }
                }
            }],
            cT = cS.length;

        function cU(a, b) {
            let c = a.match(b);
            return c ? c[1] : null
        }
        let cV = [];

        function cW() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            cV.push(...b)
        }

        function cX(a, b) {
            for (let c = 0, d = cV.length; c < d; c += 1) {
                let d = cV[c];
                if (d.condition(a, b)) return new d(a, b)
            }
            return new cQ(a, b)
        }
        let cY = "$and",
            cZ = "$path",
            c$ = a => !!(a[cY] || a.$or),
            c_ = a => ({
                [cY]: Object.keys(a).map(b => ({
                    [b]: a[b]
                }))
            });

        function c0(a, b) {
            let {
                auto: c = !0
            } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, d = a => {
                if (cx(a)) {
                    let d = {
                        keyId: null,
                        pattern: a
                    };
                    return c && (d.searcher = cX(a, b)), d
                }
                let e = Object.keys(a),
                    f = !!a[cZ];
                if (!f && e.length > 1 && !c$(a)) return d(c_(a));
                if (!cv(a) && cz(a) && !c$(a)) {
                    let d = f ? a[cZ] : e[0],
                        g = f ? a.$val : a[d];
                    if (!cx(g)) throw Error("Invalid value for key ".concat(d));
                    let h = {
                        keyId: cI(d),
                        pattern: g
                    };
                    return c && (h.searcher = cX(g, b)), h
                }
                let g = {
                    children: [],
                    operator: e[0]
                };
                return e.forEach(b => {
                    let c = a[b];
                    cv(c) && c.forEach(a => {
                        g.children.push(d(a))
                    })
                }), g
            };
            return c$(a) || (a = c_(a)), d(a)
        }

        function c1(a, b) {
            let {
                ignoreFieldNorm: c = cJ.ignoreFieldNorm
            } = b, d = 1;
            return a.forEach(a => {
                let {
                    key: b,
                    norm: e,
                    score: f
                } = a, g = b ? b.weight : null;
                d *= Math.pow(0 === f && g ? Number.EPSILON : f, (g || 1) * (c ? 1 : e))
            }), d
        }
        class c2 {
            get size() {
                return this.heap.length
            }
            shouldInsert(a) {
                return this.size < this.limit || a < this.heap[0].score
            }
            insert(a) {
                this.size < this.limit ? (this.heap.push(a), this._bubbleUp(this.size - 1)) : a.score < this.heap[0].score && (this.heap[0] = a, this._sinkDown(0))
            }
            extractSorted(a) {
                return this.heap.sort(a)
            }
            _bubbleUp(a) {
                let b = this.heap;
                for (; a > 0;) {
                    let c = a - 1 >> 1;
                    if (b[a].score <= b[c].score) break;
                    let d = b[a];
                    b[a] = b[c], b[c] = d, a = c
                }
            }
            _sinkDown(a) {
                let b = this.heap,
                    c = b.length,
                    d = a;
                do {
                    let e = 2 * (a = d) + 1,
                        f = 2 * a + 2;
                    if (e < c && b[e].score > b[d].score && (d = e), f < c && b[f].score > b[d].score && (d = f), d !== a) {
                        let c = b[a];
                        b[a] = b[d], b[d] = c
                    }
                } while (d !== a)
            }
            constructor(a) {
                this.limit = a, this.heap = []
            }
        }
        let c3 = RegExp("[\\u0041-\\u005A\\u0061-\\u007A\\u00AA\\u00B5\\u00BA\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02C1\\u02C6-\\u02D1\\u02E0-\\u02E4\\u02EC\\u02EE\\u0370-\\u0374\\u0376-\\u0377\\u037A-\\u037D\\u037F\\u0386\\u0388-\\u038A\\u038C\\u038E-\\u03A1\\u03A3-\\u03F5\\u03F7-\\u0481\\u048A-\\u052F\\u0531-\\u0556\\u0559\\u0560-\\u0588\\u05D0-\\u05EA\\u05EF-\\u05F2\\u0620-\\u064A\\u066E-\\u066F\\u0671-\\u06D3\\u06D5\\u06E5-\\u06E6\\u06EE-\\u06EF\\u06FA-\\u06FC\\u06FF\\u0710\\u0712-\\u072F\\u074D-\\u07A5\\u07B1\\u07CA-\\u07EA\\u07F4-\\u07F5\\u07FA\\u0800-\\u0815\\u081A\\u0824\\u0828\\u0840-\\u0858\\u0860-\\u086A\\u0870-\\u0887\\u0889-\\u088F\\u08A0-\\u08C9\\u0904-\\u0939\\u093D\\u0950\\u0958-\\u0961\\u0971-\\u0980\\u0985-\\u098C\\u098F-\\u0990\\u0993-\\u09A8\\u09AA-\\u09B0\\u09B2\\u09B6-\\u09B9\\u09BD\\u09CE\\u09DC-\\u09DD\\u09DF-\\u09E1\\u09F0-\\u09F1\\u09FC\\u0A05-\\u0A0A\\u0A0F-\\u0A10\\u0A13-\\u0A28\\u0A2A-\\u0A30\\u0A32-\\u0A33\\u0A35-\\u0A36\\u0A38-\\u0A39\\u0A59-\\u0A5C\\u0A5E\\u0A72-\\u0A74\\u0A85-\\u0A8D\\u0A8F-\\u0A91\\u0A93-\\u0AA8\\u0AAA-\\u0AB0\\u0AB2-\\u0AB3\\u0AB5-\\u0AB9\\u0ABD\\u0AD0\\u0AE0-\\u0AE1\\u0AF9\\u0B05-\\u0B0C\\u0B0F-\\u0B10\\u0B13-\\u0B28\\u0B2A-\\u0B30\\u0B32-\\u0B33\\u0B35-\\u0B39\\u0B3D\\u0B5C-\\u0B5D\\u0B5F-\\u0B61\\u0B71\\u0B83\\u0B85-\\u0B8A\\u0B8E-\\u0B90\\u0B92-\\u0B95\\u0B99-\\u0B9A\\u0B9C\\u0B9E-\\u0B9F\\u0BA3-\\u0BA4\\u0BA8-\\u0BAA\\u0BAE-\\u0BB9\\u0BD0\\u0C05-\\u0C0C\\u0C0E-\\u0C10\\u0C12-\\u0C28\\u0C2A-\\u0C39\\u0C3D\\u0C58-\\u0C5A\\u0C5C-\\u0C5D\\u0C60-\\u0C61\\u0C80\\u0C85-\\u0C8C\\u0C8E-\\u0C90\\u0C92-\\u0CA8\\u0CAA-\\u0CB3\\u0CB5-\\u0CB9\\u0CBD\\u0CDC-\\u0CDE\\u0CE0-\\u0CE1\\u0CF1-\\u0CF2\\u0D04-\\u0D0C\\u0D0E-\\u0D10\\u0D12-\\u0D3A\\u0D3D\\u0D4E\\u0D54-\\u0D56\\u0D5F-\\u0D61\\u0D7A-\\u0D7F\\u0D85-\\u0D96\\u0D9A-\\u0DB1\\u0DB3-\\u0DBB\\u0DBD\\u0DC0-\\u0DC6\\u0E01-\\u0E30\\u0E32-\\u0E33\\u0E40-\\u0E46\\u0E81-\\u0E82\\u0E84\\u0E86-\\u0E8A\\u0E8C-\\u0EA3\\u0EA5\\u0EA7-\\u0EB0\\u0EB2-\\u0EB3\\u0EBD\\u0EC0-\\u0EC4\\u0EC6\\u0EDC-\\u0EDF\\u0F00\\u0F40-\\u0F47\\u0F49-\\u0F6C\\u0F88-\\u0F8C\\u1000-\\u102A\\u103F\\u1050-\\u1055\\u105A-\\u105D\\u1061\\u1065-\\u1066\\u106E-\\u1070\\u1075-\\u1081\\u108E\\u10A0-\\u10C5\\u10C7\\u10CD\\u10D0-\\u10FA\\u10FC-\\u1248\\u124A-\\u124D\\u1250-\\u1256\\u1258\\u125A-\\u125D\\u1260-\\u1288\\u128A-\\u128D\\u1290-\\u12B0\\u12B2-\\u12B5\\u12B8-\\u12BE\\u12C0\\u12C2-\\u12C5\\u12C8-\\u12D6\\u12D8-\\u1310\\u1312-\\u1315\\u1318-\\u135A\\u1380-\\u138F\\u13A0-\\u13F5\\u13F8-\\u13FD\\u1401-\\u166C\\u166F-\\u167F\\u1681-\\u169A\\u16A0-\\u16EA\\u16F1-\\u16F8\\u1700-\\u1711\\u171F-\\u1731\\u1740-\\u1751\\u1760-\\u176C\\u176E-\\u1770\\u1780-\\u17B3\\u17D7\\u17DC\\u1820-\\u1878\\u1880-\\u1884\\u1887-\\u18A8\\u18AA\\u18B0-\\u18F5\\u1900-\\u191E\\u1950-\\u196D\\u1970-\\u1974\\u1980-\\u19AB\\u19B0-\\u19C9\\u1A00-\\u1A16\\u1A20-\\u1A54\\u1AA7\\u1B05-\\u1B33\\u1B45-\\u1B4C\\u1B83-\\u1BA0\\u1BAE-\\u1BAF\\u1BBA-\\u1BE5\\u1C00-\\u1C23\\u1C4D-\\u1C4F\\u1C5A-\\u1C7D\\u1C80-\\u1C8A\\u1C90-\\u1CBA\\u1CBD-\\u1CBF\\u1CE9-\\u1CEC\\u1CEE-\\u1CF3\\u1CF5-\\u1CF6\\u1CFA\\u1D00-\\u1DBF\\u1E00-\\u1F15\\u1F18-\\u1F1D\\u1F20-\\u1F45\\u1F48-\\u1F4D\\u1F50-\\u1F57\\u1F59\\u1F5B\\u1F5D\\u1F5F-\\u1F7D\\u1F80-\\u1FB4\\u1FB6-\\u1FBC\\u1FBE\\u1FC2-\\u1FC4\\u1FC6-\\u1FCC\\u1FD0-\\u1FD3\\u1FD6-\\u1FDB\\u1FE0-\\u1FEC\\u1FF2-\\u1FF4\\u1FF6-\\u1FFC\\u2071\\u207F\\u2090-\\u209C\\u2102\\u2107\\u210A-\\u2113\\u2115\\u2119-\\u211D\\u2124\\u2126\\u2128\\u212A-\\u212D\\u212F-\\u2139\\u213C-\\u213F\\u2145-\\u2149\\u214E\\u2183-\\u2184\\u2C00-\\u2CE4\\u2CEB-\\u2CEE\\u2CF2-\\u2CF3\\u2D00-\\u2D25\\u2D27\\u2D2D\\u2D30-\\u2D67\\u2D6F\\u2D80-\\u2D96\\u2DA0-\\u2DA6\\u2DA8-\\u2DAE\\u2DB0-\\u2DB6\\u2DB8-\\u2DBE\\u2DC0-\\u2DC6\\u2DC8-\\u2DCE\\u2DD0-\\u2DD6\\u2DD8-\\u2DDE\\u2E2F\\u3005-\\u3006\\u3031-\\u3035\\u303B-\\u303C\\u3041-\\u3096\\u309D-\\u309F\\u30A1-\\u30FA\\u30FC-\\u30FF\\u3105-\\u312F\\u3131-\\u318E\\u31A0-\\u31BF\\u31F0-\\u31FF\\u3400-\\u4DBF\\u4E00-\\uA48C\\uA4D0-\\uA4FD\\uA500-\\uA60C\\uA610-\\uA61F\\uA62A-\\uA62B\\uA640-\\uA66E\\uA67F-\\uA69D\\uA6A0-\\uA6E5\\uA717-\\uA71F\\uA722-\\uA788\\uA78B-\\uA7DC\\uA7F1-\\uA801\\uA803-\\uA805\\uA807-\\uA80A\\uA80C-\\uA822\\uA840-\\uA873\\uA882-\\uA8B3\\uA8F2-\\uA8F7\\uA8FB\\uA8FD-\\uA8FE\\uA90A-\\uA925\\uA930-\\uA946\\uA960-\\uA97C\\uA984-\\uA9B2\\uA9CF\\uA9E0-\\uA9E4\\uA9E6-\\uA9EF\\uA9FA-\\uA9FE\\uAA00-\\uAA28\\uAA40-\\uAA42\\uAA44-\\uAA4B\\uAA60-\\uAA76\\uAA7A\\uAA7E-\\uAAAF\\uAAB1\\uAAB5-\\uAAB6\\uAAB9-\\uAABD\\uAAC0\\uAAC2\\uAADB-\\uAADD\\uAAE0-\\uAAEA\\uAAF2-\\uAAF4\\uAB01-\\uAB06\\uAB09-\\uAB0E\\uAB11-\\uAB16\\uAB20-\\uAB26\\uAB28-\\uAB2E\\uAB30-\\uAB5A\\uAB5C-\\uAB69\\uAB70-\\uABE2\\uAC00-\\uD7A3\\uD7B0-\\uD7C6\\uD7CB-\\uD7FB\\uF900-\\uFA6D\\uFA70-\\uFAD9\\uFB00-\\uFB06\\uFB13-\\uFB17\\uFB1D\\uFB1F-\\uFB28\\uFB2A-\\uFB36\\uFB38-\\uFB3C\\uFB3E\\uFB40-\\uFB41\\uFB43-\\uFB44\\uFB46-\\uFBB1\\uFBD3-\\uFD3D\\uFD50-\\uFD8F\\uFD92-\\uFDC7\\uFDF0-\\uFDFB\\uFE70-\\uFE74\\uFE76-\\uFEFC\\uFF21-\\uFF3A\\uFF41-\\uFF5A\\uFF66-\\uFFBE\\uFFC2-\\uFFC7\\uFFCA-\\uFFCF\\uFFD2-\\uFFD7\\uFFDA-\\uFFDC\\u{10000}-\\u{1000B}\\u{1000D}-\\u{10026}\\u{10028}-\\u{1003A}\\u{1003C}-\\u{1003D}\\u{1003F}-\\u{1004D}\\u{10050}-\\u{1005D}\\u{10080}-\\u{100FA}\\u{10280}-\\u{1029C}\\u{102A0}-\\u{102D0}\\u{10300}-\\u{1031F}\\u{1032D}-\\u{10340}\\u{10342}-\\u{10349}\\u{10350}-\\u{10375}\\u{10380}-\\u{1039D}\\u{103A0}-\\u{103C3}\\u{103C8}-\\u{103CF}\\u{10400}-\\u{1049D}\\u{104B0}-\\u{104D3}\\u{104D8}-\\u{104FB}\\u{10500}-\\u{10527}\\u{10530}-\\u{10563}\\u{10570}-\\u{1057A}\\u{1057C}-\\u{1058A}\\u{1058C}-\\u{10592}\\u{10594}-\\u{10595}\\u{10597}-\\u{105A1}\\u{105A3}-\\u{105B1}\\u{105B3}-\\u{105B9}\\u{105BB}-\\u{105BC}\\u{105C0}-\\u{105F3}\\u{10600}-\\u{10736}\\u{10740}-\\u{10755}\\u{10760}-\\u{10767}\\u{10780}-\\u{10785}\\u{10787}-\\u{107B0}\\u{107B2}-\\u{107BA}\\u{10800}-\\u{10805}\\u{10808}\\u{1080A}-\\u{10835}\\u{10837}-\\u{10838}\\u{1083C}\\u{1083F}-\\u{10855}\\u{10860}-\\u{10876}\\u{10880}-\\u{1089E}\\u{108E0}-\\u{108F2}\\u{108F4}-\\u{108F5}\\u{10900}-\\u{10915}\\u{10920}-\\u{10939}\\u{10940}-\\u{10959}\\u{10980}-\\u{109B7}\\u{109BE}-\\u{109BF}\\u{10A00}\\u{10A10}-\\u{10A13}\\u{10A15}-\\u{10A17}\\u{10A19}-\\u{10A35}\\u{10A60}-\\u{10A7C}\\u{10A80}-\\u{10A9C}\\u{10AC0}-\\u{10AC7}\\u{10AC9}-\\u{10AE4}\\u{10B00}-\\u{10B35}\\u{10B40}-\\u{10B55}\\u{10B60}-\\u{10B72}\\u{10B80}-\\u{10B91}\\u{10C00}-\\u{10C48}\\u{10C80}-\\u{10CB2}\\u{10CC0}-\\u{10CF2}\\u{10D00}-\\u{10D23}\\u{10D4A}-\\u{10D65}\\u{10D6F}-\\u{10D85}\\u{10E80}-\\u{10EA9}\\u{10EB0}-\\u{10EB1}\\u{10EC2}-\\u{10EC7}\\u{10F00}-\\u{10F1C}\\u{10F27}\\u{10F30}-\\u{10F45}\\u{10F70}-\\u{10F81}\\u{10FB0}-\\u{10FC4}\\u{10FE0}-\\u{10FF6}\\u{11003}-\\u{11037}\\u{11071}-\\u{11072}\\u{11075}\\u{11083}-\\u{110AF}\\u{110D0}-\\u{110E8}\\u{11103}-\\u{11126}\\u{11144}\\u{11147}\\u{11150}-\\u{11172}\\u{11176}\\u{11183}-\\u{111B2}\\u{111C1}-\\u{111C4}\\u{111DA}\\u{111DC}\\u{11200}-\\u{11211}\\u{11213}-\\u{1122B}\\u{1123F}-\\u{11240}\\u{11280}-\\u{11286}\\u{11288}\\u{1128A}-\\u{1128D}\\u{1128F}-\\u{1129D}\\u{1129F}-\\u{112A8}\\u{112B0}-\\u{112DE}\\u{11305}-\\u{1130C}\\u{1130F}-\\u{11310}\\u{11313}-\\u{11328}\\u{1132A}-\\u{11330}\\u{11332}-\\u{11333}\\u{11335}-\\u{11339}\\u{1133D}\\u{11350}\\u{1135D}-\\u{11361}\\u{11380}-\\u{11389}\\u{1138B}\\u{1138E}\\u{11390}-\\u{113B5}\\u{113B7}\\u{113D1}\\u{113D3}\\u{11400}-\\u{11434}\\u{11447}-\\u{1144A}\\u{1145F}-\\u{11461}\\u{11480}-\\u{114AF}\\u{114C4}-\\u{114C5}\\u{114C7}\\u{11580}-\\u{115AE}\\u{115D8}-\\u{115DB}\\u{11600}-\\u{1162F}\\u{11644}\\u{11680}-\\u{116AA}\\u{116B8}\\u{11700}-\\u{1171A}\\u{11740}-\\u{11746}\\u{11800}-\\u{1182B}\\u{118A0}-\\u{118DF}\\u{118FF}-\\u{11906}\\u{11909}\\u{1190C}-\\u{11913}\\u{11915}-\\u{11916}\\u{11918}-\\u{1192F}\\u{1193F}\\u{11941}\\u{119A0}-\\u{119A7}\\u{119AA}-\\u{119D0}\\u{119E1}\\u{119E3}\\u{11A00}\\u{11A0B}-\\u{11A32}\\u{11A3A}\\u{11A50}\\u{11A5C}-\\u{11A89}\\u{11A9D}\\u{11AB0}-\\u{11AF8}\\u{11BC0}-\\u{11BE0}\\u{11C00}-\\u{11C08}\\u{11C0A}-\\u{11C2E}\\u{11C40}\\u{11C72}-\\u{11C8F}\\u{11D00}-\\u{11D06}\\u{11D08}-\\u{11D09}\\u{11D0B}-\\u{11D30}\\u{11D46}\\u{11D60}-\\u{11D65}\\u{11D67}-\\u{11D68}\\u{11D6A}-\\u{11D89}\\u{11D98}\\u{11DB0}-\\u{11DDB}\\u{11EE0}-\\u{11EF2}\\u{11F02}\\u{11F04}-\\u{11F10}\\u{11F12}-\\u{11F33}\\u{11FB0}\\u{12000}-\\u{12399}\\u{12480}-\\u{12543}\\u{12F90}-\\u{12FF0}\\u{13000}-\\u{1342F}\\u{13441}-\\u{13446}\\u{13460}-\\u{143FA}\\u{14400}-\\u{14646}\\u{16100}-\\u{1611D}\\u{16800}-\\u{16A38}\\u{16A40}-\\u{16A5E}\\u{16A70}-\\u{16ABE}\\u{16AD0}-\\u{16AED}\\u{16B00}-\\u{16B2F}\\u{16B40}-\\u{16B43}\\u{16B63}-\\u{16B77}\\u{16B7D}-\\u{16B8F}\\u{16D40}-\\u{16D6C}\\u{16E40}-\\u{16E7F}\\u{16EA0}-\\u{16EB8}\\u{16EBB}-\\u{16ED3}\\u{16F00}-\\u{16F4A}\\u{16F50}\\u{16F93}-\\u{16F9F}\\u{16FE0}-\\u{16FE1}\\u{16FE3}\\u{16FF2}-\\u{16FF3}\\u{17000}-\\u{18CD5}\\u{18CFF}-\\u{18D1E}\\u{18D80}-\\u{18DF2}\\u{1AFF0}-\\u{1AFF3}\\u{1AFF5}-\\u{1AFFB}\\u{1AFFD}-\\u{1AFFE}\\u{1B000}-\\u{1B122}\\u{1B132}\\u{1B150}-\\u{1B152}\\u{1B155}\\u{1B164}-\\u{1B167}\\u{1B170}-\\u{1B2FB}\\u{1BC00}-\\u{1BC6A}\\u{1BC70}-\\u{1BC7C}\\u{1BC80}-\\u{1BC88}\\u{1BC90}-\\u{1BC99}\\u{1D400}-\\u{1D454}\\u{1D456}-\\u{1D49C}\\u{1D49E}-\\u{1D49F}\\u{1D4A2}\\u{1D4A5}-\\u{1D4A6}\\u{1D4A9}-\\u{1D4AC}\\u{1D4AE}-\\u{1D4B9}\\u{1D4BB}\\u{1D4BD}-\\u{1D4C3}\\u{1D4C5}-\\u{1D505}\\u{1D507}-\\u{1D50A}\\u{1D50D}-\\u{1D514}\\u{1D516}-\\u{1D51C}\\u{1D51E}-\\u{1D539}\\u{1D53B}-\\u{1D53E}\\u{1D540}-\\u{1D544}\\u{1D546}\\u{1D54A}-\\u{1D550}\\u{1D552}-\\u{1D6A5}\\u{1D6A8}-\\u{1D6C0}\\u{1D6C2}-\\u{1D6DA}\\u{1D6DC}-\\u{1D6FA}\\u{1D6FC}-\\u{1D714}\\u{1D716}-\\u{1D734}\\u{1D736}-\\u{1D74E}\\u{1D750}-\\u{1D76E}\\u{1D770}-\\u{1D788}\\u{1D78A}-\\u{1D7A8}\\u{1D7AA}-\\u{1D7C2}\\u{1D7C4}-\\u{1D7CB}\\u{1DF00}-\\u{1DF1E}\\u{1DF25}-\\u{1DF2A}\\u{1E030}-\\u{1E06D}\\u{1E100}-\\u{1E12C}\\u{1E137}-\\u{1E13D}\\u{1E14E}\\u{1E290}-\\u{1E2AD}\\u{1E2C0}-\\u{1E2EB}\\u{1E4D0}-\\u{1E4EB}\\u{1E5D0}-\\u{1E5ED}\\u{1E5F0}\\u{1E6C0}-\\u{1E6DE}\\u{1E6E0}-\\u{1E6E2}\\u{1E6E4}-\\u{1E6E5}\\u{1E6E7}-\\u{1E6ED}\\u{1E6F0}-\\u{1E6F4}\\u{1E6FE}-\\u{1E6FF}\\u{1E7E0}-\\u{1E7E6}\\u{1E7E8}-\\u{1E7EB}\\u{1E7ED}-\\u{1E7EE}\\u{1E7F0}-\\u{1E7FE}\\u{1E800}-\\u{1E8C4}\\u{1E900}-\\u{1E943}\\u{1E94B}\\u{1EE00}-\\u{1EE03}\\u{1EE05}-\\u{1EE1F}\\u{1EE21}-\\u{1EE22}\\u{1EE24}\\u{1EE27}\\u{1EE29}-\\u{1EE32}\\u{1EE34}-\\u{1EE37}\\u{1EE39}\\u{1EE3B}\\u{1EE42}\\u{1EE47}\\u{1EE49}\\u{1EE4B}\\u{1EE4D}-\\u{1EE4F}\\u{1EE51}-\\u{1EE52}\\u{1EE54}\\u{1EE57}\\u{1EE59}\\u{1EE5B}\\u{1EE5D}\\u{1EE5F}\\u{1EE61}-\\u{1EE62}\\u{1EE64}\\u{1EE67}-\\u{1EE6A}\\u{1EE6C}-\\u{1EE72}\\u{1EE74}-\\u{1EE77}\\u{1EE79}-\\u{1EE7C}\\u{1EE7E}\\u{1EE80}-\\u{1EE89}\\u{1EE8B}-\\u{1EE9B}\\u{1EEA1}-\\u{1EEA3}\\u{1EEA5}-\\u{1EEA9}\\u{1EEAB}-\\u{1EEBB}\\u{20000}-\\u{2A6DF}\\u{2A700}-\\u{2B81D}\\u{2B820}-\\u{2CEAD}\\u{2CEB0}-\\u{2EBE0}\\u{2EBF0}-\\u{2EE5D}\\u{2F800}-\\u{2FA1D}\\u{30000}-\\u{3134A}\\u{31350}-\\u{33479}\\u0300-\\u036F\\u0483-\\u0489\\u0591-\\u05BD\\u05BF\\u05C1-\\u05C2\\u05C4-\\u05C5\\u05C7\\u0610-\\u061A\\u064B-\\u065F\\u0670\\u06D6-\\u06DC\\u06DF-\\u06E4\\u06E7-\\u06E8\\u06EA-\\u06ED\\u0711\\u0730-\\u074A\\u07A6-\\u07B0\\u07EB-\\u07F3\\u07FD\\u0816-\\u0819\\u081B-\\u0823\\u0825-\\u0827\\u0829-\\u082D\\u0859-\\u085B\\u0897-\\u089F\\u08CA-\\u08E1\\u08E3-\\u0903\\u093A-\\u093C\\u093E-\\u094F\\u0951-\\u0957\\u0962-\\u0963\\u0981-\\u0983\\u09BC\\u09BE-\\u09C4\\u09C7-\\u09C8\\u09CB-\\u09CD\\u09D7\\u09E2-\\u09E3\\u09FE\\u0A01-\\u0A03\\u0A3C\\u0A3E-\\u0A42\\u0A47-\\u0A48\\u0A4B-\\u0A4D\\u0A51\\u0A70-\\u0A71\\u0A75\\u0A81-\\u0A83\\u0ABC\\u0ABE-\\u0AC5\\u0AC7-\\u0AC9\\u0ACB-\\u0ACD\\u0AE2-\\u0AE3\\u0AFA-\\u0AFF\\u0B01-\\u0B03\\u0B3C\\u0B3E-\\u0B44\\u0B47-\\u0B48\\u0B4B-\\u0B4D\\u0B55-\\u0B57\\u0B62-\\u0B63\\u0B82\\u0BBE-\\u0BC2\\u0BC6-\\u0BC8\\u0BCA-\\u0BCD\\u0BD7\\u0C00-\\u0C04\\u0C3C\\u0C3E-\\u0C44\\u0C46-\\u0C48\\u0C4A-\\u0C4D\\u0C55-\\u0C56\\u0C62-\\u0C63\\u0C81-\\u0C83\\u0CBC\\u0CBE-\\u0CC4\\u0CC6-\\u0CC8\\u0CCA-\\u0CCD\\u0CD5-\\u0CD6\\u0CE2-\\u0CE3\\u0CF3\\u0D00-\\u0D03\\u0D3B-\\u0D3C\\u0D3E-\\u0D44\\u0D46-\\u0D48\\u0D4A-\\u0D4D\\u0D57\\u0D62-\\u0D63\\u0D81-\\u0D83\\u0DCA\\u0DCF-\\u0DD4\\u0DD6\\u0DD8-\\u0DDF\\u0DF2-\\u0DF3\\u0E31\\u0E34-\\u0E3A\\u0E47-\\u0E4E\\u0EB1\\u0EB4-\\u0EBC\\u0EC8-\\u0ECE\\u0F18-\\u0F19\\u0F35\\u0F37\\u0F39\\u0F3E-\\u0F3F\\u0F71-\\u0F84\\u0F86-\\u0F87\\u0F8D-\\u0F97\\u0F99-\\u0FBC\\u0FC6\\u102B-\\u103E\\u1056-\\u1059\\u105E-\\u1060\\u1062-\\u1064\\u1067-\\u106D\\u1071-\\u1074\\u1082-\\u108D\\u108F\\u109A-\\u109D\\u135D-\\u135F\\u1712-\\u1715\\u1732-\\u1734\\u1752-\\u1753\\u1772-\\u1773\\u17B4-\\u17D3\\u17DD\\u180B-\\u180D\\u180F\\u1885-\\u1886\\u18A9\\u1920-\\u192B\\u1930-\\u193B\\u1A17-\\u1A1B\\u1A55-\\u1A5E\\u1A60-\\u1A7C\\u1A7F\\u1AB0-\\u1ADD\\u1AE0-\\u1AEB\\u1B00-\\u1B04\\u1B34-\\u1B44\\u1B6B-\\u1B73\\u1B80-\\u1B82\\u1BA1-\\u1BAD\\u1BE6-\\u1BF3\\u1C24-\\u1C37\\u1CD0-\\u1CD2\\u1CD4-\\u1CE8\\u1CED\\u1CF4\\u1CF7-\\u1CF9\\u1DC0-\\u1DFF\\u20D0-\\u20F0\\u2CEF-\\u2CF1\\u2D7F\\u2DE0-\\u2DFF\\u302A-\\u302F\\u3099-\\u309A\\uA66F-\\uA672\\uA674-\\uA67D\\uA69E-\\uA69F\\uA6F0-\\uA6F1\\uA802\\uA806\\uA80B\\uA823-\\uA827\\uA82C\\uA880-\\uA881\\uA8B4-\\uA8C5\\uA8E0-\\uA8F1\\uA8FF\\uA926-\\uA92D\\uA947-\\uA953\\uA980-\\uA983\\uA9B3-\\uA9C0\\uA9E5\\uAA29-\\uAA36\\uAA43\\uAA4C-\\uAA4D\\uAA7B-\\uAA7D\\uAAB0\\uAAB2-\\uAAB4\\uAAB7-\\uAAB8\\uAABE-\\uAABF\\uAAC1\\uAAEB-\\uAAEF\\uAAF5-\\uAAF6\\uABE3-\\uABEA\\uABEC-\\uABED\\uFB1E\\uFE00-\\uFE0F\\uFE20-\\uFE2F\\u{101FD}\\u{102E0}\\u{10376}-\\u{1037A}\\u{10A01}-\\u{10A03}\\u{10A05}-\\u{10A06}\\u{10A0C}-\\u{10A0F}\\u{10A38}-\\u{10A3A}\\u{10A3F}\\u{10AE5}-\\u{10AE6}\\u{10D24}-\\u{10D27}\\u{10D69}-\\u{10D6D}\\u{10EAB}-\\u{10EAC}\\u{10EFA}-\\u{10EFF}\\u{10F46}-\\u{10F50}\\u{10F82}-\\u{10F85}\\u{11000}-\\u{11002}\\u{11038}-\\u{11046}\\u{11070}\\u{11073}-\\u{11074}\\u{1107F}-\\u{11082}\\u{110B0}-\\u{110BA}\\u{110C2}\\u{11100}-\\u{11102}\\u{11127}-\\u{11134}\\u{11145}-\\u{11146}\\u{11173}\\u{11180}-\\u{11182}\\u{111B3}-\\u{111C0}\\u{111C9}-\\u{111CC}\\u{111CE}-\\u{111CF}\\u{1122C}-\\u{11237}\\u{1123E}\\u{11241}\\u{112DF}-\\u{112EA}\\u{11300}-\\u{11303}\\u{1133B}-\\u{1133C}\\u{1133E}-\\u{11344}\\u{11347}-\\u{11348}\\u{1134B}-\\u{1134D}\\u{11357}\\u{11362}-\\u{11363}\\u{11366}-\\u{1136C}\\u{11370}-\\u{11374}\\u{113B8}-\\u{113C0}\\u{113C2}\\u{113C5}\\u{113C7}-\\u{113CA}\\u{113CC}-\\u{113D0}\\u{113D2}\\u{113E1}-\\u{113E2}\\u{11435}-\\u{11446}\\u{1145E}\\u{114B0}-\\u{114C3}\\u{115AF}-\\u{115B5}\\u{115B8}-\\u{115C0}\\u{115DC}-\\u{115DD}\\u{11630}-\\u{11640}\\u{116AB}-\\u{116B7}\\u{1171D}-\\u{1172B}\\u{1182C}-\\u{1183A}\\u{11930}-\\u{11935}\\u{11937}-\\u{11938}\\u{1193B}-\\u{1193E}\\u{11940}\\u{11942}-\\u{11943}\\u{119D1}-\\u{119D7}\\u{119DA}-\\u{119E0}\\u{119E4}\\u{11A01}-\\u{11A0A}\\u{11A33}-\\u{11A39}\\u{11A3B}-\\u{11A3E}\\u{11A47}\\u{11A51}-\\u{11A5B}\\u{11A8A}-\\u{11A99}\\u{11B60}-\\u{11B67}\\u{11C2F}-\\u{11C36}\\u{11C38}-\\u{11C3F}\\u{11C92}-\\u{11CA7}\\u{11CA9}-\\u{11CB6}\\u{11D31}-\\u{11D36}\\u{11D3A}\\u{11D3C}-\\u{11D3D}\\u{11D3F}-\\u{11D45}\\u{11D47}\\u{11D8A}-\\u{11D8E}\\u{11D90}-\\u{11D91}\\u{11D93}-\\u{11D97}\\u{11EF3}-\\u{11EF6}\\u{11F00}-\\u{11F01}\\u{11F03}\\u{11F34}-\\u{11F3A}\\u{11F3E}-\\u{11F42}\\u{11F5A}\\u{13440}\\u{13447}-\\u{13455}\\u{1611E}-\\u{1612F}\\u{16AF0}-\\u{16AF4}\\u{16B30}-\\u{16B36}\\u{16F4F}\\u{16F51}-\\u{16F87}\\u{16F8F}-\\u{16F92}\\u{16FE4}\\u{16FF0}-\\u{16FF1}\\u{1BC9D}-\\u{1BC9E}\\u{1CF00}-\\u{1CF2D}\\u{1CF30}-\\u{1CF46}\\u{1D165}-\\u{1D169}\\u{1D16D}-\\u{1D172}\\u{1D17B}-\\u{1D182}\\u{1D185}-\\u{1D18B}\\u{1D1AA}-\\u{1D1AD}\\u{1D242}-\\u{1D244}\\u{1DA00}-\\u{1DA36}\\u{1DA3B}-\\u{1DA6C}\\u{1DA75}\\u{1DA84}\\u{1DA9B}-\\u{1DA9F}\\u{1DAA1}-\\u{1DAAF}\\u{1E000}-\\u{1E006}\\u{1E008}-\\u{1E018}\\u{1E01B}-\\u{1E021}\\u{1E023}-\\u{1E024}\\u{1E026}-\\u{1E02A}\\u{1E08F}\\u{1E130}-\\u{1E136}\\u{1E2AE}\\u{1E2EC}-\\u{1E2EF}\\u{1E4EC}-\\u{1E4EF}\\u{1E5EE}-\\u{1E5EF}\\u{1E6E3}\\u{1E6E6}\\u{1E6EE}-\\u{1E6EF}\\u{1E6F5}\\u{1E8D0}-\\u{1E8D6}\\u{1E944}-\\u{1E94A}\\u{E0100}-\\u{E01EF}\\u0030-\\u0039\\u00B2-\\u00B3\\u00B9\\u00BC-\\u00BE\\u0660-\\u0669\\u06F0-\\u06F9\\u07C0-\\u07C9\\u0966-\\u096F\\u09E6-\\u09EF\\u09F4-\\u09F9\\u0A66-\\u0A6F\\u0AE6-\\u0AEF\\u0B66-\\u0B6F\\u0B72-\\u0B77\\u0BE6-\\u0BF2\\u0C66-\\u0C6F\\u0C78-\\u0C7E\\u0CE6-\\u0CEF\\u0D58-\\u0D5E\\u0D66-\\u0D78\\u0DE6-\\u0DEF\\u0E50-\\u0E59\\u0ED0-\\u0ED9\\u0F20-\\u0F33\\u1040-\\u1049\\u1090-\\u1099\\u1369-\\u137C\\u16EE-\\u16F0\\u17E0-\\u17E9\\u17F0-\\u17F9\\u1810-\\u1819\\u1946-\\u194F\\u19D0-\\u19DA\\u1A80-\\u1A89\\u1A90-\\u1A99\\u1B50-\\u1B59\\u1BB0-\\u1BB9\\u1C40-\\u1C49\\u1C50-\\u1C59\\u2070\\u2074-\\u2079\\u2080-\\u2089\\u2150-\\u2182\\u2185-\\u2189\\u2460-\\u249B\\u24EA-\\u24FF\\u2776-\\u2793\\u2CFD\\u3007\\u3021-\\u3029\\u3038-\\u303A\\u3192-\\u3195\\u3220-\\u3229\\u3248-\\u324F\\u3251-\\u325F\\u3280-\\u3289\\u32B1-\\u32BF\\uA620-\\uA629\\uA6E6-\\uA6EF\\uA830-\\uA835\\uA8D0-\\uA8D9\\uA900-\\uA909\\uA9D0-\\uA9D9\\uA9F0-\\uA9F9\\uAA50-\\uAA59\\uABF0-\\uABF9\\uFF10-\\uFF19\\u{10107}-\\u{10133}\\u{10140}-\\u{10178}\\u{1018A}-\\u{1018B}\\u{102E1}-\\u{102FB}\\u{10320}-\\u{10323}\\u{10341}\\u{1034A}\\u{103D1}-\\u{103D5}\\u{104A0}-\\u{104A9}\\u{10858}-\\u{1085F}\\u{10879}-\\u{1087F}\\u{108A7}-\\u{108AF}\\u{108FB}-\\u{108FF}\\u{10916}-\\u{1091B}\\u{109BC}-\\u{109BD}\\u{109C0}-\\u{109CF}\\u{109D2}-\\u{109FF}\\u{10A40}-\\u{10A48}\\u{10A7D}-\\u{10A7E}\\u{10A9D}-\\u{10A9F}\\u{10AEB}-\\u{10AEF}\\u{10B58}-\\u{10B5F}\\u{10B78}-\\u{10B7F}\\u{10BA9}-\\u{10BAF}\\u{10CFA}-\\u{10CFF}\\u{10D30}-\\u{10D39}\\u{10D40}-\\u{10D49}\\u{10E60}-\\u{10E7E}\\u{10F1D}-\\u{10F26}\\u{10F51}-\\u{10F54}\\u{10FC5}-\\u{10FCB}\\u{11052}-\\u{1106F}\\u{110F0}-\\u{110F9}\\u{11136}-\\u{1113F}\\u{111D0}-\\u{111D9}\\u{111E1}-\\u{111F4}\\u{112F0}-\\u{112F9}\\u{11450}-\\u{11459}\\u{114D0}-\\u{114D9}\\u{11650}-\\u{11659}\\u{116C0}-\\u{116C9}\\u{116D0}-\\u{116E3}\\u{11730}-\\u{1173B}\\u{118E0}-\\u{118F2}\\u{11950}-\\u{11959}\\u{11BF0}-\\u{11BF9}\\u{11C50}-\\u{11C6C}\\u{11D50}-\\u{11D59}\\u{11DA0}-\\u{11DA9}\\u{11DE0}-\\u{11DE9}\\u{11F50}-\\u{11F59}\\u{11FC0}-\\u{11FD4}\\u{12400}-\\u{1246E}\\u{16130}-\\u{16139}\\u{16A60}-\\u{16A69}\\u{16AC0}-\\u{16AC9}\\u{16B50}-\\u{16B59}\\u{16B5B}-\\u{16B61}\\u{16D70}-\\u{16D79}\\u{16E80}-\\u{16E96}\\u{16FF4}-\\u{16FF6}\\u{1CCF0}-\\u{1CCF9}\\u{1D2C0}-\\u{1D2D3}\\u{1D2E0}-\\u{1D2F3}\\u{1D360}-\\u{1D378}\\u{1D7CE}-\\u{1D7FF}\\u{1E140}-\\u{1E149}\\u{1E2F0}-\\u{1E2F9}\\u{1E4F0}-\\u{1E4F9}\\u{1E5F1}-\\u{1E5FA}\\u{1E8C7}-\\u{1E8CF}\\u{1E950}-\\u{1E959}\\u{1EC71}-\\u{1ECAB}\\u{1ECAD}-\\u{1ECAF}\\u{1ECB1}-\\u{1ECB4}\\u{1ED01}-\\u{1ED2D}\\u{1ED2F}-\\u{1ED3D}\\u{1F100}-\\u{1F10C}\\u{1FBF0}-\\u{1FBF9}_]+", "gu"),
            c4 = new WeakSet;

        function c5() {
            let {
                isCaseSensitive: a = !1,
                ignoreDiacritics: b = !1,
                tokenize: c
            } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, d = function(a) {
                if ("function" == typeof a) {
                    let b = !1;
                    return c => {
                        let d = a(c);
                        if (!b && (b = !0, !Array.isArray(d) || d.some(a => "string" != typeof a))) throw Error("[Fuse] tokenize function must return string[]; received ".concat(Array.isArray(d) ? "array containing non-strings" : typeof d, "."));
                        return d
                    }
                }
                return a instanceof RegExp ? (!a.global && (c4.has(a) || (c4.add(a), console.warn("[Fuse] tokenize regex ".concat(a, " lacks the global flag; only the first match per text will be returned. Add the 'g' flag.")))), b => b.match(a) || []) : a => a.match(c3) || []
            }(c);
            return {
                tokenize: c => (a || (c = c.toLowerCase()), b && (c = cP(c)), d(c))
            }
        }

        function c6(a, b, c, d) {
            let e = d.tokenize(b);
            if (!e.length) return;
            a.fieldCount++, a.docFieldCount.set(c, (a.docFieldCount.get(c) || 0) + 1);
            let f = new Set(e),
                g = a.docTermFieldHits.get(c);
            for (let b of (g || (g = new Map, a.docTermFieldHits.set(c, g)), f)) g.set(b, (g.get(b) || 0) + 1), a.df.set(b, (a.df.get(b) || 0) + 1)
        }

        function c7(a, b, c, d) {
            let {
                i: e,
                v: f,
                $: g
            } = b;
            if (void 0 !== f) return void c6(a, f, e, d);
            if (g)
                for (let b = 0; b < c; b++) {
                    let c = g[b];
                    if (c)
                        if (Array.isArray(c))
                            for (let b of c) c6(a, b.v, e, d);
                        else c6(a, c.v, e, d)
                }
        }

        function c8(a, b) {
            if (0 === b.length) return;
            let c = Array.from(new Set(b)).sort((a, b) => a - b);
            for (let b of c) ! function(a, b) {
                let c = a.docFieldCount.get(b);
                if (void 0 === c) return;
                a.fieldCount -= c, a.docFieldCount.delete(b);
                let d = a.docTermFieldHits.get(b);
                if (d) {
                    for (let [b, c] of d) {
                        let d = (a.df.get(b) || 0) - c;
                        d <= 0 ? a.df.delete(b) : a.df.set(b, d)
                    }
                    a.docTermFieldHits.delete(b)
                }
            }(a, b);
            let d = a => {
                    let b = 0,
                        d = c.length;
                    for (; b < d;) {
                        let e = b + d >>> 1;
                        c[e] < a ? b = e + 1 : d = e
                    }
                    return a - b
                },
                e = c[0],
                f = new Map;
            for (let [b, c] of a.docFieldCount) f.set(b > e ? d(b) : b, c);
            a.docFieldCount = f;
            let g = new Map;
            for (let [b, c] of a.docTermFieldHits) g.set(b > e ? d(b) : b, c);
            a.docTermFieldHits = g
        }
        class c9 {
            _getSearcher(a) {
                if (this._lastQuery === a) return this._lastSearcher;
                let b = cX(a, this._invertedIndex ? {
                    ...this.options,
                    _invertedIndex: this._invertedIndex
                } : this.options);
                return this._lastQuery = a, this._lastSearcher = b, b
            }
            setCollection(a, b) {
                if (this._docs = a, b && !(b instanceof cK)) throw Error("Incorrect 'index' type");
                if (this._myIndex = b || cL(this.options.keys, this._docs, {
                        getFn: this.options.getFn,
                        fieldNormWeight: this.options.fieldNormWeight
                    }), this.options.useTokenSearch) {
                    let a = c5({
                        isCaseSensitive: this.options.isCaseSensitive,
                        ignoreDiacritics: this.options.ignoreDiacritics,
                        tokenize: this.options.tokenize
                    });
                    this._invertedIndex = function(a, b, c) {
                        let d = {
                            fieldCount: 0,
                            df: new Map,
                            docFieldCount: new Map,
                            docTermFieldHits: new Map
                        };
                        for (let e of a) c7(d, e, b, c);
                        return d
                    }(this._myIndex.records, this._myIndex.keys.length, a)
                }
                this._invalidateSearcherCache()
            }
            add(a) {
                if (!cA(a)) return;
                this._docs.push(a);
                let b = this._myIndex.add(a, this._docs.length - 1);
                if (this._invertedIndex && b) {
                    let a = c5({
                        isCaseSensitive: this.options.isCaseSensitive,
                        ignoreDiacritics: this.options.ignoreDiacritics,
                        tokenize: this.options.tokenize
                    });
                    c7(this._invertedIndex, b, this._myIndex.keys.length, a)
                }
                this._invalidateSearcherCache()
            }
            remove() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : () => !1,
                    b = [],
                    c = [];
                for (let d = 0, e = this._docs.length; d < e; d += 1) a(this._docs[d], d) && (b.push(this._docs[d]), c.push(d));
                if (c.length) {
                    this._invertedIndex && c8(this._invertedIndex, c);
                    let a = new Set(c);
                    this._docs = this._docs.filter((b, c) => !a.has(c)), this._myIndex.removeAll(c), this._invalidateSearcherCache()
                }
                return b
            }
            removeAt(a) {
                if (!Number.isInteger(a) || a < 0 || a >= this._docs.length) throw Error(cD);
                this._invertedIndex && c8(this._invertedIndex, [a]);
                let b = this._docs.splice(a, 1)[0];
                return this._myIndex.removeAt(a), this._invalidateSearcherCache(), b
            }
            _invalidateSearcherCache() {
                this._lastQuery = null, this._lastSearcher = null
            }
            getIndex() {
                return this._myIndex
            }
            search(a, b) {
                let c, {
                        limit: d = -1
                    } = b || {},
                    {
                        includeMatches: e,
                        includeScore: f,
                        shouldSort: g,
                        sortFn: h,
                        ignoreFieldNorm: i
                    } = this.options;
                if (cx(a) && !a.trim()) {
                    let a = this._docs.map((a, b) => ({
                        item: a,
                        refIndex: b
                    }));
                    return cy(d) && d > -1 && (a = a.slice(0, d)), a
                }
                if (cy(d) && d > 0 && cx(a)) {
                    let b = new c2(d);
                    cx(this._docs[0]) ? this._searchStringList(a, {
                        heap: b,
                        ignoreFieldNorm: i
                    }) : this._searchObjectList(a, {
                        heap: b,
                        ignoreFieldNorm: i
                    }), c = b.extractSorted(h)
                } else ! function(a, b) {
                    let {
                        ignoreFieldNorm: c = cJ.ignoreFieldNorm
                    } = b;
                    a.forEach(a => {
                        a.score = c1(a.matches, {
                            ignoreFieldNorm: c
                        })
                    })
                }(c = cx(a) ? cx(this._docs[0]) ? this._searchStringList(a) : this._searchObjectList(a) : this._searchLogical(a), {
                    ignoreFieldNorm: i
                }), g && c.sort(h), cy(d) && d > -1 && (c = c.slice(0, d));
                return function(a, b) {
                    let {
                        includeMatches: c = cJ.includeMatches,
                        includeScore: d = cJ.includeScore
                    } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    return a.map(a => {
                        let e, {
                                idx: f
                            } = a,
                            g = {
                                item: b[f],
                                refIndex: f
                            };
                        return c && (e = [], a.matches.forEach(a => {
                            if (!cA(a.indices) || !a.indices.length) return;
                            let b = {
                                indices: a.indices,
                                value: a.value
                            };
                            a.key && (b.key = a.key.id), a.idx > -1 && (b.refIndex = a.idx), e.push(b)
                        }), g.matches = e), d && (g.score = a.score), g
                    })
                }(c, this._docs, {
                    includeMatches: e,
                    includeScore: f
                })
            }
            _searchStringList(a) {
                let {
                    heap: b,
                    ignoreFieldNorm: c
                } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, d = this._getSearcher(a), e = this.options.useTokenSearch && "all" === this.options.tokenMatch, {
                    records: f
                } = this._myIndex, g = b ? null : [];
                return f.forEach(a => {
                    let {
                        v: f,
                        i: h,
                        n: i
                    } = a;
                    if (!cA(f)) return;
                    let j = d.searchIn(f);
                    if (j.isMatch) {
                        let a = {
                            score: j.score,
                            value: f,
                            norm: i,
                            indices: j.indices
                        };
                        e && (a.matchedMask = j.matchedMask, a.matchedTerms = j.matchedTerms, a.termCount = j.termCount);
                        let d = [a];
                        if (!e || this._coversAllTokens(d)) {
                            let a = {
                                item: f,
                                idx: h,
                                matches: d
                            };
                            b ? (a.score = c1(a.matches, {
                                ignoreFieldNorm: c
                            }), b.shouldInsert(a.score) && b.insert(a)) : g.push(a)
                        }
                    }
                }), g
            }
            _searchLogical(a) {
                let b = c0(a, this.options),
                    c = (a, b, d) => {
                        if (!("children" in a)) {
                            let c, {
                                keyId: e,
                                searcher: f
                            } = a;
                            return (null === e ? (c = [], this._myIndex.keys.forEach((a, d) => {
                                c.push(...this._findMatches({
                                    key: a,
                                    value: b[d],
                                    searcher: f
                                }))
                            })) : c = this._findMatches({
                                key: this._keyStore.get(e),
                                value: this._myIndex.getValueForItemAtKeyId(b, e),
                                searcher: f
                            }), c && c.length) ? [{
                                idx: d,
                                item: b,
                                matches: c
                            }] : []
                        }
                        let {
                            children: e,
                            operator: f
                        } = a, g = [];
                        for (let a = 0, h = e.length; a < h; a += 1) {
                            let h = c(e[a], b, d);
                            if (h.length) g.push(...h);
                            else if (f === cY) return []
                        }
                        return g
                    },
                    d = this._myIndex.records,
                    e = new Map,
                    f = [];
                return d.forEach(a => {
                    let {
                        $: d,
                        i: g
                    } = a;
                    if (cA(d)) {
                        let a = c(b, d, g);
                        a.length && (e.has(g) || (e.set(g, {
                            idx: g,
                            item: d,
                            matches: []
                        }), f.push(e.get(g))), a.forEach(a => {
                            let {
                                matches: b
                            } = a;
                            e.get(g).matches.push(...b)
                        }))
                    }
                }), f
            }
            _searchObjectList(a) {
                let {
                    heap: b,
                    ignoreFieldNorm: c
                } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, d = this._getSearcher(a), e = this.options.useTokenSearch && "all" === this.options.tokenMatch, {
                    keys: f,
                    records: g
                } = this._myIndex, h = b ? null : [];
                return g.forEach(a => {
                    let {
                        $: g,
                        i: i
                    } = a;
                    if (!cA(g)) return;
                    let j = [],
                        k = !1,
                        l = !1;
                    if (f.forEach((a, b) => {
                            let c = this._findMatches({
                                key: a,
                                value: g[b],
                                searcher: d
                            });
                            c.length ? (j.push(...c), c[0].hasInverse && (l = !0)) : k = !0
                        }), (!l || !k) && j.length && (!e || this._coversAllTokens(j))) {
                        let a = {
                            idx: i,
                            item: g,
                            matches: j
                        };
                        b ? (a.score = c1(a.matches, {
                            ignoreFieldNorm: c
                        }), b.shouldInsert(a.score) && b.insert(a)) : h.push(a)
                    }
                }), h
            }
            _findMatches(a) {
                let {
                    key: b,
                    value: c,
                    searcher: d
                } = a;
                if (!cA(c)) return [];
                let e = [];
                if (cv(c)) c.forEach(a => {
                    let {
                        v: c,
                        i: f,
                        n: g
                    } = a;
                    if (!cA(c)) return;
                    let h = d.searchIn(c);
                    if (h.isMatch) {
                        let a = {
                            score: h.score,
                            key: b,
                            value: c,
                            idx: f,
                            norm: g,
                            indices: h.indices,
                            hasInverse: h.hasInverse
                        };
                        void 0 !== h.termCount && (a.matchedMask = h.matchedMask, a.matchedTerms = h.matchedTerms, a.termCount = h.termCount), e.push(a)
                    }
                });
                else {
                    let {
                        v: a,
                        n: f
                    } = c, g = d.searchIn(a);
                    if (g.isMatch) {
                        let c = {
                            score: g.score,
                            key: b,
                            value: a,
                            norm: f,
                            indices: g.indices,
                            hasInverse: g.hasInverse
                        };
                        void 0 !== g.termCount && (c.matchedMask = g.matchedMask, c.matchedTerms = g.matchedTerms, c.termCount = g.termCount), e.push(c)
                    }
                }
                return e
            }
            _coversAllTokens(a) {
                let b = a.length ? a[0].termCount : void 0;
                if (void 0 === b) return !0;
                if (b <= 31) {
                    let c = 0;
                    for (let b = 0; b < a.length; b++) c |= a[b].matchedMask || 0;
                    return c === 2 ** b - 1
                }
                let c = new Set;
                for (let b = 0; b < a.length; b++) {
                    let d = a[b].matchedTerms;
                    if (d)
                        for (let a of d) c.add(a)
                }
                return c.size === b
            }
            constructor(a, b, c) {
                this.options = {
                    ...cJ,
                    ...b
                }, this.options.useExtendedSearch, this.options.useTokenSearch, this._keyStore = new cF(this.options.keys), this._docs = a, this._myIndex = null, this._invertedIndex = null, this.setCollection(a, c), this._lastQuery = null, this._lastSearcher = null
            }
        }
        c9.version = "7.4.0", c9.createIndex = cL, c9.parseIndex = function(a) {
            let {
                getFn: b = cJ.getFn,
                fieldNormWeight: c = cJ.fieldNormWeight
            } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, {
                keys: d,
                records: e
            } = a, f = new cK({
                getFn: b,
                fieldNormWeight: c
            });
            return f.setKeys(d), f.setIndexRecords(e), f
        }, c9.config = cJ, c9.match = function(a, b, c) {
            if (c && c.useTokenSearch) throw Error("Fuse.match does not support useTokenSearch: token search requires corpus-level statistics (df, fieldCount) that a one-off string comparison does not have. Use new Fuse(...).search(...) instead.");
            return cX(a, {
                ...cJ,
                ...c
            }).searchIn(b)
        }, c9.parseQuery = c0, cW(class {
            static condition(a, b) {
                return b.useExtendedSearch
            }
            searchIn(a) {
                let b = this.query;
                if (!b) return {
                    isMatch: !1,
                    score: 1
                };
                let {
                    includeMatches: c,
                    isCaseSensitive: d,
                    ignoreDiacritics: e
                } = this.options;
                a = d ? a : a.toLowerCase(), a = e ? cP(a) : a;
                let f = 0,
                    g = [],
                    h = 0,
                    i = !1;
                for (let d = 0, e = b.length; d < e; d += 1) {
                    let e = b[d];
                    g.length = 0, f = 0, i = !1;
                    for (let b = 0, d = e.length; b < d; b += 1) {
                        let d = e[b],
                            {
                                isMatch: j,
                                indices: k,
                                score: l
                            } = d.search(a);
                        if (j) f += 1, h += l, d.type.startsWith("inverse") && (i = !0), c && (cR.has(d.type) ? g.push(...k) : g.push(k));
                        else {
                            h = 0, f = 0, g.length = 0, i = !1;
                            break
                        }
                    }
                    if (f) {
                        let a = {
                            isMatch: !0,
                            score: h / f
                        };
                        return i && (a.hasInverse = !0), c && (a.indices = cM(g)), a
                    }
                }
                return {
                    isMatch: !1,
                    score: 1
                }
            }
            constructor(a, {
                isCaseSensitive: b = cJ.isCaseSensitive,
                ignoreDiacritics: c = cJ.ignoreDiacritics,
                includeMatches: d = cJ.includeMatches,
                minMatchCharLength: e = cJ.minMatchCharLength,
                ignoreLocation: f = cJ.ignoreLocation,
                findAllMatches: g = cJ.findAllMatches,
                location: h = cJ.location,
                threshold: i = cJ.threshold,
                distance: j = cJ.distance
            } = {}) {
                this.query = null, this.options = {
                    isCaseSensitive: b,
                    ignoreDiacritics: c,
                    includeMatches: d,
                    minMatchCharLength: e,
                    findAllMatches: g,
                    ignoreLocation: f,
                    location: h,
                    threshold: i,
                    distance: j
                }, a = b ? a : a.toLowerCase(), a = c ? cP(a) : a, this.pattern = a, this.query = function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return a.replace(/\\\|/g, "\0").split("|").map(a => {
                        let c = (function(a) {
                                let b = [],
                                    c = a.length,
                                    d = 0;
                                for (; d < c;) {
                                    for (; d < c && " " === a[d];) d++;
                                    if (d >= c) break;
                                    let e = d;
                                    for (; e < c && " " !== a[e] && '"' !== a[e];) e++;
                                    if (e < c && '"' === a[e]) {
                                        for (e++; e < c;) {
                                            if ('"' === a[e]) {
                                                let b = e + 1;
                                                if (b >= c || " " === a[b]) {
                                                    e++;
                                                    break
                                                }
                                                if ("$" === a[b] && (b + 1 >= c || " " === a[b + 1])) {
                                                    e += 2;
                                                    break
                                                }
                                            }
                                            e++
                                        }
                                        b.push(a.substring(d, e)), d = e
                                    } else {
                                        for (; e < c && " " !== a[e];) e++;
                                        b.push(a.substring(d, e)), d = e
                                    }
                                }
                                return b
                            })(a.replace(/\u0000/g, "|").trim()).filter(a => a && !!a.trim()),
                            d = [];
                        for (let a = 0, e = c.length; a < e; a += 1) {
                            let e = c[a],
                                f = !1,
                                g = -1;
                            for (; !f && ++g < cT;) {
                                let a = cS[g],
                                    c = cU(e, a.multiRegex);
                                c && (d.push(a.create(c, b)), f = !0)
                            }
                            if (!f)
                                for (g = -1; ++g < cT;) {
                                    let a = cS[g],
                                        c = cU(e, a.singleRegex);
                                    if (c) {
                                        d.push(a.create(c, b));
                                        break
                                    }
                                }
                        }
                        return d
                    })
                }(this.pattern, this.options)
            }
        }), cW(class {
            static condition(a, b) {
                return b.useTokenSearch
            }
            searchIn(a) {
                if (!this.termSearchers.length) return {
                    isMatch: !1,
                    score: 1
                };
                let b = [],
                    c = 0,
                    d = 0,
                    e = 0,
                    f = 0,
                    g = this.combineAll && !this.useMask ? new Set : null;
                for (let h = 0; h < this.termSearchers.length; h++) {
                    let i = this.termSearchers[h].searchIn(a),
                        j = this.idfWeights[h];
                    d += j, i.isMatch && (e++, c += j * (1 - i.score), i.indices && b.push(...i.indices), this.combineAll && (this.useMask ? f |= 1 << h : g.add(h)))
                }
                if (0 === e) return {
                    isMatch: !1,
                    score: 1
                };
                let h = {
                    isMatch: !0,
                    score: Math.max(.001, d > 0 ? 1 - c / d : 0)
                };
                return this.options.includeMatches && b.length && (h.indices = cM(b)), this.combineAll && (this.useMask ? h.matchedMask = f : h.matchedTerms = g, h.termCount = this.numTerms), h
            }
            constructor(a, b) {
                this.options = b, this.analyzer = c5({
                    isCaseSensitive: b.isCaseSensitive,
                    ignoreDiacritics: b.ignoreDiacritics,
                    tokenize: b.tokenize
                });
                let c = this.analyzer.tokenize(a),
                    {
                        df: d,
                        fieldCount: e
                    } = b._invertedIndex;
                for (let a of (this.termSearchers = [], this.idfWeights = [], c)) {
                    this.termSearchers.push(new cQ(a, {
                        location: b.location,
                        threshold: b.threshold,
                        distance: b.distance,
                        includeMatches: b.includeMatches,
                        findAllMatches: b.findAllMatches,
                        minMatchCharLength: b.minMatchCharLength,
                        isCaseSensitive: b.isCaseSensitive,
                        ignoreDiacritics: b.ignoreDiacritics,
                        ignoreLocation: !0
                    }));
                    let c = d.get(a) || 0,
                        f = Math.log(1 + (e - c + .5) / (c + .5));
                    this.idfWeights.push(f)
                }
                this.combineAll = "all" === b.tokenMatch, this.numTerms = this.termSearchers.length, this.useMask = this.numTerms <= 31
            }
        }), c9.use = function() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            b.forEach(a => cW(a))
        };
        let da = function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return b.filter(a => a.length > 0).map((a, b) => 0 === b ? a.replace(/\/+$/, "") : a.replaceAll(/^\/+|\/+$/g, "")).join("/")
            },
            db = () => "titles" === b.default.env.recommendedSearchType || "scoredTitles" === b.default.env.recommendedSearchType || "m1ReleaseVariant1" === b.default.env.recommendedSearchType || "m1ReleaseVariant2" === b.default.env.recommendedSearchType,
            dc = () => "scoredTitles" === b.default.env.recommendedSearchType || "m1ReleaseVariant1" === b.default.env.recommendedSearchType || "m1ReleaseVariant2" === b.default.env.recommendedSearchType,
            dd = a => 1 / (12.5 + a),
            de = a => a.replaceAll(RegExp("[^\\u0041-\\u005A\\u0061-\\u007A\\u00AA\\u00B5\\u00BA\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02C1\\u02C6-\\u02D1\\u02E0-\\u02E4\\u02EC\\u02EE\\u0370-\\u0374\\u0376-\\u0377\\u037A-\\u037D\\u037F\\u0386\\u0388-\\u038A\\u038C\\u038E-\\u03A1\\u03A3-\\u03F5\\u03F7-\\u0481\\u048A-\\u052F\\u0531-\\u0556\\u0559\\u0560-\\u0588\\u05D0-\\u05EA\\u05EF-\\u05F2\\u0620-\\u064A\\u066E-\\u066F\\u0671-\\u06D3\\u06D5\\u06E5-\\u06E6\\u06EE-\\u06EF\\u06FA-\\u06FC\\u06FF\\u0710\\u0712-\\u072F\\u074D-\\u07A5\\u07B1\\u07CA-\\u07EA\\u07F4-\\u07F5\\u07FA\\u0800-\\u0815\\u081A\\u0824\\u0828\\u0840-\\u0858\\u0860-\\u086A\\u0870-\\u0887\\u0889-\\u088F\\u08A0-\\u08C9\\u0904-\\u0939\\u093D\\u0950\\u0958-\\u0961\\u0971-\\u0980\\u0985-\\u098C\\u098F-\\u0990\\u0993-\\u09A8\\u09AA-\\u09B0\\u09B2\\u09B6-\\u09B9\\u09BD\\u09CE\\u09DC-\\u09DD\\u09DF-\\u09E1\\u09F0-\\u09F1\\u09FC\\u0A05-\\u0A0A\\u0A0F-\\u0A10\\u0A13-\\u0A28\\u0A2A-\\u0A30\\u0A32-\\u0A33\\u0A35-\\u0A36\\u0A38-\\u0A39\\u0A59-\\u0A5C\\u0A5E\\u0A72-\\u0A74\\u0A85-\\u0A8D\\u0A8F-\\u0A91\\u0A93-\\u0AA8\\u0AAA-\\u0AB0\\u0AB2-\\u0AB3\\u0AB5-\\u0AB9\\u0ABD\\u0AD0\\u0AE0-\\u0AE1\\u0AF9\\u0B05-\\u0B0C\\u0B0F-\\u0B10\\u0B13-\\u0B28\\u0B2A-\\u0B30\\u0B32-\\u0B33\\u0B35-\\u0B39\\u0B3D\\u0B5C-\\u0B5D\\u0B5F-\\u0B61\\u0B71\\u0B83\\u0B85-\\u0B8A\\u0B8E-\\u0B90\\u0B92-\\u0B95\\u0B99-\\u0B9A\\u0B9C\\u0B9E-\\u0B9F\\u0BA3-\\u0BA4\\u0BA8-\\u0BAA\\u0BAE-\\u0BB9\\u0BD0\\u0C05-\\u0C0C\\u0C0E-\\u0C10\\u0C12-\\u0C28\\u0C2A-\\u0C39\\u0C3D\\u0C58-\\u0C5A\\u0C5C-\\u0C5D\\u0C60-\\u0C61\\u0C80\\u0C85-\\u0C8C\\u0C8E-\\u0C90\\u0C92-\\u0CA8\\u0CAA-\\u0CB3\\u0CB5-\\u0CB9\\u0CBD\\u0CDC-\\u0CDE\\u0CE0-\\u0CE1\\u0CF1-\\u0CF2\\u0D04-\\u0D0C\\u0D0E-\\u0D10\\u0D12-\\u0D3A\\u0D3D\\u0D4E\\u0D54-\\u0D56\\u0D5F-\\u0D61\\u0D7A-\\u0D7F\\u0D85-\\u0D96\\u0D9A-\\u0DB1\\u0DB3-\\u0DBB\\u0DBD\\u0DC0-\\u0DC6\\u0E01-\\u0E30\\u0E32-\\u0E33\\u0E40-\\u0E46\\u0E81-\\u0E82\\u0E84\\u0E86-\\u0E8A\\u0E8C-\\u0EA3\\u0EA5\\u0EA7-\\u0EB0\\u0EB2-\\u0EB3\\u0EBD\\u0EC0-\\u0EC4\\u0EC6\\u0EDC-\\u0EDF\\u0F00\\u0F40-\\u0F47\\u0F49-\\u0F6C\\u0F88-\\u0F8C\\u1000-\\u102A\\u103F\\u1050-\\u1055\\u105A-\\u105D\\u1061\\u1065-\\u1066\\u106E-\\u1070\\u1075-\\u1081\\u108E\\u10A0-\\u10C5\\u10C7\\u10CD\\u10D0-\\u10FA\\u10FC-\\u1248\\u124A-\\u124D\\u1250-\\u1256\\u1258\\u125A-\\u125D\\u1260-\\u1288\\u128A-\\u128D\\u1290-\\u12B0\\u12B2-\\u12B5\\u12B8-\\u12BE\\u12C0\\u12C2-\\u12C5\\u12C8-\\u12D6\\u12D8-\\u1310\\u1312-\\u1315\\u1318-\\u135A\\u1380-\\u138F\\u13A0-\\u13F5\\u13F8-\\u13FD\\u1401-\\u166C\\u166F-\\u167F\\u1681-\\u169A\\u16A0-\\u16EA\\u16F1-\\u16F8\\u1700-\\u1711\\u171F-\\u1731\\u1740-\\u1751\\u1760-\\u176C\\u176E-\\u1770\\u1780-\\u17B3\\u17D7\\u17DC\\u1820-\\u1878\\u1880-\\u1884\\u1887-\\u18A8\\u18AA\\u18B0-\\u18F5\\u1900-\\u191E\\u1950-\\u196D\\u1970-\\u1974\\u1980-\\u19AB\\u19B0-\\u19C9\\u1A00-\\u1A16\\u1A20-\\u1A54\\u1AA7\\u1B05-\\u1B33\\u1B45-\\u1B4C\\u1B83-\\u1BA0\\u1BAE-\\u1BAF\\u1BBA-\\u1BE5\\u1C00-\\u1C23\\u1C4D-\\u1C4F\\u1C5A-\\u1C7D\\u1C80-\\u1C8A\\u1C90-\\u1CBA\\u1CBD-\\u1CBF\\u1CE9-\\u1CEC\\u1CEE-\\u1CF3\\u1CF5-\\u1CF6\\u1CFA\\u1D00-\\u1DBF\\u1E00-\\u1F15\\u1F18-\\u1F1D\\u1F20-\\u1F45\\u1F48-\\u1F4D\\u1F50-\\u1F57\\u1F59\\u1F5B\\u1F5D\\u1F5F-\\u1F7D\\u1F80-\\u1FB4\\u1FB6-\\u1FBC\\u1FBE\\u1FC2-\\u1FC4\\u1FC6-\\u1FCC\\u1FD0-\\u1FD3\\u1FD6-\\u1FDB\\u1FE0-\\u1FEC\\u1FF2-\\u1FF4\\u1FF6-\\u1FFC\\u2071\\u207F\\u2090-\\u209C\\u2102\\u2107\\u210A-\\u2113\\u2115\\u2119-\\u211D\\u2124\\u2126\\u2128\\u212A-\\u212D\\u212F-\\u2139\\u213C-\\u213F\\u2145-\\u2149\\u214E\\u2183-\\u2184\\u2C00-\\u2CE4\\u2CEB-\\u2CEE\\u2CF2-\\u2CF3\\u2D00-\\u2D25\\u2D27\\u2D2D\\u2D30-\\u2D67\\u2D6F\\u2D80-\\u2D96\\u2DA0-\\u2DA6\\u2DA8-\\u2DAE\\u2DB0-\\u2DB6\\u2DB8-\\u2DBE\\u2DC0-\\u2DC6\\u2DC8-\\u2DCE\\u2DD0-\\u2DD6\\u2DD8-\\u2DDE\\u2E2F\\u3005-\\u3006\\u3031-\\u3035\\u303B-\\u303C\\u3041-\\u3096\\u309D-\\u309F\\u30A1-\\u30FA\\u30FC-\\u30FF\\u3105-\\u312F\\u3131-\\u318E\\u31A0-\\u31BF\\u31F0-\\u31FF\\u3400-\\u4DBF\\u4E00-\\uA48C\\uA4D0-\\uA4FD\\uA500-\\uA60C\\uA610-\\uA61F\\uA62A-\\uA62B\\uA640-\\uA66E\\uA67F-\\uA69D\\uA6A0-\\uA6E5\\uA717-\\uA71F\\uA722-\\uA788\\uA78B-\\uA7DC\\uA7F1-\\uA801\\uA803-\\uA805\\uA807-\\uA80A\\uA80C-\\uA822\\uA840-\\uA873\\uA882-\\uA8B3\\uA8F2-\\uA8F7\\uA8FB\\uA8FD-\\uA8FE\\uA90A-\\uA925\\uA930-\\uA946\\uA960-\\uA97C\\uA984-\\uA9B2\\uA9CF\\uA9E0-\\uA9E4\\uA9E6-\\uA9EF\\uA9FA-\\uA9FE\\uAA00-\\uAA28\\uAA40-\\uAA42\\uAA44-\\uAA4B\\uAA60-\\uAA76\\uAA7A\\uAA7E-\\uAAAF\\uAAB1\\uAAB5-\\uAAB6\\uAAB9-\\uAABD\\uAAC0\\uAAC2\\uAADB-\\uAADD\\uAAE0-\\uAAEA\\uAAF2-\\uAAF4\\uAB01-\\uAB06\\uAB09-\\uAB0E\\uAB11-\\uAB16\\uAB20-\\uAB26\\uAB28-\\uAB2E\\uAB30-\\uAB5A\\uAB5C-\\uAB69\\uAB70-\\uABE2\\uAC00-\\uD7A3\\uD7B0-\\uD7C6\\uD7CB-\\uD7FB\\uF900-\\uFA6D\\uFA70-\\uFAD9\\uFB00-\\uFB06\\uFB13-\\uFB17\\uFB1D\\uFB1F-\\uFB28\\uFB2A-\\uFB36\\uFB38-\\uFB3C\\uFB3E\\uFB40-\\uFB41\\uFB43-\\uFB44\\uFB46-\\uFBB1\\uFBD3-\\uFD3D\\uFD50-\\uFD8F\\uFD92-\\uFDC7\\uFDF0-\\uFDFB\\uFE70-\\uFE74\\uFE76-\\uFEFC\\uFF21-\\uFF3A\\uFF41-\\uFF5A\\uFF66-\\uFFBE\\uFFC2-\\uFFC7\\uFFCA-\\uFFCF\\uFFD2-\\uFFD7\\uFFDA-\\uFFDC\\u{10000}-\\u{1000B}\\u{1000D}-\\u{10026}\\u{10028}-\\u{1003A}\\u{1003C}-\\u{1003D}\\u{1003F}-\\u{1004D}\\u{10050}-\\u{1005D}\\u{10080}-\\u{100FA}\\u{10280}-\\u{1029C}\\u{102A0}-\\u{102D0}\\u{10300}-\\u{1031F}\\u{1032D}-\\u{10340}\\u{10342}-\\u{10349}\\u{10350}-\\u{10375}\\u{10380}-\\u{1039D}\\u{103A0}-\\u{103C3}\\u{103C8}-\\u{103CF}\\u{10400}-\\u{1049D}\\u{104B0}-\\u{104D3}\\u{104D8}-\\u{104FB}\\u{10500}-\\u{10527}\\u{10530}-\\u{10563}\\u{10570}-\\u{1057A}\\u{1057C}-\\u{1058A}\\u{1058C}-\\u{10592}\\u{10594}-\\u{10595}\\u{10597}-\\u{105A1}\\u{105A3}-\\u{105B1}\\u{105B3}-\\u{105B9}\\u{105BB}-\\u{105BC}\\u{105C0}-\\u{105F3}\\u{10600}-\\u{10736}\\u{10740}-\\u{10755}\\u{10760}-\\u{10767}\\u{10780}-\\u{10785}\\u{10787}-\\u{107B0}\\u{107B2}-\\u{107BA}\\u{10800}-\\u{10805}\\u{10808}\\u{1080A}-\\u{10835}\\u{10837}-\\u{10838}\\u{1083C}\\u{1083F}-\\u{10855}\\u{10860}-\\u{10876}\\u{10880}-\\u{1089E}\\u{108E0}-\\u{108F2}\\u{108F4}-\\u{108F5}\\u{10900}-\\u{10915}\\u{10920}-\\u{10939}\\u{10940}-\\u{10959}\\u{10980}-\\u{109B7}\\u{109BE}-\\u{109BF}\\u{10A00}\\u{10A10}-\\u{10A13}\\u{10A15}-\\u{10A17}\\u{10A19}-\\u{10A35}\\u{10A60}-\\u{10A7C}\\u{10A80}-\\u{10A9C}\\u{10AC0}-\\u{10AC7}\\u{10AC9}-\\u{10AE4}\\u{10B00}-\\u{10B35}\\u{10B40}-\\u{10B55}\\u{10B60}-\\u{10B72}\\u{10B80}-\\u{10B91}\\u{10C00}-\\u{10C48}\\u{10C80}-\\u{10CB2}\\u{10CC0}-\\u{10CF2}\\u{10D00}-\\u{10D23}\\u{10D4A}-\\u{10D65}\\u{10D6F}-\\u{10D85}\\u{10E80}-\\u{10EA9}\\u{10EB0}-\\u{10EB1}\\u{10EC2}-\\u{10EC7}\\u{10F00}-\\u{10F1C}\\u{10F27}\\u{10F30}-\\u{10F45}\\u{10F70}-\\u{10F81}\\u{10FB0}-\\u{10FC4}\\u{10FE0}-\\u{10FF6}\\u{11003}-\\u{11037}\\u{11071}-\\u{11072}\\u{11075}\\u{11083}-\\u{110AF}\\u{110D0}-\\u{110E8}\\u{11103}-\\u{11126}\\u{11144}\\u{11147}\\u{11150}-\\u{11172}\\u{11176}\\u{11183}-\\u{111B2}\\u{111C1}-\\u{111C4}\\u{111DA}\\u{111DC}\\u{11200}-\\u{11211}\\u{11213}-\\u{1122B}\\u{1123F}-\\u{11240}\\u{11280}-\\u{11286}\\u{11288}\\u{1128A}-\\u{1128D}\\u{1128F}-\\u{1129D}\\u{1129F}-\\u{112A8}\\u{112B0}-\\u{112DE}\\u{11305}-\\u{1130C}\\u{1130F}-\\u{11310}\\u{11313}-\\u{11328}\\u{1132A}-\\u{11330}\\u{11332}-\\u{11333}\\u{11335}-\\u{11339}\\u{1133D}\\u{11350}\\u{1135D}-\\u{11361}\\u{11380}-\\u{11389}\\u{1138B}\\u{1138E}\\u{11390}-\\u{113B5}\\u{113B7}\\u{113D1}\\u{113D3}\\u{11400}-\\u{11434}\\u{11447}-\\u{1144A}\\u{1145F}-\\u{11461}\\u{11480}-\\u{114AF}\\u{114C4}-\\u{114C5}\\u{114C7}\\u{11580}-\\u{115AE}\\u{115D8}-\\u{115DB}\\u{11600}-\\u{1162F}\\u{11644}\\u{11680}-\\u{116AA}\\u{116B8}\\u{11700}-\\u{1171A}\\u{11740}-\\u{11746}\\u{11800}-\\u{1182B}\\u{118A0}-\\u{118DF}\\u{118FF}-\\u{11906}\\u{11909}\\u{1190C}-\\u{11913}\\u{11915}-\\u{11916}\\u{11918}-\\u{1192F}\\u{1193F}\\u{11941}\\u{119A0}-\\u{119A7}\\u{119AA}-\\u{119D0}\\u{119E1}\\u{119E3}\\u{11A00}\\u{11A0B}-\\u{11A32}\\u{11A3A}\\u{11A50}\\u{11A5C}-\\u{11A89}\\u{11A9D}\\u{11AB0}-\\u{11AF8}\\u{11BC0}-\\u{11BE0}\\u{11C00}-\\u{11C08}\\u{11C0A}-\\u{11C2E}\\u{11C40}\\u{11C72}-\\u{11C8F}\\u{11D00}-\\u{11D06}\\u{11D08}-\\u{11D09}\\u{11D0B}-\\u{11D30}\\u{11D46}\\u{11D60}-\\u{11D65}\\u{11D67}-\\u{11D68}\\u{11D6A}-\\u{11D89}\\u{11D98}\\u{11DB0}-\\u{11DDB}\\u{11EE0}-\\u{11EF2}\\u{11F02}\\u{11F04}-\\u{11F10}\\u{11F12}-\\u{11F33}\\u{11FB0}\\u{12000}-\\u{12399}\\u{12480}-\\u{12543}\\u{12F90}-\\u{12FF0}\\u{13000}-\\u{1342F}\\u{13441}-\\u{13446}\\u{13460}-\\u{143FA}\\u{14400}-\\u{14646}\\u{16100}-\\u{1611D}\\u{16800}-\\u{16A38}\\u{16A40}-\\u{16A5E}\\u{16A70}-\\u{16ABE}\\u{16AD0}-\\u{16AED}\\u{16B00}-\\u{16B2F}\\u{16B40}-\\u{16B43}\\u{16B63}-\\u{16B77}\\u{16B7D}-\\u{16B8F}\\u{16D40}-\\u{16D6C}\\u{16E40}-\\u{16E7F}\\u{16EA0}-\\u{16EB8}\\u{16EBB}-\\u{16ED3}\\u{16F00}-\\u{16F4A}\\u{16F50}\\u{16F93}-\\u{16F9F}\\u{16FE0}-\\u{16FE1}\\u{16FE3}\\u{16FF2}-\\u{16FF3}\\u{17000}-\\u{18CD5}\\u{18CFF}-\\u{18D1E}\\u{18D80}-\\u{18DF2}\\u{1AFF0}-\\u{1AFF3}\\u{1AFF5}-\\u{1AFFB}\\u{1AFFD}-\\u{1AFFE}\\u{1B000}-\\u{1B122}\\u{1B132}\\u{1B150}-\\u{1B152}\\u{1B155}\\u{1B164}-\\u{1B167}\\u{1B170}-\\u{1B2FB}\\u{1BC00}-\\u{1BC6A}\\u{1BC70}-\\u{1BC7C}\\u{1BC80}-\\u{1BC88}\\u{1BC90}-\\u{1BC99}\\u{1D400}-\\u{1D454}\\u{1D456}-\\u{1D49C}\\u{1D49E}-\\u{1D49F}\\u{1D4A2}\\u{1D4A5}-\\u{1D4A6}\\u{1D4A9}-\\u{1D4AC}\\u{1D4AE}-\\u{1D4B9}\\u{1D4BB}\\u{1D4BD}-\\u{1D4C3}\\u{1D4C5}-\\u{1D505}\\u{1D507}-\\u{1D50A}\\u{1D50D}-\\u{1D514}\\u{1D516}-\\u{1D51C}\\u{1D51E}-\\u{1D539}\\u{1D53B}-\\u{1D53E}\\u{1D540}-\\u{1D544}\\u{1D546}\\u{1D54A}-\\u{1D550}\\u{1D552}-\\u{1D6A5}\\u{1D6A8}-\\u{1D6C0}\\u{1D6C2}-\\u{1D6DA}\\u{1D6DC}-\\u{1D6FA}\\u{1D6FC}-\\u{1D714}\\u{1D716}-\\u{1D734}\\u{1D736}-\\u{1D74E}\\u{1D750}-\\u{1D76E}\\u{1D770}-\\u{1D788}\\u{1D78A}-\\u{1D7A8}\\u{1D7AA}-\\u{1D7C2}\\u{1D7C4}-\\u{1D7CB}\\u{1DF00}-\\u{1DF1E}\\u{1DF25}-\\u{1DF2A}\\u{1E030}-\\u{1E06D}\\u{1E100}-\\u{1E12C}\\u{1E137}-\\u{1E13D}\\u{1E14E}\\u{1E290}-\\u{1E2AD}\\u{1E2C0}-\\u{1E2EB}\\u{1E4D0}-\\u{1E4EB}\\u{1E5D0}-\\u{1E5ED}\\u{1E5F0}\\u{1E6C0}-\\u{1E6DE}\\u{1E6E0}-\\u{1E6E2}\\u{1E6E4}-\\u{1E6E5}\\u{1E6E7}-\\u{1E6ED}\\u{1E6F0}-\\u{1E6F4}\\u{1E6FE}-\\u{1E6FF}\\u{1E7E0}-\\u{1E7E6}\\u{1E7E8}-\\u{1E7EB}\\u{1E7ED}-\\u{1E7EE}\\u{1E7F0}-\\u{1E7FE}\\u{1E800}-\\u{1E8C4}\\u{1E900}-\\u{1E943}\\u{1E94B}\\u{1EE00}-\\u{1EE03}\\u{1EE05}-\\u{1EE1F}\\u{1EE21}-\\u{1EE22}\\u{1EE24}\\u{1EE27}\\u{1EE29}-\\u{1EE32}\\u{1EE34}-\\u{1EE37}\\u{1EE39}\\u{1EE3B}\\u{1EE42}\\u{1EE47}\\u{1EE49}\\u{1EE4B}\\u{1EE4D}-\\u{1EE4F}\\u{1EE51}-\\u{1EE52}\\u{1EE54}\\u{1EE57}\\u{1EE59}\\u{1EE5B}\\u{1EE5D}\\u{1EE5F}\\u{1EE61}-\\u{1EE62}\\u{1EE64}\\u{1EE67}-\\u{1EE6A}\\u{1EE6C}-\\u{1EE72}\\u{1EE74}-\\u{1EE77}\\u{1EE79}-\\u{1EE7C}\\u{1EE7E}\\u{1EE80}-\\u{1EE89}\\u{1EE8B}-\\u{1EE9B}\\u{1EEA1}-\\u{1EEA3}\\u{1EEA5}-\\u{1EEA9}\\u{1EEAB}-\\u{1EEBB}\\u{20000}-\\u{2A6DF}\\u{2A700}-\\u{2B81D}\\u{2B820}-\\u{2CEAD}\\u{2CEB0}-\\u{2EBE0}\\u{2EBF0}-\\u{2EE5D}\\u{2F800}-\\u{2FA1D}\\u{30000}-\\u{3134A}\\u{31350}-\\u{33479}\\u0030-\\u0039\\u00B2-\\u00B3\\u00B9\\u00BC-\\u00BE\\u0660-\\u0669\\u06F0-\\u06F9\\u07C0-\\u07C9\\u0966-\\u096F\\u09E6-\\u09EF\\u09F4-\\u09F9\\u0A66-\\u0A6F\\u0AE6-\\u0AEF\\u0B66-\\u0B6F\\u0B72-\\u0B77\\u0BE6-\\u0BF2\\u0C66-\\u0C6F\\u0C78-\\u0C7E\\u0CE6-\\u0CEF\\u0D58-\\u0D5E\\u0D66-\\u0D78\\u0DE6-\\u0DEF\\u0E50-\\u0E59\\u0ED0-\\u0ED9\\u0F20-\\u0F33\\u1040-\\u1049\\u1090-\\u1099\\u1369-\\u137C\\u16EE-\\u16F0\\u17E0-\\u17E9\\u17F0-\\u17F9\\u1810-\\u1819\\u1946-\\u194F\\u19D0-\\u19DA\\u1A80-\\u1A89\\u1A90-\\u1A99\\u1B50-\\u1B59\\u1BB0-\\u1BB9\\u1C40-\\u1C49\\u1C50-\\u1C59\\u2070\\u2074-\\u2079\\u2080-\\u2089\\u2150-\\u2182\\u2185-\\u2189\\u2460-\\u249B\\u24EA-\\u24FF\\u2776-\\u2793\\u2CFD\\u3007\\u3021-\\u3029\\u3038-\\u303A\\u3192-\\u3195\\u3220-\\u3229\\u3248-\\u324F\\u3251-\\u325F\\u3280-\\u3289\\u32B1-\\u32BF\\uA620-\\uA629\\uA6E6-\\uA6EF\\uA830-\\uA835\\uA8D0-\\uA8D9\\uA900-\\uA909\\uA9D0-\\uA9D9\\uA9F0-\\uA9F9\\uAA50-\\uAA59\\uABF0-\\uABF9\\uFF10-\\uFF19\\u{10107}-\\u{10133}\\u{10140}-\\u{10178}\\u{1018A}-\\u{1018B}\\u{102E1}-\\u{102FB}\\u{10320}-\\u{10323}\\u{10341}\\u{1034A}\\u{103D1}-\\u{103D5}\\u{104A0}-\\u{104A9}\\u{10858}-\\u{1085F}\\u{10879}-\\u{1087F}\\u{108A7}-\\u{108AF}\\u{108FB}-\\u{108FF}\\u{10916}-\\u{1091B}\\u{109BC}-\\u{109BD}\\u{109C0}-\\u{109CF}\\u{109D2}-\\u{109FF}\\u{10A40}-\\u{10A48}\\u{10A7D}-\\u{10A7E}\\u{10A9D}-\\u{10A9F}\\u{10AEB}-\\u{10AEF}\\u{10B58}-\\u{10B5F}\\u{10B78}-\\u{10B7F}\\u{10BA9}-\\u{10BAF}\\u{10CFA}-\\u{10CFF}\\u{10D30}-\\u{10D39}\\u{10D40}-\\u{10D49}\\u{10E60}-\\u{10E7E}\\u{10F1D}-\\u{10F26}\\u{10F51}-\\u{10F54}\\u{10FC5}-\\u{10FCB}\\u{11052}-\\u{1106F}\\u{110F0}-\\u{110F9}\\u{11136}-\\u{1113F}\\u{111D0}-\\u{111D9}\\u{111E1}-\\u{111F4}\\u{112F0}-\\u{112F9}\\u{11450}-\\u{11459}\\u{114D0}-\\u{114D9}\\u{11650}-\\u{11659}\\u{116C0}-\\u{116C9}\\u{116D0}-\\u{116E3}\\u{11730}-\\u{1173B}\\u{118E0}-\\u{118F2}\\u{11950}-\\u{11959}\\u{11BF0}-\\u{11BF9}\\u{11C50}-\\u{11C6C}\\u{11D50}-\\u{11D59}\\u{11DA0}-\\u{11DA9}\\u{11DE0}-\\u{11DE9}\\u{11F50}-\\u{11F59}\\u{11FC0}-\\u{11FD4}\\u{12400}-\\u{1246E}\\u{16130}-\\u{16139}\\u{16A60}-\\u{16A69}\\u{16AC0}-\\u{16AC9}\\u{16B50}-\\u{16B59}\\u{16B5B}-\\u{16B61}\\u{16D70}-\\u{16D79}\\u{16E80}-\\u{16E96}\\u{16FF4}-\\u{16FF6}\\u{1CCF0}-\\u{1CCF9}\\u{1D2C0}-\\u{1D2D3}\\u{1D2E0}-\\u{1D2F3}\\u{1D360}-\\u{1D378}\\u{1D7CE}-\\u{1D7FF}\\u{1E140}-\\u{1E149}\\u{1E2F0}-\\u{1E2F9}\\u{1E4F0}-\\u{1E4F9}\\u{1E5F1}-\\u{1E5FA}\\u{1E8C7}-\\u{1E8CF}\\u{1E950}-\\u{1E959}\\u{1EC71}-\\u{1ECAB}\\u{1ECAD}-\\u{1ECAF}\\u{1ECB1}-\\u{1ECB4}\\u{1ED01}-\\u{1ED2D}\\u{1ED2F}-\\u{1ED3D}\\u{1F100}-\\u{1F10C}\\u{1FBF0}-\\u{1FBF9}]", "gu"), " ").replaceAll(/\s+/g, " ").toLowerCase(),
            df = a => "rrf" in a ? a.rrf : 0,
            dg = a => "object" == typeof a && null != a && "value" in a && "string" == typeof a.value && (void 0 === a.rrf || "number" == typeof a.rrf),
            dh = a => "rrf" in a,
            di = a => new c9(a, {
                includeScore: !0,
                includeMatches: !0,
                threshold: .2,
                distance: 50,
                keys: ["searchValue"]
            });
        class dj {
            async prefixSearchRecommendations(a) {
                let {
                    query: b,
                    exclusions: c = [],
                    limit: d = 10
                } = a;
                if (!db()) return [];
                let e = new Set([de(b).trim(), ...c.map(a => de(a).trim())]),
                    f = de(b).trim();
                if (!f) return [];
                let g = await this.datasetCommonSearches,
                    h = [];
                for (let a = 0; a < g.length && h.length < d; a += 1) {
                    let {
                        searchValue: b,
                        value: c,
                        isPromoted: d
                    } = g[a];
                    b.startsWith(f) && (d || !e.has(b)) && h.push(c)
                }
                return h
            }
            async fuzzySearchRecommendations(a) {
                let {
                    query: c,
                    exclusions: d = []
                } = a;
                if (!db()) return [];
                let e = [];
                switch (b.default.env.recommendedSearchType) {
                    case "scoredTitles":
                    case "titles":
                        e = [...d.map(a => de(a).trim()), de(c).trim()];
                        break;
                    case "m1ReleaseVariant2":
                        e = [de(c).trim()];
                        break;
                    case void 0:
                        return [];
                    default:
                        return console.error("recommendedSearchClient: Unknown recommendedSearchType", b.default.env.recommendedSearchType), []
                }
                let f = new Set(e),
                    g = de(c).replace(/^\s+/, "").replace(/\s\s+$/, " ");
                if (!g) return dc() ? (await this.dataset).filter(a => !f.has(a.searchValue)).map(a => a.value) : [];
                let h = (await this.fuse).search(g).filter(a => !f.has(a.item.searchValue));
                if (!h.length) return [];
                if (!dc()) return h.map(a => a.item.value);
                let i = h[0];
                if (!dh(i.item)) return [];
                let j = [{
                    ...i.item,
                    score: i.score,
                    rank: 1,
                    rrf: i.item.rrf + dd(1)
                }];
                for (let a = 1; a < h.length; a += 1) {
                    let {
                        score: b,
                        item: c
                    } = h[a], {
                        score: d,
                        rank: e
                    } = j[a - 1], f = b === d ? e : e + 1;
                    dh(c) && j.push({
                        ...c,
                        score: b,
                        rank: f,
                        rrf: c.rrf + dd(f)
                    })
                }
                return j.sort((a, b) => b.rrf - a.rrf), [...new Set(j.map(a => a.value))]
            }
            static async getDataset(a) {
                let c;
                if ("titles" === b.default.env.recommendedSearchType) c = da("https://assets.create.roblox.com/559906e929bf6d67e72ba9f71efa4ea8b0938b31", "data", "searchRecommendations", "titles", "".concat(a.toLocaleLowerCase(), ".json"));
                else {
                    if (!dc()) return [];
                    c = da("https://assets.create.roblox.com/559906e929bf6d67e72ba9f71efa4ea8b0938b31", "data", "searchRecommendations", "scoredTitles", "".concat(a.toLocaleLowerCase(), ".json"))
                }
                let d = await fetch(c),
                    e = await d.json();
                return Array.isArray(e) ? e.filter(dg) : []
            }
            async getSearchRecommendations(a) {
                return "m1ReleaseVariant1" === b.default.env.recommendedSearchType ? this.prefixSearchRecommendations(a) : this.fuzzySearchRecommendations(a)
            }
            constructor(a) {
                (0, c._)(this, "dataset", void 0), (0, c._)(this, "datasetCommonSearches", void 0), (0, c._)(this, "fuse", void 0);
                let b = [dj.getDataset(d.v.English)];
                a !== d.v.English && b.push(dj.getDataset(a)), this.dataset = Promise.all(b).then(a => a.flat().sort((a, b) => df(b) - df(a)).map(a => ({
                    ...a,
                    searchValue: de(a.value).trim()
                }))), this.datasetCommonSearches = this.dataset.then(a => [{
                    searchValue: "pls donate",
                    value: "Game Passes",
                    isPromoted: !0
                }, {
                    searchValue: "please donate",
                    value: "Game Passes",
                    isPromoted: !0
                }, {
                    searchValue: "plz donate",
                    value: "Game Passes",
                    isPromoted: !0
                }, {
                    searchValue: "t shirt",
                    value: "Classic Clothing",
                    isPromoted: !0
                }, {
                    searchValue: "shirt",
                    value: "Classic Clothing",
                    isPromoted: !0
                }, ...a]), this.fuse = this.dataset.then(di)
            }
        }
        let dk = RegExp("^[a-z]{2}-[a-z]{2}$");

        function dl(a) {
            return a.startsWith("//") || /https?:\/\//.test(a) || a.includes("roblox://")
        }
        let dm = (0, e.createContext)({
            displayFilter: "",
            subFilter: bC.All,
            isDocSiteContext: !1,
            setDisplayFilter: () => {},
            setSubFilter: () => {},
            clearFilters: () => {},
            presetFilters: () => {},
            shouldShowSubcategoryChips: !1,
            shouldShowFilterChips: !0,
            isFilterDefault: !0,
            maxResultsPerCategory: 4
        });
        dm.displayName = "SearchFilterContext";
        let dn = a => {
                let {
                    children: b
                } = a, c = window.location.pathname.startsWith("/docs"), d = c ? bD : "", [f, g] = (0, e.useState)(d), [h, i] = (0, e.useState)(bC.All), [j, k] = (0, e.useState)(c), l = (0, e.useCallback)(a => {
                    g(a), k(!0), i(bC.All)
                }, []), m = (0, e.useCallback)(a => {
                    i(a)
                }, []), n = (0, e.useCallback)(() => {
                    g(d), k(!1), i(bC.All)
                }, [d]), o = (0, e.useCallback)(() => {
                    g(d), k(c), i(bC.All)
                }, [d, c]), p = !j, q = c && f === bD, r = (0, e.useMemo)(() => !!p || "Hub" !== f && f === bD && !!c, [p, f, c]), s = (0, e.useMemo)(() => p ? 4 : f === bD && c ? 3 : void 0, [p, f, c]), t = (0, e.useMemo)(() => ({
                    displayFilter: f,
                    subFilter: h,
                    isDocSiteContext: c,
                    setDisplayFilter: l,
                    setSubFilter: m,
                    clearFilters: n,
                    presetFilters: o,
                    shouldShowSubcategoryChips: q,
                    shouldShowFilterChips: r,
                    isFilterDefault: p,
                    maxResultsPerCategory: s
                }), [f, h, c, l, m, n, o, q, r, p, s]);
                return e.default.createElement(dm.Provider, {
                    value: t
                }, b)
            },
            dp = a => {
                let {
                    key: b
                } = a;
                return "Enter" === b || " " === b || "Spacebar" === b
            };
        var dq = ((bl = {}).List = "data-list-container", bl.Chips = "data-filter-chips-container", bl),
            dr = ((bm = {}).ListItem = "list-item", bm.Chip = "chip", bm);
        let ds = "search-input",
            dt = {
                searchInput: "#".concat(ds),
                listItems: '[data-list-container] [data-search-navigation-element="list-item"]',
                chips: '[data-filter-chips-container] [data-search-navigation-element="chip"]',
                allFocusable: '[data-list-container] [data-search-navigation-element="list-item"], [data-filter-chips-container] [data-search-navigation-element="chip"]'
            },
            du = () => Array.from(document.querySelectorAll(dt.listItems)),
            dv = a => {
                let b = (0, e.useCallback)(b => {
                    let c, d = a.current;
                    if (!d) return;
                    let e = Array.from(document.querySelectorAll(dt.allFocusable)),
                        f = e.findIndex(a => a === d || d.contains(a));
                    if (-1 !== f) {
                        var g;
                        if ("up" === b) {
                            if (d.closest("[data-list-container]") && 0 === du().findIndex(a => a === d || d.contains(a))) {
                                let a = document.querySelector(dt.searchInput);
                                if (a) return void a.focus()
                            }
                            c = f > 0 ? f - 1 : e.length - 1
                        } else {
                            if (d.closest("[data-list-container]")) {
                                let a = du();
                                if (a.findIndex(a => a === d || d.contains(a)) === a.length - 1) {
                                    let a = e.findIndex(a => a === d || d.contains(a)),
                                        b = e.slice(a + 1).find(a => a.closest("[data-filter-chips-container]"));
                                    if (b) return void b.focus();
                                    let c = document.querySelector(dt.searchInput);
                                    if (c) return void c.focus()
                                }
                            }
                            if (d.closest("[data-filter-chips-container]")) {
                                let a = Array.from(document.querySelectorAll(dt.chips));
                                if (a.findIndex(a => a === d || d.contains(a)) === a.length - 1) {
                                    let a = document.querySelector(dt.searchInput);
                                    if (a) return void a.focus()
                                }
                            }
                            c = f < e.length - 1 ? f + 1 : 0
                        }
                        null == (g = e[c]) || g.focus()
                    }
                }, [a]);
                return {
                    onKeyDownSearch: (0, e.useCallback)(a => {
                        "ArrowUp" === a.key ? (a.preventDefault(), b("up")) : "ArrowDown" === a.key && (a.preventDefault(), b("down"))
                    }, [b])
                }
            },
            dw = [{
                categoryType: ab.O.Model,
                categoryPath: null
            }, {
                categoryType: ab.O.Model,
                categoryPath: "3d"
            }, {
                categoryType: ab.O.Audio,
                categoryPath: null
            }, {
                categoryType: ab.O.Plugin,
                categoryPath: null
            }, {
                categoryType: ab.O.Model,
                categoryPath: "gameplay"
            }, {
                categoryType: ab.O.Decal,
                categoryPath: "2d"
            }, {
                categoryType: ab.O.Model,
                categoryPath: "visual-effect"
            }],
            dx = bC.All,
            dy = [{
                value: "Hub",
                translationKey: "Label.Hub",
                fallbackLabel: "Hub"
            }, {
                value: bD,
                translationKey: "Label.Learn",
                fallbackLabel: "Learn"
            }, {
                value: bE,
                translationKey: "Label.Store",
                fallbackLabel: "Store"
            }],
            dz = [{
                value: bC.LuaAPI,
                translationKey: "Label.EngineAPI",
                fallbackLabel: "Engine API"
            }, {
                value: bC.CloudAPI,
                translationKey: "Label.CloudAPI",
                fallbackLabel: "Cloud API"
            }, {
                value: bC.Article,
                translationKey: "Label.Articles",
                fallbackLabel: "Articles"
            }, {
                value: bC.Video,
                translationKey: "Label.Videos",
                fallbackLabel: "Videos"
            }, {
                value: bC.DevForum,
                translationKey: "Label.DevForum",
                fallbackLabel: "Forum"
            }],
            dA = [{
                value: bC.CreatorHub,
                translationKey: "Label.Pages",
                fallbackLabel: "Pages"
            }, ...dz],
            dB = (a, b) => dy.some(a => a.value === b) ? a.filter(a => bF(a.documentationContentType) === b) : a.filter(a => a.documentationContentType === b),
            dC = a => a.isTrusted && a.detail > 0,
            dD = a => {
                let {
                    eventLogger: b,
                    category: c,
                    interaction: d,
                    isRecommended: e,
                    isSemantic: f,
                    isQueryUnderstandApplied: g,
                    locale: h,
                    query: i,
                    currentProduct: j,
                    searchResults: k,
                    searchSessionId: l
                } = a;
                b.logClickEvent({
                    eventName: bP.Performed,
                    parameters: {
                        interaction: d,
                        isRecommended: e.toString(),
                        isSemantic: f.toString(),
                        ...void 0 !== g ? {
                            isQueryUnderstandApplied: g.toString()
                        } : {},
                        locale: h,
                        numCategories: new Set(k.map(a => a.documentationContentType)).size.toString(),
                        numResults: k.length.toString(),
                        query: i,
                        refPageUrl: window.location.pathname,
                        resultCategories: Array.from(new Set(k.map(a => a.documentationContentType))).join("|"),
                        resultTitles: k.map(a => a.title).join("|"),
                        resultUrls: k.map(a => a.url).join("|"),
                        ...k.some(a => a.storeSearchCategory) ? {
                            storeSearchCategories: Array.from(new Set(k.map(a => a.storeSearchCategory).filter(Boolean))).join("|")
                        } : {},
                        currentProduct: j,
                        searchSessionId: l,
                        source: bQ.Search,
                        topicFilters: "",
                        typeFilter: c
                    }
                })
            },
            dE = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return a.metaKey ? b ? bR.KeyboardEnterWithCmd : bR.ClickWithCmd : a.ctrlKey ? b ? bR.KeyboardEnterWithCtrl : bR.ClickWithCtrl : b ? bR.KeyboardEnter : a.shiftKey ? bR.ClickWithShift : bR.Click
            },
            dF = a => b => {
                1 === b.button && a(bR.ClickMiddle)
            },
            dG = a => a === bR.ClickWithCtrl || a === bR.ClickWithCmd || a === bR.ClickWithShift || a === bR.ClickMiddle || a === bR.KeyboardEnterWithCtrl || a === bR.KeyboardEnterWithCmd,
            dH = a => {
                let {
                    eventLogger: b,
                    category: c,
                    interaction: d,
                    isRecommended: e,
                    locale: f,
                    query: g,
                    currentProduct: h,
                    searchResults: i,
                    searchSessionId: j
                } = a, k = dB(i, c), l = Array.from(new Set(k.map(a => a.documentationContentType))), m = dy.findIndex(a => a.value === c), n = dz.findIndex(a => a.value === c);
                b.logClickEvent({
                    eventName: bP.CategoryClicked,
                    parameters: {
                        interaction: d,
                        isRecommended: e.toString(),
                        locale: f,
                        numCategories: l.length.toString(),
                        numResults: k.length.toString(),
                        query: g,
                        positionIndex: (-1 !== m ? m : n).toString(),
                        refPageUrl: window.location.pathname,
                        resultCategories: l.join("|"),
                        currentProduct: h,
                        searchSessionId: j,
                        typeFilter: c
                    }
                })
            },
            dI = a => {
                let {
                    eventLogger: b,
                    category: c,
                    interaction: d,
                    isRecommended: e,
                    locale: f,
                    query: g,
                    currentProduct: h,
                    searchResults: i,
                    searchSessionId: j
                } = a, k = dB(i, c).length;
                b.logClickEvent({
                    eventName: bP.CategoryCleared,
                    parameters: {
                        interaction: d,
                        isRecommended: e.toString(),
                        locale: f,
                        numResults: k.toString(),
                        query: g,
                        refPageUrl: window.location.pathname,
                        currentProduct: h,
                        searchSessionId: j,
                        typeFilter: c
                    }
                })
            };
        var dJ = ((bn = {}).Markdown = "markdown", bn.CloudAPI = "cloudapi", bn.CloudAPI2 = "cloudapi2", bn.CloudLegacy = "cloudlegacy", bn.CloudFeature = "cloudfeature", bn.CloudDomain = "clouddomain", bn.EngineAPI = "engineapi", bn.ReleaseNote = "releasenote", bn.EngineAPIMember = "engineapimember", bn.Custom = "custom", bn.Assistant = "assistant", bn.Videos = "videos", bn.Forum = "forum", bn);
        let dK = {
                markdown: "Label.Article",
                cloudapi: "Label.CloudAPI",
                cloudapi2: "Label.CloudAPI",
                cloudlegacy: "Label.CloudAPI",
                cloudfeature: "Label.CloudAPI",
                clouddomain: "Label.CloudAPI",
                engineapi: "Label.EngineReference",
                releasenote: "Heading.ReleaseNotes",
                engineapimember: "Label.EngineReference",
                custom: "Label.Article",
                assistant: "Button.Assistant",
                videos: "Label.Videos",
                forum: "Label.DevForum"
            },
            dL = /\/dashboard\/creations\/experiences\/(\d+)/,
            dM = " ▪ ",
            dN = {
                Icon: () => null
            },
            dO = (a, b) => a.label ? "string" == typeof a.label ? a.label : "object" == typeof a.label && "translationKey" in a.label ? b(a.label.translationKey, a.label.translationKeyParams) : "" : "",
            dP = (a, b) => {
                var c;
                return b(a.type && null != (c = dK[a.type]) ? c : "Label.Article")
            },
            dQ = (a, b, c) => b ? c("Label.GoToPage", {
                type: dP(a, c),
                label: b,
                title: a.title
            }) : c("Label.GoToPageNoLabel", {
                type: dP(a, c),
                title: a.title
            }),
            dR = {
                "3d": {
                    key: "3DAssets",
                    fallback: "3D Assets"
                },
                gameplay: {
                    key: "Gameplay",
                    fallback: "Gameplay"
                },
                "2d": {
                    key: "2DAssets",
                    fallback: "2D Assets"
                },
                "visual-effect": {
                    key: "VisualEffects",
                    fallback: "Visual Effects"
                }
            },
            dS = (0, h.f)()(() => ({
                container: {
                    display: "inline-flex",
                    alignItems: "center",
                    gap: 4,
                    height: 20
                },
                key: {
                    "&&": {
                        height: 20,
                        padding: "0 4px",
                        pointerEvents: "none"
                    }
                }
            })),
            dT = a => {
                let {
                    keys: b
                } = a, {
                    classes: c
                } = dS();
                return 0 === b.length ? null : e.default.createElement("span", {
                    className: c.container
                }, b.map(a => e.default.createElement(ac.f, {
                    key: a,
                    variant: "Standard",
                    size: "XSmall",
                    className: "text-caption-small ".concat(c.key),
                    tabIndex: -1,
                    "aria-hidden": !0
                }, a)))
            },
            dU = (0, e.createContext)({
                urlLocale: d.v.English,
                targetLocale: d.v.English,
                creatorHubLocale: d.v.English,
                subPath: "",
                isLocalePrefixed: !0
            });
        dU.displayName = "CurrentLocale";
        let dV = async () => [], dW = (0, e.createContext)({
            isEnabled: !1,
            setRecommendationQuery: () => {
                throw Error("setRecommendationQuery not implemented")
            },
            setExclusions: () => {
                throw Error("setDoNotRecommendArray not implemented")
            },
            recommendations: []
        });
        dW.displayName = "RecommendedSearch";
        let dX = a => {
                let {
                    children: b
                } = a, {
                    targetLocale: c
                } = (0, e.useContext)(dU), d = db(), [f, g] = (0, e.useState)(""), [h, i] = (0, e.useState)([]), [j, k] = (0, e.useState)([]), l = (0, e.useMemo)(() => {
                    if (!d) return dV;
                    let a = new dj(c);
                    return a.getSearchRecommendations.bind(a)
                }, [d, c]);
                return (0, e.useEffect)(() => {
                    d ? l({
                        query: f,
                        exclusions: f.trim().length ? h : []
                    }).then(k) : k([])
                }, [f, h, l, d]), e.default.createElement(dW.Provider, {
                    value: {
                        isEnabled: d,
                        setRecommendationQuery: g,
                        setExclusions: i,
                        recommendations: j
                    }
                }, b)
            },
            dY = a => {
                let {
                    impressionRef: b,
                    locale: c,
                    maxRecommendations: d = 1,
                    renderRecommendations: f,
                    searchQuery: g,
                    searchSessionId: h
                } = a, {
                    currentProduct: i,
                    eventLogger: j
                } = co(), {
                    recommendations: k,
                    isEnabled: l,
                    setRecommendationQuery: m
                } = (0, e.useContext)(dW);
                return (0, e.useEffect)(() => {
                    l && h && b.current !== h && (b.current = h, (a => {
                        let {
                            eventLogger: b,
                            locale: c,
                            query: d,
                            recommendation: e,
                            currentProduct: f,
                            searchSessionId: g
                        } = a;
                        b.logImpressionEvent({
                            eventName: bP.RecommendationImpression,
                            parameters: {
                                locale: c,
                                query: d,
                                recommendation: e,
                                refPageUrl: window.location.pathname,
                                currentProduct: f,
                                searchSessionId: g
                            }
                        })
                    })({
                        eventLogger: j,
                        locale: c,
                        query: g,
                        recommendation: k[0],
                        currentProduct: i,
                        searchSessionId: h
                    }))
                }, [j, h, l, b, c, g, i, k]), (0, e.useEffect)(() => {
                    l && m(g)
                }, [l, g, m]), l && k.length ? f({
                    recommendations: k.slice(0, d)
                }) : null
            },
            dZ = new Set(["/assistant", "/release-notes"]),
            d$ = ["/"].concat([d.v.English, d.v.Spanish, d.v.French, d.v.German, d.v.Italian, d.v.BrazilPortuguese, d.v.Korean, d.v.SimplifiedChinese, d.v.TraditionalChinese, d.v.Japanese].map(a => {
                var b;
                return "/".concat(null != (b = null == a ? void 0 : a.toLowerCase()) ? b : "")
            })),
            d_ = function(a) {
                let {
                    ref: c,
                    isDocSiteUrl: d,
                    skipLocalePrefix: f,
                    href: g,
                    ...h
                } = a, {
                    isLocalePrefixed: j,
                    urlLocale: k
                } = (0, e.useContext)(dU);
                if (!d) return e.default.createElement(i.f, {
                    ref: c,
                    href: g,
                    ...h
                });
                if (!g) return b.default.env.isExport ? null : (ct("href is required for DynamicallyRouted components. Got '".concat(g, "'")), e.default.createElement(i.f, {
                    ref: c,
                    ...h
                }));
                if (g.startsWith("#") || dl(g)) return e.default.createElement(i.f, {
                    ref: c,
                    ...a
                });
                let l = ((a, b, c) => {
                    var d, e;
                    if (a.startsWith("#") || dl(a)) throw Error("getNextUrlObject should only handle paths between in-app pages. Got path ".concat(a));
                    if (d = a.startsWith("/") ? a : "/".concat(a), d$.includes(d.endsWith("/") && d.length > 1 ? d.slice(0, d.length - 1) : d)) return b ? {
                        pathname: "/[locale]",
                        query: {
                            locale: c.toLowerCase()
                        }
                    } : {
                        pathname: "/"
                    };
                    let [f, g = ""] = a.split("#"), h = f.split("/").filter(Boolean);
                    return dZ.has(f) ? {
                        pathname: f
                    } : (b && (e = h[0], !dk.test(e)) && h.unshift(c.toLowerCase()), {
                        pathname: "/[[...slugs]]",
                        query: {
                            slugs: h
                        },
                        ...g ? {
                            hash: g
                        } : {}
                    })
                })(g, !f && j, k);
                return window.location.pathname.startsWith("/docs") || (l instanceof Object ? l.pathname = "/docs".concat(l.pathname) : l = "/docs".concat(l)), e.default.createElement(ag.default, {
                    ref: c,
                    href: l,
                    passHref: !0,
                    legacyBehavior: !0
                }, e.default.createElement(i.f, h))
            },
            d0 = (0, h.f)()(() => ({
                date: {
                    textTransform: "uppercase",
                    height: 17,
                    marginBottom: 0,
                    marginTop: 4,
                    display: "-webkit-box",
                    WebkitBoxOrient: "vertical",
                    WebkitLineClamp: 2
                }
            })),
            d1 = a => {
                var b;
                let {
                    utcTime: c,
                    locale: f,
                    fallbackText: g
                } = a, h, {
                    classes: {
                        date: i
                    }
                } = d0();
                return c ? e.default.createElement(j.f, {
                    classes: {
                        root: i
                    },
                    component: "div",
                    variant: "body2",
                    color: "secondary"
                }, (b = null != f ? f : d.v.English, h = "string" == typeof c ? new Date(c) : c, (0, ah.N)(b).getCustomDateTime(h, {
                    dateStyle: "medium",
                    timeZone: Intl.DateTimeFormat().resolvedOptions().timeZone
                }))) : null != g ? g : null
            },
            d2 = () => e.default.createElement("svg", {
                width: "20",
                height: "20",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("path", {
                d: "M10.9316 9.90169C11.205 10.6812 11.8182 11.2943 12.5977 11.5677L15.2568 12.4993L12.5977 13.432C11.8181 13.7053 11.205 14.3184 10.9316 15.098L9.99902 17.7562L9.06738 15.098C8.79399 14.3185 8.18088 13.7053 7.40137 13.432L4.74219 12.4993L7.40137 11.5677C8.18094 11.2943 8.79402 10.6813 9.06738 9.90169L9.99902 7.24348L10.9316 9.90169Z",
                stroke: "currentColor",
                strokeWidth: "1.49996"
            }), e.default.createElement("path", {
                d: "M3.54056 4.4632C3.55901 4.41059 3.60867 4.37538 3.66442 4.37538H3.83543C3.89117 4.37538 3.94084 4.41059 3.95928 4.4632L4.40587 5.73681C4.48505 5.96262 4.66261 6.14018 4.88842 6.21935L6.16203 6.66595C6.21463 6.68439 6.24985 6.73405 6.24985 6.7898V6.96081C6.24985 7.01656 6.21463 7.06622 6.16203 7.08466L4.88842 7.53126C4.66261 7.61043 4.48505 7.78799 4.40587 8.0138L3.95928 9.28741C3.94084 9.34002 3.89117 9.37523 3.83543 9.37523H3.66442C3.60867 9.37523 3.55901 9.34002 3.54056 9.28741L3.09397 8.0138C3.01479 7.78799 2.83724 7.61043 2.61143 7.53126L1.33782 7.08466C1.28521 7.06622 1.25 7.01656 1.25 6.96081V6.7898C1.25 6.73405 1.28521 6.68439 1.33782 6.66595L2.61143 6.21935C2.83724 6.14018 3.01479 5.96262 3.09397 5.73681L3.54056 4.4632Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M15.3709 1.33827C15.3894 1.28566 15.439 1.25045 15.4948 1.25045H15.7551C15.8108 1.25045 15.8605 1.28566 15.8789 1.33827L16.4762 3.04155C16.5553 3.26736 16.7329 3.44492 16.9587 3.5241L18.662 4.12135C18.7146 4.1398 18.7498 4.18946 18.7498 4.24521V4.5055C18.7498 4.56125 18.7146 4.61091 18.662 4.62936L16.9587 5.22661C16.7329 5.30579 16.5553 5.48335 16.4762 5.70916L15.8789 7.41244C15.8605 7.46505 15.8108 7.50026 15.7551 7.50026H15.4948C15.439 7.50026 15.3894 7.46505 15.3709 7.41244L14.7736 5.70916C14.6945 5.48335 14.5169 5.30579 14.2911 5.22661L12.5878 4.62936C12.5352 4.61091 12.5 4.56125 12.5 4.5055V4.24521C12.5 4.18946 12.5352 4.1398 12.5878 4.12135L14.2911 3.5241C14.5169 3.44492 14.6945 3.26736 14.7736 3.04155L15.3709 1.33827Z",
                fill: "currentColor"
            })),
            d3 = () => e.default.createElement("svg", {
                width: "20",
                height: "20",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("mask", {
                id: "mask0_2251_10604",
                style: {
                    maskType: "alpha"
                },
                maskUnits: "userSpaceOnUse",
                x: "1",
                y: "1",
                width: "18",
                height: "18"
            }, e.default.createElement("path", {
                d: "M10.7766 6.89366C10.4417 6.80994 10.1024 7.01354 10.0187 7.34841L8.76866 12.3484C8.68494 12.6833 8.88854 13.0226 9.22342 13.1063C9.55829 13.1901 9.89762 12.9865 9.98134 12.6516L11.2313 7.65158C11.3151 7.31671 11.1115 6.97737 10.7766 6.89366Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M7.94194 7.94193C8.18602 7.69785 8.18602 7.30213 7.94194 7.05805C7.69786 6.81397 7.30214 6.81397 7.05806 7.05805L4.55806 9.55805C4.31398 9.80213 4.31398 10.1979 4.55806 10.4419L7.05806 12.9419C7.30214 13.186 7.69786 13.186 7.94194 12.9419C8.18602 12.6979 8.18602 12.3021 7.94194 12.058L5.88388 9.99999L7.94194 7.94193Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M12.0581 7.94193C11.814 7.69785 11.814 7.30213 12.0581 7.05805C12.3021 6.81397 12.6979 6.81397 12.9419 7.05805L15.4419 9.55805C15.686 9.80213 15.686 10.1979 15.4419 10.4419L12.9419 12.9419C12.6979 13.186 12.3021 13.186 12.0581 12.9419C11.814 12.6979 11.814 12.3021 12.0581 12.058L14.1161 9.99999L12.0581 7.94193Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M1.875 3.125C1.875 2.43464 2.43464 1.875 3.125 1.875H16.875C17.5654 1.875 18.125 2.43464 18.125 3.125V16.875C18.125 17.5654 17.5654 18.125 16.875 18.125H3.125C2.43464 18.125 1.875 17.5654 1.875 16.875V3.125ZM3.125 3.125H16.875V16.875H3.125L3.125 3.125Z",
                fill: "currentColor"
            })), e.default.createElement("g", {
                mask: "url(#mask0_2251_10604)"
            }, e.default.createElement("rect", {
                width: "20",
                height: "20",
                fill: "currentColor"
            }))),
            d4 = () => e.default.createElement("svg", {
                width: "20",
                height: "20",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("path", {
                d: "M16.2502 5.83382V9.16715H5.27516L8.2585 6.17549L7.0835 5.00049L2.0835 10.0005L7.0835 15.0005L8.2585 13.8255L5.27516 10.8338H17.9168V5.83382H16.2502Z",
                fill: "currentColor"
            })),
            d5 = () => e.default.createElement("svg", {
                width: "20",
                height: "20",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M3.97625 5.32135C3.768 5.44159 3.76789 5.74213 3.97605 5.86251L9.68843 9.16608C9.88215 9.27812 10.121 9.27803 10.3146 9.16584L16.0195 5.86076C16.2274 5.74027 16.2272 5.4399 16.0191 5.31972L10.3116 2.0245C10.1182 1.91285 9.87994 1.91285 9.68657 2.0245L3.97625 5.32135ZM17.1158 7.21242C17.1158 6.97165 16.855 6.82133 16.6467 6.94202L10.9358 10.2506C10.7429 10.3624 10.6241 10.5684 10.6241 10.7914V17.3774C10.6241 17.6179 10.8845 17.7683 11.0929 17.648L16.8033 14.3511C16.9967 14.2394 17.1158 14.0331 17.1158 13.8098V7.21242ZM8.90535 17.648C9.11369 17.7683 9.3741 17.618 9.3741 17.3774V10.7888C9.3741 10.5657 9.25515 10.3595 9.062 10.2478L3.35127 6.94517C3.14294 6.82468 2.88232 6.97502 2.88232 7.21569V13.8098C2.88232 14.0331 3.00145 14.2394 3.19482 14.3511L8.90535 17.648ZM10.9366 0.941968C10.3564 0.607031 9.64169 0.607031 9.06157 0.941968L2.56982 4.68998C1.9897 5.02491 1.63232 5.6439 1.63232 6.31378V13.8098C1.63232 14.4797 1.9897 15.0987 2.56982 15.4336L9.06157 19.1816C9.64169 19.5165 10.3564 19.5165 10.9366 19.1816L17.4283 15.4336C18.0084 15.0987 18.3658 14.4797 18.3658 13.8098V6.31378C18.3658 5.6439 18.0084 5.02491 17.4283 4.68998L10.9366 0.941968Z",
                fill: "currentColor"
            })),
            d6 = () => e.default.createElement("svg", {
                width: "20",
                height: "20",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("mask", {
                id: "mask0_2251_10535",
                style: {
                    maskType: "alpha"
                },
                maskUnits: "userSpaceOnUse",
                x: "2",
                y: "4",
                width: "16",
                height: "12"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M7.50024 5.00005C7.50024 4.65487 7.75854 4.37505 8.07717 4.37505H16.9233C17.242 4.37505 17.5002 4.65487 17.5002 5.00005C17.5002 5.34523 17.242 5.62505 16.9233 5.62505H8.07717C7.75854 5.62505 7.50024 5.34523 7.50024 5.00005Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M7.50024 10.0001C7.50024 9.65487 7.75854 9.37505 8.07717 9.37505H16.9233C17.242 9.37505 17.5002 9.65487 17.5002 10.0001C17.5002 10.3452 17.242 10.6251 16.9233 10.6251H8.07717C7.75854 10.6251 7.50024 10.3452 7.50024 10.0001Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M7.50024 15.0001C7.50024 14.6549 7.75854 14.3751 8.07717 14.3751H16.9233C17.242 14.3751 17.5002 14.6549 17.5002 15.0001C17.5002 15.3452 17.242 15.6251 16.9233 15.6251H8.07717C7.75854 15.6251 7.50024 15.3452 7.50024 15.0001Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M4.16691 5.00005C4.16691 5.46029 3.79381 5.83338 3.33358 5.83338C2.87334 5.83338 2.50024 5.46029 2.50024 5.00005C2.50024 4.53981 2.87334 4.16672 3.33358 4.16672C3.79381 4.16672 4.16691 4.53981 4.16691 5.00005Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M4.16691 10.0001C4.16691 10.4603 3.79381 10.8334 3.33358 10.8334C2.87334 10.8334 2.50024 10.4603 2.50024 10.0001C2.50024 9.53981 2.87334 9.16672 3.33358 9.16672C3.79381 9.16672 4.16691 9.53981 4.16691 10.0001Z",
                fill: "currentColor"
            }), e.default.createElement("path", {
                d: "M4.16691 15.0001C4.16691 15.4603 3.79381 15.8334 3.33358 15.8334C2.87334 15.8334 2.50024 15.4603 2.50024 15.0001C2.50024 14.5398 2.87334 14.1667 3.33358 14.1667C3.79381 14.1667 4.16691 14.5398 4.16691 15.0001Z",
                fill: "currentColor"
            })), e.default.createElement("g", {
                mask: "url(#mask0_2251_10535)"
            }, e.default.createElement("rect", {
                width: "20",
                height: "20",
                fill: "currentColor"
            }))),
            d7 = () => e.default.createElement("svg", {
                width: "20",
                height: "21",
                viewBox: "0 0 20 21",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("path", {
                d: "M8.33342 14.25L13.3334 10.5L8.33342 6.75V14.25ZM10.0001 2.16666C5.40008 2.16666 1.66675 5.9 1.66675 10.5C1.66675 15.1 5.40008 18.8333 10.0001 18.8333C14.6001 18.8333 18.3334 15.1 18.3334 10.5C18.3334 5.9 14.6001 2.16666 10.0001 2.16666ZM10.0001 17.1667C6.32508 17.1667 3.33341 14.175 3.33341 10.5C3.33341 6.825 6.32508 3.83333 10.0001 3.83333C13.6751 3.83333 16.6667 6.825 16.6667 10.5C16.6667 14.175 13.6751 17.1667 10.0001 17.1667Z",
                fill: "currentColor"
            })),
            d8 = () => e.default.createElement("svg", {
                width: "20",
                height: "20",
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("mask", {
                id: "mask0_2251_10627",
                style: {
                    maskType: "alpha"
                },
                maskUnits: "userSpaceOnUse",
                x: "2",
                y: "2",
                width: "17",
                height: "17"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M9.37479 2.49931C5.57795 2.49931 2.5 5.57726 2.5 9.3741C2.5 13.1709 5.57795 16.2489 9.37479 16.2489C11.0393 16.2489 12.5656 15.6574 13.755 14.6731L16.3853 17.8878C16.5075 18.0372 16.6904 18.1238 16.8834 18.1238C17.5689 18.1238 18.1245 17.5682 18.1245 16.8827C18.1245 16.6897 18.0379 16.5068 17.8885 16.3846L14.6737 13.7543C15.658 12.5649 16.2496 11.0386 16.2496 9.3741C16.2496 5.57726 13.1716 2.49931 9.37479 2.49931ZM3.74996 9.3741C3.74996 6.2676 6.26828 3.74928 9.37479 3.74928C12.4813 3.74928 14.9996 6.2676 14.9996 9.3741C14.9996 12.4806 12.4813 14.9989 9.37479 14.9989C6.26828 14.9989 3.74996 12.4806 3.74996 9.3741Z",
                fill: "currentColor"
            })), e.default.createElement("g", {
                mask: "url(#mask0_2251_10627)"
            }, e.default.createElement("rect", {
                y: "-0.000610352",
                width: "19.9994",
                height: "19.9994",
                fill: "currentColor"
            }))),
            d9 = (0, h.f)()(a => ({
                container: {
                    width: 28,
                    height: 28,
                    borderRadius: a.shape.borderRadius,
                    overflow: "hidden",
                    flexShrink: 0
                },
                image: {
                    display: "block",
                    width: 28,
                    height: 28
                }
            })),
            ea = a => {
                let {
                    universeId: b,
                    name: c = ""
                } = a, {
                    classes: d
                } = d9();
                return e.default.createElement("div", {
                    className: d.container
                }, e.default.createElement(ai.x, {
                    alt: c,
                    targetId: b,
                    containerClass: d.image,
                    type: ai.V.gameIcon,
                    returnPolicy: ai.X.PlaceHolder
                }))
            },
            eb = a => {
                let {
                    assetId: b,
                    name: c = ""
                } = a, {
                    classes: d
                } = d9();
                return e.default.createElement("div", {
                    className: d.container
                }, e.default.createElement(ai.x, {
                    alt: c,
                    targetId: b,
                    containerClass: d.image,
                    type: ai.V.assetThumbnail,
                    returnPolicy: ai.X.PlaceHolder
                }))
            },
            ec = {
                "/dashboard/creations/experiences": a => {
                    let b = "experience" === a.hubType || a.path && dL.test(a.path) ? function(a) {
                        if (a.entityId) {
                            let b = parseInt(a.entityId, 10);
                            if (!Number.isNaN(b)) return b
                        }
                        if (a.path) {
                            let b = a.path.match(dL);
                            if (b) return parseInt(b[1], 10)
                        }
                        return null
                    }(a) : null;
                    return b ? e.default.createElement(ea, {
                        universeId: b,
                        name: a.title
                    }) : e.default.createElement(r.f, null)
                },
                "/dashboard/creations": e.default.createElement(r.f, null),
                "/dashboard/analytics": e.default.createElement(q.f, null),
                "/dashboard/devex": e.default.createElement(p.f, null),
                "/dashboard/transactions": e.default.createElement(p.f, null),
                "/dashboard/billing": e.default.createElement(p.f, null),
                "/dashboard/account-information": e.default.createElement(p.f, null),
                "/dashboard/payments": e.default.createElement(p.f, null),
                "/dashboard/group/payouts": e.default.createElement(p.f, null),
                "/updates": e.default.createElement(ad.f, {
                    name: "icon-regular-curved-rectangle-megaphone",
                    size: "Medium"
                }),
                "/advertise": e.default.createElement(o.f, null),
                "/store/asset": a => a.documentationContentType === bC.Store && a.storeThumbnailAssetId ? e.default.createElement(eb, {
                    assetId: a.storeThumbnailAssetId,
                    name: a.title
                }) : e.default.createElement(n.f, null),
                "/store": e.default.createElement(n.f, null),
                "/docs": e.default.createElement(m.f, null),
                "/devforum": e.default.createElement(l.f, null)
            },
            ed = e.default.createElement(k.f, null),
            ee = e.default.createElement(() => e.default.createElement("svg", {
                width: "20",
                height: "21",
                viewBox: "0 0 20 21",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, e.default.createElement("mask", {
                id: "mask0_2251_10595",
                style: {
                    maskType: "alpha"
                },
                maskUnits: "userSpaceOnUse",
                x: "2",
                y: "1",
                width: "16",
                height: "19"
            }, e.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                d: "M3.75 1.75C3.05964 1.75 2.5 2.30965 2.5 3V18C2.5 18.6904 3.05964 19.25 3.75 19.25H16.25C16.9404 19.25 17.5 18.6904 17.5 18V8.25888C17.5 7.92736 17.3683 7.60942 17.1339 7.375L11.875 2.11612C11.6406 1.8817 11.3226 1.75 10.9911 1.75H3.75ZM10 3L3.75 3V18H16.25V9.25H11.25C10.5596 9.25 10 8.69036 10 8V3ZM15.9911 8L11.25 3.25888V8H15.9911Z",
                fill: "currentColor"
            })), e.default.createElement("g", {
                mask: "url(#mask0_2251_10595)"
            }, e.default.createElement("rect", {
                y: "0.5",
                width: "20",
                height: "20",
                fill: "currentColor"
            }))), null),
            ef = a => {
                let {
                    item: b
                } = a;
                switch (b.type) {
                    case dJ.Assistant:
                        return e.default.createElement(d2, null);
                    case dJ.CloudAPI:
                    case dJ.CloudAPI2:
                    case dJ.CloudLegacy:
                    case dJ.CloudFeature:
                        return e.default.createElement(d3, null);
                    case dJ.EngineAPI:
                        if (b.documentationSubType === bH.Enum) return e.default.createElement(d6, null);
                        return e.default.createElement(d5, null);
                    case dJ.EngineAPIMember:
                        return e.default.createElement(d5, null);
                    case dJ.Forum:
                        return e.default.createElement(l.f, null);
                    case dJ.Videos:
                        return e.default.createElement(d7, null);
                    case dJ.Markdown:
                    case dJ.ReleaseNote:
                    default:
                        if (!b.path) return ee;
                        var c = (function(a) {
                            try {
                                return new URL(a).pathname
                            } catch (b) {
                                return a.split("?")[0]
                            }
                        })(b.path).replace(/\/$/, "") || "/";
                        if ("/" === c) return ed;
                        let d = c.split("/");
                        for (; d.length > 1;) {
                            let a = ec[d.join("/")];
                            if (a) return "function" == typeof a ? a(b) : a;
                            d.pop()
                        }
                        return ee
                }
            },
            eg = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 1;
                return 1 === a ? {
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap"
                } : {
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    display: "-webkit-box",
                    WebkitLineClamp: a,
                    WebkitBoxOrient: "vertical",
                    lineClamp: a,
                    boxOrient: "vertical"
                }
            },
            eh = (0, h.f)()((a, b) => ({
                listItem: {
                    fontSize: 14,
                    padding: "8px 16px",
                    color: a.palette.content.muted,
                    cursor: "pointer",
                    lineHeight: 1.4,
                    transition: "background-color 150ms cubic-bezier(0.4, 0, 0.2, 1) 0ms",
                    "-webkit-tap-highlight-color": a.palette.states.hover,
                    "&:hover, &.Mui-selected, &.Mui-focusVisible, &:focus, &:active": {
                        backgroundColor: a.palette.states.hover
                    }
                },
                listItemIcon: {
                    color: "inherit",
                    minWidth: 0,
                    marginRight: "16px"
                },
                iconContainer: {
                    width: 28,
                    height: 28,
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                    flexShrink: 0
                },
                listItemText: {
                    margin: 0
                },
                listItemPrimaryText: {
                    display: "flex",
                    alignItems: "center",
                    margin: 0,
                    lineHeight: 1.4,
                    maxWidth: "calc(100% - 32px)"
                },
                listItemPrimaryTextFlow: {
                    margin: 0,
                    lineHeight: 1.4,
                    maxWidth: "calc(100% - 32px)",
                    ...eg(1)
                },
                listItemTitle: {
                    maxWidth: "calc(100% - 32px)",
                    display: "inline-block",
                    verticalAlign: "middle",
                    ...eg(1)
                },
                listItemTitleInline: {
                    display: "inline"
                },
                listItemDescription: {
                    color: a.palette.content.muted,
                    maxWidth: "calc(100% - 32px)",
                    display: "inline-block",
                    verticalAlign: "middle",
                    ...eg(1)
                },
                listItemLabel: {
                    fontSize: 12,
                    marginLeft: 8,
                    display: "inline-block",
                    verticalAlign: "middle",
                    lineHeight: "20px",
                    maxWidth: "calc(100% - 32px)",
                    ...eg(1)
                },
                listItemLabelInline: {
                    fontSize: 12,
                    marginLeft: 8,
                    display: "inline",
                    lineHeight: "20px"
                },
                listItemSecondaryAction: {
                    color: a.palette.content.muted,
                    lineHeight: 0,
                    pointerEvents: b.isSecondaryActionNonInteractive ? "none" : "auto"
                },
                titleAdornmentWrapper: {
                    flex: 1,
                    marginLeft: 8,
                    display: "inline-block",
                    position: "relative",
                    "& .MuiChip-root": {
                        backgroundColor: "dark" === a.palette.mode ? "rgba(0, 0, 10, 0.2)" : "",
                        color: "dark" === a.palette.mode ? "" : a.palette.content.muted
                    }
                },
                titleAdornment: {
                    position: "absolute",
                    top: "calc(-1lh + 2px)",
                    left: 0
                }
            })),
            ei = (0, h.f)()(() => ({
                container: {
                    display: "inline-flex",
                    maxWidth: "100%",
                    overflow: "hidden",
                    alignItems: "baseline"
                },
                shrinkable: {
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap",
                    flexShrink: 1,
                    minWidth: 0
                },
                fixed: {
                    flexShrink: 0,
                    whiteSpace: "pre"
                },
                boldSeparator: {
                    flexShrink: 0,
                    whiteSpace: "nowrap",
                    margin: "0 8px",
                    fontWeight: 1e3
                }
            })),
            ej = ["strong"],
            ek = ["class"],
            el = a => a ? be.sanitize(a, {
                ALLOWED_TAGS: ej,
                ALLOWED_ATTR: ek
            }) : "",
            em = a => {
                var b;
                let {
                    item: c
                } = a, d, f, {
                    classes: h
                } = ei(), {
                    breadcrumb: i,
                    detailText: j,
                    detailHtml: k
                } = (d = null != (b = c.hubBreadcrumb) ? b : "", f = c.documentationContentType === bC.CreatorHub, c.authorName ? {
                    breadcrumb: d,
                    detailText: c.authorName,
                    detailHtml: ""
                } : !f && c.description ? {
                    breadcrumb: d,
                    detailText: "",
                    detailHtml: c.description
                } : {
                    breadcrumb: d,
                    detailText: "",
                    detailHtml: ""
                }), l = (0, e.useMemo)(() => el(k), [k]), m = !!j || !!l, n = a => j ? e.default.createElement("span", {
                    className: a
                }, j) : e.default.createElement("span", {
                    className: a,
                    dangerouslySetInnerHTML: {
                        __html: l
                    }
                });
                if (!i && !m) return null;
                if (!i) return n();
                if (!m) return e.default.createElement(e.default.Fragment, null, i);
                let o = i.split(g.$);
                if (o.length > 1) {
                    let a = o.slice(0, -1).join(g.$),
                        b = o[o.length - 1];
                    return e.default.createElement("span", {
                        className: h.container
                    }, e.default.createElement("span", {
                        className: h.shrinkable
                    }, a), e.default.createElement("span", {
                        className: h.fixed
                    }, "".concat(g.$).concat(b)), e.default.createElement("span", {
                        className: h.boldSeparator
                    }, dM), n(h.fixed))
                }
                return e.default.createElement("span", {
                    className: h.container
                }, e.default.createElement("span", {
                    className: h.shrinkable
                }, i), e.default.createElement("span", {
                    className: h.boldSeparator
                }, dM), n(h.fixed))
            },
            en = e.default.memo(a => {
                var b, c, f;
                let {
                    item: g,
                    className: h,
                    endAdornment: i,
                    locale: k,
                    onKeyboardModifierDetected: l
                } = a, m = (0, e.useRef)(null), {
                    onKeyDownSearch: n
                } = dv(m), [o, p] = (0, e.useState)(i), {
                    classes: q,
                    cx: r
                } = eh({
                    isSecondaryActionNonInteractive: !(null == o ? void 0 : o.onClick)
                }), {
                    translate: y
                } = (0, d.A)(), {
                    robloxSiteDomain: z
                } = co(), A = "".concat(cl(z), "/docs"), B = (0, e.useMemo)(() => dO(g, y), [g, y]), C = (0, e.useMemo)(() => {
                    var a;
                    return !!(null != (a = g.hubBreadcrumb) ? a : g.authorName)
                }, [g]), D = (0, e.useMemo)(() => el(g.title), [g.title]), E = (0, e.useMemo)(() => el(g.description), [g.description]), F = C ? e.default.createElement(j.f, {
                    variant: "body2",
                    color: "inherit",
                    className: q.listItemDescription
                }, e.default.createElement(em, {
                    item: g
                })) : g.documentationSubType === bJ.RobloxStaff || g.documentationSubType === bJ.CommunityResources || g.documentationSubType === bJ.CommunityTutorials ? e.default.createElement(j.f, {
                    variant: "body2",
                    color: "inherit",
                    className: q.listItemDescription
                }, (null == (c = g.author) ? void 0 : c.name) ? y("Label.PostedBy", {
                    authorName: null == (f = g.author) ? void 0 : f.name
                }) : "") : g.documentationSubType === bJ.Announcements ? e.default.createElement(d1, {
                    utcTime: g.updatedAtUtc,
                    locale: null != k ? k : d.v.English,
                    fallbackText: g.translatedCategoryDisplayText
                }) : g.translatedCategoryDisplayText && g.documentationContentType !== bC.CreatorHub ? e.default.createElement(j.f, {
                    variant: "body2",
                    color: "inherit",
                    className: q.listItemDescription
                }, g.translatedCategoryDisplayText) : g.description ? e.default.createElement(j.f, {
                    variant: "body2",
                    color: "inherit",
                    className: q.listItemDescription,
                    dangerouslySetInnerHTML: {
                        __html: E
                    }
                }) : B ? e.default.createElement(j.f, {
                    variant: "body2",
                    color: "inherit",
                    className: q.listItemDescription
                }, B) : null;
                return e.default.createElement(s.f, {
                    key: g.id,
                    ref: m,
                    tabIndex: 0,
                    "data-search-navigation-element": dr.ListItem,
                    onFocus: () => {
                        p({
                            Icon: d4
                        })
                    },
                    onBlur: () => {
                        p(i)
                    },
                    onKeyDown: a => {
                        let b = dE(a, !0);
                        if (dp(a)) {
                            var c, d;
                            if (a.preventDefault(), a.stopPropagation(), dG(b) && l && g.path) {
                                l(b);
                                let a = (null == (d = g.path) ? void 0 : d.startsWith("http")) ? g.path : "".concat(A).concat(g.path);
                                window.open(a, "_blank", "noopener,noreferrer");
                                return
                            }
                            null == (c = m.current) || c.click()
                        } else n(a)
                    },
                    componentsProps: {
                        root: {
                            className: r(q.listItem, h)
                        }
                    }
                }, e.default.createElement(t.f, {
                    className: q.listItemIcon,
                    "aria-hidden": "true"
                }, e.default.createElement("div", {
                    className: q.iconContainer
                }, e.default.createElement(ef, {
                    item: g
                }))), e.default.createElement(u.f, {
                    className: q.listItemText,
                    primaryTypographyProps: {
                        color: "inherit",
                        className: q.listItemPrimaryText
                    },
                    primary: e.default.createElement(e.default.Fragment, null, e.default.createElement(j.f, {
                        variant: g.isTitleCode ? "codeDense" : "body2",
                        component: "span",
                        color: "primary",
                        className: q.listItemTitle,
                        "aria-label": y("Label.Title"),
                        dangerouslySetInnerHTML: {
                            __html: D
                        }
                    }), !C && e.default.createElement("div", {
                        className: q.titleAdornmentWrapper
                    }, g.deprecated && e.default.createElement(v.f, {
                        label: y("Label.Deprecated") || "Deprecated",
                        className: q.titleAdornment,
                        size: "small",
                        color: "secondary",
                        variant: "outlined"
                    }))),
                    secondary: F
                }), e.default.createElement(w.f, {
                    className: q.listItemSecondaryAction
                }, o.onClick || o.onKeyDown ? e.default.createElement(x.f, {
                    edge: "end",
                    size: "small",
                    color: "inherit",
                    "aria-label": null != (b = o.label) ? b : "",
                    onClick: o.onClick,
                    onKeyDown: o.onKeyDown
                }, e.default.createElement(o.Icon, {
                    fontSize: "small",
                    color: "inherit",
                    "aria-hidden": "true"
                })) : e.default.createElement(o.Icon, {
                    fontSize: "small",
                    color: "inherit",
                    "aria-hidden": "true"
                })))
            });
        en.displayName = "SearchListItem";
        let eo = e.default.memo(a => {
            var b, c, f, g, h, i, j;
            let {
                item: k,
                onClickItem: l,
                className: m,
                ariaLabel: n,
                endAdornment: o,
                impressionContext: p
            } = a, q, r, s, t, u, v, w, x, z, A, B, {
                translate: C
            } = (0, d.A)(), {
                targetLocale: D
            } = (0, e.useContext)(dU), {
                currentProduct: E,
                eventLogger: F
            } = co(), G = (0, e.useRef)(null);
            j = p ? {
                currentProduct: E,
                locale: D,
                query: p.query,
                rank: p.rank,
                resultCategory: null != (b = k.documentationContentType) ? b : "",
                resultTitle: k.title,
                resultUrl: null != (c = k.path) ? c : "",
                searchSessionId: p.searchSessionId
            } : null, q = (0, e.useRef)(new Set), r = (0, e.useRef)(null), s = null == j ? void 0 : j.searchSessionId, t = null == j ? void 0 : j.resultUrl, u = null == j ? void 0 : j.currentProduct, v = null == j ? void 0 : j.locale, w = null == j ? void 0 : j.query, x = null == j ? void 0 : j.rank, z = null == j ? void 0 : j.resultCategory, B = (0, e.useMemo)(() => {
                let a = () => {
                    if (null == s || null == t) return;
                    let a = "".concat(s, ":").concat(t);
                    q.current.has(a) || (q.current.add(a), F.logImpressionEvent({
                        eventName: bP.ResultItemImpression,
                        parameters: {
                            currentProduct: null != u ? u : "",
                            locale: null != v ? v : "",
                            query: null != w ? w : "",
                            rank: null != x ? x.toString() : "",
                            refPageUrl: window.location.pathname,
                            resultCategory: null != z ? z : "",
                            resultTitle: null != A ? A : "",
                            resultUrl: t,
                            searchSessionId: s
                        }
                    }))
                };
                return {
                    debounced: () => {
                        r.current && window.clearTimeout(r.current), r.current = window.setTimeout(a, 100)
                    },
                    cancel: () => {
                        r.current && (window.clearTimeout(r.current), r.current = null)
                    }
                }
            }, [s, t, u, v, w, x, z, A = null == j ? void 0 : j.resultTitle, F]), (0, e.useEffect)(() => {
                let a = G.current;
                if (!a || null == s) return;
                let b = new IntersectionObserver(a => {
                    a.forEach(a => {
                        a.isIntersecting && B.debounced()
                    })
                }, {
                    root: null,
                    rootMargin: "0px",
                    threshold: .5
                });
                return b.observe(a), () => {
                    b.unobserve(a), b.disconnect(), B.cancel()
                }
            }, [G, s, t, B]);
            let H = (0, e.useMemo)(() => dO(k, C), [k, C]),
                I = k.documentationContentType !== bC.Store && (null == (h = k.path) ? void 0 : h.startsWith("http")),
                J = (0, e.useMemo)(() => dF(a => l(k, a)), [k, l]);
            return e.default.createElement("div", {
                ref: G,
                "data-search-result-url": null != (f = null == (i = k.resultRef) ? void 0 : i.url) ? f : k.path
            }, e.default.createElement(d_, {
                tabIndex: -1,
                href: null != (g = k.path) ? g : "",
                onClick: a => {
                    dC(a) ? l(k, dE(a, !1)) : l(k, bR.KeyboardEnter)
                },
                onAuxClick: J,
                isDocSiteUrl: k.documentationContentType !== bC.CreatorHub,
                skipLocalePrefix: !0,
                target: I ? "_blank" : void 0,
                rel: I ? "noopener noreferrer" : void 0,
                "aria-label": null != n ? n : dQ(k, H, C),
                style: {
                    textDecoration: "none",
                    color: "inherit"
                }
            }, e.default.createElement(en, {
                item: k,
                className: m,
                endAdornment: I ? {
                    Icon: y.f
                } : o,
                locale: D,
                onKeyboardModifierDetected: a => {
                    l(k, a)
                }
            })))
        });
        eo.displayName = "SearchListItemLink";
        let ep = e.default.memo(a => {
            let {
                item: b,
                className: c,
                onClickItem: f,
                onRemove: g,
                ariaLabel: h
            } = a, {
                translate: i
            } = (0, d.A)(), j = (0, e.useMemo)(() => ({
                Icon: z.f,
                label: i("Label.RemoveFromRecentlyVisited", {
                    title: b.title
                }),
                onClick: a => {
                    a.stopPropagation(), a.preventDefault(), g(b.id)
                },
                onKeyDown: a => {
                    dp(a) && g(b.id)
                }
            }), [b.id, b.title, g, i]), k = (0, e.useMemo)(() => dF(a => f(b, a)), [b, f]), l = (0, e.useMemo)(() => dO(b, i), [b, i]), m = null != h ? h : dQ(b, l, i);
            return e.default.createElement("a", {
                tabIndex: -1,
                href: b.path,
                onClick: a => {
                    dC(a) ? f(b, dE(a, !1)) : f(b, bR.KeyboardEnter)
                },
                onAuxClick: k,
                "aria-label": m,
                style: {
                    textDecoration: "none",
                    color: "inherit"
                }
            }, e.default.createElement(en, {
                item: b,
                className: c,
                endAdornment: j
            }))
        });
        ep.displayName = "RecentlyVisitedItem";
        let eq = (0, h.f)()(() => ({
                sectionTitleContainer: {
                    alignItems: "center",
                    display: "flex",
                    justifyContent: "flex-start",
                    padding: "0px 16px"
                },
                sectionTitleHasButtonIcon: {
                    padding: "0px 16px"
                },
                isClickable: {
                    cursor: "pointer"
                },
                sectionTitle: {
                    paddingRight: "2px",
                    lineHeight: "30px"
                },
                sectionTitleContainerAllResults: {
                    alignItems: "center",
                    display: "flex",
                    justifyContent: "flex-start",
                    padding: "0px 8px"
                },
                sectionTitleAllResults: {
                    paddingLeft: "2px",
                    lineHeight: "30px"
                },
                listContainer: {
                    padding: 0
                },
                chevronButton: {
                    padding: "4px"
                }
            })),
            er = a => {
                let {
                    showAllResultsButton: b = !1,
                    isTitleClickable: c,
                    title: f,
                    items: g,
                    onClickTitle: h,
                    onClearFilter: i,
                    onClickItem: k,
                    onRemove: l,
                    impressionContext: m,
                    allResultsLabel: n
                } = a, {
                    classes: o,
                    cx: p
                } = eq(), {
                    translate: q
                } = (0, d.A)(), {
                    visibleCount: r,
                    sentinelRef: s,
                    hasMore: t
                } = function(a) {
                    let [b, c] = (0, e.useState)(20), d = (0, e.useRef)(null);
                    (0, e.useEffect)(() => {
                        c(20)
                    }, [a]);
                    let f = b < a,
                        g = (0, e.useCallback)(b => {
                            d.current && (d.current.disconnect(), d.current = null), b && f && (d.current = new IntersectionObserver(b => {
                                var d;
                                (null == (d = b[0]) ? void 0 : d.isIntersecting) && c(b => Math.min(b + 20, a))
                            }, {
                                root: function(a) {
                                    let b = a.parentElement;
                                    for (; b;) {
                                        let {
                                            overflow: a,
                                            overflowY: c
                                        } = getComputedStyle(b);
                                        if (/(auto|scroll)/.test(a + c)) return b;
                                        b = b.parentElement
                                    }
                                    return null
                                }(b),
                                rootMargin: "200px"
                            }), d.current.observe(b))
                        }, [f, a, b]);
                    return (0, e.useEffect)(() => () => {
                        var a;
                        null == (a = d.current) || a.disconnect()
                    }, []), {
                        visibleCount: b,
                        sentinelRef: g,
                        hasMore: f
                    }
                }(g.length), u = (0, e.useMemo)(() => g.slice(0, r), [g, r]), v = (0, e.useCallback)((a, b) => {
                    k(a, b)
                }, [k]);
                !c || b || h || ct("SearchList: onClickTitle is required when isTitleClickable is true");
                let w = a => {
                        dC(a) ? null == h || h(bR.ClickCategoryTitle) : null == h || h(bR.KeyboardEnterCategoryTitle)
                    },
                    y = a => {
                        dC(a) ? null == i || i(bR.ClickCategoryTitle) : null == i || i(bR.KeyboardEnterCategoryTitle)
                    };
                return e.default.createElement(e.default.Fragment, null, !b && f && e.default.createElement("div", {
                    className: p(o.sectionTitleContainer, {
                        [o.sectionTitleHasButtonIcon]: c
                    })
                }, e.default.createElement(j.f, {
                    variant: "tableHead",
                    component: "h2",
                    color: "primary",
                    onClick: c ? w : void 0,
                    className: p(o.sectionTitle, {
                        [o.isClickable]: c
                    })
                }, f), c && e.default.createElement(x.f, {
                    onClick: w,
                    "aria-label": q("Label.ClickFilter") || "Click filter",
                    color: "secondary",
                    className: o.chevronButton
                }, e.default.createElement(A.f, null))), b && e.default.createElement("div", {
                    className: o.sectionTitleContainerAllResults
                }, e.default.createElement(x.f, {
                    onClick: y,
                    "aria-label": null != n ? n : q("Label.AllResults") || "All Results",
                    color: "secondary",
                    className: o.chevronButton
                }, e.default.createElement(B.f, null)), e.default.createElement(j.f, {
                    variant: "tableHead",
                    component: "h2",
                    color: "primary",
                    className: p(o.sectionTitleAllResults, {
                        [o.isClickable]: c
                    }),
                    onClick: c ? y : void 0
                }, null != n ? n : q("Label.AllResults") || "All Results")), e.default.createElement(C.f, {
                    className: o.listContainer,
                    "data-list-container": dq.List,
                    tabIndex: -1
                }, u.map((a, b) => l ? e.default.createElement(ep, {
                    key: a.id,
                    item: a,
                    onClickItem: v,
                    onRemove: l,
                    className: a.className,
                    ariaLabel: a.ariaLabel
                }) : e.default.createElement(eo, {
                    key: a.id,
                    item: a,
                    onClickItem: v,
                    className: a.className,
                    ariaLabel: a.ariaLabel,
                    endAdornment: dN,
                    impressionContext: m ? {
                        ...m,
                        rank: b
                    } : void 0
                })), t && e.default.createElement("div", {
                    ref: s,
                    "aria-hidden": "true",
                    style: {
                        height: 1
                    }
                })))
            },
            es = a => {
                let {
                    isContentTypeFilterDefault: b,
                    searchListItems: c,
                    storeItems: f,
                    onClickItem: g,
                    onClickFilter: h,
                    onClearFilter: i,
                    onClickDisplayFilter: j,
                    onClearDisplayFilter: k,
                    searchSessionId: l,
                    query: m
                } = a, {
                    setExclusions: n
                } = (0, e.useContext)(dW), {
                    translate: o
                } = (0, d.A)(), {
                    displayFilter: p,
                    isFilterDefault: q,
                    isDocSiteContext: r,
                    maxResultsPerCategory: s
                } = (0, e.useContext)(dm);
                (0, e.useEffect)(() => {
                    n(Object.values(c).flat().map(a => a.title))
                }, [c, n]);
                let t = (0, e.useMemo)(() => Object.values(c).flat().reduce((a, b) => {
                        var c, d;
                        let e = bF(null != (c = b.documentationContentType) ? c : null);
                        return a[e] = [...null != (d = a[e]) ? d : [], b], a
                    }, {}), [c]),
                    u = (0, e.useMemo)(() => Object.keys(c), [c]),
                    v = (0, e.useMemo)(() => u.reduce((a, b) => {
                        let c = dz.find(a => a.value === b);
                        return c && (a[b] = c), a
                    }, {}), [u]),
                    w = l && m ? {
                        searchSessionId: l,
                        query: m
                    } : void 0,
                    x = p === bD && r ? o("Label.AllLearnResults") || "All Learn Results" : void 0,
                    y = dy.find(a => a.value === bE),
                    z = !!f && f.length > 0,
                    A = (0, e.useMemo)(() => f ? function(a) {
                        let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 2,
                            c = new Map;
                        return a.forEach(a => {
                            var d, e;
                            let f = null != (d = a.storeCategoryIndex) ? d : 0,
                                g = null != (e = c.get(f)) ? e : [];
                            g.length < b && g.push(a), c.set(f, g)
                        }), Array.from(c.keys()).sort((a, b) => a - b).flatMap(a => {
                            var b;
                            return null != (b = c.get(a)) ? b : []
                        })
                    }(f) : [], [f]);
                return e.default.createElement(e.default.Fragment, null, (() => {
                    var a, d, l, m;
                    if (q) {
                        let a = Object.keys(t).filter(a => "Hub" === a || a === bD).map(a => {
                            let b = t[a],
                                c = dy.find(b => b.value === a);
                            if (!c || !b || 0 === b.length) return null;
                            let d = s ? b.slice(0, s) : b;
                            return e.default.createElement(er, {
                                key: a,
                                isTitleClickable: !0,
                                items: d,
                                title: o(c.translationKey) || c.fallbackLabel,
                                onClickItem: g,
                                onClickTitle: a => null == j ? void 0 : j(c, a),
                                showAllResultsButton: !1,
                                impressionContext: w
                            })
                        });
                        return e.default.createElement(e.default.Fragment, null, a, (a => {
                            if (!z || !y || !f) return null;
                            let b = s ? f.slice(0, s) : f;
                            return e.default.createElement(er, {
                                key: a,
                                isTitleClickable: !0,
                                items: b,
                                title: o(y.translationKey) || y.fallbackLabel,
                                onClickItem: g,
                                onClickTitle: a => null == j ? void 0 : j(y, a),
                                showAllResultsButton: !1,
                                impressionContext: w
                            })
                        })("store-default"))
                    }
                    if (p === bE) return z && y && f ? e.default.createElement(er, {
                        key: "store",
                        isTitleClickable: !0,
                        items: A,
                        title: o(y.translationKey) || y.fallbackLabel || "Store",
                        onClickItem: g,
                        onClearFilter: a => null == k ? void 0 : k(y, a),
                        showAllResultsButton: !0,
                        impressionContext: w
                    }) : null;
                    if ("Hub" === p) {
                        let b = null != (a = t.Hub) ? a : [],
                            c = dy.find(a => "Hub" === a.value);
                        return 0 === b.length ? null : e.default.createElement(er, {
                            key: "hub",
                            isTitleClickable: !0,
                            items: b,
                            title: o(null != (d = null == c ? void 0 : c.translationKey) ? d : "Label.Hub") || (null == c ? void 0 : c.fallbackLabel) || "Hub",
                            onClickItem: g,
                            onClearFilter: c ? a => null == k ? void 0 : k(c, a) : void 0,
                            showAllResultsButton: !0,
                            impressionContext: w
                        })
                    }
                    if (p === bD) {
                        if (r) return u.map(a => {
                            let d = c[a],
                                f = v[a];
                            return f && d ? e.default.createElement(er, {
                                key: a,
                                isTitleClickable: !0,
                                items: d,
                                title: o(f.translationKey) || f.fallbackLabel,
                                onClickItem: g,
                                onClickTitle: a => null == h ? void 0 : h(f, a),
                                onClearFilter: a => null == i ? void 0 : i(f, a),
                                showAllResultsButton: !b,
                                allResultsLabel: x,
                                impressionContext: w
                            }) : null
                        });
                        let a = null != (l = t[bD]) ? l : [],
                            d = dy.find(a => a.value === bD);
                        return 0 === a.length ? null : e.default.createElement(er, {
                            key: "learn",
                            isTitleClickable: !0,
                            items: a,
                            title: o(null != (m = null == d ? void 0 : d.translationKey) ? m : "Label.Learn") || (null == d ? void 0 : d.fallbackLabel) || "Learn",
                            onClickItem: g,
                            onClearFilter: d ? a => null == k ? void 0 : k(d, a) : void 0,
                            showAllResultsButton: !0,
                            impressionContext: w
                        })
                    }
                    return u.map(a => {
                        let d = c[a],
                            f = v[a];
                        return f && d ? e.default.createElement(er, {
                            key: a,
                            isTitleClickable: !0,
                            items: d,
                            title: o(f.translationKey),
                            onClickItem: g,
                            onClickTitle: a => null == h ? void 0 : h(f, a),
                            onClearFilter: a => null == i ? void 0 : i(f, a),
                            showAllResultsButton: !b,
                            impressionContext: w
                        }) : null
                    })
                })())
            },
            et = (0, h.f)()((a, b) => {
                let {
                    isSearchContentNothing: c = !1
                } = b;
                return {
                    dialogPaper: {
                        ...a.border.radius.medium,
                        width: "90vw",
                        [a.breakpoints.down(a.breakpoints.values.Medium)]: {
                            width: "100vw",
                            ...a.border.radius.none
                        },
                        maxWidth: 800,
                        position: "absolute",
                        margin: "0px auto",
                        top: 64
                    },
                    dialogContent: {
                        padding: c ? "0px" : "0px 0px 8px 0px",
                        "&:first-child": {
                            paddingTop: 0
                        }
                    },
                    searchContainer: {
                        backgroundColor: "transparent",
                        position: "relative",
                        [a.breakpoints.down(a.breakpoints.values.Small)]: {
                            ...a.border.radius.circle
                        }
                    },
                    searchInput: {
                        backgroundColor: "transparent",
                        fontSize: 14,
                        [a.breakpoints.down(a.breakpoints.values.Medium)]: {
                            fontSize: 16
                        },
                        padding: 0
                    },
                    searchInputOutline: {
                        border: "none"
                    },
                    searchInputOutlineRoot: {
                        padding: "12px 16px"
                    },
                    searchDivider: {
                        margin: "0 0 8px"
                    },
                    searchStartAdornment: {
                        marginRight: "12px"
                    },
                    searchFilterChip: {
                        marginLeft: 8
                    },
                    bottomSearchList: {
                        padding: "0px"
                    },
                    emptyResults: {
                        padding: "8px 16px 16px 16px"
                    },
                    resultsContainer: {
                        overflowX: "hidden",
                        maxHeight: "calc(100vh - 173px)",
                        [a.breakpoints.down(a.breakpoints.values.Medium)]: {
                            maxHeight: "100%",
                            overflow: "hidden"
                        }
                    }
                }
            }),
            eu = (0, h.f)()(() => ({
                filterChipsSection: {
                    display: "flex",
                    flexDirection: "column"
                },
                filterChipsSectionTitle: {
                    padding: "8px 16px"
                },
                filterChips: {
                    display: "flex",
                    flexWrap: "wrap",
                    gap: 8,
                    padding: "8px 16px"
                }
            })),
            ev = a => {
                let {
                    filter: b,
                    onClickFilter: c,
                    translate: d
                } = a, f = (0, e.useRef)(null), {
                    onKeyDownSearch: g
                } = dv(f);
                return e.default.createElement(v.f, {
                    ref: f,
                    label: d("".concat(b.translationKey)) || b.fallbackLabel,
                    size: "small",
                    color: "secondary",
                    tabIndex: 0,
                    "data-search-navigation-element": dr.Chip,
                    onClick: a => {
                        dC(a) && c(b, bR.ClickCategoryPill)
                    },
                    onKeyDown: a => {
                        dp(a) ? (a.preventDefault(), a.stopPropagation(), c(b, bR.KeyboardEnterCategoryPill)) : g(a)
                    }
                })
            },
            ew = a => {
                let {
                    filter: b,
                    onClickFilter: c,
                    translate: d
                } = a, f = (0, e.useRef)(null), {
                    onKeyDownSearch: g
                } = dv(f);
                return e.default.createElement(v.f, {
                    ref: f,
                    label: d("".concat(b.translationKey)) || b.fallbackLabel,
                    size: "small",
                    color: "secondary",
                    tabIndex: 0,
                    "data-search-navigation-element": dr.Chip,
                    onClick: a => {
                        dC(a) && c(b, bR.ClickCategoryPill)
                    },
                    onKeyDown: a => {
                        dp(a) ? (a.preventDefault(), a.stopPropagation(), c(b, bR.KeyboardEnterCategoryPill)) : g(a)
                    }
                })
            },
            ex = a => {
                let {
                    onClickFilter: b
                } = a, {
                    classes: c
                } = eu(), {
                    translate: f
                } = (0, d.A)();
                return e.default.createElement("div", {
                    className: c.filterChipsSection
                }, e.default.createElement(j.f, {
                    variant: "tableHead",
                    component: "h2",
                    color: "secondary",
                    className: c.filterChipsSectionTitle
                }, f("Label.FilterByCategory") || "Filter by category"), e.default.createElement("div", {
                    className: c.filterChips,
                    "data-filter-chips-container": dq.Chips
                }, dz.map(a => e.default.createElement(ev, {
                    key: a.value,
                    filter: a,
                    onClickFilter: b,
                    translate: f
                }))))
            },
            ey = a => {
                let {
                    onClickFilter: b
                } = a, {
                    classes: c
                } = eu(), {
                    translate: f
                } = (0, d.A)();
                return e.default.createElement("div", {
                    className: c.filterChipsSection
                }, e.default.createElement(j.f, {
                    variant: "tableHead",
                    component: "h2",
                    color: "secondary",
                    className: c.filterChipsSectionTitle
                }, f("Label.FilterByCategory") || "Filter by category"), e.default.createElement("div", {
                    className: c.filterChips,
                    "data-filter-chips-container": dq.Chips
                }, dy.map(a => e.default.createElement(ew, {
                    key: a.value,
                    filter: a,
                    onClickFilter: b,
                    translate: f
                }))))
            },
            ez = [{
                id: "3d",
                translationKey: "Label.Store3DAssets",
                fallbackLabel: "3D Assets",
                storePath: "/store/category/3d",
                Icon: () => e.default.createElement("svg", {
                    width: "28",
                    height: "28",
                    viewBox: "0 0 20 20",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg",
                    "aria-hidden": "true"
                }, e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M4.46323 5.69658C4.2718 5.80711 4.2717 6.08338 4.46305 6.19404L9.71412 9.23083C9.8922 9.33382 10.1118 9.33373 10.2898 9.23061L15.5339 6.19243C15.7251 6.08167 15.7249 5.80556 15.5335 5.69509L10.2869 2.66597C10.1092 2.56334 9.89017 2.56334 9.71241 2.66597L4.46323 5.69658ZM16.5417 7.43494C16.5417 7.21361 16.3019 7.07542 16.1104 7.18637L10.8608 10.2278C10.6834 10.3305 10.5742 10.5199 10.5742 10.7249V16.779C10.5742 17.0001 10.8136 17.1383 11.0051 17.0278L16.2544 13.9971C16.4322 13.8945 16.5417 13.7048 16.5417 13.4995V7.43494ZM8.99428 17.0278C9.18579 17.1384 9.42518 17.0002 9.42518 16.779V10.7225C9.42518 10.5174 9.31583 10.3279 9.13828 10.2252L3.88873 7.18926C3.69722 7.07851 3.45765 7.21671 3.45765 7.43794V13.4995C3.45765 13.7048 3.56715 13.8945 3.74491 13.9971L8.99428 17.0278ZM10.8615 1.67086C10.3282 1.36297 9.67116 1.36297 9.13788 1.67086L3.17039 5.11619C2.63711 5.42408 2.30859 5.99308 2.30859 6.60886V13.4995C2.30859 14.1153 2.63711 14.6843 3.17039 14.9922L9.13788 18.4375C9.67116 18.7454 10.3282 18.7454 10.8615 18.4375L16.829 14.9922C17.3622 14.6843 17.6908 14.1153 17.6908 13.4995V6.60886C17.6908 5.99308 17.3622 5.42408 16.829 5.11619L10.8615 1.67086Z",
                    fill: "currentColor"
                }))
            }, {
                id: "visual-effects",
                translationKey: "Label.StoreVisualEffects",
                fallbackLabel: "Visual Effects",
                storePath: "/store/category/visual-effects",
                Icon: () => e.default.createElement("svg", {
                    width: "28",
                    height: "28",
                    viewBox: "0 0 20 20",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg",
                    "aria-hidden": "true"
                }, e.default.createElement("path", {
                    d: "M16.2583 2.56667L2.56667 16.2583C2.64167 16.5417 2.79167 16.8 2.99167 17.0083C3.2 17.2083 3.45833 17.3583 3.74167 17.4333L17.4417 3.74167C17.2833 3.16667 16.8333 2.71667 16.2583 2.56667ZM9.9 2.5L2.5 9.9V12.2583L12.2583 2.5H9.9ZM4.16667 2.5C3.25 2.5 2.5 3.25 2.5 4.16667V5.83333L5.83333 2.5H4.16667ZM15.8333 17.5C16.2917 17.5 16.7083 17.3167 17.0083 17.0083C17.3167 16.7083 17.5 16.2917 17.5 15.8333V14.1667L14.1667 17.5H15.8333ZM7.74167 17.5H10.1L17.5 10.1V7.74167L7.74167 17.5Z",
                    fill: "currentColor"
                }))
            }, {
                id: "2d",
                translationKey: "Label.Store2DAssets",
                fallbackLabel: "2D Assets",
                storePath: "/store/category/2d",
                Icon: () => e.default.createElement("svg", {
                    width: "28",
                    height: "28",
                    viewBox: "0 0 20 20",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg",
                    "aria-hidden": "true"
                }, e.default.createElement("path", {
                    d: "M6.55048 8.27529C7.18551 8.27529 7.7003 7.7605 7.7003 7.12547C7.7003 6.49043 7.18551 5.97564 6.55048 5.97564C5.91544 5.97564 5.40065 6.49043 5.40065 7.12547C5.40065 7.7605 5.91544 8.27529 6.55048 8.27529Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M1.95117 15.7492C1.95117 16.3842 2.46597 16.899 3.101 16.899H16.8989C17.5339 16.899 18.0487 16.3842 18.0487 15.7492V4.2509C18.0487 3.61587 17.5339 3.10107 16.8989 3.10107H3.101C2.46597 3.10107 1.95117 3.61587 1.95117 4.2509V15.7492ZM16.8989 4.2509H3.101V12.6365L4.5876 11.1499C5.03664 10.7008 5.76467 10.7008 6.2137 11.1499L7.12539 12.0615L10.9116 8.27529C11.3607 7.82626 12.0887 7.82626 12.5377 8.27529L16.8989 12.6365V4.2509ZM16.8989 15.7492V14.2626L11.7247 9.08834L7.93844 12.8746C7.4894 13.3236 6.76137 13.3236 6.31234 12.8746L5.40065 11.9629L3.101 14.2626V15.7492H16.8989Z",
                    fill: "currentColor"
                }))
            }, {
                id: "gameplay",
                translationKey: "Label.StoreGameplay",
                fallbackLabel: "Gameplay",
                storePath: "/store/category/gameplay",
                Icon: () => e.default.createElement("svg", {
                    width: "28",
                    height: "28",
                    viewBox: "0 0 20 20",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg",
                    "aria-hidden": "true"
                }, e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M12.5498 14.3037V19.084H7.44922V14.3037L9.99902 11.7529L12.5498 14.3037ZM8.81641 14.8711V17.7168H11.1826V14.8711L9.99902 13.6885L8.81641 14.8711Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M5.69629 7.4502L8.24609 10L5.69629 12.5508H0.916016V7.4502H5.69629ZM2.28223 8.81738V11.1836H5.12793L6.31152 10L5.12793 8.81738H2.28223Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M19.083 7.4502V12.5508H14.3027L11.752 10L14.3027 7.4502H19.083ZM14.8701 8.81738L13.6875 10L14.8701 11.1836H17.7158V8.81738H14.8701Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M12.5498 0.916992V5.69629L9.99902 8.24707L7.44922 5.69727V0.916992H12.5498ZM8.81641 2.2832V5.12891L9.99902 6.3125L11.1826 5.12891V2.2832H8.81641Z",
                    fill: "currentColor"
                }))
            }, {
                id: "plugins",
                translationKey: "Label.StorePlugins",
                fallbackLabel: "Plugins",
                storePath: "/store/plugins",
                Icon: () => e.default.createElement("svg", {
                    width: "28",
                    height: "28",
                    viewBox: "0 0 20 20",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg",
                    "aria-hidden": "true"
                }, e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M9.50977 0.921875C10.6032 0.922139 11.4912 1.81077 11.4912 2.9043V3.1543H15.3115C16.1551 3.15456 16.8467 3.84585 16.8467 4.68945V8.50977H17.0967C18.1901 8.51003 19.0781 9.3977 19.0781 10.4912C19.0779 11.5845 18.19 12.4724 17.0967 12.4727H16.8467V16.293C16.8464 17.1364 16.1549 17.8279 15.3115 17.8281H12.1699V17.8105C12.1699 16.3427 10.9776 15.1507 9.50977 15.1504C8.04176 15.1504 6.84961 16.3425 6.84961 17.8105V17.8281H3.70801C2.91713 17.8281 2.25992 17.2202 2.18066 16.4492L2.17188 16.293V13.1514H2.19043C3.65806 13.1511 4.85032 11.9588 4.85059 10.4912C4.85057 9.02337 3.65821 7.83132 2.19043 7.83105H2.18164V4.68945C2.18165 3.84406 2.86587 3.1543 3.70801 3.1543H7.52832V2.9043C7.52832 1.81062 8.41609 0.921885 9.50977 0.921875ZM9.50977 2.20801C9.12178 2.20802 8.81348 2.51631 8.81348 2.9043V4.43945H3.45703L3.4668 6.58301L3.46777 6.75293L3.62598 6.81445C5.09419 7.38524 6.13573 8.82115 6.13574 10.4912C6.13554 12.1603 5.08628 13.597 3.61719 14.168L3.45801 14.2295V16.543H5.77148L5.83301 16.3838C6.40396 14.9144 7.84036 13.8652 9.50977 13.8652C11.179 13.8654 12.6156 14.9146 13.1865 16.3838L13.248 16.543H15.5615V11.1875H17.0967C17.4843 11.1872 17.7927 10.8788 17.793 10.4912C17.793 10.1034 17.4844 9.79518 17.0967 9.79492H15.5615V4.43945H10.2061V2.9043C10.2061 2.51647 9.89753 2.20827 9.50977 2.20801Z",
                    fill: "currentColor"
                }))
            }, {
                id: "audio",
                translationKey: "Label.StoreAudio",
                fallbackLabel: "Audio",
                storePath: "/store/audio",
                Icon: () => e.default.createElement("svg", {
                    width: "28",
                    height: "28",
                    viewBox: "0 0 20 20",
                    fill: "none",
                    xmlns: "http://www.w3.org/2000/svg",
                    "aria-hidden": "true"
                }, e.default.createElement("path", {
                    fillRule: "evenodd",
                    clipRule: "evenodd",
                    d: "M2.5 6.25H4.375L7.44094 2.90534C7.6777 2.64706 8.012 2.5 8.36238 2.5H9.375C10.0654 2.5 10.625 3.05964 10.625 3.75V16.25C10.625 16.9404 10.0654 17.5 9.375 17.5H8.36238C8.012 17.5 7.6777 17.3529 7.44094 17.0947L4.375 13.75H2.5C1.80964 13.75 1.25 13.1904 1.25 12.5V7.5C1.25 6.80964 1.80964 6.25 2.5 6.25ZM4.92488 7.5L8.36238 3.75L9.375 3.75V16.25H8.36238L4.92488 12.5H2.5V7.5H4.92488Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    d: "M15.4588 14.2703C15.3 14.6823 14.7734 14.7737 14.4612 14.4615C14.2768 14.2771 14.2246 13.9998 14.3168 13.7558C14.7582 12.5881 14.9997 11.3223 14.9997 10C14.9997 8.67775 14.7582 7.4119 14.3168 6.24419C14.2246 6.00023 14.2768 5.72292 14.4612 5.5385C14.7734 5.22632 15.3 5.31773 15.4588 5.72968C15.9697 7.05486 16.2497 8.49472 16.2497 10C16.2497 11.5053 15.9697 12.9452 15.4588 14.2703Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    d: "M16.24 15.6181C16.1215 15.8678 16.1664 16.1667 16.3619 16.3621C16.66 16.6602 17.1607 16.5897 17.3431 16.2095C18.2447 14.3299 18.7497 12.224 18.7497 10C18.7497 7.77606 18.2447 5.67007 17.3431 3.79047C17.1607 3.41035 16.66 3.33977 16.3619 3.63788C16.1664 3.83333 16.1215 4.13217 16.24 4.3819C17.0478 6.085 17.4997 7.98972 17.4997 10C17.4997 12.0103 17.0478 13.915 16.24 15.6181Z",
                    fill: "currentColor"
                }), e.default.createElement("path", {
                    d: "M13.4872 12.2124C13.3751 12.6758 12.8052 12.8055 12.4681 12.4684C12.3017 12.302 12.2401 12.0591 12.2929 11.8298C12.4282 11.2417 12.4997 10.6292 12.4997 10C12.4997 9.37081 12.4282 8.75832 12.2929 8.17023C12.2401 7.94087 12.3017 7.69806 12.4681 7.53164C12.8052 7.1945 13.3751 7.32417 13.4872 7.78759C13.6588 8.49698 13.7497 9.23787 13.7497 10C13.7497 10.7621 13.6588 11.503 13.4872 12.2124Z",
                    fill: "currentColor"
                }))
            }];

        function eA(a, b, c) {
            let d = c.trim();
            return d ? "".concat(a).concat(b, "?keyword=").concat(encodeURIComponent(d)) : "".concat(a).concat(b)
        }
        let eB = (0, h.f)()(a => ({
                row: {
                    display: "flex",
                    alignItems: "center",
                    padding: "8px 16px",
                    minHeight: "calc(1.4em * 2 + 16px)",
                    boxSizing: "border-box",
                    fontSize: 14,
                    lineHeight: 1.4,
                    color: a.palette.content.muted,
                    textDecoration: "none",
                    cursor: "pointer",
                    transition: "background-color 150ms cubic-bezier(0.4, 0, 0.2, 1)",
                    "&:hover, &:focus-visible": {
                        backgroundColor: a.palette.states.hover,
                        textDecoration: "none"
                    }
                },
                iconContainer: {
                    width: 44,
                    minWidth: 0,
                    display: "flex",
                    alignItems: "center",
                    color: "inherit"
                },
                iconInner: {
                    width: 28,
                    height: 28,
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                    flexShrink: 0
                },
                label: {
                    flex: 1,
                    lineHeight: 1.4,
                    minWidth: 0
                },
                query: {
                    color: a.palette.content.standard,
                    fontWeight: 600
                },
                suffix: {
                    color: a.palette.content.muted
                },
                endAdornment: {
                    display: "flex",
                    alignItems: "center",
                    marginLeft: 8,
                    color: a.palette.content.muted,
                    lineHeight: 0
                }
            })),
            eC = a => {
                let {
                    query: b,
                    onClickItem: c
                } = a, {
                    robloxSiteDomain: f
                } = co(), {
                    translate: g
                } = (0, d.A)(), {
                    classes: h
                } = eB(), i = (0, e.useRef)(null), {
                    onKeyDownSearch: k
                } = dv(i), [l, m] = (0, e.useState)(!1), n = b.trim(), o = eA(cl(f), "/store/models", b), p = (0, e.useMemo)(() => dF(a => c(o, a)), [o, c]);
                if (!n) return null;
                let q = g("Label.InStoreSuffix") || "in Store",
                    r = g("Label.SearchInStoreAriaLabel", {
                        query: n
                    }) || "Search for ".concat(n, " in the Creator Store");
                return e.default.createElement("a", {
                    ref: i,
                    href: o,
                    tabIndex: 0,
                    "data-search-navigation-element": dr.ListItem,
                    onClick: a => {
                        c(o, dC(a) ? dE(a, !1) : bR.KeyboardEnter)
                    },
                    onAuxClick: p,
                    onKeyDown: k,
                    onFocus: () => m(!0),
                    onBlur: () => m(!1),
                    "aria-label": r,
                    className: h.row
                }, e.default.createElement("span", {
                    className: h.iconContainer,
                    "aria-hidden": "true"
                }, e.default.createElement("span", {
                    className: h.iconInner
                }, e.default.createElement(d8, null))), e.default.createElement(j.f, {
                    variant: "body2",
                    component: "span",
                    className: h.label
                }, e.default.createElement("span", {
                    className: h.query
                }, n), " ", e.default.createElement("span", {
                    className: h.suffix
                }, q)), l && e.default.createElement("span", {
                    className: h.endAdornment,
                    "aria-hidden": "true"
                }, e.default.createElement(d4, null)))
            };

        function eD(a) {
            var b, c, d, e;
            let f, h, i, j = a.metadata,
                {
                    displayTitle: k,
                    hubBreadcrumb: l
                } = null != j.breadcrumb ? {
                    displayTitle: j.title,
                    hubBreadcrumb: j.breadcrumb
                } : (h = (f = (e = j.title).split(g.$).map(a => a.trim()))[f.length - 1] || e, i = e !== h ? e : void 0, {
                    displayTitle: h,
                    hubBreadcrumb: i
                });
            return {
                id: a.id,
                title: k,
                path: j.path,
                className: j.className,
                ariaLabel: j.ariaLabel,
                translatedCategoryDisplayText: j.translatedCategoryDisplayText,
                documentationContentType: j.documentationContentType ? bM(j.documentationContentType) : null,
                documentationSubType: bN(null != (b = j.documentationSubType) ? b : ""),
                documentationThirdType: bO(null != (c = j.documentationThirdType) ? c : ""),
                createdAtUtc: j.createdAtUtc,
                updatedAtUtc: j.updatedAtUtc,
                author: j.author,
                description: "",
                type: null != (d = j.type) ? d : j.contentType,
                isTitleCode: j.isTitleCode,
                label: j.label,
                ignoreHash: j.ignoreHash,
                entityId: j.entityId,
                hubType: j.contentType,
                entityName: j.entityName,
                authorName: j.authorName,
                hubBreadcrumb: l
            }
        }
        let eE = {
                getRecentlyVisited: async a => (await g.C.getRecentlyVisited(a)).map(eD),
                async addToRecentlyVisited(a) {
                    if (!a.path) return;
                    let b = function(a) {
                        var b;
                        let c = a.ignoreHash ? null == (b = a.path) ? void 0 : b.replace(/#.*$/, "") : a.path,
                            d = c || "",
                            {
                                id: e
                            } = (0, g.B)({
                                pathname: d.replace(/\?.*$/, ""),
                                search: d.includes("?") ? "?".concat(d.split("?")[1]) : "",
                                origin: ""
                            });
                        return {
                            id: e || a.id,
                            accessedAt: "number" == typeof a.accessedAt ? a.accessedAt : Date.now(),
                            metadata: {
                                title: a.title,
                                path: c || "",
                                breadcrumb: a.hubBreadcrumb || void 0,
                                className: a.className,
                                ariaLabel: a.ariaLabel,
                                translatedCategoryDisplayText: a.translatedCategoryDisplayText,
                                documentationContentType: a.documentationContentType,
                                documentationSubType: a.documentationSubType,
                                documentationThirdType: a.documentationThirdType,
                                createdAtUtc: a.createdAtUtc,
                                updatedAtUtc: a.updatedAtUtc,
                                author: function(a) {
                                    var b, c;
                                    if (!a) return;
                                    let d = "id" in a ? a.id : void 0,
                                        e = "hasVerifiedBadge" in a ? a.hasVerifiedBadge : void 0;
                                    return {
                                        id: "string" == typeof d || "number" == typeof d ? d : void 0,
                                        name: null != (b = a.name) ? b : void 0,
                                        displayName: null != (c = a.displayName) ? c : void 0,
                                        hasVerifiedBadge: "boolean" == typeof e ? e : void 0
                                    }
                                }(a.author),
                                description: a.description,
                                type: a.type,
                                isTitleCode: a.isTitleCode,
                                label: a.label,
                                ignoreHash: a.ignoreHash,
                                entityId: a.entityId,
                                contentType: a.hubType
                            }
                        }
                    }(a);
                    await g.C.addToRecentlyVisited(b)
                },
                async removeFromRecentlyVisited(a) {
                    return await g.C.removeFromRecentlyVisited(a), this.getRecentlyVisited()
                }
            },
            eF = (0, h.f)()(() => ({
                emptyDiv: {
                    marginTop: "-8px",
                    height: "0px"
                }
            }));
        var eG = e.default.memo(a => {
            let {
                impressionRef: b,
                locale: c,
                onClickItem: f,
                searchSessionId: g
            } = a, {
                translate: h
            } = (0, d.A)(), {
                currentProduct: i,
                eventLogger: j
            } = co(), [k, l] = (0, e.useState)([]), {
                classes: m
            } = eF();
            return (0, e.useEffect)(() => {
                (async () => {
                    l(await eE.getRecentlyVisited())
                })()
            }, []), (0, e.useEffect)(() => {
                g && 0 !== k.length && b.current !== g && (b.current = g, (a => {
                    let {
                        eventLogger: b,
                        locale: c,
                        recentlyVisited: d,
                        currentProduct: e,
                        searchSessionId: f
                    } = a;
                    b.logImpressionEvent({
                        eventName: bP.RecentlyVisitedImpression,
                        parameters: {
                            locale: c,
                            numVisited: d.length.toString(),
                            refPageUrl: window.location.pathname,
                            currentProduct: e,
                            searchSessionId: f,
                            visitedTitles: d.map(a => a.title).join("|"),
                            visitedUrls: d.map(a => a.path).join("|")
                        }
                    })
                })({
                    eventLogger: j,
                    locale: c,
                    recentlyVisited: k,
                    currentProduct: i,
                    searchSessionId: g
                }))
            }, [g, k, b, c, i, j]), k.length > 0 ? e.default.createElement(er, {
                title: h("Label.RecentlyVisited"),
                isTitleClickable: !1,
                items: k,
                onRemove: a => {
                    let b = k.find(b => b.id === a);
                    b && (a => {
                        var b;
                        let {
                            eventLogger: c,
                            interaction: d,
                            item: e,
                            locale: f,
                            recentlyVisited: g,
                            currentProduct: h,
                            searchSessionId: i
                        } = a;
                        c.logClickEvent({
                            eventName: bP.RecentlyVisitedDeleted,
                            parameters: {
                                interaction: d,
                                locale: f,
                                numVisited: g.length.toString(),
                                rank: g.indexOf(e).toString(),
                                refPageUrl: window.location.pathname,
                                currentProduct: h,
                                searchSessionId: i,
                                visitedTitle: e.title,
                                visitedUrl: null != (b = e.path) ? b : ""
                            }
                        })
                    })({
                        eventLogger: j,
                        interaction: bR.Click,
                        item: b,
                        locale: c,
                        recentlyVisited: k,
                        currentProduct: i,
                        searchSessionId: g
                    }), (async a => {
                        l(await eE.removeFromRecentlyVisited(a))
                    })(a)
                },
                onClickItem: (a, b) => {
                    (a => {
                        var b;
                        let {
                            eventLogger: c,
                            interaction: d,
                            item: e,
                            locale: f,
                            recentlyVisited: g,
                            currentProduct: h,
                            searchSessionId: i
                        } = a;
                        c.logClickEvent({
                            eventName: bP.RecentlyVisitedClicked,
                            parameters: {
                                interaction: d,
                                locale: f,
                                numVisited: g.length.toString(),
                                rank: g.indexOf(e).toString(),
                                refPageUrl: window.location.pathname,
                                currentProduct: h,
                                searchSessionId: i,
                                visitedTitle: e.title,
                                visitedUrl: null != (b = e.path) ? b : ""
                            }
                        })
                    })({
                        eventLogger: j,
                        interaction: b,
                        item: a,
                        locale: c,
                        recentlyVisited: k,
                        currentProduct: i,
                        searchSessionId: g
                    }), f(a, b)
                }
            }) : e.default.createElement("div", {
                className: m.emptyDiv
            })
        });
        let eH = (0, h.f)()(a => ({
                container: {
                    paddingBottom: "6px"
                },
                skeleton: {
                    borderRadius: a.shape.borderRadius,
                    margin: "6px 12px"
                }
            })),
            eI = () => {
                let {
                    classes: a
                } = eH();
                return e.default.createElement(D.f, {
                    container: !0,
                    direction: "column",
                    className: a.container
                }, Array.from({
                    length: 7
                }, (b, c) => e.default.createElement(D.f, {
                    item: !0,
                    key: c
                }, e.default.createElement(E.f, {
                    variant: "rectangular",
                    height: 48,
                    className: a.skeleton
                }))))
            },
            eJ = (0, h.f)()(a => ({
                section: {
                    display: "flex",
                    flexDirection: "column"
                },
                sectionTitle: {
                    padding: "8px 16px"
                },
                tileGrid: {
                    display: "flex",
                    flexWrap: "wrap",
                    gap: 16,
                    padding: "8px 16px"
                },
                tile: {
                    display: "flex",
                    flexDirection: "column",
                    alignItems: "center",
                    gap: "8px",
                    flex: 1,
                    color: a.palette.content.standard,
                    textDecoration: "none",
                    textAlign: "center",
                    borderRadius: 6,
                    "&:hover": {
                        textDecoration: "none"
                    },
                    "&:hover .storeTileIconBox, &:focus-visible .storeTileIconBox": {
                        backgroundColor: a.palette.states.hover
                    }
                },
                tileIconBox: {
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                    width: "100%",
                    height: "64px",
                    borderRadius: "8px",
                    backgroundColor: a.palette.surface[400],
                    color: a.palette.content.muted,
                    transition: "background-color 120ms ease-in-out"
                },
                tileLabel: {
                    lineHeight: "1.2",
                    color: a.palette.content.standard
                }
            })),
            eK = a => {
                let {
                    id: b,
                    href: c,
                    label: d,
                    ariaLabel: f,
                    index: g,
                    Icon: h,
                    classes: i,
                    onClickItem: k
                } = a, l = (0, e.useRef)(null), {
                    onKeyDownSearch: m
                } = dv(l), n = (0, e.useMemo)(() => dF(a => k({
                    id: b,
                    label: d,
                    href: c,
                    index: g
                }, a)), [b, d, c, g, k]);
                return e.default.createElement("a", {
                    ref: l,
                    href: c,
                    tabIndex: 0,
                    "data-search-navigation-element": dr.ListItem,
                    onClick: a => {
                        k({
                            id: b,
                            label: d,
                            href: c,
                            index: g
                        }, dC(a) ? dE(a, !1) : bR.KeyboardEnter)
                    },
                    onAuxClick: n,
                    onKeyDown: m,
                    "aria-label": f,
                    className: i.tile
                }, e.default.createElement("span", {
                    className: "".concat(i.tileIconBox, " storeTileIconBox"),
                    "aria-hidden": "true"
                }, e.default.createElement(h, null)), e.default.createElement(j.f, {
                    variant: "caption",
                    component: "span",
                    className: i.tileLabel
                }, d))
            },
            eL = a => {
                let {
                    query: b,
                    onClickItem: c
                } = a, {
                    robloxSiteDomain: f
                } = co(), {
                    translate: g
                } = (0, d.A)(), {
                    classes: h
                } = eJ(), i = cl(f);
                return e.default.createElement("div", {
                    className: h.section
                }, e.default.createElement(j.f, {
                    variant: "tableHead",
                    component: "h2",
                    color: "secondary",
                    className: h.sectionTitle
                }, g("Label.FilterByCategory") || "Filter by category"), e.default.createElement("div", {
                    className: h.tileGrid
                }, ez.map((a, d) => {
                    let f = g(a.translationKey) || a.fallbackLabel,
                        j = eA(i, a.storePath, b),
                        k = g("Label.StoreCategoryTileAriaLabel", {
                            category: f
                        }) || "".concat(f, " in the Creator Store");
                    return e.default.createElement(eK, {
                        key: a.id,
                        id: a.id,
                        href: j,
                        label: f,
                        ariaLabel: k,
                        index: d,
                        Icon: a.Icon,
                        classes: h,
                        onClickItem: c
                    })
                })))
            };
        var eM = ((bo = {}).Hidden = "Hidden", bo.NotReplicated = "NotReplicated", bo.ReadOnly = "ReadOnly", bo.NotScriptable = "NotScriptable", bo.NotBrowsable = "NotBrowsable", bo.NotCreatable = "NotCreatable", bo.CanYield = "CanYield", bo.Yields = "Yields", bo.NoYield = "NoYield", bo.Service = "Service", bo.PlayerReplicated = "PlayerReplicated", bo.OpenCloudSecurity = "OpenCloudSecurity", bo.PluginSecurity = "PluginSecurity", bo.CustomLuaState = "CustomLuaState", bo.Deprecated = "Deprecated", bo.Settings = "Settings", bo.UserSettings = "UserSettings", bo),
            eN = ((bp = {}).OutputOnly = "OutputOnly", bp.InputOnly = "InputOnly", bp.Required = "Required", bp.Immutable = "Immutable", bp.Deprecated = "Deprecated", bp.Beta = "Beta", bp.Experimental = "Experimental", bp.Stable = "Stable", bp.RecommendedAlternatives = "RecommendedAlternatives", bp);
        let eO = a => {
                let b = String(a).toLowerCase();
                return b === eM.Deprecated.toLowerCase() || b === eN.Deprecated.toLowerCase()
            },
            eP = a => a.map(a => {
                var b;
                let c, d, e, f, h = a.documentationContentType;
                h === bC.LuaAPI ? c = dJ.EngineAPI : h === bC.CloudAPI ? c = dJ.CloudAPI : h === bC.DevForum ? c = dJ.Forum : h === bC.Video ? c = dJ.Videos : (bC.Article, c = dJ.Markdown);
                let i = h === bC.CreatorHub,
                    {
                        displayTitle: j,
                        hubBreadcrumb: k
                    } = i ? (e = (d = (b = a.title).split(g.$).map(a => a.trim()))[d.length - 1] || b.trim(), (f = d.length > 1 ? d.slice(0, -1) : []).length > 0 && f[f.length - 1] === e && (f = f.slice(0, -1)), {
                        displayTitle: e,
                        hubBreadcrumb: f.length > 0 ? f.join(g.$) : void 0
                    }) : {
                        displayTitle: a.title,
                        hubBreadcrumb: void 0
                    },
                    l = i ? a.experienceName : void 0,
                    m = i ? null != k ? k : a.breadcrumb || void 0 : void 0,
                    n = i ? a.creatorName : void 0;
                return {
                    ...a,
                    title: j,
                    translatedCategoryDisplayText: a.category,
                    id: a.url,
                    path: a.url,
                    resultRef: a,
                    type: c,
                    createdAtUtc: a.createdAtUtc,
                    updatedAtUtc: a.updatedAtUtc,
                    entityName: l,
                    hubBreadcrumb: m,
                    authorName: n
                }
            }),
            eQ = (a, b) => {
                var c, d;
                let e = {},
                    f = [];
                for (let b of a) {
                    let a = null != (c = b.documentationContentType) ? c : bC.Article,
                        d = e[a];
                    d ? d.push(b) : (e[a] = [b], f.push(a))
                }
                let g = f.length,
                    h = null != b && g > 1 ? b : void 0,
                    i = {},
                    j = {},
                    k = 0;
                for (let a of f) {
                    let b = (null != (d = e[a]) ? d : []).slice(0, h);
                    i[a] = b, j[a] = eP(b), k += b.length
                }
                return {
                    resultsByContentType: i,
                    searchListItems: j,
                    numberOfCategories: g,
                    numberOfItems: k
                }
            },
            eR = e.useLayoutEffect,
            eS = {},
            eT = {},
            eU = (a, b) => "".concat(a, "-").concat(b),
            eV = e.default.memo(a => {
                let {
                    recommendation: b,
                    onClickRecommendation: c,
                    listItemClasses: d,
                    translate: f
                } = a, g = (0, e.useRef)(null), {
                    onKeyDownSearch: h
                } = dv(g), [i, k] = (0, e.useState)(dN);
                return e.default.createElement(s.f, {
                    key: b,
                    ref: g,
                    className: d.listItem,
                    tabIndex: 0,
                    "data-search-navigation-element": dr.ListItem,
                    onKeyDown: a => {
                        dp(a) ? c(b) : h(a)
                    },
                    onFocus: () => {
                        k({
                            Icon: d4
                        })
                    },
                    onBlur: () => {
                        k(dN)
                    },
                    onClick: () => {
                        c(b)
                    }
                }, e.default.createElement(t.f, {
                    className: d.listItemIcon,
                    "aria-hidden": "true"
                }, e.default.createElement(d8, null)), e.default.createElement(u.f, {
                    className: d.listItemText,
                    primaryTypographyProps: {
                        color: "inherit"
                    },
                    primary: e.default.createElement(j.f, {
                        variant: "body2",
                        component: "span",
                        color: "primary",
                        "aria-label": f("Label.Title")
                    }, b)
                }), e.default.createElement(w.f, {
                    className: d.listItemSecondaryAction
                }, e.default.createElement(i.Icon, {
                    fontSize: "small",
                    color: "inherit",
                    "aria-hidden": "true"
                })))
            });
        eV.displayName = "RecommendationListItem";
        let eW = a => {
                let {
                    open: b,
                    searchSessionId: c
                } = a, f, g, {
                    translate: h
                } = (0, d.A)(), {
                    locale: i
                } = (0, d.z)(), j = null != i ? i : d.v.English, {
                    classes: k
                } = eh({}), {
                    setSearchDialogOpenWithEvent: l
                } = cs(), {
                    currentProduct: m,
                    eventLogger: n,
                    searchQuality: o
                } = co(), p = function() {
                    let {
                        robloxSiteDomain: a
                    } = co();
                    return (0, e.useMemo)(() => {
                        var b;
                        let c;
                        return b = new aa(new Q.x({
                            robloxSiteDomain: a,
                            basePath: cm("creator-resources-search-api", a),
                            credentials: "include",
                            enableMrRouter: !0
                        })), c = async a => {
                            var c, d, e, f, g, h, i, j, k;
                            let l, m, n = null != (c = a.documentationContentType) ? c : "";
                            "CreatorHub" === n ? l = ["CreatorHub"] : "Learn" === n ? l = ["Article", "CloudApi", "DevForum", "LuaApi", "Video"] : n && (l = [n]), m = (null == l ? void 0 : l.length) === 1 && "CreatorHub" === l[0] ? 200 : "Learn" === n ? 100 : null != (d = a.pageSize) ? d : 100;
                            let o = {
                                    query: null != (e = a.keyword) ? e : "",
                                    locale: null != (f = a.locale) ? f : "",
                                    searchSessionId: null != (g = a.searchSessionId) ? g : "",
                                    limit: m,
                                    isFuzzyMatch: null != (h = a.isFuzzyMatch) && h,
                                    contentType: l,
                                    subType: a.documentationSubType ? [a.documentationSubType] : void 0,
                                    thirdType: a.documentationThirdType ? [a.documentationThirdType] : void 0,
                                    entityId: null != (i = a.tag) ? i : ""
                                },
                                p = (k = await b.searchSearchCreatorHub({
                                    searchSearchCreatorHubRequest: o
                                })).results ? {
                                    searchSessionId: k.searchSessionId,
                                    totalResults: k.totalResults,
                                    isSemantic: !0,
                                    isQueryUnderstandApplied: k.isQueryUnderstandApplied,
                                    isError: !1,
                                    results: k.results.map(a => {
                                        var b, c, d, e, f, g, h, i, j;
                                        return {
                                            elasticsearchDocumentId: a.elasticsearchDocumentId,
                                            identifier: a.identifier,
                                            title: a.title,
                                            displayedSummary: a.displayedSummary,
                                            documentationContentType: bM(null != (b = a.contentType) ? b : ""),
                                            documentationSubType: bN(null != (c = a.subType) ? c : ""),
                                            documentationThirdType: bO(null != (d = a.thirdType) ? d : ""),
                                            resultTargetReference: a.resultTargetReference,
                                            url: null != (e = a.resultTargetReference) ? e : null,
                                            tags: a.tags,
                                            labels: a.labels,
                                            highlightedTitle: a.highlightedTitle,
                                            highlightedDisplayedSummary: a.highlightedDisplayedSummary,
                                            createdAtUtc: a.createdAtUtc,
                                            updatedAtUtc: a.updatedAtUtc,
                                            views: a.views,
                                            clicks: a.clicks,
                                            author: a.author ? {
                                                name: null != (f = a.author.name) ? f : ""
                                            } : void 0,
                                            entityId: null != (g = a.entityId) ? g : void 0,
                                            breadcrumb: null != (h = a.breadcrumb) ? h : void 0,
                                            experienceName: null != (i = a.entityName) ? i : void 0,
                                            creatorName: null != (j = a.creatorName) ? j : void 0
                                        }
                                    })
                                } : {
                                    isError: !1,
                                    results: []
                                },
                                q = (null != (j = a.locale) ? j : "").toLowerCase();
                            return q && (p.results = p.results.map(a => {
                                let b = a.documentationContentType;
                                if (b === O.DocumentationContentType.CreatorHub || b === O.DocumentationContentType.Video || b === O.DocumentationContentType.DevForum) return a;
                                let c = a.url;
                                return !c || /^\/[a-z]{2}-[a-z0-9]{2}\//.test(c) ? a : {
                                    ...a,
                                    url: "/".concat(q).concat(c)
                                }
                            })), p
                        }, {
                            async search(a) {
                                let {
                                    keyword: b,
                                    documentationContentType: d = "",
                                    documentationSubType: e = "",
                                    documentationThirdType: f = "",
                                    tag: g = "",
                                    isFuzzyMatch: h = !1,
                                    pageSize: i = 10,
                                    pageIndex: j,
                                    locale: k = "",
                                    searchSessionId: l
                                } = a, m = async (a, b, d) => {
                                    try {
                                        let e = await c(a);
                                        if ((!e.results || 0 === e.results.length) && k && !d) {
                                            let c = {
                                                    ...a,
                                                    locale: ""
                                                },
                                                d = await m(c, b, !0);
                                            if (!d || !d.results || 0 === d.results.length) return {
                                                isError: !1,
                                                results: []
                                            };
                                            let e = d.results.map(a => {
                                                let {
                                                    elasticsearchDocumentId: b,
                                                    url: c,
                                                    documentationContentType: d
                                                } = a;
                                                if (!b || !c) return a;
                                                let e = b.split(":"),
                                                    f = e[e.length - 1].toLowerCase();
                                                return ("en-us" === f || !/^[a-z]{2}-[a-z]{2}$/.test(f) || d && [O.DocumentationContentType.Video, O.DocumentationContentType.DevForum].concat([bC.CreatorHub]).includes(d) || /^\/[a-z]{2}-[a-z]{2}\/.*$/.test(c)) && (f = ""), {
                                                    ...a,
                                                    url: f ? "/".concat(f).concat(c) : c
                                                }
                                            });
                                            return {
                                                ...d,
                                                results: e
                                            }
                                        }
                                        return e
                                    } catch (c) {
                                        if (function(a) {
                                                if ("object" != typeof a || null === a || !("response" in a)) return !1;
                                                let b = a.response;
                                                if ("object" != typeof b || null === b || !("status" in b)) return !1;
                                                let c = b.status;
                                                return "number" == typeof c && c >= 500 && c < 600
                                            }(c) && b < 3) {
                                            let c;
                                            return await (c = 200 * (b + 1), new Promise(a => {
                                                setTimeout(a, c)
                                            })), m(a, b + 1, d)
                                        }
                                        return ct("searchClient: failed to fetch search results ".concat(c instanceof Error ? c.message : String(c))), {
                                            isError: !0,
                                            results: []
                                        }
                                    }
                                };
                                return m({
                                    keyword: b,
                                    isFuzzyMatch: h,
                                    documentationContentType: d,
                                    documentationSubType: e,
                                    documentationThirdType: f,
                                    tag: g,
                                    pageIndex: j,
                                    pageSize: i,
                                    locale: k,
                                    searchSessionId: l
                                }, 0, !1)
                            }
                        }
                    }, [a])
                }(), {
                    displayFilter: q,
                    setDisplayFilter: r,
                    clearFilters: s,
                    presetFilters: t,
                    shouldShowFilterChips: u,
                    shouldShowSubcategoryChips: w,
                    isFilterDefault: y,
                    maxResultsPerCategory: A
                } = (0, e.useContext)(dm), B = (0, e.useRef)(null), E = (0, e.useRef)(null), K = (0, e.useMemo)(() => ({
                    onEntered: () => {
                        var a;
                        return null == (a = B.current) ? void 0 : a.focus()
                    }
                }), []), [L, M] = (0, e.useState)(dx), N = L !== dx ? L : q, [R, S] = (0, e.useState)(""), T = (0, P.k)(R, 450), [U, V] = (0, e.useState)(null), [W, X] = (0, e.useState)(""), [Y, Z] = (0, e.useState)({
                    key: "",
                    isSemantic: !1
                }), [$, _] = (0, e.useState)(!1), [ac, ad] = (0, e.useState)(!1), [ae, af] = (0, e.useState)(!1), [ag, ai] = (0, e.useState)([]), {
                    storeResults: aj,
                    isStoreLoading: ak,
                    storeResultsQuery: al
                } = function(a) {
                    let {
                        query: b,
                        isContentTypeFilterDefault: c,
                        isDisplayFilterDefault: d,
                        displayFilter: f,
                        searchSessionId: g,
                        locale: h,
                        translate: i
                    } = a, j = function() {
                        let {
                            robloxSiteDomain: a
                        } = co();
                        return (0, e.useMemo)(() => (function(a, b) {
                            let {
                                robloxSiteDomain: c
                            } = b, d = cl(c);
                            return {
                                async search(b) {
                                    var c, e;
                                    let {
                                        query: f,
                                        limit: g = 10
                                    } = b, h, i = f.trim();
                                    if (0 === i.length) return {
                                        isError: !1,
                                        results: []
                                    };
                                    let j = Math.max(1, Math.ceil(g / dw.length)),
                                        k = await Promise.allSettled(dw.map((b, c) => {
                                            let {
                                                categoryType: e,
                                                categoryPath: f
                                            } = b;
                                            return (async (b, c, e, f, g) => {
                                                var h;
                                                let i = {
                                                        searchCategoryType: c,
                                                        query: b,
                                                        maxPageSize: g,
                                                        ...null != e && {
                                                            categoryPath: e
                                                        }
                                                    },
                                                    j = async b => {
                                                        try {
                                                            return await a.toolboxSearchCreatorStoreAssets({
                                                                searchCreatorStoreAssetsRequest: i
                                                            })
                                                        } catch (a) {
                                                            if (function(a) {
                                                                    if ("object" != typeof a || null === a || !("response" in a)) return !1;
                                                                    let b = a.response;
                                                                    if ("object" != typeof b || null === b || !("status" in b)) return !1;
                                                                    let c = b.status;
                                                                    return "number" == typeof c && c >= 500 && c < 600
                                                                }(a) && b < 3) {
                                                                let a;
                                                                return await (a = 200 * (b + 1), new Promise(b => {
                                                                    setTimeout(b, a)
                                                                })), j(b + 1)
                                                            }
                                                            throw a
                                                        }
                                                    };
                                                return (null != (h = (await j(0)).creatorStoreAssets) ? h : []).map(a => (function(a, b, c, d) {
                                                    var e, f, g, h, i, j, k, l;
                                                    let m, n, o = a.asset;
                                                    if (!o) return null;
                                                    let p = o.id;
                                                    if ("number" != typeof p) return null;
                                                    let q = null != (e = null == (k = o.previewAssets) || null == (j = k.imagePreviewAssets) ? void 0 : j[0]) ? e : null,
                                                        r = a.creatorStoreProduct,
                                                        s = function(a) {
                                                            var b, c, d, e;
                                                            if (!a) return null;
                                                            let f = null == (d = a.quantity) ? void 0 : d.significand,
                                                                g = null != (b = null == (e = a.quantity) ? void 0 : e.exponent) ? b : 0;
                                                            if ("number" != typeof f) return null;
                                                            let h = f * 10 ** g;
                                                            if (!Number.isFinite(h) || h < 0) return null;
                                                            let i = null != (c = a.currencyCode) ? c : "Robux",
                                                                j = "Robux" === i ? Math.round(h) : Number(h.toFixed(Math.max(0, -Math.min(g, 0))));
                                                            return {
                                                                currencyCode: i,
                                                                amount: j
                                                            }
                                                        }(null == r ? void 0 : r.purchasePrice);
                                                    return (null == r ? void 0 : r.purchasePrice) && s && 0 !== s.amount ? (m = !1, n = s) : (m = !0, n = null), {
                                                        id: p,
                                                        name: null != (f = o.name) ? f : "",
                                                        description: null != (g = o.description) ? g : "",
                                                        assetTypeId: null != (h = o.assetTypeId) ? h : null,
                                                        categoryType: b,
                                                        categoryPath: c,
                                                        creatorName: null != (i = null == (l = a.creator) ? void 0 : l.name) ? i : "",
                                                        thumbnailAssetId: q,
                                                        url: "".concat(d, "/store/asset/").concat(p),
                                                        isFree: m,
                                                        price: n
                                                    }
                                                })(a, c, e, d)).filter(a => null !== a).map(a => ({
                                                    ...a,
                                                    categoryIndex: f
                                                }))
                                            })(i, e, f, c, j)
                                        })),
                                        l = [],
                                        m = function(a, b) {
                                            let c = [],
                                                d = new Set,
                                                e = a.map(() => 0),
                                                f = !1;
                                            for (; !f && c.length < b;) {
                                                f = !0;
                                                for (let g = 0; g < a.length; g += 1) {
                                                    let h = a[g];
                                                    for (; e[g] < h.length && d.has(h[e[g]].id);) e[g] += 1;
                                                    let i = e[g];
                                                    if (i < h.length && (d.add(h[i].id), c.push(h[i]), e[g] = i + 1, f = !1, c.length >= b)) break
                                                }
                                            }
                                            return c
                                        }((c = k.map(a => "fulfilled" === a.status ? a.value : (l.push(a.reason instanceof Error ? a.reason.message : String(a.reason)), [])), e = dw.map(a => null != a.categoryPath), h = new Map, c.forEach((a, b) => {
                                            a.forEach(a => {
                                                let c = h.get(a.id);
                                                void 0 === c ? h.set(a.id, b) : e[b] && !e[c] && h.set(a.id, b)
                                            })
                                        }), c.map((a, b) => a.filter(a => h.get(a.id) === b))), g),
                                        n = l.length > 0 && 0 === m.length;
                                    return n && ct("toolboxSearchClient: failed to fetch creator store assets: ".concat(l.join("; "))), {
                                        isError: n,
                                        results: m
                                    }
                                }
                            }
                        })(new ab.e(new Q.x({
                            robloxSiteDomain: a,
                            basePath: cm("toolbox-service", a),
                            credentials: "include",
                            enableMrRouter: !0
                        })), {
                            robloxSiteDomain: a
                        }), [a])
                    }(), {
                        eventLogger: k,
                        currentProduct: l
                    } = co(), [m, n] = (0, e.useState)([]), [o, p] = (0, e.useState)(!1), [q, r] = (0, e.useState)(""), s = (0, e.useRef)(new Map);
                    return (0, e.useEffect)(() => {
                        if (0 === b.length) {
                            n([]), r(""), p(!1);
                            return
                        }
                        if (!(c && (d || f === bE))) {
                            n([]), r(b), p(!1);
                            return
                        }
                        if (s.current.has(b)) {
                            var a;
                            n(null != (a = s.current.get(b)) ? a : []), r(b), p(!1);
                            return
                        }
                        let e = !1;
                        return p(!0), (async () => {
                            try {
                                let a = await j.search({
                                    query: b,
                                    limit: 14
                                });
                                if (e) return;
                                let c = a.results.map(a => {
                                    var b;
                                    let c = i("Label.".concat(a.categoryType)) || a.categoryType,
                                        d = a.categoryPath ? dR[a.categoryPath] : null,
                                        e = d ? i("Label.StoreCategoryPath.".concat(d.key)) || d.fallback : null,
                                        f = [function(a, b, c) {
                                            if (a.isFree) return c("Label.Free") || "FREE";
                                            if (!a.price) return null;
                                            let {
                                                currencyCode: d,
                                                amount: e
                                            } = a.price;
                                            if ("Robux" === d) return c("Label.PriceInRobux", {
                                                price: String(e)
                                            }) || "".concat(e, " Robux");
                                            try {
                                                return new Intl.NumberFormat(b, {
                                                    style: "currency",
                                                    currency: d
                                                }).format(e)
                                            } catch (a) {
                                                return "".concat(e, " ").concat(d)
                                            }
                                        }(a, h, i), c, e, a.creatorName].filter(a => !!a).join(dM),
                                        j = {
                                            title: a.name,
                                            description: a.description,
                                            url: a.url,
                                            documentationContentType: "Store",
                                            documentationSubType: null,
                                            documentationThirdType: null,
                                            category: c,
                                            categoryTranslationLabels: [],
                                            deprecated: !1,
                                            searchSessionId: g,
                                            creatorName: a.creatorName,
                                            storeSearchCategory: a.categoryType
                                        };
                                    return {
                                        ...j,
                                        id: a.url,
                                        path: a.url,
                                        type: dJ.Markdown,
                                        documentationContentType: "Store",
                                        translatedCategoryDisplayText: f,
                                        resultRef: j,
                                        storeThumbnailAssetId: null != (b = a.thumbnailAssetId) ? b : a.id,
                                        storeCategoryIndex: a.categoryIndex
                                    }
                                });
                                n(c), r(b), p(!1), !a.isError && (s.current.set(b, c), c.length > 0 && dD({
                                    eventLogger: k,
                                    category: "Store",
                                    interaction: bR.Input,
                                    isRecommended: !1,
                                    isSemantic: !1,
                                    locale: h,
                                    query: b,
                                    currentProduct: l,
                                    searchResults: c.flatMap(a => a.resultRef ? [a.resultRef] : []),
                                    searchSessionId: g
                                }))
                            } catch (a) {
                                if (e) return;
                                ct("useStoreSearch: failed to fetch Store search results ".concat(a instanceof Error ? a.message : String(a))), n([]), r(b), p(!1)
                            }
                        })(), () => {
                            e = !0
                        }
                    }, [b, c, d, f]), {
                        storeResults: m,
                        isStoreLoading: o,
                        storeResultsQuery: q
                    }
                }({
                    query: (null != U ? U : T).trim(),
                    isContentTypeFilterDefault: L === dx,
                    isDisplayFilterDefault: y,
                    displayFilter: q,
                    searchSessionId: c,
                    locale: j,
                    translate: h
                }), am = (0, e.useRef)(null), an = (0, e.useRef)(null), ao = (null != U ? U : T).trim(), ap = L === dx, aq = ap && y, ar = (0, e.useMemo)(() => L !== dx ? L : y ? dx : "Hub" === q ? bC.CreatorHub : q === bD ? bD : dx, [L, q, y]), as = ap ? A : void 0, {
                    searchListItems: at,
                    resultsByContentType: au,
                    numberOfItems: av
                } = (0, e.useMemo)(() => eQ(ag, as), [ag, as]), aw = 0 === R.length, ax = av + aj.length;
                f = aw || 0 === ao.length ? ap ? "null" : "nothing" : ax > 0 ? "items" : $ || ak || "" === W ? "loading" : "empty";
                let ay = aq && "loading" !== f && db(),
                    az = u && ap && ["null", "items"].includes(f),
                    {
                        classes: aA
                    } = et({
                        isSearchContentNothing: "nothing" === f
                    }),
                    aB = (0, e.useMemo)(() => {
                        let a = Object.values(au).flat(),
                            b = aj.map(a => a.resultRef).filter(a => !!a);
                        return q === bE ? b : [...a, ...b]
                    }, [au, aj, q]),
                    aC = (q === bE ? al === ao : Y.key === eU(ao, ar)) && ("items" === f || "empty" === f),
                    aD = aq ? "" : N;
                (0, e.useEffect)(() => {
                    if (b) {
                        if (0 === R.length || 0 === ao.length) null == o || o.clearQuery();
                        else if (aC) {
                            var a, c;
                            let b = new Map(aB.map(a => [a.url, a])),
                                d = Array.from(null != (a = null == (c = E.current) ? void 0 : c.querySelectorAll("[data-search-result-url]")) ? a : []).flatMap(a => {
                                    var c;
                                    let d = b.get(null != (c = a.getAttribute("data-search-result-url")) ? c : "");
                                    return d ? [d] : []
                                });
                            null == o || o.showResults({
                                query: ao,
                                typeFilter: aD,
                                isRecommended: ac,
                                results: d,
                                isSemantic: q !== bE && Y.isSemantic,
                                isError: ae
                            })
                        }
                    }
                }, [o, b, R, ao, aC, aD, ac, ae, q, Y.isSemantic, aB]), (0, e.useEffect)(() => {
                    b && t()
                }, [b, t]), eR(() => {
                    E.current && (E.current.scrollTop = 0)
                }, [q]), (0, e.useEffect)(() => {
                    0 === R.length && e.default.startTransition(() => {
                        ai([]), X(""), _(!1)
                    })
                }, [R]), (0, e.useEffect)(() => {
                    let a;
                    af(!1);
                    let b = !1;
                    return (async () => {
                        var d, f;
                        let g, i;
                        if (0 === ao.length) return e.default.startTransition(() => {
                            ai([]), X(""), _(!1)
                        });
                        let k = eU(ao, ar);
                        if (k in eS) {
                            let a = null != (d = eS[k]) ? d : [];
                            e.default.startTransition(() => {
                                var b;
                                ai(a), X(ao), Z({
                                    key: k,
                                    isSemantic: null != (b = eT[k]) && b
                                }), _(!1)
                            });
                            return
                        }
                        a = setTimeout(() => {
                            _(!0)
                        }, 300);
                        try {
                            if (g = await p.search({
                                    locale: j,
                                    keyword: ao,
                                    pageSize: 20,
                                    documentationContentType: ar,
                                    searchSessionId: c
                                }), b) return;
                            i = (f = g).results ? f.results.map(a => {
                                var b, c, d, e, g, i, j, k, l;
                                return {
                                    searchSessionId: null != (b = f.searchSessionId) ? b : "",
                                    title: a.highlightedTitle || a.title || "",
                                    description: a.highlightedDisplayedSummary || a.displayedSummary || "",
                                    url: null != (c = a.url) ? c : "",
                                    category: null != (d = ((a, b) => {
                                        let {
                                            documentationContentType: c,
                                            documentationSubType: d,
                                            documentationThirdType: e
                                        } = a;
                                        if (null === c) return null;
                                        if (c === bC.LuaAPI) return null === d ? b("Label.Engine") : null === e ? b("Label.".concat(d)) : "".concat(b("Label.".concat(d)), " ").concat(b("Label.".concat(e)));
                                        if (c === bC.Article) return b("Label.".concat(d));
                                        if (c === bC.CloudAPI) return cu(a).map(a => b(a)).join(" ");
                                        if (c === bC.Video) return b("Label.Video");
                                        if (c === bC.DevForum) {
                                            let a = b("Label.DevForum");
                                            return null === d ? a : null === e ? "".concat(a, " ").concat(b("Label.".concat(d))) : "".concat(a, " ").concat(b("Label.".concat(d)), " ").concat(b("Label.".concat(e)))
                                        }
                                        return "".concat(c, " ").concat(null != d ? d : "", " ").concat(null != e ? e : "")
                                    })(a, h)) ? d : "",
                                    documentationContentType: a.documentationContentType,
                                    documentationSubType: a.documentationSubType,
                                    documentationThirdType: a.documentationThirdType,
                                    categoryTranslationLabels: cu(a),
                                    deprecated: null != (e = (a.documentationContentType === bC.LuaAPI || a.documentationContentType === bC.CloudAPI) && (null == (l = a.tags) ? void 0 : l.some(eO))) && e,
                                    isSemantic: null != (g = f.isSemantic) && g,
                                    isQueryUnderstandApplied: f.isQueryUnderstandApplied,
                                    createdAtUtc: null != (i = a.createdAtUtc) ? i : "",
                                    updatedAtUtc: null != (j = a.updatedAtUtc) ? j : "",
                                    views: a.views,
                                    clicks: a.clicks,
                                    author: a.author,
                                    entityId: a.entityId,
                                    breadcrumb: null != (k = a.breadcrumb) ? k : "",
                                    experienceName: a.experienceName,
                                    creatorName: a.creatorName
                                }
                            }) : [];
                            let a = eQ(i, as);
                            dD({
                                eventLogger: n,
                                category: N,
                                interaction: bR.Input,
                                isRecommended: ac,
                                isSemantic: !!g.isSemantic,
                                isQueryUnderstandApplied: g.isQueryUnderstandApplied,
                                locale: j,
                                query: ao,
                                currentProduct: m,
                                searchResults: Object.values(a.resultsByContentType).flat(),
                                searchSessionId: c
                            })
                        } catch (b) {
                            ct("SearchDialogV2: failed to fetch search results ".concat(b instanceof Error ? b.message : String(b))), af(!0), clearTimeout(a), e.default.startTransition(() => {
                                ai([]), X(ao), Z({
                                    key: k,
                                    isSemantic: !1
                                }), _(!1)
                            });
                            return
                        }
                        clearTimeout(a), e.default.startTransition(() => {
                            af(g.isError), ai(i), X(ao), Z({
                                key: k,
                                isSemantic: !!g.isSemantic
                            }), _(!1)
                        }), g.isError || (eS[k] = i, eT[k] = !!g.isSemantic)
                    })(), () => {
                        b = !0, a && clearTimeout(a)
                    }
                }, [ao, ar]), (0, e.useEffect)(() => {
                    U && V(null)
                }, [U]);
                let aE = dA.find(a => a.value === L),
                    aF = dy.find(a => a.value === q),
                    aG = (0, e.useCallback)((a, b) => {
                        var d;
                        null == (d = B.current) || d.focus(), (a.value !== q || y) && (r(a.value), M(dx), dH({
                            eventLogger: n,
                            category: a.value,
                            interaction: b,
                            isRecommended: ac,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchResults: aB,
                            searchSessionId: c
                        }))
                    }, [n, q, y, r, ac, j, R, m, aB, c]),
                    aH = (0, e.useCallback)((a, b) => {
                        var d;
                        null == (d = B.current) || d.focus(), "" !== a.value && (s(), M(dx), dI({
                            eventLogger: n,
                            category: a.value,
                            interaction: b,
                            isRecommended: ac,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchResults: aB,
                            searchSessionId: c
                        }))
                    }, [n, s, ac, j, R, m, aB, c]),
                    aI = (0, e.useCallback)(() => {
                        var a;
                        S(""), M(dx), s(), null == (a = B.current) || a.focus()
                    }, [S, s]),
                    aJ = (0, e.useCallback)(a => {
                        aI(), ad(!1), l({
                            searchDialogOpen: !1,
                            interaction: a
                        })
                    }, [aI, l]),
                    aK = (0, e.useCallback)(a => {
                        if (aw && "Backspace" === a.key) aI(), dI({
                            eventLogger: n,
                            category: N,
                            interaction: bR.KeyboardBackspace,
                            isRecommended: ac,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchResults: ag,
                            searchSessionId: c
                        });
                        else if ("ArrowDown" === a.key) {
                            a.preventDefault();
                            let b = du()[0];
                            b && b.focus()
                        }
                    }, [n, N, R, aw, ac, j, aI, m, ag, c]),
                    aL = (0, e.useCallback)((a, b) => {
                        var d;
                        null == (d = B.current) || d.focus(), a.value !== L && (M(a.value), dH({
                            eventLogger: n,
                            category: a.value,
                            interaction: b,
                            isRecommended: ac,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchResults: ag,
                            searchSessionId: c
                        }))
                    }, [n, L, ac, j, R, m, ag, c]),
                    aM = (0, e.useCallback)((a, b) => {
                        var d;
                        null == (d = B.current) || d.focus(), a.value !== dx && (M(dx), dI({
                            eventLogger: n,
                            category: a.value,
                            interaction: b,
                            isRecommended: ac,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchResults: ag,
                            searchSessionId: c
                        }))
                    }, [n, ac, j, R, m, ag, c]),
                    aN = (0, e.useCallback)(a => {
                        S(a.target.value), ad(!1)
                    }, []),
                    aO = (0, e.useCallback)((a, b) => {
                        dG(b) || aJ(bR.SearchCompleted)
                    }, [aJ]),
                    aP = a => {
                        ad(!0), V(a), S(a), (a => {
                            let {
                                eventLogger: b,
                                interaction: c,
                                locale: d,
                                query: e,
                                recommendation: f,
                                currentProduct: g,
                                searchSessionId: h
                            } = a;
                            b.logClickEvent({
                                eventName: bP.RecommendationClicked,
                                parameters: {
                                    interaction: c,
                                    locale: d,
                                    query: e,
                                    recommendation: f,
                                    refPageUrl: window.location.pathname,
                                    currentProduct: g,
                                    searchSessionId: h
                                }
                            })
                        })({
                            eventLogger: n,
                            interaction: bR.Click,
                            locale: j,
                            query: R,
                            recommendation: a,
                            currentProduct: m,
                            searchSessionId: c
                        })
                    },
                    aQ = a => {
                        dC(a) && aE && aM(aE, bR.ClickCategoryPill)
                    },
                    aR = a => {
                        dC(a) && aF && aH(aF, bR.ClickCategoryPill)
                    },
                    aS = e.default.createElement(v.f, {
                        label: h("".concat(null == aE ? void 0 : aE.translationKey)) || (null == aE ? void 0 : aE.fallbackLabel),
                        className: aA.searchFilterChip,
                        size: "small",
                        color: "secondary",
                        tabIndex: 0,
                        onClick: aQ,
                        onKeyDown: a => {
                            dp(a) && aE && aM(aE, bR.KeyboardEnterCategoryPill)
                        },
                        deleteIcon: e.default.createElement(z.f, {
                            color: "secondary",
                            fontSize: "small"
                        }),
                        onDelete: aQ
                    }),
                    aT = e.default.createElement(v.f, {
                        label: h("".concat(null == aF ? void 0 : aF.translationKey)) || (null == aF ? void 0 : aF.fallbackLabel),
                        className: aA.searchFilterChip,
                        size: "small",
                        color: "secondary",
                        tabIndex: 0,
                        onClick: aR,
                        onKeyDown: a => {
                            dp(a) && aF && aH(aF, bR.KeyboardEnterCategoryPill)
                        },
                        deleteIcon: e.default.createElement(z.f, {
                            color: "secondary",
                            fontSize: "small"
                        }),
                        onDelete: aR
                    }),
                    aU = !y,
                    aV = L !== dx;
                return e.default.createElement(F.f, {
                    "aria-label": h("Label.Search"),
                    open: b,
                    TransitionProps: K,
                    onClose: (a, b) => {
                        "escapeKeyDown" === b ? aJ(bR.KeyboardEscape) : aJ(bR.ModalClickOut)
                    },
                    maxWidth: "XXLarge",
                    classes: {
                        paper: aA.dialogPaper
                    }
                }, e.default.createElement(dX, null, e.default.createElement(G.f, {
                    className: aA.dialogContent
                }, e.default.createElement("div", {
                    className: aA.searchContainer
                }, e.default.createElement(H.f, {
                    label: null,
                    fullWidth: !0,
                    autoComplete: "off",
                    id: ds,
                    placeholder: h("Label.Search") || "Search",
                    value: R,
                    onChange: aN,
                    onKeyDown: aK,
                    inputRef: B,
                    InputProps: {
                        startAdornment: e.default.createElement(I.f, {
                            position: "start",
                            className: aA.searchStartAdornment
                        }, e.default.createElement(d8, null), aU && aT, aV && aS),
                        endAdornment: aU || aV || !aw ? e.default.createElement(I.f, {
                            position: "end"
                        }, e.default.createElement(x.f, {
                            "aria-label": h("Label.ClearSearch") || "Clear Search",
                            size: "small",
                            onClick: () => {
                                (a => {
                                    let {
                                        eventLogger: b,
                                        category: c,
                                        interaction: d,
                                        isRecommended: e,
                                        locale: f,
                                        query: g,
                                        currentProduct: h,
                                        searchResults: i,
                                        searchSessionId: j
                                    } = a;
                                    b.logClickEvent({
                                        eventName: bP.QueryCleared,
                                        parameters: {
                                            interaction: d,
                                            isRecommended: e.toString(),
                                            locale: f,
                                            numResults: i.length.toString(),
                                            query: g,
                                            refPageUrl: window.location.pathname,
                                            currentProduct: h,
                                            searchSessionId: j,
                                            typeFilter: c
                                        }
                                    })
                                })({
                                    eventLogger: n,
                                    category: N,
                                    interaction: bR.Click,
                                    isRecommended: ac,
                                    locale: j,
                                    query: R,
                                    currentProduct: m,
                                    searchResults: ag,
                                    searchSessionId: c
                                }), aI()
                            }
                        }, e.default.createElement(z.f, {
                            color: "secondary",
                            fontSize: "small"
                        }))) : e.default.createElement(I.f, {
                            position: "end"
                        }, e.default.createElement(dT, {
                            keys: (g = (0, ah.W)()) === ah.o.Windows || g === ah.o.Linux || g === ah.o.Unix ? ["Ctrl", "K"] : g === ah.o.macOS ? ["⌘", "K"] : []
                        })),
                        inputProps: {
                            className: aA.searchInput,
                            "aria-label": "".concat(h("Label.Search"), ". ").concat(h("Description.SearchScreenReaderHelpText"))
                        },
                        classes: {
                            root: aA.searchInputOutlineRoot,
                            notchedOutline: aA.searchInputOutline
                        }
                    }
                }), "nothing" !== f && e.default.createElement(J.f, {
                    className: aA.searchDivider
                })), "null" === f && e.default.createElement(eG, {
                    impressionRef: am,
                    onClickItem: aO,
                    locale: j,
                    searchSessionId: c
                }), "loading" === f && e.default.createElement(eI, null), "empty" === f && e.default.createElement(D.f, {
                    item: !0
                }, e.default.createElement("div", {
                    className: aA.emptyResults
                }, ae ? h("Label.ResultsErrorTryAgain") : h("Label.NoResultsFoundTryAgain"))), e.default.createElement(D.f, {
                    ref: E,
                    item: !0,
                    container: !0,
                    direction: "column",
                    wrap: "nowrap",
                    "data-list-container": dq.List,
                    className: aA.resultsContainer
                }, "items" === f && e.default.createElement(es, {
                    searchListItems: at,
                    storeItems: aj,
                    isContentTypeFilterDefault: ap,
                    onClickItem: (a, b) => {
                        (a => {
                            let {
                                eventLogger: b,
                                category: c,
                                interaction: d,
                                isRecommended: e,
                                locale: f,
                                query: g,
                                currentProduct: h,
                                searchResult: i,
                                searchResults: j,
                                searchSessionId: k
                            } = a;
                            b.logClickEvent({
                                eventName: bP.ResultClicked,
                                parameters: {
                                    interaction: d,
                                    isRecommended: e.toString(),
                                    isSemantic: (!!i.isSemantic).toString(),
                                    ...void 0 !== i.isQueryUnderstandApplied ? {
                                        isQueryUnderstandApplied: i.isQueryUnderstandApplied.toString()
                                    } : {},
                                    locale: f,
                                    query: g,
                                    rank: j.indexOf(i).toString(),
                                    refPageUrl: window.location.pathname,
                                    resultTitle: i.title,
                                    resultUrl: i.url,
                                    ...i.storeSearchCategory ? {
                                        storeSearchCategory: i.storeSearchCategory
                                    } : {},
                                    currentProduct: h,
                                    searchSessionId: k,
                                    source: bQ.SearchResults,
                                    topicFilters: "",
                                    typeFilter: c
                                }
                            })
                        })({
                            eventLogger: n,
                            category: N,
                            interaction: b,
                            isRecommended: ac,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchResult: a.resultRef,
                            searchResults: aB,
                            searchSessionId: c
                        }), dG(b) || aJ(bR.SearchCompleted)
                    },
                    onClickFilter: aL,
                    onClearFilter: aM,
                    onClickDisplayFilter: aG,
                    onClearDisplayFilter: aH,
                    searchSessionId: c,
                    query: R
                }), ay && e.default.createElement(e.default.Fragment, null, e.default.createElement(J.f, {
                    className: aA.searchDivider
                }), e.default.createElement(C.f, {
                    className: aA.bottomSearchList,
                    "data-list-container": dq.List,
                    tabIndex: -1
                }, e.default.createElement(dY, {
                    locale: j,
                    maxRecommendations: 1,
                    impressionRef: an,
                    searchQuery: R,
                    searchSessionId: c,
                    renderRecommendations: a => {
                        let {
                            recommendations: b
                        } = a;
                        return e.default.createElement(e.default.Fragment, null, b.map(a => e.default.createElement(eV, {
                            key: a,
                            recommendation: a,
                            onClickRecommendation: aP,
                            listItemClasses: k,
                            translate: h
                        })))
                    }
                }))), az && e.default.createElement(e.default.Fragment, null, !ay && e.default.createElement(J.f, {
                    className: aA.searchDivider
                }), y ? e.default.createElement(ey, {
                    onClickFilter: aG
                }) : w ? e.default.createElement(ex, {
                    onClickFilter: aL
                }) : null), q === bE && "items" === f && e.default.createElement(e.default.Fragment, null, R.trim().length > 0 && e.default.createElement(eC, {
                    query: R,
                    onClickItem: (a, b) => {
                        (a => {
                            let {
                                eventLogger: b,
                                interaction: c,
                                locale: d,
                                query: e,
                                currentProduct: f,
                                searchSessionId: g,
                                destinationUrl: h
                            } = a;
                            b.logClickEvent({
                                eventName: bP.SearchInStoreClicked,
                                parameters: {
                                    interaction: c,
                                    locale: d,
                                    query: e,
                                    refPageUrl: window.location.pathname,
                                    resultUrl: h,
                                    currentProduct: f,
                                    searchSessionId: g,
                                    source: bQ.SearchResults
                                }
                            })
                        })({
                            eventLogger: n,
                            interaction: b,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchSessionId: c,
                            destinationUrl: a
                        })
                    }
                }), !ay && e.default.createElement(J.f, {
                    className: aA.searchDivider
                }), e.default.createElement(eL, {
                    query: R,
                    onClickItem: (a, b) => {
                        (a => {
                            let {
                                eventLogger: b,
                                interaction: c,
                                locale: d,
                                query: e,
                                currentProduct: f,
                                searchSessionId: g,
                                categoryId: h,
                                categoryLabel: i,
                                positionIndex: j,
                                destinationUrl: k
                            } = a;
                            b.logClickEvent({
                                eventName: bP.StoreCategoryTileClicked,
                                parameters: {
                                    interaction: c,
                                    locale: d,
                                    query: e,
                                    positionIndex: j.toString(),
                                    refPageUrl: window.location.pathname,
                                    resultTitle: i,
                                    resultUrl: k,
                                    storeSearchCategory: h,
                                    currentProduct: f,
                                    searchSessionId: g,
                                    source: bQ.SearchResults
                                }
                            })
                        })({
                            eventLogger: n,
                            interaction: b,
                            locale: j,
                            query: R,
                            currentProduct: m,
                            searchSessionId: c,
                            categoryId: a.id,
                            categoryLabel: a.label,
                            positionIndex: a.index,
                            destinationUrl: a.href
                        })
                    }
                }))))))
            },
            eX = a => e.default.createElement(dn, null, e.default.createElement(eW, a)),
            eY = ["/talent", "/store", "/advertise"];

        function eZ() {
            let {
                pathname: a
            } = window.location;
            return eY.some(b => a === b || a.startsWith("".concat(b, "/")))
        }
        let e$ = () => {
            var a, b, c;
            let d = (0, K.f)(a => a.breakpoints.down("Medium")),
                {
                    searchSessionId: h,
                    searchDialogOpen: i,
                    toggleSearchDialogOpenWithEvent: j
                } = cs(),
                {
                    user: k
                } = (0, f.s)(),
                {
                    eventLogger: l
                } = co(),
                m = (0, e.useCallback)(() => j({
                    interaction: bR.Shortcut
                }), [j]);
            return ((0, e.useEffect)(() => {
                let a;
                if ("string" == typeof b && b in cq) {
                    let d;
                    if (!c) throw Error("shortcutCallback is required when shortcutName is provided");
                    d = c, a = a => {
                        let {
                            code: c,
                            modifier: e
                        } = cq[b];
                        c.some(b => a.code === b) && (null == e ? void 0 : e.some(b => a[b])) && (a.preventDefault(), d())
                    }
                } else a = b;
                return window.addEventListener("keydown", a), () => {
                    window.removeEventListener("keydown", a)
                }
            }, [b = cp.Search, c = m]), (0, e.useEffect)(() => {
                if (!d || "u" < typeof document) return;
                let {
                    body: a
                } = document, b = a.style.overflow;
                return i ? a.style.overflow = "hidden" : a.style.overflow = b || "", () => {
                    a.style.overflow = b || ""
                }
            }, [d, i]), eZ()) ? null : e.default.createElement(e.default.Fragment, null, e.default.createElement(g.w, {
                userId: null == k || null == (a = k.id) ? void 0 : a.toString(),
                eventLogger: l
            }), e.default.createElement(eX, {
                open: i,
                searchSessionId: h
            }))
        };
        var e_ = (0, d.K)(e$, ["CreatorDocumentation.Common", "CreatorDocumentation.APIReference", "CreatorDocumentation.Navigation", "CreatorDocumentation.Search"]);
        let e0 = "CreatorHubSearch.TooltipDismissed";

        function e1(a) {
            return null != a ? "".concat(e0, ".").concat(a) : e0
        }
        let e2 = "GENERIC_CREATOR_SETTING_TYPE_SEARCH_TOOLTIP_DISMISSED",
            e3 = new Date("2026-03-24");

        function e4(a) {
            let b, c, {
                    open: f,
                    onDismiss: g,
                    children: h
                } = a,
                {
                    translate: i
                } = (0, d.A)(),
                j = (0, e.useRef)(null),
                k = (b = "", (c = (0, ah.W)()) === ah.o.Windows || c === ah.o.Linux || c === ah.o.Unix ? b = "Ctrl + ".concat("K") : c === ah.o.macOS && (b = "⌘ + ".concat("K")), b),
                l = i("Description.SearchTooltip", {
                    shortcut: k
                }) || "Search documentation and Creator Hub pages instantly. Press ".concat(k, " to get started.");
            return (0, e.useEffect)(() => {
                if (!f) return;
                let a = requestAnimationFrame(() => {
                    var a;
                    let b = null == (a = j.current) ? void 0 : a.querySelector("[data-radix-popper-content-wrapper]");
                    if (b) {
                        b.style.zIndex = "1100";
                        let a = b.querySelector(".text-caption-medium");
                        a && (a.style.fontSize = "14px")
                    }
                });
                return () => cancelAnimationFrame(a)
            }, [f]), (0, e.useEffect)(() => {
                if (!f) return;
                let a = () => g(),
                    b = setTimeout(() => {
                        document.addEventListener("click", a, {
                            once: !0
                        })
                    }, 0);
                return () => {
                    clearTimeout(b), document.removeEventListener("click", a)
                }
            }, [f, g]), e.default.createElement("div", {
                ref: j
            }, e.default.createElement(ae.W, {
                hasBeak: !0,
                delayDurationMs: 0,
                open: f,
                onOpenChange: () => {},
                title: i("Label.SearchTooltipTitle") || "Global search is here!",
                description: l,
                position: "bottom-center"
            }, e.default.createElement(ae.y, {
                asChild: !0
            }, h)))
        }(0, h.f)()(a => ({
            searchButton: {
                marginRight: a.spacing(1),
                marginBottom: a.spacing(2),
                verticalAlign: "top"
            }
        })), a.s(["S", 0, function(a) {
            let {
                enableNotificationsM2: b = !1
            } = a, {
                translate: c
            } = (0, d.A)(), {
                searchDialogOpen: g,
                setSearchDialogOpenWithEvent: h
            } = cs(), {
                visible: i,
                dismiss: j
            } = function() {
                let [a, b] = (0, e.useState)(!1), [c, d] = (0, e.useState)(!1), g = (0, e.useRef)(!1), {
                    user: h,
                    isFetched: i
                } = (0, f.s)(), j = null == h ? void 0 : h.id, {
                    robloxSiteDomain: k
                } = co(), l = (0, e.useMemo)(() => {
                    let a;
                    return a = new br.P(new Q.x({
                        robloxSiteDomain: k,
                        basePath: cm("creator-settings", k),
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
                }, [k]);
                return (0, e.useEffect)(() => {
                    if (!i || g.current || Date.now() > e3.getTime() + 29376e5) return;
                    let a = !1,
                        c = e1(j);
                    return async function() {
                        try {
                            let e = localStorage.getItem(c);
                            if ("true" === e) {
                                g.current = !0, a || (b(!1), d(!0));
                                return
                            }
                            if (null != j) {
                                let {
                                    settingValue: d
                                } = await l.getGenericCreatorSetting(j, e2);
                                if (a) return;
                                "true" === d ? (g.current = !0, localStorage.setItem(c, "true"), b(!1)) : b(!0)
                            } else a || b(!0)
                        } catch (c) {
                            a || b(!0)
                        } finally {
                            a || d(!0)
                        }
                    }(), () => {
                        a = !0
                    }
                }, [i, j, l]), {
                    visible: a && c,
                    dismiss: (0, e.useCallback)(async () => {
                        if (!g.current && (g.current = !0, b(!1), localStorage.setItem(e1(j), "true"), null != j)) try {
                            await l.updateGenericCreatorSetting(j, e2, "true")
                        } catch (a) {}
                    }, [j, l])
                }
            }(), k = c("Label.Search");
            (0, e.useEffect)(() => {
                g && i && j()
            }, [g, i, j]), (0, e.useEffect)(() => {
                if (i) return bq.default.events.on("routeChangeStart", j), () => {
                    bq.default.events.off("routeChangeStart", j)
                }
            }, [i, j]);
            let l = (0, e.useCallback)(() => {
                j(), h({
                    searchDialogOpen: !0,
                    interaction: bR.NavSearchIcon
                })
            }, [h, j]);
            return eZ() ? null : e.default.createElement(e4, {
                open: i,
                onDismiss: j
            }, b ? e.default.createElement(af.f, {
                variant: "OverMedia",
                size: "Medium",
                icon: "icon-regular-magnifying-glass",
                ariaLabel: k,
                onClick: l
            }) : e.default.createElement(x.f, {
                color: "secondary",
                "aria-label": k,
                onClick: l
            }, e.default.createElement(L.f, null)))
        }, "c", 0, a => {
            let {
                children: b,
                locale: c = d.v.English
            } = a, {
                currentProduct: f,
                eventLogger: g
            } = co(), [h, i] = (0, e.useState)(!1), [j, k] = (0, e.useState)(() => bw()), l = (0, e.useCallback)(a => {
                let {
                    searchDialogOpen: b,
                    interaction: d
                } = a;
                if (b && !h) {
                    let a = bw();
                    k(a), (a => {
                        let {
                            eventLogger: b,
                            interaction: c,
                            locale: d,
                            currentProduct: e,
                            searchSessionId: f
                        } = a;
                        b.logClickEvent({
                            eventName: bP.DialogOpened,
                            parameters: {
                                locale: d,
                                refPageUrl: window.location.pathname,
                                currentProduct: e,
                                searchSessionId: f,
                                ...c ? {
                                    interaction: c
                                } : {}
                            }
                        })
                    })({
                        eventLogger: g,
                        interaction: d,
                        locale: c,
                        currentProduct: f,
                        searchSessionId: a
                    })
                } else !b && h && (a => {
                    let {
                        eventLogger: b,
                        interaction: c,
                        locale: d,
                        currentProduct: e,
                        searchSessionId: f
                    } = a;
                    b.logClickEvent({
                        eventName: bP.DialogClosed,
                        parameters: {
                            locale: d,
                            refPageUrl: window.location.pathname,
                            currentProduct: e,
                            searchSessionId: f,
                            ...c ? {
                                interaction: c
                            } : {}
                        }
                    })
                })({
                    eventLogger: g,
                    interaction: d,
                    locale: c,
                    currentProduct: f,
                    searchSessionId: j
                });
                i(b)
            }, [h, j, c, f, g]), m = (0, e.useCallback)(a => {
                h ? l({
                    searchDialogOpen: !1,
                    interaction: a.interaction
                }) : l({
                    searchDialogOpen: !0,
                    interaction: a.interaction
                })
            }, [h, l]), n = (0, e.useMemo)(() => ({
                searchSessionId: j,
                searchDialogOpen: h,
                setSearchDialogOpenWithEvent: l,
                toggleSearchDialogOpenWithEvent: m
            }), [j, h, l, m]);
            return e.default.createElement(cr.Provider, {
                value: n
            }, b)
        }, "d", 0, e_, "i", 0, 1, "j", 0, function(a) {
            let {
                robloxSiteDomain: b = "roblox.com",
                currentProduct: c = "CreatorDashboard",
                creatorHubSearchIxpParams: d = 1,
                children: f
            } = a, g = (0, e.useMemo)(() => bt(b), [b]), h = (0, e.useMemo)(() => new cj(g), [g]);
            (0, e.useEffect)(() => h.attach(), [h]), (0, e.useEffect)(() => {
                h.setSearchVersion(null != d ? d : 1)
            }, [h, d]);
            let i = (0, e.useMemo)(() => ({
                robloxSiteDomain: b,
                eventLogger: g,
                currentProduct: c,
                creatorHubSearchIxpParams: d,
                searchQuality: h
            }), [b, g, c, d, h]);
            return e.default.createElement(cn.Provider, {
                value: i
            }, f)
        }, "l", 0, e$], 798731)
    }]);
})()

//# debugId=8544e143-3730-2d81-24d0-bb5bc3e53517
//# sourceMappingURL=38zixgmw0gtlb.js.map