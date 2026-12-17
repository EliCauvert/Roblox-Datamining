;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "cee5bb78-929c-8ef0-5661-d82d8a4bdc98")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 602635, a => {
    "use strict";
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
        bd = a.i(532362),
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
                label: b,
                onClick: d,
                analyticsChat: e
            } = a, {
                translate: f
            } = (0, aR.A)(), g = e && f("Heading.AskAssistant") || b, h = c.default.createElement(k.f, {
                color: "secondary",
                size: "medium",
                "aria-label": g,
                onClick: d
            }, c.default.createElement(a6.f, {
                name: "icon-regular-nebula"
            }));
            return e ? c.default.createElement(a7.W, {
                title: g,
                position: "bottom-center"
            }, c.default.createElement(a7.y, {
                asChild: !0
            }, h)) : h
        },
        e5 = (0, aR.K)(e4, ["CreatorDashboard.AnalyticsAssistant"]),
        e6 = a => {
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
            if (!b || null == g && !bI.includes(f)) return null;
            let j = () => {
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
                },
                k = d("Heading.Assistant");
            return null != g ? c.default.createElement(e5, {
                analyticsChat: !0,
                label: k,
                onClick: j
            }) : c.default.createElement(e4, {
                label: k,
                onClick: j
            })
        },
        e7 = a => {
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
        e8 = (a, b) => {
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

    function e9(a, b) {
        var c;
        let d = d3;
        return a && (d = null != (c = er.get(a)) ? c : d3), e8(d, b).href
    }
    let fa = "creatorHubSwitchedAccounts",
        fb = "RBXASBlob",
        fc = "RBXASBlobSynced";
    var fd = ((cw = {}).CheckLoaded = "checkLoadedRequest", cw.ReadLocalStorage = "readLocalStorageRequest", cw.SetLocalStorage = "setLocalStorageRequest", cw),
        fe = ((cx = {}).Loaded = "loaded", cx.LocalStorageValue = "localStorageValue", cx.SetLocalStorageValueAck = "setLocalStorageValueAck", cx);
    class ff extends Error {
        constructor(a, c) {
            super("Operation: ".concat(a, " timed out after ").concat(c, " ms.")), (0, b._)(this, "operation", void 0), this.name = "TimeoutError", this.operation = a
        }
    }

    function fg(a, b) {
        let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 2e4;
        return new Promise((d, e) => {
            let f, g = setTimeout(() => {
                null == f || f(), e(new ff(a, c))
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
    let fh = (a, b) => "https://www.".concat(bK(a, b)),
        fi = (a, b) => {
            if (document) {
                let d = document.getElementById("account-switcher-frame");
                if (null === d) {
                    var c;
                    let d;
                    return {
                        accountSwitcherFrame: ((d = document.createElement("iframe")).id = "account-switcher-frame", d.style.cssText = "position: fixed; top: 0; left: 0; width: 0; height: 0; border: none;", d.src = "".concat(fh(a, b), "/account-switcher/iframe"), d.sandbox = "allow-scripts allow-same-origin allow-popups", (null == (c = document) ? void 0 : c.body) ? document.body.appendChild(d) : null),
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

    function fj(a, b, c, d) {
        var e;
        null == a || null == (e = a.contentWindow) || e.postMessage(d, fh(b, c))
    }

    function fk(a, b, c, d, e) {
        let f = fh(b, c),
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
    async function fl(a, b) {
        let {
            accountSwitcherFrame: c,
            wasCreated: d
        } = fi(a, b);
        return d ? fg("checkAccountSwitcherFrameReady", d => {
            let {
                onSuccess: e,
                onTimeout: f
            } = d, g = fk(c, a, b, fe.Loaded, (a, b) => {
                window.removeEventListener("message", b), e(c)
            });
            f(() => {
                window.removeEventListener("message", g)
            }), fj(c, a, b, {
                msg: fd.CheckLoaded
            })
        }) : c
    }
    async function fm(a, b) {
        let c = await fl(a, b);
        return fg("readRBXASBlob", d => {
            let {
                onSuccess: e,
                onTimeout: f
            } = d, g = fk(c, a, b, fe.LocalStorageValue, (a, b) => {
                if (a.key === fb) {
                    let c = null !== a.value ? a.value.replaceAll('"', "") : "";
                    window.removeEventListener("message", b), e(c)
                }
            });
            f(() => {
                window.removeEventListener("message", g)
            }), fj(c, a, b, {
                msg: fd.ReadLocalStorage,
                key: fb
            })
        })
    }
    async function fn(a, b, c) {
        let d = await fl(a, b);
        return fg("syncRBXASBlob", e => {
            let {
                onSuccess: f,
                onTimeout: g
            } = e, h = !1, i = !1, j = fk(d, a, b, fe.SetLocalStorageValueAck, (a, b) => {
                a.key === fb ? h = !0 : a.key === fc && (i = !0), h && i && (window.removeEventListener("message", b), f())
            });
            g(() => {
                window.removeEventListener("message", j)
            }), fj(d, a, b, {
                msg: fd.SetLocalStorage,
                key: fb,
                value: '"'.concat(c, '"')
            }), fj(d, a, b, {
                msg: fd.SetLocalStorage,
                key: fc,
                value: "true"
            })
        })
    }
    let fo = "accountSwitcher_";

    function fp() {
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

    function fq(a) {
        var b;
        let c = fp(),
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
                let a = await fm(f, g),
                    b = await c.accountSwitchGetLoggedInUsersMetadata({
                        post: {
                            encryptedUsersDataBlob: a,
                            removeInvalidActiveUser: !1
                        }
                    });
                return b.encryptedUsersDataBlob && a !== b.encryptedUsersDataBlob && await fn(f, g, b.encryptedUsersDataBlob), b
            },
            queryKey: ["".concat(fo, "getLoggedInUsersMetadata")],
            retry: null == a ? void 0 : a.retry,
            staleTime: null != (b = null == a ? void 0 : a.staleTime) ? b : 1e4
        })
    }
    let fr = a => {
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
                    d = fp(),
                    {
                        translate: e
                    } = (0, aR.A)(),
                    {
                        currentProduct: f,
                        target: g,
                        environment: h,
                        sendEvent: i
                    } = bv(),
                    [, j] = (0, aS._)(fa, null);
                return (0, aV.f)({
                    mutationFn: async a => {
                        let b = await fm(g, h),
                            c = await d.accountSwitch({
                                post: {
                                    ...a,
                                    encryptedUsersDataBlob: b
                                }
                            });
                        if (!c.encryptedUsersDataBlob) throw Error("Switch accounts failed: encryptedUsersDataBlob was null");
                        if (c.errors && c.errors.length > 0) throw Error("Switch accounts failed: ".concat(c.errors.map(a => "Error code ".concat(a.code, ": ").concat(a.message)).join(", ")));
                        return await fn(g, h, c.encryptedUsersDataBlob), {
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
                            queryKey: ["".concat(fo, "getLoggedInUsersMetadata")]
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
                            window.open(e9(f, window.location.origin), "_self")
                        }, 100)
                    },
                    mutationKey: ["".concat(fo, "useSwitchAccounts")]
                })
            }(i, j), {
                data: u,
                isSuccess: v,
                error: w
            } = fq({
                enabled: g && h
            }), [x, y] = (0, c.useState)(!1), z = r || s, A = "https://www.".concat(bK(m, o), "/login?returnUrl=").concat(encodeURIComponent(e9(l, window.location.origin))), B = null != (b = null == u || null == (e = u.loggedInUsersMetadata) ? void 0 : e.map(a => a.userId).sort((a, b) => Number(null != a ? a : 0) - Number(null != b ? b : 0)).join(",")) ? b : "";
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
        fs = a => {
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
        ft = () => {
            var a;
            if (!window.navigator) return !1;
            let b = null != (a = window.navigator.userAgent) ? a : "";
            return /RobloxApp\/|ROBLOX\s+\w+\s+App/i.test(b)
        },
        fu = a => {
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
            }, [t, h, s, j]), A = !ft();
            return c.default.createElement(a1.k, {
                size: "Medium",
                className: "min-width-[260px]"
            }, c.default.createElement(a1.T, null, c.default.createElement(a1.U, {
                title: o("Label.SignedInAs", {
                    username: null != (b = null == u ? void 0 : u.name) ? b : ""
                }),
                disabled: !0
            }), c.default.createElement(e7, {
                text: o("Heading.Settings"),
                onSelect: w,
                href: v
            })), c.default.createElement(a1.Z, null), d && d.length > 0 && c.default.createElement(c.default.Fragment, null, c.default.createElement(a1.T, null, d), c.default.createElement(a1.Z, null)), c.default.createElement(a1.T, null, c.default.createElement(e7, {
                key: "CopyUserId",
                text: o("Action.CopyUserId"),
                onSelect: x
            }), g && (!e || f) ? c.default.createElement(e7, {
                key: "SwitchAccounts",
                text: o("Action.SwitchAccounts"),
                onSelect: y
            }) : null), A && c.default.createElement(c.default.Fragment, null, c.default.createElement(a1.Z, null), c.default.createElement(a1.T, null, c.default.createElement(e7, {
                key: "LogOut",
                text: o("Action.LogOut"),
                onSelect: z
            }))))
        },
        fv = a => {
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
        fw = "flex justify-center items-center min-width-1900 min-height-1200",
        fx = a => {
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
            }), o = !ft() && !(() => {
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
                    } = fi(b, d);
                    fk(c, b, d, fe.Loaded, (a, b) => {
                        let {
                            enabled: c
                        } = a;
                        f(!0), h(c), window.removeEventListener("message", b)
                    }), e || fj(c, b, d, {
                        msg: fd.CheckLoaded
                    })
                }, [a, b, d]), {
                    isLoaded: e,
                    isEnabled: g
                }
            }(o && r);
            fq({
                enabled: o && t
            });
            let [v, w] = (0, c.useState)(void 0), [x, y] = (0, c.useState)(0), [z, A] = (0, c.useState)(!1), [B, C] = (0, aS._)(fa, null), D = !l || z;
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
                className: fw
            }, c.default.createElement(ba.f, {
                ariaLabel: "Loading Navigation",
                variant: "Indeterminate",
                size: "Medium"
            })) : null === k ? c.default.createElement("div", {
                className: fw
            }, c.default.createElement(a5.f, {
                size: "Large",
                variant: "Utility",
                onClick: () => j()
            }, g("Action.LogIn"))) : c.default.createElement(c.default.Fragment, null, c.default.createElement(fs, {
                config: v,
                setConfig: w
            }), c.default.createElement(fr, {
                isLoaded: t,
                isOpen: 1 === x,
                setIsOpen: E,
                setSnackbarConfig: w
            }), c.default.createElement(fv, {
                isOpen: 2 === x,
                switchedFromUserId: k.id,
                switchedToUserId: null == m ? void 0 : m.id
            }), c.default.createElement("div", {
                className: fw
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
            }, c.default.createElement(fu, {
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
        fy = a => {
            let {
                menuItems: b,
                onLogout: d
            } = a, e = null == b ? void 0 : b.map(a => {
                let {
                    href: b,
                    onClick: d,
                    label: e
                } = a;
                return c.default.createElement(e7, {
                    key: b,
                    text: e,
                    onSelect: d,
                    href: b
                })
            });
            return c.default.createElement(fx, {
                desktopDropdownContent: e,
                onLogout: d
            })
        },
        fz = (0, f.f)()(a => ({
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
        fA = [{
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
        fB = [...fA, {
            path: "https://en.help.roblox.com/hc/de/articles/4401758349844-Impressum",
            title: "Label.Impressum"
        }],
        fC = {
            path: "https://www.youtube.com/@RobloxCreators",
            title: "YouTube",
            icon: av.f
        },
        fD = [{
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
        }, fC],
        fE = (0, f.f)()(a => ({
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

    function fF() {}

    function fG(a) {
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
        } = fE();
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
        }, ((null == d ? void 0 : d.showGermanyOnlyLink) === !0 ? fB : fA).reduce((a, b, d, e) => {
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
        }, fD.map(a => {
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
            onClick: fF
        })))))
    }
    let fH = [{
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
        fI = (0, f.f)()(a => ({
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

    function fJ(a) {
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
        } = fI(), l = (0, c.useMemo)(() => (null == e ? void 0 : e.includes("Store")) ? fH.map(a => ({
            ...a,
            links: a.links.filter(a => "Heading.Store" !== a.title)
        })) : fH, [e]), n = (0, m.f)(a => a.breakpoints.down("Medium"));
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
    class fK extends aY._ {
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
    let fL = {
            showGermanyOnlyLink: !1
        },
        fM = aR.v.German,
        fN = (0, f.f)()(a => ({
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
        fO = c.default.forwardRef((a, b) => {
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
                    } = bv(), d = (0, c.useMemo)(() => new fK(bU("guac-v2", a, b)), [b, a]);
                    return (0, aT.f)({
                        queryKey: ["guac", "loadBehavior"],
                        queryFn: () => d.loadBehavior("creator-hub-footer-link")
                    })
                })(), {
                    data: g,
                    isError: h
                } = (a => {
                    let {
                        enabled: b
                    } = a, {
                        target: d,
                        robloxEnvironment: e
                    } = bv(), f = (0, c.useMemo)(() => new bm.J(new aY.x({
                        basePath: bV("locale", d, e),
                        credentials: "include",
                        enableMrRouter: !0
                    })), [e, d]);
                    return (0, aT.f)({
                        queryKey: ["locale", "supportedLocalesForCreators"],
                        queryFn: () => f.v1LocalesUserLocalizationLocusSupportedLocalesGet(),
                        enabled: b
                    })
                })({
                    enabled: f
                });
                return (0, c.useMemo)(() => {
                    let c = ["Documentation", "Assistant"].includes(a) ? b.creatorSettings : d.accountSettings,
                        i = fC.path;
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
                            showGermanyOnlyLink: void 0 !== a && (0, aR.a)(a) === fM
                        }
                    }
                    return {
                        ...fL,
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
            } = fN(), {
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
            }, d), f && c.default.createElement(fJ, null), c.default.createElement(fG, {
                behavior: k,
                additionalLinks: j
            }))
        });
    fO.displayName = "PageContent";
    let fP = (0, f.f)()(() => ({
            container: {
                display: "grid",
                height: "100vh",
                "@supports (height: 100dvh)": {
                    height: "100dvh"
                },
                width: "100vw",
                overflow: "hidden",
                gridTemplateAreas: '\n      "'.concat(bx, " ").concat(by, '"\n      "').concat(bx, " ").concat(bz, '"\n    '),
                gridTemplateRows: "auto 1fr",
                gridTemplateColumns: "auto 1fr"
            }
        })),
        fQ = a => {
            let {
                children: b
            } = a, {
                classes: {
                    container: e
                }
            } = fP(), f = (0, d.usePathname)(), {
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
        fR = a => {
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
            }, c.default.createElement(e.c, null, c.default.createElement(fQ, null, c.default.createElement(d ? e.l : e.d, null), b)))
        },
        fS = a => {
            let {
                children: b
            } = a;
            return c.default.createElement(c_, null, c.default.createElement(ce, null, c.default.createElement(fR, null, b)))
        };

    function fT(a) {
        var b;
        return a ? "Forum" === a ? "Heading.DeveloperForum" : null != (b = eq.get(a)) ? b : d3.title : d3.title
    }
    fS.Header = a => {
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
        } = fz(), {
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
        }, c.default.createElement(e6, {
            user: s
        }), c.default.createElement(e.S, {
            enableNotificationsM2: t
        }), c.default.createElement(e3, {
            user: s,
            size: "medium"
        }), c.default.createElement(fy, {
            onLogout: f,
            menuItems: d
        }))))
    }, fS.PageContent = fO, fS.Rail = a => {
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
    let fU = a => {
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
                let n = (f = m, l.map(a => e8(a, f)));
                if ("luobu" === g) return l;
                let o = n.findIndex(a => "Forum" === a.key);
                return "dropdown" === j ? "topNav" === k ? n = n.map(a => "Forum" === a.key ? ej : a) : n.splice(o + 1, 0, ei) : "tab" === j && n.splice(o + 1, 0, ei), n
            })(d).map(a => ({
                ...a,
                type: (null == b ? void 0 : b.includes(a.key)) ? d2.Dropdown : "Basic"
            }))
        },
        fV = /^\/docs\/([a-z]{2}-[a-z]{2,3})/,
        fW = (0, f.f)()(a => ({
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
        fX = a => {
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
            } = fW(), y = (0, c.useRef)(null), z = (0, c.useCallback)(() => {
                j(!1), e(cF(b.key)), setTimeout(() => {
                    let a, c = (null == (a = window.location.pathname.match(fV)) ? void 0 : a[1]) || "",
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
        fY = a => a.split("-").reduce((a, b) => {
            var c;
            return a + (null != (c = b[0]) ? c : "").toUpperCase() + b.slice(1)
        }, ""),
        fZ = (0, f.f)()({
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
        f$ = (0, c.forwardRef)((a, b) => {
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
            } = fZ();
            return c.default.createElement("div", {
                ref: b,
                className: l(j, null == d ? void 0 : d.root, k["flexDirection".concat(fY(null != e ? e : ""))], k["flexWrap".concat(fY(null != f ? f : ""))], k["alignItems".concat(fY(null != h ? h : ""))], k["justifyContent".concat(fY(null != g ? g : ""))])
            }, i)
        });
    f$.displayName = "Flex";
    let f_ = (0, f.f)()(a => ({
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
        f0 = a => {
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
            } = f_(), {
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
        f1 = (0, f.f)()(a => ({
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
        f2 = a => {
            let {
                className: b,
                children: d
            } = a, {
                classes: {
                    root: e
                },
                cx: f
            } = f1();
            return c.default.createElement(h.f, {
                className: f(e, b),
                container: !0,
                alignItems: "center",
                wrap: "nowrap"
            }, d)
        },
        f3 = (0, f.f)()(a => ({
            heading: {
                padding: a.spacing(0, 0, 0, .5)
            }
        })),
        f4 = a => {
            let {
                header: b,
                onClickClose: d
            } = a, {
                classes: {
                    heading: e
                }
            } = f3();
            return c.default.createElement(f2, null, c.default.createElement(h.f, {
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
        f5 = (0, f.f)()(a => ({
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
        f6 = a => {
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
            } = f5(), {
                translate: n
            } = (0, aR.A)(), o = fT(j);
            return c.default.createElement(f0, {
                open: b,
                onClose: d
            }, c.default.createElement(f4, {
                header: c.default.createElement(dS, {
                    content: o
                }),
                onClickClose: d
            }), c.default.createElement(f$, {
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
        f7 = (0, f.f)()(a => ({
            drawerContent: {
                padding: a.spacing(2, 3)
            }
        })),
        f8 = a => {
            let {
                open: b,
                onClickClose: d,
                children: e,
                productKey: f = "CreatorHub"
            } = a, {
                classes: {
                    drawerContent: g
                }
            } = f7(), h = fT(f);
            return c.default.createElement(f0, {
                open: b,
                onClose: d
            }, c.default.createElement(f4, {
                header: c.default.createElement(dS, {
                    content: h
                }),
                onClickClose: d
            }), c.default.createElement("div", {
                className: g
            }, e))
        },
        f9 = (0, f.f)()(a => ({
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
        ga = a => {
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
            } = bv(), n = fU({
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
            } = f9(), [r, s] = (0, c.useState)(new Map), t = (0, c.useCallback)(a => {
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
            return c.default.createElement(f8, {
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
                })))), a.type === d2.Dropdown && a.dropdownContentComponent && c.default.createElement(f6, {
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
        gb = (0, f.f)()(a => ({
            drawerContent: {
                padding: a.spacing(2, 3),
                flexGrow: 1
            }
        })),
        gc = a => {
            let {
                open: b,
                onClickClose: d,
                onClickBack: e,
                children: f
            } = a, {
                classes: {
                    drawerContent: g
                }
            } = gb();
            return c.default.createElement(f0, {
                open: b,
                onClose: d
            }, c.default.createElement(f2, null, c.default.createElement(h.f, {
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
        gd = (0, f.f)()(a => ({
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
        ge = (0, f.f)()(a => ({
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
    var gf = ((cy = gf || {}).disableProducts = "disableProducts", cy.enableLuobu = "enableLuobu", cy.creatorEventsVariant = "creatorEventsVariant", cy.enableAssistant = "enableAssistant", cy.enableNotificationsM2 = "enableNotificationsM2", cy.updateIA2026Q4 = "UpdatedIA", cy),
        gg = ((cz = gg || {}).enableTalentHubV2M2 = "enableTalentHubV2M2", cz);
    let gh = bn.z.object({
            enableNavigationReorder: bo.z.boolean().default(!1),
            enableNotificationsM2: bo.z.boolean().nullable().default(!1),
            enableAssistant: bo.z.boolean().default(!1),
            disableProducts: bp.z.array(bq.z.string()).nullable().default(null),
            enableLuobu: bo.z.boolean().nullable().default(null),
            creatorEventsVariant: bq.z.string().nullable().default(null),
            enableTalentHubV2M2: br.z.union([bo.z.boolean(), bs.z.number()]).nullable().default(!1),
            creatorHubSearchIxpParams: bs.z.number().nullable().default(e.i)
        }),
        gi = bn.z.object({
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
        gj = bt.z.preprocess(a => null != a ? a : void 0, bo.z.boolean().optional()).catch(void 0),
        gk = bt.z.preprocess(a => null != a ? a : void 0, bs.z.number().optional()).catch(void 0),
        gl = bt.z.preprocess(a => null != a ? a : void 0, bq.z.string().optional()).catch(void 0),
        gm = bn.z.object({
            UpdatedIA: gj,
            disableProducts: bt.z.preprocess(a => null != a ? a : void 0, bp.z.array(bq.z.string()).optional()).catch(void 0),
            enableLuobu: gj,
            enableNotificationsM2: gj,
            enableAssistant: gj,
            creatorEventsVariant: gl,
            layoutVariant: gl
        }).catch({}),
        gn = bn.z.object({
            searchVersion: gk
        }).catch({}),
        go = bn.z.object({
            enableTalentHubV2M2: bt.z.preprocess(a => null != a ? a : void 0, br.z.union([bo.z.boolean(), bs.z.number()]).optional()).catch(void 0)
        }).catch({}),
        gp = "_navigation_v3",
        gq = gh.parse({});
    async function gr(a, b, c, d) {
        let e = bL("product-experimentation-platform", b, c),
            f = Object.values(d).join(","),
            g = "".concat(e, "/v1/projects/1/layers/").concat(a, "/values?parameters=").concat(f),
            h = await fetch(g, {
                credentials: "include"
            });
        return await h.json()
    }
    let gs = c.useLayoutEffect,
        gt = new Map;

    function gu(a, b, d) {
        let e = (0, c.useMemo)(() => (function(a, b) {
            let c, d = (c = bK(a, b), "https://ecsv2.".concat(c)),
                e = gt.get(d);
            if (e) return e;
            let f = new a_.f({
                eventBaseUrl: d,
                product: "CreatorHubShell",
                sessionProductGroup: "CreatorHub"
            });
            return gt.set(d, f), f
        })(b, d), [d, b]);
        return (0, c.useCallback)(b => {
            cZ(e, a, b)
        }, [a, e])
    }
    let gv = {
            enabled: !1,
            isFetched: !1
        },
        gw = ((0, f.f)()(a => ({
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
        gx = "navTreeContentWithTrailing",
        gy = "navTreeExpandOnly",
        gz = "var(--gap-xsmall)",
        gA = "var(--padding-medium)",
        gB = (0, f.f)()(a => ({
            root: {
                display: "flex",
                flexDirection: "column",
                gap: gz,
                ["& .".concat(aL.f.groupTransition)]: {
                    paddingTop: "var(--padding-xsmall)",
                    marginLeft: 0
                },
                ["& .".concat(gw)]: {
                    paddingLeft: gA
                },
                ["& .".concat(aL.f.groupTransition, " .").concat(gw)]: {
                    paddingLeft: "calc(".concat(gA, " * 2)")
                },
                ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(gw)]: {
                    paddingLeft: "calc(".concat(gA, " * 3)")
                },
                ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(gw)]: {
                    paddingLeft: "calc(".concat(gA, " * 4)")
                },
                ["& .".concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(aL.f.groupTransition, " .").concat(gw)]: {
                    paddingLeft: "calc(".concat(gA, " * 5)")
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
                ["& .".concat(aL.f.content, ".").concat(gx, " .").concat(aL.f.iconContainer, ":not(:empty)")]: {
                    paddingLeft: 4
                },
                ["& .".concat(aL.f.iconContainer, ":empty")]: {
                    width: 0,
                    minWidth: 0,
                    margin: 0,
                    padding: 0
                },
                ["&& .".concat(aL.f.content, ".").concat(gy, "[data-focused]:not([data-selected])")]: {
                    backgroundColor: "transparent"
                },
                ["&& .".concat(aL.f.content, ":hover, && .").concat(aL.f.content, ".").concat(gy, "[data-focused]:not([data-selected]):hover, && .").concat(aL.f.content, "[data-selected], && .").concat(aL.f.content, "[data-selected][data-focused], && .").concat(aL.f.content, "[data-focused]:not(.").concat(gy, ")")]: {
                    backgroundColor: "var(--color-shift-200)"
                },
                ["&& .".concat(aL.f.content, ":active:hover, && .").concat(aL.f.content, ".").concat(gy, "[data-focused]:not([data-selected]):active:hover, && .").concat(aL.f.content, "[data-selected]:hover, && .").concat(aL.f.content, "[data-selected][data-focused]:hover, && .").concat(aL.f.content, "[data-focused]:not(.").concat(gy, "):hover")]: {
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
                    gap: gz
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
        gC = (0, f.f)()(() => ({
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
        gD = a => {
            cf(a.nativeEvent) && a.stopPropagation()
        },
        gE = {
            timeout: 100,
            easing: {
                enter: "ease-out",
                exit: "ease-out"
            }
        };
    a.s(["$", 0, () => {
        let {
            currentProduct: a
        } = bv(), b = fT(a);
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
        } = a, h = bv(), i = gu(b, h.target, h.environment), j = (0, c.useMemo)(() => ({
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
        } = gB(), [m, n] = (0, c.useState)(null != f ? f : []), o = (0, c.useCallback)((a, b) => {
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
            signalRCrossTab: l = gv,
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
        }, [v, g]), gs(() => {
            let {
                enableNavigationReorder: a,
                creatorEventsVariant: c,
                enableAssistant: d,
                enableNotificationsM2: e,
                enableTalentHubV2M2: f,
                creatorHubSearchIxpParams: h
            } = function(a, b) {
                var c;
                let d = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : gq,
                    e = null != (c = function(a) {
                        try {
                            let b = window.localStorage.getItem(a);
                            return b ? JSON.parse(b) : null
                        } catch (b) {
                            return console.warn("Error reading localStorage key “".concat(a, "”:"), b), null
                        }
                    }(gp)) ? c : d;
                return (async function(a, b) {
                    let c = await async function(a, b, c) {
                        let [d, e, f, g] = await Promise.allSettled([gr("CreatorHub.Navigation", a, b, c), gr("CreatorHub.Navigation.User", a, b, c), gr("CreatorHub.CreatorDocumentation.Search.UserId", a, b, {
                            searchVersion: "searchVersion"
                        }), gr("CreatorHub.TalentHub.UserId", a, b, gg)]);
                        return "fulfilled" === d.status && "fulfilled" === e.status && "fulfilled" === f.status && "fulfilled" === g.status ? {
                            ixpParamsValue: gm.parse(d.value),
                            ixpParamsByUserValue: gm.parse(e.value),
                            ixpParamsCreatorHubSearchValue: gn.parse(f.value),
                            ixpParamsTalentHubValue: go.parse(g.value)
                        } : null
                    }(a, b, gf);
                    if (c) {
                        var d, e, f;
                        let {
                            ixpParamsValue: a,
                            ixpParamsByUserValue: b,
                            ixpParamsCreatorHubSearchValue: g,
                            ixpParamsTalentHubValue: h
                        } = c;
                        return gi.parse({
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
                })(gp, null != a ? a : d)), e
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
        let F = gu(h, g, b),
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
        } = ge(), {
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
    }, "d", 0, ["CreatorDashboard.Navigation", "CreatorDocumentation.Navigation", "CreatorDashboard.Controls", "CreatorDashboard.AssetTypes", "CreatorDocumentation.Search"], "p", 0, fS, "q", 0, a => {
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
        } = gC(), y = "smallLabel2" === i, z = h ? dB(h) : void 0, A = null != l ? l : null == d, B = c.default.Children.count(f) > 0, C = (0, c.useCallback)(a => {
            let b = a.target instanceof Element ? a.target : null;
            B && (null == b ? void 0 : b.closest(".".concat(aL.f.iconContainer))) || null == m || m(a)
        }, [B, m]), D = c.default.createElement("div", {
            className: o(r, d ? s : void 0, B ? t : void 0)
        }, c.default.createElement(g.f, {
            classes: {
                root: o(gw, u, y ? w : x)
            },
            variant: i
        }, e), z ? c.default.createElement("span", {
            className: o("navTreeTrailing", v)
        }, z) : null);
        return d && (D = c.default.createElement(a$.default, {
            className: o(p, B ? q : void 0),
            href: d,
            onClick: gD
        }, D)), c.default.createElement(aO.f, {
            nodeId: b,
            label: D,
            classes: {
                ...j,
                content: o(null == j ? void 0 : j.content, h ? gx : void 0, A ? gy : void 0)
            },
            slotProps: {
                ...k,
                groupTransition: gE
            },
            ...n,
            onClick: C,
            disableSelection: A
        }, f)
    }, "r", 0, fJ, "u", 0, bv, "v", 0, fy, "w", 0, fG, "x", 0, a => {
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
        } = gd(), {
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
        } = bv(), C = (0, c.useMemo)(() => "production" === r ? d4.href : "staging" === r ? d5.href : d6.href, [r]), D = fU({
            target: t,
            environment: r,
            position: "topNav",
            disableProducts: v,
            creatorEventsVariant: w,
            navigationDropdownTabs: x
        }), F = fT(u), G = u === bX ? bY : u;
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
                return a.type === d2.Dropdown ? c.default.createElement(fX, {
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
            href: e9(u, window.location.origin)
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
        }, e ? c.default.createElement(gc, {
            open: q,
            onClickClose: () => {
                B(!1)
            },
            onClickBack: () => {
                A(!0), z(cJ)
            }
        }, e) : null, c.default.createElement(ga, {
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
}]);

//# debugId=cee5bb78-929c-8ef0-5661-d82d8a4bdc98
//# sourceMappingURL=3ee6hlb0hvyd8.js.map